// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:math';

import 'package:app_finance/charts/interface/sankey_data.dart';
import 'package:material_ui/material_ui.dart';

class SankeyChartPainter extends CustomPainter {
  static const nodeWidth = 8.0;
  static const gap = 8.0;
  static const labelIndent = 4.0;

  final List<SankeyNode> nodes;
  final List<SankeyLink> links;
  final Color textColor;
  final Color background;
  final String Function(double value) format;
  final TextStyle? textStyle;

  SankeyChartPainter({
    required this.nodes,
    required this.links,
    required this.textColor,
    required this.background,
    required this.format,
    this.textStyle,
  });

  @override
  bool shouldRepaint(covariant SankeyChartPainter oldDelegate) =>
      oldDelegate.nodes != nodes || oldDelegate.links != links || oldDelegate.textColor != textColor;

  Map<String, Rect> layout(Size size) {
    final columns = <int, List<SankeyNode>>{};
    for (final node in nodes.where((e) => e.value > SankeyLink.epsilon)) {
      columns.putIfAbsent(node.column, () => []).add(node);
    }
    if (columns.isEmpty) {
      return {};
    }
    final count = columns.keys.reduce(max) + 1;
    var scale = double.infinity;
    for (final column in columns.values) {
      final total = column.fold(0.0, (v, e) => v + e.value);
      scale = min(scale, max(0.0, size.height - gap * (column.length - 1)) / total);
    }
    final step = count > 1 ? (size.width - nodeWidth) / (count - 1) : 0.0;
    final result = <String, Rect>{};
    for (final MapEntry(key: index, value: column) in columns.entries) {
      var y = 0.0;
      for (final node in column) {
        final height = node.value * scale;
        result[node.id] = Rect.fromLTWH(index * step, y, nodeWidth, height);
        y += height + gap;
      }
    }
    return result;
  }

  TextStyle get _style => (textStyle ?? const TextStyle(fontSize: 11)).copyWith(color: textColor);

  TextPainter _label(SankeyNode node, double maxWidth) => TextPainter(
        text: TextSpan(text: '${node.label}: ${format(node.value)}', style: _style),
        textDirection: TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: max(0.0, maxWidth));

  double reserved(Size size) {
    final visible = nodes.where((e) => e.value > SankeyLink.epsilon);
    if (visible.isEmpty) {
      return 0.0;
    }
    final last = visible.map((e) => e.column).reduce(max);
    final limit = size.width / 4;
    final widest = visible.where((e) => e.column == last).map((e) => _label(e, limit).width).fold(0.0, max);
    return widest + labelIndent;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final area = Size(max(0.0, size.width - reserved(size)), size.height);
    final rects = layout(area);
    if (rects.isEmpty) {
      return;
    }
    final scale = _scale(rects);
    _drawLinks(canvas, rects, scale);
    final byId = {for (final node in nodes) node.id: node};
    for (final MapEntry(:key, :value) in rects.entries) {
      canvas.drawRect(value, Paint()..color = byId[key]!.color);
    }
    _drawLabels(canvas, size, rects, byId);
  }

  double _scale(Map<String, Rect> rects) {
    final node = nodes.firstWhere((e) => rects.containsKey(e.id));
    return rects[node.id]!.height / node.value;
  }

  void _drawLinks(Canvas canvas, Map<String, Rect> rects, double scale) {
    final visible = links.where((e) => rects.containsKey(e.from) && rects.containsKey(e.to)).toList();
    final outgoing = <SankeyLink, double>{};
    final incoming = <SankeyLink, double>{};
    final outOffset = <String, double>{};
    final inOffset = <String, double>{};
    for (final link in [...visible]..sort((a, b) => rects[a.to]!.top.compareTo(rects[b.to]!.top))) {
      outgoing[link] = outOffset[link.from] ?? 0.0;
      outOffset[link.from] = outgoing[link]! + link.value * scale;
    }
    for (final link in [...visible]..sort((a, b) => rects[a.from]!.top.compareTo(rects[b.from]!.top))) {
      incoming[link] = inOffset[link.to] ?? 0.0;
      inOffset[link.to] = incoming[link]! + link.value * scale;
    }
    final colors = {for (final node in nodes) node.id: node.color};
    for (final link in visible) {
      final from = rects[link.from]!;
      final to = rects[link.to]!;
      final height = link.value * scale;
      final x0 = from.right;
      final x1 = to.left;
      final y0 = from.top + outgoing[link]!;
      final y1 = to.top + incoming[link]!;
      final mid = (x0 + x1) / 2;
      final path = Path()
        ..moveTo(x0, y0)
        ..cubicTo(mid, y0, mid, y1, x1, y1)
        ..lineTo(x1, y1 + height)
        ..cubicTo(mid, y1 + height, mid, y0 + height, x0, y0 + height)
        ..close();
      canvas.drawPath(path, Paint()..color = colors[link.to]!.withValues(alpha: 0.35));
    }
  }

  void _drawLabels(Canvas canvas, Size size, Map<String, Rect> rects, Map<String, SankeyNode> byId) {
    final columns = byId.values.where((e) => rects.containsKey(e.id)).map((e) => e.column).toSet();
    final last = columns.reduce(max);
    final lefts = {for (final MapEntry(:key, :value) in rects.entries) byId[key]!.column: value.left};
    final bottom = <int, double>{};
    for (final MapEntry(:key, value: rect) in rects.entries) {
      final node = byId[key]!;
      final next = lefts[node.column + 1];
      final limit = node.column == last ? size.width / 4 : (next ?? size.width) - rect.right - labelIndent * 2;
      final text = _label(node, limit);
      final top = (rect.center.dy - text.height / 2).clamp(0.0, max(0.0, size.height - text.height)).toDouble();
      if (top < (bottom[node.column] ?? -1)) {
        continue;
      }
      bottom[node.column] = top + text.height;
      final left = rect.right + labelIndent;
      final box = Rect.fromLTWH(left - 2, top, text.width + 4, text.height);
      canvas.drawRRect(
        RRect.fromRectAndRadius(box, const Radius.circular(2)),
        Paint()..color = background.withValues(alpha: 0.7),
      );
      text.paint(canvas, Offset(left, top));
    }
  }
}
