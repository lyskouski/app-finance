import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localization_ar.dart';
import 'app_localization_az.dart';
import 'app_localization_be.dart';
import 'app_localization_cs.dart';
import 'app_localization_de.dart';
import 'app_localization_en.dart';
import 'app_localization_es.dart';
import 'app_localization_fa.dart';
import 'app_localization_fr.dart';
import 'app_localization_hi.dart';
import 'app_localization_id.dart';
import 'app_localization_it.dart';
import 'app_localization_ja.dart';
import 'app_localization_ka.dart';
import 'app_localization_ko.dart';
import 'app_localization_nl.dart';
import 'app_localization_pl.dart';
import 'app_localization_pt.dart';
import 'app_localization_ro.dart';
import 'app_localization_ru.dart';
import 'app_localization_tr.dart';
import 'app_localization_uk.dart';
import 'app_localization_uz.dart';
import 'app_localization_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localization.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('be'),
    Locale('uk'),
    Locale('pl'),
    Locale('pt'),
    Locale('fr'),
    Locale('de'),
    Locale('zh'),
    Locale('hi'),
    Locale('uz'),
    Locale('fa'),
    Locale('ar'),
    Locale('az'),
    Locale('ja'),
    Locale('es'),
    Locale('it'),
    Locale('tr'),
    Locale('ko'),
    Locale('nl'),
    Locale('cs'),
    Locale('ro'),
    Locale('ka'),
    Locale('id'),
    Locale('ru'),
    Locale('be', 'EU'),
    Locale('pt', 'BR'),
    Locale('zh', 'TW')
  ];

  /// No description provided for @a.
  ///
  /// In en, this message translates to:
  /// **'RUN `dart run grinder sort-translations --quiet` FOR ORDERING'**
  String get a;

  /// No description provided for @aboutHeadline.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutHeadline;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @accountFrom.
  ///
  /// In en, this message translates to:
  /// **'From Account'**
  String get accountFrom;

  /// No description provided for @accountHeadline.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get accountHeadline;

  /// No description provided for @accountTo.
  ///
  /// In en, this message translates to:
  /// **'To Account'**
  String get accountTo;

  /// No description provided for @accountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Accounts'**
  String get accountTooltip;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get accountType;

  /// No description provided for @accountTypeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Choose Account Type'**
  String get accountTypeTooltip;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @actualData.
  ///
  /// In en, this message translates to:
  /// **'Historical Data'**
  String get actualData;

  /// No description provided for @addAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get addAccountTooltip;

  /// No description provided for @addBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Budget Category'**
  String get addBudgetTooltip;

  /// No description provided for @addGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Goal'**
  String get addGoalTooltip;

  /// No description provided for @addMainTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add Bill , Income or Transfer'**
  String get addMainTooltip;

  /// No description provided for @afterNDays.
  ///
  /// In en, this message translates to:
  /// **'after {value} days'**
  String afterNDays(Object value);

  /// No description provided for @akahuAppToken.
  ///
  /// In en, this message translates to:
  /// **'App ID Token'**
  String get akahuAppToken;

  /// No description provided for @akahuDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of New Zealand banks connected to Akahu with your own free personal app. Akahu refreshes the data from the banks on its own schedule (daily), so the latest transactions may appear later. Access is read-only: no payments are made.'**
  String get akahuDescription;

  /// No description provided for @akahuHeadline.
  ///
  /// In en, this message translates to:
  /// **'Akahu Personal App (New Zealand)'**
  String get akahuHeadline;

  /// No description provided for @akahuInactive.
  ///
  /// In en, this message translates to:
  /// **'Akahu has lost the access to this account: reconnect it at my.akahu.nz/connections'**
  String get akahuInactive;

  /// No description provided for @akahuIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the App ID Token and the User Access Token'**
  String get akahuIncomplete;

  /// No description provided for @akahuRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh Data'**
  String get akahuRefresh;

  /// No description provided for @akahuRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Akahu has been asked to fetch new data from the banks: retry the import in a few minutes (at most once per hour)'**
  String get akahuRefreshed;

  /// No description provided for @akahuSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get the tokens:\n1. Sign up at my.akahu.nz and connect your banks\n2. Open the \"Developers\" page, accept the developer terms, and set up the multi-factor authentication\n3. Copy the App ID Token and the User Access Token\n4. Paste them below and press \"Connect\"'**
  String get akahuSteps;

  /// No description provided for @akahuTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shown on the \"Developers\" page of my.akahu.nz; stored encrypted'**
  String get akahuTokenTooltip;

  /// No description provided for @akahuUserToken.
  ///
  /// In en, this message translates to:
  /// **'User Access Token'**
  String get akahuUserToken;

  /// No description provided for @amountFrom.
  ///
  /// In en, this message translates to:
  /// **'From Amount'**
  String get amountFrom;

  /// No description provided for @amountTo.
  ///
  /// In en, this message translates to:
  /// **'To Amount'**
  String get amountTo;

  /// No description provided for @appBuild.
  ///
  /// In en, this message translates to:
  /// **'Build: {build}'**
  String appBuild(Object build);

  /// No description provided for @appInitHeadline.
  ///
  /// In en, this message translates to:
  /// **'Project Initialization'**
  String get appInitHeadline;

  /// No description provided for @appStartHeadline.
  ///
  /// In en, this message translates to:
  /// **'Initial Setup'**
  String get appStartHeadline;

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Fingrom'**
  String get appTitle;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version: {version}'**
  String appVersion(Object version);

  /// No description provided for @automationHeadline.
  ///
  /// In en, this message translates to:
  /// **'Automation'**
  String get automationHeadline;

  /// No description provided for @automationTypeDays.
  ///
  /// In en, this message translates to:
  /// **'after some days'**
  String get automationTypeDays;

  /// No description provided for @backTooltip.
  ///
  /// In en, this message translates to:
  /// **'Return back'**
  String get backTooltip;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Actual Balance'**
  String get balance;

  /// No description provided for @balanceDate.
  ///
  /// In en, this message translates to:
  /// **'Balance Date Update'**
  String get balanceDate;

  /// No description provided for @balanceDateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Outcomes and Incomes before this date won\'t affect the balance'**
  String get balanceDateTooltip;

  /// No description provided for @balanceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set Balance'**
  String get balanceTooltip;

  /// No description provided for @bankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank Account'**
  String get bankAccount;

  /// No description provided for @bill.
  ///
  /// In en, this message translates to:
  /// **'Bill'**
  String get bill;

  /// No description provided for @billHeadline.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get billHeadline;

  /// No description provided for @billSetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set Amount'**
  String get billSetTooltip;

  /// No description provided for @billSum.
  ///
  /// In en, this message translates to:
  /// **'Bills: {value}'**
  String billSum(Object value);

  /// No description provided for @billTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Bills'**
  String get billTooltip;

  /// No description provided for @billTypeTooltip.
  ///
  /// In en, this message translates to:
  /// **'[Type] Bill, Income or Transfer'**
  String get billTypeTooltip;

  /// No description provided for @brightnessTheme.
  ///
  /// In en, this message translates to:
  /// **'Brightness Theme'**
  String get brightnessTheme;

  /// No description provided for @btnAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get btnAdd;

  /// No description provided for @btnCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get btnCancel;

  /// No description provided for @btnConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get btnConfirm;

  /// No description provided for @btnMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get btnMore;

  /// No description provided for @budget.
  ///
  /// In en, this message translates to:
  /// **'Budget Category'**
  String get budget;

  /// No description provided for @budgetHeadline.
  ///
  /// In en, this message translates to:
  /// **'Budgets'**
  String get budgetHeadline;

  /// No description provided for @budgetLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit per Month'**
  String get budgetLimit;

  /// No description provided for @budgetLimitHeadline.
  ///
  /// In en, this message translates to:
  /// **'Limit Adjustments'**
  String get budgetLimitHeadline;

  /// No description provided for @budgetPositive.
  ///
  /// In en, this message translates to:
  /// **'Budget, Summary Handler'**
  String get budgetPositive;

  /// No description provided for @budgetPositiveOff.
  ///
  /// In en, this message translates to:
  /// **'Ignore negative values'**
  String get budgetPositiveOff;

  /// No description provided for @budgetPositiveOn.
  ///
  /// In en, this message translates to:
  /// **'Include negative values'**
  String get budgetPositiveOn;

  /// No description provided for @budgetRelativeLimit.
  ///
  /// In en, this message translates to:
  /// **'Relative Coefficient per Month'**
  String get budgetRelativeLimit;

  /// No description provided for @budgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Budget Types'**
  String get budgetTooltip;

  /// No description provided for @budgetType.
  ///
  /// In en, this message translates to:
  /// **'Budgeting Interval'**
  String get budgetType;

  /// No description provided for @budgetTypeAsIs.
  ///
  /// In en, this message translates to:
  /// **'Unlimited'**
  String get budgetTypeAsIs;

  /// No description provided for @budgetTypeFixed.
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get budgetTypeFixed;

  /// No description provided for @budgetTypeMonth.
  ///
  /// In en, this message translates to:
  /// **'monthly'**
  String get budgetTypeMonth;

  /// No description provided for @budgetTypeRelative.
  ///
  /// In en, this message translates to:
  /// **'Relative'**
  String get budgetTypeRelative;

  /// No description provided for @budgetTypeWeek.
  ///
  /// In en, this message translates to:
  /// **'weekly'**
  String get budgetTypeWeek;

  /// No description provided for @budgetTypeYear.
  ///
  /// In en, this message translates to:
  /// **'yearly'**
  String get budgetTypeYear;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @chartBarRace.
  ///
  /// In en, this message translates to:
  /// **'Bar Race for Categories'**
  String get chartBarRace;

  /// No description provided for @chartFlow.
  ///
  /// In en, this message translates to:
  /// **'Flow Chart: Income and Expenses by Categories'**
  String get chartFlow;

  /// No description provided for @chartFlowCarried.
  ///
  /// In en, this message translates to:
  /// **'Carried over'**
  String get chartFlowCarried;

  /// No description provided for @chartFlowDeficit.
  ///
  /// In en, this message translates to:
  /// **'Overspent'**
  String get chartFlowDeficit;

  /// No description provided for @chartFlowOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get chartFlowOther;

  /// No description provided for @chartFlowUnspent.
  ///
  /// In en, this message translates to:
  /// **'Unspent'**
  String get chartFlowUnspent;

  /// No description provided for @chartForecast.
  ///
  /// In en, this message translates to:
  /// **'Forecast Chart'**
  String get chartForecast;

  /// No description provided for @chartOHLC.
  ///
  /// In en, this message translates to:
  /// **'Candlestick (OHLC) Chart'**
  String get chartOHLC;

  /// No description provided for @chartYtdExpense.
  ///
  /// In en, this message translates to:
  /// **'YTD Expenses'**
  String get chartYtdExpense;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Drop Value'**
  String get clear;

  /// No description provided for @closeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeTooltip;

  /// No description provided for @closedAt.
  ///
  /// In en, this message translates to:
  /// **'Finished till Date'**
  String get closedAt;

  /// No description provided for @cmpChart.
  ///
  /// In en, this message translates to:
  /// **'Diagrams'**
  String get cmpChart;

  /// No description provided for @cmpRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent Items'**
  String get cmpRecent;

  /// No description provided for @cmpRecentCount.
  ///
  /// In en, this message translates to:
  /// **'List Size'**
  String get cmpRecentCount;

  /// No description provided for @coAuthor.
  ///
  /// In en, this message translates to:
  /// **'author'**
  String get coAuthor;

  /// No description provided for @coConsult.
  ///
  /// In en, this message translates to:
  /// **'advisor'**
  String get coConsult;

  /// No description provided for @coDeveloper.
  ///
  /// In en, this message translates to:
  /// **'developer'**
  String get coDeveloper;

  /// No description provided for @coNew.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get coNew;

  /// No description provided for @coPromoter.
  ///
  /// In en, this message translates to:
  /// **'promoter'**
  String get coPromoter;

  /// No description provided for @coTranslator.
  ///
  /// In en, this message translates to:
  /// **'translator'**
  String get coTranslator;

  /// No description provided for @coef.
  ///
  /// In en, this message translates to:
  /// **'coef.'**
  String get coef;

  /// No description provided for @collapse.
  ///
  /// In en, this message translates to:
  /// **'Collapse (Restore) Section'**
  String get collapse;

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @colorApp.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get colorApp;

  /// No description provided for @colorBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get colorBackground;

  /// No description provided for @colorDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get colorDark;

  /// No description provided for @colorInversePrimary.
  ///
  /// In en, this message translates to:
  /// **'Inverse Primary'**
  String get colorInversePrimary;

  /// No description provided for @colorInverseSurface.
  ///
  /// In en, this message translates to:
  /// **'Inverse Surface'**
  String get colorInverseSurface;

  /// No description provided for @colorLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get colorLight;

  /// No description provided for @colorOnInverseSurface.
  ///
  /// In en, this message translates to:
  /// **'On Inverse Surface'**
  String get colorOnInverseSurface;

  /// No description provided for @colorOnSecondary.
  ///
  /// In en, this message translates to:
  /// **'On Secondary'**
  String get colorOnSecondary;

  /// No description provided for @colorOnSecondaryContainer.
  ///
  /// In en, this message translates to:
  /// **'On Container'**
  String get colorOnSecondaryContainer;

  /// No description provided for @colorPrimary.
  ///
  /// In en, this message translates to:
  /// **'Primary'**
  String get colorPrimary;

  /// No description provided for @colorRestore.
  ///
  /// In en, this message translates to:
  /// **'Reset Palette'**
  String get colorRestore;

  /// No description provided for @colorSecondary.
  ///
  /// In en, this message translates to:
  /// **'Secondary'**
  String get colorSecondary;

  /// No description provided for @colorSystem.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get colorSystem;

  /// No description provided for @colorTheme.
  ///
  /// In en, this message translates to:
  /// **'Palette'**
  String get colorTheme;

  /// No description provided for @colorTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select a Color'**
  String get colorTooltip;

  /// No description provided for @colorType.
  ///
  /// In en, this message translates to:
  /// **'Color Type'**
  String get colorType;

  /// No description provided for @colorUser.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get colorUser;

  /// No description provided for @columnMap.
  ///
  /// In en, this message translates to:
  /// **'Mapping for Column \'{value}\''**
  String columnMap(Object value);

  /// No description provided for @columnMapTooltip.
  ///
  /// In en, this message translates to:
  /// **'\'{value}\' - Choose Column Mapping'**
  String columnMapTooltip(Object value);

  /// No description provided for @completeGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Complete Goal'**
  String get completeGoalTooltip;

  /// No description provided for @confirmHeader.
  ///
  /// In en, this message translates to:
  /// **'Confirm Action'**
  String get confirmHeader;

  /// No description provided for @confirmTooltip.
  ///
  /// In en, this message translates to:
  /// **'Are you sure? This action cannot be undone.'**
  String get confirmTooltip;

  /// No description provided for @contributors.
  ///
  /// In en, this message translates to:
  /// **'Contributors'**
  String get contributors;

  /// No description provided for @conversion.
  ///
  /// In en, this message translates to:
  /// **'Conversion'**
  String get conversion;

  /// No description provided for @conversionMessage.
  ///
  /// In en, this message translates to:
  /// **'Taken in {currency}'**
  String conversionMessage(Object currency);

  /// No description provided for @copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied to Clipboard'**
  String get copiedToClipboard;

  /// No description provided for @createAccountHeader.
  ///
  /// In en, this message translates to:
  /// **'Create new Account'**
  String get createAccountHeader;

  /// No description provided for @createAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create new Account'**
  String get createAccountTooltip;

  /// No description provided for @createBillHeader.
  ///
  /// In en, this message translates to:
  /// **'Create new Transaction'**
  String get createBillHeader;

  /// No description provided for @createBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Bill'**
  String get createBillTooltip;

  /// No description provided for @createBudgetHeader.
  ///
  /// In en, this message translates to:
  /// **'New Budget Category'**
  String get createBudgetHeader;

  /// No description provided for @createBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create new Budget Category'**
  String get createBudgetTooltip;

  /// No description provided for @createGoalHeader.
  ///
  /// In en, this message translates to:
  /// **'Create Goal'**
  String get createGoalHeader;

  /// No description provided for @createGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Goal'**
  String get createGoalTooltip;

  /// No description provided for @createIncomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Income'**
  String get createIncomeTooltip;

  /// No description provided for @createPaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add new Payment'**
  String get createPaymentTooltip;

  /// No description provided for @createTransferTooltip.
  ///
  /// In en, this message translates to:
  /// **'Create Transfer'**
  String get createTransferTooltip;

  /// No description provided for @credit.
  ///
  /// In en, this message translates to:
  /// **'Credit'**
  String get credit;

  /// No description provided for @creditCard.
  ///
  /// In en, this message translates to:
  /// **'Credit Card'**
  String get creditCard;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @currencyAddHeadline.
  ///
  /// In en, this message translates to:
  /// **'Currency Exchange'**
  String get currencyAddHeadline;

  /// No description provided for @currencyAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add Currency Exchange Rate'**
  String get currencyAddTooltip;

  /// No description provided for @currencyDefault.
  ///
  /// In en, this message translates to:
  /// **'Default Currency'**
  String get currencyDefault;

  /// No description provided for @currencyDistribution.
  ///
  /// In en, this message translates to:
  /// **'Distribution'**
  String get currencyDistribution;

  /// No description provided for @currencyExchange.
  ///
  /// In en, this message translates to:
  /// **'Currency Exchange: {from} -> {to}'**
  String currencyExchange(Object from, Object to);

  /// No description provided for @currencyHeadline.
  ///
  /// In en, this message translates to:
  /// **'Currencies'**
  String get currencyHeadline;

  /// No description provided for @currencyIn.
  ///
  /// In en, this message translates to:
  /// **'In {value}'**
  String currencyIn(Object value);

  /// No description provided for @currencyShort.
  ///
  /// In en, this message translates to:
  /// **'Curr.'**
  String get currencyShort;

  /// No description provided for @currencyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Currency Type (Code)'**
  String get currencyTooltip;

  /// No description provided for @currencyUpdateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Currencies Rate'**
  String get currencyUpdateTooltip;

  /// No description provided for @currentDate.
  ///
  /// In en, this message translates to:
  /// **'Current Date Pointer'**
  String get currentDate;

  /// No description provided for @customAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add Widget'**
  String get customAddTooltip;

  /// No description provided for @customDeleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Customization'**
  String get customDeleteTooltip;

  /// No description provided for @customSaveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save Customization'**
  String get customSaveTooltip;

  /// No description provided for @customizeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Customize Page'**
  String get customizeTooltip;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get darkMode;

  /// No description provided for @dateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date Format'**
  String get dateFormat;

  /// No description provided for @dateRange.
  ///
  /// In en, this message translates to:
  /// **'Date Range'**
  String get dateRange;

  /// No description provided for @dateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get dateTooltip;

  /// No description provided for @dayMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get dayMonday;

  /// No description provided for @daySaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get daySaturday;

  /// No description provided for @dayStartOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Start of Month'**
  String get dayStartOfMonth;

  /// No description provided for @dayStartOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Start of Week'**
  String get dayStartOfWeek;

  /// No description provided for @daySunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get daySunday;

  /// No description provided for @deactivateAction.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Password Protection'**
  String get deactivateAction;

  /// No description provided for @debitCard.
  ///
  /// In en, this message translates to:
  /// **'Debit Card'**
  String get debitCard;

  /// No description provided for @def.
  ///
  /// In en, this message translates to:
  /// **'Default Value for \'{value}\''**
  String def(Object value);

  /// No description provided for @deleteAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Account'**
  String get deleteAccountTooltip;

  /// No description provided for @deleteBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Bill'**
  String get deleteBillTooltip;

  /// No description provided for @deleteBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Deactivate Budget Category'**
  String get deleteBudgetTooltip;

  /// No description provided for @deleteGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Goal'**
  String get deleteGoalTooltip;

  /// No description provided for @deleteInvoiceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Invoice'**
  String get deleteInvoiceTooltip;

  /// No description provided for @deletePaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Payment'**
  String get deletePaymentTooltip;

  /// No description provided for @deleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteTooltip;

  /// No description provided for @deleteTransferTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete Transfer'**
  String get deleteTransferTooltip;

  /// No description provided for @deposit.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get deposit;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set Expense Details'**
  String get descriptionTooltip;

  /// No description provided for @design.
  ///
  /// In en, this message translates to:
  /// **'Design Mode (Culture Specific)'**
  String get design;

  /// No description provided for @designAsiaGeneral.
  ///
  /// In en, this message translates to:
  /// **'Asia General'**
  String get designAsiaGeneral;

  /// No description provided for @designGermany.
  ///
  /// In en, this message translates to:
  /// **'Germany'**
  String get designGermany;

  /// No description provided for @designGlobal.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get designGlobal;

  /// No description provided for @designRtlGeneral.
  ///
  /// In en, this message translates to:
  /// **'Right-to-Left Lettering'**
  String get designRtlGeneral;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @detailsTooltip.
  ///
  /// In en, this message translates to:
  /// **'****2345 - last 4 digits of number'**
  String get detailsTooltip;

  /// No description provided for @dtAm.
  ///
  /// In en, this message translates to:
  /// **'am'**
  String get dtAm;

  /// No description provided for @dtAmPm.
  ///
  /// In en, this message translates to:
  /// **'hour in am/pm (0~11)'**
  String get dtAmPm;

  /// No description provided for @dtDay.
  ///
  /// In en, this message translates to:
  /// **'day in month'**
  String get dtDay;

  /// No description provided for @dtEscape.
  ///
  /// In en, this message translates to:
  /// **'escape for text'**
  String get dtEscape;

  /// No description provided for @dtHalfHour.
  ///
  /// In en, this message translates to:
  /// **'hour in am/pm (1~12)'**
  String get dtHalfHour;

  /// No description provided for @dtHour.
  ///
  /// In en, this message translates to:
  /// **'hour in day (0~23)'**
  String get dtHour;

  /// No description provided for @dtMinute.
  ///
  /// In en, this message translates to:
  /// **'minute in hour'**
  String get dtMinute;

  /// No description provided for @dtMonth.
  ///
  /// In en, this message translates to:
  /// **'month in year'**
  String get dtMonth;

  /// No description provided for @dtNamedDay.
  ///
  /// In en, this message translates to:
  /// **'day of week'**
  String get dtNamedDay;

  /// No description provided for @dtPm.
  ///
  /// In en, this message translates to:
  /// **'pm'**
  String get dtPm;

  /// No description provided for @dtQuote.
  ///
  /// In en, this message translates to:
  /// **'single quote'**
  String get dtQuote;

  /// No description provided for @dtSecond.
  ///
  /// In en, this message translates to:
  /// **'second in minute'**
  String get dtSecond;

  /// No description provided for @dtYear.
  ///
  /// In en, this message translates to:
  /// **'year'**
  String get dtYear;

  /// No description provided for @editAccountHeader.
  ///
  /// In en, this message translates to:
  /// **'Update Account'**
  String get editAccountHeader;

  /// No description provided for @editAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Account'**
  String get editAccountTooltip;

  /// No description provided for @editBillHeader.
  ///
  /// In en, this message translates to:
  /// **'Update Bill'**
  String get editBillHeader;

  /// No description provided for @editBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Bill'**
  String get editBillTooltip;

  /// No description provided for @editBudgetHeader.
  ///
  /// In en, this message translates to:
  /// **'Update Budget Category'**
  String get editBudgetHeader;

  /// No description provided for @editBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Budget Category'**
  String get editBudgetTooltip;

  /// No description provided for @editGoalHeader.
  ///
  /// In en, this message translates to:
  /// **'Update Goal'**
  String get editGoalHeader;

  /// No description provided for @editGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Goal'**
  String get editGoalTooltip;

  /// No description provided for @editInvoiceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Invoice'**
  String get editInvoiceTooltip;

  /// No description provided for @editPaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Payment'**
  String get editPaymentTooltip;

  /// No description provided for @editTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editTooltip;

  /// No description provided for @editTransferTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit Transfer'**
  String get editTransferTooltip;

  /// No description provided for @enableBankingAppId.
  ///
  /// In en, this message translates to:
  /// **'Application ID'**
  String get enableBankingAppId;

  /// No description provided for @enableBankingBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get enableBankingBank;

  /// No description provided for @enableBankingCode.
  ///
  /// In en, this message translates to:
  /// **'Address of the Page Opened after the Authorization'**
  String get enableBankingCode;

  /// No description provided for @enableBankingCodeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Confirm access at the bank, then copy the address from the browser and paste it here'**
  String get enableBankingCodeTooltip;

  /// No description provided for @enableBankingCountry.
  ///
  /// In en, this message translates to:
  /// **'Country (ISO Code, e.g. FI)'**
  String get enableBankingCountry;

  /// No description provided for @enableBankingDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions from European banks through the Enable Banking API (PSD2) with your own application registered at enablebanking.com. Access is read-only: no payments are made.'**
  String get enableBankingDescription;

  /// No description provided for @enableBankingHeadline.
  ///
  /// In en, this message translates to:
  /// **'Enable Banking (EU)'**
  String get enableBankingHeadline;

  /// No description provided for @enableBankingIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the application ID, private key, redirect URL, and country'**
  String get enableBankingIncomplete;

  /// No description provided for @enableBankingKey.
  ///
  /// In en, this message translates to:
  /// **'Private Key (PEM)'**
  String get enableBankingKey;

  /// No description provided for @enableBankingKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid private key: a PEM block \"PRIVATE KEY\" is expected'**
  String get enableBankingKeyInvalid;

  /// No description provided for @enableBankingKeyNotRsa.
  ///
  /// In en, this message translates to:
  /// **'Invalid private key: an RSA key is expected'**
  String get enableBankingKeyNotRsa;

  /// No description provided for @enableBankingKeyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created with the application in the Enable Banking Control Panel; stored encrypted. Leave empty to keep the stored key'**
  String get enableBankingKeyTooltip;

  /// No description provided for @enableBankingLoadBanks.
  ///
  /// In en, this message translates to:
  /// **'Load Banks'**
  String get enableBankingLoadBanks;

  /// No description provided for @enableBankingNoAuthPage.
  ///
  /// In en, this message translates to:
  /// **'Enable Banking returned no authorization page'**
  String get enableBankingNoAuthPage;

  /// No description provided for @enableBankingNoCode.
  ///
  /// In en, this message translates to:
  /// **'No authorization code found in the address'**
  String get enableBankingNoCode;

  /// No description provided for @enableBankingRedirect.
  ///
  /// In en, this message translates to:
  /// **'Redirect URL'**
  String get enableBankingRedirect;

  /// No description provided for @enableBankingRedirectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Registered for the application; the bank returns to it after the authorization'**
  String get enableBankingRedirectTooltip;

  /// No description provided for @enableBankingStateMismatch.
  ///
  /// In en, this message translates to:
  /// **'The address belongs to another authorization, connect again'**
  String get enableBankingStateMismatch;

  /// No description provided for @encryptionMode.
  ///
  /// In en, this message translates to:
  /// **'Data Encryption'**
  String get encryptionMode;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error: {value}'**
  String error(Object value);

  /// No description provided for @errorExpired.
  ///
  /// In en, this message translates to:
  /// **'Card expired'**
  String get errorExpired;

  /// No description provided for @errorNegative.
  ///
  /// In en, this message translates to:
  /// **'Cannot be negative! Please, fix the error'**
  String get errorNegative;

  /// No description provided for @example.
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No description provided for @expand.
  ///
  /// In en, this message translates to:
  /// **'Expand Section'**
  String get expand;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Amount of Expenses'**
  String get expense;

  /// No description provided for @expenseDateTime.
  ///
  /// In en, this message translates to:
  /// **'Billed At'**
  String get expenseDateTime;

  /// No description provided for @expenseHeadline.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expenseHeadline;

  /// No description provided for @expenseTransfer.
  ///
  /// In en, this message translates to:
  /// **'Amount of Transfer'**
  String get expenseTransfer;

  /// No description provided for @exportFile.
  ///
  /// In en, this message translates to:
  /// **'Export as .{value}-file'**
  String exportFile(Object value);

  /// No description provided for @exportFileHint.
  ///
  /// In en, this message translates to:
  /// **'Bills and income are saved into a spreadsheet, one sheet per month'**
  String get exportFileHint;

  /// No description provided for @exportToFile.
  ///
  /// In en, this message translates to:
  /// **'Export to File'**
  String get exportToFile;

  /// No description provided for @failData.
  ///
  /// In en, this message translates to:
  /// **'Amount Deduction'**
  String get failData;

  /// No description provided for @finTsApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved in the Banking App'**
  String get finTsApproved;

  /// No description provided for @finTsBankCode.
  ///
  /// In en, this message translates to:
  /// **'Bank Code (BLZ)'**
  String get finTsBankCode;

  /// No description provided for @finTsCustomerId.
  ///
  /// In en, this message translates to:
  /// **'Customer ID (if different from User ID)'**
  String get finTsCustomerId;

  /// No description provided for @finTsDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions from banks supporting FinTS 4.1 (PIN/TAN). Access is read-only: no payments are made.'**
  String get finTsDescription;

  /// No description provided for @finTsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Financial Transaction Services (FinTS 4.1)'**
  String get finTsHeadline;

  /// No description provided for @finTsIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the server URL, bank code, user ID and product registration ID'**
  String get finTsIncomplete;

  /// No description provided for @finTsLoginChanged.
  ///
  /// In en, this message translates to:
  /// **'The bank has changed the login data, update the User ID or Customer ID: {value}'**
  String finTsLoginChanged(Object value);

  /// No description provided for @finTsLoginRefused.
  ///
  /// In en, this message translates to:
  /// **'The bank refused the previous login: {value}. Retry with the entered PIN?'**
  String finTsLoginRefused(Object value);

  /// No description provided for @finTsPin.
  ///
  /// In en, this message translates to:
  /// **'PIN'**
  String get finTsPin;

  /// No description provided for @finTsPinHint.
  ///
  /// In en, this message translates to:
  /// **'Used for this session only and never stored'**
  String get finTsPinHint;

  /// No description provided for @finTsProductId.
  ///
  /// In en, this message translates to:
  /// **'Product Registration ID'**
  String get finTsProductId;

  /// No description provided for @finTsProductIdTooltip.
  ///
  /// In en, this message translates to:
  /// **'Issued by the Deutsche Kreditwirtschaft to the application\'s vendor'**
  String get finTsProductIdTooltip;

  /// No description provided for @finTsTan.
  ///
  /// In en, this message translates to:
  /// **'TAN'**
  String get finTsTan;

  /// No description provided for @finTsTanHeadline.
  ///
  /// In en, this message translates to:
  /// **'Transaction Authentication (TAN)'**
  String get finTsTanHeadline;

  /// No description provided for @finTsTanMedium.
  ///
  /// In en, this message translates to:
  /// **'Select TAN Medium'**
  String get finTsTanMedium;

  /// No description provided for @finTsTanMethod.
  ///
  /// In en, this message translates to:
  /// **'Select TAN Method'**
  String get finTsTanMethod;

  /// No description provided for @finTsUrl.
  ///
  /// In en, this message translates to:
  /// **'Bank\'s FinTS Server URL'**
  String get finTsUrl;

  /// No description provided for @finTsUserId.
  ///
  /// In en, this message translates to:
  /// **'User ID (Login)'**
  String get finTsUserId;

  /// No description provided for @finTsVersion.
  ///
  /// In en, this message translates to:
  /// **'Protocol Version'**
  String get finTsVersion;

  /// No description provided for @finTsWebUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Bank servers do not allow access from a browser. Use the desktop or mobile application.'**
  String get finTsWebUnsupported;

  /// No description provided for @flowTypeInvoice.
  ///
  /// In en, this message translates to:
  /// **'Invoice'**
  String get flowTypeInvoice;

  /// No description provided for @flowTypeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Amount Type: Bill, Invoice'**
  String get flowTypeTooltip;

  /// No description provided for @forecastData.
  ///
  /// In en, this message translates to:
  /// **'Forecast'**
  String get forecastData;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'from'**
  String get from;

  /// No description provided for @goNextTooltip.
  ///
  /// In en, this message translates to:
  /// **'Go Next'**
  String get goNextTooltip;

  /// No description provided for @goalHeadline.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get goalHeadline;

  /// No description provided for @goalProfit.
  ///
  /// In en, this message translates to:
  /// **'Goals Target: {value}'**
  String goalProfit(Object value);

  /// No description provided for @goalProfitTooltip.
  ///
  /// In en, this message translates to:
  /// **'Profit vs Goals Target'**
  String get goalProfitTooltip;

  /// No description provided for @goalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Goals'**
  String get goalTooltip;

  /// No description provided for @hasEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Once set, cannot be changed'**
  String get hasEncrypted;

  /// No description provided for @helpTooltip.
  ///
  /// In en, this message translates to:
  /// **'[Help] Show Description of that Page'**
  String get helpTooltip;

  /// No description provided for @homeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeHeadline;

  /// No description provided for @homeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back to Main Page'**
  String get homeTooltip;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get hour;

  /// No description provided for @icon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get icon;

  /// No description provided for @iconTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select Icon'**
  String get iconTooltip;

  /// No description provided for @ignoreTooltip.
  ///
  /// In en, this message translates to:
  /// **'Ignore'**
  String get ignoreTooltip;

  /// No description provided for @importAppHint.
  ///
  /// In en, this message translates to:
  /// **'Export the transactions into a CSV file in the other app, then pick the file here'**
  String get importAppHint;

  /// No description provided for @importFileHint.
  ///
  /// In en, this message translates to:
  /// **'Pick a file with transactions or a bank statement, then map its columns'**
  String get importFileHint;

  /// No description provided for @importFormatMismatch.
  ///
  /// In en, this message translates to:
  /// **'The file does not look like an export of {value}'**
  String importFormatMismatch(Object value);

  /// No description provided for @importFromApp.
  ///
  /// In en, this message translates to:
  /// **'Import from Another App'**
  String get importFromApp;

  /// No description provided for @importFromFile.
  ///
  /// In en, this message translates to:
  /// **'Import from File'**
  String get importFromFile;

  /// No description provided for @importHeadline.
  ///
  /// In en, this message translates to:
  /// **'Import / Export'**
  String get importHeadline;

  /// No description provided for @importNotImported.
  ///
  /// In en, this message translates to:
  /// **'Not imported (transfers, planned or empty): {value}'**
  String importNotImported(Object value);

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Amount of Income'**
  String get income;

  /// No description provided for @incomeHeadline.
  ///
  /// In en, this message translates to:
  /// **'Income'**
  String get incomeHeadline;

  /// No description provided for @incomeHealth.
  ///
  /// In en, this message translates to:
  /// **'Income Health Radar'**
  String get incomeHealth;

  /// No description provided for @incomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set Income Details'**
  String get incomeTooltip;

  /// No description provided for @integrationAccessDenied.
  ///
  /// In en, this message translates to:
  /// **'Access has been revoked or the credentials are incorrect'**
  String get integrationAccessDenied;

  /// No description provided for @integrationConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get integrationConnect;

  /// No description provided for @integrationDateFrom.
  ///
  /// In en, this message translates to:
  /// **'Import Transactions Since'**
  String get integrationDateFrom;

  /// No description provided for @integrationDefaultBudgetCategory.
  ///
  /// In en, this message translates to:
  /// **'Default Budget Category'**
  String get integrationDefaultBudgetCategory;

  /// No description provided for @integrationDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get integrationDisconnect;

  /// No description provided for @integrationForget.
  ///
  /// In en, this message translates to:
  /// **'Forget Access'**
  String get integrationForget;

  /// No description provided for @integrationHeadline.
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get integrationHeadline;

  /// No description provided for @integrationHttpError.
  ///
  /// In en, this message translates to:
  /// **'The service answered with an error (HTTP {value})'**
  String integrationHttpError(Object value);

  /// No description provided for @integrationHttpsRequired.
  ///
  /// In en, this message translates to:
  /// **'Only secure (HTTPS) addresses are allowed'**
  String get integrationHttpsRequired;

  /// No description provided for @integrationImport.
  ///
  /// In en, this message translates to:
  /// **'Import Transactions'**
  String get integrationImport;

  /// No description provided for @integrationImported.
  ///
  /// In en, this message translates to:
  /// **'Imported: {added}, skipped as already present: {skipped}, pending (not imported): {pending}'**
  String integrationImported(Object added, Object pending, Object skipped);

  /// No description provided for @integrationInvalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Invalid amount: {value}'**
  String integrationInvalidAmount(Object value);

  /// No description provided for @integrationNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'The bank has provided no accounts'**
  String get integrationNoAccounts;

  /// No description provided for @integrationPaymentRequired.
  ///
  /// In en, this message translates to:
  /// **'The service requires a payment for the access'**
  String get integrationPaymentRequired;

  /// No description provided for @integrationSelectTarget.
  ///
  /// In en, this message translates to:
  /// **'Select the account and the budget category to import into'**
  String get integrationSelectTarget;

  /// No description provided for @integrationServiceError.
  ///
  /// In en, this message translates to:
  /// **'The service reported: {value}'**
  String integrationServiceError(Object value);

  /// No description provided for @integrationUnexpectedResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected response of the service'**
  String get integrationUnexpectedResponse;

  /// No description provided for @investecApiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get investecApiKey;

  /// No description provided for @investecClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get investecClientId;

  /// No description provided for @investecCredentialsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created in Investec Online under Investec Developer → API keys; stored encrypted'**
  String get investecCredentialsTooltip;

  /// No description provided for @investecDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Investec Private Banking accounts (South Africa) through the Programmable Banking API with your own API keys. Access is read-only: no payments are made.'**
  String get investecDescription;

  /// No description provided for @investecHeadline.
  ///
  /// In en, this message translates to:
  /// **'Investec Programmable Banking (South Africa)'**
  String get investecHeadline;

  /// No description provided for @investecIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the client ID, the secret, and the API key'**
  String get investecIncomplete;

  /// No description provided for @investecSandbox.
  ///
  /// In en, this message translates to:
  /// **'Sandbox (test data)'**
  String get investecSandbox;

  /// No description provided for @investecSecret.
  ///
  /// In en, this message translates to:
  /// **'Secret'**
  String get investecSecret;

  /// No description provided for @investecSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get the API keys:\n1. Sign in to Investec Online and enroll in Investec Developer (Programmable Banking)\n2. Open API keys and create a key with access to accounts and transactions\n3. Confirm it with the two-step verification and copy the client ID, the secret, and the API key\n4. Paste them below and press \"Connect\"'**
  String get investecSteps;

  /// No description provided for @invoiceHeadline.
  ///
  /// In en, this message translates to:
  /// **'Invoices'**
  String get invoiceHeadline;

  /// No description provided for @invoiceSum.
  ///
  /// In en, this message translates to:
  /// **'Invoices: {value}'**
  String invoiceSum(Object value);

  /// No description provided for @isCleaned.
  ///
  /// In en, this message translates to:
  /// **'Remove existing data'**
  String get isCleaned;

  /// No description provided for @isCreated.
  ///
  /// In en, this message translates to:
  /// **'Already created, follow next steps!'**
  String get isCreated;

  /// No description provided for @isEncrypted.
  ///
  /// In en, this message translates to:
  /// **'File is encrypted (by default)'**
  String get isEncrypted;

  /// No description provided for @isRequired.
  ///
  /// In en, this message translates to:
  /// **'required'**
  String get isRequired;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get left;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get lightMode;

  /// No description provided for @link.
  ///
  /// In en, this message translates to:
  /// **'Uniform Resource Locator (URL)'**
  String get link;

  /// No description provided for @managerHeadline.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get managerHeadline;

  /// No description provided for @mcpCopyCommand.
  ///
  /// In en, this message translates to:
  /// **'Copy Command for Claude Code'**
  String get mcpCopyCommand;

  /// No description provided for @mcpCopyConfig.
  ///
  /// In en, this message translates to:
  /// **'Copy JSON Configuration'**
  String get mcpCopyConfig;

  /// No description provided for @mcpDescription.
  ///
  /// In en, this message translates to:
  /// **'Let AI assistants such as Claude read your accounts, budgets, goals and transactions through the Model Context Protocol. The server runs inside this application and accepts connections from this computer only with the access token below. It is read-only unless you allow adding transactions.'**
  String get mcpDescription;

  /// No description provided for @mcpEnable.
  ///
  /// In en, this message translates to:
  /// **'Run MCP Server'**
  String get mcpEnable;

  /// No description provided for @mcpHeadline.
  ///
  /// In en, this message translates to:
  /// **'AI Assistants (MCP)'**
  String get mcpHeadline;

  /// No description provided for @mcpPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get mcpPort;

  /// No description provided for @mcpPortInvalid.
  ///
  /// In en, this message translates to:
  /// **'Port must be a number from 1024 to 65535'**
  String get mcpPortInvalid;

  /// No description provided for @mcpPrivacy.
  ///
  /// In en, this message translates to:
  /// **'What an assistant reads is sent to its provider. Turn the server off when you do not use it.'**
  String get mcpPrivacy;

  /// No description provided for @mcpResetToken.
  ///
  /// In en, this message translates to:
  /// **'New Token'**
  String get mcpResetToken;

  /// No description provided for @mcpToken.
  ///
  /// In en, this message translates to:
  /// **'Access Token'**
  String get mcpToken;

  /// No description provided for @mcpUrl.
  ///
  /// In en, this message translates to:
  /// **'Server Address'**
  String get mcpUrl;

  /// No description provided for @mcpWrite.
  ///
  /// In en, this message translates to:
  /// **'Allow Adding Expenses, Income and Transfers'**
  String get mcpWrite;

  /// No description provided for @mcpWriteHint.
  ///
  /// In en, this message translates to:
  /// **'An assistant can record new transactions; existing ones are never changed. Reconnect the assistant to apply'**
  String get mcpWriteHint;

  /// No description provided for @meaning.
  ///
  /// In en, this message translates to:
  /// **'Meaning'**
  String get meaning;

  /// No description provided for @metricsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Metrics'**
  String get metricsHeadline;

  /// No description provided for @metricsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Metrics'**
  String get metricsTooltip;

  /// No description provided for @milestones.
  ///
  /// In en, this message translates to:
  /// **'Milestones'**
  String get milestones;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'Minute'**
  String get minute;

  /// No description provided for @missingContent.
  ///
  /// In en, this message translates to:
  /// **'File cannot be processed (either canceled)'**
  String get missingContent;

  /// No description provided for @monobankCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get monobankCreateAccount;

  /// No description provided for @monobankDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Monobank cards and jars with a personal token. Monobank allows one request per minute: importing a long period takes several minutes. Access is read-only: no payments are made.'**
  String get monobankDescription;

  /// No description provided for @monobankHeadline.
  ///
  /// In en, this message translates to:
  /// **'Monobank Personal API (Ukraine)'**
  String get monobankHeadline;

  /// No description provided for @monobankJar.
  ///
  /// In en, this message translates to:
  /// **'Jar'**
  String get monobankJar;

  /// No description provided for @monobankProgress.
  ///
  /// In en, this message translates to:
  /// **'Requesting statements: {done} of {total}'**
  String monobankProgress(Object done, Object total);

  /// No description provided for @monobankRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Monobank allows one request per minute: the next one in {value} s'**
  String monobankRateLimit(Object value);

  /// No description provided for @monobankToken.
  ///
  /// In en, this message translates to:
  /// **'Personal Token'**
  String get monobankToken;

  /// No description provided for @monobankTokenSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get a personal token:\n1. Open api.monobank.ua in a browser\n2. Scan the QR code with the Monobank app and confirm the access\n3. Copy the token from the page\n4. Paste it below and press \"Connect\"\n5. Link each card or jar to an account (or create one) and import'**
  String get monobankTokenSteps;

  /// No description provided for @monobankTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Issued at api.monobank.ua after scanning the QR code in the Monobank app; stored encrypted'**
  String get monobankTokenTooltip;

  /// No description provided for @monzoApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve the access in the Monzo app, then press \"Connect\" again'**
  String get monzoApprove;

  /// No description provided for @monzoClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get monzoClientId;

  /// No description provided for @monzoClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Client Secret'**
  String get monzoClientSecret;

  /// No description provided for @monzoClientSecretTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shown for the OAuth client at developers.monzo.com; stored encrypted. Leave empty to keep the stored one'**
  String get monzoClientSecretTooltip;

  /// No description provided for @monzoCode.
  ///
  /// In en, this message translates to:
  /// **'Address of the Page Opened after the Sign-in'**
  String get monzoCode;

  /// No description provided for @monzoCodeTooltip.
  ///
  /// In en, this message translates to:
  /// **'If Fingrom has not been opened automatically, copy the address from the browser and paste it here'**
  String get monzoCodeTooltip;

  /// No description provided for @monzoDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Monzo accounts with your own OAuth client registered at developers.monzo.com (for personal use only). Access is read-only: no payments are made.'**
  String get monzoDescription;

  /// No description provided for @monzoExpired.
  ///
  /// In en, this message translates to:
  /// **'The access to Monzo has expired: connect again'**
  String get monzoExpired;

  /// No description provided for @monzoFullHistory.
  ///
  /// In en, this message translates to:
  /// **'The full history is available until {value}: choose an earlier date and import now. Later Monzo provides only the last 90 days'**
  String monzoFullHistory(Object value);

  /// No description provided for @monzoHeadline.
  ///
  /// In en, this message translates to:
  /// **'Monzo Developer API (United Kingdom)'**
  String get monzoHeadline;

  /// No description provided for @monzoHistoryLimited.
  ///
  /// In en, this message translates to:
  /// **'Monzo provides only the last 90 days: transactions are imported since {value}'**
  String monzoHistoryLimited(Object value);

  /// No description provided for @monzoIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the client ID, the client secret, and the redirect URL'**
  String get monzoIncomplete;

  /// No description provided for @monzoRedirect.
  ///
  /// In en, this message translates to:
  /// **'Redirect URL'**
  String get monzoRedirect;

  /// No description provided for @monzoRedirectTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set exactly this address for the OAuth client; Monzo returns to it after the sign-in'**
  String get monzoRedirectTooltip;

  /// No description provided for @monzoSteps.
  ///
  /// In en, this message translates to:
  /// **'How to connect:\n1. Sign in at developers.monzo.com with the email of your Monzo account\n2. Open Clients → New OAuth Client, choose \"Confidential\", and set the redirect URL shown below\n3. Copy the client ID and the client secret, paste them below, and press \"Connect\"\n4. Open the link sent by email, approve the access in the Monzo app, and press \"Connect\" again\n5. Import right away: the full history is available only for 5 minutes after the approval, later only the last 90 days'**
  String get monzoSteps;

  /// No description provided for @navigationTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open main menu'**
  String get navigationTooltip;

  /// No description provided for @netProfit.
  ///
  /// In en, this message translates to:
  /// **'Profit: {value}'**
  String netProfit(Object value);

  /// No description provided for @noChartData.
  ///
  /// In en, this message translates to:
  /// **'Data is missing (or not enough) to be shown'**
  String get noChartData;

  /// No description provided for @notificationAccessSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification Access'**
  String get notificationAccessSettings;

  /// No description provided for @notificationAccessSteps.
  ///
  /// In en, this message translates to:
  /// **'How to grant the access:\n1. Press \"Grant Access\" to open the system settings\n2. Allow Fingrom to read notifications\n3. If Android reports a restricted setting: open App info of Fingrom → ⋮ → \"Allow restricted settings\", then retry\n4. Return to Fingrom and select the apps to read notifications from'**
  String get notificationAccessSteps;

  /// No description provided for @notificationAccounts.
  ///
  /// In en, this message translates to:
  /// **'Account Keywords'**
  String get notificationAccounts;

  /// No description provided for @notificationAccountsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Words recognizing the account in a notification (last digits of a card, name of a wallet): type a word and press Enter to add it. Otherwise the default account of the app is used'**
  String get notificationAccountsTooltip;

  /// No description provided for @notificationApps.
  ///
  /// In en, this message translates to:
  /// **'Apps to Read Notifications From'**
  String get notificationApps;

  /// No description provided for @notificationAutoImported.
  ///
  /// In en, this message translates to:
  /// **'Added from notifications: {value}'**
  String notificationAutoImported(Object value);

  /// No description provided for @notificationAutoTooltip.
  ///
  /// In en, this message translates to:
  /// **'Recognized notifications are added without a confirmation: right away while Fingrom is running, otherwise on its next start. Unrecognized ones wait for a review'**
  String get notificationAutoTooltip;

  /// No description provided for @notificationBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance Keywords'**
  String get notificationBalance;

  /// No description provided for @notificationBalanceTooltip.
  ///
  /// In en, this message translates to:
  /// **'Words preceding an amount that should be ignored (balance, limit): type a word and press Enter to add it'**
  String get notificationBalanceTooltip;

  /// No description provided for @notificationCaptured.
  ///
  /// In en, this message translates to:
  /// **'Captured notifications: {value}'**
  String notificationCaptured(Object value);

  /// No description provided for @notificationClear.
  ///
  /// In en, this message translates to:
  /// **'Clear Captured'**
  String get notificationClear;

  /// No description provided for @notificationCurrencyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Amounts without a currency (e.g. Debit 20.00) are taken in this currency'**
  String get notificationCurrencyTooltip;

  /// No description provided for @notificationDefaultAccount.
  ///
  /// In en, this message translates to:
  /// **'Default Account'**
  String get notificationDefaultAccount;

  /// No description provided for @notificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Create transactions from notifications of banking and payment apps on this device. Only notifications of the selected apps are read, and they stay on the device until imported. The amount and the currency are recognized automatically.'**
  String get notificationDescription;

  /// No description provided for @notificationGrant.
  ///
  /// In en, this message translates to:
  /// **'Grant Access'**
  String get notificationGrant;

  /// No description provided for @notificationIncome.
  ///
  /// In en, this message translates to:
  /// **'Income Keywords'**
  String get notificationIncome;

  /// No description provided for @notificationIncomeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Words marking a notification as income: type a word and press Enter to add it'**
  String get notificationIncomeTooltip;

  /// No description provided for @notificationMerchant.
  ///
  /// In en, this message translates to:
  /// **'Merchant Labels'**
  String get notificationMerchant;

  /// No description provided for @notificationMerchantTooltip.
  ///
  /// In en, this message translates to:
  /// **'Words followed by a colon and a merchant (Location: Shop): type a word and press Enter to add it'**
  String get notificationMerchantTooltip;

  /// No description provided for @notificationNoApps.
  ///
  /// In en, this message translates to:
  /// **'No notifications have been received yet: apps appear here after they post a notification'**
  String get notificationNoApps;

  /// No description provided for @notificationUnparsed.
  ///
  /// In en, this message translates to:
  /// **'Not recognized'**
  String get notificationUnparsed;

  /// No description provided for @notifyHeadline.
  ///
  /// In en, this message translates to:
  /// **'Notifications Parser'**
  String get notifyHeadline;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @orderPin.
  ///
  /// In en, this message translates to:
  /// **'Prioritized order'**
  String get orderPin;

  /// No description provided for @orderUnpin.
  ///
  /// In en, this message translates to:
  /// **'Generalized order'**
  String get orderUnpin;

  /// No description provided for @outputFile.
  ///
  /// In en, this message translates to:
  /// **'Destination for the file'**
  String get outputFile;

  /// No description provided for @parseFile.
  ///
  /// In en, this message translates to:
  /// **'Parse File'**
  String get parseFile;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @path.
  ///
  /// In en, this message translates to:
  /// **'File Name (to save into, or load from)'**
  String get path;

  /// No description provided for @paymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment Interval'**
  String get paymentType;

  /// No description provided for @paymentsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Recurring Payments'**
  String get paymentsHeadline;

  /// No description provided for @pearDisabled.
  ///
  /// In en, this message translates to:
  /// **'-- disabled --'**
  String get pearDisabled;

  /// No description provided for @pearLoading.
  ///
  /// In en, this message translates to:
  /// **'In Progress...'**
  String get pearLoading;

  /// No description provided for @peerAccept.
  ///
  /// In en, this message translates to:
  /// **'accept'**
  String get peerAccept;

  /// No description provided for @peerAction.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get peerAction;

  /// No description provided for @peerClosed.
  ///
  /// In en, this message translates to:
  /// **'terminated'**
  String get peerClosed;

  /// No description provided for @peerConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect Device'**
  String get peerConnect;

  /// No description provided for @peerConnectBtn.
  ///
  /// In en, this message translates to:
  /// **'connect'**
  String get peerConnectBtn;

  /// No description provided for @peerDelete.
  ///
  /// In en, this message translates to:
  /// **'delete'**
  String get peerDelete;

  /// No description provided for @peerDevice.
  ///
  /// In en, this message translates to:
  /// **'Connected Devices'**
  String get peerDevice;

  /// No description provided for @peerId.
  ///
  /// In en, this message translates to:
  /// **'Your Device Identifier for Connection'**
  String get peerId;

  /// No description provided for @peerOffline.
  ///
  /// In en, this message translates to:
  /// **'offline'**
  String get peerOffline;

  /// No description provided for @peerOnline.
  ///
  /// In en, this message translates to:
  /// **'connected'**
  String get peerOnline;

  /// No description provided for @peerOtherId.
  ///
  /// In en, this message translates to:
  /// **'Device Identifier for Connection'**
  String get peerOtherId;

  /// No description provided for @peerPending.
  ///
  /// In en, this message translates to:
  /// **'pending'**
  String get peerPending;

  /// No description provided for @peerPing.
  ///
  /// In en, this message translates to:
  /// **'ping'**
  String get peerPing;

  /// No description provided for @peerSent.
  ///
  /// In en, this message translates to:
  /// **'Data is transferred to connected Devices'**
  String get peerSent;

  /// No description provided for @peerStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get peerStatus;

  /// No description provided for @peerSync.
  ///
  /// In en, this message translates to:
  /// **'Transfer Data'**
  String get peerSync;

  /// No description provided for @pickFile.
  ///
  /// In en, this message translates to:
  /// **'Pick .{value}-file'**
  String pickFile(Object value);

  /// No description provided for @plaidClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get plaidClientId;

  /// No description provided for @plaidClientIdTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shown in the Plaid Dashboard (Developers → Keys)'**
  String get plaidClientIdTooltip;

  /// No description provided for @plaidConnectBank.
  ///
  /// In en, this message translates to:
  /// **'Connect Bank'**
  String get plaidConnectBank;

  /// No description provided for @plaidCountries.
  ///
  /// In en, this message translates to:
  /// **'Countries'**
  String get plaidCountries;

  /// No description provided for @plaidCountriesTooltip.
  ///
  /// In en, this message translates to:
  /// **'ISO codes of the countries of your banks, separated by commas (e.g. US, CA, GB, DE)'**
  String get plaidCountriesTooltip;

  /// No description provided for @plaidDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of banks in the US, Canada, the UK and Europe through Plaid with your own keys from the Plaid Dashboard (the free Trial plan allows 10 live bank connections). The secret stays on this device. Access is read-only: no payments are made.'**
  String get plaidDescription;

  /// No description provided for @plaidDisconnected.
  ///
  /// In en, this message translates to:
  /// **'The bank connection requires your attention (e.g. a new login or a renewed consent): connect the bank again'**
  String get plaidDisconnected;

  /// No description provided for @plaidEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get plaidEnvironment;

  /// No description provided for @plaidHeadline.
  ///
  /// In en, this message translates to:
  /// **'Plaid (US, CA, UK, EU)'**
  String get plaidHeadline;

  /// No description provided for @plaidIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the client ID, the secret and the countries'**
  String get plaidIncomplete;

  /// No description provided for @plaidLinkOpened.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your bank on the opened Plaid page, then return to Fingrom'**
  String get plaidLinkOpened;

  /// No description provided for @plaidLinkPending.
  ///
  /// In en, this message translates to:
  /// **'No bank has been connected on the opened Plaid page yet: finish it, or press \"Connect Bank\" again'**
  String get plaidLinkPending;

  /// No description provided for @plaidNoItems.
  ///
  /// In en, this message translates to:
  /// **'No bank is connected yet: press \"Connect Bank\"'**
  String get plaidNoItems;

  /// No description provided for @plaidNotReady.
  ///
  /// In en, this message translates to:
  /// **'Plaid is still retrieving the transactions from the bank: try again in a few minutes'**
  String get plaidNotReady;

  /// No description provided for @plaidSecret.
  ///
  /// In en, this message translates to:
  /// **'Secret'**
  String get plaidSecret;

  /// No description provided for @plaidSecretTooltip.
  ///
  /// In en, this message translates to:
  /// **'Secret of the chosen environment; stored encrypted. Leave empty to keep the stored one'**
  String get plaidSecretTooltip;

  /// No description provided for @plaidSteps.
  ///
  /// In en, this message translates to:
  /// **'How to connect:\n1. Sign up at dashboard.plaid.com (choose \"Personal use\" for the free Trial plan)\n2. Copy the client ID and the secret of the environment (Developers → Keys)\n3. Fill them in below with the countries of your banks (sandbox: test data, sign in to a bank as \"user_good\" with \"pass_good\")\n4. Press \"Connect Bank\" and sign in to your bank on the opened Plaid page; back in Fingrom, press \"Connect\" if the accounts are not shown\n5. Select the account and the budget category, then press \"Import Transactions\"'**
  String get plaidSteps;

  /// No description provided for @pongStatus.
  ///
  /// In en, this message translates to:
  /// **'Taken request from {uuid}'**
  String pongStatus(Object uuid);

  /// No description provided for @privatBankAdd.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get privatBankAdd;

  /// No description provided for @privatBankDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of business accounts (sole proprietors and companies) of Privat24 for Business with an Autoclient token. Personal accounts are not supported by the API. Access is read-only: no payments are made.'**
  String get privatBankDescription;

  /// No description provided for @privatBankHeadline.
  ///
  /// In en, this message translates to:
  /// **'PrivatBank Autoclient (Ukraine)'**
  String get privatBankHeadline;

  /// No description provided for @privatBankIban.
  ///
  /// In en, this message translates to:
  /// **'Account IBAN'**
  String get privatBankIban;

  /// No description provided for @privatBankIbanInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a Ukrainian IBAN: UA followed by 27 digits'**
  String get privatBankIbanInvalid;

  /// No description provided for @privatBankIbanTooltip.
  ///
  /// In en, this message translates to:
  /// **'The API provides no list of accounts: add IBANs of the accounts one by one'**
  String get privatBankIbanTooltip;

  /// No description provided for @privatBankNotReady.
  ///
  /// In en, this message translates to:
  /// **'PrivatBank is preparing statements (phase {value}): retry in a few minutes'**
  String privatBankNotReady(Object value);

  /// No description provided for @privatBankRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove Account'**
  String get privatBankRemove;

  /// No description provided for @privatBankToken.
  ///
  /// In en, this message translates to:
  /// **'Autoclient Token'**
  String get privatBankToken;

  /// No description provided for @privatBankTokenSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get an Autoclient token:\n1. Sign in to Privat24 for Business\n2. Open Integration (Autoclient)\n3. Activate it and copy the token\n4. Paste it below and press \"Connect\"\n5. Add IBANs of the accounts to import'**
  String get privatBankTokenSteps;

  /// No description provided for @privatBankTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Issued in Privat24 for Business under Integration (Autoclient); stored encrypted'**
  String get privatBankTokenTooltip;

  /// No description provided for @processIsFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished!'**
  String get processIsFinished;

  /// No description provided for @progress.
  ///
  /// In en, this message translates to:
  /// **'Progress: {value}%'**
  String progress(Object value);

  /// No description provided for @raiseData.
  ///
  /// In en, this message translates to:
  /// **'Amount Addition'**
  String get raiseData;

  /// No description provided for @recoveryHeadline.
  ///
  /// In en, this message translates to:
  /// **'Recovery'**
  String get recoveryHeadline;

  /// No description provided for @recoveryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Recover From'**
  String get recoveryTooltip;

  /// No description provided for @releases.
  ///
  /// In en, this message translates to:
  /// **'Releases'**
  String get releases;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'reset'**
  String get reset;

  /// No description provided for @returnBack.
  ///
  /// In en, this message translates to:
  /// **'Return Back'**
  String get returnBack;

  /// No description provided for @roadmap.
  ///
  /// In en, this message translates to:
  /// **'Roadmap'**
  String get roadmap;

  /// No description provided for @saveNotification.
  ///
  /// In en, this message translates to:
  /// **'Changes saved!'**
  String get saveNotification;

  /// No description provided for @saveSettingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveSettingsTooltip;

  /// No description provided for @saveTooltip.
  ///
  /// In en, this message translates to:
  /// **'Save To'**
  String get saveTooltip;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Show By \'{value}\' Pattern'**
  String search(Object value);

  /// No description provided for @searchTooltip.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchTooltip;

  /// No description provided for @secureBioNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Authentication failed! Please, try again'**
  String get secureBioNotMatch;

  /// No description provided for @secureBioPromptReason.
  ///
  /// In en, this message translates to:
  /// **'Please authenticate to proceed'**
  String get secureBioPromptReason;

  /// No description provided for @secureBioPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Biometric Authentication'**
  String get secureBioPromptTitle;

  /// No description provided for @secureOtpCode.
  ///
  /// In en, this message translates to:
  /// **'One-time Password Code'**
  String get secureOtpCode;

  /// No description provided for @secureOtpCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid! Please, take fresh code and enter it'**
  String get secureOtpCodeInvalid;

  /// No description provided for @secureOtpDeactivated.
  ///
  /// In en, this message translates to:
  /// **'Password Protection is deactivated'**
  String get secureOtpDeactivated;

  /// No description provided for @securePassword.
  ///
  /// In en, this message translates to:
  /// **'Password (Recovery Phrase)'**
  String get securePassword;

  /// No description provided for @securePasswordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Password cannot be empty!'**
  String get securePasswordEmpty;

  /// No description provided for @securePasswordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match!'**
  String get securePasswordNotMatch;

  /// No description provided for @securePasswordRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat Password'**
  String get securePasswordRepeat;

  /// No description provided for @securityHeadline.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get securityHeadline;

  /// No description provided for @settingsBaseHeadline.
  ///
  /// In en, this message translates to:
  /// **'Basics'**
  String get settingsBaseHeadline;

  /// No description provided for @settingsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsHeadline;

  /// No description provided for @settingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved!'**
  String get settingsSaved;

  /// No description provided for @simpleFinDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of US banks and card issuers through a SimpleFIN Bridge. Access is read-only: no payments are made.'**
  String get simpleFinDescription;

  /// No description provided for @simpleFinHeadline.
  ///
  /// In en, this message translates to:
  /// **'SimpleFIN Bridge (US)'**
  String get simpleFinHeadline;

  /// No description provided for @simpleFinNoCredentials.
  ///
  /// In en, this message translates to:
  /// **'The SimpleFIN Bridge returned an access address without credentials'**
  String get simpleFinNoCredentials;

  /// No description provided for @simpleFinToken.
  ///
  /// In en, this message translates to:
  /// **'SimpleFIN Setup Token'**
  String get simpleFinToken;

  /// No description provided for @simpleFinTokenClaimed.
  ///
  /// In en, this message translates to:
  /// **'The Setup Token does not exist or has already been used'**
  String get simpleFinTokenClaimed;

  /// No description provided for @simpleFinTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid SimpleFIN Setup Token'**
  String get simpleFinTokenInvalid;

  /// No description provided for @simpleFinTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created at your SimpleFIN Bridge (e.g. bridge.simplefin.org) for this application; it can be used only once'**
  String get simpleFinTokenTooltip;

  /// No description provided for @skipFromTotals.
  ///
  /// In en, this message translates to:
  /// **'Exclude from Totals'**
  String get skipFromTotals;

  /// No description provided for @skipTooltip.
  ///
  /// In en, this message translates to:
  /// **'Skip Step(s)'**
  String get skipTooltip;

  /// No description provided for @sortTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sort Items'**
  String get sortTooltip;

  /// No description provided for @sortingAmountAsc.
  ///
  /// In en, this message translates to:
  /// **'Amount Ascending'**
  String get sortingAmountAsc;

  /// No description provided for @sortingAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount Descending'**
  String get sortingAmountDesc;

  /// No description provided for @sortingCreatedAtAsc.
  ///
  /// In en, this message translates to:
  /// **'Created At Ascending'**
  String get sortingCreatedAtAsc;

  /// No description provided for @sortingCreatedAtDesc.
  ///
  /// In en, this message translates to:
  /// **'Created At Descending'**
  String get sortingCreatedAtDesc;

  /// No description provided for @sortingTitleAsc.
  ///
  /// In en, this message translates to:
  /// **'Title Ascending'**
  String get sortingTitleAsc;

  /// No description provided for @sortingTitleDesc.
  ///
  /// In en, this message translates to:
  /// **'Title Descending'**
  String get sortingTitleDesc;

  /// No description provided for @sortingUpdatedAtAsc.
  ///
  /// In en, this message translates to:
  /// **'Updated At Ascending'**
  String get sortingUpdatedAtAsc;

  /// No description provided for @sortingUpdatedAtDesc.
  ///
  /// In en, this message translates to:
  /// **'Updated At Descending'**
  String get sortingUpdatedAtDesc;

  /// No description provided for @spent.
  ///
  /// In en, this message translates to:
  /// **'spent'**
  String get spent;

  /// No description provided for @splitCancelTooltip.
  ///
  /// In en, this message translates to:
  /// **'Cancel Split per Month'**
  String get splitCancelTooltip;

  /// No description provided for @splitHeadline.
  ///
  /// In en, this message translates to:
  /// **'Split the Bill'**
  String get splitHeadline;

  /// No description provided for @splitTooltip.
  ///
  /// In en, this message translates to:
  /// **'Declare Limits per Month'**
  String get splitTooltip;

  /// No description provided for @starlingDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Starling Bank accounts with a Personal Access Token of your free developer account. Access is read-only: no payments are made.'**
  String get starlingDescription;

  /// No description provided for @starlingHeadline.
  ///
  /// In en, this message translates to:
  /// **'Starling Bank Personal Access (United Kingdom)'**
  String get starlingHeadline;

  /// No description provided for @starlingScopes.
  ///
  /// In en, this message translates to:
  /// **'The token lacks a permission: create it with the scopes \"account:read\", \"balance:read\", and \"transaction:read\"'**
  String get starlingScopes;

  /// No description provided for @starlingToken.
  ///
  /// In en, this message translates to:
  /// **'Personal Access Token'**
  String get starlingToken;

  /// No description provided for @starlingTokenSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get a Personal Access Token:\n1. Sign up at developer.starlingbank.com (free)\n2. Open Personal Access, add your Starling account, and approve it in the Starling app\n3. Create a token with the scopes \"account:read\", \"balance:read\", and \"transaction:read\"\n4. Paste it below and press \"Connect\"'**
  String get starlingTokenSteps;

  /// No description provided for @starlingTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created at developer.starlingbank.com under Personal Access; stored encrypted'**
  String get starlingTokenTooltip;

  /// No description provided for @subscription.
  ///
  /// In en, this message translates to:
  /// **'As an open-source project, subscribing will not unlock any additional features. However, it would serve as an investment in the continuous evolution and improvement of the application, and to preserve its availability.'**
  String get subscription;

  /// No description provided for @subscriptionCoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy a Coffee'**
  String get subscriptionCoffee;

  /// No description provided for @subscriptionDonorbox.
  ///
  /// In en, this message translates to:
  /// **'Subscribe via Donorbox'**
  String get subscriptionDonorbox;

  /// No description provided for @subscriptionGithub.
  ///
  /// In en, this message translates to:
  /// **'Subscribe via GitHub'**
  String get subscriptionGithub;

  /// No description provided for @subscriptionHeadline.
  ///
  /// In en, this message translates to:
  /// **'Sponsorship'**
  String get subscriptionHeadline;

  /// No description provided for @subscriptionPatreon.
  ///
  /// In en, this message translates to:
  /// **'Subscribe via Patreon'**
  String get subscriptionPatreon;

  /// No description provided for @subscriptionPaypal.
  ///
  /// In en, this message translates to:
  /// **'Buy a Coffee (PayPal)'**
  String get subscriptionPaypal;

  /// No description provided for @subscriptionTooltip.
  ///
  /// In en, this message translates to:
  /// **'Support (Sponsorship)'**
  String get subscriptionTooltip;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Succeeded'**
  String get success;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @symbol.
  ///
  /// In en, this message translates to:
  /// **'Symbol'**
  String get symbol;

  /// No description provided for @syncHeadline.
  ///
  /// In en, this message translates to:
  /// **'Sync Devices'**
  String get syncHeadline;

  /// No description provided for @systemMode.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get systemMode;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @tagsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for the selected tags'**
  String get tagsEmpty;

  /// No description provided for @tagsHeadline.
  ///
  /// In en, this message translates to:
  /// **'Search by Tags'**
  String get tagsHeadline;

  /// No description provided for @tagsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Press Enter or type a comma to add a tag'**
  String get tagsTooltip;

  /// No description provided for @tapToOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to Open'**
  String get tapToOpen;

  /// No description provided for @targetAmount.
  ///
  /// In en, this message translates to:
  /// **'Target Amount'**
  String get targetAmount;

  /// No description provided for @tellerAccessToken.
  ///
  /// In en, this message translates to:
  /// **'Access Token'**
  String get tellerAccessToken;

  /// No description provided for @tellerAccessTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shown by the connection page after a bank is linked: paste it here if Fingrom has not been opened automatically'**
  String get tellerAccessTokenTooltip;

  /// No description provided for @tellerAppId.
  ///
  /// In en, this message translates to:
  /// **'Application ID'**
  String get tellerAppId;

  /// No description provided for @tellerAppIdTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shown in the Teller Dashboard, starts with \"app_\"'**
  String get tellerAppIdTooltip;

  /// No description provided for @tellerCertificate.
  ///
  /// In en, this message translates to:
  /// **'Certificate (PEM)'**
  String get tellerCertificate;

  /// No description provided for @tellerCertificateInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid certificate: a PEM block \"CERTIFICATE\" is expected'**
  String get tellerCertificateInvalid;

  /// No description provided for @tellerCertificateTooltip.
  ///
  /// In en, this message translates to:
  /// **'Issued in the Teller Dashboard (Certificates); stored encrypted. Leave empty to keep the stored one'**
  String get tellerCertificateTooltip;

  /// No description provided for @tellerConnectBank.
  ///
  /// In en, this message translates to:
  /// **'Connect Bank'**
  String get tellerConnectBank;

  /// No description provided for @tellerConnectPage.
  ///
  /// In en, this message translates to:
  /// **'Connection Page'**
  String get tellerConnectPage;

  /// No description provided for @tellerConnectPageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Opens Teller Connect in a browser and returns the access token to Fingrom'**
  String get tellerConnectPageTooltip;

  /// No description provided for @tellerDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of US banks and card issuers through Teller with your own application registered at teller.io (the free plan allows 100 live bank connections). Access is read-only: no payments are made.'**
  String get tellerDescription;

  /// No description provided for @tellerDisconnected.
  ///
  /// In en, this message translates to:
  /// **'The bank connection requires your attention (e.g. a new login or a confirmation code): connect the bank again'**
  String get tellerDisconnected;

  /// No description provided for @tellerEnvironment.
  ///
  /// In en, this message translates to:
  /// **'Environment'**
  String get tellerEnvironment;

  /// No description provided for @tellerHeadline.
  ///
  /// In en, this message translates to:
  /// **'Teller (US)'**
  String get tellerHeadline;

  /// No description provided for @tellerIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Fill in the application ID; the certificate and the private key are required for real bank data'**
  String get tellerIncomplete;

  /// No description provided for @tellerKey.
  ///
  /// In en, this message translates to:
  /// **'Private Key (PEM)'**
  String get tellerKey;

  /// No description provided for @tellerKeyInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid private key: a PEM block \"PRIVATE KEY\" is expected'**
  String get tellerKeyInvalid;

  /// No description provided for @tellerKeyTooltip.
  ///
  /// In en, this message translates to:
  /// **'Downloaded together with the certificate; stored encrypted. Leave empty to keep the stored key'**
  String get tellerKeyTooltip;

  /// No description provided for @tellerMissingCertificate.
  ///
  /// In en, this message translates to:
  /// **'Teller rejected the request without a client certificate: upload the certificate and the private key, or choose the sandbox'**
  String get tellerMissingCertificate;

  /// No description provided for @tellerSteps.
  ///
  /// In en, this message translates to:
  /// **'How to connect:\n1. Sign up at teller.io and open the Teller Dashboard\n2. Copy the Application ID, then create and download a certificate with its private key (Certificates)\n3. Fill them in below and choose the environment (sandbox: test data, sign in to a bank as \"username\" with \"password\")\n4. Press \"Connect Bank\" and sign in to your bank on the opened page\n5. Select the account and the budget category, then press \"Import Transactions\"'**
  String get tellerSteps;

  /// No description provided for @tellerUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload File'**
  String get tellerUpload;

  /// No description provided for @termPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get termPrivacy;

  /// No description provided for @termUse.
  ///
  /// In en, this message translates to:
  /// **'Terms of Use'**
  String get termUse;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @titleAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Enter Account Identifier'**
  String get titleAccountTooltip;

  /// No description provided for @titleBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Enter Budget Category Name'**
  String get titleBudgetTooltip;

  /// No description provided for @titleGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get titleGoal;

  /// No description provided for @titleGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Define Goal Description'**
  String get titleGoalTooltip;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get total;

  /// No description provided for @transactionFile.
  ///
  /// In en, this message translates to:
  /// **'Fingrom Transactions Log File (.log)'**
  String get transactionFile;

  /// No description provided for @transferHeadline.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferHeadline;

  /// No description provided for @transferTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set Transfer Details'**
  String get transferTooltip;

  /// No description provided for @transfersHeadline.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get transfersHeadline;

  /// No description provided for @typeButton.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get typeButton;

  /// No description provided for @upDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Up spending and saver accounts with a Personal Access Token. Transfers between linked Up accounts (including Round Ups) are imported as transfers. Access is read-only: no payments are made.'**
  String get upDescription;

  /// No description provided for @upHeadline.
  ///
  /// In en, this message translates to:
  /// **'Up Banking API (Australia)'**
  String get upHeadline;

  /// No description provided for @upToken.
  ///
  /// In en, this message translates to:
  /// **'Personal Access Token'**
  String get upToken;

  /// No description provided for @upTokenSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get a Personal Access Token:\n1. Open the Up app and go to Data sharing → Personal Access Token (or sign in at api.up.com.au)\n2. Create a token and copy it (it starts with \"up:yeah:\"); a new token replaces the previous one\n3. Paste it below and press \"Connect\"\n4. Link every Up account (including savers) to have transfers between them imported as transfers'**
  String get upTokenSteps;

  /// No description provided for @upTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created in the Up app or at api.up.com.au; stored encrypted. Only the latest token is valid'**
  String get upTokenTooltip;

  /// No description provided for @updateAccountTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Account'**
  String get updateAccountTooltip;

  /// No description provided for @updateBillTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Bill'**
  String get updateBillTooltip;

  /// No description provided for @updateBudgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Budget Category'**
  String get updateBudgetTooltip;

  /// No description provided for @updateGoalTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Goal'**
  String get updateGoalTooltip;

  /// No description provided for @updatePaymentTooltip.
  ///
  /// In en, this message translates to:
  /// **'Update Payment'**
  String get updatePaymentTooltip;

  /// No description provided for @username.
  ///
  /// In en, this message translates to:
  /// **'Username (Account)'**
  String get username;

  /// No description provided for @uuid.
  ///
  /// In en, this message translates to:
  /// **'Unique Transaction Identifier'**
  String get uuid;

  /// No description provided for @validTillDate.
  ///
  /// In en, this message translates to:
  /// **'Valid Till'**
  String get validTillDate;

  /// No description provided for @webDav.
  ///
  /// In en, this message translates to:
  /// **'Web Distributed Authoring and Versioning (WebDav)'**
  String get webDav;

  /// No description provided for @wiseDescription.
  ///
  /// In en, this message translates to:
  /// **'Import balances and transactions of Wise multi-currency accounts with a Personal API Token. Conversions between linked balances are imported as transfers. Access is read-only: no payments are made.'**
  String get wiseDescription;

  /// No description provided for @wiseHeadline.
  ///
  /// In en, this message translates to:
  /// **'Wise API (Global)'**
  String get wiseHeadline;

  /// No description provided for @wiseNoProfiles.
  ///
  /// In en, this message translates to:
  /// **'No Wise profiles are available for the token'**
  String get wiseNoProfiles;

  /// No description provided for @wiseProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get wiseProfile;

  /// No description provided for @wiseScaRequired.
  ///
  /// In en, this message translates to:
  /// **'Wise requires a strong customer authentication: open the statement of this balance in the Wise app, then retry'**
  String get wiseScaRequired;

  /// No description provided for @wiseToken.
  ///
  /// In en, this message translates to:
  /// **'Personal API Token'**
  String get wiseToken;

  /// No description provided for @wiseTokenSteps.
  ///
  /// In en, this message translates to:
  /// **'How to get a Personal API Token:\n1. Sign in at wise.com in a browser (tokens cannot be created in the mobile app)\n2. Open Settings → Integrations and tools → API tokens\n3. Choose \"Add new token\", name it (e.g. Fingrom), and select \"Read only\" access\n4. Confirm with two-step verification and copy the token\n5. Paste it below and press \"Connect\"'**
  String get wiseTokenSteps;

  /// No description provided for @wiseTokenTooltip.
  ///
  /// In en, this message translates to:
  /// **'Created in Wise under Settings → API tokens (read-only if offered); stored encrypted'**
  String get wiseTokenTooltip;

  /// No description provided for @zoomState.
  ///
  /// In en, this message translates to:
  /// **'Zoom In / Zoom Out'**
  String get zoomState;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'ar',
        'az',
        'be',
        'cs',
        'de',
        'en',
        'es',
        'fa',
        'fr',
        'hi',
        'id',
        'it',
        'ja',
        'ka',
        'ko',
        'nl',
        'pl',
        'pt',
        'ro',
        'ru',
        'tr',
        'uk',
        'uz',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'be':
      {
        switch (locale.countryCode) {
          case 'EU':
            return AppLocalizationsBeEu();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'cs':
      return AppLocalizationsCs();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'ko':
      return AppLocalizationsKo();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'uz':
      return AppLocalizationsUz();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
