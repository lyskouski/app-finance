// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/form/simple_input.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/column_mapping_widget.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/import_action_button.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/import_defaults_form.dart';
import 'package:app_finance/pages/settings/widgets/recover_tab/date_time_helper_widget.dart';
import 'package:app_finance/pages/settings/widgets/recover_tab/nav_button_widget.dart';
import 'package:material_ui/material_ui.dart';

// Mapping of the picked file onto transactions, before they are parsed
class ImportMappingForm extends StatelessWidget {
  final AppData state;
  final String source;
  final List<List<dynamic>> content;
  final List<String> columnMap;
  final Map<String, String?> values;
  final TextEditingController dateFormat;
  final void Function(int index, String value) onMapping;
  final void Function(String attr, String? value) onDefault;
  final VoidCallback onParse;
  final VoidCallback onCancel;

  const ImportMappingForm({
    super.key,
    required this.state,
    required this.source,
    required this.content,
    required this.columnMap,
    required this.values,
    required this.dateFormat,
    required this.onMapping,
    required this.onDefault,
    required this.onParse,
    required this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    final header = content.first;
    final sample = content.length > 1 ? content[1] : const [];
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        NavButtonWidget<String>(
          name: source,
          nav: source,
          icon: Icons.arrow_left,
          callback: (_) => onCancel(),
        ),
        for (int index = 0; index < header.length; index++)
          ColumnMappingWidget(
            column: header[index].toString(),
            value: columnMap[index],
            sample: index < sample.length ? sample[index]?.toString() : null,
            onChange: (value) => onMapping(index, value),
          ),
        ThemeHelper.hIndent2x,
        const Divider(),
        ImportDefaultsForm(
          state: state,
          columnMap: columnMap,
          values: values,
          onChange: onDefault,
        ),
        ThemeHelper.hIndent4x,
        Text(AppLocale.labels.dateFormat, style: context.textTheme.bodyLarge),
        SimpleInput(controller: dateFormat),
        const DateTimeHelperWidget(),
        ThemeHelper.hIndent4x,
        ImportActionButton(
          heroTag: 'import_tab_parse',
          title: AppLocale.labels.parseFile,
          onPressed: onParse,
        ),
      ],
    );
  }
}
