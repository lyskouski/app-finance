// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:flutter/foundation.dart';
import 'package:flutter_gherkin_wrapper/flutter_gherkin_wrapper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
// ignore: depend_on_referenced_packages
import 'package:gherkin/gherkin.dart';

import '../../test/e2e/e2e_test.list.dart';
import '../../test/pump_main.dart';
import '../../test/screen_capture.dart';

class FlutterReporter extends FileReporter {
  @override
  void printMessageLine(String message, [String? colour]) {
    debugPrint(message.replaceAll(RegExp(r'\x1B\[[0-?]*[ -/]*[@-~]'), ''));
  }

  @override
  void printMessage(String message, [String? colour]) {
    debugPrint(message.replaceAll(RegExp(r'\x1B\[[0-?]*[ -/]*[@-~]'), ''));
  }

  @override
  Future<void> onStepStarted(StartedMessage message) async {
    await FileRunner.tester.pump();
    ScreenCapture.seize(message.name);
  }
}

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    ScreenCapture.enableScreenCapture(false, (name, imageData) async {
      binding.reportData ??= <String, dynamic>{};
      final captures = binding.reportData!.putIfAbsent(
        'screen_captures',
        () => <Map<String, dynamic>>[],
      ) as List<dynamic>;
      captures.add(<String, dynamic>{
        'name': name,
        'bytes': imageData,
      });
    });
    ExecutableStepIterator.inject(classList);
  });

  testWidgets('Cover Starting Page', (WidgetTester tester) async {
    await binding.traceAction(
      () async {
        final pref = await SharedPreferences.getInstance();
        await pref.clear();
        await PumpMain.init(tester, true);
        final reporter = FlutterReporter();
        final step = await FileReader().getFromString('''
        @start
        Feature: Verify Initial Flow
          Scenario: Applying basic configuration through the start pages
            Given I am firstly opened the app
            When I tap "Close" button
            Then I can see "Initial Setup" component
            When I tap "Go Next" button
            Then I can see "Acknowledge (Go Next)" button
            When I tap "Acknowledge (Go Next)" button
            And I tap "Acknowledge (Go Next)" button
            And I tap "Save (Go Next)" button
            And I tap "Go Next" button
            Then I can see "Create new Account" button
            When I tap on 0 index of "ListSelector" fields
            And I tap "Bank Account" element
            And I enter "Starting Page Account" to "Enter Account Identifier" text field
            And I select "USD" from "CurrencySelector" with "Currency Type (Code)" tooltip
            And I enter "1000" to "Set Balance" text field
            And I tap "Create new Account" button
            And I tap "Go Next" button
            Then I can see "Create new Budget Category" button
            When I enter "Starting Page Budget" to "Enter Budget Category Name" text field
            And I select "EUR" from "CurrencySelector" with "Currency Type (Code)" tooltip
            And I enter "1000" to "Set Balance" text field
            When I tap "Create new Budget Category" button
            Then I can see "Accounts, total" component
            And I can see "Starting Page Account" component
            And I can see "Starting Page Budget" component
        ''', reporter);
        final runner = FileRunner(tester, reporter);
        final result = await runner.run(step);
        await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 10)));
        await tester.pump();
        expectSync(result, true);
      },
      reportKey: 'timeline',
    );
  });
}
