// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/charts/interface/sankey_data.dart';
import 'package:app_finance/charts/painter/sankey_chart_painter.dart';
import 'package:app_finance/design/generic/empty_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

class SankeyChart extends StatelessWidget {
  final double width;
  final double height;
  final List<SankeyNode> nodes;
  final List<SankeyLink> links;

  const SankeyChart({
    super.key,
    required this.width,
    required this.height,
    required this.nodes,
    required this.links,
  });

  @override
  Widget build(BuildContext context) {
    if (!nodes.any((e) => e.value > SankeyLink.epsilon)) {
      return const EmptyWidget();
    }
    final formatter = NumberFormat.compact(locale: AppLocale.code);
    final size = Size(width, height);
    return SizedBox(
      width: width,
      height: height,
      child: RepaintBoundary(
          child: CustomPaint(
        size: size,
        willChange: false,
        painter: SankeyChartPainter(
          nodes: nodes,
          links: links,
          textColor: context.colorScheme.onSurface,
          background: context.colorScheme.surface,
          textStyle: context.textTheme.bodySmall,
          format: formatter.format,
        ),
      )),
    );
  }
}
