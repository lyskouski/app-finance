// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/app_import_parser.dart';
import 'package:app_finance/_classes/storage/file_picker.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/import_section_widget.dart';
import 'package:material_ui/material_ui.dart';

// Sources to import from (files and exports of other apps), and the export
class ImportSourceMenu extends StatelessWidget {
  static const exportFormat = 'xlsx';
  static const exportName = 'Microsoft Excel';

  final void Function(String format) onPick;
  final VoidCallback onExport;

  const ImportSourceMenu({
    super.key,
    required this.onPick,
    required this.onExport,
  });

  static Widget _divider() => const Column(children: [ThemeHelper.hIndent2x, Divider(), ThemeHelper.hIndent2x]);

  @override
  Widget build(BuildContext context) {
    final labels = AppLocale.labels;
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        ImportSectionWidget(
          title: labels.importFromFile,
          hint: labels.importFileHint,
          formats: FilePicker.fileFormats,
          getName: FilePicker.getTitle,
          onTap: onPick,
        ),
        _divider(),
        ImportSectionWidget(
          title: labels.importFromApp,
          hint: labels.importAppHint,
          formats: [for (final profile in AppImportParser.profiles) profile.id],
          getName: FilePicker.getTitle,
          onTap: onPick,
        ),
        _divider(),
        ImportSectionWidget(
          title: labels.exportToFile,
          hint: labels.exportFileHint,
          formats: const [exportFormat],
          getName: (format) => '$exportName (.$format)',
          onTap: (_) => onExport(),
        ),
      ],
    );
  }
}
