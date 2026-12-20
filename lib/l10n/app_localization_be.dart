// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Belarusian (`be`).
class AppLocalizationsBe extends AppLocalizations {
  AppLocalizationsBe([String locale = 'be']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Аб дадатку';

  @override
  String get account => 'Рахунак';

  @override
  String get accountFrom => 'З рахунку';

  @override
  String get accountHeadline => 'Рахункі';

  @override
  String get accountTo => 'Да рахунка';

  @override
  String get accountTooltip => 'Адкрыць рахункі';

  @override
  String get accountType => 'Тып рахунку';

  @override
  String get accountTypeTooltip => 'Выбярыце тып рахунку';

  @override
  String get activate => 'Актываваць';

  @override
  String get actualData => 'Гістарычныя дадзеныя';

  @override
  String get addAccountTooltip => 'Дадаць рахунак';

  @override
  String get addBudgetTooltip => 'Дадаць катэгорыю бюджэту';

  @override
  String get addGoalTooltip => 'Дадаць мэту';

  @override
  String get addMainTooltip => 'Дадаць чэк , прыбытак або перавод';

  @override
  String afterNDays(Object value) {
    return 'праз $value дзён';
  }

  @override
  String get akahuAppToken => 'Токен App ID';

  @override
  String get akahuDescription =>
      'Імпарт рэшткаў і аперацый банкаў Новай Зеландыі, падлучаных да Akahu, з дапамогай уласнай бясплатнай персанальнай праграмы. Akahu абнаўляе даныя з банкаў па ўласным раскладзе (штодня), таму апошнія аперацыі могуць з\'явіцца пазней. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Новая Зеландыя)';

  @override
  String get akahuInactive =>
      'Akahu страціў доступ да гэтага рахунку: падлучыце яго зноў на my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Запоўніце токен App ID і токен доступу карыстальніка';

  @override
  String get akahuRefresh => 'Абнавіць даныя';

  @override
  String get akahuRefreshed =>
      'Akahu атрымаў запыт на атрыманне новых даных з банкаў: паўтарыце імпарт праз некалькі хвілін (не часцей за раз на гадзіну)';

  @override
  String get akahuSteps =>
      'Як атрымаць токены:\n1. Зарэгіструйцеся на my.akahu.nz і падлучыце свае банкі\n2. Адкрыйце старонку «Developers», прыміце ўмовы для распрацоўшчыкаў і наладзьце шматфактарную аўтэнтыфікацыю\n3. Скапіруйце токен App ID і токен доступу карыстальніка\n4. Устаўце іх ніжэй і націсніце «Падлучыцца»';

  @override
  String get akahuTokenTooltip =>
      'Паказваецца на старонцы «Developers» на my.akahu.nz; захоўваецца ў зашыфраваным выглядзе';

  @override
  String get akahuUserToken => 'Токен доступу карыстальніка';

  @override
  String get amountFrom => 'Сума ад';

  @override
  String get amountTo => 'Сума да';

  @override
  String appBuild(Object build) {
    return 'Зборка: $build';
  }

  @override
  String get appInitHeadline => 'Ініцыялізацыя праекту';

  @override
  String get appStartHeadline => 'Пачатковая налада';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Версія: $version';
  }

  @override
  String get automationHeadline => 'Аўтаматызацыя';

  @override
  String get automationTypeDays => 'праз некалькі дзён';

  @override
  String get backTooltip => 'Павярнуцца';

  @override
  String get balance => 'Фактычны баланс';

  @override
  String get balanceDate => 'Дата аднаўленьня балансу';

  @override
  String get balanceDateTooltip =>
      'Вылікі і прыбыткі да гэтай даты не паўплываюць на баланс';

  @override
  String get balanceTooltip => 'Усталяваць баланс';

  @override
  String get bankAccount => 'Банкаўскі рахунак';

  @override
  String get bill => 'Чэк';

  @override
  String get billHeadline => 'Чэкі';

  @override
  String get billSetTooltip => 'Усталяваць суму';

  @override
  String billSum(Object value) {
    return 'Чэкі: $value';
  }

  @override
  String get billTooltip => 'Адкрытыць чэкі';

  @override
  String get billTypeTooltip => '[Тып] Чэк, прыбытак або перавод';

  @override
  String get brightnessTheme => 'Тып яркасці';

  @override
  String get btnAdd => 'Дадаць';

  @override
  String get btnCancel => 'Адмяніць';

  @override
  String get btnConfirm => 'Пацьвердьзіць';

  @override
  String get btnMore => 'Больш';

  @override
  String get budget => 'Катэгорыя бюджэту';

  @override
  String get budgetHeadline => 'Бюджэты';

  @override
  String get budgetLimit => 'Ліміт у месяц';

  @override
  String get budgetLimitHeadline => 'Карэкціроўкі абмежаваньняў';

  @override
  String get budgetPositive => 'Бюджэт, Апрацоўшчык зводкі';

  @override
  String get budgetPositiveOff => 'Ігнараваць адмоўныя значэньні';

  @override
  String get budgetPositiveOn => 'Уключыць адмоўныя значэньні';

  @override
  String get budgetRelativeLimit => 'Адносны каэфіцыент у месяц';

  @override
  String get budgetTooltip => 'Адкрыць тыпы бюджэту';

  @override
  String get budgetType => 'Інтэрвал бюджэтаваньня';

  @override
  String get budgetTypeAsIs => 'Неабмежаваны';

  @override
  String get budgetTypeFixed => 'Фіксаваны';

  @override
  String get budgetTypeMonth => 'штомесяц';

  @override
  String get budgetTypeRelative => 'Адносны';

  @override
  String get budgetTypeWeek => 'штотыдзень';

  @override
  String get budgetTypeYear => 'штогод';

  @override
  String get cash => 'Наяўныя грошы';

  @override
  String get chartBarRace => 'Гістаграма па катэгорыях';

  @override
  String get chartFlow => 'Дыяграма патокаў: даходы і выдаткі па катэгорыях';

  @override
  String get chartFlowCarried => 'Перанесена';

  @override
  String get chartFlowDeficit => 'Перавыдатак';

  @override
  String get chartFlowOther => 'Іншае';

  @override
  String get chartFlowUnspent => 'Не выдаткавана';

  @override
  String get chartForecast => 'Дыяграма прагнозу';

  @override
  String get chartOHLC => 'Дыяграма падсвечнікаў (OHLC)';

  @override
  String get chartYtdExpense => 'Выдаткі з пачатку года';

  @override
  String get clear => 'Выдаліць значэньне';

  @override
  String get closeTooltip => 'Зачыніць';

  @override
  String get closedAt => 'Скончана да даты';

  @override
  String get cmpChart => 'Дыяграмы';

  @override
  String get cmpRecent => 'Нядаўнія элементы';

  @override
  String get cmpRecentCount => 'Памер спісу';

  @override
  String get coAuthor => 'аўтар';

  @override
  String get coConsult => 'дарадца';

  @override
  String get coDeveloper => 'распрацоўшчык';

  @override
  String get coNew => 'Далучыцца';

  @override
  String get coPromoter => 'прамоўтэр';

  @override
  String get coTranslator => 'перакладнік';

  @override
  String get coef => 'каэф.';

  @override
  String get collapse => 'Згарнуць (Разгарнуць) раздьзел';

  @override
  String get color => 'Колер';

  @override
  String get colorApp => 'Звычайная';

  @override
  String get colorBackground => 'Фон';

  @override
  String get colorDark => 'Цёмны';

  @override
  String get colorInversePrimary => 'Адваротны да асноўнага';

  @override
  String get colorInverseSurface => 'Адваротная паверхня';

  @override
  String get colorLight => 'Светлы';

  @override
  String get colorOnInverseSurface => 'На адваротнай паверхні';

  @override
  String get colorOnSecondary => 'На другасным';

  @override
  String get colorOnSecondaryContainer => 'На кантэйнеры';

  @override
  String get colorPrimary => 'Асноўны';

  @override
  String get colorRestore => 'Скінуць палітру';

  @override
  String get colorSecondary => 'Другасны';

  @override
  String get colorSystem => 'Сістэмная';

  @override
  String get colorTheme => 'Палітра';

  @override
  String get colorTooltip => 'Абраць колер';

  @override
  String get colorType => 'Каляровы тып';

  @override
  String get colorUser => 'Асабістая';

  @override
  String columnMap(Object value) {
    return 'Адлюстраваньне для слупка \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Абраць каляровы тып';
  }

  @override
  String get completeGoalTooltip => 'Зкончыць мэту';

  @override
  String get confirmHeader => 'Пацьвердьзіць дзеяньне';

  @override
  String get confirmTooltip => 'Вы ўпэўнены? Гэта дзеяньне нельга адмяніць.';

  @override
  String get contributors => 'Удьзельнікі';

  @override
  String get conversion => 'Канверсія';

  @override
  String conversionMessage(Object currency) {
    return 'Узята ў $currency';
  }

  @override
  String get copiedToClipboard => 'Скапіравана ў буфер абмену';

  @override
  String get createAccountHeader => 'Стварыць рахунак';

  @override
  String get createAccountTooltip => 'Стварыць рахунак';

  @override
  String get createBillHeader => 'Дадаць транзакцыю';

  @override
  String get createBillTooltip => 'Дадаць чэк';

  @override
  String get createBudgetHeader => 'Новая катэгорыя бюджэту';

  @override
  String get createBudgetTooltip => 'Стварыць катэгорыю бюджэту';

  @override
  String get createGoalHeader => 'Задаць мэту';

  @override
  String get createGoalTooltip => 'Задаць мэту';

  @override
  String get createIncomeTooltip => 'Дадаць прыбытак';

  @override
  String get createPaymentTooltip => 'Дадаць новы плацеж';

  @override
  String get createTransferTooltip => 'Дадаць перавод';

  @override
  String get credit => 'Крэдыт';

  @override
  String get creditCard => 'Крэдытная картка';

  @override
  String get currency => 'Валюта';

  @override
  String get currencyAddHeadline => 'Абмен валюты';

  @override
  String get currencyAddTooltip => 'Дадаць курс абмену валюты';

  @override
  String get currencyDefault => 'Безумоўная валюта';

  @override
  String get currencyDistribution => 'Размеркаваньне';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Абмен валюты: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Валюты';

  @override
  String currencyIn(Object value) {
    return 'У $value';
  }

  @override
  String get currencyShort => 'Вал.';

  @override
  String get currencyTooltip => 'Тып Валюты (код)';

  @override
  String get currencyUpdateTooltip => 'Абнавіць курс валют';

  @override
  String get currentDate => 'Паказальнік актуальнай даты';

  @override
  String get customAddTooltip => 'Дадаць віджэт';

  @override
  String get customDeleteTooltip => 'Выдаліць наладжваньне';

  @override
  String get customSaveTooltip => 'Захаваць наладжваньне';

  @override
  String get customizeTooltip => 'Наладьзіць старонку';

  @override
  String get darkMode => 'Цёмны';

  @override
  String get dateFormat => 'Фармат даты';

  @override
  String get dateRange => 'Дыяпазон дат';

  @override
  String get dateTooltip => 'Абярыце дату';

  @override
  String get dayMonday => 'Панядзелак';

  @override
  String get daySaturday => 'Субота';

  @override
  String get dayStartOfMonth => 'Пачатак месяца';

  @override
  String get dayStartOfWeek => 'Пачатак тыдня';

  @override
  String get daySunday => 'Нядзеля';

  @override
  String get deactivateAction => 'Адключыць абарону паролем';

  @override
  String get debitCard => 'Дэбетавая картка';

