// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:flutter_gherkin_wrapper/flutter_gherkin_wrapper.dart';
import 'package:flutter_test/flutter_test.dart';
// ignore: depend_on_referenced_packages
import 'package:gherkin/gherkin.dart';

import '../../../screen_capture.dart';

class TapDefinedButton extends When1WithWorld<String, World> {
  @override
  RegExp get pattern => RegExp(r"I tap {string} button");

  @override
  Future<void> executeStep(String name) async {
    ScreenCapture.seize(runtimeType.toString());
    final btn = find.byTooltip(name);
    for (var attempt = 0; attempt < 50 && btn.evaluate().isEmpty; attempt++) {
      await FileRunner.tester.pump(const Duration(milliseconds: 100));
    }
    final hitTestable = btn.hitTestable();
    expectSync(hitTestable, findsWidgets);
    final action = hitTestable.last;
    await FileRunner.tester.ensureVisible(action);
    await FileRunner.tester.tap(action, warnIfMissed: false);
    await FileRunner.tester.pumpAndSettle(const Duration(milliseconds: 400));
    ScreenCapture.seize(runtimeType.toString());
  }
}
