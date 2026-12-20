// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'در باره';

  @override
  String get account => 'حساب';

  @override
  String get accountFrom => 'از حساب';

  @override
  String get accountHeadline => 'حساب ها';

  @override
  String get accountTo => 'به حساب';

  @override
  String get accountTooltip => 'حساب ها را باز کنید';

  @override
  String get accountType => 'نوع حساب';

  @override
  String get accountTypeTooltip => 'نوع حساب را انتخاب کنید';

  @override
  String get activate => 'فعال کنید';

  @override
  String get actualData => 'داده های تاریخی';

  @override
  String get addAccountTooltip => 'اضافه کردن حساب';

  @override
  String get addBudgetTooltip => 'اضافه کردن دسته بودجه جدید';

  @override
  String get addGoalTooltip => 'افزودن هدف جدید';

  @override
  String get addMainTooltip => 'صورتحساب، درآمد یا انتقال را اضافه کنید';

  @override
  String afterNDays(Object value) {
    return 'پس از $value روز';
  }

  @override
  String get akahuAppToken => 'توکن App ID';

  @override
  String get akahuDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های بانک‌های نیوزیلند متصل به Akahu با برنامه شخصی رایگان خودتان. Akahu داده‌ها را طبق برنامه زمانی خود (روزانه) از بانک‌ها به‌روزرسانی می‌کند، بنابراین ممکن است آخرین تراکنش‌ها دیرتر نمایش داده شوند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get akahuHeadline => 'Akahu Personal App (نیوزیلند)';

  @override
  String get akahuInactive =>
      'Akahu دسترسی به این حساب را از دست داده است: آن را در my.akahu.nz/connections دوباره متصل کنید';

  @override
  String get akahuIncomplete => 'توکن App ID و توکن دسترسی کاربر را وارد کنید';

  @override
  String get akahuRefresh => 'به‌روزرسانی داده‌ها';

  @override
  String get akahuRefreshed =>
      'از Akahu خواسته شد داده‌های جدید را از بانک‌ها دریافت کند: چند دقیقه دیگر وارد کردن را دوباره امتحان کنید (حداکثر یک بار در ساعت)';

  @override
  String get akahuSteps =>
      'نحوه دریافت توکن‌ها:\n1. در my.akahu.nz ثبت‌نام کنید و بانک‌های خود را متصل کنید\n2. صفحه «Developers» را باز کنید، شرایط توسعه‌دهندگان را بپذیرید و احراز هویت چندعاملی را راه‌اندازی کنید\n3. توکن App ID و توکن دسترسی کاربر را کپی کنید\n4. آن‌ها را در زیر جای‌گذاری کرده و «اتصال» را بزنید';

  @override
  String get akahuTokenTooltip =>
      'در صفحه «Developers» در my.akahu.nz نمایش داده می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get akahuUserToken => 'توکن دسترسی کاربر';

  @override
  String get amountFrom => 'از مبلغ';

  @override
  String get amountTo => 'به مبلغ';

  @override
  String appBuild(Object build) {
    return 'ساخت: $build';
  }

  @override
  String get appInitHeadline => 'اولیه سازی پروژه';

  @override
  String get appStartHeadline => 'راه اندازی اولیه';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'نسخه: $version';
  }

  @override
  String get automationHeadline => 'اتوماسیون';

  @override
  String get automationTypeDays => 'بعد از چند روز';

  @override
  String get backTooltip => 'برگرد';

  @override
  String get balance => 'تراز واقعی';

  @override
  String get balanceDate => 'به روز رسانی تاریخ موجودی';

  @override
  String get balanceDateTooltip =>
      'نتایج و درآمدهای قبل از این تاریخ بر روی مانده تأثیری نخواهد داشت';

  @override
  String get balanceTooltip => 'تعادل را تنظیم کنید';

  @override
  String get bankAccount => 'حساب بانکی';

  @override
  String get bill => 'بیل';

  @override
  String get billHeadline => 'صورتحساب';

  @override
  String get billSetTooltip => 'مقدار را تنظیم کنید';

  @override
  String billSum(Object value) {
    return 'صورت حساب: $value';
  }

  @override
  String get billTooltip => 'قبوض را باز کنید';

  @override
  String get billTypeTooltip => '[نوع] صورتحساب، درآمد یا انتقال';

  @override
  String get brightnessTheme => 'تم روشنایی';

  @override
  String get btnAdd => 'اضافه کردن';

  @override
  String get btnCancel => 'لغو کنید';

  @override
  String get btnConfirm => 'تایید';

  @override
  String get btnMore => 'بیشتر';

  @override
  String get budget => 'دسته بندی بودجه';

  @override
  String get budgetHeadline => 'بودجه ها';

  @override
  String get budgetLimit => 'محدودیت در ماه';

  @override
  String get budgetLimitHeadline => 'تنظیمات حد';

  @override
  String get budgetPositive => 'بودجه، مدیر خلاصه';

  @override
  String get budgetPositiveOff => 'نادیده گرفتن مقادیر منفی';

  @override
  String get budgetPositiveOn => 'شامل مقادیر منفی';

  @override
  String get budgetRelativeLimit => 'ضریب نسبی در ماه';

  @override
  String get budgetTooltip => 'باز کردن انواع بودجه';

  @override
  String get budgetType => 'فاصله بودجه بندی';

  @override
  String get budgetTypeAsIs => 'نامحدود';

  @override
  String get budgetTypeFixed => 'ثابت شد';

  @override
  String get budgetTypeMonth => 'ماهانه';

  @override
  String get budgetTypeRelative => 'نسبی';

  @override
  String get budgetTypeWeek => 'هفتگی';

  @override
  String get budgetTypeYear => 'سالانه';

  @override
  String get cash => 'پول نقد';

  @override
  String get chartBarRace => 'مسابقه نوار برای دسته بندی ها';

  @override
  String get chartFlow => 'نمودار جریان: درآمد و هزینه‌ها بر اساس دسته‌ها';

  @override
  String get chartFlowCarried => 'منتقل‌شده';

  @override
  String get chartFlowDeficit => 'هزینهٔ اضافی';

  @override
  String get chartFlowOther => 'سایر';

  @override
  String get chartFlowUnspent => 'خرج‌نشده';

  @override
  String get chartForecast => 'نمودار پیش بینی';

  @override
  String get chartOHLC => 'نمودار کندل استیک (باز-بالا-بستن-پایین).';

  @override
  String get chartYtdExpense => 'هزینه های سال به روز';

  @override
  String get clear => 'کاهش ارزش';

  @override
  String get closeTooltip => 'بستن';

  @override
  String get closedAt => 'تا تاریخ به پایان رسید';

  @override
  String get cmpChart => 'نمودارها';

  @override
  String get cmpRecent => 'موارد اخیر';

  @override
  String get cmpRecentCount => 'اندازه فهرست';

  @override
  String get coAuthor => 'نویسنده';

  @override
  String get coConsult => 'مشاور';

  @override
  String get coDeveloper => 'توسعه دهنده';

  @override
  String get coNew => 'پیوستن';

  @override
  String get coPromoter => 'مروج';

  @override
  String get coTranslator => 'مترجم';

  @override
  String get coef => 'ضریب';

  @override
  String get collapse => 'بخش کوچک کردن (بازیابی).';

  @override
  String get color => 'رنگ';

  @override
  String get colorApp => 'سفارشی';

  @override
  String get colorBackground => 'زمینه';

  @override
  String get colorDark => 'تاریک';

  @override
  String get colorInversePrimary => 'معکوس اولیه';

  @override
  String get colorInverseSurface => 'سطح معکوس';

  @override
  String get colorLight => 'سبک';

  @override
  String get colorOnInverseSurface => 'در سطح معکوس';

  @override
  String get colorOnSecondary => 'در ثانویه';

  @override
  String get colorOnSecondaryContainer => 'روی کانتینر';

  @override
  String get colorPrimary => 'اولیه';

  @override
  String get colorRestore => 'پالت را بازنشانی کنید';

  @override
  String get colorSecondary => 'ثانوی';

  @override
  String get colorSystem => 'پیش فرض';

  @override
  String get colorTheme => 'جعبه رنگ نقاشی';

  @override
  String get colorTooltip => 'یک رنگ را انتخاب کنید';

  @override
  String get colorType => 'نوع رنگ';

  @override
  String get colorUser => 'شخصی';

  @override
  String columnMap(Object value) {
    return 'نقشه برداری برای ستون \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - نگاشت ستون را انتخاب کنید';
  }

  @override
  String get completeGoalTooltip => 'هدف کامل';

  @override
  String get confirmHeader => 'اقدام را تأیید کنید';

  @override
  String get confirmTooltip => 'مطمئنی؟ این عمل قابل لغو نیست.';

  @override
  String get contributors => 'مشارکت کنندگان';

  @override
  String get conversion => 'تبدیل';

  @override
  String conversionMessage(Object currency) {
    return 'گرفته شده در $currency';
  }

  @override
  String get copiedToClipboard => 'کپی شده به کلیپ بورد';

  @override
  String get createAccountHeader => 'ایجاد حساب جدید';

  @override
  String get createAccountTooltip => 'ایجاد حساب جدید';

  @override
  String get createBillHeader => 'تراکنش جدید ایجاد کنید';

  @override
  String get createBillTooltip => 'لایحه جدید اضافه کنید';

  @override
  String get createBudgetHeader => 'دسته بندی بودجه جدید';

  @override
  String get createBudgetTooltip => 'دسته بندی بودجه جدید ایجاد کنید';

  @override
  String get createGoalHeader => 'ایجاد هدف';

  @override
  String get createGoalTooltip => 'افزودن هدف جدید';

  @override
  String get createIncomeTooltip => 'افزودن درآمد جدید';

  @override
  String get createPaymentTooltip => 'افزودن پرداخت جدید';

  @override
  String get createTransferTooltip => 'ایجاد انتقال';

  @override
  String get credit => 'اعتبار';

  @override
  String get creditCard => 'کارت اعتباری';

  @override
  String get currency => 'واحد پول';

  @override
  String get currencyAddHeadline => 'مبادله ارز';

  @override
  String get currencyAddTooltip => 'اضافه کردن نرخ تبدیل ارز';

  @override
  String get currencyDefault => 'ارز پیش فرض';

  @override
  String get currencyDistribution => 'توزیع';

  @override
  String currencyExchange(Object from, Object to) {
    return 'مبادله ارز: $from -> $to';
  }

  @override
  String get currencyHeadline => 'ارزها';

  @override
  String currencyIn(Object value) {
    return 'در $value';
  }

  @override
  String get currencyShort => 'واحد پول';

  @override
  String get currencyTooltip => 'نوع ارز (کد)';

  @override
  String get currencyUpdateTooltip => 'به روز رسانی نرخ ارز';

  @override
  String get currentDate => 'نشانگر تاریخ فعلی';

  @override
  String get customAddTooltip => 'افزودن ویجت';

  @override
  String get customDeleteTooltip => 'حذف سفارشی سازی';

  @override
  String get customSaveTooltip => 'ذخیره سفارشی سازی';

  @override
  String get customizeTooltip => 'سفارشی کردن صفحه';

  @override
  String get darkMode => 'تاریک';

  @override
  String get dateFormat => 'فرمت تاریخ';

  @override
  String get dateRange => 'نطاق تاریخ';

  @override
  String get dateTooltip => 'تاریخ را انتخاب کنید';

  @override
  String get dayMonday => 'دوشنبه';

  @override
  String get daySaturday => 'شنبه';

  @override
  String get dayStartOfMonth => 'شروع ماه';

  @override
  String get dayStartOfWeek => 'شروع هفته';

  @override
  String get daySunday => 'یکشنبه';

  @override
  String get deactivateAction => 'غیرفعال کردن حفاظت با رمز عبور';

  @override
  String get debitCard => 'کارت اعتباری';

  @override
  String def(Object value) {
    return 'مقدار پیش‌فرض برای \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'غیرفعال کردن اکانت';

  @override
  String get deleteBillTooltip => 'بیل را حذف کنید';

  @override
  String get deleteBudgetTooltip => 'غیرفعال کردن دسته بودجه';

  @override
  String get deleteGoalTooltip => 'حذف هدف';

  @override
  String get deleteInvoiceTooltip => 'حذف فاکتور';

  @override
  String get deletePaymentTooltip => 'حذف پرداخت';

  @override
  String get deleteTooltip => 'حذف';

  @override
  String get deleteTransferTooltip => 'حذف انتقال';

  @override
  String get deposit => 'سپرده';

  @override
  String get description => 'شرح';

  @override
  String get descriptionTooltip => 'تنظیم جزئیات هزینه';

  @override
  String get design => 'حالت طراحی (فرهنگ خاص)';

  @override
  String get designAsiaGeneral => 'ژنرال آسیا';

  @override
  String get designGermany => 'آلمان';

  @override
  String get designGlobal => 'جهانی';

  @override
  String get designRtlGeneral => 'حروف راست به چپ';

  @override
  String get details => 'جزئیات';

  @override
  String get detailsTooltip => '****2345 - 4 رقم آخر شماره';

  @override
  String get dtAm => 'صبح';

  @override
  String get dtAmPm => 'ساعت در صبح / بعد از ظهر (0 تا 11)';

  @override
  String get dtDay => 'روز در ماه';

  @override
  String get dtEscape => 'فرار برای متن';

  @override
  String get dtHalfHour => 'ساعت در صبح / بعد از ظهر (1 تا 12)';

  @override
  String get dtHour => 'ساعت در روز (0 تا 23)';

  @override
  String get dtMinute => 'دقیقه در ساعت';

  @override
  String get dtMonth => 'ماه در سال';

  @override
  String get dtNamedDay => 'روز هفته';

  @override
  String get dtPm => 'بعد از ظهر';

  @override
  String get dtQuote => 'نقل قول تک';

  @override
  String get dtSecond => 'ثانیه در دقیقه';

  @override
  String get dtYear => 'سال';

  @override
  String get editAccountHeader => 'به روز رسانی حساب کاربری';

  @override
  String get editAccountTooltip => 'ویرایش حساب';

  @override
  String get editBillHeader => 'به روز رسانی بیل';

  @override
  String get editBillTooltip => 'لایحه را ویرایش کنید';

  @override
  String get editBudgetHeader => 'به روز رسانی رده بودجه';

  @override
  String get editBudgetTooltip => 'ویرایش دسته بندی بودجه';

  @override
  String get editGoalHeader => 'به روز رسانی هدف';

  @override
  String get editGoalTooltip => 'ویرایش هدف';

  @override
  String get editInvoiceTooltip => 'ویرایش فاکتور';

  @override
  String get editPaymentTooltip => 'ویرایش پرداخت';

  @override
  String get editTooltip => 'ویرایش کنید';

  @override
  String get editTransferTooltip => 'ویرایش انتقال';

  @override
  String get enableBankingAppId => 'شناسه برنامه';

  @override
  String get enableBankingBank => 'بانک';

  @override
  String get enableBankingCode => 'نشانی صفحه‌ای که پس از مجوزدهی باز می‌شود';

  @override
  String get enableBankingCodeTooltip =>
      'دسترسی را در بانک تأیید کنید، سپس نشانی را از مرورگر کپی کرده و اینجا جای‌گذاری کنید';

  @override
  String get enableBankingCountry => 'کشور (کد ISO، مثلاً DE)';

  @override
  String get enableBankingDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های بانک‌های اروپایی از طریق Enable Banking API (PSD2) با برنامه خودتان که در enablebanking.com ثبت شده است. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'شناسه برنامه، کلید خصوصی، نشانی URL بازگشت و کشور را وارد کنید';

  @override
  String get enableBankingKey => 'کلید خصوصی (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'کلید خصوصی نامعتبر: بلوک PEM «PRIVATE KEY» مورد انتظار است';

  @override
  String get enableBankingKeyNotRsa =>
      'کلید خصوصی نامعتبر: کلید RSA مورد انتظار است';

  @override
  String get enableBankingKeyTooltip =>
      'همراه با برنامه در Enable Banking Control Panel ساخته می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. برای نگه‌داشتن کلید ذخیره‌شده خالی بگذارید';

  @override
  String get enableBankingLoadBanks => 'بارگیری بانک‌ها';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking صفحه مجوزدهی را برنگرداند';

  @override
  String get enableBankingNoCode => 'کد مجوزدهی در نشانی یافت نشد';

  @override
  String get enableBankingRedirect => 'نشانی URL بازگشت';

  @override
  String get enableBankingRedirectTooltip =>
      'برای برنامه ثبت شده است؛ بانک پس از مجوزدهی به آن بازمی‌گردد';

  @override
  String get enableBankingStateMismatch =>
      'این نشانی متعلق به مجوزدهی دیگری است، دوباره متصل شوید';

  @override
  String get encryptionMode => 'رمزگذاری داده ها';

  @override
  String error(Object value) {
    return 'خطا: $value';
  }

  @override
  String get errorExpired => 'کارت منقضی شده است';

  @override
  String get errorNegative => 'نمی تواند منفی باشد! لطفاً خطا را برطرف کنید';

  @override
  String get example => 'مثال';

  @override
  String get expand => 'گسترش بخش';

  @override
  String get expense => 'مقدار هزینه ها';

  @override
  String get expenseDateTime => 'صورتحساب در';

  @override
  String get expenseHeadline => 'هزینه';

  @override
  String get expenseTransfer => 'مبلغ انتقال';

  @override
  String exportFile(Object value) {
    return 'صادر کردن به عنوان .$value-فایل';
  }

  @override
  String get exportFileHint =>
      'هزینه‌ها و درآمدها در یک صفحه‌گسترده ذخیره می‌شوند، یک برگه برای هر ماه';

  @override
  String get exportToFile => 'صدور به فایل';

  @override
  String get failData => 'کسر مبلغ';

  @override
  String get finTsApproved => 'در برنامه بانک تأیید شد';

  @override
  String get finTsBankCode => 'کد بانک (BLZ)';

  @override
  String get finTsCustomerId => 'شناسه مشتری (اگر با شناسه کاربر متفاوت است)';

  @override
  String get finTsDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌ها از بانک‌هایی که از FinTS 4.1 (PIN/TAN) پشتیبانی می‌کنند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'نشانی URL سرور، کد بانک، شناسه کاربر و شماره ثبت محصول را وارد کنید';

  @override
  String finTsLoginChanged(Object value) {
    return 'بانک اطلاعات ورود را تغییر داده است، شناسه کاربر یا شناسه مشتری را به‌روز کنید: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'بانک ورود قبلی را رد کرد: $value. با PIN واردشده دوباره تلاش شود؟';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'فقط برای این نشست استفاده می‌شود و هرگز ذخیره نمی‌شود';

  @override
  String get finTsProductId => 'شماره ثبت محصول';

  @override
  String get finTsProductIdTooltip =>
      'توسط Deutsche Kreditwirtschaft به سازنده برنامه اعطا می‌شود';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'احراز هویت تراکنش (TAN)';

  @override
  String get finTsTanMedium => 'انتخاب رسانه TAN';

  @override
  String get finTsTanMethod => 'انتخاب روش TAN';

  @override
  String get finTsUrl => 'نشانی URL سرور FinTS بانک';

  @override
  String get finTsUserId => 'شناسه کاربر (ورود)';

  @override
  String get finTsVersion => 'نسخه پروتکل';

  @override
  String get finTsWebUnsupported =>
      'سرورهای بانک اجازه دسترسی از مرورگر را نمی‌دهند. از برنامه دسکتاپ یا موبایل استفاده کنید.';

  @override
  String get flowTypeInvoice => 'صورتحساب';

  @override
  String get flowTypeTooltip => 'نوع مبلغ: قبض، فاکتور';

  @override
  String get forecastData => 'پیش بینی';

  @override
  String get from => 'از جانب';

  @override
  String get goNextTooltip => 'برو بعدی';

  @override
  String get goalHeadline => 'اهداف';

  @override
  String goalProfit(Object value) {
    return 'هدف اهداف: $value';
  }

  @override
  String get goalProfitTooltip => 'سود در مقابل هدف';

  @override
  String get goalTooltip => 'باز کردن اهداف';

  @override
  String get hasEncrypted => 'پس از تنظیم، قابل تغییر نیست';

  @override
  String get helpTooltip => '[راهنما] نمایش توضیحات آن صفحه';

  @override
  String get homeHeadline => 'صفحه اصلی';

  @override
  String get homeTooltip => 'بازگشت به صفحه اصلی';

  @override
  String get hour => 'ساعت';

  @override
  String get icon => 'آیکون';

  @override
  String get iconTooltip => 'نماد را انتخاب کنید';

  @override
  String get ignoreTooltip => 'چشم پوشی';

  @override
  String get importAppHint =>
      'تراکنش‌ها را در برنامه دیگر به فایل CSV صادر کنید، سپس فایل را اینجا انتخاب کنید';

  @override
  String get importFileHint =>
      'فایلی با تراکنش‌ها یا صورت‌حساب بانکی انتخاب کنید، سپس ستون‌های آن را تطبیق دهید';

  @override
  String importFormatMismatch(Object value) {
    return 'فایل شبیه خروجی $value نیست';
  }

  @override
  String get importFromApp => 'وارد کردن از برنامه دیگر';

  @override
  String get importFromFile => 'وارد کردن از فایل';

  @override
  String get importHeadline => 'واردات / صادرات';

  @override
  String importNotImported(Object value) {
    return 'وارد نشد (انتقال‌ها، برنامه‌ریزی‌شده یا خالی): $value';
  }

  @override
  String get income => 'مقدار درآمد';

  @override
  String get incomeHeadline => 'درآمد';

  @override
  String get incomeHealth => 'رادار سلامت درآمد';

  @override
  String get incomeTooltip => 'تنظیم جزئیات درآمد';

  @override
  String get integrationAccessDenied =>
      'دسترسی لغو شده یا اطلاعات ورود نادرست است';

  @override
  String get integrationConnect => 'اتصال';

  @override
  String get integrationDateFrom => 'وارد کردن تراکنش‌ها از تاریخ';

  @override
  String get integrationDefaultBudgetCategory => 'دسته‌بندی پیش‌فرض بودجه';

  @override
  String get integrationDisconnect => 'قطع اتصال';

  @override
  String get integrationForget => 'فراموش کردن دسترسی';

  @override
  String get integrationHeadline => 'یکپارچه‌سازی‌ها';

  @override
  String integrationHttpError(Object value) {
    return 'سرویس با خطا پاسخ داد (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired => 'فقط نشانی‌های امن (HTTPS) مجاز هستند';

  @override
  String get integrationImport => 'وارد کردن تراکنش‌ها';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'وارد شده: $added، رد شده به دلیل وجود قبلی: $skipped، در انتظار (وارد نشده): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'مبلغ نامعتبر: $value';
  }

  @override
  String get integrationNoAccounts => 'بانک هیچ حسابی ارائه نکرده است';

  @override
  String get integrationPaymentRequired => 'سرویس برای دسترسی پرداخت می‌خواهد';

  @override
  String get integrationSelectTarget =>
      'حساب و دسته بودجه را برای وارد کردن انتخاب کنید';

  @override
  String integrationServiceError(Object value) {
    return 'پیام سرویس: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'پاسخ غیرمنتظره از سرویس';

  @override
  String get investecApiKey => 'کلید API';

  @override
  String get investecClientId => 'شناسه کلاینت';

  @override
  String get investecCredentialsTooltip =>
      'در Investec Online از مسیر Investec Developer → API keys ایجاد می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get investecDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های Investec Private Banking (آفریقای جنوبی) از طریق Programmable Banking API با کلیدهای API شخصی شما. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (آفریقای جنوبی)';

  @override
  String get investecIncomplete =>
      'شناسه کلاینت، رمز محرمانه و کلید API را وارد کنید';

  @override
  String get investecSandbox => 'Sandbox (داده‌های آزمایشی)';

  @override
  String get investecSecret => 'رمز محرمانه';

  @override
  String get investecSteps =>
      'نحوه دریافت کلیدهای API:\n1. وارد Investec Online شوید و در Investec Developer (Programmable Banking) ثبت‌نام کنید\n2. بخش API keys را باز کنید و کلیدی با دسترسی به حساب‌ها و تراکنش‌ها بسازید\n3. آن را با تأیید دومرحله‌ای تأیید کنید و شناسه کلاینت، رمز محرمانه و کلید API را کپی کنید\n4. آن‌ها را در زیر جای‌گذاری کرده و «اتصال» را بزنید';

  @override
  String get invoiceHeadline => 'فاکتورها';

  @override
  String invoiceSum(Object value) {
    return 'فاکتورها: $value';
  }

  @override
  String get isCleaned => 'داده های موجود را حذف کنید';

  @override
  String get isCreated => 'قبلا ایجاد شده است، مراحل بعدی را دنبال کنید!';

  @override
  String get isEncrypted => 'فایل رمزگذاری شده است (به طور پیش فرض)';

  @override
  String get isRequired => 'ضروری';

  @override
  String get language => 'زبان';

  @override
  String get left => 'ترک کرد';

  @override
  String get lightMode => 'سبک';

  @override
  String get link => 'منبع یاب یکنواخت (URL)';

  @override
  String get managerHeadline => 'مدیر';

  @override
  String get mcpCopyCommand => 'کپی فرمان برای Claude Code';

  @override
  String get mcpCopyConfig => 'کپی پیکربندی JSON';

  @override
  String get mcpDescription =>
      'اجازه دهید دستیارهای هوش مصنوعی مانند Claude حساب‌ها، بودجه‌ها، اهداف و تراکنش‌های شما را از طریق Model Context Protocol بخوانند. سرور درون همین برنامه اجرا می‌شود و فقط اتصال‌های این رایانه را با توکن دسترسی زیر می‌پذیرد. تا وقتی افزودن تراکنش را مجاز نکنید، فقط‌خواندنی است.';

  @override
  String get mcpEnable => 'اجرای سرور MCP';

  @override
  String get mcpHeadline => 'دستیارهای هوش مصنوعی (MCP)';

  @override
  String get mcpPort => 'درگاه';

  @override
  String get mcpPortInvalid => 'درگاه باید عددی از ۱۰۲۴ تا ۶۵۵۳۵ باشد';

  @override
  String get mcpPrivacy =>
      'آنچه دستیار می‌خواند برای ارائه‌دهنده‌اش فرستاده می‌شود. هنگامی که از سرور استفاده نمی‌کنید آن را خاموش کنید.';

  @override
  String get mcpResetToken => 'توکن جدید';

  @override
  String get mcpToken => 'توکن دسترسی';

  @override
  String get mcpUrl => 'نشانی سرور';

  @override
  String get mcpWrite => 'اجازهٔ افزودن هزینه، درآمد و انتقال';

  @override
  String get mcpWriteHint =>
      'دستیار می‌تواند تراکنش‌های جدید ثبت کند؛ تراکنش‌های موجود هرگز تغییر نمی‌کنند. برای اعمال، دستیار را دوباره وصل کنید';

  @override
  String get meaning => 'معنی';

  @override
  String get metricsHeadline => 'معیارهای';

  @override
  String get metricsTooltip => 'معیارهای';

  @override
  String get milestones => 'نقاط عطفی';

  @override
  String get minute => 'دقیقه';

  @override
  String get missingContent => 'فایل قابل پردازش نیست (یا لغو می شود)';

  @override
  String get monobankCreateAccount => 'ایجاد حساب';

  @override
  String get monobankDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های کارت‌ها و قلک‌های monobank با یک توکن شخصی. monobank در هر دقیقه یک درخواست را مجاز می‌داند: وارد کردن یک دوره طولانی چند دقیقه طول می‌کشد. دسترسی فقط خواندنی: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get monobankHeadline => 'monobank Personal API (اوکراین)';

  @override
  String get monobankJar => 'قلک';

  @override
  String monobankProgress(Object done, Object total) {
    return 'درخواست صورت‌حساب‌ها: $done از $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank در هر دقیقه یک درخواست را مجاز می‌داند: درخواست بعدی پس از $value ثانیه';
  }

  @override
  String get monobankToken => 'توکن شخصی';

  @override
  String get monobankTokenSteps =>
      'نحوه دریافت توکن شخصی:\n1. api.monobank.ua را در مرورگر باز کنید\n2. کد QR را با برنامه monobank اسکن کرده و دسترسی را تأیید کنید\n3. توکن را از صفحه کپی کنید\n4. آن را در زیر جای‌گذاری کرده و «اتصال» را بزنید\n5. هر کارت یا قلک را به یک حساب پیوند دهید (یا یکی ایجاد کنید) و وارد کنید';

  @override
  String get monobankTokenTooltip =>
      'پس از اسکن کد QR در برنامه monobank در api.monobank.ua صادر می‌شود؛ به صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get monzoApprove =>
      'دسترسی را در برنامه Monzo تأیید کنید، سپس دوباره «اتصال» را بزنید';

  @override
  String get monzoClientId => 'شناسه کلاینت';

  @override
  String get monzoClientSecret => 'رمز محرمانه کلاینت';

  @override
  String get monzoClientSecretTooltip =>
      'برای کلاینت OAuth در developers.monzo.com نمایش داده می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. برای نگه‌داشتن رمز ذخیره‌شده خالی بگذارید';

  @override
  String get monzoCode => 'نشانی صفحه‌ای که پس از ورود باز می‌شود';

  @override
  String get monzoCodeTooltip =>
      'اگر Fingrom به‌طور خودکار باز نشد، نشانی را از مرورگر کپی کرده و اینجا جای‌گذاری کنید';

  @override
  String get monzoDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های Monzo با کلاینت OAuth شخصی شما که در developers.monzo.com ثبت شده است (فقط برای استفاده شخصی). دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get monzoExpired => 'دسترسی به Monzo منقضی شده است: دوباره متصل شوید';

  @override
  String monzoFullHistory(Object value) {
    return 'تاریخچه کامل تا $value در دسترس است: تاریخ زودتری انتخاب کنید و همین حالا وارد کنید. پس از آن Monzo فقط 90 روز اخیر را ارائه می‌دهد';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (بریتانیا)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo فقط 90 روز اخیر را ارائه می‌دهد: تراکنش‌ها از $value وارد می‌شوند';
  }

  @override
  String get monzoIncomplete =>
      'شناسه کلاینت، رمز محرمانه کلاینت و نشانی URL بازگشت را وارد کنید';

  @override
  String get monzoRedirect => 'نشانی URL بازگشت';

  @override
  String get monzoRedirectTooltip =>
      'دقیقاً همین نشانی را برای کلاینت OAuth تنظیم کنید؛ Monzo پس از ورود به آن بازمی‌گردد';

  @override
  String get monzoSteps =>
      'نحوه اتصال:\n1. با ایمیل حساب Monzo خود وارد developers.monzo.com شوید\n2. Clients → New OAuth Client را باز کنید، «Confidential» را انتخاب کنید و نشانی URL بازگشت نمایش‌داده‌شده در زیر را تنظیم کنید\n3. شناسه کلاینت و رمز محرمانه کلاینت را کپی کنید، در زیر جای‌گذاری کرده و «اتصال» را بزنید\n4. پیوند ارسال‌شده با ایمیل را باز کنید، دسترسی را در برنامه Monzo تأیید کنید و دوباره «اتصال» را بزنید\n5. بی‌درنگ وارد کنید: تاریخچه کامل فقط تا 5 دقیقه پس از تأیید در دسترس است، پس از آن فقط 90 روز اخیر';

  @override
  String get navigationTooltip => 'منوی اصلی را باز کنید';

  @override
  String netProfit(Object value) {
    return 'سود: $value';
  }

  @override
  String get noChartData => 'داده وجود ندارد (یا کافی نیست) برای نشان دادن';

  @override
  String get notificationAccessSettings => 'دسترسی به اعلان‌ها';

  @override
  String get notificationAccessSteps =>
      'نحوه اعطای دسترسی:\n1. برای باز کردن تنظیمات سیستم \"اعطای دسترسی\" را بزنید\n2. به Fingrom اجازه خواندن اعلان‌ها را بدهید\n3. اگر Android تنظیم محدودشده گزارش داد: اطلاعات برنامه Fingrom → ⋮ → \"اجازه دادن به تنظیمات محدودشده\" را باز کنید و دوباره تلاش کنید\n4. به Fingrom برگردید و برنامه‌هایی را که اعلان‌هایشان خوانده می‌شود انتخاب کنید';

  @override
  String get notificationAccounts => 'کلیدواژه‌های حساب';

  @override
  String get notificationAccountsTooltip =>
      'واژه‌هایی که حساب را در اعلان مشخص می‌کنند (ارقام آخر کارت، نام کیف پول): واژه‌ای بنویسید و برای افزودن Enter را بزنید. در غیر این صورت حساب پیش‌فرض برنامه استفاده می‌شود';

  @override
  String get notificationApps => 'برنامه‌هایی که اعلان‌هایشان خوانده می‌شود';

  @override
  String notificationAutoImported(Object value) {
    return 'افزوده‌شده از اعلان‌ها: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'اعلان‌های شناسایی‌شده بدون تأیید افزوده می‌شوند: هنگام اجرای Fingrom بلافاصله، در غیر این صورت در اجرای بعدی. موارد شناسایی‌نشده منتظر بررسی می‌مانند';

  @override
  String get notificationBalance => 'کلیدواژه‌های موجودی';

  @override
  String get notificationBalanceTooltip =>
      'واژه‌هایی پیش از مبلغی که باید نادیده گرفته شود (موجودی، سقف): واژه‌ای بنویسید و برای افزودن Enter را بزنید';

  @override
  String notificationCaptured(Object value) {
    return 'اعلان‌های دریافت‌شده: $value';
  }

  @override
  String get notificationClear => 'پاک کردن دریافت‌شده‌ها';

  @override
  String get notificationCurrencyTooltip =>
      'مبالغ بدون ارز (مثلاً برداشت 20.00) با این ارز ثبت می‌شوند';

  @override
  String get notificationDefaultAccount => 'حساب پیش‌فرض';

  @override
  String get notificationDescription =>
      'از اعلان‌های برنامه‌های بانکی و پرداخت در این دستگاه تراکنش بسازید. فقط اعلان‌های برنامه‌های انتخاب‌شده خوانده می‌شوند و تا زمان وارد کردن روی دستگاه می‌مانند. مبلغ و ارز به‌طور خودکار شناسایی می‌شوند.';

  @override
  String get notificationGrant => 'اعطای دسترسی';

  @override
  String get notificationIncome => 'کلیدواژه‌های درآمد';

  @override
  String get notificationIncomeTooltip =>
      'واژه‌هایی که اعلان را به عنوان درآمد مشخص می‌کنند: واژه‌ای بنویسید و برای افزودن Enter را بزنید';

  @override
  String get notificationMerchant => 'برچسب‌های فروشنده';

  @override
  String get notificationMerchantTooltip =>
      'واژه‌هایی که پس از آن‌ها دونقطه و نام فروشنده می‌آید (مکان: فروشگاه): واژه‌ای بنویسید و برای افزودن Enter را بزنید';

  @override
  String get notificationNoApps =>
      'هنوز اعلانی دریافت نشده است: برنامه‌ها پس از ارسال اعلان در اینجا نمایش داده می‌شوند';

  @override
  String get notificationUnparsed => 'شناسایی نشد';

  @override
  String get notifyHeadline => 'تجزیه کننده اطلاعیه ها';

  @override
  String get ok => 'خوب';

  @override
  String get orderPin => 'ترتیب اولویت بندی شده';

  @override
  String get orderUnpin => 'نظم عمومی';

  @override
  String get outputFile => 'مقصد فایل';

  @override
  String get parseFile => 'تجزیه فایل';

  @override
  String get password => 'کلمه عبور';

  @override
  String get path => 'نام فایل (برای ذخیره یا بارگیری از)';

  @override
  String get paymentType => 'فاصله پرداخت';

  @override
  String get paymentsHeadline => 'پرداخت های مکرر';

  @override
  String get pearDisabled => '-- معلول --';

  @override
  String get pearLoading => 'در حال پیش رفت...';

  @override
  String get peerAccept => 'تایید کنید';

  @override
  String get peerAction => 'عمل';

  @override
  String get peerClosed => 'خاتمه یافت';

  @override
  String get peerConnect => 'اتصال دستگاه';

  @override
  String get peerConnectBtn => 'متصل شود';

  @override
  String get peerDelete => 'حذف';

  @override
  String get peerDevice => 'دستگاه های متصل';

  @override
  String get peerId => 'شناسه دستگاه شما برای اتصال';

  @override
  String get peerOffline => 'آفلاین';

  @override
  String get peerOnline => 'متصل';

  @override
  String get peerOtherId => 'شناسه دستگاه برای اتصال';

  @override
  String get peerPending => 'انتظار';

  @override
  String get peerPing => 'پینگ';

  @override
  String get peerSent => 'داده ها به دستگاه های متصل منتقل می شوند';

  @override
  String get peerStatus => 'وضعیت';

  @override
  String get peerSync => 'انتقال داده ها';

  @override
  String pickFile(Object value) {
    return 'فایل .$value-را انتخاب کنید';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'در Plaid Dashboard نمایش داده می‌شود (Developers → Keys)';

  @override
  String get plaidConnectBank => 'اتصال بانک';

  @override
  String get plaidCountries => 'کشورها';

  @override
  String get plaidCountriesTooltip =>
      'کدهای ISO کشورهای بانک‌های شما، جداشده با کاما (مثلاً US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های بانک‌های آمریکا، کانادا، بریتانیا و اروپا از طریق Plaid با کلیدهای شخصی شما از Plaid Dashboard (طرح رایگان Trial امکان ۱۰ اتصال واقعی بانکی را می‌دهد). رمز (Secret) روی همین دستگاه می‌ماند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get plaidDisconnected =>
      'اتصال بانک نیاز به توجه شما دارد (مثلاً ورود دوباره یا تمدید رضایت): بانک را دوباره متصل کنید';

  @override
  String get plaidEnvironment => 'محیط';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Client ID، رمز و کشورها را وارد کنید';

  @override
  String get plaidLinkOpened =>
      'در صفحهٔ بازشدهٔ Plaid وارد بانک خود شوید، سپس به Fingrom بازگردید';

  @override
  String get plaidLinkPending =>
      'هنوز هیچ بانکی در صفحهٔ بازشدهٔ Plaid متصل نشده است: آن را کامل کنید یا دوباره «اتصال بانک» را بزنید';

  @override
  String get plaidNoItems => 'هنوز هیچ بانکی متصل نیست: «اتصال بانک» را بزنید';

  @override
  String get plaidNotReady =>
      'Plaid هنوز در حال دریافت تراکنش‌ها از بانک است: چند دقیقه دیگر دوباره تلاش کنید';

  @override
  String get plaidSecret => 'رمز (Secret)';

  @override
  String get plaidSecretTooltip =>
      'رمز محیط انتخاب‌شده؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. برای نگه‌داشتن رمز ذخیره‌شده خالی بگذارید';

  @override
  String get plaidSteps =>
      'روش اتصال:\n1. در dashboard.plaid.com ثبت‌نام کنید (برای طرح رایگان Trial گزینهٔ «Personal use» را انتخاب کنید)\n2. Client ID و رمز محیط را کپی کنید (Developers → Keys)\n3. آن‌ها را همراه با کشورهای بانک‌هایتان در زیر وارد کنید (sandbox: داده‌های آزمایشی، ورود به بانک با «user_good» و «pass_good»)\n4. «اتصال بانک» را بزنید و در صفحهٔ بازشدهٔ Plaid وارد بانک خود شوید؛ پس از بازگشت به Fingrom، اگر حساب‌ها نمایش داده نشدند «اتصال» را بزنید\n5. حساب و دستهٔ بودجه را انتخاب کنید، سپس «وارد کردن تراکنش‌ها» را بزنید';

  @override
  String pongStatus(Object uuid) {
    return 'درخواست دریافت شده از $uuid';
  }

  @override
  String get privatBankAdd => 'افزودن حساب';

  @override
  String get privatBankDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های تجاری (مشاغل انفرادی و شرکت‌ها) در Privat24 for Business با توکن Autoclient. حساب‌های شخصی توسط API پشتیبانی نمی‌شوند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (اوکراین)';

  @override
  String get privatBankIban => 'IBAN حساب';

  @override
  String get privatBankIbanInvalid =>
      'یک IBAN اوکراینی وارد کنید: UA و سپس ۲۷ رقم';

  @override
  String get privatBankIbanTooltip =>
      'API فهرستی از حساب‌ها ارائه نمی‌دهد: IBAN حساب‌ها را یکی‌یکی اضافه کنید';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank در حال آماده‌سازی صورت‌حساب‌ها است (مرحله $value): چند دقیقه دیگر دوباره تلاش کنید';
  }

  @override
  String get privatBankRemove => 'حذف حساب';

  @override
  String get privatBankToken => 'توکن Autoclient';

  @override
  String get privatBankTokenSteps =>
      'نحوه دریافت توکن Autoclient:\n1. وارد Privat24 for Business شوید\n2. بخش یکپارچه‌سازی (Autoclient) را باز کنید\n3. آن را فعال کرده و توکن را کپی کنید\n4. آن را در زیر جای‌گذاری کرده و «اتصال» را بزنید\n5. IBAN حساب‌های مورد نظر برای وارد کردن را اضافه کنید';

  @override
  String get privatBankTokenTooltip =>
      'در Privat24 for Business در بخش یکپارچه‌سازی (Autoclient) صادر می‌شود؛ به صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get processIsFinished => 'تمام شده!';

  @override
  String progress(Object value) {
    return 'پیشرفت: $value%';
  }

  @override
  String get raiseData => 'مبلغ اضافی';

  @override
  String get recoveryHeadline => 'بهبود';

  @override
  String get recoveryTooltip => 'بهبود یافتن از';

  @override
  String get releases => 'منتشر شده';

  @override
  String get reset => 'تنظیم مجدد';

  @override
  String get returnBack => 'بازگشت به عقب';

  @override
  String get roadmap => 'نقشه راه';

  @override
  String get saveNotification => 'تغییرات ذخیره شد!';

  @override
  String get saveSettingsTooltip => 'صرفه جویی';

  @override
  String get saveTooltip => 'ذخیره در';

  @override
  String search(Object value) {
    return 'نمایش بر اساس الگوی \'$value\'';
  }

  @override
  String get searchTooltip => 'جستجو';

  @override
  String get secureBioNotMatch =>
      'احراز هویت ناموفق بود! لطفاً دوباره تلاش کنید';

  @override
  String get secureBioPromptReason => 'لطفاً برای ادامه احراز هویت کنید';

  @override
  String get secureBioPromptTitle => 'احراز هویت بیومتریک';

  @override
  String get secureOtpCode => 'کد رمز عبور یکباره';

  @override
  String get secureOtpCodeInvalid =>
      'کد نامعتبر! لطفاً کد جدیدی بگیرید و وارد کنید';

  @override
  String get secureOtpDeactivated => 'حفاظت با رمز عبور غیرفعال است';

  @override
  String get securePassword => 'رمز عبور (عبارت بازیابی)';

  @override
  String get securePasswordEmpty => 'رمز عبور نمی‌تواند خالی باشد!';

  @override
  String get securePasswordNotMatch => 'رمزهای عبور مطابقت ندارند!';

  @override
  String get securePasswordRepeat => 'تکرار رمز عبور';

  @override
  String get securityHeadline => 'امنیت';

  @override
  String get settingsBaseHeadline => 'مبانی';

  @override
  String get settingsHeadline => 'تنظیمات';

  @override
  String get settingsSaved => 'تنظیمات ذخیره شد!';

  @override
  String get simpleFinDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های بانک‌ها و صادرکنندگان کارت آمریکایی از طریق SimpleFIN Bridge. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge نشانی دسترسی بدون اطلاعات ورود برگرداند';

  @override
  String get simpleFinToken => 'توکن راه‌اندازی SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'توکن راه‌اندازی وجود ندارد یا قبلاً استفاده شده است';

  @override
  String get simpleFinTokenInvalid => 'توکن راه‌اندازی SimpleFIN نامعتبر است';

  @override
  String get simpleFinTokenTooltip =>
      'در SimpleFIN Bridge شما (مثلاً bridge.simplefin.org) برای این برنامه ساخته می‌شود؛ فقط یک بار قابل استفاده است';

  @override
  String get skipFromTotals => 'حذف از مجموع';

  @override
  String get skipTooltip => 'رد شدن از مرحله(های)';

  @override
  String get sortTooltip => 'مرتب سازی آیتم ها';

  @override
  String get sortingAmountAsc => 'مقدار صعودی';

  @override
  String get sortingAmountDesc => 'مقدار نزولی';

  @override
  String get sortingCreatedAtAsc => 'ایجاد شده در صعودی';

  @override
  String get sortingCreatedAtDesc => 'ایجاد شده در نزولی';

  @override
  String get sortingTitleAsc => 'عنوان صعودی';

  @override
  String get sortingTitleDesc => 'عنوان نزولی';

  @override
  String get sortingUpdatedAtAsc => 'به‌روزرسانی شده در صعودی';

  @override
  String get sortingUpdatedAtDesc => 'به‌روزرسانی شده در نزولی';

  @override
  String get spent => 'صرف کرد';

  @override
  String get splitCancelTooltip => 'لغو تقسیم در ماه';

  @override
  String get splitHeadline => 'تقسیم حساب';

  @override
  String get splitTooltip => 'محدودیت ها را در ماه اعلام کنید';

  @override
  String get starlingDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های Starling Bank با توکن دسترسی شخصی از حساب توسعه‌دهنده رایگان شما. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get starlingHeadline => 'Starling Bank Personal Access (بریتانیا)';

  @override
  String get starlingScopes =>
      'توکن فاقد یک مجوز است: آن را با دامنه‌های \"account:read\"، \"balance:read\" و \"transaction:read\" ایجاد کنید';

  @override
  String get starlingToken => 'توکن دسترسی شخصی';

  @override
  String get starlingTokenSteps =>
      'نحوه دریافت توکن دسترسی شخصی:\n1. در developer.starlingbank.com ثبت‌نام کنید (رایگان)\n2. Personal Access را باز کنید، حساب Starling خود را اضافه کنید و آن را در برنامه Starling تأیید کنید\n3. توکنی با دامنه‌های \"account:read\"، \"balance:read\" و \"transaction:read\" ایجاد کنید\n4. آن را در زیر جای‌گذاری کرده و «اتصال» را بزنید';

  @override
  String get starlingTokenTooltip =>
      'در developer.starlingbank.com در بخش Personal Access ایجاد می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get subscription =>
      'به عنوان یک پروژه منبع باز، اشتراک هیچ ویژگی اضافی را باز نمی کند. با این حال، به عنوان یک سرمایه گذاری در تکامل و بهبود مستمر برنامه و حفظ در دسترس بودن آن عمل می کند.';

  @override
  String get subscriptionCoffee => 'یک قهوه بخر';

  @override
  String get subscriptionDonorbox => 'از طریق Donorbox مشترک شوید';

  @override
  String get subscriptionGithub => 'از طریق GitHub مشترک شوید';

  @override
  String get subscriptionHeadline => 'حمایت';

  @override
  String get subscriptionPatreon => 'از طریق Patreon مشترک شوید';

  @override
  String get subscriptionPaypal => 'خرید قهوه (پی پال)';

  @override
  String get subscriptionTooltip => 'پشتیبانی (حمایت مالی)';

  @override
  String get success => 'موفق شد';

  @override
  String get summary => 'خلاصه';

  @override
  String get symbol => 'سمبل';

  @override
  String get syncHeadline => 'همگام سازی دستگاه ها';

  @override
  String get systemMode => 'سیستم';

  @override
  String get tags => 'برچسب‌ها';

  @override
  String get tagsEmpty => 'برای برچسب‌های انتخاب‌شده چیزی یافت نشد';

  @override
  String get tagsHeadline => 'جستجو بر اساس برچسب';

  @override
  String get tagsTooltip =>
      'برای افزودن برچسب Enter را فشار دهید یا ویرگول بنویسید';

  @override
  String get tapToOpen => 'برای باز کردن ضربه بزنید';

  @override
  String get targetAmount => 'مقدار هدف';

  @override
  String get tellerAccessToken => 'توکن دسترسی';

  @override
  String get tellerAccessTokenTooltip =>
      'پس از اتصال بانک در صفحه اتصال نمایش داده می‌شود: اگر Fingrom به‌طور خودکار باز نشد، آن را اینجا جای‌گذاری کنید';

  @override
  String get tellerAppId => 'شناسه برنامه';

  @override
  String get tellerAppIdTooltip =>
      'در Teller Dashboard نمایش داده می‌شود و با «app_» شروع می‌شود';

  @override
  String get tellerCertificate => 'گواهی (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'گواهی نامعتبر: بلوک PEM «CERTIFICATE» مورد انتظار است';

  @override
  String get tellerCertificateTooltip =>
      'در Teller Dashboard صادر می‌شود (Certificates)؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. برای نگه‌داشتن گواهی ذخیره‌شده خالی بگذارید';

  @override
  String get tellerConnectBank => 'اتصال بانک';

  @override
  String get tellerConnectPage => 'صفحه اتصال';

  @override
  String get tellerConnectPageTooltip =>
      'Teller Connect را در مرورگر باز می‌کند و توکن دسترسی را به Fingrom بازمی‌گرداند';

  @override
  String get tellerDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های بانک‌ها و صادرکنندگان کارت آمریکایی از طریق Teller با برنامه شخصی شما که در teller.io ثبت شده است (طرح رایگان امکان ۱۰۰ اتصال واقعی بانکی را می‌دهد). دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get tellerDisconnected =>
      'اتصال بانک نیاز به توجه شما دارد (مثلاً ورود دوباره یا کد تأیید): بانک را دوباره متصل کنید';

  @override
  String get tellerEnvironment => 'محیط';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'شناسه برنامه را وارد کنید؛ گواهی و کلید خصوصی برای داده‌های واقعی بانکی لازم است';

  @override
  String get tellerKey => 'کلید خصوصی (PEM)';

  @override
  String get tellerKeyInvalid =>
      'کلید خصوصی نامعتبر: بلوک PEM «PRIVATE KEY» مورد انتظار است';

  @override
  String get tellerKeyTooltip =>
      'همراه با گواهی دانلود می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. برای نگه‌داشتن کلید ذخیره‌شده خالی بگذارید';

  @override
  String get tellerMissingCertificate =>
      'Teller درخواست را بدون گواهی کلاینت رد کرد: گواهی و کلید خصوصی را بارگذاری کنید یا sandbox را انتخاب کنید';

  @override
  String get tellerSteps =>
      'نحوه اتصال:\n1. در teller.io ثبت‌نام کنید و Teller Dashboard را باز کنید\n2. شناسه برنامه را کپی کنید، سپس یک گواهی همراه با کلید خصوصی آن بسازید و دانلود کنید (Certificates)\n3. آن‌ها را در زیر وارد کرده و محیط را انتخاب کنید (sandbox: داده‌های آزمایشی، با \"username\" و \"password\" وارد بانک شوید)\n4. «اتصال بانک» را بزنید و در صفحه بازشده وارد بانک خود شوید\n5. حساب و دسته بودجه را انتخاب کرده و «وارد کردن تراکنش‌ها» را بزنید';

  @override
  String get tellerUpload => 'بارگذاری فایل';

  @override
  String get termPrivacy => 'سیاست حفظ حریم خصوصی';

  @override
  String get termUse => 'شرایط استفاده';

  @override
  String get title => 'عنوان';

  @override
  String get titleAccountTooltip => 'شناسه حساب را وارد کنید';

  @override
  String get titleBudgetTooltip => 'نام دسته بودجه را وارد کنید';

  @override
  String get titleGoal => 'هدف';

  @override
  String get titleGoalTooltip => 'تعریف هدف';

  @override
  String get to => 'به';

  @override
  String get total => 'جمع';

  @override
  String get transactionFile => 'فایل گزارش معاملات Fingrom (log.)';

  @override
  String get transferHeadline => 'انتقال';

  @override
  String get transferTooltip => 'تنظیم جزئیات انتقال';

  @override
  String get transfersHeadline => 'نقل و انتقالات';

  @override
  String get typeButton => 'دکمه';

  @override
  String get upDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های هزینه و پس‌انداز Up با توکن دسترسی شخصی. انتقال‌های بین حساب‌های پیوندشده Up (از جمله Round Ups) به‌عنوان انتقال وارد می‌شوند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get upHeadline => 'Up Banking API (استرالیا)';

  @override
  String get upToken => 'توکن دسترسی شخصی';

  @override
  String get upTokenSteps =>
      'نحوه دریافت توکن دسترسی شخصی:\n1. برنامه Up را باز کنید و به Data sharing → Personal Access Token بروید (یا در api.up.com.au وارد شوید)\n2. یک توکن ایجاد کرده و آن را کپی کنید (با \"up:yeah:\" شروع می‌شود)؛ توکن جدید جایگزین توکن قبلی می‌شود\n3. آن را در زیر جای‌گذاری کرده و «اتصال» را بزنید\n4. همه حساب‌های Up (از جمله حساب‌های پس‌انداز) را پیوند دهید تا انتقال‌های بین آن‌ها به‌عنوان انتقال وارد شوند';

  @override
  String get upTokenTooltip =>
      'در برنامه Up یا در api.up.com.au ایجاد می‌شود؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود. فقط آخرین توکن معتبر است';

  @override
  String get updateAccountTooltip => 'به روز رسانی حساب کاربری';

  @override
  String get updateBillTooltip => 'به روز رسانی بیل';

  @override
  String get updateBudgetTooltip => 'به روز رسانی رده بودجه';

  @override
  String get updateGoalTooltip => 'به روز رسانی هدف';

  @override
  String get updatePaymentTooltip => 'به روز رسانی پرداخت';

  @override
  String get username => 'نام کاربری (حساب)';

  @override
  String get uuid => 'شناسه تراکنش منحصر به فرد';

  @override
  String get validTillDate => 'معتبر تا';

  @override
  String get webDav => 'تالیف و نسخه سازی توزیع شده وب (WebDav)';

  @override
  String get wiseDescription =>
      'وارد کردن موجودی‌ها و تراکنش‌های حساب‌های چندارزی Wise با توکن API شخصی. تبدیل‌های بین موجودی‌های پیوندشده به‌عنوان انتقال وارد می‌شوند. دسترسی فقط خواندنی است: هیچ پرداختی انجام نمی‌شود.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => 'هیچ نمایه Wise برای این توکن در دسترس نیست';

  @override
  String get wiseProfile => 'نمایه';

  @override
  String get wiseScaRequired =>
      'Wise احراز هویت قوی مشتری را الزامی کرده است: صورت‌حساب این موجودی را در برنامه Wise باز کنید و دوباره تلاش کنید';

  @override
  String get wiseToken => 'توکن API شخصی';

  @override
  String get wiseTokenSteps =>
      'نحوه دریافت توکن API شخصی:\n1. در مرورگر وارد wise.com شوید (در برنامه موبایل امکان ساخت توکن وجود ندارد)\n2. تنظیمات ← یکپارچه‌سازی‌ها و ابزارها ← توکن‌های API را باز کنید\n3. «افزودن توکن جدید» را انتخاب کنید، نامی بدهید (مثلاً Fingrom) و دسترسی «فقط خواندنی» را برگزینید\n4. با تأیید دومرحله‌ای تأیید کنید و توکن را کپی کنید\n5. آن را در زیر جای‌گذاری کرده و «اتصال» را بزنید';

  @override
  String get wiseTokenTooltip =>
      'در Wise از مسیر تنظیمات ← توکن‌های API ایجاد می‌شود (در صورت امکان فقط خواندنی)؛ به‌صورت رمزگذاری‌شده ذخیره می‌شود';

  @override
  String get zoomState => 'بزرگنمایی / بزرگنمایی';
}