  @override
  String def(Object value) {
    return 'Безумоўнае значэньне для \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Дэактываваць рахунак';

  @override
  String get deleteBillTooltip => 'Выдаліць чэк';

  @override
  String get deleteBudgetTooltip => 'Дэактываваць катэгорыю бюджэту';

  @override
  String get deleteGoalTooltip => 'Выдаліць мэту';

  @override
  String get deleteInvoiceTooltip => 'Выдаліць прыбытак';

  @override
  String get deletePaymentTooltip => 'Выдаліць аплату';

  @override
  String get deleteTooltip => 'Выдаліць';

  @override
  String get deleteTransferTooltip => 'Выдаліць перавод';

  @override
  String get deposit => 'Дэпазіт';

  @override
  String get description => 'Апісаньне';

  @override
  String get descriptionTooltip => 'Вызначыць дэталі выдатка';

  @override
  String get design => 'Рэжым дызайну (у залежнасьці ад культуры)';

  @override
  String get designAsiaGeneral => 'Азія Агульна';

  @override
  String get designGermany => 'Нямеччына';

  @override
  String get designGlobal => 'Глабальны';

  @override
  String get designRtlGeneral => 'Напісаньне справа налева';

  @override
  String get details => 'Дэталі';

  @override
  String get detailsTooltip => '****2345 - апошнія 4 лічбы нумара';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'гадзіна ў am/pm (0~11)';

  @override
  String get dtDay => 'дьзень у месяцы';

  @override
  String get dtEscape => 'абмежаваньне для тэксту';

  @override
  String get dtHalfHour => 'гадзіна ў am/pm (1~12)';

  @override
  String get dtHour => 'гадьзін у дні (0~23)';

  @override
  String get dtMinute => 'хвілінa у гадьзіне';

  @override
  String get dtMonth => 'месяц у годьзе';

  @override
  String get dtNamedDay => 'дьзень тыдня';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'адьзінкавая рыска';

  @override
  String get dtSecond => 'сэкунд у хвіліну';

  @override
  String get dtYear => 'год';

  @override
  String get editAccountHeader => 'Абнавіць рахунак';

  @override
  String get editAccountTooltip => 'Рэдагаваць рахунак';

  @override
  String get editBillHeader => 'Абнавіць чэк';

  @override
  String get editBillTooltip => 'Рэдагаваць чэк';

  @override
  String get editBudgetHeader => 'Абнавіць катэгорыю бюджэту';

  @override
  String get editBudgetTooltip => 'Рэдагаваць катэгорыю бюджэту';

  @override
  String get editGoalHeader => 'Абнавіць мэту';

  @override
  String get editGoalTooltip => 'Рэдагаваць мэту';

  @override
  String get editInvoiceTooltip => 'Рэдагаваць прыбытак';

  @override
  String get editPaymentTooltip => 'Рэдагаваць аплату';

  @override
  String get editTooltip => 'Рэдагаваць';

  @override
  String get editTransferTooltip => 'Рэдагаваць перавод';

  @override
  String get enableBankingAppId => 'ID праграмы';

  @override
  String get enableBankingBank => 'Банк';

  @override
  String get enableBankingCode => 'Адрас старонкі пасля аўтарызацыі';

  @override
  String get enableBankingCodeTooltip =>
      'Пацвердзіце доступ у банку, потым скапіруйце адрас з браўзера і ўстаўце яго сюды';

  @override
  String get enableBankingCountry => 'Краіна (код ISO, напрыклад FI)';

  @override
  String get enableBankingDescription =>
      'Імпарт рэшткаў і аперацый еўрапейскіх банкаў праз Enable Banking API (PSD2) з вашай уласнай праграмай, зарэгістраванай на enablebanking.com. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Запоўніце ID праграмы, закрыты ключ, URL перанакіравання і краіну';

  @override
  String get enableBankingKey => 'Закрыты ключ (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Няправільны закрыты ключ: чакаецца PEM-блок \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Няправільны закрыты ключ: чакаецца ключ RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Ствараецца разам з праграмай у Enable Banking Control Panel; захоўваецца ў зашыфраваным выглядзе. Пакіньце пустым, каб захаваць бягучы ключ';

  @override
  String get enableBankingLoadBanks => 'Загрузіць банкі';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking не вярнуў старонку аўтарызацыі';

  @override
  String get enableBankingNoCode => 'У адрасе не знойдзены код аўтарызацыі';

  @override
  String get enableBankingRedirect => 'URL перанакіравання';

  @override
  String get enableBankingRedirectTooltip =>
      'Зарэгістраваны для праграмы; пасля аўтарызацыі банк вяртае на яго';

  @override
  String get enableBankingStateMismatch =>
      'Адрас належыць да іншай аўтарызацыі, падлучыцеся зноў';

  @override
  String get encryptionMode => 'Шыфраваньне дадьзеных';

  @override
  String error(Object value) {
    return 'Памылка: $value';
  }

  @override
  String get errorExpired => 'Тэрмін дьзеяньня карты скончыўся';

  @override
  String get errorNegative =>
      'Ня можа быць адмоўным! Калі ласка, выпраўце памылку';

  @override
  String get example => 'Прыклад';

  @override
  String get expand => 'Разгарнуць раздьзел';

  @override
  String get expense => 'Сума выдаткаў';

  @override
  String get expenseDateTime => 'Выстаўлены';

  @override
  String get expenseHeadline => 'Выдатак';

  @override
  String get expenseTransfer => 'Сума пераводу';

  @override
  String exportFile(Object value) {
    return 'Экспартаваць як .$value-файл';
  }

  @override
  String get exportFileHint =>
      'Выдаткі і даходы захоўваюцца ў табліцу, па аркушы на кожны месяц';

  @override
  String get exportToFile => 'Экспарт у файл';

  @override
  String get failData => 'Сума выліку';

  @override
  String get finTsApproved => 'Пацверджана ў банкаўскай праграме';

  @override
  String get finTsBankCode => 'Код банка (BLZ)';

  @override
  String get finTsCustomerId =>
      'ID кліента (калі адрозніваецца ад ID карыстальніка)';

  @override
  String get finTsDescription =>
      'Імпарт рэшткаў і аперацый з банкаў, якія падтрымліваюць FinTS 4.1 (PIN/TAN). Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Запоўніце URL сервера, код банка, ID карыстальніка і рэгістрацыйны нумар прадукту';

  @override
  String finTsLoginChanged(Object value) {
    return 'Банк змяніў даныя для ўваходу, абнавіце ID карыстальніка або ID кліента: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Банк адхіліў папярэдні ўваход: $value. Паўтарыць з уведзеным PIN?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Выкарыстоўваецца толькі ў гэтым сеансе і ніколі не захоўваецца';

  @override
  String get finTsProductId => 'Рэгістрацыйны нумар прадукту';

  @override
  String get finTsProductIdTooltip =>
      'Выдаецца Deutsche Kreditwirtschaft распрацоўшчыку праграмы';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Пацвярджэнне аперацыі (TAN)';

  @override
  String get finTsTanMedium => 'Абярыце носьбіт TAN';

  @override
  String get finTsTanMethod => 'Абярыце спосаб TAN';

  @override
  String get finTsUrl => 'URL сервера FinTS банка';

  @override
  String get finTsUserId => 'ID карыстальніка (лагін)';

  @override
  String get finTsVersion => 'Версія пратакола';

  @override
  String get finTsWebUnsupported =>
      'Серверы банкаў не дазваляюць доступ з браўзера. Выкарыстоўвайце настольную або мабільную праграму.';

  @override
  String get flowTypeInvoice => 'Прыбытак';

  @override
  String get flowTypeTooltip => 'Тып сумы: Чэк, Прыбытак';

  @override
  String get forecastData => 'Прагноз';

  @override
  String get from => 'ад';

  @override
  String get goNextTooltip => 'Перайсьці далей';

  @override
  String get goalHeadline => 'Мэты';

  @override
  String goalProfit(Object value) {
    return 'Чаканьне: $value';
  }

  @override
  String get goalProfitTooltip => 'Прыбытак супраць мэты';

  @override
  String get goalTooltip => 'Адкрыць мэты';

  @override
  String get hasEncrypted => 'Пасля ўстаноўкі нельга змяніць';

  @override
  String get helpTooltip => '[Даведка] Паказаць апісаньне старонкі';

  @override
  String get homeHeadline => 'Галоўная';

  @override
  String get homeTooltip => 'Вярнуцца да галоўнай старонкі';

  @override
  String get hour => 'Час';

  @override
  String get icon => 'Значок';

  @override
  String get iconTooltip => 'Абярыце значок';

  @override
  String get ignoreTooltip => 'Ігнараваць';

  @override
  String get importAppHint =>
      'Экспартуйце транзакцыі ў CSV-файл у іншай праграме, затым абярыце файл тут';

  @override
  String get importFileHint =>
      'Абярыце файл з транзакцыямі ці банкаўскую выпіску, затым супастаўце яго слупкі';

  @override
  String importFormatMismatch(Object value) {
    return 'Файл не падобны на экспарт з $value';
  }

  @override
  String get importFromApp => 'Імпарт з іншай праграмы';

  @override
  String get importFromFile => 'Імпарт з файла';

  @override
  String get importHeadline => 'Імпарт / Экспарт';

  @override
  String importNotImported(Object value) {
    return 'Не імпартавана (перакіды, запланаваныя ці пустыя): $value';
  }

  @override
  String get income => 'Сума прыбытку';

  @override
  String get incomeHeadline => 'Даход';

  @override
  String get incomeHealth => 'Радар здароўя даходаў';

  @override
  String get incomeTooltip => 'Усталюйце звесткі аб даходах';

  @override
  String get integrationAccessDenied =>
      'Доступ адкліканы або ўліковыя даныя няправільныя';

  @override
  String get integrationConnect => 'Падлучыцца';

  @override
  String get integrationDateFrom => 'Імпартаваць аперацыі з';

  @override
  String get integrationDefaultBudgetCategory =>
      'Катэгорыя бюджэту па змаўчанні';

  @override
  String get integrationDisconnect => 'Адлучыцца';

  @override
  String get integrationForget => 'Забыць доступ';

  @override
  String get integrationHeadline => 'Інтэграцыі';

  @override
  String integrationHttpError(Object value) {
    return 'Сэрвіс адказаў памылкай (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Дазволены толькі абароненыя адрасы (HTTPS)';

  @override
  String get integrationImport => 'Імпартаваць аперацыі';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Імпартавана: $added, прапушчана як наяўныя: $skipped, у апрацоўцы (не імпартаваны): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Няправільная сума: $value';
  }

  @override
  String get integrationNoAccounts => 'Банк не перадаў ніводнага рахунку';

  @override
  String get integrationPaymentRequired => 'Сэрвіс патрабуе аплаты доступу';

  @override
  String get integrationSelectTarget =>
      'Абярыце рахунак і катэгорыю бюджэту для імпарту';

  @override
  String integrationServiceError(Object value) {
    return 'Паведамленне сэрвісу: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'Нечаканы адказ сэрвісу';

  @override
  String get investecApiKey => 'API-ключ';

  @override
  String get investecClientId => 'ID кліента';

  @override
  String get investecCredentialsTooltip =>
      'Ствараецца ў Investec Online у раздзеле Investec Developer → API keys; захоўваецца ў зашыфраваным выглядзе';

  @override
  String get investecDescription =>
      'Імпарт рэшткаў і аперацый рахункаў Investec Private Banking (Паўднёвая Афрыка) праз Programmable Banking API з уласнымі API-ключамі. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (Паўднёвая Афрыка)';

  @override
  String get investecIncomplete => 'Запоўніце ID кліента, сакрэт і API-ключ';

  @override
  String get investecSandbox => 'Sandbox (тэставыя даныя)';

  @override
  String get investecSecret => 'Сакрэт';

  @override
  String get investecSteps =>
      'Як атрымаць API-ключы:\n1. Увайдзіце ў Investec Online і зарэгіструйцеся ў Investec Developer (Programmable Banking)\n2. Адкрыйце API keys і стварыце ключ з доступам да рахункаў і аперацый\n3. Пацвердзіце яго двухэтапнай праверкай і скапіруйце ID кліента, сакрэт і API-ключ\n4. Устаўце іх ніжэй і націсніце «Падлучыцца»';

  @override
  String get invoiceHeadline => 'Фактуры';

  @override
  String invoiceSum(Object value) {
    return 'Фактуры: $value';
  }

  @override
  String get isCleaned => 'Выдаліць існуючыя даныя';

  @override
  String get isCreated => 'Ужо створана, выконвайце наступныя крокі!';

  @override
  String get isEncrypted => 'Файл зашыфраваны (безумоўна)';

  @override
  String get isRequired => 'абавязковы';

  @override
  String get language => 'Мова';

  @override
  String get left => 'заст.';

  @override
  String get lightMode => 'Светлы';

  @override
  String get link => 'Паказальнік інфармацыйнага рэсурсу (URL)';

  @override
  String get managerHeadline => 'Мэнэджар';

  @override
  String get mcpCopyCommand => 'Скапіяваць каманду для Claude Code';

  @override
  String get mcpCopyConfig => 'Скапіяваць канфігурацыю JSON';

  @override
  String get mcpDescription =>
      'Дазвольце ШІ-памочнікам, такім як Claude, чытаць вашыя рахункі, бюджэты, мэты і транзакцыі праз Model Context Protocol. Сервер працуе ўнутры гэтай праграмы і прымае злучэнні толькі з гэтага камп\'ютара з токенам доступу ніжэй. Ён працуе толькі на чытанне, калі вы не дазволіце дадаваць транзакцыі.';

  @override
  String get mcpEnable => 'Запусціць MCP-сервер';

  @override
  String get mcpHeadline => 'ШІ-памочнікі (MCP)';

  @override
  String get mcpPort => 'Порт';

  @override
  String get mcpPortInvalid => 'Порт павінен быць лікам ад 1024 да 65535';

  @override
  String get mcpPrivacy =>
      'Тое, што чытае памочнік, перадаецца яго пастаўшчыку. Выключайце сервер, калі не карыстаецеся ім.';

  @override
  String get mcpResetToken => 'Новы токен';

  @override
  String get mcpToken => 'Токен доступу';

  @override
  String get mcpUrl => 'Адрас сервера';

  @override
  String get mcpWrite => 'Дазволіць дадаваць выдаткі, даходы і пераводы';

  @override
  String get mcpWriteHint =>
      'Памочнік можа запісваць новыя транзакцыі; існуючыя ніколі не змяняюцца. Перападключыце памочніка, каб ужыць';

  @override
  String get meaning => 'Сэнс';

  @override
  String get metricsHeadline => 'Метрыкі';

  @override
  String get metricsTooltip => 'Метрыкі';

  @override
  String get milestones => 'Вехі';

  @override
  String get minute => 'Мінута';

  @override
  String get missingContent => 'Файл ня можа быць апрацаваны (альбо адменены)';

  @override
  String get monobankCreateAccount => 'Стварыць рахунак';

  @override
  String get monobankDescription =>
      'Імпарт рэштак і аперацый картак і слоікаў monobank з дапамогай персанальнага токена. monobank дазваляе адзін запыт у хвіліну: імпарт за доўгі перыяд займае некалькі хвілін. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get monobankHeadline => 'monobank Personal API (Украіна)';

  @override
  String get monobankJar => 'Слоік';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Запыт выпісак: $done з $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank дазваляе адзін запыт у хвіліну: наступны праз $value с';
  }

  @override
  String get monobankToken => 'Персанальны токен';

  @override
  String get monobankTokenSteps =>
      'Як атрымаць персанальны токен:\n1. Адкрыйце api.monobank.ua у браўзеры\n2. Адсканіруйце QR-код у дадатку monobank і пацвердзіце доступ\n3. Скапіруйце токен са старонкі\n4. Устаўце яго ніжэй і націсніце «Падлучыцца»\n5. Прывяжыце кожную картку ці слоік да рахунку (або стварыце яго) і імпартуйце';

  @override
  String get monobankTokenTooltip =>
      'Выдаецца на api.monobank.ua пасля сканавання QR-кода ў дадатку monobank; захоўваецца ў зашыфраваным выглядзе';

  @override
  String get monzoApprove =>
      'Пацвердзіце доступ у праграме Monzo, потым зноў націсніце «Падлучыцца»';

  @override
  String get monzoClientId => 'ID кліента';

  @override
  String get monzoClientSecret => 'Сакрэт кліента';

  @override
  String get monzoClientSecretTooltip =>
      'Паказваецца для OAuth-кліента на developers.monzo.com; захоўваецца ў зашыфраваным выглядзе. Пакіньце пустым, каб захаваць бягучы сакрэт';

  @override
  String get monzoCode => 'Адрас старонкі пасля ўваходу';

  @override
  String get monzoCodeTooltip =>
      'Калі Fingrom не адкрыўся аўтаматычна, скапіруйце адрас з браўзера і ўстаўце яго сюды';

  @override
  String get monzoDescription =>
      'Імпарт рэшткаў і аперацый рахункаў Monzo з уласным OAuth-кліентам, зарэгістраваным на developers.monzo.com (толькі для асабістага выкарыстання). Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get monzoExpired =>
      'Тэрмін доступу да Monzo скончыўся: падлучыцеся зноў';

  @override
  String monzoFullHistory(Object value) {
    return 'Поўная гісторыя даступная да $value: выберыце больш ранную дату і імпартуйце зараз. Пазней Monzo дае толькі апошнія 90 дзён';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Вялікабрытанія)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo дае толькі апошнія 90 дзён: аперацыі імпартуюцца з $value';
  }

  @override
  String get monzoIncomplete =>
      'Запоўніце ID кліента, сакрэт кліента і URL перанакіравання';

  @override
  String get monzoRedirect => 'URL перанакіравання';

  @override
  String get monzoRedirectTooltip =>
      'Задайце менавіта гэты адрас для OAuth-кліента; пасля ўваходу Monzo вяртае на яго';

  @override
  String get monzoSteps =>
      'Як падлучыцца:\n1. Увайдзіце на developers.monzo.com з электроннай поштай вашага акаўнта Monzo\n2. Адкрыйце Clients → New OAuth Client, выберыце «Confidential» і задайце URL перанакіравання, паказаны ніжэй\n3. Скапіруйце ID кліента і сакрэт кліента, устаўце іх ніжэй і націсніце «Падлучыцца»\n4. Адкрыйце спасылку з ліста, пацвердзіце доступ у праграме Monzo і зноў націсніце «Падлучыцца»\n5. Імпартуйце адразу: поўная гісторыя даступная толькі 5 хвілін пасля пацвярджэння, пазней — толькі апошнія 90 дзён';

  @override
  String get navigationTooltip => 'Адкрыць галоўнае меню';

  @override
  String netProfit(Object value) {
    return 'Прыбытак: $value';
  }

  @override
  String get noChartData =>
      'Адсутнічаюць (або недастаткова) дадьзеныя для паказу';

  @override
  String get notificationAccessSettings => 'Доступ да апавяшчэньняў';

  @override
  String get notificationAccessSteps =>
      'Як даць доступ:\n1. Націсьніце \"Даць доступ\", каб адкрыць сыстэмныя налады\n2. Дазвольце Fingrom чытаць апавяшчэньні\n3. Калі Android паведамляе пра абмежаваную наладу: адкрыйце зьвесткі пра праграму Fingrom → ⋮ → \"Дазволіць абмежаваныя налады\" і паўтарыце\n4. Вярніцеся ў Fingrom і выберыце праграмы для чытаньня апавяшчэньняў';

  @override
  String get notificationAccounts => 'Ключавыя словы рахункаў';

  @override
  String get notificationAccountsTooltip =>
      'Словы, па якіх у апавяшчэнні пазнаецца рахунак (апошнія лічбы карткі, назва кашалька): увядзіце слова і націсніце Enter, каб дадаць яго. Інакш выкарыстоўваецца рахунак па змаўчанні для праграмы';

  @override
  String get notificationApps => 'Праграмы для чытаньня апавяшчэньняў';

  @override
  String notificationAutoImported(Object value) {
    return 'Дададзена з апавяшчэньняў: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Распазнаныя апавяшчэньні дадаюцца без пацьверджаньня: адразу, калі Fingrom працуе, інакш пры наступным запуску. Нераспазнаныя чакаюць праверкі';

  @override
  String get notificationBalance => 'Ключавыя словы балансу';

  @override
  String get notificationBalanceTooltip =>
      'Словы перад сумай, якую трэба ігнараваць (баланс, ліміт): увядзіце слова і націсніце Enter, каб дадаць яго';

  @override
  String notificationCaptured(Object value) {
    return 'Атрымана апавяшчэньняў: $value';
  }

  @override
  String get notificationClear => 'Ачысьціць атрыманыя';

  @override
  String get notificationCurrencyTooltip =>
      'Сумы без валюты (напрыклад, Спісана 20.00) улічваюцца ў гэтай валюце';

  @override
  String get notificationDefaultAccount => 'Рахунак па змаўчанні';

  @override
  String get notificationDescription =>
      'Стварэньне аперацый з апавяшчэньняў банкаўскіх і плацёжных праграм на гэтай прыладзе. Чытаюцца толькі апавяшчэньні выбраных праграм, і яны захоўваюцца на прыладзе да імпарту. Сума і валюта распазнаюцца аўтаматычна.';

  @override
  String get notificationGrant => 'Даць доступ';

  @override
  String get notificationIncome => 'Ключавыя словы даходу';

  @override
  String get notificationIncomeTooltip =>
      'Словы, якія пазначаюць апавяшчэнне як даход: увядзіце слова і націсніце Enter, каб дадаць яго';

  @override
  String get notificationMerchant => 'Меткі прадаўца';

  @override
  String get notificationMerchantTooltip =>
      'Словы, за якімі ідуць двукроп\'е і прадавец (Месца: Крама): увядзіце слова і націсніце Enter, каб дадаць яго';

  @override
  String get notificationNoApps =>
      'Апавяшчэньняў яшчэ не было: праграмы зьявяцца тут пасьля таго, як дашлюць апавяшчэньне';

  @override
  String get notificationUnparsed => 'Не распазнана';

  @override
  String get notifyHeadline => 'Апрацоўшчык апавяшчэньняў';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Прыярытызм парадку';

  @override
  String get orderUnpin => 'Абагульнены парадак';

  @override
  String get outputFile => 'Прызначэньне для файлу';

  @override
  String get parseFile => 'Апрацаваць файл';

  @override
  String get password => 'Пароль';

  @override
  String get path => 'Імя файла (для захаваньня або загрузкі з)';

  @override
  String get paymentType => 'Інтэрвал аплаты';

  @override
  String get paymentsHeadline => 'Перыядычныя плацяжы';

  @override
  String get pearDisabled => '-- адключаны --';

  @override
  String get pearLoading => 'У працэсе...';

  @override
  String get peerAccept => 'прыняць';

  @override
  String get peerAction => 'Дзеяньне';

  @override
  String get peerClosed => 'спынена';

  @override
  String get peerConnect => 'Падключыць прыладу';

  @override
  String get peerConnectBtn => 'падключыць';

  @override
  String get peerDelete => 'выдаліць';

  @override
  String get peerDevice => 'Падключаныя прылады';

  @override
  String get peerId => 'Ідэнтыфікатар вашай прылады для падлучэньня';

  @override
  String get peerOffline => 'па-за сеткай';

  @override
  String get peerOnline => 'звязаны';

  @override
  String get peerOtherId => 'Ідэнтыфікатар прылады для падлучэньня';

  @override
  String get peerPending => 'у чаканьні';

  @override
  String get peerPing => 'пінг';

  @override
  String get peerSent => 'Дадьзеныя пераданы на падлучаныя прылады';

  @override
  String get peerStatus => 'Статус';

  @override
  String get peerSync => 'Перадача дадьзеных';

  @override
  String pickFile(Object value) {
    return 'Абраць .$value-файл';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Паказаны ў Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Падлучыць банк';

  @override
  String get plaidCountries => 'Краіны';

  @override
  String get plaidCountriesTooltip =>
      'ISO-коды краін вашых банкаў праз коску (напрыклад, US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Імпарт рэшткаў і аперацый банкаў ЗША, Канады, Вялікабрытаніі і Еўропы праз Plaid з уласнымі ключамі з Plaid Dashboard (бясплатны тарыф Trial дазваляе 10 рэальных падлучэнняў да банкаў). Сакрэт застаецца на гэтай прыладзе. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get plaidDisconnected =>
      'Падлучэнне да банка патрабуе вашай увагі (напрыклад, новага ўваходу або аднаўлення згоды): падлучыце банк зноў';

  @override
  String get plaidEnvironment => 'Асяроддзе';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Запоўніце Client ID, сакрэт і краіны';

  @override
  String get plaidLinkOpened =>
      'Увайдзіце ў свой банк на адкрытай старонцы Plaid, потым вярніцеся ў Fingrom';

  @override
  String get plaidLinkPending =>
      'На адкрытай старонцы Plaid яшчэ не падлучаны ніводны банк: завяршыце падлучэнне або зноў націсніце «Падлучыць банк»';

  @override
  String get plaidNoItems =>
      'Ніводны банк яшчэ не падлучаны: націсніце «Падлучыць банк»';

  @override
  String get plaidNotReady =>
      'Plaid яшчэ атрымлівае аперацыі з банка: паспрабуйце зноў праз некалькі хвілін';

  @override
  String get plaidSecret => 'Сакрэт';

  @override
  String get plaidSecretTooltip =>
      'Сакрэт абранага асяроддзя; захоўваецца ў зашыфраваным выглядзе. Пакіньце пустым, каб захаваць бягучы';

  @override
  String get plaidSteps =>
      'Як падлучыць:\n1. Зарэгіструйцеся на dashboard.plaid.com (абярыце «Personal use» для бясплатнага тарыфу Trial)\n2. Скапіруйце Client ID і сакрэт асяроддзя (Developers → Keys)\n3. Запоўніце іх ніжэй разам з краінамі вашых банкаў (sandbox: тэставыя даныя, уваход у банк як «user_good» з паролем «pass_good»)\n4. Націсніце «Падлучыць банк» і ўвайдзіце ў банк на адкрытай старонцы Plaid; вярнуўшыся ў Fingrom, націсніце «Падлучыцца», калі рахункі не паказаны\n5. Абярыце рахунак і катэгорыю бюджэту, потым націсніце «Імпартаваць аперацыі»';

  @override
  String pongStatus(Object uuid) {
    return 'Прыняты запыт з $uuid';
  }

  @override
  String get privatBankAdd => 'Дадаць рахунак';

  @override
  String get privatBankDescription =>
      'Імпарт рэштак і аперацый бізнес-рахункаў (ФАП і кампаній) Приват24 для бізнесу з дапамогай токена Аўтакліента. Асабістыя рахункі API не падтрымлівае. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get privatBankHeadline => 'ПрыватБанк Аўтакліент (Украіна)';

  @override
  String get privatBankIban => 'IBAN рахунку';

  @override
  String get privatBankIbanInvalid => 'Увядзіце ўкраінскі IBAN: UA і 27 лічбаў';

  @override
  String get privatBankIbanTooltip =>
      'API не дае спісу рахункаў: дадайце IBAN рахункаў па адным';

  @override
  String privatBankNotReady(Object value) {
    return 'ПрыватБанк рыхтуе выпіскі (фаза $value): паўтарыце спробу праз некалькі хвілін';
  }

  @override
  String get privatBankRemove => 'Выдаліць рахунак';

  @override
  String get privatBankToken => 'Токен Аўтакліента';

  @override
  String get privatBankTokenSteps =>
      'Як атрымаць токен Аўтакліента:\n1. Увайдзіце ў Приват24 для бізнесу\n2. Адкрыйце «Інтеграція (Автоклієнт)»\n3. Актывуйце яе і скапіруйце токен\n4. Устаўце яго ніжэй і націсніце «Падключыцца»\n5. Дадайце IBAN рахункаў для імпарту';

  @override
  String get privatBankTokenTooltip =>
      'Выдаецца ў Приват24 для бізнесу ў раздзеле «Інтеграція (Автоклієнт)»; захоўваецца ў зашыфраваным выглядзе';

  @override
  String get processIsFinished => 'Скончана!';

  @override
  String progress(Object value) {
    return 'Прагрэс: $value%';
  }

  @override
  String get raiseData => 'Дабаўленьне сумы';

  @override
  String get recoveryHeadline => 'Аднаўленьне';

  @override
  String get recoveryTooltip => 'Акрыяць ад';

  @override
  String get releases => 'Рэлізы';

  @override
  String get reset => 'скінуць';

  @override
  String get returnBack => 'Вярнуцца назад';

  @override
  String get roadmap => 'Мапа развіцьця';

  @override
  String get saveNotification => 'Зьмены захаваны!';

  @override
  String get saveSettingsTooltip => 'Захаваць';

  @override
  String get saveTooltip => 'Захаваць у';

  @override
  String search(Object value) {
    return 'Паказаць па \'$value\' шаблоне';
  }

  @override
  String get searchTooltip => 'Пошук';

  @override
  String get secureBioNotMatch =>
      'Памылка аўтэнтыфікацыі! Паспрабуйце яшчэ раз';

  @override
  String get secureBioPromptReason =>
      'Калі ласка, прайдзіце аўтэнтыфікацыю, каб працягнуць';

  @override
  String get secureBioPromptTitle => 'Біяметрычная аўтэнтыфікацыя';

  @override
  String get secureOtpCode => 'Аднаразовы пароль';

  @override
  String get secureOtpCodeInvalid =>
      'Няправільны! Калі ласка, вазьміце новы код і ўвядзіце яго.';

  @override
  String get secureOtpDeactivated => 'Абарона паролем адключана';

  @override
  String get securePassword => 'Пароль (фраза аднаўленьня)';

  @override
  String get securePasswordEmpty => 'Пароль не можа быць пустым!';

  @override
  String get securePasswordNotMatch => 'Паролі не супадаюць!';

  @override
  String get securePasswordRepeat => 'Паўтарыць пароль';

  @override
  String get securityHeadline => 'Бяспека';

  @override
  String get settingsBaseHeadline => 'Асновы';

  @override
  String get settingsHeadline => 'Налады';

  @override
  String get settingsSaved => 'Налады захаваны!';

  @override
  String get simpleFinDescription =>
      'Імпарт рэшткаў і аперацый банкаў і эмітэнтаў картак ЗША праз SimpleFIN Bridge. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge вярнуў адрас доступу без уліковых даных';

  @override
  String get simpleFinToken => 'Токен наладкі SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Токен наладкі не існуе або ўжо быў выкарыстаны';

  @override
  String get simpleFinTokenInvalid => 'Няправільны токен наладкі SimpleFIN';

  @override
  String get simpleFinTokenTooltip =>
      'Ствараецца ў вашым SimpleFIN Bridge (напрыклад, bridge.simplefin.org) для гэтай праграмы; выкарыстоўваецца толькі адзін раз';

  @override
  String get skipFromTotals => 'Выключыць з агульных вынікаў';

  @override
  String get skipTooltip => 'Прапусьціць крок(і)';

  @override
  String get sortTooltip => 'Сартаваць элементы';

  @override
  String get sortingAmountAsc => 'Сума па ўзрастаньні';

  @override
  String get sortingAmountDesc => 'Сума па змяншэньні';

  @override
  String get sortingCreatedAtAsc => 'Дата стварэньня па ўзрастаньні';

  @override
  String get sortingCreatedAtDesc => 'Дата стварэньня змяншальная';

  @override
  String get sortingTitleAsc => 'Назва па ўзрастаньні';

  @override
  String get sortingTitleDesc => 'Назва змяншальная';

  @override
  String get sortingUpdatedAtAsc => 'Дата абнаўленьня па ўзрастаньні';

  @override
  String get sortingUpdatedAtDesc => 'Дата абнаўленьня змяншальная';

  @override
  String get spent => 'патр.';

  @override
  String get splitCancelTooltip => 'Адмяніць падьзел па месяцы';

  @override
  String get splitHeadline => 'Падзяліць рахунак';

  @override
  String get splitTooltip => 'Вызначыць месячныя ліміты';

  @override
  String get starlingDescription =>
      'Імпарт рэшткаў і аперацый рахункаў Starling Bank з дапамогай персанальнага токена доступу вашага бясплатнага акаўнта распрацоўшчыка. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (Вялікабрытанія)';

  @override
  String get starlingScopes =>
      'У токена не хапае дазволу: стварыце яго з абласцямі доступу \"account:read\", \"balance:read\" і \"transaction:read\"';

  @override
  String get starlingToken => 'Персанальны токен доступу';

  @override
  String get starlingTokenSteps =>
      'Як атрымаць персанальны токен доступу:\n1. Зарэгіструйцеся на developer.starlingbank.com (бясплатна)\n2. Адкрыйце Personal Access, дадайце свой акаўнт Starling і пацвердзіце яго ў праграме Starling\n3. Стварыце токен з абласцямі доступу \"account:read\", \"balance:read\" і \"transaction:read\"\n4. Устаўце яго ніжэй і націсніце «Падлучыцца»';

  @override
  String get starlingTokenTooltip =>
      'Ствараецца на developer.starlingbank.com у раздзеле Personal Access; захоўваецца ў зашыфраваным выглядзе';

  @override
  String get subscription =>
      'Як праект з адкрытым зыходным кодам, падпіска не адкрые аніякіх дадатковых функцый. Аднак гэта паслужыць інвестыцыяй у бесперапынную эвалюцыю і ўдасканаленьне прыкладаньня, а таксама захаваньне яго даступнасьці.';

  @override
  String get subscriptionCoffee => 'Купіць кавы';

  @override
  String get subscriptionDonorbox => 'Падпісацца праз Donorbox';

  @override
  String get subscriptionGithub => 'Падпісацца праз GitHub';

  @override
  String get subscriptionHeadline => 'Спонсарства';

  @override
  String get subscriptionPatreon => 'Падпісацца праз Patreon';

  @override
  String get subscriptionPaypal => 'Купіць кавы (PayPal)';

  @override
  String get subscriptionTooltip => 'Падтрымка (спонсарства)';

  @override
  String get success => 'Атрымалася';

  @override
  String get summary => 'Рэзюмэ';

  @override
  String get symbol => 'Сымбаль';

  @override
  String get syncHeadline => 'Сінхранізацыя прылад';

  @override
  String get systemMode => 'Сістэмны';

  @override
  String get tags => 'Тэгі';

  @override
  String get tagsEmpty => 'Па выбраных тэгах нічога не знойдзена';

  @override
  String get tagsHeadline => 'Пошук па тэгах';

  @override
  String get tagsTooltip =>
      'Націсніце Enter або ўвядзіце коску, каб дадаць тэг';

  @override
  String get tapToOpen => 'Націсьніце, каб адкрыць';

  @override
  String get targetAmount => 'Мэтавая сума';

  @override
  String get tellerAccessToken => 'Токен доступу';

  @override
  String get tellerAccessTokenTooltip =>
      'Паказваецца на старонцы падлучэння пасля прывязкі банка: устаўце яго сюды, калі Fingrom не адкрыўся аўтаматычна';

  @override
  String get tellerAppId => 'ID праграмы';

  @override
  String get tellerAppIdTooltip =>
      'Паказаны ў Teller Dashboard, пачынаецца з \"app_\"';

  @override
  String get tellerCertificate => 'Сертыфікат (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Няправільны сертыфікат: чакаецца PEM-блок \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Выдаецца ў Teller Dashboard (Certificates); захоўваецца ў зашыфраваным выглядзе. Пакіньце пустым, каб захаваць бягучы сертыфікат';

  @override
  String get tellerConnectBank => 'Падлучыць банк';

  @override
  String get tellerConnectPage => 'Старонка падлучэння';

  @override
  String get tellerConnectPageTooltip =>
      'Адкрывае Teller Connect у браўзеры і вяртае токен доступу ў Fingrom';

  @override
  String get tellerDescription =>
      'Імпарт рэшткаў і аперацый банкаў і эмітэнтаў картак ЗША праз Teller з уласнай праграмай, зарэгістраванай на teller.io (бясплатны тарыф дазваляе 100 рэальных падлучэнняў да банкаў). Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get tellerDisconnected =>
      'Падлучэнне да банка патрабуе вашай увагі (напрыклад, новага ўваходу або кода пацвярджэння): падлучыце банк зноў';

  @override
  String get tellerEnvironment => 'Асяроддзе';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Запоўніце ID праграмы; сертыфікат і закрыты ключ патрэбныя для рэальных банкаўскіх даных';

  @override
  String get tellerKey => 'Закрыты ключ (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Няправільны закрыты ключ: чакаецца PEM-блок \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Спампоўваецца разам з сертыфікатам; захоўваецца ў зашыфраваным выглядзе. Пакіньце пустым, каб захаваць бягучы ключ';

  @override
  String get tellerMissingCertificate =>
      'Teller адхіліў запыт без кліенцкага сертыфіката: загрузіце сертыфікат і закрыты ключ або абярыце sandbox';

  @override
  String get tellerSteps =>
      'Як падлучыцца:\n1. Зарэгіструйцеся на teller.io і адкрыйце Teller Dashboard\n2. Скапіруйце ID праграмы, потым стварыце і спампуйце сертыфікат з закрытым ключом (Certificates)\n3. Запоўніце іх ніжэй і абярыце асяроддзе (sandbox: тэставыя даныя, уваход у банк як \"username\" з паролем \"password\")\n4. Націсніце «Падлучыць банк» і ўвайдзіце ў свой банк на адкрытай старонцы\n5. Абярыце рахунак і катэгорыю бюджэту, потым націсніце «Імпартаваць аперацыі»';

  @override
  String get tellerUpload => 'Загрузіць файл';

  @override
  String get termPrivacy => 'Палітыка прыватнасьці';

  @override
  String get termUse => 'Умовы выкарыстаньня';

  @override
  String get title => 'Назва';

  @override
  String get titleAccountTooltip => 'Увядьзіце ідэнтыфікатар рахунка';

  @override
  String get titleBudgetTooltip => 'Увядьзіце назву катэгорыі бюджэту';

  @override
  String get titleGoal => 'Мэта';

  @override
  String get titleGoalTooltip => 'Вызначце апісаньне мэты';

  @override
  String get to => 'да';

  @override
  String get total => 'усяго';

  @override
  String get transactionFile => 'Fingrom файл журнала транзакцый (.log)';

  @override
  String get transferHeadline => 'Перадача';

  @override
  String get transferTooltip => 'Усталюйце звесткі перадачы';

  @override
  String get transfersHeadline => 'Трансферы';

  @override
  String get typeButton => 'Кнопка';

  @override
  String get upDescription =>
      'Імпарт рэшткаў і аперацый расходных і назапашвальных рахункаў Up з дапамогай персанальнага токена доступу. Пераводы паміж звязанымі рахункамі Up (уключаючы Round Ups) імпартуюцца як пераводы. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get upHeadline => 'Up Banking API (Аўстралія)';

  @override
  String get upToken => 'Персанальны токен доступу';

  @override
  String get upTokenSteps =>
      'Як атрымаць персанальны токен доступу:\n1. Адкрыйце праграму Up і перайдзіце ў Data sharing → Personal Access Token (або ўвайдзіце на api.up.com.au)\n2. Стварыце токен і скапіруйце яго (ён пачынаецца з \"up:yeah:\"); новы токен замяняе папярэдні\n3. Устаўце яго ніжэй і націсніце «Падлучыцца»\n4. Звяжыце ўсе рахункі Up (уключаючы назапашвальныя), каб пераводы паміж імі імпартаваліся як пераводы';

  @override
  String get upTokenTooltip =>
      'Ствараецца ў праграме Up або на api.up.com.au; захоўваецца ў зашыфраваным выглядзе. Дзейнічае толькі апошні токен';

  @override
  String get updateAccountTooltip => 'Змяніць рахунак';

  @override
  String get updateBillTooltip => 'Змяніць чэк';

  @override
  String get updateBudgetTooltip => 'Змяніць катэгорыю бюджэту';

  @override
  String get updateGoalTooltip => 'Змяніць мэту';

  @override
  String get updatePaymentTooltip => 'Абнавіць аплату';

  @override
  String get username => 'Карыстальнік (уліковы запіс)';

  @override
  String get uuid => 'Унікальны ідэнтыфікатар транзакцыі';

  @override
  String get validTillDate => 'Дьзейнічае да';

  @override
  String get webDav =>
      'Вэб-размеркаванае стварэньне і кіраваньне версіямі (WebDav)';

  @override
  String get wiseDescription =>
      'Імпарт рэшткаў і аперацый шматвалютных рахункаў Wise з дапамогай персанальнага API-токена. Канвертацыі паміж звязанымі балансамі імпартуюцца як пераводы. Доступ толькі для чытання: плацяжы не выконваюцца.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => 'Для токена няма даступных профіляў Wise';

  @override
  String get wiseProfile => 'Профіль';

  @override
  String get wiseScaRequired =>
      'Wise патрабуе строгай аўтэнтыфікацыі кліента: адкрыйце выпіску гэтага балансу ў праграме Wise і паўтарыце спробу';

  @override
  String get wiseToken => 'Персанальны API-токен';

  @override
  String get wiseTokenSteps =>
      'Як атрымаць персанальны API-токен:\n1. Увайдзіце на wise.com у браўзеры (у мабільнай праграме токены не ствараюцца)\n2. Адкрыйце Налады → Інтэграцыі і інструменты → API-токены\n3. Націсніце «Дадаць токен», задайце назву (напрыклад, Fingrom) і выберыце доступ «Толькі чытанне»\n4. Пацвердзіце двухэтапнай праверкай і скапіруйце токен\n5. Устаўце яго ніжэй і націсніце «Падлучыцца»';

  @override
  String get wiseTokenTooltip =>
      'Ствараецца ў Wise у раздзеле Налады → API-токены (толькі для чытання, калі даступна); захоўваецца ў зашыфраваным выглядзе';

  @override
  String get zoomState => 'Павялічыць / паменьшыць';
}

/// The translations for Belarusian, as used in European Union (`be_EU`).
class AppLocalizationsBeEu extends AppLocalizationsBe {
  AppLocalizationsBeEu() : super('be_EU');

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Ab Dadatku';

  @override
  String get account => 'Rachunak';

  @override
  String get accountFrom => 'Z Rachunku';

  @override
  String get accountHeadline => 'Rachunki';

  @override
  String get accountTo => 'Da Rachunka';

  @override
  String get accountTooltip => 'Adkryć Rachunki';

  @override
  String get accountType => 'Typ Rachunku';

  @override
  String get accountTypeTooltip => 'Vybiarycie Typ Rachunku';

  @override
  String get activate => 'Aktyvavać';

  @override
  String get actualData => 'Histaryčnyja Dad́zienyja';

  @override
  String get addAccountTooltip => 'Dadać Rachunak';

  @override
  String get addBudgetTooltip => 'Dadać Katehoryju Biudžetu';

  @override
  String get addGoalTooltip => 'Dadać Novuju Metu';

  @override
  String get addMainTooltip => 'Dadać Ček , Prybytak abo Pieravod';

  @override
  String afterNDays(Object value) {
    return 'praz $value dzion';
  }

  @override
  String get akahuAppToken => 'Tokien App ID';

  @override
  String get akahuDescription =>
      'Impart reštkaŭ i aperacyj bankaŭ Novaj Zielandyi, padłučanych da Akahu, z dapamohaj ułasnaj biaspłatnaj persanaĺnaj prahramy. Akahu abnaŭlaje danyja z bankaŭ pa ŭłasnym raskładzie (štodnia), tamu apošnija aperacyi mohuć zjavicca paźniej. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Novaja Zielandyja)';

  @override
  String get akahuInactive =>
      'Akahu straciŭ dostup da hetaha rachunku: padłučycie jaho znoŭ na my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Zapoŭnicie tokien App ID i tokien dostupu karystaĺnika';

  @override
  String get akahuRefresh => 'Abnavić danyja';

  @override
  String get akahuRefreshed =>
      'Akahu atrymaŭ zapyt na atrymańnie novych danych z bankaŭ: paŭtarycie impart praz niekaĺki chvilin (nie čaściej za raz na hadzinu)';

  @override
  String get akahuSteps =>
      'Jak atrymać tokieny:\n1. Zarehistrujciesia na my.akahu.nz i padłučycie svaje banki\n2. Adkryjcie staronku «Developers», prymicie ŭmovy dla raspracoŭščykaŭ i naładźcie šmatfaktarnuju aŭtentyfikacyju\n3. Skapirujcie tokien App ID i tokien dostupu karystaĺnika\n4. Ustaŭcie ich nižej i naciśnicie «Padłučycca»';

  @override
  String get akahuTokenTooltip =>
      'Pakazvajecca na staroncy «Developers» na my.akahu.nz; zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get akahuUserToken => 'Tokien dostupu karystaĺnika';

  @override
  String get amountFrom => 'Suma ad';

  @override
  String get amountTo => 'Suma da';

  @override
  String appBuild(Object build) {
    return 'Zborka: $build';
  }

  @override
  String get appInitHeadline => 'Inicyjalizacyja Prajektu';

  @override
  String get appStartHeadline => 'Pačatkovaja Nalada';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Viersija: $version';
  }

  @override
  String get automationHeadline => 'Aŭtamatyzacyja';

  @override
  String get automationTypeDays => 'praz niekaĺki dzion';

  @override
  String get backTooltip => 'Paviarnucca';

  @override
  String get balance => 'Faktyčny Balans';

  @override
  String get balanceDate => 'Data Adnaŭlieńnia Balansu';

  @override
  String get balanceDateTooltip =>
      'Vyliki i Prybytki da hetaj daty nie paŭplyvajuć na balans';

  @override
  String get balanceTooltip => 'Ustaliavać Balans';

  @override
  String get bankAccount => 'Bankaŭski Rachunak';

  @override
  String get bill => 'Ček';

  @override
  String get billHeadline => 'Čeki';

  @override
  String get billSetTooltip => 'Ustaliavać Sumu';

  @override
  String billSum(Object value) {
    return 'Čeki: $value';
  }

  @override
  String get billTooltip => 'Adkrytyć Čeki';

  @override
  String get billTypeTooltip => '[Typ] Ček, Prybytak abo Pieravod';

  @override
  String get brightnessTheme => 'Typ Jarkasci';

  @override
  String get btnAdd => 'Dadać';

  @override
  String get btnCancel => 'Admianić';

  @override
  String get btnConfirm => 'Paćvierd́zić';

  @override
  String get btnMore => 'Boĺš';

  @override
  String get budget => 'Katehoryja Biudžetu';

  @override
  String get budgetHeadline => 'Biudžety';

  @override
  String get budgetLimit => 'Limit u Miesiac';

  @override
  String get budgetLimitHeadline => 'Karekciroŭki Abmiežavańniaŭ';

  @override
  String get budgetPositive => 'Biudžet, Apracoŭščyk zvodki';

  @override
  String get budgetPositiveOff => 'Ihnaravać admoŭnyja značeńni';

  @override
  String get budgetPositiveOn => 'Ukliučyć admoŭnyja značeńni';

  @override
  String get budgetRelativeLimit => 'Adnosny Kaeficyjent u Miesiac';

  @override
  String get budgetTooltip => 'Adkryć Typy Biudžetu';

  @override
  String get budgetType => 'Interval Biudžetavańnia';

  @override
  String get budgetTypeAsIs => 'Nieabmiežavany';

  @override
  String get budgetTypeFixed => 'Fiksavany';

  @override
  String get budgetTypeMonth => 'štomiesiac';

  @override
  String get budgetTypeRelative => 'Adnosny';

  @override
  String get budgetTypeWeek => 'štotydzień';

  @override
  String get budgetTypeYear => 'štohod';

  @override
  String get cash => 'Najaŭnyja Hrošy';

  @override
  String get chartBarRace => 'Histahrama pa Katehoryjach';

  @override
  String get chartFlow =>
      'Dyjahrama patokaŭ: dachody i vydatki pa katehoryjach';

  @override
  String get chartFlowCarried => 'Pieraniesiena';

  @override
  String get chartFlowDeficit => 'Pieravydatak';

  @override
  String get chartFlowOther => 'Inšaje';

  @override
  String get chartFlowUnspent => 'Nie vydatkavana';

  @override
  String get chartForecast => 'Dyjahrama Prahnozu';

  @override
  String get chartOHLC => 'Dyjahrama Padsviečnikaŭ (OHLC)';

  @override
  String get chartYtdExpense => 'Vydatki z Pačatku Hoda';

  @override
  String get clear => 'Vydalić Značeńnie';

  @override
  String get closeTooltip => 'Začynić';

  @override
  String get closedAt => 'Skončana da Daty';

  @override
  String get cmpChart => 'Dyjahramy';

  @override
  String get cmpRecent => 'Niadaŭnija Eliemienty';

  @override
  String get cmpRecentCount => 'Pamier Spisu';

  @override
  String get coAuthor => 'aŭtar';

  @override
  String get coConsult => 'daradca';

  @override
  String get coDeveloper => 'raspracoŭščyk';

  @override
  String get coNew => 'Dalučycca';

  @override
  String get coPromoter => 'pramoŭter';

  @override
  String get coTranslator => 'pierakladnik';

  @override
  String get coef => 'kaef.';

  @override
  String get collapse => 'Zharnuć (Razharnuć) Razd́ziel';

  @override
  String get color => 'Kolier';

  @override
  String get colorApp => 'Zvyčajnaja';

  @override
  String get colorBackground => 'Fon';

  @override
  String get colorDark => 'Ciomny';

  @override
  String get colorInversePrimary => 'Advarotny da Asnoŭnaha';

  @override
  String get colorInverseSurface => 'Advarotnaja Pavierchnia';

  @override
  String get colorLight => 'Svietly';

  @override
  String get colorOnInverseSurface => 'Na Advarotnaj Pavierchni';

  @override
  String get colorOnSecondary => 'Na Druhasnym';

  @override
  String get colorOnSecondaryContainer => 'Na Kantejniery';

  @override
  String get colorPrimary => 'Asnoŭny';

  @override
  String get colorRestore => 'Skinuć Palitru';

  @override
  String get colorSecondary => 'Druhasny';

  @override
  String get colorSystem => 'Sistemnaja';

  @override
  String get colorTheme => 'Palitra';

  @override
  String get colorTooltip => 'Abrać Kolier';

  @override
  String get colorType => 'Kaliarovy Typ';

  @override
  String get colorUser => 'Asabistaja';

  @override
  String columnMap(Object value) {
    return 'Adliustravańnie dlia Slupka \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Abrać Kaliarovy Typ';
  }

  @override
  String get completeGoalTooltip => 'Zkončyć Metu';

  @override
  String get confirmHeader => 'Paćvierd́zić Dziejańnie';

  @override
  String get confirmTooltip => 'Vy ŭpeŭnieny? Heta dziejańnie nieĺha admianić.';

  @override
  String get contributors => 'Ud́zieĺniki';

  @override
  String get conversion => 'Kanviersija';

  @override
  String conversionMessage(Object currency) {
    return 'Uziata ŭ $currency';
  }

  @override
  String get copiedToClipboard => 'Skapiravana ŭ bufier abmienu';

  @override
  String get createAccountHeader => 'Stvaryć Rachunak';

  @override
  String get createAccountTooltip => 'Stvaryć Rachunak';

  @override
  String get createBillHeader => 'Dadać Tranzakcyju';

  @override
  String get createBillTooltip => 'Dadać Ček';

  @override
  String get createBudgetHeader => 'Novaja Katehoryja Biudžetu';

  @override
  String get createBudgetTooltip => 'Stvaryć Katehoryju Biudžetu';

  @override
  String get createGoalHeader => 'Zadać Metu';

  @override
  String get createGoalTooltip => 'Zadać Metu';

  @override
  String get createIncomeTooltip => 'Dadać Prybytak';

  @override
  String get createPaymentTooltip => 'Dadać novy Placiež';

  @override
  String get createTransferTooltip => 'Dadać Pieravod';

  @override
  String get credit => 'Kredyt';

  @override
  String get creditCard => 'Kredytnaja Kartka';

  @override
  String get currency => 'Valiuta';

  @override
  String get currencyAddHeadline => 'Abmien Valiuty';

  @override
  String get currencyAddTooltip => 'Dadać kurs abmienu valiuty';

  @override
  String get currencyDefault => 'Biezumoŭnaja Valiuta';

  @override
  String get currencyDistribution => 'Razmierkavańnie';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Abmien Valiuty: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Valiuty';

  @override
  String currencyIn(Object value) {
    return 'U $value';
  }

  @override
  String get currencyShort => 'Val.';

  @override
  String get currencyTooltip => 'Typ Valiuty (Kod)';

  @override
  String get currencyUpdateTooltip => 'Abnavić Kurs Valiut';

  @override
  String get currentDate => 'Pakazaĺnik Aktuaĺnaj Daty';

  @override
  String get customAddTooltip => 'Dadać Vidžet';

  @override
  String get customDeleteTooltip => 'Vydalić Naladžvańnie';

  @override
  String get customSaveTooltip => 'Zachavać Naladžvańnie';

  @override
  String get customizeTooltip => 'Nalad́zić Staronku';

  @override
  String get darkMode => 'Ciomny';

  @override
  String get dateFormat => 'Farmat Daty';

  @override
  String get dateRange => 'Dyjapazon dat';

  @override
  String get dateTooltip => 'Abiarycie Datu';

  @override
  String get dayMonday => 'Paniadzielak';

  @override
  String get daySaturday => 'Subota';

  @override
  String get dayStartOfMonth => 'Pačatak Miesiaca';

  @override
  String get dayStartOfWeek => 'Pačatak Tydnia';

  @override
  String get daySunday => 'Niadzielia';

  @override
  String get deactivateAction => 'Adkliučyć abaronu paroliem';

  @override
  String get debitCard => 'Debietavaja Kartka';

  @override
  String def(Object value) {
    return 'Biezumoŭnaje Značeńnie dlia \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Deaktyvavać Rachunak';

  @override
  String get deleteBillTooltip => 'Vydalić Ček';

  @override
  String get deleteBudgetTooltip => 'Deaktyvavać Katehoryju Biudžetu';

  @override
  String get deleteGoalTooltip => 'Vydalić metu';

  @override
  String get deleteInvoiceTooltip => 'Vydalić Prybytak';

  @override
  String get deletePaymentTooltip => 'Vydalić Aplatu';

  @override
  String get deleteTooltip => 'Vydalić';

  @override
  String get deleteTransferTooltip => 'Vydalić Pieravod';

  @override
  String get deposit => 'Depazit';

  @override
  String get description => 'Apisańnie';

  @override
  String get descriptionTooltip => 'Vyznačyć Detali Vydatka';

  @override
  String get design => 'Režym Dyzajnu (u zaliežnaści ad Kuĺtury)';

  @override
  String get designAsiaGeneral => 'Azija Ahuĺna';

  @override
  String get designGermany => 'Niamieččyna';

  @override
  String get designGlobal => 'Hlabaĺny';

  @override
  String get designRtlGeneral => 'Napisańnie Sprava Nalieva';

  @override
  String get details => 'Detali';

  @override
  String get detailsTooltip => '****2345 - apošnija 4 ličby numara';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'hadzina ŭ am/pm (0~11)';

  @override
  String get dtDay => 'd\'zen\' u mesyatsy';

  @override
  String get dtEscape => 'abmiežavańnie dlia tekstu';

  @override
  String get dtHalfHour => 'hadzina ŭ am/pm (1~12)';

  @override
  String get dtHour => 'had́zin u dni (0~23)';

  @override
  String get dtMinute => 'chvilina u had́zinie';

  @override
  String get dtMonth => 'miesiac u hod́zie';

  @override
  String get dtNamedDay => 'd́zień tydnia';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'ad́zinkavaja ryska';

  @override
  String get dtSecond => 'sekund u chvilinu';

  @override
  String get dtYear => 'hod';

  @override
  String get editAccountHeader => 'Abnavić Rachunak';

  @override
  String get editAccountTooltip => 'Redahavać Rachunak';

  @override
  String get editBillHeader => 'Abnavić Ček';

  @override
  String get editBillTooltip => 'Redahavać Ček';

  @override
  String get editBudgetHeader => 'Abnavić Katehoryju Biudžetu';

  @override
  String get editBudgetTooltip => 'Redahavać Katehoryju Biudžetu';

  @override
  String get editGoalHeader => 'Abnavić Metu';

  @override
  String get editGoalTooltip => 'Redahavać Metu';

  @override
  String get editInvoiceTooltip => 'Redahavać Prybytak';

  @override
  String get editPaymentTooltip => 'Redahavać Aplatu';

  @override
  String get editTooltip => 'Redahavać';

  @override
  String get editTransferTooltip => 'Redahavać Pieravod';

  @override
  String get enableBankingAppId => 'ID prahramy';

  @override
  String get enableBankingBank => 'Bank';

  @override
  String get enableBankingCode => 'Adras staronki paslia aŭtaryzacyi';

  @override
  String get enableBankingCodeTooltip =>
      'Pacvierdzicie dostup u banku, potym skapirujcie adras z braŭziera i ŭstaŭcie jaho siudy';

  @override
  String get enableBankingCountry => 'Kraina (kod ISO, napryklad FI)';

  @override
  String get enableBankingDescription =>
      'Impart reštkaŭ i aperacyj jeŭrapiejskich bankaŭ praz Enable Banking API (PSD2) z vašaj ułasnaj prahramaj, zarehistravanaj na enablebanking.com. Dostup toĺki dlia čytannia: płaciažy nie vykonvajucca.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Zapoŭnicie ID prahramy, zakryty kluč, URL pieranakiravannia i krainu';

  @override
  String get enableBankingKey => 'Zakryty kluč (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Niapraviĺny zakryty kluč: čakajecca PEM-błok \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Niapraviĺny zakryty kluč: čakajecca kluč RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Stvarajecca razam z prahramaj u Enable Banking Control Panel; zachoŭvajecca ŭ zašyfravanym vyhladzie. Pakińcie pustym, kab zachavać biahučy kluč';

  @override
  String get enableBankingLoadBanks => 'Zahruzić banki';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking nie viarnuŭ staronku aŭtaryzacyi';

  @override
  String get enableBankingNoCode => 'U adrasie nie znojdzieny kod aŭtaryzacyi';

  @override
  String get enableBankingRedirect => 'URL pieranakiravannia';

  @override
  String get enableBankingRedirectTooltip =>
      'Zarehistravany dlia prahramy; paslia aŭtaryzacyi bank viartaje na jaho';

  @override
  String get enableBankingStateMismatch =>
      'Adras naliežyć da inšaj aŭtaryzacyi, padłučycieśsia znoŭ';

  @override
  String get encryptionMode => 'Šyfravańnie Dad́zienych';

  @override
  String error(Object value) {
    return 'Pamylka: $value';
  }

  @override
  String get errorExpired => 'Termin d́ziejańnia Karty skončyŭsia';

  @override
  String get errorNegative =>
      'Nia moža być admoŭnym! Kali laska, vypraŭcie pamylku';

  @override
  String get example => 'Pryklad';

  @override
  String get expand => 'Razharnuć Razd́ziel';

  @override
  String get expense => 'Suma Vydatkaŭ';

  @override
  String get expenseDateTime => 'Vystaŭlieny';

  @override
  String get expenseHeadline => 'Vydatak';

  @override
  String get expenseTransfer => 'Suma Pieravodu';

  @override
  String exportFile(Object value) {
    return 'Ekspartavać jak .$value-fajl';
  }

  @override
  String get exportFileHint =>
      'Vydatki i dachody zachoŭvajucca ŭ tablicu, pa arkušy na kožny miesiac';

  @override
  String get exportToFile => 'Ekspart u fajl';

  @override
  String get failData => 'Suma vyliku';

  @override
  String get finTsApproved => 'Pacvierdžana ŭ bankaŭskaj prahramie';

  @override
  String get finTsBankCode => 'Kod banka (BLZ)';

  @override
  String get finTsCustomerId =>
      'ID klijenta (kali adroznivajecca ad ID karystaĺnika)';

  @override
  String get finTsDescription =>
      'Impart reštkaŭ i aperacyj z bankaŭ, jakija padtrymlivajuć FinTS 4.1 (PIN/TAN). Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Zapoŭnicie URL sierviera, kod banka, ID karystaĺnika i rehistracyjny numar praduktu';

  @override
  String finTsLoginChanged(Object value) {
    return 'Bank zmianiŭ danyja dla ŭvachodu, abnavicie ID karystaĺnika abo ID klijenta: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Bank adchiliŭ papiaredni ŭvachod: $value. Paŭtaryć z uviedzienym PIN?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Vykarystoŭvajecca toĺki ŭ hetym sieansie i nikoli nie zachoŭvajecca';

  @override
  String get finTsProductId => 'Rehistracyjny numar praduktu';

  @override
  String get finTsProductIdTooltip =>
      'Vydajecca Deutsche Kreditwirtschaft raspracoŭščyku prahramy';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Pacviardžennie aperacyi (TAN)';

  @override
  String get finTsTanMedium => 'Abiarycie nośbit TAN';

  @override
  String get finTsTanMethod => 'Abiarycie sposab TAN';

  @override
  String get finTsUrl => 'URL sierviera FinTS banka';

  @override
  String get finTsUserId => 'ID karystaĺnika (łahin)';

  @override
  String get finTsVersion => 'Viersija pratakoła';

  @override
  String get finTsWebUnsupported =>
      'Siervery bankaŭ nie dazvalajuć dostup z braŭziera. Vykarystoŭvajcie nastoĺnuju abo mabiĺnuju prahramu.';

  @override
  String get flowTypeInvoice => 'Prybytak';

  @override
  String get flowTypeTooltip => 'Typ sumy: Ček, Prybytak';

  @override
  String get forecastData => 'Prahnoz';

  @override
  String get from => 'ad';

  @override
  String get goNextTooltip => 'Pierajści daliej';

  @override
  String get goalHeadline => 'Mety';

  @override
  String goalProfit(Object value) {
    return 'Čakańnie: $value';
  }

  @override
  String get goalProfitTooltip => 'Prybytak suprać Mety';

  @override
  String get goalTooltip => 'Adkryć Mety';

  @override
  String get hasEncrypted => 'Paslia ŭstanoŭki nieĺha zmianić';

  @override
  String get helpTooltip => '[Daviedka] Pakazać Apisańnie Staronki';

  @override
  String get homeHeadline => 'Haloŭnaja';

  @override
  String get homeTooltip => 'Viarnucca da Haloŭnaj Staronki';

  @override
  String get hour => 'Godzina';

  @override
  String get icon => 'Značok';

  @override
  String get iconTooltip => 'Abiarycie Značok';

  @override
  String get ignoreTooltip => 'Ihnaravać';

  @override
  String get importAppHint =>
      'Ekspartujcie tranzakcyi ŭ CSV-fajl u inšaj prahramie, zatym abiarycie fajl tut';

  @override
  String get importFileHint =>
      'Abiarycie fajl z tranzakcyjami ci bankaŭskuju vypisku, zatym supastaŭcie jaho slupki';

  @override
  String importFormatMismatch(Object value) {
    return 'Fajl nie padobny na ekspart z $value';
  }

  @override
  String get importFromApp => 'Impart z inšaj prahramy';

  @override
  String get importFromFile => 'Impart z fajla';

  @override
  String get importHeadline => 'Impart / Ekspart';

  @override
  String importNotImported(Object value) {
    return 'Nie impartavana (pierakidy, zaplanavanyja ci pustyja): $value';
  }

  @override
  String get income => 'Suma Prybytku';

  @override
  String get incomeHeadline => 'Dachod';

  @override
  String get incomeHealth => 'Radar Zdaroŭja Dachodaŭ';

  @override
  String get incomeTooltip => 'Ustaliujcie Zviestki ab Dachodach';

  @override
  String get integrationAccessDenied =>
      'Dostup adklikany abo ŭlikovyja danyja niapraviĺnyja';

  @override
  String get integrationConnect => 'Padłučycca';

  @override
  String get integrationDateFrom => 'Impartavać aperacyi z';

  @override
  String get integrationDefaultBudgetCategory =>
      'Katehoryja biudžetu pa zmaŭčanni';

  @override
  String get integrationDisconnect => 'Adłučycca';

  @override
  String get integrationForget => 'Zabyć dostup';

  @override
  String get integrationHeadline => 'Intehracyi';

  @override
  String integrationHttpError(Object value) {
    return 'Servis adkazaŭ pamyłkaj (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Dazvolieny toĺki abaronienyja adrasy (HTTPS)';

  @override
  String get integrationImport => 'Impartavać aperacyi';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Impartavana: $added, prapuščana jak najaŭnyja: $skipped, u apracoŭcy (nie impartavany): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Niapraviĺnaja suma: $value';
  }

  @override
  String get integrationNoAccounts => 'Bank nie pieradaŭ nivodnaha rachunku';

  @override
  String get integrationPaymentRequired => 'Servis patrabuje apłaty dostupu';

  @override
  String get integrationSelectTarget =>
      'Abiarycie rachunak i katehoryju biudžetu dla impartu';

  @override
  String integrationServiceError(Object value) {
    return 'Paviedamliennie servisu: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'Niečakany adkaz servisu';

  @override
  String get investecApiKey => 'API-kluč';

  @override
  String get investecClientId => 'ID klijenta';

  @override
  String get investecCredentialsTooltip =>
      'Stvarajecca ŭ Investec Online u raździele Investec Developer → API keys; zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get investecDescription =>
      'Impart reštkaŭ i aperacyj rachunkaŭ Investec Private Banking (Paŭdniovaja Afryka) praz Programmable Banking API z ułasnymi API-klučami. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (Paŭdniovaja Afryka)';

  @override
  String get investecIncomplete => 'Zapoŭnicie ID klijenta, sakret i API-kluč';

  @override
  String get investecSandbox => 'Sandbox (testavyja danyja)';

  @override
  String get investecSecret => 'Sakret';

  @override
  String get investecSteps =>
      'Jak atrymać API-klučy:\n1. Uvajdzicie ŭ Investec Online i zarehistrujciesia ŭ Investec Developer (Programmable Banking)\n2. Adkryjcie API keys i stvarycie kluč z dostupam da rachunkaŭ i aperacyj\n3. Paćvierdzicie jaho dvuchetapnaj pravierkaj i skapirujcie ID klijenta, sakret i API-kluč\n4. Ustaŭcie ich nižej i naciśnicie «Padłučycca»';

  @override
  String get invoiceHeadline => 'Faktury';

  @override
  String invoiceSum(Object value) {
    return 'Faktury: $value';
  }

  @override
  String get isCleaned => 'Vydalić isnujučyja danyja';

  @override
  String get isCreated => 'Užo stvorana, vykonvajcie nastupnyja kroki!';

  @override
  String get isEncrypted => 'Fajl Zašyfravany (Biezumoŭna)';

  @override
  String get isRequired => 'abaviazkovy';

  @override
  String get language => 'Mova';

  @override
  String get left => 'zast.';

  @override
  String get lightMode => 'Svietly';

  @override
  String get link => 'Pakazaĺnik Infarmacyjnaha Resursu (URL)';

  @override
  String get managerHeadline => 'Menedžar';

  @override
  String get mcpCopyCommand => 'Skapijavać kamandu dlia Claude Code';

  @override
  String get mcpCopyConfig => 'Skapijavać kanfihuracyju JSON';

  @override
  String get mcpDescription =>
      'Dazvoĺcie ŠI-pamočnikam, takim jak Claude, čytać vašyja rachunki, biudžety, mety i tranzakcyi praz Model Context Protocol. Server pracuje ŭnutry hetaj prahramy i prymaje zlučenni tolki z hetaha kampjutara z tokienam dostupu nižej. Jon pracuje tolki na čytannie, kali vy nie dazvolicie dadavać tranzakcyi.';

  @override
  String get mcpEnable => 'Zapuscić MCP-server';

  @override
  String get mcpHeadline => 'ŠI-pamočniki (MCP)';

  @override
  String get mcpPort => 'Port';

  @override
  String get mcpPortInvalid => 'Port pavinien być likam ad 1024 da 65535';

  @override
  String get mcpPrivacy =>
      'Toje, što čytaje pamočnik, pieradajecca jaho pastaŭščyku. Vykliučajcie server, kali nie karystajeciesia im.';

  @override
  String get mcpResetToken => 'Novy tokien';

  @override
  String get mcpToken => 'Tokien dostupu';

  @override
  String get mcpUrl => 'Adras servera';

  @override
  String get mcpWrite => 'Dazvolić dadavać vydatki, dachody i pieravody';

  @override
  String get mcpWriteHint =>
      'Pamočnik moža zapisvać novyja tranzakcyi; isnujučyja nikoli nie zmianiajucca. Pierapadkliučycie pamočnika, kab užyć';

  @override
  String get meaning => 'Sens';

  @override
  String get metricsHeadline => 'Mietryki';

  @override
  String get metricsTooltip => 'Mietryki';

  @override
  String get milestones => 'Viechi';

  @override
  String get minute => 'Minuta';

  @override
  String get missingContent => 'Fajl nia moža być apracavany (aĺbo admienieny)';

  @override
  String get monobankCreateAccount => 'Stvaryć rachunak';

  @override
  String get monobankDescription =>
      'Impart reštak i aperacyj kartak i słoikaŭ monobank z dapamohaj piersanaĺnaha tokiena. monobank dazvalaje adzin zapyt u chvilinu: impart za doŭhi pieryjad zajmaje niekaĺki chvilin. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get monobankHeadline => 'monobank Personal API (Ukraina)';

  @override
  String get monobankJar => 'Słoik';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Zapyt vypisak: $done z $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank dazvalaje adzin zapyt u chvilinu: nastupny praz $value s';
  }

  @override
  String get monobankToken => 'Piersanaĺny tokien';

  @override
  String get monobankTokenSteps =>
      'Jak atrymać piersanaĺny tokien:\n1. Adkryjcie api.monobank.ua ŭ braŭzery\n2. Adskanirujcie QR-kod u dadatku monobank i pacvierdzicie dostup\n3. Skapirujcie tokien sa staronki\n4. Ustaŭcie jaho nižej i naciśnicie «Padłučycca»\n5. Pryviažycie kožnuju kartku ci słoik da rachunku (abo stvarycie jaho) i impartujcie';

  @override
  String get monobankTokenTooltip =>
      'Vydajecca na api.monobank.ua paślia skanavannia QR-koda ŭ dadatku monobank; zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get monzoApprove =>
      'Paćvierdzicie dostup u prahramie Monzo, potym znoŭ naciśnicie «Padłučycca»';

  @override
  String get monzoClientId => 'ID klijenta';

  @override
  String get monzoClientSecret => 'Sakret klijenta';

  @override
  String get monzoClientSecretTooltip =>
      'Pakazvajecca dla OAuth-klijenta na developers.monzo.com; zachoŭvajecca ŭ zašyfravanym vyhladzie. Pakińcie pustym, kab zachavać biahučy sakret';

  @override
  String get monzoCode => 'Adras staronki paslia ŭvachodu';

  @override
  String get monzoCodeTooltip =>
      'Kali Fingrom nie adkryŭsia aŭtamatyčna, skapirujcie adras z braŭziera i ŭstaŭcie jaho siudy';

  @override
  String get monzoDescription =>
      'Impart reštkaŭ i aperacyj rachunkaŭ Monzo z ułasnym OAuth-klijentam, zarehistravanym na developers.monzo.com (toĺki dla asabistaha vykarystannia). Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get monzoExpired =>
      'Termin dostupu da Monzo skončyŭsia: padłučycieśsia znoŭ';

  @override
  String monzoFullHistory(Object value) {
    return 'Poŭnaja historyja dastupnaja da $value: vybierycie bolš rannuju datu i impartujcie zaraz. Paźniej Monzo daje toĺki apošnija 90 dzion';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Vialikabrytanija)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo daje toĺki apošnija 90 dzion: aperacyi impartujucca z $value';
  }

  @override
  String get monzoIncomplete =>
      'Zapoŭnicie ID klijenta, sakret klijenta i URL pieranakiravannia';

  @override
  String get monzoRedirect => 'URL pieranakiravannia';

  @override
  String get monzoRedirectTooltip =>
      'Zadajcie mienavita hety adras dla OAuth-klijenta; paslia ŭvachodu Monzo viartaje na jaho';

  @override
  String get monzoSteps =>
      'Jak padłučycca:\n1. Uvajdzicie na developers.monzo.com z elektronnaj poštaj vašaha akaŭnta Monzo\n2. Adkryjcie Clients → New OAuth Client, vybierycie «Confidential» i zadajcie URL pieranakiravannia, pakazany nižej\n3. Skapirujcie ID klijenta i sakret klijenta, ustaŭcie ich nižej i naciśnicie «Padłučycca»\n4. Adkryjcie spasyłku z lista, paćvierdzicie dostup u prahramie Monzo i znoŭ naciśnicie «Padłučycca»\n5. Impartujcie adrazu: poŭnaja historyja dastupnaja toĺki 5 chvilin paslia paćvierdžańnia, paźniej — toĺki apošnija 90 dzion';

  @override
  String get navigationTooltip => 'Adkryć haloŭnaje mieniu';

  @override
  String netProfit(Object value) {
    return 'Prybytak: $value';
  }

  @override
  String get noChartData =>
      'Adsutničajuć (abo niedastatkova) dad́zienyja dlia pakazu';

  @override
  String get notificationAccessSettings => 'Dostup da apaviaščeńniaŭ';

  @override
  String get notificationAccessSteps =>
      'Jak dać dostup:\n1. Nacišnicie \"Dać dostup\", kab adkryć systemnyja nalady\n2. Dazvoĺcie Fingrom čytać apaviaščeńni\n3. Kali Android paviedamliaje pra abmiežavanuju naladu: adkryjcie źviestki pra prahramu Fingrom → ⋮ → \"Dazvolić abmiežavanyja nalady\" i paŭtarycie\n4. Viarniciesia ŭ Fingrom i vybierycie prahramy dlia čytańnia apaviaščeńniaŭ';

  @override
  String get notificationAccounts => 'Klučavyja słovy rachunkaŭ';

  @override
  String get notificationAccountsTooltip =>
      'Słovy, pa jakich u apaviaščenni paznajecca rachunak (apošnija ličby kartki, nazva kašalka): uviadzicie słova i naciśnicie Enter, kab dadać jaho. Inakš vykarystoŭvajecca rachunak pa zmaŭčanni dla prahramy';

  @override
  String get notificationApps => 'Prahramy dlia čytańnia apaviaščeńniaŭ';

  @override
  String notificationAutoImported(Object value) {
    return 'Dadadziena z apaviaščeńniaŭ: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Raspaznanyja apaviaščeńni dadajucca biez paćvierdžańnia: adrazu, kali Fingrom pracuje, inakš pry nastupnym zapusku. Nieraspaznanyja čakajuć pravierki';

  @override
  String get notificationBalance => 'Klučavyja słovy balansu';

  @override
  String get notificationBalanceTooltip =>
      'Słovy pierad sumaj, jakuju treba ihnaravać (balans, limit): uviadzicie słova i naciśnicie Enter, kab dadać jaho';

  @override
  String notificationCaptured(Object value) {
    return 'Atrymana apaviaščeńniaŭ: $value';
  }

  @override
  String get notificationClear => 'Ačyścić atrymanyja';

  @override
  String get notificationCurrencyTooltip =>
      'Sumy biez valiuty (napryklad, Spisana 20.00) uličvajucca ŭ hetaj valiucie';

  @override
  String get notificationDefaultAccount => 'Rachunak pa zmaŭčanni';

  @override
  String get notificationDescription =>
      'Stvareńnie aperacyj z apaviaščeńniaŭ bankaŭskich i placiožnych prahram na hetaj pryladzie. Čytajucca toĺki apaviaščeńni vybranych prahram, i jany zachoŭvajucca na pryladzie da impartu. Suma i valiuta raspaznajucca aŭtamatyčna.';

  @override
  String get notificationGrant => 'Dać dostup';

  @override
  String get notificationIncome => 'Klučavyja słovy dachodu';

  @override
  String get notificationIncomeTooltip =>
      'Słovy, jakija paznačajuć apaviaščennie jak dachod: uviadzicie słova i naciśnicie Enter, kab dadać jaho';

  @override
  String get notificationMerchant => 'Mietki pradaŭca';

  @override
  String get notificationMerchantTooltip =>
      'Słovy, za jakimi iduć dvukropje i pradaviec (Miesca: Krama): uviadzicie słova i naciśnicie Enter, kab dadać jaho';

  @override
  String get notificationNoApps =>
      'Apaviaščeńniaŭ jašče nie było: prahramy źjaviacca tut paślia taho, jak dašliuć apaviaščeńnie';

  @override
  String get notificationUnparsed => 'Nie raspaznana';

  @override
  String get notifyHeadline => 'Apracoŭščyk Apaviaščeńniaŭ';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Pryjarytyzm Paradku';

  @override
  String get orderUnpin => 'Abahuĺnieny Paradak';

  @override
  String get outputFile => 'Pryznačeńnie dlia fajlu';

  @override
  String get parseFile => 'Apracavać Fajl';

  @override
  String get password => 'Paroĺ';

  @override
  String get path => 'Imia fajla (dlia zachavańnia abo zahruzki z)';

  @override
  String get paymentType => 'Interval Aplaty';

  @override
  String get paymentsHeadline => 'Pieryjadyčnyja Placiažy';

  @override
  String get pearDisabled => '-- adkliučany --';

  @override
  String get pearLoading => 'U pracesie...';

  @override
  String get peerAccept => 'pryniać';

  @override
  String get peerAction => 'Dziejańnie';

  @override
  String get peerClosed => 'spyniena';

  @override
  String get peerConnect => 'Padkliučyć Pryladu';

  @override
  String get peerConnectBtn => 'padkliučyć';

  @override
  String get peerDelete => 'vydalić';

  @override
  String get peerDevice => 'Padkliučanyja Prylady';

  @override
  String get peerId => 'Identyfikatar vašaj Prylady dlia Padlučeńnia';

  @override
  String get peerOffline => 'pa-za sietkaj';

  @override
  String get peerOnline => 'zviazany';

  @override
  String get peerOtherId => 'Identyfikatar Prylady dlia Padlučeńnia';

  @override
  String get peerPending => 'u čakańni';

  @override
  String get peerPing => 'pinh';

  @override
  String get peerSent => 'Dad́zienyja pieradany na Padlučanyja Prylady';

  @override
  String get peerStatus => 'Status';

  @override
  String get peerSync => 'Pieradača Dad́zienych';

  @override
  String pickFile(Object value) {
    return 'Abrać .$value-fajl';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Pakazany ŭ Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Padłučyć bank';

  @override
  String get plaidCountries => 'Krainy';

  @override
  String get plaidCountriesTooltip =>
      'ISO-kody krain vašych bankaŭ praz kosku (napryklad, US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Impart reštkaŭ i aperacyj bankaŭ ZŠA, Kanady, Vialikabrytanii i Jeŭropy praz Plaid z ułasnymi klučami z Plaid Dashboard (biaspłatny taryf Trial dazvalaje 10 reaĺnych padłučeńniaŭ da bankaŭ). Sakret zastajecca na hetaj pryładzie. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get plaidDisconnected =>
      'Padłučeńnie da banka patrabuje vašaj uvahi (napryklad, novaha ŭvachodu abo adnaŭleńnia zhody): padłučycie bank znoŭ';

  @override
  String get plaidEnvironment => 'Asiaroddzie';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Zapoŭnicie Client ID, sakret i krainy';

  @override
  String get plaidLinkOpened =>
      'Uvajdzicie ŭ svoj bank na adkrytaj staroncy Plaid, potym viarnicies ŭ Fingrom';

  @override
  String get plaidLinkPending =>
      'Na adkrytaj staroncy Plaid jašče nie padłučany nivodny bank: zaviaršycie padłučeńnie abo znoŭ naciśnicie «Padłučyć bank»';

  @override
  String get plaidNoItems =>
      'Nivodny bank jašče nie padłučany: naciśnicie «Padłučyć bank»';

  @override
  String get plaidNotReady =>
      'Plaid jašče atrymlivaje aperacyi z banka: pasprabujcie znoŭ praz niekaĺki chvilin';

  @override
  String get plaidSecret => 'Sakret';

  @override
  String get plaidSecretTooltip =>
      'Sakret abranaha asiaroddzia; zachoŭvajecca ŭ zašyfravanym vyhladzie. Pakińcie pustym, kab zachavać biahučy';

  @override
  String get plaidSteps =>
      'Jak padłučyć:\n1. Zarehistrujciesia na dashboard.plaid.com (abiarycie «Personal use» dla biaspłatnaha taryfu Trial)\n2. Skapirujcie Client ID i sakret asiaroddzia (Developers → Keys)\n3. Zapoŭnicie ich nižej razam z krainami vašych bankaŭ (sandbox: testavyja danyja, uvachod u bank jak «user_good» z parolem «pass_good»)\n4. Naciśnicie «Padłučyć bank» i ŭvajdzicie ŭ bank na adkrytaj staroncy Plaid; viarnuŭšysia ŭ Fingrom, naciśnicie «Padłučycca», kali rachunki nie pakazany\n5. Abiarycie rachunak i katehoryju biudžetu, potym naciśnicie «Impartavać aperacyi»';

  @override
  String pongStatus(Object uuid) {
    return 'Pryniaty zapyt z $uuid';
  }

  @override
  String get privatBankAdd => 'Dadać rachunak';

  @override
  String get privatBankDescription =>
      'Impart reštak i aperacyj biznes-rachunkaŭ (FAP i kampanij) Privat24 dla biznesu z dapamohaj tokiena Aŭtaklijenta. Asabistyja rachunki API nie padtrymlivaje. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get privatBankHeadline => 'PryvatBank Aŭtaklijent (Ukraina)';

  @override
  String get privatBankIban => 'IBAN rachunku';

  @override
  String get privatBankIbanInvalid =>
      'Uviadzicie ŭkrainski IBAN: UA i 27 ličbaŭ';

  @override
  String get privatBankIbanTooltip =>
      'API nie daje spisu rachunkaŭ: dadajcie IBAN rachunkaŭ pa adnym';

  @override
  String privatBankNotReady(Object value) {
    return 'PryvatBank rychtuje vypiski (faza $value): paŭtarycie sprobu praz niekaĺki chvilin';
  }

  @override
  String get privatBankRemove => 'Vydalić rachunak';

  @override
  String get privatBankToken => 'Tokien Aŭtaklijenta';

  @override
  String get privatBankTokenSteps =>
      'Jak atrymać tokien Aŭtaklijenta:\n1. Uvajdzicie ŭ Privat24 dla biznesu\n2. Adkryjcie «Integration (Autoclient)»\n3. Aktyvujcie jaje i skapirujcie tokien\n4. Ustaŭcie jaho nižej i naciśnicie «Padłučycca»\n5. Dadajcie IBAN rachunkaŭ dla impartu';

  @override
  String get privatBankTokenTooltip =>
      'Vydajecca ŭ Privat24 dla biznesu ŭ raździele «Integration (Autoclient)»; zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get processIsFinished => 'Skončana!';

  @override
  String progress(Object value) {
    return 'Prahres: $value%';
  }

  @override
  String get raiseData => 'Dabaŭlieńnie Sumy';

  @override
  String get recoveryHeadline => 'Adnaŭlieńnie';

  @override
  String get recoveryTooltip => 'Akryjać ad';

  @override
  String get releases => 'Relizy';

  @override
  String get reset => 'skinuć';

  @override
  String get returnBack => 'Viarnucca Nazad';

  @override
  String get roadmap => 'Mapa Razvićcia';

  @override
  String get saveNotification => 'Źmieny zachavany!';

  @override
  String get saveSettingsTooltip => 'Zachavać';

  @override
  String get saveTooltip => 'Zachavać u';

  @override
  String search(Object value) {
    return 'Pakazać pa \'$value\' Šablonie';
  }

  @override
  String get searchTooltip => 'Pošuk';

  @override
  String get secureBioNotMatch =>
      'Pamylka aŭtentyfikacyi! Pasprabujcie jašče raz';

  @override
  String get secureBioPromptReason =>
      'Kali laska, prajdzicie aŭtentyfikacyju, kab praciahnuć';

  @override
  String get secureBioPromptTitle => 'Bijamietryčnaja aŭtentyfikacyja';

  @override
  String get secureOtpCode => 'Adnarazovy paroĺ';

  @override
  String get secureOtpCodeInvalid =>
      'Niapraviĺny! Kali laska, vaźmicie novy kod i ŭviadzicie jaho';

  @override
  String get secureOtpDeactivated => 'Abarona paroliem adkliučana';

  @override
  String get securePassword => 'Paroĺ (fraza adnaŭlieńnia)';

  @override
  String get securePasswordEmpty => 'Paroĺ nie moža być pustym!';

  @override
  String get securePasswordNotMatch => 'Paroli nie supadajuć!';

  @override
  String get securePasswordRepeat => 'Paŭtarycie paroĺ';

  @override
  String get securityHeadline => 'Biaspieka';

  @override
  String get settingsBaseHeadline => 'Asnovy';

  @override
  String get settingsHeadline => 'Nalady';

  @override
  String get settingsSaved => 'Nalady zachavany!';

  @override
  String get simpleFinDescription =>
      'Impart reštkaŭ i aperacyj bankaŭ i emitentaŭ kartak ZŠA praz SimpleFIN Bridge. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge viarnuŭ adras dostupu biez ulikovych danych';

  @override
  String get simpleFinToken => 'Tokien naładki SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Tokien naładki nie isnuje abo ŭžo byŭ vykarystany';

  @override
  String get simpleFinTokenInvalid => 'Niapraviĺny tokien naładki SimpleFIN';

  @override
  String get simpleFinTokenTooltip =>
      'Stvarajecca ŭ vašym SimpleFIN Bridge (napryklad, bridge.simplefin.org) dla hetaj prahramy; vykarystoŭvajecca toĺki adzin raz';

  @override
  String get skipFromTotals => 'Vykliučyć z ahuĺnych vynikaŭ';

  @override
  String get skipTooltip => 'Prapuścić Krok(i)';

  @override
  String get sortTooltip => 'Sartavać eliemienty';

  @override
  String get sortingAmountAsc => 'Suma pa ŭzrastańni';

  @override
  String get sortingAmountDesc => 'Suma pa zmianšeńni';

  @override
  String get sortingCreatedAtAsc => 'Data Stvareńnia Paŭzrostańni';

  @override
  String get sortingCreatedAtDesc => 'Data Stvareńnia Znižajucy';

  @override
  String get sortingTitleAsc => 'Nazva Paŭzrostańni';

  @override
  String get sortingTitleDesc => 'Nazva Znižajucy';

  @override
  String get sortingUpdatedAtAsc => 'Data Abnavleńnia Paŭzrostańni';

  @override
  String get sortingUpdatedAtDesc => 'Data Abnavleńnia Znižajucy';

  @override
  String get spent => 'patr.';

  @override
  String get splitCancelTooltip => 'Admianić Pad́ziel pa Miesiacy';

  @override
  String get splitHeadline => 'Padzielić Rachunak';

  @override
  String get splitTooltip => 'Vyznačyć Miesiačnyja Limity';

  @override
  String get starlingDescription =>
      'Impart reštkaŭ i aperacyj rachunkaŭ Starling Bank z dapamohaj persanaĺnaha tokiena dostupu vašaha biaspłatnaha akaŭnta raspracoŭščyka. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (Vialikabrytanija)';

  @override
  String get starlingScopes =>
      'U tokiena nie chapaje dazvołu: stvarycie jaho z abłaściami dostupu \"account:read\", \"balance:read\" i \"transaction:read\"';

  @override
  String get starlingToken => 'Persanaĺny tokien dostupu';

  @override
  String get starlingTokenSteps =>
      'Jak atrymać persanaĺny tokien dostupu:\n1. Zarehistrujciesia na developer.starlingbank.com (biaspłatna)\n2. Adkryjcie Personal Access, dadajcie svoj akaŭnt Starling i paćvierdzicie jaho ŭ prahramie Starling\n3. Stvarycie tokien z abłaściami dostupu \"account:read\", \"balance:read\" i \"transaction:read\"\n4. Ustaŭcie jaho nižej i naciśnicie «Padłučycca»';

  @override
  String get starlingTokenTooltip =>
      'Stvarajecca na developer.starlingbank.com u raździele Personal Access; zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get subscription =>
      'Jak prajekt z adkrytym zychodnym kodam, padpiska nie adkryje anijakich dadatkovych funkcyj. Adnak heta paslužyć inviestycyjaj u biespierapynnuju evaliucyju i ŭdaskanalieńnie prykladańnia, a taksama zachavańnie jaho dastupnaści.';

  @override
  String get subscriptionCoffee => 'Kupić Kavy';

  @override
  String get subscriptionDonorbox => 'Padpisacca praz Donorbox';

  @override
  String get subscriptionGithub => 'Padpisacca praz GitHub';

  @override
  String get subscriptionHeadline => 'Sponsarstva';

  @override
  String get subscriptionPatreon => 'Padpisacca praz Patreon';

  @override
  String get subscriptionPaypal => 'Kupić kavy (PayPal)';

  @override
  String get subscriptionTooltip => 'Padtrymka (Sponsarstva)';

  @override
  String get success => 'Atrymalasia';

  @override
  String get summary => 'Reziume';

  @override
  String get symbol => 'Symbaĺ';

  @override
  String get syncHeadline => 'Sinchranizacyja prylad';

  @override
  String get systemMode => 'Sistemny';

  @override
  String get tags => 'Tehi';

  @override
  String get tagsEmpty => 'Pa vybranych tehach ničoha nie znojdziena';

  @override
  String get tagsHeadline => 'Pošuk pa tehach';

  @override
  String get tagsTooltip =>
      'Naciśnicie Enter albo ŭviadzicie kosku, kab dadać teh';

  @override
  String get tapToOpen => 'Naciśnicie, kab Adkryć';

  @override
  String get targetAmount => 'Metavaja Suma';

  @override
  String get tellerAccessToken => 'Tokien dostupu';

  @override
  String get tellerAccessTokenTooltip =>
      'Pakazvajecca na staroncy padłučeńnia paślia pryviazki banka: ustaŭcie jaho siudy, kali Fingrom nie adkryŭsia aŭtamatyčna';

  @override
  String get tellerAppId => 'ID prahramy';

  @override
  String get tellerAppIdTooltip =>
      'Pakazany ŭ Teller Dashboard, pačynajecca z \"app_\"';

  @override
  String get tellerCertificate => 'Sertyfikat (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Niapraviĺny sertyfikat: čakajecca PEM-błok \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Vydajecca ŭ Teller Dashboard (Certificates); zachoŭvajecca ŭ zašyfravanym vyhladzie. Pakińcie pustym, kab zachavać biahučy sertyfikat';

  @override
  String get tellerConnectBank => 'Padłučyć bank';

  @override
  String get tellerConnectPage => 'Staronka padłučeńnia';

  @override
  String get tellerConnectPageTooltip =>
      'Adkryvaje Teller Connect u braŭziery i viartaje tokien dostupu ŭ Fingrom';

  @override
  String get tellerDescription =>
      'Impart reštkaŭ i aperacyj bankaŭ i emitentaŭ kartak ZŠA praz Teller z ułasnaj prahramaj, zarehistravanaj na teller.io (biaspłatny taryf dazvalaje 100 reaĺnych padłučeńniaŭ da bankaŭ). Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get tellerDisconnected =>
      'Padłučeńnie da banka patrabuje vašaj uvahi (napryklad, novaha ŭvachodu abo koda paćvierdžańnia): padłučycie bank znoŭ';

  @override
  String get tellerEnvironment => 'Asiaroddzie';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Zapoŭnicie ID prahramy; sertyfikat i zakryty kluč patrebnyja dla reaĺnych bankaŭskich danych';

  @override
  String get tellerKey => 'Zakryty kluč (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Niapraviĺny zakryty kluč: čakajecca PEM-błok \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Spampoŭvajecca razam z sertyfikatam; zachoŭvajecca ŭ zašyfravanym vyhladzie. Pakińcie pustym, kab zachavać biahučy kluč';

  @override
  String get tellerMissingCertificate =>
      'Teller adchiliŭ zapyt biez klijenckaha sertyfikata: zahruzicie sertyfikat i zakryty kluč abo abiarycie sandbox';

  @override
  String get tellerSteps =>
      'Jak padłučycca:\n1. Zarehistrujciesia na teller.io i adkryjcie Teller Dashboard\n2. Skapirujcie ID prahramy, potym stvarycie i spampujcie sertyfikat z zakrytym klučom (Certificates)\n3. Zapoŭnicie ich nižej i abiarycie asiaroddzie (sandbox: testavyja danyja, uvachod u bank jak \"username\" z parolem \"password\")\n4. Naciśnicie «Padłučyć bank» i ŭvajdzicie ŭ svoj bank na adkrytaj staroncy\n5. Abiarycie rachunak i katehoryju biudžetu, potym naciśnicie «Impartavać aperacyi»';

  @override
  String get tellerUpload => 'Zahruzić fajł';

  @override
  String get termPrivacy => 'Palityka Pryvatnaści';

  @override
  String get termUse => 'Umovy Vykarystańnia';

  @override
  String get title => 'Nazva';

  @override
  String get titleAccountTooltip => 'Uviad́zicie Identyfikatar Rachunka';

  @override
  String get titleBudgetTooltip => 'Uviad́zicie nazvu katehoryi biudžetu';

  @override
  String get titleGoal => 'Meta';

  @override
  String get titleGoalTooltip => 'Vyznačcie apisańnie mety';

  @override
  String get to => 'da';

  @override
  String get total => 'usiaho';

  @override
  String get transactionFile => 'Fingrom Fajl Žurnala Tranzakcyj (.log)';

  @override
  String get transferHeadline => 'Pieradača';

  @override
  String get transferTooltip => 'Ustaliujcie Zviestki Pieradačy';

  @override
  String get transfersHeadline => 'Transfiery';

  @override
  String get typeButton => 'Knopka';

  @override
  String get upDescription =>
      'Impart reštkaŭ i aperacyj raschodnych i nazapašvaĺnych rachunkaŭ Up z dapamohaj persanaĺnaha tokiena dostupu. Pieravody pamiž zviazanymi rachunkami Up (ŭklučajučy Round Ups) impartujucca jak pieravody. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get upHeadline => 'Up Banking API (Aŭstralija)';

  @override
  String get upToken => 'Persanaĺny tokien dostupu';

  @override
  String get upTokenSteps =>
      'Jak atrymać persanaĺny tokien dostupu:\n1. Adkryjcie prahramu Up i pierajdzicie ŭ Data sharing → Personal Access Token (abo ŭvajdzicie na api.up.com.au)\n2. Stvarycie tokien i skapirujcie jaho (jon pačynajecca z \"up:yeah:\"); novy tokien zamianiaje papiaredni\n3. Ustaŭcie jaho nižej i naciśnicie «Padłučycca»\n4. Zviažycie ŭsie rachunki Up (ŭklučajučy nazapašvaĺnyja), kab pieravody pamiž imi impartavalisia jak pieravody';

  @override
  String get upTokenTooltip =>
      'Stvarajecca ŭ prahramie Up abo na api.up.com.au; zachoŭvajecca ŭ zašyfravanym vyhladzie. Dziejničaje toĺki apošni tokien';

  @override
  String get updateAccountTooltip => 'Zmianić Rachunak';

  @override
  String get updateBillTooltip => 'Zmianić Ček';

  @override
  String get updateBudgetTooltip => 'Zmianić Katehoryju Biudžetu';

  @override
  String get updateGoalTooltip => 'Zmianić Metu';

  @override
  String get updatePaymentTooltip => 'Abnavić Aplatu';

  @override
  String get username => 'Karystaĺnik (ulikovy zapis)';

  @override
  String get uuid => 'Unikaĺny Identyfikatar Tranzakcyi';

  @override
  String get validTillDate => 'D́ziejničaje da';

  @override
  String get webDav =>
      'Veb-razmierkavanaje Stvareńnie i Kiravańnie Viersijami (WebDav)';

  @override
  String get wiseDescription =>
      'Impart reštkaŭ i aperacyj šmatvalutnych rachunkaŭ Wise z dapamohaj persanaĺnaha API-tokiena. Kanviertacyi pamiž zviazanymi balansami impartujucca jak pieravody. Dostup toĺki dla čytannia: płaciažy nie vykonvajucca.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => 'Dla tokiena niama dastupnych profilaŭ Wise';

  @override
  String get wiseProfile => 'Profiĺ';

  @override
  String get wiseScaRequired =>
      'Wise patrabuje strohaj aŭtentyfikacyi klijenta: adkryjcie vypisku hetaha balansu ŭ prahramie Wise i paŭtarycie sprobu';

  @override
  String get wiseToken => 'Persanaĺny API-tokien';

  @override
  String get wiseTokenSteps =>
      'Jak atrymać persanaĺny API-tokien:\n1. Uvajdzicie na wise.com u braŭzery (u mabiĺnaj prahramie tokieny nie stvarajucca)\n2. Adkryjcie Nałady → Intehracyi i instrumienty → API-tokieny\n3. Naciśnicie «Dadać tokien», zadajcie nazvu (napryklad, Fingrom) i vybierycie dostup «Toĺki čytannie»\n4. Paćvierdzicie dvuchetapnaj pravierkaj i skapirujcie tokien\n5. Ustaŭcie jaho nižej i naciśnicie «Padłučycca»';

  @override
  String get wiseTokenTooltip =>
      'Stvarajecca ŭ Wise u raździele Nałady → API-tokieny (toĺki dla čytannia, kali dastupna); zachoŭvajecca ŭ zašyfravanym vyhladzie';

  @override
  String get zoomState => 'Pavialičyć / Pamieńšyć';
}
