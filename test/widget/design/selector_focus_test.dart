// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/focus_controller.dart';
import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/design/form/list_selector.dart';
import 'package:app_finance/design/form/list_selector_item.dart';
import 'package:app_finance/design/form/simple_input.dart';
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

  testWidgets('focuses the next empty input after returning from the selector', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final title = TextEditingController();
    final description = TextEditingController();
    final options = [ListSelectorItem(id: 'a', name: 'Alpha'), ListSelectorItem(id: 'b', name: 'Beta')];
    ListSelectorItem? value;
    final rebuild = ValueNotifier(0);

    await tester.pumpWidget(ChangeNotifierProvider(
      create: (_) => AppDesign(),
      child: MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => ValueListenableBuilder(
              valueListenable: rebuild,
              builder: (_, __, ___) => SingleScrollWrapper(
                controller: focus,
                child: Column(key: ValueKey(rebuild.value), children: [
                  ListSelector(
                    options: options,
                    value: value,
                    hintText: 'Type',
                    setState: (v) => setState(() => value = v),
                  ),
                  SimpleInput(controller: title, tooltip: 'Title'),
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
    expect(field(0).widget.focusNode.hasPrimaryFocus, isTrue);

    tester.testTextInput.log.clear();
    await tester.tap(find.text('Type'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    // Keyboard is not hidden while switching to the search input
    expect(tester.testTextInput.log.map((e) => e.method), isNot(contains('TextInput.hide')));
    expect(tester.testTextInput.isVisible, isTrue);
    // Keyboard requests sent during the route transition might be dropped by the platform
    tester.testTextInput.log.clear();
    await tester.pumpAndSettle();
    expect(tester.testTextInput.log.map((e) => e.method), contains('TextInput.show'));
    final search = tester.state<EditableTextState>(find.byType(EditableText));
    expect(search.widget.controller, isNot(same(title)));
    expect(search.widget.focusNode.hasPrimaryFocus, isTrue);
    expect(FocusManager.instance.primaryFocus, same(search.widget.focusNode));
    expect(tester.testTextInput.isVisible, isTrue);
    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(FocusManager.instance.primaryFocus, same(search.widget.focusNode));
    await tester.tap(find.text('Beta'));
    await tester.pumpAndSettle();
    expect(value?.id, 'b');
    expect(field(0).widget.focusNode.hasPrimaryFocus, isTrue);

    focus.dispose();
  });
}
