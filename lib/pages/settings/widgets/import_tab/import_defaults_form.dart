// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/storage/file_parser.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/form/list_selector.dart';
import 'package:app_finance/design/form/list_selector_item.dart';
import 'package:app_finance/design/wrapper/input_wrapper.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';
import 'package:material_ui/material_ui.dart';

// Default values of the attributes, that are not mapped to any column of the file
class ImportDefaultsForm extends StatelessWidget {
  final AppData state;
  final List<String> columnMap;
  final Map<String, String?> values;
  final void Function(String attr, String? value) onChange;

  const ImportDefaultsForm({
    super.key,
    required this.state,
    required this.columnMap,
    required this.values,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    final width = ThemeHelper.getWidth(context, 12);
    final textTheme = context.textTheme;
    final labels = AppLocale.labels;
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        if (!columnMap.contains(FileParser.attrAccountName)) ...[
          ThemeHelper.hIndent2x,
          InputWrapper(
            type: NamedInputType.accountSelector,
            title: labels.def('${labels.account}: ${labels.title}'),
            tooltip: labels.titleAccountTooltip,
            value: state.getByUuid(values[FileParser.attrAccountName] ?? ''),
            onChange: (value) => onChange(FileParser.attrAccountName, value?.uuid),
            width: width,
            state: state,
          ),
        ],
        if (!columnMap.contains(FileParser.attrCategoryName)) ...[
          ThemeHelper.hIndent2x,
          InputWrapper(
            type: NamedInputType.budgetSelector,
            title: labels.def('${labels.budget}: ${labels.title}'),
            tooltip: labels.titleBudgetTooltip,
            value: state.getByUuid(values[FileParser.attrCategoryName] ?? ''),
            onChange: (value) => onChange(FileParser.attrCategoryName, value?.uuid),
            width: width,
            state: state,
          ),
        ],
        if (!columnMap.contains(FileParser.attrBillType)) ...[
          ThemeHelper.hIndent2x,
          Text(labels.def('${labels.bill}: ${labels.billTypeTooltip}'), style: textTheme.bodyLarge),
          ListSelector<ListSelectorItem>(
            value: values[FileParser.attrBillType] != null
                ? ListSelectorItem(id: values[FileParser.attrBillType]!, name: '')
                : null,
            hintText: labels.billTypeTooltip,
            options: [
              ListSelectorItem(id: labels.bill, name: labels.bill),
              ListSelectorItem(id: labels.flowTypeInvoice, name: labels.flowTypeInvoice),
            ],
            setState: (value) => onChange(FileParser.attrBillType, value?.id),
          ),
        ],
        if (!columnMap.contains(FileParser.attrBillCurrency)) ...[
          ThemeHelper.hIndent2x,
          InputWrapper.currency(
            title: labels.def('${labels.bill}: ${labels.currency}'),
            value: CurrencyProvider.find(values[FileParser.attrBillCurrency]),
            onChange: (value) => onChange(FileParser.attrBillCurrency, value?.code),
          ),
        ],
      ],
    );
  }
}
