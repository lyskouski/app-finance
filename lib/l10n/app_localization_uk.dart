// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Про додаток';

  @override
  String get account => 'Рахунок';

  @override
  String get accountFrom => 'З рахунку';

  @override
  String get accountHeadline => 'Рахунки';

  @override
  String get accountTo => 'До рахунку';

  @override
  String get accountTooltip => 'Відкрити рахунки';

  @override
  String get accountType => 'Тип рахунку';

  @override
  String get accountTypeTooltip => 'Оберіть тип рахунку';

  @override
  String get activate => 'Активувати';

  @override
  String get actualData => 'Історичні дані';

  @override
  String get addAccountTooltip => 'Додати рахунок';

  @override
  String get addBudgetTooltip => 'Додати категорію бюджету';

  @override
  String get addGoalTooltip => 'Додати мету';

  @override
  String get addMainTooltip => 'Додати чек, прибуток чи переказ';

  @override
  String afterNDays(Object value) {
    return 'через $value днів';
  }

  @override
  String get akahuAppToken => 'Токен App ID';

  @override
  String get akahuDescription =>
      'Імпорт залишків і операцій банків Нової Зеландії, підключених до Akahu, за допомогою власного безкоштовного персонального застосунку. Akahu оновлює дані з банків за власним розкладом (щодня), тому останні операції можуть з’явитися пізніше. Доступ лише для читання: платежі не виконуються.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Нова Зеландія)';

  @override
  String get akahuInactive =>
      'Akahu втратив доступ до цього рахунку: підключіть його знову на my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Заповніть токен App ID і токен доступу користувача';

  @override
  String get akahuRefresh => 'Оновити дані';

  @override
  String get akahuRefreshed =>
      'Akahu отримав запит на завантаження нових даних із банків: повторіть імпорт за кілька хвилин (не частіше ніж раз на годину)';

  @override
  String get akahuSteps =>
      'Як отримати токени:\n1. Зареєструйтеся на my.akahu.nz і підключіть свої банки\n2. Відкрийте сторінку «Developers», прийміть умови для розробників і налаштуйте багатофакторну автентифікацію\n3. Скопіюйте токен App ID і токен доступу користувача\n4. Вставте їх нижче й натисніть «Підключитися»';

  @override
  String get akahuTokenTooltip =>
      'Відображається на сторінці «Developers» на my.akahu.nz; зберігається в зашифрованому вигляді';

  @override
  String get akahuUserToken => 'Токен доступу користувача';

  @override
  String get amountFrom => 'Сума від';

  @override
  String get amountTo => 'Сума до';

  @override
  String appBuild(Object build) {
    return 'Збірка: $build';
  }

  @override
  String get appInitHeadline => 'Ініціалізація проекту';

  @override
  String get appStartHeadline => 'Початкове налаштуваннє';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Версія: $version';
  }

  @override
  String get automationHeadline => 'Автоматизація';

  @override
  String get automationTypeDays => 'через кілька днів';

  @override
  String get backTooltip => 'Повернутися';

  @override
  String get balance => 'Фактичний баланс';

  @override
  String get balanceDate => 'Дата оновлення балансу';

  @override
  String get balanceDateTooltip =>
      'Відрахування та прибутки до цієї дати не вплинуть на баланс';

  @override
  String get balanceTooltip => 'Встановити баланс';

  @override
  String get bankAccount => 'Банківський рахунок';

  @override
  String get bill => 'Чек';

  @override
  String get billHeadline => 'Чеки';

  @override
  String get billSetTooltip => 'Встановити суму';

  @override
  String billSum(Object value) {
    return 'Чеки: $value';
  }

  @override
  String get billTooltip => 'Відкрити чеки';

  @override
  String get billTypeTooltip => '[Тип] Чек, прибуток або переказ';

  @override
  String get brightnessTheme => 'Тип яскравосці';

  @override
  String get btnAdd => 'Додати';

  @override
  String get btnCancel => 'Скасувати';

  @override
  String get btnConfirm => 'Підтвердити';

  @override
  String get btnMore => 'Більше';

  @override
  String get budget => 'Категорія бюджету';

  @override
  String get budgetHeadline => 'Бюджети';

  @override
  String get budgetLimit => 'Ліміт на місяць';

  @override
  String get budgetLimitHeadline => 'Коригування лімітів';

  @override
  String get budgetPositive => 'Бюджет, Менеджер підсумків';

  @override
  String get budgetPositiveOff => 'Ігнорувати негативні значення';

  @override
  String get budgetPositiveOn => 'Включати негативні значення';

  @override
  String get budgetRelativeLimit => 'Відносний коефіцієнт на місяць';

  @override
  String get budgetTooltip => 'Відкрити типи бюджету';

  @override
  String get budgetType => 'Інтервал бюджетування';

  @override
  String get budgetTypeAsIs => 'Необмежений';

  @override
  String get budgetTypeFixed => 'Фіксований';

  @override
  String get budgetTypeMonth => 'щомісячний';

  @override
  String get budgetTypeRelative => 'Відносний';

  @override
  String get budgetTypeWeek => 'щотижня';

  @override
  String get budgetTypeYear => 'річний';

  @override
  String get cash => 'Готівка';

  @override
  String get chartBarRace => 'Гістограма по категоріям';

  @override
  String get chartFlow => 'Діаграма потоків: доходи та витрати за категоріями';

  @override
  String get chartFlowCarried => 'Перенесено';

  @override
  String get chartFlowDeficit => 'Перевитрата';

  @override
  String get chartFlowOther => 'Інше';

  @override
  String get chartFlowUnspent => 'Не витрачено';

  @override
  String get chartForecast => 'Діаграма прогнозу';

  @override
  String get chartOHLC => 'Підсвічникова діаграма (OHLC)';

  @override
  String get chartYtdExpense => 'Витрати від початку року';

  @override
  String get clear => 'Очистити значення';

  @override
  String get closeTooltip => 'Закрити';

  @override
  String get closedAt => 'Завершено за датою';

  @override
  String get cmpChart => 'Діаграми';

  @override
  String get cmpRecent => 'Нещодавні елементи';

  @override
  String get cmpRecentCount => 'Розмір списання';

  @override
  String get coAuthor => 'автор';

  @override
  String get coConsult => 'радник';

  @override
  String get coDeveloper => 'розробник';

  @override
  String get coNew => 'Приєднатися';

  @override
  String get coPromoter => 'промоутер';

  @override
  String get coTranslator => 'перекладач';

  @override
  String get coef => 'коеф.';

  @override
  String get collapse => 'Згорнути (розгорнути) розділ';

  @override
  String get color => 'Колір';

  @override
  String get colorApp => 'Звичайна';

  @override
  String get colorBackground => 'Фон';

  @override
  String get colorDark => 'Темний';

  @override
  String get colorInversePrimary => 'Реверс основного';

  @override
  String get colorInverseSurface => 'Зворотна поверхня';

  @override
  String get colorLight => 'Світлий';

  @override
  String get colorOnInverseSurface => 'На зворотній поверхні';

  @override
  String get colorOnSecondary => 'На вторинному';

  @override
  String get colorOnSecondaryContainer => 'На контейнери';

  @override
  String get colorPrimary => 'Головний';

  @override
  String get colorRestore => 'Скинути палітру';

  @override
  String get colorSecondary => 'Вторинний';

  @override
  String get colorSystem => 'Системна';

  @override
  String get colorTheme => 'Палітра';

  @override
  String get colorTooltip => 'Обрати колір';

  @override
  String get colorType => 'Тип кольору';

  @override
  String get colorUser => 'Особистий';

  @override
  String columnMap(Object value) {
    return 'Відображення для стовпця \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Обрати кольоровий тип';
  }

  @override
  String get completeGoalTooltip => 'Закінчити мету';

  @override
  String get confirmHeader => 'Підтвердити дію';

  @override
  String get confirmTooltip => 'Ви впевнені? Цю дію не можна відмінити.';

  @override
  String get contributors => 'Учасники';

  @override
  String get conversion => 'Конверсія';

  @override
  String conversionMessage(Object currency) {
    return 'Взята у $currency';
  }

  @override
  String get copiedToClipboard => 'Скопійовано в буфер обміну';

  @override
  String get createAccountHeader => 'Створити новий рахунок';

  @override
  String get createAccountTooltip => 'Створити рахунок';

  @override
  String get createBillHeader => 'Додати нову транзакцію';

  @override
  String get createBillTooltip => 'Додати новий чек';

  @override
  String get createBudgetHeader => 'Нова категорія бюджету';

  @override
  String get createBudgetTooltip => 'Створити категорію бюджету';

  @override
  String get createGoalHeader => 'Встановити мету';

  @override
  String get createGoalTooltip => 'Встановити мету';

  @override
  String get createIncomeTooltip => 'Додати прибуток';

  @override
  String get createPaymentTooltip => 'Додати новий платіж';

  @override
  String get createTransferTooltip => 'Додати переказ';

  @override
  String get credit => 'Кредит';

  @override
  String get creditCard => 'Кредитна картка';

  @override
  String get currency => 'Валюта';

  @override
  String get currencyAddHeadline => 'Обмін валют';

  @override
  String get currencyAddTooltip => 'Додати курс обміну валюти';

  @override
  String get currencyDefault => 'Безумовна валюта';

  @override
  String get currencyDistribution => 'Розподіл';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Обмін валюти: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Валюти';

  @override
  String currencyIn(Object value) {
    return 'в $value';
  }

  @override
  String get currencyShort => 'Вал.';

  @override
  String get currencyTooltip => 'Тип валюти (Код)';

  @override
  String get currencyUpdateTooltip => 'Оновити курс валют';

  @override
  String get currentDate => 'Показник актуальної дати';

  @override
  String get customAddTooltip => 'Додати віджет';

  @override
  String get customDeleteTooltip => 'Видалити налаштування';

  @override
  String get customSaveTooltip => 'Зберегти налаштування';

  @override
  String get customizeTooltip => 'Налаштувати сторінку';

  @override
  String get darkMode => 'Темний';

  @override
  String get dateFormat => 'Формат дати';

  @override
  String get dateRange => 'Діапазон дат';

  @override
  String get dateTooltip => 'Виберіть дату';

  @override
  String get dayMonday => 'Понеділок';

  @override
  String get daySaturday => 'Субота';

  @override
  String get dayStartOfMonth => 'Початок місяця';

  @override
  String get dayStartOfWeek => 'Початок тижня';

  @override
  String get daySunday => 'Неділя';

  @override
  String get deactivateAction => 'Вимкнути захист паролем';

  @override
  String get debitCard => 'Дебетова картка';

  @override
  String def(Object value) {
    return 'Значення за умовчанням для \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Деактивувати рахунок';

  @override
  String get deleteBillTooltip => 'Видалити чек';

  @override
  String get deleteBudgetTooltip => 'Деактивувати категорію бюджету';

  @override
  String get deleteGoalTooltip => 'Видалити мету';

  @override
  String get deleteInvoiceTooltip => 'Видалити прибуток';

  @override
  String get deletePaymentTooltip => 'Видалити платіж';

  @override
  String get deleteTooltip => 'Видалити';

  @override
  String get deleteTransferTooltip => 'Видалити переказ';

  @override
  String get deposit => 'Депозит';

  @override
  String get description => 'Опис';

  @override
  String get descriptionTooltip => 'Встановити деталі витрати';

  @override
  String get design => 'Режим дизайну (культурно-специфічний)';

  @override
  String get designAsiaGeneral => 'Азія Загальна';

  @override
  String get designGermany => 'Німеччина';

  @override
  String get designGlobal => 'Глобальний';

  @override
  String get designRtlGeneral => 'Написи справа наліво';

  @override
  String get details => 'Деталі';

  @override
  String get detailsTooltip => '****2345 - останні 4 цифри номеру';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'час у am/pm (0~11)';

  @override
  String get dtDay => 'день у місяці';

  @override
  String get dtEscape => 'обмеження для тексту';

  @override
  String get dtHalfHour => 'година у am/pm (1~12)';

  @override
  String get dtHour => 'годин у дні (0~23)';

  @override
  String get dtMinute => 'хвилина у годині';

  @override
  String get dtMonth => 'місяць у року';

  @override
  String get dtNamedDay => 'день тижня';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'одинарні лапки';

  @override
  String get dtSecond => 'секунд у хвилину';

  @override
  String get dtYear => 'рік';

  @override
  String get editAccountHeader => 'Оновити рахунок';

  @override
  String get editAccountTooltip => 'Редагувати рахунок';

  @override
  String get editBillHeader => 'Оновити чек';

  @override
  String get editBillTooltip => 'Редагувати чек';

  @override
  String get editBudgetHeader => 'Оновити категорію бюджету';

  @override
  String get editBudgetTooltip => 'Редагувати категорію бюджету';

  @override
  String get editGoalHeader => 'Оновити мету';

  @override
  String get editGoalTooltip => 'Редагувати мету';

  @override
  String get editInvoiceTooltip => 'Редагувати прибуток';

  @override
  String get editPaymentTooltip => 'Редагувати платіж';

  @override
  String get editTooltip => 'Редагувати';

  @override
  String get editTransferTooltip => 'Редагувати переказ';

  @override
  String get enableBankingAppId => 'ID застосунку';

  @override
  String get enableBankingBank => 'Банк';

  @override
  String get enableBankingCode => 'Адреса сторінки після авторизації';

  @override
  String get enableBankingCodeTooltip =>
      'Підтвердьте доступ у банку, потім скопіюйте адресу з браузера та вставте її сюди';

  @override
  String get enableBankingCountry => 'Країна (код ISO, наприклад FI)';

  @override
  String get enableBankingDescription =>
      'Імпорт залишків і операцій європейських банків через Enable Banking API (PSD2) з вашим власним застосунком, зареєстрованим на enablebanking.com. Доступ лише для читання: платежі не виконуються.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Заповніть ID застосунку, закритий ключ, URL перенаправлення та країну';

  @override
  String get enableBankingKey => 'Закритий ключ (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Неправильний закритий ключ: очікується PEM-блок \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Неправильний закритий ключ: очікується ключ RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Створюється разом із застосунком в Enable Banking Control Panel; зберігається в зашифрованому вигляді. Залиште порожнім, щоб зберегти поточний ключ';

  @override
  String get enableBankingLoadBanks => 'Завантажити банки';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking не повернув сторінку авторизації';

  @override
  String get enableBankingNoCode => 'В адресі не знайдено код авторизації';

  @override
  String get enableBankingRedirect => 'URL перенаправлення';

  @override
  String get enableBankingRedirectTooltip =>
      'Зареєстрований для застосунку; після авторизації банк повертає на нього';

  @override
  String get enableBankingStateMismatch =>
      'Адреса належить до іншої авторизації, підключіться знову';

  @override
  String get encryptionMode => 'Шифрування даних';

  @override
  String error(Object value) {
    return 'Помилка: $value';
  }

  @override
  String get errorExpired => 'Термін дії картки закінчився';

  @override
  String get errorNegative =>
      'Не може бути негативним! Будь ласка, виправте помилку';

  @override
  String get example => 'Приклад';

  @override
  String get expand => 'Розгорнути розділ';

  @override
  String get expense => 'Сума витрат';

  @override
  String get expenseDateTime => 'Виставлений';

  @override
  String get expenseHeadline => 'Витрати';

  @override
  String get expenseTransfer => 'Сума переводу';

  @override
  String exportFile(Object value) {
    return 'Експортувати як .$value-файл';
  }

  @override
  String get exportFileHint =>
      'Витрати й доходи зберігаються в таблицю, по аркушу на кожен місяць';

  @override
  String get exportToFile => 'Експорт у файл';

  @override
  String get failData => 'Сума відрахування';

  @override
  String get finTsApproved => 'Підтверджено в банківському застосунку';

  @override
  String get finTsBankCode => 'Код банку (BLZ)';

  @override
  String get finTsCustomerId =>
      'ID клієнта (якщо відрізняється від ID користувача)';

  @override
  String get finTsDescription =>
      'Імпорт залишків і операцій із банків, що підтримують FinTS 4.1 (PIN/TAN). Доступ лише для читання: платежі не виконуються.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Заповніть URL сервера, код банку, ID користувача та реєстраційний номер продукту';

  @override
  String finTsLoginChanged(Object value) {
    return 'Банк змінив дані для входу, оновіть ID користувача або ID клієнта: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Банк відхилив попередній вхід: $value. Повторити з введеним PIN?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Використовується лише в цьому сеансі й ніколи не зберігається';

  @override
  String get finTsProductId => 'Реєстраційний номер продукту';

  @override
  String get finTsProductIdTooltip =>
      'Видається Deutsche Kreditwirtschaft розробнику застосунку';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Підтвердження операції (TAN)';

  @override
  String get finTsTanMedium => 'Оберіть носій TAN';

  @override
  String get finTsTanMethod => 'Оберіть спосіб TAN';

  @override
  String get finTsUrl => 'URL сервера FinTS банку';

  @override
  String get finTsUserId => 'ID користувача (логін)';

  @override
  String get finTsVersion => 'Версія протоколу';

  @override
  String get finTsWebUnsupported =>
      'Сервери банків не дозволяють доступ із браузера. Використовуйте настільний або мобільний застосунок.';

  @override
  String get flowTypeInvoice => 'Прибуток';

  @override
  String get flowTypeTooltip => 'Тип суми: Чек, Прибуток';

  @override
  String get forecastData => 'Прогноз';

  @override
  String get from => 'од';

  @override
  String get goNextTooltip => 'Перейти далі';

  @override
  String get goalHeadline => 'Цілі';

  @override
  String goalProfit(Object value) {
    return 'Очікування: $value';
  }

  @override
  String get goalProfitTooltip => 'Прибуток проти цілі';

  @override
  String get goalTooltip => 'Відкрити цілі';

  @override
  String get hasEncrypted => 'Після встановлення не можна змінити';

  @override
  String get helpTooltip => '[Довідка] Показати опис цієї сторінки';

  @override
  String get homeHeadline => 'Головна';

  @override
  String get homeTooltip => 'Повернутися на головну сторінку';

  @override
  String get hour => 'Година';

  @override
  String get icon => 'Значок';

  @override
  String get iconTooltip => 'Оберіть значок';

  @override
  String get ignoreTooltip => 'Ігнорувати';

  @override
  String get importAppHint =>
      'Експортуйте транзакції у CSV-файл в іншій програмі, потім виберіть файл тут';

  @override
  String get importFileHint =>
      'Виберіть файл із транзакціями або банківську виписку, потім зіставте його стовпці';

  @override
  String importFormatMismatch(Object value) {
    return 'Файл не схожий на експорт із $value';
  }

  @override
  String get importFromApp => 'Імпорт з іншої програми';

  @override
  String get importFromFile => 'Імпорт з файлу';

  @override
  String get importHeadline => 'Імпорт / Експорт';

  @override
  String importNotImported(Object value) {
    return 'Не імпортовано (перекази, заплановані або порожні): $value';
  }

  @override
  String get income => 'Сума прибутку';

  @override
  String get incomeHeadline => 'Дохід';

  @override
  String get incomeHealth => 'Радар здоров\'я доходів';

  @override
  String get incomeTooltip => 'Встановіть відомості про дохід';

  @override
  String get integrationAccessDenied =>
      'Доступ відкликано або облікові дані неправильні';

  @override
  String get integrationConnect => 'Підключитися';

  @override
  String get integrationDateFrom => 'Імпортувати операції з';

  @override
  String get integrationDefaultBudgetCategory =>
      'Категорія бюджету за замовчуванням';

  @override
  String get integrationDisconnect => 'Відключитися';

  @override
  String get integrationForget => 'Забути доступ';

  @override
  String get integrationHeadline => 'Інтеграції';

  @override
  String integrationHttpError(Object value) {
    return 'Сервіс відповів помилкою (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Дозволені лише захищені адреси (HTTPS)';

  @override
  String get integrationImport => 'Імпортувати операції';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Імпортовано: $added, пропущено як наявні: $skipped, в обробці (не імпортовано): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Неправильна сума: $value';
  }

  @override
  String get integrationNoAccounts => 'Банк не надав жодного рахунку';

  @override
  String get integrationPaymentRequired => 'Сервіс вимагає оплати доступу';

  @override
  String get integrationSelectTarget =>
      'Оберіть рахунок і категорію бюджету для імпорту';

  @override
  String integrationServiceError(Object value) {
    return 'Повідомлення сервісу: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'Неочікувана відповідь сервісу';

  @override
  String get investecApiKey => 'API-ключ';

  @override
  String get investecClientId => 'ID клієнта';

  @override
  String get investecCredentialsTooltip =>
      'Створюється в Investec Online у розділі Investec Developer → API keys; зберігається в зашифрованому вигляді';

  @override
  String get investecDescription =>
      'Імпорт залишків і операцій рахунків Investec Private Banking (ПАР) через Programmable Banking API з власними API-ключами. Доступ лише для читання: платежі не виконуються.';

  @override
  String get investecHeadline => 'Investec Programmable Banking (ПАР)';

  @override
  String get investecIncomplete => 'Заповніть ID клієнта, секрет і API-ключ';

  @override
  String get investecSandbox => 'Sandbox (тестові дані)';

  @override
  String get investecSecret => 'Секрет';

  @override
  String get investecSteps =>
      'Як отримати API-ключі:\n1. Увійдіть в Investec Online і зареєструйтеся в Investec Developer (Programmable Banking)\n2. Відкрийте API keys і створіть ключ із доступом до рахунків та операцій\n3. Підтвердьте його двоетапною перевіркою та скопіюйте ID клієнта, секрет і API-ключ\n4. Вставте їх нижче й натисніть «Підключитися»';

  @override
  String get invoiceHeadline => 'Фактури';

  @override
  String invoiceSum(Object value) {
    return 'Фактури: $value';
  }

  @override
  String get isCleaned => 'Видалити наявні дані';

  @override
  String get isCreated => 'Вже створено, виконайте наступні кроки!';

  @override
  String get isEncrypted => 'Файл зашифровано (за замовчуванням)';

  @override
  String get isRequired => 'обов\'язковий';

  @override
  String get language => 'мова';

  @override
  String get left => 'ліворуч';

  @override
  String get lightMode => 'Світлий';

  @override
  String get link => 'Показник інформаційного ресурсу (URL)';

  @override
  String get managerHeadline => 'Менеджер';

  @override
  String get mcpCopyCommand => 'Копіювати команду для Claude Code';

  @override
  String get mcpCopyConfig => 'Копіювати конфігурацію JSON';

  @override
  String get mcpDescription =>
      'Дозвольте ШІ-асистентам, як-от Claude, читати ваші рахунки, бюджети, цілі та транзакції через Model Context Protocol. Сервер працює всередині цього застосунку і приймає з\'єднання лише з цього комп\'ютера з токеном доступу нижче. Він працює лише на читання, якщо ви не дозволите додавати транзакції.';

  @override
  String get mcpEnable => 'Запустити MCP-сервер';

  @override
  String get mcpHeadline => 'ШІ-асистенти (MCP)';

  @override
  String get mcpPort => 'Порт';

  @override
  String get mcpPortInvalid => 'Порт має бути числом від 1024 до 65535';

  @override
  String get mcpPrivacy =>
      'Те, що читає асистент, надсилається його постачальнику. Вимикайте сервер, коли не користуєтеся ним.';

  @override
  String get mcpResetToken => 'Новий токен';

  @override
  String get mcpToken => 'Токен доступу';

  @override
  String get mcpUrl => 'Адреса сервера';

  @override
  String get mcpWrite => 'Дозволити додавати витрати, доходи й перекази';

  @override
  String get mcpWriteHint =>
      'Асистент може записувати нові транзакції; наявні ніколи не змінюються. Перепідключіть асистента, щоб застосувати';

  @override
  String get meaning => 'Сенс';

  @override
  String get metricsHeadline => 'Метрики';

  @override
  String get metricsTooltip => 'Метрики';

  @override
  String get milestones => 'Віхи';

  @override
  String get minute => 'Хвилина';

  @override
  String get missingContent => 'Файл не може бути оброблений (або скасуваний)';

  @override
  String get monobankCreateAccount => 'Створити рахунок';

  @override
  String get monobankDescription =>
      'Імпорт залишків і операцій карток і банок monobank за допомогою персонального токена. monobank дозволяє один запит на хвилину: імпорт за довгий період триває кілька хвилин. Доступ лише для читання: платежі не виконуються.';

  @override
  String get monobankHeadline => 'monobank Personal API (Україна)';

  @override
  String get monobankJar => 'Банка';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Запит виписок: $done з $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank дозволяє один запит на хвилину: наступний через $value с';
  }

  @override
  String get monobankToken => 'Персональний токен';

  @override
  String get monobankTokenSteps =>
      'Як отримати персональний токен:\n1. Відкрийте api.monobank.ua у браузері\n2. Відскануйте QR-код у застосунку monobank і підтвердьте доступ\n3. Скопіюйте токен зі сторінки\n4. Вставте його нижче й натисніть «Підключитися»\n5. Прив’яжіть кожну картку чи банку до рахунку (або створіть його) та імпортуйте';

  @override
  String get monobankTokenTooltip =>
      'Видається на api.monobank.ua після сканування QR-коду в застосунку monobank; зберігається в зашифрованому вигляді';

  @override
  String get monzoApprove =>
      'Підтвердьте доступ у застосунку Monzo, потім знову натисніть «Підключитися»';

  @override
  String get monzoClientId => 'ID клієнта';

  @override
  String get monzoClientSecret => 'Секрет клієнта';

  @override
  String get monzoClientSecretTooltip =>
      'Відображається для OAuth-клієнта на developers.monzo.com; зберігається в зашифрованому вигляді. Залиште порожнім, щоб зберегти поточний секрет';

  @override
  String get monzoCode => 'Адреса сторінки після входу';

  @override
  String get monzoCodeTooltip =>
      'Якщо Fingrom не відкрився автоматично, скопіюйте адресу з браузера та вставте її сюди';

  @override
  String get monzoDescription =>
      'Імпорт залишків і операцій рахунків Monzo з власним OAuth-клієнтом, зареєстрованим на developers.monzo.com (лише для особистого використання). Доступ лише для читання: платежі не виконуються.';

  @override
  String get monzoExpired =>
      'Термін доступу до Monzo сплив: підключіться знову';

  @override
  String monzoFullHistory(Object value) {
    return 'Повна історія доступна до $value: виберіть ранішу дату та імпортуйте зараз. Пізніше Monzo надає лише останні 90 днів';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Велика Британія)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo надає лише останні 90 днів: операції імпортуються з $value';
  }

  @override
  String get monzoIncomplete =>
      'Заповніть ID клієнта, секрет клієнта та URL перенаправлення';

  @override
  String get monzoRedirect => 'URL перенаправлення';

  @override
  String get monzoRedirectTooltip =>
      'Вкажіть саме цю адресу для OAuth-клієнта; після входу Monzo повертає на неї';

  @override
  String get monzoSteps =>
      'Як підключитися:\n1. Увійдіть на developers.monzo.com з електронною поштою вашого облікового запису Monzo\n2. Відкрийте Clients → New OAuth Client, виберіть «Confidential» і вкажіть URL перенаправлення, показаний нижче\n3. Скопіюйте ID клієнта та секрет клієнта, вставте їх нижче й натисніть «Підключитися»\n4. Відкрийте посилання з листа, підтвердьте доступ у застосунку Monzo та знову натисніть «Підключитися»\n5. Імпортуйте одразу: повна історія доступна лише 5 хвилин після підтвердження, пізніше — лише останні 90 днів';

  @override
  String get navigationTooltip => 'Відкрити головне меню';

  @override
  String netProfit(Object value) {
    return 'Прибуток: $value';
  }

  @override
  String get noChartData => 'Дані відсутні (або недостатньо) для відображення';

  @override
  String get notificationAccessSettings => 'Доступ до сповіщень';

  @override
  String get notificationAccessSteps =>
      'Як надати доступ:\n1. Натисніть \"Надати доступ\", щоб відкрити системні налаштування\n2. Дозвольте Fingrom читати сповіщення\n3. Якщо Android повідомляє про обмежене налаштування: відкрийте відомості про застосунок Fingrom → ⋮ → \"Дозволити обмежені налаштування\" і повторіть\n4. Поверніться до Fingrom і виберіть застосунки для читання сповіщень';

  @override
  String get notificationAccounts => 'Ключові слова рахунків';

  @override
  String get notificationAccountsTooltip =>
      'Слова, за якими у сповіщенні розпізнається рахунок (останні цифри картки, назва гаманця): введіть слово й натисніть Enter, щоб додати його. Інакше використовується рахунок за замовчуванням для застосунку';

  @override
  String get notificationApps => 'Застосунки для читання сповіщень';

  @override
  String notificationAutoImported(Object value) {
    return 'Додано зі сповіщень: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Розпізнані сповіщення додаються без підтвердження: одразу, коли Fingrom працює, інакше під час наступного запуску. Нерозпізнані чекають на перевірку';

  @override
  String get notificationBalance => 'Ключові слова балансу';

  @override
  String get notificationBalanceTooltip =>
      'Слова перед сумою, яку слід ігнорувати (баланс, ліміт): введіть слово й натисніть Enter, щоб додати його';

  @override
  String notificationCaptured(Object value) {
    return 'Отримано сповіщень: $value';
  }

  @override
  String get notificationClear => 'Очистити отримані';

  @override
  String get notificationCurrencyTooltip =>
      'Суми без валюти (наприклад, Списано 20.00) враховуються в цій валюті';

  @override
  String get notificationDefaultAccount => 'Рахунок за замовчуванням';

  @override
  String get notificationDescription =>
      'Створення операцій зі сповіщень банківських і платіжних застосунків на цьому пристрої. Читаються лише сповіщення вибраних застосунків, і вони зберігаються на пристрої до імпорту. Сума та валюта розпізнаються автоматично.';

  @override
  String get notificationGrant => 'Надати доступ';

  @override
  String get notificationIncome => 'Ключові слова доходу';

  @override
  String get notificationIncomeTooltip =>
      'Слова, що позначають сповіщення як дохід: введіть слово й натисніть Enter, щоб додати його';

  @override
  String get notificationMerchant => 'Мітки продавця';

  @override
  String get notificationMerchantTooltip =>
      'Слова, за якими йдуть двокрапка і продавець (Місце: Магазин): введіть слово і натисніть Enter, щоб додати його';

  @override
  String get notificationNoApps =>
      'Сповіщень ще не було: застосунки з\'являться тут після того, як надішлють сповіщення';

  @override
  String get notificationUnparsed => 'Не розпізнано';

  @override
  String get notifyHeadline => 'Відпрацьовник повідомлень';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Пріоритетне замовлення';

  @override
  String get orderUnpin => 'Узагальнений пріоритет';

  @override
  String get outputFile => 'Призначення для файлу';

  @override
  String get parseFile => 'Розібрати файл';

  @override
  String get password => 'Пароль';

  @override
  String get path => 'Ім\'я файла (щоб зберегти або завантажити з)';

  @override
  String get paymentType => 'Інтервал платежів';

  @override
  String get paymentsHeadline => 'Періодичні платежі';

  @override
  String get pearDisabled => '-- відключений --';

  @override
  String get pearLoading => 'У процесі...';

  @override
  String get peerAccept => 'прийняти';

  @override
  String get peerAction => 'Дія';

  @override
  String get peerClosed => 'припинено';

  @override
  String get peerConnect => 'Підключити пристрій';

  @override
  String get peerConnectBtn => 'підключити';

  @override
  String get peerDelete => 'видалити';

  @override
  String get peerDevice => 'Підключені пристрої';

  @override
  String get peerId => 'Ідентифікатор вашого пристрою для підключення';

  @override
  String get peerOffline => 'по за сіткою';

  @override
  String get peerOnline => 'підключений';

  @override
  String get peerOtherId => 'Ідентифікатор пристрою для підключення';

  @override
  String get peerPending => ' в очікуванні';

  @override
  String get peerPing => 'пінг';

  @override
  String get peerSent => 'Дані передаються на підключені пристрої';

  @override
  String get peerStatus => 'Статус';

  @override
  String get peerSync => 'Передача даних';

  @override
  String pickFile(Object value) {
    return 'Обрати .$value-файл';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Показаний у Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Підключити банк';

  @override
  String get plaidCountries => 'Країни';

  @override
  String get plaidCountriesTooltip =>
      'ISO-коди країн ваших банків через кому (наприклад, US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Імпорт залишків і операцій банків США, Канади, Великої Британії та Європи через Plaid з власними ключами з Plaid Dashboard (безкоштовний тариф Trial дозволяє 10 реальних підключень до банків). Секрет залишається на цьому пристрої. Доступ лише для читання: платежі не виконуються.';

  @override
  String get plaidDisconnected =>
      'Підключення до банку потребує вашої уваги (наприклад, нового входу або поновлення згоди): підключіть банк знову';

  @override
  String get plaidEnvironment => 'Середовище';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Заповніть Client ID, секрет і країни';

  @override
  String get plaidLinkOpened =>
      'Увійдіть до свого банку на відкритій сторінці Plaid, потім поверніться до Fingrom';

  @override
  String get plaidLinkPending =>
      'На відкритій сторінці Plaid ще не підключено жодного банку: завершіть підключення або знову натисніть «Підключити банк»';

  @override
  String get plaidNoItems =>
      'Жодного банку ще не підключено: натисніть «Підключити банк»';

  @override
  String get plaidNotReady =>
      'Plaid ще отримує операції з банку: спробуйте знову за кілька хвилин';

  @override
  String get plaidSecret => 'Секрет';

  @override
  String get plaidSecretTooltip =>
      'Секрет обраного середовища; зберігається в зашифрованому вигляді. Залиште порожнім, щоб зберегти поточний';

  @override
  String get plaidSteps =>
      'Як підключити:\n1. Зареєструйтеся на dashboard.plaid.com (оберіть «Personal use» для безкоштовного тарифу Trial)\n2. Скопіюйте Client ID і секрет середовища (Developers → Keys)\n3. Заповніть їх нижче разом із країнами ваших банків (sandbox: тестові дані, вхід до банку як «user_good» з паролем «pass_good»)\n4. Натисніть «Підключити банк» і увійдіть до банку на відкритій сторінці Plaid; повернувшись до Fingrom, натисніть «Підключитися», якщо рахунки не показано\n5. Оберіть рахунок і категорію бюджету, потім натисніть «Імпортувати операції»';

  @override
  String pongStatus(Object uuid) {
    return 'Прийняти запит від $uuid';
  }

  @override
  String get privatBankAdd => 'Додати рахунок';

  @override
  String get privatBankDescription =>
      'Імпорт залишків і операцій бізнес-рахунків (ФОП і компаній) Приват24 для бізнесу за допомогою токена Автоклієнта. Особисті рахунки API не підтримує. Доступ лише для читання: платежі не виконуються.';

  @override
  String get privatBankHeadline => 'ПриватБанк Автоклієнт (Україна)';

  @override
  String get privatBankIban => 'IBAN рахунку';

  @override
  String get privatBankIbanInvalid => 'Введіть український IBAN: UA і 27 цифр';

  @override
  String get privatBankIbanTooltip =>
      'API не надає списку рахунків: додайте IBAN рахунків по одному';

  @override
  String privatBankNotReady(Object value) {
    return 'ПриватБанк готує виписки (фаза $value): повторіть спробу за кілька хвилин';
  }

  @override
  String get privatBankRemove => 'Видалити рахунок';

  @override
  String get privatBankToken => 'Токен Автоклієнта';

  @override
  String get privatBankTokenSteps =>
      'Як отримати токен Автоклієнта:\n1. Увійдіть у Приват24 для бізнесу\n2. Відкрийте «Інтеграція (Автоклієнт)»\n3. Активуйте її та скопіюйте токен\n4. Вставте його нижче й натисніть «Підключитися»\n5. Додайте IBAN рахунків для імпорту';

  @override
  String get privatBankTokenTooltip =>
      'Видається у Приват24 для бізнесу в розділі «Інтеграція (Автоклієнт)»; зберігається в зашифрованому вигляді';

  @override
  String get processIsFinished => 'Закінчено!';

  @override
  String progress(Object value) {
    return 'Прогрес: $value%';
  }

  @override
  String get raiseData => 'Додавання суми';

  @override
  String get recoveryHeadline => 'Відновлення';

  @override
  String get recoveryTooltip => 'Оговтатися від';

  @override
  String get releases => 'Релізи';

  @override
  String get reset => 'скинути';

  @override
  String get returnBack => 'Повернутися назад';

  @override
  String get roadmap => 'Мапа розвитку';

  @override
  String get saveNotification => 'Зміни збережені!';

  @override
  String get saveSettingsTooltip => 'Зберегти';

  @override
  String get saveTooltip => 'Зберегти у';

  @override
  String search(Object value) {
    return 'Показати по \'$value\' візерунку';
  }

  @override
  String get searchTooltip => 'Пошук';

  @override
  String get secureBioNotMatch =>
      'Аутентифікація не вдалася! Будь ласка, спробуйте ще раз';

  @override
  String get secureBioPromptReason =>
      'Будь ласка, пройдіть аутентифікацію, щоб продовжити';

  @override
  String get secureBioPromptTitle => 'Біометрична аутентифікація';

  @override
  String get secureOtpCode => 'Код одноразового пароля';

  @override
  String get secureOtpCodeInvalid =>
      'Неправильно! Будь ласка, візьміть новий код і введіть його';

  @override
  String get secureOtpDeactivated => 'Захист паролем вимкнено';

  @override
  String get securePassword => 'Пароль (Фраза для відновлення)';

  @override
  String get securePasswordEmpty => 'Пароль не може бути порожнім!';

  @override
  String get securePasswordNotMatch => 'Паролі не збігаються!';

  @override
  String get securePasswordRepeat => 'Повторіть пароль';

  @override
  String get securityHeadline => 'Безпека';

  @override
  String get settingsBaseHeadline => 'Основи';

  @override
  String get settingsHeadline => 'Налаштування';

  @override
  String get settingsSaved => 'Налаштування збережено!';

  @override
  String get simpleFinDescription =>
      'Імпорт залишків і операцій банків та емітентів карток США через SimpleFIN Bridge. Доступ лише для читання: платежі не виконуються.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge повернув адресу доступу без облікових даних';

  @override
  String get simpleFinToken => 'Токен налаштування SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Токен налаштування не існує або вже був використаний';

  @override
  String get simpleFinTokenInvalid =>
      'Неправильний токен налаштування SimpleFIN';

  @override
  String get simpleFinTokenTooltip =>
      'Створюється у вашому SimpleFIN Bridge (наприклад, bridge.simplefin.org) для цього застосунку; використовується лише один раз';

  @override
  String get skipFromTotals => 'Виключити із загальної кількості';

  @override
  String get skipTooltip => 'Пропустити крок(і)';

  @override
  String get sortTooltip => 'Сортувати елементи';

  @override
  String get sortingAmountAsc => 'Сума у порядку зростання';

  @override
  String get sortingAmountDesc => 'Сума у порядку спадання';

  @override
  String get sortingCreatedAtAsc => 'Створено у порядку зростання';

  @override
  String get sortingCreatedAtDesc => 'Створено у порядку спадання';

  @override
  String get sortingTitleAsc => 'Заголовок у порядку зростання';

  @override
  String get sortingTitleDesc => 'Заголовок у порядку спадання';

  @override
  String get sortingUpdatedAtAsc => 'Оновлено у порядку зростання';

  @override
  String get sortingUpdatedAtDesc => 'Оновлено у порядку спадання';

  @override
  String get spent => 'патр.';

  @override
  String get splitCancelTooltip => 'Скасувати розподіл на місяць';

  @override
  String get splitHeadline => 'Розділити рахунок';

  @override
  String get splitTooltip => 'Задекларуйте місячні ліміти';

  @override
  String get starlingDescription =>
      'Імпорт залишків і операцій рахунків Starling Bank за допомогою персонального токена доступу вашого безкоштовного облікового запису розробника. Доступ лише для читання: платежі не виконуються.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (Велика Британія)';

  @override
  String get starlingScopes =>
      'Токену бракує дозволу: створіть його з областями доступу \"account:read\", \"balance:read\" і \"transaction:read\"';

  @override
  String get starlingToken => 'Персональний токен доступу';

  @override
  String get starlingTokenSteps =>
      'Як отримати персональний токен доступу:\n1. Зареєструйтеся на developer.starlingbank.com (безкоштовно)\n2. Відкрийте Personal Access, додайте свій обліковий запис Starling і підтвердьте його в застосунку Starling\n3. Створіть токен з областями доступу \"account:read\", \"balance:read\" і \"transaction:read\"\n4. Вставте його нижче й натисніть «Підключитися»';

  @override
  String get starlingTokenTooltip =>
      'Створюється на developer.starlingbank.com у розділі Personal Access; зберігається в зашифрованому вигляді';

  @override
  String get subscription =>
      'Оскільки це проект із відкритим кодом, підписка не розблокує жодних додаткових функцій. Однак це буде інвестицією в безперервний розвиток і вдосконалення програми, а також для збереження її доступності.';

  @override
  String get subscriptionCoffee => 'Купити каву';

  @override
  String get subscriptionDonorbox => 'Підписатися через Donorbox';

  @override
  String get subscriptionGithub => 'Підписатися через GitHub';

  @override
  String get subscriptionHeadline => 'Підтримка';

  @override
  String get subscriptionPatreon => 'Підписатися через Patreon';

  @override
  String get subscriptionPaypal => 'Купити каву (PayPal)';

  @override
  String get subscriptionTooltip => 'Підтримка (спонсорство)';

  @override
  String get success => 'Вдалося';

  @override
  String get summary => 'Резюме';

  @override
  String get symbol => 'Символ';

  @override
  String get syncHeadline => 'Синхронізація простроїв';

  @override
  String get systemMode => 'Системний';

  @override
  String get tags => 'Теги';

  @override
  String get tagsEmpty => 'За вибраними тегами нічого не знайдено';

  @override
  String get tagsHeadline => 'Пошук за тегами';

  @override
  String get tagsTooltip => 'Натисніть Enter або введіть кому, щоб додати тег';

  @override
  String get tapToOpen => 'Натисніть, щоб відкрити';

  @override
  String get targetAmount => 'Цільова сума';

  @override
  String get tellerAccessToken => 'Токен доступу';

  @override
  String get tellerAccessTokenTooltip =>
      'Показується на сторінці підключення після прив’язки банку: вставте його сюди, якщо Fingrom не відкрився автоматично';

  @override
  String get tellerAppId => 'ID застосунку';

  @override
  String get tellerAppIdTooltip =>
      'Показаний у Teller Dashboard, починається з \"app_\"';

  @override
  String get tellerCertificate => 'Сертифікат (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Неправильний сертифікат: очікується PEM-блок \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Видається в Teller Dashboard (Certificates); зберігається в зашифрованому вигляді. Залиште порожнім, щоб зберегти поточний сертифікат';

  @override
  String get tellerConnectBank => 'Підключити банк';

  @override
  String get tellerConnectPage => 'Сторінка підключення';

  @override
  String get tellerConnectPageTooltip =>
      'Відкриває Teller Connect у браузері та повертає токен доступу до Fingrom';

  @override
  String get tellerDescription =>
      'Імпорт залишків і операцій банків та емітентів карток США через Teller з власним застосунком, зареєстрованим на teller.io (безкоштовний тариф дозволяє 100 реальних підключень до банків). Доступ лише для читання: платежі не виконуються.';

  @override
  String get tellerDisconnected =>
      'Підключення до банку потребує вашої уваги (наприклад, нового входу або коду підтвердження): підключіть банк знову';

  @override
  String get tellerEnvironment => 'Середовище';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Заповніть ID застосунку; сертифікат і закритий ключ потрібні для реальних банківських даних';

  @override
  String get tellerKey => 'Закритий ключ (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Неправильний закритий ключ: очікується PEM-блок \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Завантажується разом із сертифікатом; зберігається в зашифрованому вигляді. Залиште порожнім, щоб зберегти поточний ключ';

  @override
  String get tellerMissingCertificate =>
      'Teller відхилив запит без клієнтського сертифіката: завантажте сертифікат і закритий ключ або оберіть sandbox';

  @override
  String get tellerSteps =>
      'Як підключитися:\n1. Зареєструйтеся на teller.io та відкрийте Teller Dashboard\n2. Скопіюйте ID застосунку, потім створіть і завантажте сертифікат із закритим ключем (Certificates)\n3. Заповніть їх нижче й оберіть середовище (sandbox: тестові дані, вхід до банку як \"username\" з паролем \"password\")\n4. Натисніть «Підключити банк» і увійдіть до свого банку на відкритій сторінці\n5. Оберіть рахунок і категорію бюджету, потім натисніть «Імпортувати операції»';

  @override
  String get tellerUpload => 'Завантажити файл';

  @override
  String get termPrivacy => 'Політика приватності';

  @override
  String get termUse => 'Умови використання';

  @override
  String get title => 'Назва';

  @override
  String get titleAccountTooltip => 'Введіть ідентифікатор рахунку';

  @override
  String get titleBudgetTooltip => 'Введіть назву категорії бюджету';

  @override
  String get titleGoal => 'Ціль';

  @override
  String get titleGoalTooltip => 'Визначте опис цілі';

  @override
  String get to => 'до';

  @override
  String get total => 'усьго';

  @override
  String get transactionFile => 'Fingrom Файл журналу транзакцій (.log)';

  @override
  String get transferHeadline => 'Передача';

  @override
  String get transferTooltip => 'Встановіть деталі передачі';

  @override
  String get transfersHeadline => 'Переклади';

  @override
  String get typeButton => 'Кнопка';

  @override
  String get upDescription =>
      'Імпорт залишків і операцій витратних і накопичувальних рахунків Up за допомогою персонального токена доступу. Перекази між пов’язаними рахунками Up (включно з Round Ups) імпортуються як перекази. Доступ лише для читання: платежі не виконуються.';

  @override
  String get upHeadline => 'Up Banking API (Австралія)';

  @override
  String get upToken => 'Персональний токен доступу';

  @override
  String get upTokenSteps =>
      'Як отримати персональний токен доступу:\n1. Відкрийте застосунок Up і перейдіть до Data sharing → Personal Access Token (або увійдіть на api.up.com.au)\n2. Створіть токен і скопіюйте його (він починається з \"up:yeah:\"); новий токен замінює попередній\n3. Вставте його нижче й натисніть «Підключитися»\n4. Пов’яжіть усі рахунки Up (включно з накопичувальними), щоб перекази між ними імпортувалися як перекази';

  @override
  String get upTokenTooltip =>
      'Створюється в застосунку Up або на api.up.com.au; зберігається в зашифрованому вигляді. Діє лише останній токен';

  @override
  String get updateAccountTooltip => 'Змінити рахунок';

  @override
  String get updateBillTooltip => 'Змінити чек';

  @override
  String get updateBudgetTooltip => 'Змінити категорію бюджету';

  @override
  String get updateGoalTooltip => 'Змінити ціль';

  @override
  String get updatePaymentTooltip => 'Оновити платіж';

  @override
  String get username => 'Користувач (обліковий запис)';

  @override
  String get uuid => 'Унікальний ідентифікатор транзакції';

  @override
  String get validTillDate => 'Дійсний до';

  @override
  String get webDav =>
      'Веб-розподілене створення і кирування версіями (WebDav)';

  @override
  String get wiseDescription =>
      'Імпорт залишків і операцій мультивалютних рахунків Wise за допомогою персонального API-токена. Конвертації між пов’язаними балансами імпортуються як перекази. Доступ лише для читання: платежі не виконуються.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => 'Для токена немає доступних профілів Wise';

  @override
  String get wiseProfile => 'Профіль';

  @override
  String get wiseScaRequired =>
      'Wise вимагає суворої автентифікації клієнта: відкрийте виписку цього балансу в застосунку Wise і повторіть спробу';

  @override
  String get wiseToken => 'Персональний API-токен';

  @override
  String get wiseTokenSteps =>
      'Як отримати персональний API-токен:\n1. Увійдіть на wise.com у браузері (у мобільному застосунку токени не створюються)\n2. Відкрийте Налаштування → Інтеграції та інструменти → API-токени\n3. Натисніть «Додати токен», задайте назву (наприклад, Fingrom) і виберіть доступ «Лише читання»\n4. Підтвердьте двоетапною перевіркою та скопіюйте токен\n5. Вставте його нижче й натисніть «Підключитися»';

  @override
  String get wiseTokenTooltip =>
      'Створюється у Wise в розділі Налаштування → API-токени (лише для читання, якщо доступно); зберігається в зашифрованому вигляді';

  @override
  String get zoomState => 'Збільшити / Зменшити';
}
