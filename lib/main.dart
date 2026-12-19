// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:async';

import 'package:app_finance/_classes/controller/deep_link/deep_link_handler.dart';
import 'package:app_finance/_classes/controller/fallback_localization_delegate.dart';
import 'package:app_finance/_classes/herald/app_budget_positive.dart';
import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/herald/app_palette.dart';
import 'package:app_finance/_classes/herald/app_purchase.dart';
import 'package:app_finance/_classes/herald/app_sorting.dart';
import 'package:app_finance/_classes/herald/app_start_of_month.dart';
import 'package:app_finance/_classes/herald/app_sync.dart';
import 'package:app_finance/_classes/herald/app_theme.dart';
import 'package:app_finance/_classes/herald/app_start_of_week.dart';
import 'package:app_finance/_classes/herald/app_zoom.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_controller.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_source.dart';
import 'package:app_finance/_classes/integration/notification/notification_background.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/_classes/structure/navigation/app_page_route.dart';
import 'package:app_finance/_configs/custom_color_scheme.dart';
import 'package:app_finance/_configs/custom_text_theme.dart';
import 'package:app_finance/_configs/localization_delegates.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/structure/navigation/app_route.dart';
import 'package:app_finance/_configs/firebase_options.dart';
import 'package:app_finance/l10n/app_localization.dart';
import 'package:app_finance/pages/about/about_page.dart';
import 'package:app_finance/pages/account/account_add_page.dart';
import 'package:app_finance/pages/account/account_edit_page.dart';
import 'package:app_finance/pages/account/account_view_page.dart';
import 'package:app_finance/pages/account/account_page.dart';
import 'package:app_finance/pages/automation/automation_page.dart';
import 'package:app_finance/pages/automation/payment_add_page.dart';
import 'package:app_finance/pages/automation/payment_edit_page.dart';
import 'package:app_finance/pages/automation/payment_view_page.dart';
import 'package:app_finance/pages/bill/bill_add_page.dart';
import 'package:app_finance/pages/bill/bill_edit_page.dart';
import 'package:app_finance/pages/bill/bill_page.dart';
import 'package:app_finance/pages/bill/bill_scope_view_page.dart';
import 'package:app_finance/pages/bill/bill_search_page.dart';
import 'package:app_finance/pages/bill/bill_view_page.dart';
import 'package:app_finance/pages/budget/budget_page.dart';
import 'package:app_finance/pages/budget/budget_add_page.dart';
import 'package:app_finance/pages/budget/budget_edit_page.dart';
import 'package:app_finance/pages/budget/budget_view_page.dart';
import 'package:app_finance/pages/currency/currency_add_page.dart';
import 'package:app_finance/pages/currency/currency_page.dart';
import 'package:app_finance/pages/goal/goal_add_page.dart';
import 'package:app_finance/pages/goal/goal_edit_page.dart';
import 'package:app_finance/pages/goal/goal_page.dart';
import 'package:app_finance/pages/goal/goal_view_page.dart';
import 'package:app_finance/pages/integration/integration_page.dart';
import 'package:app_finance/pages/home/home_page.dart';
import 'package:app_finance/pages/invoice/invoice_edit_page.dart';
import 'package:app_finance/pages/invoice/invoice_page.dart';
import 'package:app_finance/pages/invoice/invoice_search_page.dart';
import 'package:app_finance/pages/invoice/invoice_transfer_page.dart';
import 'package:app_finance/pages/invoice/invoice_transfer_search_page.dart';
import 'package:app_finance/pages/invoice/invoice_view_page.dart';
import 'package:app_finance/pages/manager/manager_page.dart';
import 'package:app_finance/pages/metrics/metrics_page.dart';
import 'package:app_finance/pages/security/security_page.dart';
import 'package:app_finance/pages/settings/settings_page.dart';
import 'package:app_finance/pages/sorting_page.dart';
import 'package:app_finance/pages/start/start_page.dart';
import 'package:app_finance/pages/subscription/subscription_page.dart';
import 'package:app_finance/pages/tags/tags_page.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Background import of notifications on Android, started by the service `NotificationHeadless`
@pragma('vm:entry-point')
Future<void> notificationMain() => NotificationBackground.run();

