// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

class SankeyNode {
  final String id;
  final String label;
  final double value;
  final Color color;
  final int column;

  const SankeyNode({
    required this.id,
    required this.label,
    required this.value,
    required this.color,
    required this.column,
  });
}

class SankeyLink {
  static const epsilon = 1e-6;

  final String from;
  final String to;
  final double value;

  const SankeyLink({required this.from, required this.to, required this.value});

  static List<SankeyLink> pour(List<SankeyNode> sources, List<SankeyNode> targets) {
    final result = <SankeyLink>[];
    var i = 0;
    var j = 0;
    var source = sources.isNotEmpty ? sources.first.value : 0.0;
    var target = targets.isNotEmpty ? targets.first.value : 0.0;
    while (i < sources.length && j < targets.length) {
      final value = source < target ? source : target;
      if (value > epsilon) {
        result.add(SankeyLink(from: sources[i].id, to: targets[j].id, value: value));
      }
      source -= value;
      target -= value;
      if (source <= epsilon && ++i < sources.length) {
        source = sources[i].value;
      }
      if (target <= epsilon && ++j < targets.length) {
        target = targets[j].value;
      }
    }
    return result;
  }
}
