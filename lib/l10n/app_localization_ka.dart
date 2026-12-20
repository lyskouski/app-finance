// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Georgian (`ka`).
class AppLocalizationsKa extends AppLocalizations {
  AppLocalizationsKa([String locale = 'ka']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'შესახებ';

  @override
  String get account => 'ანგარიში';

  @override
  String get accountFrom => 'ანგარიშიდან';

  @override
  String get accountHeadline => 'ანგარიშები';

  @override
  String get accountTo => 'ანგარიშზე';

  @override
  String get accountTooltip => 'ანგარიშების გახსნა';

  @override
  String get accountType => 'ანგარიშის ტიპი';

  @override
  String get accountTypeTooltip => 'აირჩიეთ ანგარიშის ტიპი';

  @override
  String get activate => 'გააქტიურება';

  @override
  String get actualData => 'ისტორიული მონაცემები';

  @override
  String get addAccountTooltip => 'ანგარიშის დამატება';

  @override
  String get addBudgetTooltip => 'ბიუჯეტის ახალი კატეგორიის დამატება';

  @override
  String get addGoalTooltip => 'ახალი მიზნის დამატება';

  @override
  String get addMainTooltip => 'ხარჯის, შემოსავლის ან გადარიცხვის დამატება';

  @override
  String afterNDays(Object value) {
    return '$value დღის შემდეგ';
  }

  @override
  String get akahuAppToken => 'App ID ტოკენი';

  @override
  String get akahuDescription =>
      'Akahu-სთან დაკავშირებული ახალი ზელანდიის ბანკების ნაშთებისა და ტრანზაქციების იმპორტი თქვენი საკუთარი უფასო პერსონალური აპით. Akahu ბანკებიდან მონაცემებს საკუთარი განრიგით (ყოველდღიურად) ანახლებს, ამიტომ ბოლო ტრანზაქციები შეიძლება მოგვიანებით გამოჩნდეს. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get akahuHeadline => 'Akahu Personal App (ახალი ზელანდია)';

  @override
  String get akahuInactive =>
      'Akahu-მ დაკარგა წვდომა ამ ანგარიშზე: ხელახლა დააკავშირეთ ის my.akahu.nz/connections-ზე';

  @override
  String get akahuIncomplete =>
      'შეავსეთ App ID ტოკენი და მომხმარებლის წვდომის ტოკენი';

  @override
  String get akahuRefresh => 'მონაცემების განახლება';

  @override
  String get akahuRefreshed =>
      'Akahu-ს მოეთხოვა ბანკებიდან ახალი მონაცემების მიღება: გაიმეორეთ იმპორტი რამდენიმე წუთში (არაუმეტეს საათში ერთხელ)';

  @override
  String get akahuSteps =>
      'როგორ მივიღოთ ტოკენები:\n1. დარეგისტრირდით my.akahu.nz-ზე და დააკავშირეთ თქვენი ბანკები\n2. გახსენით გვერდი „Developers“, მიიღეთ დეველოპერის პირობები და დააყენეთ მრავალფაქტორიანი ავთენტიფიკაცია\n3. დააკოპირეთ App ID ტოკენი და მომხმარებლის წვდომის ტოკენი\n4. ჩასვით ისინი ქვემოთ და დააჭირეთ „დაკავშირებას“';

  @override
  String get akahuTokenTooltip =>
      'ნაჩვენებია my.akahu.nz-ის „Developers“ გვერდზე; ინახება დაშიფრული სახით';

  @override
  String get akahuUserToken => 'მომხმარებლის წვდომის ტოკენი';

  @override
  String get amountFrom => 'თანხიდან';

  @override
  String get amountTo => 'თანხამდე';

  @override
  String appBuild(Object build) {
    return 'აგება: $build';
  }

  @override
  String get appInitHeadline => 'პროექტის ინიციალიზაცია';

  @override
  String get appStartHeadline => 'საწყისი დაყენება';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'ვერსია: $version';
  }

  @override
  String get automationHeadline => 'ავტომატიზაცია';

  @override
  String get automationTypeDays => 'რამდენიმე დღის შემდეგ';

  @override
  String get backTooltip => 'უკან დაბრუნება';

  @override
  String get balance => 'მიმდინარე ბალანსი';

  @override
  String get balanceDate => 'ბალანსის თარიღის განახლება';

  @override
  String get balanceDateTooltip =>
      'ამ თარიღამდე ხარჯები და შემოსავლები ბალანსზე გავლენას არ მოახდენს';

  @override
  String get balanceTooltip => 'ბალანსის დაყენება';

  @override
  String get bankAccount => 'საბანკო ანგარიში';

  @override
  String get bill => 'ხარჯი';

  @override
  String get billHeadline => 'ხარჯები';

  @override
  String get billSetTooltip => 'თანხის დაყენება';

  @override
  String billSum(Object value) {
    return 'ხარჯები: $value';
  }

  @override
  String get billTooltip => 'ხარჯების გახსნა';

  @override
  String get billTypeTooltip => '[ტიპი] ხარჯი, შემოსავალი ან გადარიცხვა';

  @override
  String get brightnessTheme => 'სიკაშკაშის თემა';

  @override
  String get btnAdd => 'დამატება';

  @override
  String get btnCancel => 'გაუქმება';

  @override
  String get btnConfirm => 'დადასტურება';

  @override
  String get btnMore => 'მეტი';

  @override
  String get budget => 'ბიუჯეტის კატეგორია';

  @override
  String get budgetHeadline => 'ბიუჯეტები';

  @override
  String get budgetLimit => 'ლიმიტი თვეში';

  @override
  String get budgetLimitHeadline => 'ლიმიტის კორექტირება';

  @override
  String get budgetPositive => 'ბიუჯეტი, შეჯამების დამმუშავებელი';

  @override
  String get budgetPositiveOff => 'უარყოფითი მნიშვნელობების იგნორირება';

  @override
  String get budgetPositiveOn => 'უარყოფითი მნიშვნელობების ჩათვლა';

  @override
  String get budgetRelativeLimit => 'შეფარდებითი კოეფიციენტი თვეში';

  @override
  String get budgetTooltip => 'ბიუჯეტის ტიპების გახსნა';

  @override
  String get budgetType => 'ბიუჯეტის ინტერვალი';

  @override
  String get budgetTypeAsIs => 'შეუზღუდავი';

  @override
  String get budgetTypeFixed => 'ფიქსირებული';

  @override
  String get budgetTypeMonth => 'თვიური';

  @override
  String get budgetTypeRelative => 'შეფარდებითი';

  @override
  String get budgetTypeWeek => 'კვირეული';

  @override
  String get budgetTypeYear => 'წლიური';

  @override
  String get cash => 'ნაღდი ფული';

  @override
  String get chartBarRace => 'კატეგორიების ბარ-რბოლა';

  @override
  String get chartFlow =>
      'ნაკადების დიაგრამა: შემოსავლები და ხარჯები კატეგორიების მიხედვით';

  @override
  String get chartFlowCarried => 'გადმოტანილი';

  @override
  String get chartFlowDeficit => 'ზედმეტი ხარჯი';

  @override
  String get chartFlowOther => 'სხვა';

  @override
  String get chartFlowUnspent => 'დაუხარჯავი';

  @override
  String get chartForecast => 'პროგნოზის დიაგრამა';

  @override
  String get chartOHLC => 'სანთლის (OHLC) დიაგრამა';

  @override
  String get chartYtdExpense => 'YTD ხარჯები';

  @override
  String get clear => 'მნიშვნელობის გასუფთავება';

  @override
  String get closeTooltip => 'დახურვა';

  @override
  String get closedAt => 'დასრულებულია თარიღამდე';

  @override
  String get cmpChart => 'დიაგრამები';

  @override
  String get cmpRecent => 'ბოლო ჩანაწერები';

  @override
  String get cmpRecentCount => 'სიის ზომა';

  @override
  String get coAuthor => 'ავტორი';

  @override
  String get coConsult => 'მრჩეველი';

  @override
  String get coDeveloper => 'დეველოპერი';

