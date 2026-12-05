// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/focus_controller.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/design/form/simple_input.dart';
import 'package:app_finance/design/form/tags_input.dart';
import 'package:app_finance/design/wrapper/single_scroll_wrapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../pump_main.dart';

void main() {
  late ValueNotifier<List<String>> controller;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    AppPreferences.pref = await SharedPreferences.getInstance();
  });

  Future<void> pump(WidgetTester tester) async {
    await PumpMain.initFonts(tester);
    controller = ValueNotifier(['balance', 'limit']);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: TagsInput(
          title: 'Keywords',
          tooltip: 'Press Enter',
          controller: controller,
          defaults: const ['balance', 'limit'],
          normalize: (value) => value.trim().toLowerCase(),
        ),
      ),
    ));
  }

  testWidgets('adds tags by Enter and removes them by the icon', (tester) async {
    await pump(tester);
    expect(find.byType(InputChip), findsNWidgets(2));
    expect(find.byIcon(Icons.restart_alt), findsNothing);

    await tester.enterText(find.byType(TextField), ' Remaining ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    expect(controller.value, ['balance', 'limit', 'remaining']);
    expect(find.text('remaining'), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).controller!.text, isEmpty);

    // Duplicates are ignored, comma separates tags
    await tester.enterText(find.byType(TextField), 'limit, credit,');
    await tester.pump();
    expect(controller.value, ['balance', 'limit', 'remaining', 'credit']);

    await tester
        .tap(find.descendant(of: find.byKey(const ValueKey('tag_balance')), matching: find.byIcon(Icons.close)));
    await tester.pump();
    expect(controller.value, ['limit', 'remaining', 'credit']);

    await tester.tap(find.byIcon(Icons.restart_alt));
    await tester.pump();
    expect(controller.value, ['balance', 'limit']);
    await tester.pumpAndSettle();
  });

  testWidgets('keeps focus within a form with an empty input', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final amount = TextEditingController(text: '10');
    final description = TextEditingController();
    final rebuild = ValueNotifier(0);
    controller = ValueNotifier([]);
    // Form is rebuilt on any change (keyboard appearance, setState of the page)
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: ValueListenableBuilder(
          valueListenable: rebuild,
          builder: (_, value, __) => SingleScrollWrapper(
            controller: focus,
            child: Column(children: [
              SimpleInput(controller: amount, tooltip: 'Amount'),
              SimpleInput(key: ValueKey('description$value'), controller: description, tooltip: 'Description'),
              TagsInput(title: 'Tags', controller: controller),
            ]),
          ),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));

    final tags = find.descendant(of: find.byType(TagsInput), matching: find.byType(TextField));
    await tester.tap(tags);
    await tester.pump();
    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.widget<TextField>(tags).focusNode!.hasFocus, isTrue);

    await tester.enterText(tags, 'travel');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    rebuild.value++;
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(controller.value, ['travel']);
    expect(tester.widget<TextField>(tags).focusNode!.hasFocus, isTrue);

    await tester.pumpAndSettle();
    focus.dispose();
  });

  testWidgets('jumps to the next element by Enter in the empty input', (tester) async {
    await PumpMain.initFonts(tester);
    FocusController.force = false;
    final focus = FocusController();
    final description = TextEditingController();
    controller = ValueNotifier(['travel']);
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: SingleScrollWrapper(
          controller: focus,
          child: Column(children: [
            TagsInput(title: 'Tags', controller: controller),
            SimpleInput(controller: description, tooltip: 'Description'),
          ]),
        ),
      ),
    ));
    await tester.pump(const Duration(milliseconds: 400));

    final tags = find.descendant(of: find.byType(TagsInput), matching: find.byType(TextField));
    await tester.tap(tags);
    await tester.pump();
    expect(tester.widget<TextField>(tags).focusNode!.hasFocus, isTrue);

    await tester.enterText(tags, ' ');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(controller.value, ['travel']);
    final next =
        tester.widget<TextField>(find.descendant(of: find.byType(SimpleInput), matching: find.byType(TextField)));
    expect(next.focusNode!.hasPrimaryFocus, isTrue);

    await tester.pumpAndSettle();
    focus.dispose();
  });
}
