// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/file_parser.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/form/list_selector.dart';
import 'package:app_finance/design/form/list_selector_item.dart';
import 'package:material_ui/material_ui.dart';

// Mapping of a file column to an attribute of a transaction
class ColumnMappingWidget extends StatelessWidget {
  final String column;
  final String value;
  final String? sample;
  final void Function(String value) onChange;

  const ColumnMappingWidget({
    super.key,
    required this.column,
    required this.value,
    required this.onChange,
    this.sample,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        ThemeHelper.hIndent2x,
        Text(AppLocale.labels.columnMap(column), style: textTheme.bodyLarge),
        if (sample != null && sample!.isNotEmpty)
          Text(
            '${AppLocale.labels.example}: $sample',
            style: textTheme.bodySmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ListSelector<ListSelectorItem>(
          options: FileParser.getMappingTypes(),
          value: ListSelectorItem(id: value, name: ''),
          hintText: AppLocale.labels.columnMapTooltip(column),
          setState: (item) => onChange(item?.id ?? ''),
        ),
      ],
    );
  }
}