  @override
  String get coNew => 'შემოუერთდი';

  @override
  String get coPromoter => 'პრომოუტერი';

  @override
  String get coTranslator => 'მთარგმნელი';

  @override
  String get coef => 'კოეფ.';

  @override
  String get collapse => 'სექციის ჩამოშლა (აღდგენა)';

  @override
  String get color => 'ფერი';

  @override
  String get colorApp => 'მორგებული';

  @override
  String get colorBackground => 'ფონი';

  @override
  String get colorDark => 'მუქი';

  @override
  String get colorInversePrimary => 'ინვერსიული ძირითადი';

  @override
  String get colorInverseSurface => 'ინვერსიული ზედაპირი';

  @override
  String get colorLight => 'ღია';

  @override
  String get colorOnInverseSurface => 'ინვერსიულ ზედაპირზე';

  @override
  String get colorOnSecondary => 'მეორადზე';

  @override
  String get colorOnSecondaryContainer => 'კონტეინერზე';

  @override
  String get colorPrimary => 'ძირითადი';

  @override
  String get colorRestore => 'პალიტრის აღდგენა';

  @override
  String get colorSecondary => 'მეორადი';

  @override
  String get colorSystem => 'ნაგულისხმევი';

  @override
  String get colorTheme => 'პალიტრა';

  @override
  String get colorTooltip => 'აირჩიეთ ფერი';

  @override
  String get colorType => 'ფერის ტიპი';

  @override
  String get colorUser => 'პირადი';

  @override
  String columnMap(Object value) {
    return 'რუკირება სვეტისთვის \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - აირჩიეთ სვეტის რუკირება';
  }

  @override
  String get completeGoalTooltip => 'მიზნის დასრულება';

  @override
  String get confirmHeader => 'მოქმედების დადასტურება';

  @override
  String get confirmTooltip =>
      'დარწმუნებული ხართ? ამ მოქმედების გაუქმება შეუძლებელია.';

  @override
  String get contributors => 'კონტრიბუტორები';

  @override
  String get conversion => 'კონვერტაცია';

  @override
  String conversionMessage(Object currency) {
    return 'აღებულია $currency-ში';
  }

  @override
  String get copiedToClipboard => 'დაკოპირდა ბუფერში';

  @override
  String get createAccountHeader => 'ახალი ანგარიშის შექმნა';

  @override
  String get createAccountTooltip => 'ახალი ანგარიშის შექმნა';

  @override
  String get createBillHeader => 'ახალი ტრანზაქციის შექმნა';

  @override
  String get createBillTooltip => 'ახალი ხარჯის დამატება';

  @override
  String get createBudgetHeader => 'ახალი ბიუჯეტის კატეგორია';

  @override
  String get createBudgetTooltip => 'ბიუჯეტის ახალი კატეგორიის შექმნა';

  @override
  String get createGoalHeader => 'მიზნის შექმნა';

  @override
  String get createGoalTooltip => 'ახალი მიზნის დამატება';

  @override
  String get createIncomeTooltip => 'ახალი შემოსავლის დამატება';

  @override
  String get createPaymentTooltip => 'ახალი გადახდის დამატება';

  @override
  String get createTransferTooltip => 'გადარიცხვის შექმნა';

  @override
  String get credit => 'კრედიტი';

  @override
  String get creditCard => 'საკრედიტო ბარათი';

  @override
  String get currency => 'ვალუტა';

  @override
  String get currencyAddHeadline => 'ვალუტის გაცვლა';

  @override
  String get currencyAddTooltip => 'ვალუტის გაცვლითი კურსის დამატება';

  @override
  String get currencyDefault => 'ნაგულისხმევი ვალუტა';

  @override
  String get currencyDistribution => 'განაწილება';

  @override
  String currencyExchange(Object from, Object to) {
    return 'ვალუტის გაცვლა: $from -> $to';
  }

  @override
  String get currencyHeadline => 'ვალუტები';

  @override
  String currencyIn(Object value) {
    return '$value-ში';
  }

  @override
  String get currencyShort => 'ვალ.';

  @override
  String get currencyTooltip => 'ვალუტის ტიპი (კოდი)';

  @override
  String get currencyUpdateTooltip => 'ვალუტის კურსების განახლება';

  @override
  String get currentDate => 'მიმდინარე თარიღის მაჩვენებელი';

  @override
  String get customAddTooltip => 'ვიჯეტის დამატება';

  @override
  String get customDeleteTooltip => 'მორგების წაშლა';

  @override
  String get customSaveTooltip => 'მორგების შენახვა';

  @override
  String get customizeTooltip => 'გვერდის მორგება';

  @override
  String get darkMode => 'მუქი';

  @override
  String get dateFormat => 'თარიღის ფორმატი';

  @override
  String get dateRange => 'თარიღის დიაპაზონი';

  @override
  String get dateTooltip => 'თარიღის არჩევა';

  @override
  String get dayMonday => 'ორშაბათი';

  @override
  String get daySaturday => 'შაბათი';

  @override
  String get dayStartOfMonth => 'თვის დასაწყისი';

  @override
  String get dayStartOfWeek => 'კვირის დასაწყისი';

  @override
  String get daySunday => 'კვირა';

  @override
  String get deactivateAction => 'პაროლით დაცვის გამორთვა';

  @override
  String get debitCard => 'სადებეტო ბარათი';

  @override
  String def(Object value) {
    return 'ნაგულისხმევი მნიშვნელობა \'$value\'-სთვის';
  }

  @override
  String get deleteAccountTooltip => 'ანგარიშის დეაქტივაცია';

  @override
  String get deleteBillTooltip => 'ხარჯის წაშლა';

  @override
  String get deleteBudgetTooltip => 'ბიუჯეტის კატეგორიის დეაქტივაცია';

  @override
  String get deleteGoalTooltip => 'მიზნის წაშლა';

  @override
  String get deleteInvoiceTooltip => 'ინვოისის წაშლა';

  @override
  String get deletePaymentTooltip => 'გადახდის წაშლა';

  @override
  String get deleteTooltip => 'წაშლა';

  @override
  String get deleteTransferTooltip => 'გადარიცხვის წაშლა';

  @override
  String get deposit => 'დეპოზიტი';

  @override
  String get description => 'აღწერა';

  @override
  String get descriptionTooltip => 'ხარჯის დეტალების დაყენება';

  @override
  String get design => 'დიზაინის რეჟიმი (კულტურაზე მორგებული)';

  @override
  String get designAsiaGeneral => 'აზიის ზოგადი';

  @override
  String get designGermany => 'გერმანია';

  @override
  String get designGlobal => 'გლობალური';

  @override
  String get designRtlGeneral => 'მარჯვნიდან-მარცხნივ წერა';

  @override
  String get details => 'დეტალები';

  @override
  String get detailsTooltip => '****2345 - ნომრის ბოლო 4 ციფრი';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'საათი am/pm ფორმატში (0~11)';

  @override
  String get dtDay => 'დღე თვეში';

  @override
  String get dtEscape => 'ტექსტის ეკრანირება';

  @override
  String get dtHalfHour => 'საათი am/pm ფორმატში (1~12)';

  @override
  String get dtHour => 'საათი დღეში (0~23)';

  @override
  String get dtMinute => 'წუთი საათში';

  @override
  String get dtMonth => 'თვე წელში';

  @override
  String get dtNamedDay => 'კვირის დღე';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'ერთმაგი ბრჭყალი';

  @override
  String get dtSecond => 'წამი წუთში';

  @override
  String get dtYear => 'წელი';

  @override
  String get editAccountHeader => 'ანგარიშის განახლება';

  @override
  String get editAccountTooltip => 'ანგარიშის რედაქტირება';

  @override
  String get editBillHeader => 'ხარჯის განახლება';

  @override
  String get editBillTooltip => 'ხარჯის რედაქტირება';

  @override
  String get editBudgetHeader => 'ბიუჯეტის კატეგორიის განახლება';

  @override
  String get editBudgetTooltip => 'ბიუჯეტის კატეგორიის რედაქტირება';

