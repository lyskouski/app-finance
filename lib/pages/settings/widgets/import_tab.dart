// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/app_import_parser.dart';
import 'package:app_finance/_classes/storage/file_parser.dart';
import 'package:app_finance/_classes/storage/file_picker.dart';
import 'package:app_finance/_classes/storage/statement_parser.dart';
import 'package:app_finance/_classes/storage/transaction_log.dart';
import 'package:app_finance/_classes/controller/focus_controller.dart';
import 'package:app_finance/_classes/storage/transaction_log/export_excel.dart';
import 'package:app_finance/_classes/structure/interface_app_data.dart';
import 'package:app_finance/_classes/controller/date_format_helper.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/generic/loading_widget.dart';
import 'package:app_finance/design/wrapper/single_scroll_wrapper.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/import_mapping_form.dart';
import 'package:app_finance/pages/settings/widgets/import_tab/import_source_menu.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ImportTab extends StatefulWidget {
  const ImportTab({super.key});

  @override
  ImportTabState createState() => ImportTabState();
}

class ImportTabState extends State<ImportTab> {
  late FocusController focus;
  late AppData state;
  List<List<dynamic>>? fileContent;
  StringBuffer errorMessage = StringBuffer();
  String notice = '';
  List<String> columnMap = [];
  String? fileFormat;
  int pending = 0;
  bool isLoading = false;
  final dateFormat = TextEditingController(text: 'M/d/yyyy HH:mm');

  late Map<String, String?> attrValue = {
    FileParser.attrAccountName: AppPreferences.get(AppPreferences.prefAccount),
    FileParser.attrCategoryName: AppPreferences.get(AppPreferences.prefBudget),
    FileParser.attrBillCurrency: AppPreferences.get(AppPreferences.prefCurrency),
    FileParser.attrBillType: AppLocale.labels.bill,
  };

  @override
  void initState() {
    focus = FocusController();
    super.initState();
  }

  @override
  void dispose() {
    focus.dispose();
    dateFormat.dispose();
    super.dispose();
  }

  String get source => FilePicker.getTitle(fileFormat ?? '');

  void _detectDateFormat(int index) {
    final sample = fileContent!.last[index];
    if (sample != null) {
      dateFormat.text = DateFormatHelper().detectFormat([sample.toString()], AppLocale.code);
    }
  }

