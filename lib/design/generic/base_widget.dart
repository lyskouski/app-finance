// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/iterator_controller.dart';
import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/_configs/custom_text_theme.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/generic/base_header_widget.dart';
import 'package:app_finance/design/generic/base_line_widget.dart';
import 'package:app_finance/design/generic/base_list_infinite_widget.dart';
import 'package:app_finance/design/generic/base_list_limited_widget.dart';
import 'package:app_finance/design/generic/base_swipe_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';

class BaseWidget extends StatelessWidget {
  final EdgeInsetsGeometry margin;
  final String title;
  final double width;
  final int? limit;
  final AppDataGetter state;
  final String? tooltip;
  final String? route;
  final String routeList;
  final bool hasExpand;
  final String? toExpand;
  final Function? callback;

  const BaseWidget({
    super.key,
    required this.margin,
    required this.title,
    required this.state,
    required this.width,
    this.tooltip,
    this.limit,
    this.route,
    this.routeList = '',
    this.hasExpand = false,
    this.toExpand = '',
    this.callback,
  });

  Widget buildListWidget(item, BuildContext context) {
    return BaseSwipeWidget(
      routePath: routeList.replaceAll('/view', '/edit'),
      uuid: item.uuid,
      child: BaseLineWidget(
        uuid: item.uuid ?? '',
        title: item.title,
        description: item.description ?? '',
        details: item.detailsFormatted,
        progress: item.progress,
        color: item.color ?? Colors.transparent,
        icon: item.icon ?? Icons.radio_button_unchecked_sharp,
        hidden: item.hidden,
        skip: item.skip,
        width: width,
        route: routeList,
      ),
    );
  }

  void _expand() {
    String outcome = toExpand == title ? '' : title;
    AppPreferences.set(AppPreferences.prefExpand, outcome);
    if (callback != null) {
      callback!(outcome);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!hasExpand || (toExpand ?? '') == '' || toExpand == title) {
      return buildFull(context);
    }
    return buildCollapsed(context);
  }

  Widget buildMinimized(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: ThemeHelper.getIndent(3)),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: context.colorScheme.inverseSurface.withValues(alpha: 0.1),
      ),
      height: ThemeHelper.getHeight(context),
      child: Column(
        children: [
          SizedBox(height: ThemeHelper.getHeight(context) / 2 - 2 * ThemeHelper.getTextHeight(Text(title))),
          Text(title),
          ThemeHelper.hIndent,
          Text(
            state.total.toCurrency(withPattern: false),
            style: context.textTheme.numberMedium,
          ),
        ],
      ),
    );
  }

  Widget buildCollapsed(BuildContext context) {
    return Container(
      margin: margin,
      child: BaseHeaderWidget(
        route: route,
        width: width,
        total: state.total,
        title: title,
        tooltip: tooltip,
        hasExpand: hasExpand,
        toExpand: true,
        expand: _expand,
      ),
    );
  }

  Widget buildFull(BuildContext context) {
    final header = BaseHeaderWidget(
      route: route,
      width: width,
      total: state.total,
      title: title,
      tooltip: tooltip,
      hasExpand: hasExpand,
      hasMetrics: limit != null && limit! > 0,
      toExpand: (toExpand ?? '') == '' || toExpand != title,
      expand: _expand,
    );
    return Expanded(
      child: Container(
        margin: margin,
        child: LayoutBuilder(builder: (context, constraints) {
          if (constraints.maxHeight < header.getHeight(context)) {
            return SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              child: header,
            );
          }
          return Column(
            crossAxisAlignment: AppDesign.getAlignment(),
            children: [
              header,
              Expanded(
                child: limit != null
                    ? BaseListLimitedWidget(
                        route: route,
                        state: state.list,
                        limit: limit,
                        routeList: routeList,
                        width: width,
                        buildListWidget: buildListWidget,
                      )
                    : BaseListInfiniteWidget(
                        stream: state.stream as IteratorReverseController,
                        width: width,
                        buildListWidget: buildListWidget,
                      ),
              ),
            ],
          );
        }),
      ),
    );
  }
}
