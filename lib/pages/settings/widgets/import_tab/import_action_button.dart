// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

class ImportActionButton extends StatelessWidget {
  final String heroTag;
  final String title;
  final VoidCallback onPressed;

  const ImportActionButton({
    super.key,
    required this.heroTag,
    required this.title,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FloatingActionButton(
        heroTag: heroTag,
        onPressed: onPressed,
        tooltip: title,
        child: Text(title),
      ),
    );
  }
}
