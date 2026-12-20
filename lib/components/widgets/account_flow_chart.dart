// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:math';

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/herald/app_start_of_month.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/structure/bill_app_data.dart';
import 'package:app_finance/_classes/structure/budget_app_data.dart';
import 'package:app_finance/_classes/structure/currency/exchange.dart';
import 'package:app_finance/_classes/structure/invoice_app_data.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/charts/interface/sankey_data.dart';
import 'package:app_finance/charts/sankey_chart.dart';
import 'package:app_finance/design/wrapper/text_wrapper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

typedef SankeyScope = ({List<SankeyNode> nodes, List<SankeyLink> links});

typedef FlowCategory = ({String id, String label, double value, Color color});

class AccountFlowChart extends StatelessWidget {
  static const maxCategories = 6;

  static final incomeColor = Colors.blue.shade800;
  static final unspentColor = Colors.blue.shade200;
  static final deficitColor = Colors.red.shade400;
  static const otherColor = Colors.grey;

  const AccountFlowChart({super.key});

  static DateTime monthStart(DateTime date, int startingDay) => date.day >= startingDay
      ? DateTime(date.year, date.month, startingDay)
      : DateTime(date.year, date.month - 1, startingDay);

  static SankeyScope getData(AppData store, {DateTime? now, int? startingDay}) {
    final day = startingDay ?? AppStartOfMonth.get();
    final current = monthStart(now ?? DateTime.now(), day);
    final previous = DateTime(current.year, current.month - 1, day);
    final exchange = Exchange(store: store);
    final income = [0.0, 0.0];
    final spent = [<String, double>{}, <String, double>{}];
    int? period(DateTime date) => date.isBefore(previous) ? null : (date.isBefore(current) ? 0 : 1);

    final invoices =
        store.getStream<InvoiceAppData>(AppDataType.invoice, filter: (e) => e.createdAt.isBefore(previous));
    for (final InvoiceAppData item in invoices.toList()) {
      final index = period(item.createdAt);
      if (index != null && item.accountFrom == null) {
        income[index] += exchange.reform(item.details, item.currency, Exchange.defaultCurrency);
      }
    }
    final bills = store.getStream<BillAppData>(AppDataType.bills, filter: (e) => e.createdAt.isBefore(previous));
    for (final BillAppData item in bills.toList()) {
      final index = period(item.createdAt);
      if (index != null) {
        final value = exchange.reform(item.details, item.currency, Exchange.defaultCurrency);
        spent[index].update(item.category, (v) => v + value, ifAbsent: () => value);
      }
    }

    final months = [previous, current].map((e) => DateFormat.MMMM(AppLocale.code).format(e)).toList();
    return compose(
      income: income,
      spent: [for (final scope in spent) _categories(store, scope)],
      months: months,
    );
  }

  static List<FlowCategory> _categories(AppData store, Map<String, double> scope) {
    final result = <FlowCategory>[];
    for (final MapEntry(:key, :value) in scope.entries) {
      if (value > SankeyLink.epsilon) {
        final budget = store.getByUuid(key);
        final named = budget is BudgetAppData;
        result.add((
          id: key,
          label: named ? budget.title : '?',
          value: value,
          color: (named ? budget.color : null) ?? otherColor,
        ));
      }
    }
    result.sort((a, b) => b.value.compareTo(a.value));
    if (result.length <= maxCategories) {
      return result;
    }
    final rest = result.sublist(maxCategories - 1).fold(0.0, (v, e) => v + e.value);
    return [
      ...result.take(maxCategories - 1),
      (id: '_other', label: AppLocale.labels.chartFlowOther, value: rest, color: otherColor),
    ];
  }

  static SankeyScope compose({
    required List<double> income,
    required List<List<FlowCategory>> spent,
    required List<String> months,
  }) {
    final nodes = <SankeyNode>[];
    final links = <SankeyLink>[];
    var carried = 0.0;
    for (var i = 0; i < 2; i++) {
      final column = i * 2;
      final total = spent[i].fold(0.0, (v, e) => v + e.value);
      final sources = [
        SankeyNode(
          id: 'income$i',
          label: '${AppLocale.labels.incomeHeadline}, ${months[i]}',
          value: income[i],
          color: incomeColor,
          column: column,
        ),
        if (carried > SankeyLink.epsilon)
          SankeyNode(
            id: 'carried$i',
            label: AppLocale.labels.chartFlowCarried,
            value: carried,
            color: unspentColor,
            column: column,
          ),
      ];
      final available = income[i] + carried;
      if (total - available > SankeyLink.epsilon) {
        sources.add(SankeyNode(
          id: 'deficit$i',
          label: AppLocale.labels.chartFlowDeficit,
          value: total - available,
          color: deficitColor,
          column: column,
        ));
      }
      final targets = [
        for (final item in spent[i])
          SankeyNode(id: '$i:${item.id}', label: item.label, value: item.value, color: item.color, column: column + 1),
        if (available - total > SankeyLink.epsilon)
          SankeyNode(
            id: 'unspent$i',
            label: AppLocale.labels.chartFlowUnspent,
            value: available - total,
            color: unspentColor,
            column: column + 1,
          ),
      ];
      if (carried > SankeyLink.epsilon) {
        links.add(SankeyLink(from: 'unspent${i - 1}', to: 'carried$i', value: carried));
      }
      nodes
        ..addAll(sources)
        ..addAll(targets);
      links.addAll(SankeyLink.pour(sources, targets));
      carried = max(0.0, available - total);
    }
    return (nodes: nodes, links: links);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final indent = ThemeHelper.getIndent();
    return Consumer<AppData>(builder: (context, appState, _) {
      final data = getData(appState);
      return LayoutBuilder(builder: (context, constraints) {
        final width = constraints.maxWidth - indent * 2;
        return Column(
          crossAxisAlignment: AppDesign.getAlignment(),
          children: [
            TextWrapper(
              '${AppLocale.labels.chartFlow}, ${Exchange.defaultCurrency?.code}',
              style: textTheme.bodyLarge,
            ),
            ThemeHelper.hIndent,
            SankeyChart(
              width: width,
              height: 240,
              nodes: data.nodes,
              links: data.links,
            ),
          ],
        );
      });
    });
  }
}