  @override
  String get editGoalHeader => 'მიზნის განახლება';

  @override
  String get editGoalTooltip => 'მიზნის რედაქტირება';

  @override
  String get editInvoiceTooltip => 'ინვოისის რედაქტირება';

  @override
  String get editPaymentTooltip => 'გადახდის რედაქტირება';

  @override
  String get editTooltip => 'რედაქტირება';

  @override
  String get editTransferTooltip => 'გადარიცხვის რედაქტირება';

  @override
  String get enableBankingAppId => 'აპლიკაციის ID';

  @override
  String get enableBankingBank => 'ბანკი';

  @override
  String get enableBankingCode =>
      'ავტორიზაციის შემდეგ გახსნილი გვერდის მისამართი';

  @override
  String get enableBankingCodeTooltip =>
      'დაადასტურეთ წვდომა ბანკში, შემდეგ დააკოპირეთ მისამართი ბრაუზერიდან და ჩასვით აქ';

  @override
  String get enableBankingCountry => 'ქვეყანა (ISO კოდი, მაგ. DE)';

  @override
  String get enableBankingDescription =>
      'ევროპული ბანკების ნაშთებისა და ტრანზაქციების იმპორტი Enable Banking API-ით (PSD2) თქვენი საკუთარი აპლიკაციით, რომელიც რეგისტრირებულია enablebanking.com-ზე. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'შეავსეთ აპლიკაციის ID, პირადი გასაღები, გადამისამართების URL და ქვეყანა';

  @override
  String get enableBankingKey => 'პირადი გასაღები (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'არასწორი პირადი გასაღები: მოსალოდნელია PEM ბლოკი \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'არასწორი პირადი გასაღები: მოსალოდნელია RSA გასაღები';

  @override
  String get enableBankingKeyTooltip =>
      'იქმნება აპლიკაციასთან ერთად Enable Banking Control Panel-ში; ინახება დაშიფრული სახით. დატოვეთ ცარიელი შენახული გასაღების შესანარჩუნებლად';

  @override
  String get enableBankingLoadBanks => 'ბანკების ჩატვირთვა';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking-მა ავტორიზაციის გვერდი არ დააბრუნა';

  @override
  String get enableBankingNoCode => 'მისამართში ავტორიზაციის კოდი ვერ მოიძებნა';

  @override
  String get enableBankingRedirect => 'გადამისამართების URL';

  @override
  String get enableBankingRedirectTooltip =>
      'რეგისტრირებულია აპლიკაციისთვის; ავტორიზაციის შემდეგ ბანკი მასზე ბრუნდება';

  @override
  String get enableBankingStateMismatch =>
      'მისამართი სხვა ავტორიზაციას ეკუთვნის, ხელახლა დაუკავშირდით';

  @override
  String get encryptionMode => 'მონაცემთა დაშიფვრა';

  @override
  String error(Object value) {
    return 'შეცდომა: $value';
  }

  @override
  String get errorExpired => 'ბარათის ვადა ამოიწურა';

  @override
  String get errorNegative => 'უარყოფითი ვერ იქნება! გთხოვთ, შეასწორეთ შეცდომა';

  @override
  String get example => 'მაგალითი';

  @override
  String get expand => 'სექციის გაშლა';

  @override
  String get expense => 'ხარჯების რაოდენობა';

  @override
  String get expenseDateTime => 'დარიცხულია';

  @override
  String get expenseHeadline => 'ხარჯი';

  @override
  String get expenseTransfer => 'გადარიცხვის რაოდენობა';

  @override
  String exportFile(Object value) {
    return 'ექსპორტი .$value-ფაილად';
  }

  @override
  String get exportFileHint =>
      'ხარჯები და შემოსავლები ინახება ცხრილში, თითო ფურცელი თითო თვეზე';

  @override
  String get exportToFile => 'ექსპორტი ფაილში';

  @override
  String get failData => 'თანხის შემცირება';

  @override
  String get finTsApproved => 'დადასტურებულია ბანკის აპლიკაციაში';

  @override
  String get finTsBankCode => 'ბანკის კოდი (BLZ)';

  @override
  String get finTsCustomerId =>
      'კლიენტის ID (თუ განსხვავდება მომხმარებლის ID-სგან)';

  @override
  String get finTsDescription =>
      'ნაშთებისა და ტრანზაქციების იმპორტი ბანკებიდან, რომლებიც მხარს უჭერენ FinTS 4.1-ს (PIN/TAN). წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'შეავსეთ სერვერის URL, ბანკის კოდი, მომხმარებლის ID და პროდუქტის სარეგისტრაციო ნომერი';

