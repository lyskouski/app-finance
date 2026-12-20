// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'نبذة عن الشركة';

  @override
  String get account => 'الحساب';

  @override
  String get accountFrom => 'من الحساب';

  @override
  String get accountHeadline => 'الحسابات';

  @override
  String get accountTo => 'إلى الحساب';

  @override
  String get accountTooltip => 'فتح الحسابات';

  @override
  String get accountType => 'نوع الحساب';

  @override
  String get accountTypeTooltip => 'اختر نوع الحساب';

  @override
  String get activate => 'تفعيل';

  @override
  String get actualData => 'البيانات التاريخية';

  @override
  String get addAccountTooltip => 'إضافة حساب';

  @override
  String get addBudgetTooltip => 'إضافة فئة ميزانية جديدة';

  @override
  String get addGoalTooltip => 'إضافة هدف جديد';

  @override
  String get addMainTooltip => 'إضافة فاتورة أو دخل أو تحويل';

  @override
  String afterNDays(Object value) {
    return 'بعد $value أيام';
  }

  @override
  String get akahuAppToken => 'رمز App ID';

  @override
  String get akahuDescription =>
      'استيراد الأرصدة والمعاملات لبنوك نيوزيلندا المتصلة بـ Akahu باستخدام تطبيقك الشخصي المجاني. يحدّث Akahu البيانات من البنوك وفق جدوله الخاص (يوميًا)، لذا قد تظهر أحدث المعاملات لاحقًا. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get akahuHeadline => 'Akahu Personal App (نيوزيلندا)';

  @override
  String get akahuInactive =>
      'فقد Akahu الوصول إلى هذا الحساب: أعد ربطه في my.akahu.nz/connections';

  @override
  String get akahuIncomplete => 'املأ رمز App ID ورمز وصول المستخدم';

  @override
  String get akahuRefresh => 'تحديث البيانات';

  @override
  String get akahuRefreshed =>
      'طُلب من Akahu جلب بيانات جديدة من البنوك: أعد محاولة الاستيراد بعد بضع دقائق (مرة واحدة في الساعة كحد أقصى)';

  @override
  String get akahuSteps =>
      'كيفية الحصول على الرموز:\n1. سجّل في my.akahu.nz واربط بنوكك\n2. افتح صفحة «Developers»، ووافق على شروط المطوّرين، وأعدّ المصادقة متعددة العوامل\n3. انسخ رمز App ID ورمز وصول المستخدم\n4. الصقهما أدناه واضغط «اتصال»';

  @override
  String get akahuTokenTooltip =>
      'يظهر في صفحة «Developers» على my.akahu.nz؛ ويُخزَّن مشفرًا';

  @override
  String get akahuUserToken => 'رمز وصول المستخدم';

  @override
  String get amountFrom => 'من المبلغ';

  @override
  String get amountTo => 'إلى المبلغ';

  @override
  String appBuild(Object build) {
    return 'بناء $build';
  }

  @override
  String get appInitHeadline => 'تهيئة المشروع';

  @override
  String get appStartHeadline => 'الإعداد الأولي';

  @override
  String get appTitle => 'فينجروم';

  @override
  String appVersion(Object version) {
    return 'الإصدار: $version';
  }

  @override
  String get automationHeadline => 'الأتمتة';

  @override
  String get automationTypeDays => 'بعد بضعة أيام';

  @override
  String get backTooltip => 'الإرجاع';

  @override
  String get balance => 'الرصيد الفعلي';

  @override
  String get balanceDate => 'تحديث تاريخ الرصيد';

  @override
  String get balanceDateTooltip =>
      'لن تؤثر النتائج والإيرادات قبل هذا التاريخ على الرصيد';

  @override
  String get balanceTooltip => 'تعيين الرصيد';

  @override
  String get bankAccount => 'الحساب البنكي';

  @override
  String get bill => 'الفواتير';

  @override
  String get billHeadline => 'الفواتير';

  @override
  String get billSetTooltip => 'تعيين المبلغ';

  @override
  String billSum(Object value) {
    return 'الفواتير $value';
  }

  @override
  String get billTooltip => 'فواتير مفتوحة';

  @override
  String get billTypeTooltip => '[النوع] فاتورة أو دخل أو تحويل';

  @override
  String get brightnessTheme => 'سمة السطوع';

  @override
  String get btnAdd => 'إضافة';

  @override
  String get btnCancel => 'إلغاء';

  @override
  String get btnConfirm => 'تأكيد';

  @override
  String get btnMore => 'المزيد';

  @override
  String get budget => 'فئة الميزانية';

  @override
  String get budgetHeadline => 'الميزانيات';

  @override
  String get budgetLimit => 'الحد في الشهر';

  @override
  String get budgetLimitHeadline => 'تعديلات الحد في الشهر';

  @override
  String get budgetPositive => 'ميزانية، معالج الملخص';

  @override
  String get budgetPositiveOff => 'تجاهل القيم السلبية';

  @override
  String get budgetPositiveOn => 'تضمين القيم السلبية';

  @override
  String get budgetRelativeLimit => 'المعامل النسبي لكل شهر';

  @override
  String get budgetTooltip => 'أنواع الميزانية المفتوحة';

  @override
  String get budgetType => 'الفاصل الزمني للميزانية';

  @override
  String get budgetTypeAsIs => 'غير محدود';

  @override
  String get budgetTypeFixed => 'ثابت';

  @override
  String get budgetTypeMonth => 'شهرية';

  @override
  String get budgetTypeRelative => 'نسبي';

  @override
  String get budgetTypeWeek => 'أسبوعي';

  @override
  String get budgetTypeYear => 'سنوياً';

  @override
  String get cash => 'النقدية';

  @override
  String get chartBarRace => 'سباق الأعمدة للفئات';

  @override
  String get chartFlow => 'مخطط التدفق: الدخل والمصروفات حسب الفئات';

  @override
  String get chartFlowCarried => 'مُرحَّل';

  @override
  String get chartFlowDeficit => 'تجاوز الإنفاق';

  @override
  String get chartFlowOther => 'أخرى';

  @override
  String get chartFlowUnspent => 'غير مُنفَق';

  @override
  String get chartForecast => 'مخطط التنبؤ';

  @override
  String get chartOHLC => 'مخطط الشمعدان (OHLC)';

  @override
  String get chartYtdExpense => 'المصروفات منذ بداية العام وحتى تاريخه';

  @override
  String get clear => 'انخفاض القيمة';

  @override
  String get closeTooltip => 'إغلاق';

  @override
  String get closedAt => 'انتهى حتى الآن';

  @override
  String get cmpChart => 'الرسوم البيانية';

  @override
  String get cmpRecent => 'العناصر الأخيرة';

  @override
  String get cmpRecentCount => 'حجم القائمة';

  @override
  String get coAuthor => 'المؤلف';

  @override
  String get coConsult => 'مستشار';

  @override
  String get coDeveloper => 'مطور';

  @override
  String get coNew => 'انضمام';

  @override
  String get coPromoter => 'promoter';

  @override
  String get coTranslator => 'translator';

  @override
  String get coef => 'المعامل';

  @override
  String get collapse => 'طي (استعادة) القسم';

  @override
  String get color => 'اللون';

  @override
  String get colorApp => 'مخصص';

  @override
  String get colorBackground => 'الخلفية';

  @override
  String get colorDark => 'داكن';

  @override
  String get colorInversePrimary => 'أساسي معكوس';

  @override
  String get colorInverseSurface => 'السطح المعكوس';

  @override
  String get colorLight => 'فاتح';

  @override
  String get colorOnInverseSurface => 'على السطح المعكوس';

  @override
  String get colorOnSecondary => 'على الثانوي';

  @override
  String get colorOnSecondaryContainer => 'على الحاوية';

  @override
  String get colorPrimary => 'ابتدائي';

  @override
  String get colorRestore => 'إعادة تعيين اللوحة';

  @override
  String get colorSecondary => 'ثانوي';

  @override
  String get colorSystem => 'اللوحة الافتراضية';

  @override
  String get colorTheme => 'لوحة الألوان';

  @override
  String get colorTooltip => 'اختر لوناً';

  @override
  String get colorType => 'نوع اللون';

  @override
  String get colorUser => 'شخصي';

  @override
  String columnMap(Object value) {
    return 'التعيين للعمود \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - اختر تعيين العمود';
  }

  @override
  String get completeGoalTooltip => 'إكمال الهدف';

  @override
  String get confirmHeader => 'تأكيد الإجراء';

  @override
  String get confirmTooltip => 'هل أنت متأكد؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get contributors => 'المساهمون';

  @override
  String get conversion => 'التحويل';

  @override
  String conversionMessage(Object currency) {
    return 'تم التحويل بـ $currency';
  }

  @override
  String get copiedToClipboard => 'تم النسخ إلى الحافظة';

  @override
  String get createAccountHeader => 'إنشاء حساب جديد';

  @override
  String get createAccountTooltip => 'إنشاء حساب جديد';

  @override
  String get createBillHeader => 'إنشاء معاملة جديدة';

  @override
  String get createBillTooltip => 'إضافة فاتورة جديدة';

  @override
  String get createBudgetHeader => 'فئة ميزانية جديدة';

  @override
  String get createBudgetTooltip => 'إنشاء فئة ميزانية جديدة';

  @override
  String get createGoalHeader => 'إنشاء هدف جديد';

  @override
  String get createGoalTooltip => 'إضافة هدف جديد';

  @override
  String get createIncomeTooltip => 'إضافة دخل جديد';

  @override
  String get createPaymentTooltip => 'إضافة دفعة جديدة';

  @override
  String get createTransferTooltip => 'إنشاء تحويل';

  @override
  String get credit => 'ائتمان';

  @override
  String get creditCard => 'بطاقة ائتمان';

  @override
  String get currency => 'عملة';

  @override
  String get currencyAddHeadline => 'صرف العملات';

  @override
  String get currencyAddTooltip => 'إضافة سعر صرف العملة';

  @override
  String get currencyDefault => 'العملة الافتراضية';

  @override
  String get currencyDistribution => 'التوزيع';

  @override
  String currencyExchange(Object from, Object to) {
    return 'صرف العملات: $from -> $to';
  }

  @override
  String get currencyHeadline => 'العملات';

  @override
  String currencyIn(Object value) {
    return 'في $value';
  }

  @override
  String get currencyShort => 'العملة';

  @override
  String get currencyTooltip => 'نوع العملة (الرمز)';

  @override
  String get currencyUpdateTooltip => 'تحديث سعر العملات';

  @override
  String get currentDate => 'مؤشر التاريخ الحالي';

  @override
  String get customAddTooltip => 'إضافة عنصر واجهة مستخدم';

  @override
  String get customDeleteTooltip => 'حذف التخصيص';

  @override
  String get customSaveTooltip => 'حفظ التخصيص';

  @override
  String get customizeTooltip => 'تخصيص الصفحة';

  @override
  String get darkMode => 'داكن';

  @override
  String get dateFormat => 'تنسيق التاريخ';

  @override
  String get dateRange => 'نطاق التاريخ';

  @override
  String get dateTooltip => 'تحديد التاريخ';

  @override
  String get dayMonday => 'الإثنين';

  @override
  String get daySaturday => 'السبت';

  @override
  String get dayStartOfMonth => 'بداية الشهر';

  @override
  String get dayStartOfWeek => 'بداية الأسبوع';

  @override
  String get daySunday => 'الأحد';

  @override
  String get deactivateAction => 'إلغاء تفعيل حماية كلمة المرور';

  @override
  String get debitCard => 'بطاقة الخصم';

  @override
  String def(Object value) {
    return 'القيمة الافتراضية لـ \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'إلغاء تنشيط الحساب';

  @override
  String get deleteBillTooltip => 'حذف الفاتورة';

  @override
  String get deleteBudgetTooltip => 'إلغاء تنشيط فئة الميزانية';

  @override
  String get deleteGoalTooltip => 'حذف الهدف';

  @override
  String get deleteInvoiceTooltip => 'حذف الفاتورة';

  @override
  String get deletePaymentTooltip => 'حذف الدفع';

  @override
  String get deleteTooltip => 'Delete';

  @override
  String get deleteTransferTooltip => 'حذف التحويل';

  @override
  String get deposit => 'إيداع';

  @override
  String get description => 'الوصف';

  @override
  String get descriptionTooltip => 'تعيين تفاصيل النفقات';

  @override
  String get design => 'وضع التصميم (خاص بالثقافة)';

  @override
  String get designAsiaGeneral => 'آسيا عام';

  @override
  String get designGermany => 'ألمانيا';

  @override
  String get designGlobal => 'عالمي';

  @override
  String get designRtlGeneral => 'حروف من اليمين إلى اليسار';

  @override
  String get details => 'التفاصيل';

  @override
  String get detailsTooltip => '****2345 - آخر 4 أرقام من الرقم';

  @override
  String get dtAm => 'صباحاً';

  @override
  String get dtAmPm => 'الساعة صباحاً/مساءً (0 ~ 11)';

  @override
  String get dtDay => 'اليوم بالشهر';

  @override
  String get dtEscape => 'الهروب للنص';

  @override
  String get dtHalfHour => 'الساعة صباحاً/مساءً (1 ~ 12)';

  @override
  String get dtHour => 'الساعة في اليوم (0 ~ 23)';

  @override
  String get dtMinute => 'الدقيقة بالساعة';

  @override
  String get dtMonth => 'الشهر بالسنة';

  @override
  String get dtNamedDay => 'يوم في الأسبوع';

  @override
  String get dtPm => 'مساءً';

  @override
  String get dtQuote => 'اقتباس واحد';

  @override
  String get dtSecond => 'الثانية بالدقيقة';

  @override
  String get dtYear => 'سنة';

  @override
  String get editAccountHeader => 'تحديث الحساب';

  @override
  String get editAccountTooltip => 'تعديل الحساب';

  @override
  String get editBillHeader => 'تحديث الفاتورة';

  @override
  String get editBillTooltip => 'تحرير الفاتورة';

  @override
  String get editBudgetHeader => 'تحديث فئة الميزانية';

  @override
  String get editBudgetTooltip => 'تحرير فئة الميزانية';

  @override
  String get editGoalHeader => 'تحديث الهدف';

  @override
  String get editGoalTooltip => 'تحرير الهدف';

  @override
  String get editInvoiceTooltip => 'تحرير الفاتورة';

  @override
  String get editPaymentTooltip => 'تحرير الدفع';

  @override
  String get editTooltip => 'تحرير';

  @override
  String get editTransferTooltip => 'تحرير التحويل';

  @override
  String get enableBankingAppId => 'معرّف التطبيق';

  @override
  String get enableBankingBank => 'البنك';

  @override
  String get enableBankingCode => 'عنوان الصفحة المفتوحة بعد التفويض';

  @override
  String get enableBankingCodeTooltip =>
      'أكّد الوصول في البنك، ثم انسخ العنوان من المتصفح والصقه هنا';

  @override
  String get enableBankingCountry => 'الدولة (رمز ISO، مثل DE)';

  @override
  String get enableBankingDescription =>
      'استيراد الأرصدة والمعاملات من البنوك الأوروبية عبر واجهة Enable Banking API (PSD2) باستخدام تطبيقك الخاص المسجّل في enablebanking.com. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'املأ معرّف التطبيق والمفتاح الخاص وعنوان URL لإعادة التوجيه والدولة';

  @override
  String get enableBankingKey => 'المفتاح الخاص (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'مفتاح خاص غير صالح: يُتوقع كتلة PEM \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa => 'مفتاح خاص غير صالح: يُتوقع مفتاح RSA';

  @override
  String get enableBankingKeyTooltip =>
      'يُنشأ مع التطبيق في Enable Banking Control Panel؛ ويُخزَّن مشفّرًا. اتركه فارغًا للاحتفاظ بالمفتاح المخزَّن';

  @override
  String get enableBankingLoadBanks => 'تحميل البنوك';

  @override
  String get enableBankingNoAuthPage => 'لم يُرجع Enable Banking صفحة التفويض';

  @override
  String get enableBankingNoCode => 'لم يُعثر على رمز التفويض في العنوان';

  @override
  String get enableBankingRedirect => 'عنوان URL لإعادة التوجيه';

  @override
  String get enableBankingRedirectTooltip =>
      'مسجّل للتطبيق؛ يعود إليه البنك بعد التفويض';

  @override
  String get enableBankingStateMismatch =>
      'العنوان يخص تفويضًا آخر، اتصل مجددًا';

  @override
  String get encryptionMode => 'تشفير البيانات';

  @override
  String error(Object value) {
    return 'خطأ $value';
  }

  @override
  String get errorExpired => 'انتهت صلاحية البطاقة';

  @override
  String get errorNegative => 'لا يمكن أن تكون سلبية! الرجاء إصلاح الخطأ';

  @override
  String get example => 'Example';

  @override
  String get expand => 'توسيع القسم';

  @override
  String get expense => 'مبلغ المصروفات';

  @override
  String get expenseDateTime => 'تمت المحاسبة على';

  @override
  String get expenseHeadline => 'المصاريف';

  @override
  String get expenseTransfer => 'مبلغ التحويل';

  @override
  String exportFile(Object value) {
    return 'التصدير كملف .$value-ملف';
  }

  @override
  String get exportFileHint =>
      'تُحفظ المصروفات والإيرادات في جدول بيانات، ورقة لكل شهر';

  @override
  String get exportToFile => 'التصدير إلى ملف';

  @override
  String get failData => 'المبلغ المستقطع';

  @override
  String get finTsApproved => 'تمت الموافقة في تطبيق البنك';

  @override
  String get finTsBankCode => 'رمز البنك (BLZ)';

  @override
  String get finTsCustomerId =>
      'معرّف العميل (إذا كان مختلفًا عن معرّف المستخدم)';

  @override
  String get finTsDescription =>
      'استيراد الأرصدة والمعاملات من البنوك التي تدعم FinTS 4.1 (PIN/TAN). الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'املأ عنوان URL للخادم ورمز البنك ومعرّف المستخدم ورقم تسجيل المنتج';

  @override
  String finTsLoginChanged(Object value) {
    return 'غيّر البنك بيانات تسجيل الدخول، حدّث معرّف المستخدم أو معرّف العميل: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'رفض البنك تسجيل الدخول السابق: $value. هل تريد إعادة المحاولة باستخدام رمز PIN المُدخل؟';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint => 'يُستخدم لهذه الجلسة فقط ولا يُحفظ أبدًا';

  @override
  String get finTsProductId => 'رقم تسجيل المنتج';

  @override
  String get finTsProductIdTooltip =>
      'يصدر عن Deutsche Kreditwirtschaft لمطوّر التطبيق';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'مصادقة المعاملة (TAN)';

  @override
  String get finTsTanMedium => 'اختر وسيط TAN';

  @override
  String get finTsTanMethod => 'اختر طريقة TAN';

  @override
  String get finTsUrl => 'عنوان URL لخادم FinTS الخاص بالبنك';

  @override
  String get finTsUserId => 'معرّف المستخدم (تسجيل الدخول)';

  @override
  String get finTsVersion => 'إصدار البروتوكول';

  @override
  String get finTsWebUnsupported =>
      'لا تسمح خوادم البنوك بالوصول من المتصفح. استخدم تطبيق سطح المكتب أو تطبيق الهاتف المحمول.';

  @override
  String get flowTypeInvoice => 'الفاتورة';

  @override
  String get flowTypeTooltip => 'نوع المبلغ فاتورة، فاتورة';

  @override
  String get forecastData => 'تنبؤات';

  @override
  String get from => 'من';

  @override
  String get goNextTooltip => 'الانتقال إلى التالي';

  @override
  String get goalHeadline => 'الأهداف';

  @override
  String goalProfit(Object value) {
    return 'هدف الأهداف: $value';
  }

  @override
  String get goalProfitTooltip => 'الربح مقابل هدف الأهداف';

  @override
  String get goalTooltip => 'الأهداف المفتوحة';

  @override
  String get hasEncrypted => 'بمجرد تعيينها، لا يمكن تغييرها';

  @override
  String get helpTooltip => '[تعليمات] إظهار وصف تلك الصفحة';

  @override
  String get homeHeadline => 'الصفحة الرئيسية';

  @override
  String get homeTooltip => 'العودة إلى الصفحة الرئيسية';

  @override
  String get hour => 'ساعة';

  @override
  String get icon => 'أيقونة';

  @override
  String get iconTooltip => 'تحديد الأيقونة';

  @override
  String get ignoreTooltip => 'تجاهل';

  @override
  String get importAppHint =>
      'صدّر المعاملات إلى ملف CSV في التطبيق الآخر، ثم اختر الملف هنا';

  @override
  String get importFileHint =>
      'اختر ملفًا يحتوي على معاملات أو كشف حساب بنكي، ثم طابق أعمدته';

  @override
  String importFormatMismatch(Object value) {
    return 'لا يبدو الملف تصديرًا من $value';
  }

  @override
  String get importFromApp => 'الاستيراد من تطبيق آخر';

  @override
  String get importFromFile => 'الاستيراد من ملف';

  @override
  String get importHeadline => 'الاستيراد/التصدير';

  @override
  String importNotImported(Object value) {
    return 'لم يتم استيرادها (تحويلات أو مجدولة أو فارغة): $value';
  }

  @override
  String get income => 'مبلغ الدخل';

  @override
  String get incomeHeadline => 'الدخل';

  @override
  String get incomeHealth => 'رادار صحة الدخل';

  @override
  String get incomeTooltip => 'تعيين تفاصيل الدخل';

  @override
  String get integrationAccessDenied =>
      'تم إلغاء الوصول أو أن بيانات الاعتماد غير صحيحة';

  @override
  String get integrationConnect => 'اتصال';

  @override
  String get integrationDateFrom => 'استيراد المعاملات منذ';

  @override
  String get integrationDefaultBudgetCategory => 'فئة الميزانية الافتراضية';

  @override
  String get integrationDisconnect => 'قطع الاتصال';

  @override
  String get integrationForget => 'نسيان الوصول';

  @override
  String get integrationHeadline => 'التكاملات';

  @override
  String integrationHttpError(Object value) {
    return 'ردّت الخدمة بخطأ (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired => 'يُسمح فقط بالعناوين الآمنة (HTTPS)';

  @override
  String get integrationImport => 'استيراد المعاملات';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'تم الاستيراد: $added، تم التخطي لوجودها مسبقًا: $skipped، قيد الانتظار (لم يتم استيرادها): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'مبلغ غير صالح: $value';
  }

  @override
  String get integrationNoAccounts => 'لم يقدّم البنك أي حسابات';

  @override
  String get integrationPaymentRequired => 'تتطلب الخدمة دفعًا مقابل الوصول';

  @override
  String get integrationSelectTarget =>
      'اختر الحساب وفئة الميزانية للاستيراد إليهما';

  @override
  String integrationServiceError(Object value) {
    return 'رسالة الخدمة: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'استجابة غير متوقعة من الخدمة';

  @override
  String get investecApiKey => 'مفتاح API';

  @override
  String get investecClientId => 'معرّف العميل';

  @override
  String get investecCredentialsTooltip =>
      'يُنشأ في Investec Online من Investec Developer → API keys؛ ويُخزَّن مشفرًا';

  @override
  String get investecDescription =>
      'استيراد الأرصدة والمعاملات لحسابات Investec Private Banking (جنوب أفريقيا) عبر Programmable Banking API باستخدام مفاتيح API الخاصة بك. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get investecHeadline => 'Investec Programmable Banking (جنوب أفريقيا)';

  @override
  String get investecIncomplete => 'املأ معرّف العميل والسر ومفتاح API';

  @override
  String get investecSandbox => 'Sandbox (بيانات تجريبية)';

  @override
  String get investecSecret => 'السر';

  @override
  String get investecSteps =>
      'كيفية الحصول على مفاتيح API:\n1. سجّل الدخول إلى Investec Online واشترك في Investec Developer (Programmable Banking)\n2. افتح API keys وأنشئ مفتاحًا مع صلاحية الوصول إلى الحسابات والمعاملات\n3. أكّده بالتحقق بخطوتين وانسخ معرّف العميل والسر ومفتاح API\n4. الصقها أدناه واضغط «اتصال»';

  @override
  String get invoiceHeadline => 'الفواتير';

  @override
  String invoiceSum(Object value) {
    return 'الفواتير $value';
  }

  @override
  String get isCleaned => 'إزالة البيانات الموجودة';

  @override
  String get isCreated => 'تم إنشاؤه بالفعل، اتبع الخطوات التالية!';

  @override
  String get isEncrypted => 'الملف مشفر (افتراضيًا)';

  @override
  String get isRequired => 'مطلوب';

  @override
  String get language => 'اللغة';

  @override
  String get left => 'يسار';

  @override
  String get lightMode => 'خفيف';

  @override
  String get link => 'محدد موقع الموارد الموحد (URL)';

  @override
  String get managerHeadline => 'المدير';

  @override
  String get mcpCopyCommand => 'نسخ الأمر لـ Claude Code';

  @override
  String get mcpCopyConfig => 'نسخ إعدادات JSON';

  @override
  String get mcpDescription =>
      'اسمح لمساعدي الذكاء الاصطناعي مثل Claude بقراءة حساباتك وميزانياتك وأهدافك ومعاملاتك عبر Model Context Protocol. يعمل الخادم داخل هذا التطبيق ويقبل الاتصالات من هذا الحاسوب فقط باستخدام رمز الوصول أدناه. وهو للقراءة فقط ما لم تسمح بإضافة المعاملات.';

  @override
  String get mcpEnable => 'تشغيل خادم MCP';

  @override
  String get mcpHeadline => 'مساعدو الذكاء الاصطناعي (MCP)';

  @override
  String get mcpPort => 'المنفذ';

  @override
  String get mcpPortInvalid => 'يجب أن يكون المنفذ رقمًا من 1024 إلى 65535';

  @override
  String get mcpPrivacy =>
      'ما يقرؤه المساعد يُرسل إلى مزوّده. أوقف الخادم عندما لا تستخدمه.';

  @override
  String get mcpResetToken => 'رمز جديد';

  @override
  String get mcpToken => 'رمز الوصول';

  @override
  String get mcpUrl => 'عنوان الخادم';

  @override
  String get mcpWrite => 'السماح بإضافة المصروفات والدخل والتحويلات';

  @override
  String get mcpWriteHint =>
      'يمكن للمساعد تسجيل معاملات جديدة؛ ولا تُغيَّر المعاملات الموجودة أبدًا. أعد توصيل المساعد للتطبيق';

  @override
  String get meaning => 'المعنى';

  @override
  String get metricsHeadline => 'المقاييس';

  @override
  String get metricsTooltip => 'المقاييس';

  @override
  String get milestones => 'المقاييس';

  @override
  String get minute => 'دقيقة';

  @override
  String get missingContent => 'يتعذر معالجة الملف (تم إلغاء إما)';

  @override
  String get monobankCreateAccount => 'إنشاء حساب';

  @override
  String get monobankDescription =>
      'استيراد أرصدة ومعاملات بطاقات وحصالات monobank باستخدام رمز شخصي. يسمح monobank بطلب واحد في الدقيقة: يستغرق استيراد فترة طويلة عدة دقائق. وصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get monobankHeadline => 'monobank Personal API (أوكرانيا)';

  @override
  String get monobankJar => 'حصالة';

  @override
  String monobankProgress(Object done, Object total) {
    return 'جارٍ طلب الكشوفات: $done من $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'يسمح monobank بطلب واحد في الدقيقة: الطلب التالي بعد $value ث';
  }

  @override
  String get monobankToken => 'الرمز الشخصي';

  @override
  String get monobankTokenSteps =>
      'كيفية الحصول على رمز شخصي:\n1. افتح api.monobank.ua في المتصفح\n2. امسح رمز QR بتطبيق monobank وأكّد الوصول\n3. انسخ الرمز من الصفحة\n4. الصقه أدناه واضغط \"اتصال\"\n5. اربط كل بطاقة أو حصالة بحساب (أو أنشئ حسابًا) واستورد';

  @override
  String get monobankTokenTooltip =>
      'يُصدر على api.monobank.ua بعد مسح رمز QR في تطبيق monobank؛ ويُحفظ مشفرًا';

  @override
  String get monzoApprove =>
      'وافق على الوصول في تطبيق Monzo، ثم اضغط «اتصال» مرة أخرى';

  @override
  String get monzoClientId => 'معرّف العميل';

  @override
  String get monzoClientSecret => 'سر العميل';

  @override
  String get monzoClientSecretTooltip =>
      'يظهر لعميل OAuth في developers.monzo.com؛ ويُخزَّن مشفّرًا. اتركه فارغًا للاحتفاظ بالسر المخزَّن';

  @override
  String get monzoCode => 'عنوان الصفحة المفتوحة بعد تسجيل الدخول';

  @override
  String get monzoCodeTooltip =>
      'إذا لم يُفتح Fingrom تلقائيًا، فانسخ العنوان من المتصفح والصقه هنا';

  @override
  String get monzoDescription =>
      'استيراد الأرصدة والمعاملات لحسابات Monzo باستخدام عميل OAuth الخاص بك المسجَّل في developers.monzo.com (للاستخدام الشخصي فقط). الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get monzoExpired => 'انتهت صلاحية الوصول إلى Monzo: اتصل مجددًا';

  @override
  String monzoFullHistory(Object value) {
    return 'السجل الكامل متاح حتى $value: اختر تاريخًا أقدم واستورد الآن. لاحقًا يوفّر Monzo آخر 90 يومًا فقط';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (المملكة المتحدة)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'يوفّر Monzo آخر 90 يومًا فقط: تُستورد المعاملات منذ $value';
  }

  @override
  String get monzoIncomplete =>
      'املأ معرّف العميل وسر العميل وعنوان URL لإعادة التوجيه';

  @override
  String get monzoRedirect => 'عنوان URL لإعادة التوجيه';

  @override
  String get monzoRedirectTooltip =>
      'اضبط هذا العنوان بالضبط لعميل OAuth؛ يعود إليه Monzo بعد تسجيل الدخول';

  @override
  String get monzoSteps =>
      'كيفية الاتصال:\n1. سجّل الدخول إلى developers.monzo.com بالبريد الإلكتروني لحساب Monzo الخاص بك\n2. افتح Clients → New OAuth Client، واختر «Confidential»، واضبط عنوان URL لإعادة التوجيه الموضّح أدناه\n3. انسخ معرّف العميل وسر العميل، والصقهما أدناه، واضغط «اتصال»\n4. افتح الرابط المرسَل عبر البريد الإلكتروني، ووافق على الوصول في تطبيق Monzo، واضغط «اتصال» مرة أخرى\n5. استورد فورًا: السجل الكامل متاح لمدة 5 دقائق فقط بعد الموافقة، ولاحقًا آخر 90 يومًا فقط';

  @override
  String get navigationTooltip => 'فتح القائمة الرئيسية';

  @override
  String netProfit(Object value) {
    return 'الربح: $value';
  }

  @override
  String get noChartData => 'البيانات مفقودة (أو غير كافية) ليتم عرضها';

  @override
  String get notificationAccessSettings => 'الوصول إلى الإشعارات';

  @override
  String get notificationAccessSteps =>
      'كيفية منح الوصول:\n1. اضغط على \"منح الوصول\" لفتح إعدادات النظام\n2. اسمح لـ Fingrom بقراءة الإشعارات\n3. إذا أبلغ Android عن إعداد مقيد: افتح معلومات تطبيق Fingrom ← ⋮ ← \"السماح بالإعدادات المقيدة\" ثم أعد المحاولة\n4. عد إلى Fingrom واختر التطبيقات التي ستُقرأ إشعاراتها';

  @override
  String get notificationAccounts => 'كلمات مفتاحية للحسابات';

  @override
  String get notificationAccountsTooltip =>
      'كلمات تحدد الحساب في الإشعار (آخر أرقام البطاقة، اسم المحفظة): اكتب كلمة واضغط Enter لإضافتها. بخلاف ذلك يُستخدم الحساب الافتراضي للتطبيق';

  @override
  String get notificationApps => 'التطبيقات التي تُقرأ إشعاراتها';

  @override
  String notificationAutoImported(Object value) {
    return 'تمت الإضافة من الإشعارات: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'تُضاف الإشعارات المعروفة دون تأكيد: فورًا أثناء تشغيل Fingrom، وإلا عند التشغيل التالي. تنتظر الإشعارات غير المعروفة المراجعة';

  @override
  String get notificationBalance => 'كلمات مفتاحية للرصيد';

  @override
  String get notificationBalanceTooltip =>
      'كلمات تسبق مبلغًا يجب تجاهله (الرصيد، الحد): اكتب كلمة واضغط Enter لإضافتها';

  @override
  String notificationCaptured(Object value) {
    return 'الإشعارات الملتقطة: $value';
  }

  @override
  String get notificationClear => 'مسح الملتقطة';

  @override
  String get notificationCurrencyTooltip =>
      'تُحتسب المبالغ بدون عملة (مثلًا: خصم 20.00) بهذه العملة';

  @override
  String get notificationDefaultAccount => 'الحساب الافتراضي';

  @override
  String get notificationDescription =>
      'أنشئ معاملات من إشعارات تطبيقات البنوك والدفع على هذا الجهاز. تتم قراءة إشعارات التطبيقات المحددة فقط، وتبقى على الجهاز حتى استيرادها. يتم التعرف على المبلغ والعملة تلقائيًا.';

  @override
  String get notificationGrant => 'منح الوصول';

  @override
  String get notificationIncome => 'كلمات مفتاحية للدخل';

  @override
  String get notificationIncomeTooltip =>
      'كلمات تحدد الإشعار كدخل: اكتب كلمة واضغط Enter لإضافتها';

  @override
  String get notificationMerchant => 'تسميات التاجر';

  @override
  String get notificationMerchantTooltip =>
      'كلمات يليها نقطتان واسم التاجر (الموقع: متجر): اكتب كلمة واضغط Enter لإضافتها';

  @override
  String get notificationNoApps =>
      'لم يتم استلام أي إشعارات بعد: تظهر التطبيقات هنا بعد أن ترسل إشعارًا';

  @override
  String get notificationUnparsed => 'لم يتم التعرف عليه';

  @override
  String get notifyHeadline => 'محلل الإخطارات';

  @override
  String get ok => 'موافق';

  @override
  String get orderPin => 'الترتيب حسب الأولوية';

  @override
  String get orderUnpin => 'الترتيب المعمم';

  @override
  String get outputFile => 'وجهة الملف';

  @override
  String get parseFile => 'تحليل ملف';

  @override
  String get password => 'كلمة المرور';

  @override
  String get path => 'اسم الملف (للحفظ فيه أو التحميل منه)';

  @override
  String get paymentType => 'فترة السداد';

  @override
  String get paymentsHeadline => 'المدفوعات المتكررة';

  @override
  String get pearDisabled => '-- معطل';

  @override
  String get pearLoading => 'قيد التنفيذ...';

  @override
  String get peerAccept => 'قبول';

  @override
  String get peerAction => 'الإجراء';

  @override
  String get peerClosed => 'تم الإنهاء';

  @override
  String get peerConnect => 'توصيل الجهاز';

  @override
  String get peerConnectBtn => 'توصيل';

  @override
  String get peerDelete => 'delete';

  @override
  String get peerDevice => 'الأجهزة المتصلة';

  @override
  String get peerId => 'معرّف الجهاز الخاص بك للاتصال';

  @override
  String get peerOffline => 'غير متصل';

  @override
  String get peerOnline => 'connected';

  @override
  String get peerOtherId => 'معرّف الجهاز للاتصال';

  @override
  String get peerPending => 'معلق';

  @override
  String get peerPing => 'بينغ';

  @override
  String get peerSent => 'يتم نقل البيانات إلى الأجهزة المتصلة';

  @override
  String get peerStatus => 'الحالة';

  @override
  String get peerSync => 'نقل البيانات';

  @override
  String pickFile(Object value) {
    return 'اختر .$value-الملف';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'يظهر في Plaid Dashboard ‏(Developers → Keys)';

  @override
  String get plaidConnectBank => 'ربط البنك';

  @override
  String get plaidCountries => 'الدول';

  @override
  String get plaidCountriesTooltip =>
      'رموز ISO لدول بنوكك، مفصولة بفواصل (مثل US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'استيراد الأرصدة والمعاملات من البنوك في الولايات المتحدة وكندا والمملكة المتحدة وأوروبا عبر Plaid باستخدام مفاتيحك الخاصة من Plaid Dashboard (تتيح خطة Trial المجانية 10 اتصالات بنكية حقيقية). يبقى السر على هذا الجهاز. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get plaidDisconnected =>
      'يتطلب الاتصال بالبنك انتباهك (مثل تسجيل دخول جديد أو تجديد الموافقة): اربط البنك مرة أخرى';

  @override
  String get plaidEnvironment => 'البيئة';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'املأ Client ID والسر والدول';

  @override
  String get plaidLinkOpened =>
      'سجّل الدخول إلى بنكك في صفحة Plaid المفتوحة، ثم عُد إلى Fingrom';

  @override
  String get plaidLinkPending =>
      'لم يُربط أي بنك بعد في صفحة Plaid المفتوحة: أكملها أو اضغط «ربط البنك» مرة أخرى';

  @override
  String get plaidNoItems => 'لم يُربط أي بنك بعد: اضغط «ربط البنك»';

  @override
  String get plaidNotReady =>
      'لا يزال Plaid يجلب المعاملات من البنك: حاول مرة أخرى بعد بضع دقائق';

  @override
  String get plaidSecret => 'السر (Secret)';

  @override
  String get plaidSecretTooltip =>
      'سر البيئة المختارة؛ ويُخزَّن مشفّرًا. اتركه فارغًا للاحتفاظ بالسر المخزَّن';

  @override
  String get plaidSteps =>
      'طريقة الربط:\n1. سجّل في dashboard.plaid.com (اختر «Personal use» لخطة Trial المجانية)\n2. انسخ Client ID وسر البيئة (Developers → Keys)\n3. املأها أدناه مع دول بنوكك (sandbox: بيانات تجريبية، سجّل الدخول إلى بنك باسم «user_good» وكلمة المرور «pass_good»)\n4. اضغط «ربط البنك» وسجّل الدخول إلى بنكك في صفحة Plaid المفتوحة؛ وعند العودة إلى Fingrom اضغط «اتصال» إذا لم تظهر الحسابات\n5. اختر الحساب وفئة الميزانية، ثم اضغط «استيراد المعاملات»';

  @override
  String pongStatus(Object uuid) {
    return 'تم أخذ الطلب من $uuid';
  }

  @override
  String get privatBankAdd => 'إضافة حساب';

  @override
  String get privatBankDescription =>
      'استيراد أرصدة ومعاملات حسابات الأعمال (المنشآت الفردية والشركات) في Privat24 for Business باستخدام رمز Autoclient. لا تدعم واجهة API الحسابات الشخصية. الوصول للقراءة فقط: لا يتم إجراء أي مدفوعات.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (أوكرانيا)';

  @override
  String get privatBankIban => 'رقم IBAN للحساب';

  @override
  String get privatBankIbanInvalid =>
      'أدخل رقم IBAN أوكرانيًا: UA متبوعًا بـ 27 رقمًا';

  @override
  String get privatBankIbanTooltip =>
      'لا توفر واجهة API قائمة بالحسابات: أضف أرقام IBAN للحسابات واحدًا تلو الآخر';

  @override
  String privatBankNotReady(Object value) {
    return 'يقوم PrivatBank بإعداد الكشوفات (المرحلة $value): أعد المحاولة بعد بضع دقائق';
  }

  @override
  String get privatBankRemove => 'إزالة الحساب';

  @override
  String get privatBankToken => 'رمز Autoclient';

  @override
  String get privatBankTokenSteps =>
      'كيفية الحصول على رمز Autoclient:\n1. سجّل الدخول إلى Privat24 for Business\n2. افتح التكامل (Autoclient)\n3. فعّله وانسخ الرمز\n4. الصقه أدناه واضغط \"اتصال\"\n5. أضف أرقام IBAN للحسابات المراد استيرادها';

  @override
  String get privatBankTokenTooltip =>
      'يُصدر في Privat24 for Business ضمن التكامل (Autoclient)؛ ويُخزَّن مشفرًا';

  @override
  String get processIsFinished => 'تم الانتهاء';

  @override
  String progress(Object value) {
    return 'تقدم $value٪';
  }

  @override
  String get raiseData => 'المبلغ المضاف';

  @override
  String get recoveryHeadline => 'الاسترداد';

  @override
  String get recoveryTooltip => 'الاسترداد من';

  @override
  String get releases => 'الإصدارات';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get returnBack => 'العودة إلى الوراء';

  @override
  String get roadmap => 'خارطة الطريق';

  @override
  String get saveNotification => 'تم حفظ التغييرات';

  @override
  String get saveSettingsTooltip => 'حفظ';

  @override
  String get saveTooltip => 'حفظ إلى';

  @override
  String search(Object value) {
    return 'إظهار حسب نمط \'$value\'';
  }

  @override
  String get searchTooltip => 'يبحث';

  @override
  String get secureBioNotMatch => 'فشلت عملية المصادقة! يرجى المحاولة مرة أخرى';

  @override
  String get secureBioPromptReason => 'يرجى المصادقة للمتابعة';

  @override
  String get secureBioPromptTitle => 'المصادقة البيومترية';

  @override
  String get secureOtpCode => 'رمز كلمة المرور لمرة واحدة';

  @override
  String get secureOtpCodeInvalid =>
      'غير صالح! يرجى الحصول على رمز جديد وإدخاله';

  @override
  String get secureOtpDeactivated => 'حماية كلمة المرور معطلة';

  @override
  String get securePassword => 'كلمة المرور (عبارة الاسترداد)';

  @override
  String get securePasswordEmpty => 'لا يمكن أن تكون كلمة المرور فارغة!';

  @override
  String get securePasswordNotMatch => 'كلمتا المرور غير متطابقتين!';

  @override
  String get securePasswordRepeat => 'إعادة كلمة المرور';

  @override
  String get securityHeadline => 'الأمن';

  @override
  String get settingsBaseHeadline => 'الأساسيات';

  @override
  String get settingsHeadline => 'الإعدادات';

  @override
  String get settingsSaved => 'تم حفظ الإعدادات!';

  @override
  String get simpleFinDescription =>
      'استيراد الأرصدة والمعاملات من البنوك وجهات إصدار البطاقات الأمريكية عبر SimpleFIN Bridge. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'أرجع SimpleFIN Bridge عنوان وصول بدون بيانات اعتماد';

  @override
  String get simpleFinToken => 'رمز إعداد SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'رمز الإعداد غير موجود أو تم استخدامه بالفعل';

  @override
  String get simpleFinTokenInvalid => 'رمز إعداد SimpleFIN غير صالح';

  @override
  String get simpleFinTokenTooltip =>
      'يُنشأ في SimpleFIN Bridge الخاص بك (مثل bridge.simplefin.org) لهذا التطبيق؛ ويمكن استخدامه مرة واحدة فقط';

  @override
  String get skipFromTotals => 'الاستبعاد من المجاميع';

  @override
  String get skipTooltip => 'تخطي الخطوة (الخطوات)';

  @override
  String get sortTooltip => 'فرز العناصر';

  @override
  String get sortingAmountAsc => 'المبلغ التصاعدي';

  @override
  String get sortingAmountDesc => 'المبلغ التنازلي';

  @override
  String get sortingCreatedAtAsc => 'تاريخ الإنشاء تصاعدي';

  @override
  String get sortingCreatedAtDesc => 'تاريخ الإنشاء تنازلي';

  @override
  String get sortingTitleAsc => 'العنوان تصاعدي';

  @override
  String get sortingTitleDesc => 'العنوان تنازلي';

  @override
  String get sortingUpdatedAtAsc => 'تاريخ التحديث تصاعدي';

  @override
  String get sortingUpdatedAtDesc => 'تاريخ التحديث تنازلي';

  @override
  String get spent => 'المستهلكة';

  @override
  String get splitCancelTooltip => 'إلغاء التقسيم في الشهر';

  @override
  String get splitHeadline => 'تقسيم الحساب';

  @override
  String get splitTooltip => 'إعلان الحدود في الشهر';

  @override
  String get starlingDescription =>
      'استيراد الأرصدة والمعاملات لحسابات Starling Bank باستخدام رمز وصول شخصي من حساب المطوّر المجاني الخاص بك. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (المملكة المتحدة)';

  @override
  String get starlingScopes =>
      'الرمز يفتقر إلى صلاحية: أنشئه بالنطاقات \"account:read\" و\"balance:read\" و\"transaction:read\"';

  @override
  String get starlingToken => 'رمز الوصول الشخصي';

  @override
  String get starlingTokenSteps =>
      'كيفية الحصول على رمز الوصول الشخصي:\n1. سجّل في developer.starlingbank.com (مجانًا)\n2. افتح Personal Access، وأضف حساب Starling الخاص بك، ووافق عليه في تطبيق Starling\n3. أنشئ رمزًا بالنطاقات \"account:read\" و\"balance:read\" و\"transaction:read\"\n4. الصقه أدناه واضغط «اتصال»';

  @override
  String get starlingTokenTooltip =>
      'يُنشأ في developer.starlingbank.com ضمن Personal Access؛ ويُخزَّن مشفرًا';

  @override
  String get subscription =>
      'كمشروع مفتوح المصدر، لن يؤدي الاشتراك إلى فتح أي ميزات إضافية. ومع ذلك، فإنه سيكون بمثابة استثمار في التطوير والتحسين المستمر للتطبيق، والحفاظ على إتاحته.';

  @override
  String get subscriptionCoffee => 'اشترِ قهوة';

  @override
  String get subscriptionDonorbox => 'اشترك عبر صندوق التبرع';

  @override
  String get subscriptionGithub => 'اشترك عبر GitHub';

  @override
  String get subscriptionHeadline => 'الرعاية';

  @override
  String get subscriptionPatreon => 'اشترك عبر Patreon';

  @override
  String get subscriptionPaypal => 'اشترِ قهوة (PayPal)';

  @override
  String get subscriptionTooltip => 'الدعم (رعاية)';

  @override
  String get success => 'نجح';

  @override
  String get summary => 'ملخص';

  @override
  String get symbol => 'الرمز';

  @override
  String get syncHeadline => 'أجهزة المزامنة';

  @override
  String get systemMode => 'النظام';

  @override
  String get tags => 'الوسوم';

  @override
  String get tagsEmpty => 'لم يتم العثور على شيء للوسوم المحددة';

  @override
  String get tagsHeadline => 'البحث بالوسوم';

  @override
  String get tagsTooltip => 'اضغط Enter أو اكتب فاصلة لإضافة وسم';

  @override
  String get tapToOpen => 'انقر للفتح';

  @override
  String get targetAmount => 'المبلغ المستهدف';

  @override
  String get tellerAccessToken => 'رمز الوصول';

  @override
  String get tellerAccessTokenTooltip =>
      'يظهر في صفحة الاتصال بعد ربط البنك: الصقه هنا إذا لم يُفتح Fingrom تلقائيًا';

  @override
  String get tellerAppId => 'معرّف التطبيق';

  @override
  String get tellerAppIdTooltip =>
      'يظهر في Teller Dashboard، ويبدأ بـ \"app_\"';

  @override
  String get tellerCertificate => 'الشهادة (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'شهادة غير صالحة: يُتوقع كتلة PEM \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'تُصدر في Teller Dashboard (Certificates)؛ وتُخزَّن مشفّرة. اتركه فارغًا للاحتفاظ بالشهادة المخزَّنة';

  @override
  String get tellerConnectBank => 'ربط البنك';

  @override
  String get tellerConnectPage => 'صفحة الاتصال';

  @override
  String get tellerConnectPageTooltip =>
      'يفتح Teller Connect في المتصفح ويعيد رمز الوصول إلى Fingrom';

  @override
  String get tellerDescription =>
      'استيراد الأرصدة والمعاملات من البنوك وجهات إصدار البطاقات الأمريكية عبر Teller باستخدام تطبيقك الخاص المسجَّل في teller.io (تتيح الخطة المجانية 100 اتصال بنكي حقيقي). الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get tellerDisconnected =>
      'يتطلب الاتصال بالبنك انتباهك (مثل تسجيل دخول جديد أو رمز تأكيد): اربط البنك مرة أخرى';

  @override
  String get tellerEnvironment => 'البيئة';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'املأ معرّف التطبيق؛ الشهادة والمفتاح الخاص مطلوبان لبيانات البنك الحقيقية';

  @override
  String get tellerKey => 'المفتاح الخاص (PEM)';

  @override
  String get tellerKeyInvalid =>
      'مفتاح خاص غير صالح: يُتوقع كتلة PEM \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'يُنزَّل مع الشهادة؛ ويُخزَّن مشفّرًا. اتركه فارغًا للاحتفاظ بالمفتاح المخزَّن';

  @override
  String get tellerMissingCertificate =>
      'رفض Teller الطلب دون شهادة العميل: ارفع الشهادة والمفتاح الخاص، أو اختر sandbox';

  @override
  String get tellerSteps =>
      'كيفية الاتصال:\n1. سجّل في teller.io وافتح Teller Dashboard\n2. انسخ معرّف التطبيق، ثم أنشئ شهادة مع مفتاحها الخاص ونزّلها (Certificates)\n3. املأها أدناه واختر البيئة (sandbox: بيانات تجريبية، سجّل الدخول إلى البنك باسم \"username\" وكلمة المرور \"password\")\n4. اضغط «ربط البنك» وسجّل الدخول إلى بنكك في الصفحة المفتوحة\n5. اختر الحساب وفئة الميزانية، ثم اضغط «استيراد المعاملات»';

  @override
  String get tellerUpload => 'رفع ملف';

  @override
  String get termPrivacy => 'سياسة الخصوصية';

  @override
  String get termUse => 'شروط الاستخدام';

  @override
  String get title => 'العنوان';

  @override
  String get titleAccountTooltip => 'أدخل معرّف الحساب';

  @override
  String get titleBudgetTooltip => 'أدخل اسم فئة الميزانية';

  @override
  String get titleGoal => 'الهدف';

  @override
  String get titleGoalTooltip => 'تحديد وصف الهدف';

  @override
  String get to => 'إلى';

  @override
  String get total => 'الإجمالي';

  @override
  String get transactionFile => 'ملف سجل المعاملات المالية (.log)';

  @override
  String get transferHeadline => 'التحويل';

  @override
  String get transferTooltip => 'تعيين تفاصيل التحويل';

  @override
  String get transfersHeadline => 'التحويلات';

  @override
  String get typeButton => 'الزر';

  @override
  String get upDescription =>
      'استيراد الأرصدة والمعاملات لحسابات الإنفاق والادخار في Up باستخدام رمز وصول شخصي. يتم استيراد التحويلات بين حسابات Up المرتبطة (بما في ذلك Round Ups) كتحويلات. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get upHeadline => 'Up Banking API (أستراليا)';

  @override
  String get upToken => 'رمز الوصول الشخصي';

  @override
  String get upTokenSteps =>
      'كيفية الحصول على رمز الوصول الشخصي:\n1. افتح تطبيق Up وانتقل إلى Data sharing → Personal Access Token (أو سجّل الدخول في api.up.com.au)\n2. أنشئ رمزًا وانسخه (يبدأ بـ \"up:yeah:\")؛ الرمز الجديد يحل محل الرمز السابق\n3. الصقه أدناه واضغط «اتصال»\n4. اربط كل حسابات Up (بما في ذلك حسابات الادخار) ليتم استيراد التحويلات بينها كتحويلات';

  @override
  String get upTokenTooltip =>
      'يُنشأ في تطبيق Up أو على api.up.com.au؛ ويُخزَّن مشفرًا. الرمز الأحدث فقط هو الصالح';

  @override
  String get updateAccountTooltip => 'تحديث الحساب';

  @override
  String get updateBillTooltip => 'تحديث الفاتورة';

  @override
  String get updateBudgetTooltip => 'تحديث فئة الميزانية';

  @override
  String get updateGoalTooltip => 'تحديث الهدف';

  @override
  String get updatePaymentTooltip => 'تحديث الدفع';

  @override
  String get username => 'اسم المستخدم (الحساب)';

  @override
  String get uuid => 'معرّف المعاملة الفريد';

  @override
  String get validTillDate => 'حتى تاريخ الصلاحية';

  @override
  String get webDav => 'التأليف والإصدار الموزع عبر الويب (WebDav)';

  @override
  String get wiseDescription =>
      'استيراد الأرصدة والمعاملات لحسابات Wise متعددة العملات باستخدام رمز API شخصي. يتم استيراد التحويلات بين الأرصدة المرتبطة كتحويلات. الوصول للقراءة فقط: لا يتم تنفيذ أي مدفوعات.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => 'لا توجد ملفات تعريف Wise متاحة لهذا الرمز';

  @override
  String get wiseProfile => 'الملف الشخصي';

  @override
  String get wiseScaRequired =>
      'تتطلب Wise مصادقة قوية للعميل: افتح كشف هذا الرصيد في تطبيق Wise ثم أعد المحاولة';

  @override
  String get wiseToken => 'رمز API الشخصي';

  @override
  String get wiseTokenSteps =>
      'كيفية الحصول على رمز API الشخصي:\n1. سجّل الدخول إلى wise.com من المتصفح (لا يمكن إنشاء الرموز في تطبيق الجوال)\n2. افتح الإعدادات ← عمليات التكامل والأدوات ← رموز API\n3. اختر «إضافة رمز جديد»، وسمِّه (مثل Fingrom)، واختر صلاحية «للقراءة فقط»\n4. أكّد بالتحقق بخطوتين وانسخ الرمز\n5. الصقه أدناه واضغط «اتصال»';

  @override
  String get wiseTokenTooltip =>
      'يُنشأ في Wise من الإعدادات ← رموز API (للقراءة فقط إن توفر)؛ ويُخزَّن مشفرًا';

  @override
  String get zoomState => 'تكبير/تصغير';
}