  Future<void> pickFile(String format) async {
    try {
      final picker = FilePicker([format]);
      final content = await picker.pickFile();
      if (!mounted) {
        return;
      }
      if (content == null || content.length < 2) {
        throw Exception(AppLocale.labels.missingContent);
      }
      setState(() {
        fileContent = content;
        fileFormat = format;
        pending = picker.pending;
        columnMap = picker.columnMap;
        if (StatementParser.isStatement(format)) {
          dateFormat.text = StatementParser.dateFormat;
        } else if (AppImportParser.isApp(format)) {
          dateFormat.text = AppImportParser.dateFormat;
        } else if (columnMap.contains(FileParser.attrBillDate)) {
          _detectDateFormat(columnMap.indexOf(FileParser.attrBillDate));
        }
      });
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => errorMessage.writeln(e.toString()));
    }
  }

  Future<void> parseFile() async {
    state.isLoading = true;
    fnSearch(AppDataType type, String value) => state.getList(type).where((e) => e.title == value).firstOrNull;
    fnAdd(InterfaceAppData item) {
      item = state.add(item);
      TransactionLog.save(item);
      return item;
    }

    final parser = FileParser(columnMap: columnMap, search: fnSearch, add: fnAdd, prediction: state.prediction);
    final def = {
      FileParser.attrAccountName: attrValue[FileParser.attrAccountName],
      FileParser.attrCategoryName: attrValue[FileParser.attrCategoryName],
      FileParser.attrBillCurrency: attrValue[FileParser.attrBillCurrency],
      FileParser.defDateFormat: dateFormat.text,
    };

    final format = fileFormat ?? '';
    final total = fileContent?.length ?? 0;
    var added = 0;
    var skipped = 0;
    for (int i = 1; i < total; i++) {
      try {
        dynamic newItem = await parser.parseFileLine(fileContent![i], def);
        if (newItem.uuid != null && state.getByUuid(newItem.uuid) != null) {
          skipped++;
          continue;
        }
        newItem = state.add(newItem, newItem.uuid);
        TransactionLog.save(newItem);
        added++;
      } catch (e) {
        if (!mounted) {
          return;
        }
        setState(() => errorMessage.writeln('[$i / $total] ${e.toString()}.'));
      }
    }
    await state.restate();
    if (!mounted) {
      return;
    }
    final isStatement = StatementParser.isStatement(format);
    setState(() {
      notice = [
        AppLocale.labels.integrationImported(added, isStatement ? pending : 0, skipped),
        if (AppImportParser.isApp(format) && pending > 0) AppLocale.labels.importNotImported(pending),
      ].join('\n');
      cancel();
    });
  }

  void cancel() {
    fileContent = null;
    fileFormat = null;
    pending = 0;
  }

  Future<void> exportFile() async {
    try {
      await ExportExcel(state).exportAll();
    } catch (e) {
      if (!mounted) {
        return;
      }
      setState(() => errorMessage.writeln(e.toString()));
    }
  }

  Future<void> wrapCall(Future<void> Function() callback) async {
    setState(() {
      isLoading = true;
      errorMessage.clear();
      notice = '';
    });
    await callback();
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) {
      return;
    }
    final isFinished = AppLocale.labels.processIsFinished;
    setState(() {
      isLoading = false;
      notice = [if (notice.isNotEmpty) notice, isFinished].join('\n');
    });
    if (notice == isFinished && errorMessage.isEmpty) {
      Future.delayed(const Duration(seconds: 2), () {
        if (mounted && notice == isFinished) {
          setState(() => notice = '');
        }
      });
    }
  }

  Widget _buildContent() {
    if (isLoading) {
      return Column(children: [
        SizedBox(height: ThemeHelper.getIndent(12)),
        LoadingWidget(isLoading: isLoading),
      ]);
    }
    if (fileContent == null) {
      return ImportSourceMenu(
        onPick: (format) => wrapCall(() => pickFile(format)),
        onExport: () => wrapCall(exportFile),
      );
    }
    return ImportMappingForm(
      state: state,
      source: source,
      content: fileContent!,
      columnMap: columnMap,
      values: attrValue,
      dateFormat: dateFormat,
      onMapping: (index, value) => setState(() {
        columnMap[index] = value;
        if (value == FileParser.attrBillDate) {
          _detectDateFormat(index);
        }
      }),
      onDefault: (attr, value) => setState(() => attrValue[attr] = value),
      onParse: () => wrapCall(parseFile),
      onCancel: () => setState(() {
        cancel();
        errorMessage.clear();
        notice = '';
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    return Consumer<AppData>(builder: (context, appState, _) {
      state = appState;
      return SingleScrollWrapper(
        controller: focus,
        child: Padding(
          padding: EdgeInsets.all(ThemeHelper.getIndent(2)),
          child: Column(
            crossAxisAlignment: AppDesign.getAlignment(),
            children: [
              ThemeHelper.hIndent2x,
              if (errorMessage.isNotEmpty)
                Text(errorMessage.toString(), style: textTheme.headlineMedium?.copyWith(color: colorScheme.error)),
              if (notice.isNotEmpty)
                Text(notice, style: textTheme.headlineMedium?.copyWith(color: colorScheme.inversePrimary)),
              if (errorMessage.isNotEmpty || notice.isNotEmpty) ThemeHelper.hIndent2x,
              _buildContent(),
            ],
          ),
        ),
      );
    });
  }
}