void main() async {
  final FirebaseOptions? platform;
  if (kIsWeb || defaultTargetPlatform == TargetPlatform.iOS || defaultTargetPlatform == TargetPlatform.android) {
    platform = DefaultFirebaseOptions.currentPlatform;
  } else {
    platform = null;
  }
  runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();

    if (platform != null) {
      await _initializeFirebase(platform);
    }

    AppPreferences.pref = await SharedPreferences.getInstance();
    CurrencyDefaults.cache = AppPreferences.pref;
    await DeepLinkHandler.init();
    final appSync = AppSync();
    runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppSync>(
            create: (_) => appSync,
          ),
          ChangeNotifierProvider<AppData>(
            create: (_) => AppData(appSync),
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
        child: MyApp(platform: platform),
      ),
    );
  }, (error, stack) {
    try {
      if (platform != null && Firebase.apps.isNotEmpty) {
        if (kIsWeb) {
          FirebaseAnalytics.instance.logEvent(name: 'flutter-error', parameters: {'error': error.toString()});
        } else {
          FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        }
      }
    } catch (e) {
      // Skip Firebase logging
    }
    FlutterError.presentError(FlutterErrorDetails(exception: error, stack: stack));
    // SystemNavigator.pop();
  });
}

Future<void> _initializeFirebase(FirebaseOptions options) async {
  try {
    await Firebase.initializeApp(options: options).timeout(const Duration(seconds: 10));
    // Enable Crashlytics only after the app is ready, otherwise any
    // FirebaseCrashlytics call throws [core/no-app].
    if (!kIsWeb) {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(true);
    }
    FirebaseAnalytics.instance.logAppOpen();
    PlatformDispatcher.instance.onError = (error, stack) {
      if (kIsWeb) {
        FirebaseAnalytics.instance.logEvent(
          name: 'platform-error',
          parameters: {'error': error.toString(), 'trace': stack.toString()},
        );
      } else {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      }
      return true;
    };
    if (kIsWeb) {
      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        FirebaseAnalytics.instance.logEvent(name: 'flutter-error', parameters: {'error': details.toString()});
      };
    } else {
      FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    }
  } catch (error, stack) {
    FlutterError.presentError(FlutterErrorDetails(exception: error, stack: stack));
  }
}

class MyApp extends StatefulWidget {
  final FirebaseOptions? platform;
  const MyApp({super.key, this.platform});

