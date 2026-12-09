// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:io' as io;
import 'package:app_finance/_classes/herald/app_budget_positive.dart';
import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_purchase.dart';
import 'package:app_finance/_classes/herald/app_sorting.dart';
import 'package:app_finance/_classes/herald/app_start_of_month.dart';
import 'package:app_finance/_classes/herald/app_start_of_week.dart';
import 'package:app_finance/_classes/storage/transaction_log/abstract_storage.dart';
import 'package:app_finance/_configs/custom_text_theme.dart';
import 'package:app_finance/_configs/localization_delegates.dart';
import 'package:app_finance/_classes/herald/app_palette.dart';
import 'package:app_finance/_classes/herald/app_sync.dart';
import 'package:app_finance/_classes/herald/app_zoom.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/herald/app_theme.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/l10n/app_localization.dart';
import 'package:app_finance/main.dart';
import 'package:dart_class_wrapper/dart_class_wrapper.dart';
import 'package:file/file.dart';
import 'package:file/local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mockito/annotations.dart';
import 'package:platform/testing.dart';
import 'package:provider/provider.dart';
import 'package:platform/platform.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'screen_capture.dart';

@GenerateNiceMocks([MockSpec<SharedPreferences>()])
import 'pump_main.mocks.dart';
@GenerateWithMethodSetters([MockSharedPreferences])
import 'pump_main.wrapper.dart';

class PumpMain {
  static const path = './coverage/data';
  static const FileSystem fs = LocalFileSystem();
  static const Platform platform = Platform();

  static Future<void> init(WidgetTester tester, [bool isIntegration = false]) async {
    final pumpMain = PumpMain();
    final basePath = isIntegration ? '${io.Directory.systemTemp.path}/fingrom-tests' : path;
    final tmp = '$basePath/${UniqueKey()}';
    wrapProvider(tester, 'plugins.flutter.io/path_provider', tmp);
    io.File('$tmp/${AbstractStorage.filePath}').createSync(recursive: true);
    await initFonts(tester);
    await initPref(isIntegration);
    await pumpMain.initMain(tester, isIntegration);
  }

  static bool _isFontLoaded = false;

  static Future<void> initFonts(WidgetTester tester) async {
    if (_isFontLoaded) return;
    _isFontLoaded = true;
    await tester.runAsync(() async {
      await _initFont('Abel-Regular');
      await _initFont('RobotoCondensed-Regular');
      // await _initFont('MaterialIcons-Regular');
      for (final brightness in Brightness.values) {
        ThemeData(brightness: brightness).textTheme.withCustom('', brightness);
      }
      await GoogleFonts.pendingFonts();
    });
    final binding = tester.binding;
    SystemChannels.system.setMessageHandler((dynamic message) async {
      if (message is Map && message['type'] == 'fontsChange') {
        return;
      }
      return binding.handleSystemMessage(message as Object);
    });
  }

  static Future<bool> _initFont(String name) async {
    try {
      final root = fs.directory(platform.nativePlatform!.environment['FLUTTER_ROOT']).path.replaceAll('\\', '/');
      final scope = [
        'assets/fonts/$name.ttf',
        'assets/fonts/$name.otf',
        '$root/bin/cache/artifacts/material_fonts/$name.otf',
      ];
      final path = scope.firstWhere((path) => io.File(path).existsSync(), orElse: () => '');
      if (path.isNotEmpty) {
        final Future<ByteData> fontData = rootBundle.load(path);
        final FontLoader fontLoader = FontLoader(name)..addFont(fontData);
        await fontLoader.load();
        return true;
      }
    } catch (e) {
      // Font loading failed, tests will use fallback fonts
      print('Warning: Failed to load font $name, using fallback fonts');
    }
    return false;
  }

  static Future<void> initPaint(WidgetTester tester, CustomPainter paint, [Size size = const Size(320, 240)]) async {
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;

    await initFonts(tester);
    await initPref(false);

    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(
          brightness: Brightness.light,
          textTheme: ThemeData.light().textTheme.withCustom('', Brightness.light),
          useMaterial3: true,
        ),
        home: CustomPaint(
          size: size,
          painter: paint,
        ),
      ),
    );
  }

  AppData getStore(AppSync appSync, bool isIntegration) {
    final appData = AppData(appSync);
    if (!isIntegration) {
      appData.isLoading = false;
    }
    return appData;
  }

  static void cleanUpData({Duration age = const Duration(hours: 1)}) {
    final dir = io.Directory(path);
    if (!dir.existsSync()) {
      return;
    }
    final boundary = DateTime.now().subtract(age);
    for (final entity in dir.listSync()) {
      try {
        if (entity.statSync().modified.isBefore(boundary)) {
          entity.deleteSync(recursive: true);
        }
      } on io.FileSystemException {
        // Removed meanwhile by another test file
      }
    }
  }

  static void wrapProvider(WidgetTester tester, String channel, String output) {
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      MethodChannel(channel),
      (MethodCall methodCall) => Future.value(output),
    );
  }

  static Future<void> initPref(bool isIntegration) async {
    if (isIntegration) {
      AppPreferences.pref = await SharedPreferences.getInstance();
      await AppPreferences.set(AppPreferences.prefCurrency, 'USD');
      await AppPreferences.clear(AppPreferences.prefPeer);
      await AppPreferences.clear(AppPreferences.prefP2P);
    } else {
      final pref = WrapperMockSharedPreferences();
      pref.mockGetString = (value) => switch (value) {
            AppPreferences.prefCurrency => 'USD',
            AppPreferences.prefLocale => 'en',
            AppPreferences.prefPrivacyPolicy => '',
            AppPreferences.prefVersion => '1.0',
            _ => null,
          };
      AppPreferences.pref = pref;
    }
  }

  Widget getApp(Widget home, bool isIntegration) {
    final appSync = AppSync();
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AppSync>(
          create: (_) => appSync,
        ),
        ChangeNotifierProvider<AppData>(
          create: (_) => getStore(appSync, isIntegration),
        ),
        ChangeNotifierProvider<AppTheme>(
          create: (_) => AppTheme(ThemeMode.system),
        ),
        ChangeNotifierProvider<AppLocale>(
          create: (_) => AppLocale(),
        ),
        ChangeNotifierProvider<AppDesign>(
          create: (_) => AppDesign(),
        ),
        ChangeNotifierProvider<AppZoom>(
          create: (_) => AppZoom(),
        ),
        ChangeNotifierProvider<AppPalette>(
          create: (_) => AppPalette(),
        ),
        ChangeNotifierProvider<AppPurchase>(
          create: (_) => AppPurchase(),
        ),
        ChangeNotifierProvider<AppStartOfWeek>(
          create: (_) => AppStartOfWeek(),
        ),
        ChangeNotifierProvider<AppStartOfMonth>(
          create: (_) => AppStartOfMonth(),
        ),
        ChangeNotifierProvider<AppSorting>(
          create: (_) => AppSorting(),
        ),
        ChangeNotifierProvider<AppBudgetPositive>(
          create: (_) => AppBudgetPositive(),
        ),
      ],
      child: home,
    );
  }

  Future<void> initMain(WidgetTester tester, bool isIntegration) async {
    await tester.pumpWidget(getApp(
      RepaintBoundary(
        key: ScreenCapture.getKey(),
        child: const MyApp(),
      ),
      isIntegration,
    ));
  }
}
