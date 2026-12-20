// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/storage/app_import_parser.dart';
import 'package:app_finance/_classes/storage/file_picker.dart';
import 'package:app_finance/_classes/structure/bill_app_data.dart';
import 'package:app_finance/pages/settings/widgets/import_tab.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../pump_main.dart';
import '../../unit/_classes/storage/app_import_parser_test.dart' show ivy;

void main() {
  testWidgets('Exports of other apps are imported once', (WidgetTester tester) async {
    await PumpMain.init(tester);
    final state = Provider.of<AppData>(tester.element(find.byType(Scaffold).first), listen: false);
    final bills = state.getList(AppDataType.bills, false).length;
    final invoices = state.getList(AppDataType.invoice, false).length;

    Navigator.of(tester.element(find.byType(Scaffold).first)).push(MaterialPageRoute(
      builder: (_) => const Scaffold(body: ImportTab()),
    ));
    await tester.pumpAndSettle();

    final tab = tester.state<ImportTabState>(find.byType(ImportTab));
    for (final profile in AppImportParser.profiles) {
      expect(find.text('${profile.name} (.csv)'), findsOneWidget);
    }

    Future<void> import() async {
      final picker = FilePicker(['ivy']);
      final rows = picker.parseApp('ivy', utf8.encode(ivy));
      // The picked file, as pickFile stores it
      tab.fileContent = rows;
      tab.columnMap = picker.columnMap;
      tab.fileFormat = 'ivy';
      tab.pending = picker.pending;
      tab.dateFormat.text = AppImportParser.dateFormat;
      tester.element(find.byType(ImportTab)).markNeedsBuild();
      await tester.pumpAndSettle();
      expect(find.text('Ivy Wallet (.csv)'), findsOneWidget);
      // wrapCall waits for timers: the fake clock of the test has to move on
      final done = tab.wrapCall(tab.parseFile);
      for (var i = 0; i < 20; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await done;
      await tester.pump();
    }

    await import();
    expect(find.textContaining('Imported: 2, skipped as already present: 0'), findsOneWidget);
    expect(find.textContaining('Not imported (transfers, planned or empty): 2'), findsOneWidget);
    expect(state.getList(AppDataType.bills, false).length, bills + 1);
    expect(state.getList(AppDataType.invoice, false).length, invoices + 1);
    final bill = state.getList(AppDataType.bills, false).whereType<BillAppData>().last;
    expect(bill.title, 'Coffee — Latte');
    expect(bill.details, 4.5);
    expect(bill.currency?.code, 'EUR');
    expect(bill.createdAt, DateTime(2024, 3, 1, 12, 30));
    expect(state.getByUuid(bill.account)?.title, 'Cash');
    expect(state.getByUuid(bill.category)?.title, 'Food');

    await import();
    expect(find.textContaining('Imported: 0, skipped as already present: 2'), findsOneWidget);
    expect(state.getList(AppDataType.bills, false).length, bills + 1);
    expect(state.getList(AppDataType.invoice, false).length, invoices + 1);
    await tester.pump(const Duration(seconds: 10));
  });
}
