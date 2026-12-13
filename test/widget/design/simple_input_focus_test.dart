// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/focus_controller.dart';
import 'package:app_finance/_classes/herald/app_zoom.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/design/form/simple_input.dart';
import 'package:app_finance/design/wrapper/input_controller_wrapper.dart';
import 'package:app_finance/design/wrapper/single_scroll_wrapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../pump_main.dart';

void main() {
  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    AppPreferences.pref = await SharedPreferences.getInstance();
  });

  testWidgets('switches focus from the auto-focused input to another one', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final title = TextEditingController(text: 'title');
    final amount = TextEditingController();
    final description = TextEditingController();
    final rebuild = ValueNotifier(0);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ValueListenableBuilder(
          valueListenable: rebuild,
          builder: (_, __, ___) => SingleScrollWrapper(
            controller: focus,
            child: Column(children: [
              SimpleInput(controller: title, tooltip: 'Title'),
              SimpleInput(controller: amount, tooltip: 'Amount'),
              SimpleInput(controller: description, tooltip: 'Description'),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));
    EditableTextState field(int idx) => tester.stateList<EditableTextState>(find.byType(EditableText)).elementAt(idx);
    expect(field(1).widget.focusNode.hasPrimaryFocus, isTrue);

    final node = field(1).widget.focusNode;
    rebuild.value++;
    await tester.pump();
    expect(field(1).widget.focusNode, same(node));

    await tester.tap(find.byType(TextField).at(2));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(field(2).widget.focusNode.hasPrimaryFocus, isTrue);
    expect(field(1).widget.focusNode.hasFocus, isFalse);
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 260));
      expect(field(1).renderEditable.showCursor.value, isFalse);
    }

    await tester.pumpAndSettle();
    focus.dispose();
  });

  testWidgets('does not re-run auto-focus on rebuilds after the focus is lost', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final amount = TextEditingController();
    final description = TextEditingController();
    final rebuild = ValueNotifier(0);

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ValueListenableBuilder(
          valueListenable: rebuild,
          builder: (_, __, ___) => SingleScrollWrapper(
            controller: focus,
            child: Column(children: [
              SimpleInput(controller: amount, tooltip: 'Amount'),
              SimpleInput(controller: description, tooltip: 'Description'),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));
    EditableTextState field(int idx) => tester.stateList<EditableTextState>(find.byType(EditableText)).elementAt(idx);
    expect(field(1).widget.focusNode.hasPrimaryFocus, isTrue);

    for (var i = 0; i < 3; i++) {
      FocusManager.instance.primaryFocus?.unfocus();
      rebuild.value++;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(field(0).widget.focusNode.hasFocus, isFalse);
      expect(field(1).widget.focusNode.hasFocus, isFalse);
    }

    await tester.pumpAndSettle();
    focus.dispose();
  });

  testWidgets('keyboard wrapper does not steal the focus from inputs on rebuilds', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final amount = TextEditingController(text: '12');
    final description = TextEditingController();
    final rebuild = ValueNotifier(0);

    await tester.pumpWidget(ChangeNotifierProvider<AppZoom>(
      create: (_) => AppZoom(),
      child: MaterialApp(
        home: Scaffold(
          body: ValueListenableBuilder(
            valueListenable: rebuild,
            builder: (_, __, ___) => InputControllerWrapper(
              child: SingleScrollWrapper(
                controller: focus,
                child: Column(children: [
                  SimpleInput(controller: amount, tooltip: 'Amount'),
                  SimpleInput(controller: description, tooltip: 'Description'),
                ]),
              ),
            ),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));
    EditableTextState field(int idx) => tester.stateList<EditableTextState>(find.byType(EditableText)).elementAt(idx);
    expect(field(1).widget.focusNode.hasPrimaryFocus, isTrue);

    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(field(1).widget.focusNode.hasPrimaryFocus, isTrue);

    await tester.tap(find.byType(TextField).at(0));
    await tester.pump();
    field(0).userUpdateTextEditingValue(
      const TextEditingValue(text: '12', selection: TextSelection(baseOffset: 0, extentOffset: 2)),
      SelectionChangedCause.drag,
    );
    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(field(0).widget.focusNode.hasPrimaryFocus, isTrue);
    expect(field(1).widget.focusNode.hasFocus, isFalse);
    expect(amount.selection, const TextSelection(baseOffset: 0, extentOffset: 2));

    await tester.pumpAndSettle();
    focus.dispose();
  });
}