  @override
  MyAppState createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    McpController.restore(() => AppDataSource(context.read<AppData>()));
  }

  WidgetBuilder? getPage(String route, Object? arguments) {
    AppRoute.current = route;
    final args = arguments as Map<String, dynamic>?;
    final String key = args?['uuid'] ?? args?['search'] ?? ''; // TBD: deprecated
    final String uuid = args?['uuid'] ?? '';
    final String search = args?['search'] ?? '';
    final int focus = args?['focus'] ?? 1;
    if (widget.platform != null) {
      try {
        if (Firebase.apps.isNotEmpty) {
          FirebaseAnalytics.instance.logScreenView(
            screenName: route,
            parameters: args?.cast(),
          );
        }
      } catch (e) {
        // Skip Firebase logging
      }
    }

    Widget router(String route) => switch (route) {
          AppRoute.aboutRoute => AboutPage(search: key),
          AppRoute.accountRoute => const AccountPage(),
          AppRoute.accountAddRoute => const AccountAddPage(),
          AppRoute.accountViewRoute => AccountViewPage(uuid: key),
          AppRoute.accountSearchRoute => AccountPage(search: key),
          AppRoute.accountEditRoute => AccountEditPage(uuid: key),
          AppRoute.automationRoute => const AutomationPage(),
          AppRoute.automationPaymentRoute => const PaymentAddPage(),
          AppRoute.automationPaymentViewRoute => PaymentViewPage(uuid: key),
          AppRoute.automationPaymentEditRoute => PaymentEditPage(uuid: key),
          AppRoute.billRoute => const BillPage(),
          AppRoute.billAddRoute => BillAddPage(focus: focus),
          AppRoute.billViewRoute => BillViewPage(uuid: key),
          AppRoute.billEditRoute => BillEditPage(uuid: key),
          AppRoute.billSearchRoute => BillSearchPage(),
          AppRoute.billScopeViewRoute => BillScopeViewPage(search: search, uuid: uuid),
          AppRoute.budgetRoute => const BudgetPage(),
          AppRoute.budgetAddRoute => const BudgetAddPage(),
          AppRoute.budgetViewRoute => BudgetViewPage(uuid: key),
          AppRoute.budgetSearchRoute => BudgetPage(search: key),
          AppRoute.budgetEditRoute => BudgetEditPage(uuid: key),
          AppRoute.currencyRoute => const CurrencyPage(),
          AppRoute.currencyAddRoute => const CurrencyAddPage(),
          AppRoute.goalRoute => const GoalPage(),
          AppRoute.goalAddRoute => const GoalAddPage(),
          AppRoute.goalViewRoute => GoalViewPage(uuid: key),
          AppRoute.goalEditRoute => GoalEditPage(uuid: key),
          AppRoute.invoiceRoute => InvoicePage(),
          AppRoute.invoiceViewRoute => InvoiceViewPage(uuid: key),
          AppRoute.invoiceEditRoute => InvoiceEditPage(uuid: key),
          AppRoute.invoiceSearchRoute => InvoiceSearchPage(),
          AppRoute.invoiceTransferRoute => InvoiceTransferPage(),
          AppRoute.invoiceTransferSearchRoute => InvoiceTransferSearchPage(),
          AppRoute.integrationRoute => const IntegrationPage(),
          AppRoute.homeRoute => const HomePage(),
          AppRoute.managerRoute => const ManagerPage(),
          AppRoute.metricsRoute => const MetricsPage(),
          AppRoute.metricsSearchRoute => MetricsPage(search: key),
          AppRoute.securityRoute => const SecurityPage(),
          AppRoute.settingsRoute => const SettingsPage(),
          AppRoute.startRoute => const StartPage(),
          AppRoute.subscriptionRoute => const SubscriptionPage(),
          AppRoute.sortingRoute => const SortingPage(),
          AppRoute.tagsRoute => TagsPage(search: search),
          _ => const HomePage(),
        };
    return (_) => Directionality(
          textDirection: TextDirection.ltr,
          child: router(route),
        );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.watch<AppPalette>().value;
    final text = Theme.of(context).textTheme.withCustom(palette, Brightness.light);
    final textDark = Theme.of(context).textTheme.withCustom(palette, Brightness.dark);
    final sheet = Theme.of(context).bottomSheetTheme.copyWith(
          constraints: const BoxConstraints(maxWidth: double.infinity),
        );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: [
        ...appLocalizationsDelegates,
        FallbackLocalizationDelegate(),
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      locale: context.watch<AppLocale>().value,
      theme: ThemeData(
        colorScheme: const ColorScheme.light().withCustom(palette),
        floatingActionButtonTheme: const FloatingActionButtonThemeData().withCustom(palette, Brightness.light),
        brightness: Brightness.light,
        textTheme: text,
        datePickerTheme: DatePickerTheme.of(context).withCustom(palette, text, Brightness.light),
        timePickerTheme: TimePickerTheme.of(context).withCustom(palette, text, Brightness.light),
        dividerTheme: CustomDividerTheme(palette, Brightness.light),
        bottomSheetTheme: sheet,
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: const ColorScheme.dark().withCustom(palette),
        floatingActionButtonTheme: const FloatingActionButtonThemeData().withCustom(palette, Brightness.dark),
        brightness: Brightness.dark,
        textTheme: textDark,
        datePickerTheme: DatePickerTheme.of(context).withCustom(palette, textDark, Brightness.dark),
        timePickerTheme: TimePickerTheme.of(context).withCustom(palette, textDark, Brightness.dark),
        dividerTheme: CustomDividerTheme(palette, Brightness.dark),
        bottomSheetTheme: sheet,
        useMaterial3: true,
      ),
      themeMode: context.watch<AppTheme>().value,
      home: const Directionality(
        textDirection: TextDirection.ltr,
        child: HomePage(),
      ),
      onGenerateRoute: (settings) => AppPageRoute(builder: getPage(settings.name ?? '', settings.arguments)!),
    );
  }
}