  @override
  String finTsLoginChanged(Object value) {
    return 'ბანკმა შეცვალა შესვლის მონაცემები, განაახლეთ მომხმარებლის ან კლიენტის ID: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'ბანკმა უარყო წინა შესვლა: $value. ვცადოთ ხელახლა შეყვანილი PIN-ით?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'გამოიყენება მხოლოდ ამ სესიისთვის და არასოდეს ინახება';

  @override
  String get finTsProductId => 'პროდუქტის სარეგისტრაციო ნომერი';

  @override
  String get finTsProductIdTooltip =>
      'გაიცემა Deutsche Kreditwirtschaft-ის მიერ აპლიკაციის მწარმოებლისთვის';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'ტრანზაქციის დადასტურება (TAN)';

  @override
  String get finTsTanMedium => 'აირჩიეთ TAN მატარებელი';

  @override
  String get finTsTanMethod => 'აირჩიეთ TAN მეთოდი';

  @override
  String get finTsUrl => 'ბანკის FinTS სერვერის URL';

  @override
  String get finTsUserId => 'მომხმარებლის ID (ლოგინი)';

  @override
  String get finTsVersion => 'პროტოკოლის ვერსია';

  @override
  String get finTsWebUnsupported =>
      'ბანკის სერვერები არ იძლევიან ბრაუზერიდან წვდომის საშუალებას. გამოიყენეთ დესკტოპის ან მობილური აპლიკაცია.';

  @override
  String get flowTypeInvoice => 'ინვოისი';

  @override
  String get flowTypeTooltip => 'თანხის ტიპი: ხარჯი, ინვოისი';

  @override
  String get forecastData => 'პროგნოზი';

  @override
  String get from => '-დან';

  @override
  String get goNextTooltip => 'შემდეგზე გადასვლა';

  @override
  String get goalHeadline => 'მიზნები';

  @override
  String goalProfit(Object value) {
    return 'მიზნების სამიზნე: $value';
  }

  @override
  String get goalProfitTooltip => 'მოგება მიზნების სამიზნესთან შედარებით';

  @override
  String get goalTooltip => 'მიზნების გახსნა';

  @override
  String get hasEncrypted => 'დაყენების შემდეგ შეცვლა შეუძლებელია';

  @override
  String get helpTooltip => '[დახმარება] ამ გვერდის აღწერის ჩვენება';

  @override
  String get homeHeadline => 'მთავარი';

  @override
  String get homeTooltip => 'მთავარ გვერდზე დაბრუნება';

  @override
  String get hour => 'საათი';

  @override
  String get icon => 'აიკონა';

  @override
  String get iconTooltip => 'აიკონის არჩევა';

  @override
  String get ignoreTooltip => 'იგნორირება';

  @override
  String get importAppHint =>
      'გაიტანეთ ტრანზაქციები CSV ფაილში სხვა აპლიკაციაში, შემდეგ აირჩიეთ ფაილი აქ';

  @override
  String get importFileHint =>
      'აირჩიეთ ფაილი ტრანზაქციებით ან საბანკო ამონაწერი, შემდეგ შეუსაბამეთ მისი სვეტები';

  @override
  String importFormatMismatch(Object value) {
    return 'ფაილი არ ჰგავს $value-ის ექსპორტს';
  }

  @override
  String get importFromApp => 'იმპორტი სხვა აპლიკაციიდან';

  @override
  String get importFromFile => 'იმპორტი ფაილიდან';

  @override
  String get importHeadline => 'იმპორტი / ექსპორტი';

  @override
  String importNotImported(Object value) {
    return 'არ არის იმპორტირებული (გადარიცხვები, დაგეგმილი ან ცარიელი): $value';
  }

  @override
  String get income => 'შემოსავლის რაოდენობა';

  @override
  String get incomeHeadline => 'შემოსავალი';

  @override
  String get incomeHealth => 'შემოსავლის ჯანმრთელობის რადარი';

  @override
  String get incomeTooltip => 'შემოსავლის დეტალების დაყენება';

  @override
  String get integrationAccessDenied =>
      'წვდომა გაუქმებულია ან მონაცემები არასწორია';

  @override
  String get integrationConnect => 'დაკავშირება';

  @override
  String get integrationDateFrom => 'ტრანზაქციების იმპორტი თარიღიდან';

  @override
  String get integrationDefaultBudgetCategory =>
      'ნაგულისხმევი ბიუჯეტის კატეგორია';

  @override
  String get integrationDisconnect => 'გათიშვა';

  @override
  String get integrationForget => 'წვდომის დავიწყება';

  @override
  String get integrationHeadline => 'ინტეგრაციები';

  @override
  String integrationHttpError(Object value) {
    return 'სერვისმა შეცდომით უპასუხა (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'დაშვებულია მხოლოდ დაცული (HTTPS) მისამართები';

  @override
  String get integrationImport => 'ტრანზაქციების იმპორტი';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'იმპორტირებულია: $added, გამოტოვებულია, როგორც უკვე არსებული: $skipped, მოლოდინში (არ არის იმპორტირებული): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'არასწორი თანხა: $value';
  }

  @override
  String get integrationNoAccounts => 'ბანკს არცერთი ანგარიში არ მოუწოდებია';

  @override
  String get integrationPaymentRequired =>
      'სერვისი წვდომისთვის გადახდას მოითხოვს';

  @override
  String get integrationSelectTarget =>
      'აირჩიეთ ანგარიში და ბიუჯეტის კატეგორია იმპორტისთვის';

  @override
  String integrationServiceError(Object value) {
    return 'სერვისის შეტყობინება: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'სერვისის მოულოდნელი პასუხი';

  @override
  String get investecApiKey => 'API გასაღები';

  @override
  String get investecClientId => 'კლიენტის ID';

  @override
  String get investecCredentialsTooltip =>
      'იქმნება Investec Online-ში: Investec Developer → API keys; ინახება დაშიფრული სახით';

  @override
  String get investecDescription =>
      'Investec Private Banking-ის ანგარიშების (სამხრეთ აფრიკა) ნაშთებისა და ტრანზაქციების იმპორტი Programmable Banking API-ით საკუთარი API გასაღებებით. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (სამხრეთ აფრიკა)';

  @override
  String get investecIncomplete =>
      'შეავსეთ კლიენტის ID, საიდუმლო და API გასაღები';

  @override
  String get investecSandbox => 'Sandbox (სატესტო მონაცემები)';

  @override
  String get investecSecret => 'საიდუმლო';

  @override
  String get investecSteps =>
      'როგორ მივიღოთ API გასაღებები:\n1. შედით Investec Online-ში და დარეგისტრირდით Investec Developer-ში (Programmable Banking)\n2. გახსენით API keys და შექმენით გასაღები ანგარიშებსა და ტრანზაქციებზე წვდომით\n3. დაადასტურეთ ორსაფეხურიანი ვერიფიკაციით და დააკოპირეთ კლიენტის ID, საიდუმლო და API გასაღები\n4. ჩასვით ისინი ქვემოთ და დააჭირეთ ღილაკს „დაკავშირება“';

  @override
  String get invoiceHeadline => 'ინვოისები';

  @override
  String invoiceSum(Object value) {
    return 'ინვოისები: $value';
  }

  @override
  String get isCleaned => 'არსებული მონაცემების წაშლა';

  @override
  String get isCreated => 'უკვე შექმნილია, მიჰყევით შემდეგ ნაბიჯებს!';

  @override
  String get isEncrypted => 'ფაილი დაშიფრულია (ნაგულისხმევად)';

  @override
  String get isRequired => 'სავალდებულო';

  @override
  String get language => 'ენა';

  @override
  String get left => 'დარჩენილი';

  @override
  String get lightMode => 'ღია';

  @override
  String get link => 'რესურსის ერთიანი მაჩვენებელი (URL)';

  @override
  String get managerHeadline => 'მენეჯერი';

  @override
  String get mcpCopyCommand => 'Claude Code-ის ბრძანების კოპირება';

  @override
  String get mcpCopyConfig => 'JSON კონფიგურაციის კოპირება';

  @override
  String get mcpDescription =>
      'მიეცით AI ასისტენტებს, მაგალითად Claude-ს, საშუალება წაიკითხონ თქვენი ანგარიშები, ბიუჯეტები, მიზნები და ტრანზაქციები Model Context Protocol-ით. სერვერი მუშაობს ამ აპლიკაციაში და იღებს კავშირებს მხოლოდ ამ კომპიუტერიდან ქვემოთ მოცემული წვდომის ტოკენით. ის მხოლოდ კითხვისთვისაა, თუ ტრანზაქციების დამატებას არ დაუშვებთ.';

  @override
  String get mcpEnable => 'MCP სერვერის გაშვება';

  @override
  String get mcpHeadline => 'AI ასისტენტები (MCP)';

  @override
  String get mcpPort => 'პორტი';

  @override
  String get mcpPortInvalid => 'პორტი უნდა იყოს რიცხვი 1024-დან 65535-მდე';

  @override
  String get mcpPrivacy =>
      'რასაც ასისტენტი კითხულობს, ეგზავნება მის პროვაიდერს. გამორთეთ სერვერი, როცა არ იყენებთ.';

  @override
  String get mcpResetToken => 'ახალი ტოკენი';

  @override
  String get mcpToken => 'წვდომის ტოკენი';

  @override
  String get mcpUrl => 'სერვერის მისამართი';

  @override
  String get mcpWrite =>
      'ხარჯების, შემოსავლებისა და გადარიცხვების დამატების დაშვება';

  @override
  String get mcpWriteHint =>
      'ასისტენტს შეუძლია ახალი ტრანზაქციების ჩაწერა; არსებული არასოდეს იცვლება. გამოსაყენებლად ხელახლა დააკავშირეთ ასისტენტი';

  @override
  String get meaning => 'მნიშვნელობა';

  @override
  String get metricsHeadline => 'მეტრიკები';

  @override
  String get metricsTooltip => 'მეტრიკები';

  @override
  String get milestones => 'ეტაპები';

  @override
  String get minute => 'წუთი';

  @override
  String get missingContent => 'ფაილის დამუშავება შეუძლებელია (ან გაუქმდა)';

  @override
  String get monobankCreateAccount => 'ანგარიშის შექმნა';

  @override
  String get monobankDescription =>
      'monobank-ის ბარათებისა და ყულაბების ნაშთებისა და ოპერაციების იმპორტი პერსონალური ტოკენით. monobank წუთში ერთ მოთხოვნას უშვებს: ხანგრძლივი პერიოდის იმპორტს რამდენიმე წუთი სჭირდება. მხოლოდ წაკითხვის წვდომა: გადახდები არ სრულდება.';

  @override
  String get monobankHeadline => 'monobank Personal API (უკრაინა)';

  @override
  String get monobankJar => 'ყულაბა';

  @override
  String monobankProgress(Object done, Object total) {
    return 'ამონაწერების მოთხოვნა: $done / $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank წუთში ერთ მოთხოვნას უშვებს: შემდეგი $value წამში';
  }

  @override
  String get monobankToken => 'პერსონალური ტოკენი';

  @override
  String get monobankTokenSteps =>
      'როგორ მივიღოთ პერსონალური ტოკენი:\n1. გახსენით api.monobank.ua ბრაუზერში\n2. დაასკანერეთ QR კოდი monobank-ის აპლიკაციით და დაადასტურეთ წვდომა\n3. დააკოპირეთ ტოკენი გვერდიდან\n4. ჩასვით ქვემოთ და დააჭირეთ „დაკავშირება“\n5. მიაბით თითოეული ბარათი ან ყულაბა ანგარიშს (ან შექმენით) და მოახდინეთ იმპორტი';

  @override
  String get monobankTokenTooltip =>
      'გაიცემა api.monobank.ua-ზე monobank-ის აპლიკაციაში QR კოდის დასკანერების შემდეგ; ინახება დაშიფრული სახით';

  @override
  String get monzoApprove =>
      'დაადასტურეთ წვდომა Monzo-ს აპში, შემდეგ ხელახლა დააჭირეთ ღილაკს „დაკავშირება“';

  @override
  String get monzoClientId => 'კლიენტის ID';

  @override
  String get monzoClientSecret => 'კლიენტის საიდუმლო';

  @override
  String get monzoClientSecretTooltip =>
      'ნაჩვენებია OAuth კლიენტისთვის developers.monzo.com-ზე; ინახება დაშიფრული სახით. დატოვეთ ცარიელი შენახული საიდუმლოს შესანარჩუნებლად';

  @override
  String get monzoCode => 'შესვლის შემდეგ გახსნილი გვერდის მისამართი';

  @override
  String get monzoCodeTooltip =>
      'თუ Fingrom ავტომატურად არ გაიხსნა, დააკოპირეთ მისამართი ბრაუზერიდან და ჩასვით აქ';

  @override
  String get monzoDescription =>
      'Monzo-ს ანგარიშების ნაშთებისა და ტრანზაქციების იმპორტი developers.monzo.com-ზე რეგისტრირებული საკუთარი OAuth კლიენტით (მხოლოდ პირადი გამოყენებისთვის). წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get monzoExpired =>
      'Monzo-ზე წვდომის ვადა ამოიწურა: ხელახლა დაუკავშირდით';

  @override
  String monzoFullHistory(Object value) {
    return 'სრული ისტორია ხელმისაწვდომია $value-მდე: აირჩიეთ უფრო ადრეული თარიღი და შეასრულეთ იმპორტი ახლავე. შემდეგ Monzo მხოლოდ ბოლო 90 დღეს გასცემს';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (გაერთიანებული სამეფო)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo მხოლოდ ბოლო 90 დღეს გასცემს: ტრანზაქციები იმპორტირდება $value-დან';
  }

  @override
  String get monzoIncomplete =>
      'შეავსეთ კლიენტის ID, კლიენტის საიდუმლო და გადამისამართების URL';

  @override
  String get monzoRedirect => 'გადამისამართების URL';

  @override
  String get monzoRedirectTooltip =>
      'OAuth კლიენტისთვის მიუთითეთ ზუსტად ეს მისამართი; შესვლის შემდეგ Monzo მასზე ბრუნდება';

  @override
  String get monzoSteps =>
      'როგორ დავუკავშირდეთ:\n1. შედით developers.monzo.com-ზე თქვენი Monzo ანგარიშის ელფოსტით\n2. გახსენით Clients → New OAuth Client, აირჩიეთ „Confidential“ და მიუთითეთ ქვემოთ ნაჩვენები გადამისამართების URL\n3. დააკოპირეთ კლიენტის ID და კლიენტის საიდუმლო, ჩასვით ისინი ქვემოთ და დააჭირეთ ღილაკს „დაკავშირება“\n4. გახსენით ელფოსტით გამოგზავნილი ბმული, დაადასტურეთ წვდომა Monzo-ს აპში და ხელახლა დააჭირეთ ღილაკს „დაკავშირება“\n5. შეასრულეთ იმპორტი დაუყოვნებლივ: სრული ისტორია ხელმისაწვდომია დადასტურებიდან მხოლოდ 5 წუთის განმავლობაში, შემდეგ მხოლოდ ბოლო 90 დღე';

  @override
  String get navigationTooltip => 'მთავარი მენიუს გახსნა';

  @override
  String netProfit(Object value) {
    return 'მოგება: $value';
  }

  @override
  String get noChartData => 'მონაცემები არ არის (ან არასაკმარისია) საჩვენებლად';

  @override
  String get notificationAccessSettings => 'შეტყობინებებზე წვდომა';

  @override
  String get notificationAccessSteps =>
      'როგორ მივცეთ წვდომა:\n1. დააჭირეთ \"წვდომის მიცემა\"-ს სისტემის პარამეტრების გასახსნელად\n2. მიეცით Fingrom-ს შეტყობინებების წაკითხვის უფლება\n3. თუ Android შეზღუდულ პარამეტრზე მიუთითებს: გახსენით Fingrom-ის აპის ინფორმაცია → ⋮ → \"შეზღუდული პარამეტრების დაშვება\" და სცადეთ ხელახლა\n4. დაბრუნდით Fingrom-ში და აირჩიეთ აპები, რომელთა შეტყობინებებიც წაიკითხება';

  @override
  String get notificationAccounts => 'ანგარიშების საკვანძო სიტყვები';

  @override
  String get notificationAccountsTooltip =>
      'სიტყვები, რომლებითაც შეტყობინებაში ანგარიში ამოიცნობა (ბარათის ბოლო ციფრები, საფულის სახელი): შეიყვანეთ სიტყვა და დასამატებლად დააჭირეთ Enter-ს. სხვა შემთხვევაში გამოიყენება აპის ნაგულისხმევი ანგარიში';

  @override
  String get notificationApps => 'აპები, რომელთა შეტყობინებებიც იკითხება';

  @override
  String notificationAutoImported(Object value) {
    return 'დაემატა შეტყობინებებიდან: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'ამოცნობილი შეტყობინებები დასტურის გარეშე ემატება: მაშინვე, როცა Fingrom გაშვებულია, სხვა შემთხვევაში შემდეგი გაშვებისას. ამოუცნობი ელოდება გადამოწმებას';

  @override
  String get notificationBalance => 'ბალანსის საკვანძო სიტყვები';

  @override
  String get notificationBalanceTooltip =>
      'სიტყვები იგნორირებული თანხის (ბალანსი, ლიმიტი) წინ: შეიყვანეთ სიტყვა და დასამატებლად დააჭირეთ Enter-ს';

  @override
  String notificationCaptured(Object value) {
    return 'მიღებული შეტყობინებები: $value';
  }

  @override
  String get notificationClear => 'მიღებულის გასუფთავება';

  @override
  String get notificationCurrencyTooltip =>
      'ვალუტის გარეშე თანხები (მაგ. ჩამოჭრა 20.00) ამ ვალუტით აღირიცხება';

  @override
  String get notificationDefaultAccount => 'ნაგულისხმევი ანგარიში';

  @override
  String get notificationDescription =>
      'შექმენით ტრანზაქციები ამ მოწყობილობაზე საბანკო და გადახდის აპების შეტყობინებებიდან. იკითხება მხოლოდ არჩეული აპების შეტყობინებები და ისინი იმპორტამდე მოწყობილობაზე რჩება. თანხა და ვალუტა ამოიცნობა ავტომატურად.';

  @override
  String get notificationGrant => 'წვდომის მიცემა';

  @override
  String get notificationIncome => 'შემოსავლის საკვანძო სიტყვები';

  @override
  String get notificationIncomeTooltip =>
      'სიტყვები, რომლებიც შეტყობინებას შემოსავლად აღნიშნავს: შეიყვანეთ სიტყვა და დასამატებლად დააჭირეთ Enter-ს';

  @override
  String get notificationMerchant => 'მოვაჭრის ნიშნები';

  @override
  String get notificationMerchantTooltip =>
      'სიტყვები, რომლებსაც მოსდევს ორწერტილი და მოვაჭრე (ადგილი: მაღაზია): შეიყვანეთ სიტყვა და დასამატებლად დააჭირეთ Enter-ს';

  @override
  String get notificationNoApps =>
      'შეტყობინებები ჯერ არ მიღებულა: აპები აქ გამოჩნდება შეტყობინების გამოგზავნის შემდეგ';

  @override
  String get notificationUnparsed => 'ვერ ამოიცნო';

  @override
  String get notifyHeadline => 'შეტყობინებების დამმუშავებელი';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'პრიორიტეტული რიგი';

  @override
  String get orderUnpin => 'ზოგადი რიგი';

  @override
  String get outputFile => 'ფაილის დანიშნულება';

  @override
  String get parseFile => 'ფაილის დამუშავება';

  @override
  String get password => 'პაროლი';

  @override
  String get path => 'ფაილის სახელი (შესანახად ან ჩასატვირთად)';

  @override
  String get paymentType => 'გადახდის ინტერვალი';

  @override
  String get paymentsHeadline => 'განმეორებადი გადახდები';

  @override
  String get pearDisabled => '-- გამორთულია --';

  @override
  String get pearLoading => 'მიმდინარეობს...';

  @override
  String get peerAccept => 'მიღება';

  @override
  String get peerAction => 'მოქმედება';

  @override
  String get peerClosed => 'დასრულებული';

  @override
  String get peerConnect => 'მოწყობილობის დაკავშირება';

  @override
  String get peerConnectBtn => 'დაკავშირება';

  @override
  String get peerDelete => 'წაშლა';

  @override
  String get peerDevice => 'დაკავშირებული მოწყობილობები';

  @override
  String get peerId => 'თქვენი მოწყობილობის იდენტიფიკატორი დასაკავშირებლად';

  @override
  String get peerOffline => 'ოფლაინი';

  @override
  String get peerOnline => 'დაკავშირებული';

  @override
  String get peerOtherId => 'მოწყობილობის იდენტიფიკატორი დასაკავშირებლად';

  @override
  String get peerPending => 'მოლოდინში';

  @override
  String get peerPing => 'პინგი';

  @override
  String get peerSent => 'მონაცემები გადაიგზავნა დაკავშირებულ მოწყობილობებზე';

  @override
  String get peerStatus => 'სტატუსი';

  @override
  String get peerSync => 'მონაცემების გადაცემა';

  @override
  String pickFile(Object value) {
    return 'აირჩიეთ .$value-ფაილი';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'ნაჩვენებია Plaid Dashboard-ში (Developers → Keys)';

  @override
  String get plaidConnectBank => 'ბანკის დაკავშირება';

  @override
  String get plaidCountries => 'ქვეყნები';

  @override
  String get plaidCountriesTooltip =>
      'თქვენი ბანკების ქვეყნების ISO კოდები, მძიმით გამოყოფილი (მაგ. US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'აშშ-ის, კანადის, დიდი ბრიტანეთისა და ევროპის ბანკების ნაშთებისა და ტრანზაქციების იმპორტი Plaid-ის მეშვეობით Plaid Dashboard-ის საკუთარი გასაღებებით (უფასო Trial გეგმა იძლევა 10 რეალურ საბანკო კავშირს). საიდუმლო გასაღები ამ მოწყობილობაზე რჩება. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get plaidDisconnected =>
      'ბანკთან კავშირი თქვენს ყურადღებას საჭიროებს (მაგ. ხელახალი შესვლა ან თანხმობის განახლება): დააკავშირეთ ბანკი ხელახლა';

  @override
  String get plaidEnvironment => 'გარემო';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete =>
      'შეავსეთ Client ID, საიდუმლო გასაღები და ქვეყნები';

  @override
  String get plaidLinkOpened =>
      'შედით თქვენს ბანკში გახსნილ Plaid-ის გვერდზე, შემდეგ დაბრუნდით Fingrom-ში';

  @override
  String get plaidLinkPending =>
      'გახსნილ Plaid-ის გვერდზე ჯერ არცერთი ბანკი არ არის დაკავშირებული: დაასრულეთ ან ხელახლა დააჭირეთ „ბანკის დაკავშირება“';

  @override
  String get plaidNoItems =>
      'ჯერ არცერთი ბანკი არ არის დაკავშირებული: დააჭირეთ „ბანკის დაკავშირება“';

  @override
  String get plaidNotReady =>
      'Plaid ჯერ კიდევ იღებს ტრანზაქციებს ბანკიდან: სცადეთ ხელახლა რამდენიმე წუთში';

  @override
  String get plaidSecret => 'საიდუმლო გასაღები (Secret)';

  @override
  String get plaidSecretTooltip =>
      'არჩეული გარემოს საიდუმლო გასაღები; ინახება დაშიფრული სახით. დატოვეთ ცარიელი შენახულის შესანარჩუნებლად';

  @override
  String get plaidSteps =>
      'როგორ დავაკავშიროთ:\n1. დარეგისტრირდით dashboard.plaid.com-ზე (უფასო Trial გეგმისთვის აირჩიეთ „Personal use“)\n2. დააკოპირეთ გარემოს Client ID და საიდუმლო გასაღები (Developers → Keys)\n3. შეავსეთ ისინი ქვემოთ თქვენი ბანკების ქვეყნებთან ერთად (sandbox: სატესტო მონაცემები, შედით ბანკში როგორც „user_good“ პაროლით „pass_good“)\n4. დააჭირეთ „ბანკის დაკავშირება“ და შედით ბანკში გახსნილ Plaid-ის გვერდზე; Fingrom-ში დაბრუნებისას დააჭირეთ „დაკავშირება“, თუ ანგარიშები არ ჩანს\n5. აირჩიეთ ანგარიში და ბიუჯეტის კატეგორია, შემდეგ დააჭირეთ „ტრანზაქციების იმპორტი“';

  @override
  String pongStatus(Object uuid) {
    return 'მოთხოვნა მიღებულია $uuid-დან';
  }

  @override
  String get privatBankAdd => 'ანგარიშის დამატება';

  @override
  String get privatBankDescription =>
      'Privat24 for Business-ის ბიზნეს ანგარიშების (ინდმეწარმეებისა და კომპანიების) ნაშთებისა და ტრანზაქციების იმპორტი Autoclient ტოკენით. პირად ანგარიშებს API არ უჭერს მხარს. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (უკრაინა)';

  @override
  String get privatBankIban => 'ანგარიშის IBAN';

  @override
  String get privatBankIbanInvalid =>
      'შეიყვანეთ უკრაინული IBAN: UA და 27 ციფრი';

  @override
  String get privatBankIbanTooltip =>
      'API არ იძლევა ანგარიშების სიას: დაამატეთ ანგარიშების IBAN-ები სათითაოდ';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank ამზადებს ამონაწერებს (ფაზა $value): სცადეთ ხელახლა რამდენიმე წუთში';
  }

  @override
  String get privatBankRemove => 'ანგარიშის წაშლა';

  @override
  String get privatBankToken => 'Autoclient ტოკენი';

  @override
  String get privatBankTokenSteps =>
      'როგორ მივიღოთ Autoclient ტოკენი:\n1. შედით Privat24 for Business-ში\n2. გახსენით ინტეგრაცია (Autoclient)\n3. გააქტიურეთ და დააკოპირეთ ტოკენი\n4. ჩასვით ქვემოთ და დააჭირეთ „დაკავშირებას“\n5. დაამატეთ იმპორტირებადი ანგარიშების IBAN-ები';

  @override
  String get privatBankTokenTooltip =>
      'გაიცემა Privat24 for Business-ში, განყოფილებაში ინტეგრაცია (Autoclient); ინახება დაშიფრული სახით';

  @override
  String get processIsFinished => 'დასრულებულია!';

  @override
  String progress(Object value) {
    return 'პროგრესი: $value%';
  }

  @override
  String get raiseData => 'თანხის გაზრდა';

  @override
  String get recoveryHeadline => 'აღდგენა';

  @override
  String get recoveryTooltip => 'აღდგენა საიდან';

  @override
  String get releases => 'რელიზები';

  @override
  String get reset => 'გადატვირთვა';

  @override
  String get returnBack => 'უკან დაბრუნება';

  @override
  String get roadmap => 'გზის რუკა';

  @override
  String get saveNotification => 'ცვლილებები შენახულია!';

  @override
  String get saveSettingsTooltip => 'შენახვა';

  @override
  String get saveTooltip => 'შენახვა აქ';

  @override
  String search(Object value) {
    return 'ჩვენება შაბლონით \'$value\'';
  }

  @override
  String get searchTooltip => 'ძებნა';

  @override
  String get secureBioNotMatch =>
      'ავთენტიფიკაცია ვერ შესრულდა! გთხოვთ, სცადოთ ხელახლა';

  @override
  String get secureBioPromptReason => 'გასაგრძელებლად გაიარეთ ავთენტიფიკაცია';

  @override
  String get secureBioPromptTitle => 'ბიომეტრიული ავთენტიფიკაცია';

  @override
  String get secureOtpCode => 'ერთჯერადი პაროლის კოდი';

  @override
  String get secureOtpCodeInvalid =>
      'არასწორია! გთხოვთ, აიღეთ ახალი კოდი და შეიყვანეთ';

  @override
  String get secureOtpDeactivated => 'პაროლით დაცვა გამორთულია';

  @override
  String get securePassword => 'პაროლი (აღდგენის ფრაზა)';

  @override
  String get securePasswordEmpty => 'პაროლი ცარიელი ვერ იქნება!';

  @override
  String get securePasswordNotMatch => 'პაროლები არ ემთხვევა!';

  @override
  String get securePasswordRepeat => 'გაიმეორეთ პაროლი';

  @override
  String get securityHeadline => 'უსაფრთხოება';

  @override
  String get settingsBaseHeadline => 'საფუძვლები';

  @override
  String get settingsHeadline => 'პარამეტრები';

  @override
  String get settingsSaved => 'პარამეტრები შენახულია!';

  @override
  String get simpleFinDescription =>
      'აშშ-ის ბანკებისა და ბარათების ემიტენტების ნაშთებისა და ტრანზაქციების იმპორტი SimpleFIN Bridge-ის მეშვეობით. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge-მა დააბრუნა წვდომის მისამართი მონაცემების გარეშე';

  @override
  String get simpleFinToken => 'SimpleFIN-ის დაყენების ტოკენი';

  @override
  String get simpleFinTokenClaimed =>
      'დაყენების ტოკენი არ არსებობს ან უკვე გამოყენებულია';

  @override
  String get simpleFinTokenInvalid => 'SimpleFIN-ის არასწორი დაყენების ტოკენი';

  @override
  String get simpleFinTokenTooltip =>
      'იქმნება თქვენს SimpleFIN Bridge-ში (მაგ. bridge.simplefin.org) ამ აპლიკაციისთვის; მისი გამოყენება მხოლოდ ერთხელ შეიძლება';

  @override
  String get skipFromTotals => 'ჯამებიდან გამორიცხვა';

  @override
  String get skipTooltip => 'ნაბიჯ(ებ)ის გამოტოვება';

  @override
  String get sortTooltip => 'ელემენტების დალაგება';

  @override
  String get sortingAmountAsc => 'თანხა ზრდადობით';

  @override
  String get sortingAmountDesc => 'თანხა კლებადობით';

  @override
  String get sortingCreatedAtAsc => 'შექმნის თარიღი ზრდადობით';

  @override
  String get sortingCreatedAtDesc => 'შექმნის თარიღი კლებადობით';

  @override
  String get sortingTitleAsc => 'სათაური ზრდადობით';

  @override
  String get sortingTitleDesc => 'სათაური კლებადობით';

  @override
  String get sortingUpdatedAtAsc => 'განახლების თარიღი ზრდადობით';

  @override
  String get sortingUpdatedAtDesc => 'განახლების თარიღი კლებადობით';

  @override
  String get spent => 'დახარჯული';

  @override
  String get splitCancelTooltip => 'თვეში გაყოფის გაუქმება';

  @override
  String get splitHeadline => 'ხარჯის გაყოფა';

  @override
  String get splitTooltip => 'თვეში ლიმიტების განსაზღვრა';

  @override
  String get starlingDescription =>
      'Starling Bank-ის ანგარიშების ნაშთებისა და ტრანზაქციების იმპორტი თქვენი უფასო დეველოპერის ანგარიშის პერსონალური წვდომის ტოკენით. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (გაერთიანებული სამეფო)';

  @override
  String get starlingScopes =>
      'ტოკენს აკლია ნებართვა: შექმენით ის სკოუპებით \"account:read\", \"balance:read\" და \"transaction:read\"';

  @override
  String get starlingToken => 'პერსონალური წვდომის ტოკენი';

  @override
  String get starlingTokenSteps =>
      'როგორ მივიღოთ პერსონალური წვდომის ტოკენი:\n1. დარეგისტრირდით developer.starlingbank.com-ზე (უფასოდ)\n2. გახსენით Personal Access, დაამატეთ თქვენი Starling ანგარიში და დაადასტურეთ ის Starling-ის აპში\n3. შექმენით ტოკენი სკოუპებით \"account:read\", \"balance:read\" და \"transaction:read\"\n4. ჩასვით ქვემოთ და დააჭირეთ „დაკავშირებას“';

  @override
  String get starlingTokenTooltip =>
      'იქმნება developer.starlingbank.com-ზე, Personal Access განყოფილებაში; ინახება დაშიფრული სახით';

  @override
  String get subscription =>
      'როგორც ღია კოდის პროექტში, გამოწერა არ გახსნის დამატებით ფუნქციებს. თუმცა, ეს იქნება აპლიკაციის უწყვეტი განვითარებისა და გაუმჯობესების მხარდაჭერა და მისი ხელმისაწვდომობის შენარჩუნება.';

  @override
  String get subscriptionCoffee => 'ყავის ყიდვა';

  @override
  String get subscriptionDonorbox => 'გამოწერა Donorbox-ით';

  @override
  String get subscriptionGithub => 'გამოწერა GitHub-ით';

  @override
  String get subscriptionHeadline => 'სპონსორობა';

  @override
  String get subscriptionPatreon => 'გამოწერა Patreon-ით';

  @override
  String get subscriptionPaypal => 'ყავის ყიდვა (PayPal)';

  @override
  String get subscriptionTooltip => 'მხარდაჭერა (სპონსორობა)';

  @override
  String get success => 'წარმატებით შესრულდა';

  @override
  String get summary => 'შეჯამება';

  @override
  String get symbol => 'სიმბოლო';

  @override
  String get syncHeadline => 'მოწყობილობების სინქრონიზაცია';

  @override
  String get systemMode => 'სისტემა';

  @override
  String get tags => 'ტეგები';

  @override
  String get tagsEmpty => 'არჩეული ტეგებით ვერაფერი მოიძებნა';

  @override
  String get tagsHeadline => 'ძიება ტეგებით';

  @override
  String get tagsTooltip =>
      'ტეგის დასამატებლად დააჭირეთ Enter-ს ან ჩაწერეთ მძიმე';

  @override
  String get tapToOpen => 'შეეხეთ გასახსნელად';

  @override
  String get targetAmount => 'სამიზნე თანხა';

  @override
  String get tellerAccessToken => 'წვდომის ტოკენი';

  @override
  String get tellerAccessTokenTooltip =>
      'ნაჩვენებია დაკავშირების გვერდზე ბანკის მიბმის შემდეგ: ჩასვით აქ, თუ Fingrom ავტომატურად არ გაიხსნა';

  @override
  String get tellerAppId => 'აპლიკაციის ID';

  @override
  String get tellerAppIdTooltip =>
      'ნაჩვენებია Teller Dashboard-ში, იწყება \"app_\"-ით';

  @override
  String get tellerCertificate => 'სერტიფიკატი (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'არასწორი სერტიფიკატი: მოსალოდნელია PEM ბლოკი \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'გაიცემა Teller Dashboard-ში (Certificates); ინახება დაშიფრული სახით. დატოვეთ ცარიელი შენახული სერტიფიკატის შესანარჩუნებლად';

  @override
  String get tellerConnectBank => 'ბანკის დაკავშირება';

  @override
  String get tellerConnectPage => 'დაკავშირების გვერდი';

  @override
  String get tellerConnectPageTooltip =>
      'ხსნის Teller Connect-ს ბრაუზერში და აბრუნებს წვდომის ტოკენს Fingrom-ში';

  @override
  String get tellerDescription =>
      'აშშ-ის ბანკებისა და ბარათების ემიტენტების ნაშთებისა და ტრანზაქციების იმპორტი Teller-ის მეშვეობით teller.io-ზე რეგისტრირებული საკუთარი აპლიკაციით (უფასო გეგმა იძლევა 100 რეალურ საბანკო კავშირს). წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get tellerDisconnected =>
      'ბანკთან კავშირი თქვენს ყურადღებას საჭიროებს (მაგ. ხელახალი შესვლა ან დადასტურების კოდი): დააკავშირეთ ბანკი ხელახლა';

  @override
  String get tellerEnvironment => 'გარემო';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'შეავსეთ აპლიკაციის ID; რეალური საბანკო მონაცემებისთვის საჭიროა სერტიფიკატი და პირადი გასაღები';

  @override
  String get tellerKey => 'პირადი გასაღები (PEM)';

  @override
  String get tellerKeyInvalid =>
      'არასწორი პირადი გასაღები: მოსალოდნელია PEM ბლოკი \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'ჩამოიტვირთება სერტიფიკატთან ერთად; ინახება დაშიფრული სახით. დატოვეთ ცარიელი შენახული გასაღების შესანარჩუნებლად';

  @override
  String get tellerMissingCertificate =>
      'Teller-მა უარყო მოთხოვნა კლიენტის სერტიფიკატის გარეშე: ატვირთეთ სერტიფიკატი და პირადი გასაღები, ან აირჩიეთ sandbox';

  @override
  String get tellerSteps =>
      'როგორ დავაკავშიროთ:\n1. დარეგისტრირდით teller.io-ზე და გახსენით Teller Dashboard\n2. დააკოპირეთ აპლიკაციის ID, შემდეგ შექმენით და ჩამოტვირთეთ სერტიფიკატი მისი პირადი გასაღებით (Certificates)\n3. შეავსეთ ისინი ქვემოთ და აირჩიეთ გარემო (sandbox: სატესტო მონაცემები, შედით ბანკში როგორც \"username\" პაროლით \"password\")\n4. დააჭირეთ „ბანკის დაკავშირებას“ და შედით თქვენს ბანკში გახსნილ გვერდზე\n5. აირჩიეთ ანგარიში და ბიუჯეტის კატეგორია, შემდეგ დააჭირეთ „ტრანზაქციების იმპორტს“';

  @override
  String get tellerUpload => 'ფაილის ატვირთვა';

  @override
  String get termPrivacy => 'კონფიდენციალურობის პოლიტიკა';

  @override
  String get termUse => 'გამოყენების პირობები';

  @override
  String get title => 'სათაური';

  @override
  String get titleAccountTooltip => 'შეიყვანეთ ანგარიშის იდენტიფიკატორი';

  @override
  String get titleBudgetTooltip => 'შეიყვანეთ ბიუჯეტის კატეგორიის სახელი';

  @override
  String get titleGoal => 'მიზანი';

  @override
  String get titleGoalTooltip => 'განსაზღვრეთ მიზნის აღწერა';

  @override
  String get to => '-მდე';

  @override
  String get total => 'ჯამი';

  @override
  String get transactionFile => 'Fingrom ტრანზაქციების ჟურნალი (.log)';

  @override
  String get transferHeadline => 'გადარიცხვა';

  @override
  String get transferTooltip => 'გადარიცხვის დეტალების დაყენება';

  @override
  String get transfersHeadline => 'გადარიცხვები';

  @override
  String get typeButton => 'ღილაკი';

  @override
  String get upDescription =>
      'Up-ის სახარჯო და შემნახველი ანგარიშების ნაშთებისა და ტრანზაქციების იმპორტი პერსონალური წვდომის ტოკენით. დაკავშირებულ Up ანგარიშებს შორის გადარიცხვები (Round Ups-ის ჩათვლით) იმპორტირდება გადარიცხვებად. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get upHeadline => 'Up Banking API (ავსტრალია)';

  @override
  String get upToken => 'პერსონალური წვდომის ტოკენი';

  @override
  String get upTokenSteps =>
      'როგორ მივიღოთ პერსონალური წვდომის ტოკენი:\n1. გახსენით Up-ის აპი და გადადით Data sharing → Personal Access Token-ზე (ან შედით api.up.com.au-ზე)\n2. შექმენით ტოკენი და დააკოპირეთ (იწყება \"up:yeah:\"-ით); ახალი ტოკენი ცვლის წინას\n3. ჩასვით ქვემოთ და დააჭირეთ „დაკავშირებას“\n4. დააკავშირეთ ყველა Up ანგარიში (შემნახველების ჩათვლით), რომ მათ შორის გადარიცხვები იმპორტირდეს გადარიცხვებად';

  @override
  String get upTokenTooltip =>
      'იქმნება Up-ის აპში ან api.up.com.au-ზე; ინახება დაშიფრული სახით. მოქმედებს მხოლოდ უახლესი ტოკენი';

  @override
  String get updateAccountTooltip => 'ანგარიშის განახლება';

  @override
  String get updateBillTooltip => 'ხარჯის განახლება';

  @override
  String get updateBudgetTooltip => 'ბიუჯეტის კატეგორიის განახლება';

  @override
  String get updateGoalTooltip => 'მიზნის განახლება';

  @override
  String get updatePaymentTooltip => 'გადახდის განახლება';

  @override
  String get username => 'მომხმარებლის სახელი (ანგარიში)';

  @override
  String get uuid => 'ტრანზაქციის უნიკალური იდენტიფიკატორი';

  @override
  String get validTillDate => 'მოქმედებს თარიღამდე';

  @override
  String get webDav =>
      'ვებ-დისტრიბუციული ავტორიზაცია და ვერსიების მართვა (WebDav)';

  @override
  String get wiseDescription =>
      'Wise-ის მრავალვალუტიანი ანგარიშების ნაშთებისა და ტრანზაქციების იმპორტი პერსონალური API ტოკენით. დაკავშირებულ ბალანსებს შორის კონვერტაციები იმპორტირდება გადარიცხვებად. წვდომა მხოლოდ წაკითხვისთვისაა: გადახდები არ სრულდება.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles =>
      'ტოკენისთვის Wise-ის პროფილები ხელმისაწვდომი არ არის';

  @override
  String get wiseProfile => 'პროფილი';

  @override
  String get wiseScaRequired =>
      'Wise მოითხოვს კლიენტის მკაცრ ავთენტიფიკაციას: გახსენით ამ ბალანსის ამონაწერი Wise-ის აპში და სცადეთ ხელახლა';

  @override
  String get wiseToken => 'პერსონალური API ტოკენი';

  @override
  String get wiseTokenSteps =>
      'როგორ მივიღოთ პერსონალური API ტოკენი:\n1. შედით wise.com-ზე ბრაუზერიდან (მობილურ აპში ტოკენის შექმნა შეუძლებელია)\n2. გახსენით პარამეტრები → ინტეგრაციები და ხელსაწყოები → API ტოკენები\n3. აირჩიეთ „ახალი ტოკენის დამატება“, დაარქვით სახელი (მაგ. Fingrom) და აირჩიეთ წვდომა „მხოლოდ წაკითხვა“\n4. დაადასტურეთ ორსაფეხურიანი ვერიფიკაციით და დააკოპირეთ ტოკენი\n5. ჩასვით ქვემოთ და დააჭირეთ „დაკავშირებას“';

  @override
  String get wiseTokenTooltip =>
      'იქმნება Wise-ში: პარამეტრები → API ტოკენები (თუ შესაძლებელია, მხოლოდ წაკითხვისთვის); ინახება დაშიფრული სახით';

  @override
  String get zoomState => 'გადიდება / დაპატარავება';
}
