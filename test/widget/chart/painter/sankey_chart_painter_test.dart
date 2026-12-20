// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/charts/interface/sankey_data.dart';
import 'package:app_finance/charts/painter/sankey_chart_painter.dart';
import 'package:app_finance/components/widgets/account_flow_chart.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../pump_main.dart';

SankeyScope sample() => AccountFlowChart.compose(
      income: [3000, 2000],
      spent: [
        [
          (id: 'rent', label: 'Rent', value: 1200, color: Colors.orange),
          (id: 'food', label: 'Food', value: 600, color: Colors.green),
          (id: 'car', label: 'Car', value: 300, color: Colors.purple),
        ],
        [
          (id: 'rent', label: 'Rent', value: 1200, color: Colors.orange),
          (id: 'food', label: 'Food', value: 700, color: Colors.green),
          (id: 'travel', label: 'Travel', value: 1500, color: Colors.teal),
        ],
      ],
      months: ['November', 'December'],
    );

void main() {
  group('SankeyLink', () {
    test('pours sources into targets in their order', () {
      SankeyNode node(String id, double value) =>
          SankeyNode(id: id, label: id, value: value, color: Colors.blue, column: 0);
      final links = SankeyLink.pour([node('a', 3), node('b', 2)], [node('x', 1), node('y', 3), node('z', 1)]);
      expect(links.map((e) => '${e.from}>${e.to}:${e.value}'), ['a>x:1.0', 'a>y:2.0', 'b>y:1.0', 'b>z:1.0']);
      expect(SankeyLink.pour([node('a', 1)], []), isEmpty);
    });
  });

  group('AccountFlowChart', () {
    test('balances income, expenses, unspent and overspent amounts', () {
      final data = sample();
      double sum(Iterable<SankeyNode> nodes) => nodes.fold(0.0, (v, e) => v + e.value);
      final values = {for (final node in data.nodes) node.id: node.value};
      // November: 3000 earned, 2100 spent, 900 unspent and carried over to December
      expect(values['unspent0'], 900);
      expect(values['carried1'], 900);
      // December: 2000 + 900 available, 3400 spent
      expect(values['deficit1'], 500);
      expect(values.containsKey('unspent1'), isFalse);
      for (var column = 0; column < 4; column += 2) {
        expect(sum(data.nodes.where((e) => e.column == column)), sum(data.nodes.where((e) => e.column == column + 1)));
      }
      expect(data.links.where((e) => e.to == 'carried1').single.from, 'unspent0');
      for (final node in data.nodes.where((e) => e.column.isEven)) {
        expect(data.links.where((e) => e.from == node.id).fold(0.0, (v, e) => v + e.value), node.value);
      }
    });

    test('starts a month on the chosen day', () {
      expect(AccountFlowChart.monthStart(DateTime(2026, 12, 20), 1), DateTime(2026, 12, 1));
      expect(AccountFlowChart.monthStart(DateTime(2026, 12, 20), 25), DateTime(2026, 11, 25));
      expect(AccountFlowChart.monthStart(DateTime(2026, 1, 3), 10), DateTime(2025, 12, 10));
    });
  });

  testWidgets('SankeyChartPainter', (WidgetTester tester) async {
    final data = sample();
    await PumpMain.initPaint(
      tester,
      SankeyChartPainter(
        nodes: data.nodes,
        links: data.links,
        textColor: Colors.black,
        background: Colors.white,
        format: (value) => value.toStringAsFixed(0),
      ),
      const Size(640, 260),
    );
    await expectLater(find.byType(CustomPaint), matchesGoldenFile('./sankey_chart_painter_test.dart.0.png'));
  });
}
