// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/pages/settings/widgets/recover_tab/nav_button_widget.dart';
import 'package:material_ui/material_ui.dart';

// Group of the sources (formats) with a headline and a hint
class ImportSectionWidget extends StatelessWidget {
  final String title;
  final String hint;
  final List<String> formats;
  final String Function(String format) getName;
  final void Function(String format) onTap;

  const ImportSectionWidget({
    super.key,
    required this.title,
    required this.hint,
    required this.formats,
    required this.getName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        Text(title, style: textTheme.headlineSmall),
        ThemeHelper.hIndent,
        Text(hint, style: textTheme.bodyMedium),
        for (final format in formats) ...[
          ThemeHelper.hIndent2x,
          NavButtonWidget<String>(
            name: getName(format),
            nav: format,
            callback: onTap,
          ),
        ],
      ],
    );
  }
}
