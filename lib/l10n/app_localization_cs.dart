// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Czech (`cs`).
class AppLocalizationsCs extends AppLocalizations {
  AppLocalizationsCs([String locale = 'cs']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'O stránkách';

  @override
  String get account => 'Účet';

  @override
  String get accountFrom => 'Z účtu';

  @override
  String get accountHeadline => 'Účty';

  @override
  String get accountTo => 'Na účet';

  @override
  String get accountTooltip => 'Otevřené účty';

  @override
  String get accountType => 'Typ účtu';

  @override
  String get accountTypeTooltip => 'Vyberte typ účtu';

  @override
  String get activate => 'Aktivovat';

  @override
  String get actualData => 'Historické údaje';

  @override
  String get addAccountTooltip => 'Přidat účet';

  @override
  String get addBudgetTooltip => 'Přidat novou rozpočtovou kategorii';

  @override
  String get addGoalTooltip => 'Přidat nový cíl';

  @override
  String get addMainTooltip => 'Přidat účet , příjem nebo převod';

  @override
  String afterNDays(Object value) {
    return 'po $value dnech';
  }

  @override
  String get akahuAppToken => 'Token App ID';

  @override
  String get akahuDescription =>
      'Import zůstatků a transakcí novozélandských bank připojených k Akahu pomocí vaší vlastní bezplatné osobní aplikace. Akahu aktualizuje data z bank podle vlastního plánu (denně), takže nejnovější transakce se mohou zobrazit později. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Nový Zéland)';

  @override
  String get akahuInactive =>
      'Akahu ztratilo přístup k tomuto účtu: znovu jej připojte na my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Vyplňte token App ID a uživatelský přístupový token';

  @override
  String get akahuRefresh => 'Obnovit data';

  @override
  String get akahuRefreshed =>
      'Akahu bylo požádáno o načtení nových dat z bank: zopakujte import za několik minut (nejvýše jednou za hodinu)';

  @override
  String get akahuSteps =>
      'Jak získat tokeny:\n1. Zaregistrujte se na my.akahu.nz a připojte své banky\n2. Otevřete stránku „Developers“, přijměte podmínky pro vývojáře a nastavte vícefaktorové ověřování\n3. Zkopírujte token App ID a uživatelský přístupový token\n4. Vložte je níže a stiskněte „Připojit“';

  @override
  String get akahuTokenTooltip =>
      'Zobrazuje se na stránce „Developers“ na my.akahu.nz; ukládá se šifrovaně';

  @override
  String get akahuUserToken => 'Uživatelský přístupový token';

  @override
  String get amountFrom => 'Částka od';

  @override
  String get amountTo => 'Částka do';

  @override
  String appBuild(Object build) {
    return 'Sestavit: $build';
  }

  @override
  String get appInitHeadline => 'Inicializace projektu';

  @override
  String get appStartHeadline => 'Počáteční nastavení';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Verze: $version';
  }

  @override
  String get automationHeadline => 'Automatizace';

  @override
  String get automationTypeDays => 'po několika dnech';

  @override
  String get backTooltip => 'Vrátit zpět';

  @override
  String get balance => 'Aktuální zůstatek';

  @override
  String get balanceDate => 'Datum aktualizace zůstatku';

  @override
  String get balanceDateTooltip =>
      'Výnosy a příjmy před tímto datem zůstatek neovlivní.';

  @override
  String get balanceTooltip => 'Nastavení zůstatku';

  @override
  String get bankAccount => 'Bankovní účet';

  @override
  String get bill => 'Účet';

  @override
  String get billHeadline => 'Účty';

  @override
  String get billSetTooltip => 'Nastavit částku';

  @override
  String billSum(Object value) {
    return 'Účty: $value';
  }

  @override
  String get billTooltip => 'Otevřené účty';

  @override
  String get billTypeTooltip => '[Typ] Účet, příjem nebo převod';

  @override
  String get brightnessTheme => 'Téma jasu';

  @override
  String get btnAdd => 'Přidat';

  @override
  String get btnCancel => 'Zrušit';

  @override
  String get btnConfirm => 'Potvrdit';

  @override
  String get btnMore => 'Více na';

  @override
  String get budget => 'Kategorie rozpočtu';

  @override
  String get budgetHeadline => 'Rozpočty';

  @override
  String get budgetLimit => 'Limit na měsíc';

  @override
  String get budgetLimitHeadline => 'Úpravy limitu';

  @override
  String get budgetPositive => 'Rozpočet, obslužná funkce pro souhrn';

  @override
  String get budgetPositiveOff => 'Ignorovat záporné hodnoty';

  @override
  String get budgetPositiveOn => 'Zahrnout záporné hodnoty';

  @override
  String get budgetRelativeLimit => 'Relativní koeficient na měsíc';

  @override
  String get budgetTooltip => 'Otevřené typy rozpočtů';

  @override
  String get budgetType => 'Interval sestavování rozpočtu';

  @override
  String get budgetTypeAsIs => 'Neomezený';

  @override
  String get budgetTypeFixed => 'Pevný';

  @override
  String get budgetTypeMonth => 'měsíční';

  @override
  String get budgetTypeRelative => 'Relativní';

  @override
  String get budgetTypeWeek => 'týdenní';

  @override
  String get budgetTypeYear => 'roční';

  @override
  String get cash => 'Hotovost';

  @override
  String get chartBarRace => 'Sloupcový závod pro kategorie';

  @override
  String get chartFlow => 'Tokový graf: příjmy a výdaje podle kategorií';

  @override
  String get chartFlowCarried => 'Převedeno';

  @override
  String get chartFlowDeficit => 'Překročení';

  @override
  String get chartFlowOther => 'Ostatní';

  @override
  String get chartFlowUnspent => 'Neutraceno';

  @override
  String get chartForecast => 'Předpovědní graf';

  @override
  String get chartOHLC => 'Svíčkový graf (OHLC)';

  @override
  String get chartYtdExpense => 'YTD výdaje';

  @override
  String get clear => 'Hodnota poklesu';

  @override
  String get closeTooltip => 'Zavřít';

  @override
  String get closedAt => 'Dokončeno do data';

  @override
  String get cmpChart => 'Diagramy';

  @override
  String get cmpRecent => 'Poslední položky';

  @override
  String get cmpRecentCount => 'Velikost seznamu';

  @override
  String get coAuthor => 'author';

  @override
  String get coConsult => 'poradce';

  @override
  String get coDeveloper => 'vývojář';

  @override
  String get coNew => 'Připojte se k';

  @override
  String get coPromoter => 'promotér';

  @override
  String get coTranslator => 'překladatel';

  @override
  String get coef => 'coef.';

  @override
  String get collapse => 'Sbalit (obnovit) sekci';

  @override
  String get color => 'Barva';

  @override
  String get colorApp => 'Vlastní';

  @override
  String get colorBackground => 'Pozadí';

  @override
  String get colorDark => 'Tmavé';

  @override
  String get colorInversePrimary => 'Inverzní primární';

  @override
  String get colorInverseSurface => 'Inverzní povrch';

  @override
  String get colorLight => 'Světlý';

  @override
  String get colorOnInverseSurface => 'Na inverzním povrchu';

  @override
  String get colorOnSecondary => 'Na sekundárním';

  @override
  String get colorOnSecondaryContainer => 'Na kontejneru';

  @override
  String get colorPrimary => 'Primární';

  @override
  String get colorRestore => 'Obnovit paletu';

  @override
  String get colorSecondary => 'Sekundární';

  @override
  String get colorSystem => 'Výchozí';

  @override
  String get colorTheme => 'Palette';

  @override
  String get colorTooltip => 'Výběr barvy';

  @override
  String get colorType => 'Typ barvy';

  @override
  String get colorUser => 'Osobní';

  @override
  String columnMap(Object value) {
    return 'Mapování pro sloupec \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Výběr mapování sloupce';
  }

  @override
  String get completeGoalTooltip => 'Dokončit cíl';

  @override
  String get confirmHeader => 'Potvrzení akce';

  @override
  String get confirmTooltip => 'Jste si jisti? Tuto akci nelze vzít zpět.';

  @override
  String get contributors => 'Přispěvatelé';

  @override
  String get conversion => 'Konverze';

  @override
  String conversionMessage(Object currency) {
    return 'Převzato v $currency';
  }

  @override
  String get copiedToClipboard => 'Zkopírováno do schránky';

  @override
  String get createAccountHeader => 'Vytvořit nový účet';

  @override
  String get createAccountTooltip => 'Vytvořit nový účet';

  @override
  String get createBillHeader => 'Vytvořit novou transakci';

  @override
  String get createBillTooltip => 'Přidat nový účet';

  @override
  String get createBudgetHeader => 'Nová rozpočtová kategorie';

  @override
  String get createBudgetTooltip => 'Vytvořit novou rozpočtovou kategorii';

  @override
  String get createGoalHeader => 'Vytvořit cíl';

  @override
  String get createGoalTooltip => 'Přidat nový cíl';

  @override
  String get createIncomeTooltip => 'Přidat nový příjem';

  @override
  String get createPaymentTooltip => 'Přidat novou platbu';

  @override
  String get createTransferTooltip => 'Vytvořit převod';

  @override
  String get credit => 'Credit';

  @override
  String get creditCard => 'Kreditní karta';

  @override
  String get currency => 'Měna';

  @override
  String get currencyAddHeadline => 'Výměna měny';

  @override
  String get currencyAddTooltip => 'Přidat kurz měny';

  @override
  String get currencyDefault => 'Výchozí měna';

  @override
  String get currencyDistribution => 'Distribuce';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Směna měn: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Měny';

  @override
  String currencyIn(Object value) {
    return 'V $value';
  }

  @override
  String get currencyShort => 'Měna';

  @override
  String get currencyTooltip => 'Typ měny (kód)';

  @override
  String get currencyUpdateTooltip => 'Aktualizovat kurz měn';

  @override
  String get currentDate => 'Ukazatel aktuálního data';

  @override
  String get customAddTooltip => 'Přidat widget';

  @override
  String get customDeleteTooltip => 'Odstranění přizpůsobení';

  @override
  String get customSaveTooltip => 'Uložit přizpůsobení';

  @override
  String get customizeTooltip => 'Přizpůsobení stránky';

  @override
  String get darkMode => 'Tmavé';

  @override
  String get dateFormat => 'Formát data';

  @override
  String get dateRange => 'Rozsah dat';

  @override
  String get dateTooltip => 'Výběr data';

  @override
  String get dayMonday => 'Pondělí';

  @override
  String get daySaturday => 'Sobota';

  @override
  String get dayStartOfMonth => 'Začátek měsíce';

  @override
  String get dayStartOfWeek => 'Začátek týdne';

  @override
  String get daySunday => 'Neděle';

  @override
  String get deactivateAction => 'Deaktivovat ochranu heslem';

  @override
  String get debitCard => 'Debetní karta';

  @override
  String def(Object value) {
    return 'Výchozí hodnota pro \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Deaktivovat účet';

  @override
  String get deleteBillTooltip => 'Smazat účet';

  @override
  String get deleteBudgetTooltip => 'Deaktivovat rozpočtovou kategorii';

  @override
  String get deleteGoalTooltip => 'Odstranit cíl';

  @override
  String get deleteInvoiceTooltip => 'Smazat fakturu';

  @override
  String get deletePaymentTooltip => 'Smazat platbu';

  @override
  String get deleteTooltip => 'Smazat';

  @override
  String get deleteTransferTooltip => 'Smazat převod';

  @override
  String get deposit => 'Vklad';

  @override
  String get description => 'Popis';

  @override
  String get descriptionTooltip => 'Nastavit podrobnosti o výdajích';

  @override
  String get design => 'Režim návrhu (specifický pro kulturu)';

  @override
  String get designAsiaGeneral => 'Asie Obecné';

  @override
  String get designGermany => 'Německo';

  @override
  String get designGlobal => 'Globální';

  @override
  String get designRtlGeneral => 'Písmo zprava doleva';

  @override
  String get details => 'Podrobnosti';

  @override
  String get detailsTooltip => '****2345 - poslední 4 číslice čísla';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'hodina v am/pm (0~11)';

  @override
  String get dtDay => 'den v měsíci';

  @override
  String get dtEscape => 'escape pro text';

  @override
  String get dtHalfHour => 'hodina v dopoledních/odpoledních hodinách (1~12)';

  @override
  String get dtHour => 'hodina v den (0~23)';

  @override
  String get dtMinute => 'minuta v hodině';

  @override
  String get dtMonth => 'měsíc v roce';

  @override
  String get dtNamedDay => 'den v týdnu';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'jednoduchá uvozovka';

  @override
  String get dtSecond => 'sekunda v minutě';

  @override
  String get dtYear => 'year';

  @override
  String get editAccountHeader => 'Aktualizovat účet';

  @override
  String get editAccountTooltip => 'Upravit účet';

  @override
  String get editBillHeader => 'Aktualizovat účet';

  @override
  String get editBillTooltip => 'Upravit účet';

  @override
  String get editBudgetHeader => 'Aktualizovat kategorii rozpočtu';

  @override
  String get editBudgetTooltip => 'Upravit kategorii rozpočtu';

  @override
  String get editGoalHeader => 'Aktualizovat cíl';

  @override
  String get editGoalTooltip => 'Upravit cíl';

  @override
  String get editInvoiceTooltip => 'Upravit fakturu';

  @override
  String get editPaymentTooltip => 'Upravit platbu';

  @override
  String get editTooltip => 'Upravit';

  @override
  String get editTransferTooltip => 'Upravit převod';

  @override
  String get enableBankingAppId => 'ID aplikace';

  @override
  String get enableBankingBank => 'Banka';

  @override
  String get enableBankingCode => 'Adresa stránky po autorizaci';

  @override
  String get enableBankingCodeTooltip =>
      'Potvrďte přístup v bance, poté zkopírujte adresu z prohlížeče a vložte ji sem';

  @override
  String get enableBankingCountry => 'Země (kód ISO, např. CZ)';

  @override
  String get enableBankingDescription =>
      'Import zůstatků a transakcí evropských bank přes Enable Banking API (PSD2) s vlastní aplikací registrovanou na enablebanking.com. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Vyplňte ID aplikace, soukromý klíč, URL přesměrování a zemi';

  @override
  String get enableBankingKey => 'Soukromý klíč (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Neplatný soukromý klíč: očekává se blok PEM \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Neplatný soukromý klíč: očekává se klíč RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Vytváří se s aplikací v Enable Banking Control Panel; uložen šifrovaně. Ponechte prázdné pro zachování uloženého klíče';

  @override
  String get enableBankingLoadBanks => 'Načíst banky';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking nevrátil stránku autorizace';

  @override
  String get enableBankingNoCode => 'V adrese nebyl nalezen autorizační kód';

  @override
  String get enableBankingRedirect => 'URL přesměrování';

  @override
  String get enableBankingRedirectTooltip =>
      'Registrována pro aplikaci; banka se na ni po autorizaci vrátí';

  @override
  String get enableBankingStateMismatch =>
      'Adresa patří k jiné autorizaci, připojte se znovu';

  @override
  String get encryptionMode => 'Šifrování dat';

  @override
  String error(Object value) {
    return 'Chyba: $value';
  }

  @override
  String get errorExpired => 'Platnost karty vypršela';

  @override
  String get errorNegative => 'Nemůže být záporná! Prosím, opravte chybu';

  @override
  String get example => 'Příklad:';

  @override
  String get expand => 'Rozbalit oddíl';

  @override
  String get expense => 'Výše výdajů';

  @override
  String get expenseDateTime => 'Účtováno při';

  @override
  String get expenseHeadline => 'Výdaje';

  @override
  String get expenseTransfer => 'Částka převodu';

  @override
  String exportFile(Object value) {
    return 'Exportovat jako soubor .$value';
  }

  @override
  String get exportFileHint =>
      'Výdaje a příjmy se uloží do tabulky, jeden list na měsíc';

  @override
  String get exportToFile => 'Export do souboru';

  @override
  String get failData => 'Odečtená částka';

  @override
  String get finTsApproved => 'Schváleno v bankovní aplikaci';

  @override
  String get finTsBankCode => 'Kód banky (BLZ)';

  @override
  String get finTsCustomerId => 'ID zákazníka (pokud se liší od ID uživatele)';

  @override
  String get finTsDescription =>
      'Import zůstatků a transakcí z bank podporujících FinTS 4.1 (PIN/TAN). Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Vyplňte URL serveru, kód banky, ID uživatele a registrační číslo produktu';

  @override
  String finTsLoginChanged(Object value) {
    return 'Banka změnila přihlašovací údaje, aktualizujte ID uživatele nebo ID zákazníka: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Banka odmítla předchozí přihlášení: $value. Zkusit znovu se zadaným PINem?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Použije se pouze pro tuto relaci a nikdy se neukládá';

  @override
  String get finTsProductId => 'Registrační číslo produktu';

  @override
  String get finTsProductIdTooltip =>
      'Vydává Deutsche Kreditwirtschaft výrobci aplikace';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Ověření transakce (TAN)';

  @override
  String get finTsTanMedium => 'Vyberte médium TAN';

  @override
  String get finTsTanMethod => 'Vyberte metodu TAN';

  @override
  String get finTsUrl => 'URL serveru FinTS banky';

  @override
  String get finTsUserId => 'ID uživatele (přihlášení)';

  @override
  String get finTsVersion => 'Verze protokolu';

  @override
  String get finTsWebUnsupported =>
      'Servery bank neumožňují přístup z prohlížeče. Použijte desktopovou nebo mobilní aplikaci.';

  @override
  String get flowTypeInvoice => 'Faktura';

  @override
  String get flowTypeTooltip => 'Typ částky: Účet, faktura';

  @override
  String get forecastData => 'Předpověď';

  @override
  String get from => 'z';

  @override
  String get goNextTooltip => 'Přejít na další';

  @override
  String get goalHeadline => 'Cíle';

  @override
  String goalProfit(Object value) {
    return 'Cíle Cíl: $value';
  }

  @override
  String get goalProfitTooltip => 'Zisk vs Cílová hodnota cílů';

  @override
  String get goalTooltip => 'Otevřené cíle';

  @override
  String get hasEncrypted => 'Jednou nastavené nelze změnit';

  @override
  String get helpTooltip => '[Nápověda] Zobrazit popis této stránky';

  @override
  String get homeHeadline => 'Úvodní stránka';

  @override
  String get homeTooltip => 'Zpět na hlavní stránku';

  @override
  String get hour => 'Hodina';

  @override
  String get icon => 'Ikonka';

  @override
  String get iconTooltip => 'Vybrat ikonu';

  @override
  String get ignoreTooltip => 'Ignorovat';

  @override
  String get importAppHint =>
      'Exportujte transakce do souboru CSV v jiné aplikaci a poté zde soubor vyberte';

  @override
  String get importFileHint =>
      'Vyberte soubor s transakcemi nebo bankovní výpis a poté přiřaďte jeho sloupce';

  @override
  String importFormatMismatch(Object value) {
    return 'Soubor nevypadá jako export z $value';
  }

  @override
  String get importFromApp => 'Import z jiné aplikace';

  @override
  String get importFromFile => 'Import ze souboru';

  @override
  String get importHeadline => 'Import / export';

  @override
  String importNotImported(Object value) {
    return 'Neimportováno (převody, plánované nebo prázdné): $value';
  }

  @override
  String get income => 'Výše příjmu';

  @override
  String get incomeHeadline => 'Příjem';

  @override
  String get incomeHealth => 'Radar stavu příjmů';

  @override
  String get incomeTooltip => 'Nastavení podrobností o příjmech';

  @override
  String get integrationAccessDenied =>
      'Přístup byl odvolán nebo jsou přihlašovací údaje nesprávné';

  @override
  String get integrationConnect => 'Připojit';

  @override
  String get integrationDateFrom => 'Importovat transakce od';

  @override
  String get integrationDefaultBudgetCategory => 'Výchozí kategorie rozpočtu';

  @override
  String get integrationDisconnect => 'Odpojit';

  @override
  String get integrationForget => 'Zapomenout přístup';

  @override
  String get integrationHeadline => 'Integrace';

  @override
  String integrationHttpError(Object value) {
    return 'Služba odpověděla chybou (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Povoleny jsou pouze zabezpečené adresy (HTTPS)';

  @override
  String get integrationImport => 'Importovat transakce';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Importováno: $added, přeskočeno jako existující: $skipped, čekající (neimportováno): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Neplatná částka: $value';
  }

  @override
  String get integrationNoAccounts => 'Banka neposkytla žádné účty';

  @override
  String get integrationPaymentRequired => 'Služba vyžaduje za přístup platbu';

  @override
  String get integrationSelectTarget =>
      'Vyberte účet a kategorii rozpočtu pro import';

  @override
  String integrationServiceError(Object value) {
    return 'Hlášení služby: $value';
  }

  @override
  String get integrationUnexpectedResponse => 'Neočekávaná odpověď služby';

  @override
  String get investecApiKey => 'Klíč API';

  @override
  String get investecClientId => 'ID klienta';

  @override
  String get investecCredentialsTooltip =>
      'Vytváří se v Investec Online v Investec Developer → API keys; ukládá se šifrovaně';

  @override
  String get investecDescription =>
      'Import zůstatků a transakcí účtů Investec Private Banking (Jihoafrická republika) přes Programmable Banking API s vlastními klíči API. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (Jihoafrická republika)';

  @override
  String get investecIncomplete => 'Vyplňte ID klienta, tajný klíč a klíč API';

  @override
  String get investecSandbox => 'Sandbox (testovací data)';

  @override
  String get investecSecret => 'Tajný klíč';

  @override
  String get investecSteps =>
      'Jak získat klíče API:\n1. Přihlaste se do Investec Online a zaregistrujte se do Investec Developer (Programmable Banking)\n2. Otevřete API keys a vytvořte klíč s přístupem k účtům a transakcím\n3. Potvrďte jej dvoufázovým ověřením a zkopírujte ID klienta, tajný klíč a klíč API\n4. Vložte je níže a stiskněte „Připojit“';

  @override
  String get invoiceHeadline => 'Faktury';

  @override
  String invoiceSum(Object value) {
    return 'Faktury: $value';
  }

  @override
  String get isCleaned => 'Odstranit existující údaje';

  @override
  String get isCreated => 'Již vytvořeno, postupujte podle dalších kroků!';

  @override
  String get isEncrypted => 'Soubor je zašifrovaný (ve výchozím nastavení)';

  @override
  String get isRequired => 'požadováno';

  @override
  String get language => 'Jazyk';

  @override
  String get left => 'vlevo';

  @override
  String get lightMode => 'Světlo';

  @override
  String get link => 'Jednotný vyhledávač zdrojů (URL)';

  @override
  String get managerHeadline => 'Správce';

  @override
  String get mcpCopyCommand => 'Kopírovat příkaz pro Claude Code';

  @override
  String get mcpCopyConfig => 'Kopírovat konfiguraci JSON';

  @override
  String get mcpDescription =>
      'Umožněte AI asistentům, jako je Claude, číst vaše účty, rozpočty, cíle a transakce přes Model Context Protocol. Server běží uvnitř této aplikace a přijímá připojení pouze z tohoto počítače s přístupovým tokenem níže. Je jen pro čtení, pokud nepovolíte přidávání transakcí.';

  @override
  String get mcpEnable => 'Spustit MCP server';

  @override
  String get mcpHeadline => 'AI asistenti (MCP)';

  @override
  String get mcpPort => 'Port';

  @override
  String get mcpPortInvalid => 'Port musí být číslo od 1024 do 65535';

  @override
  String get mcpPrivacy =>
      'Co asistent přečte, je odesláno jeho poskytovateli. Když server nepoužíváte, vypněte jej.';

  @override
  String get mcpResetToken => 'Nový token';

  @override
  String get mcpToken => 'Přístupový token';

  @override
  String get mcpUrl => 'Adresa serveru';

  @override
  String get mcpWrite => 'Povolit přidávání výdajů, příjmů a převodů';

  @override
  String get mcpWriteHint =>
      'Asistent může zaznamenávat nové transakce; existující se nikdy nemění. Pro použití asistenta znovu připojte';

  @override
  String get meaning => 'Význam';

  @override
  String get metricsHeadline => 'Metriky';

  @override
  String get metricsTooltip => 'Metriky';

  @override
  String get milestones => 'Milníky';

  @override
  String get minute => 'Minuta';

  @override
  String get missingContent => 'Soubor nelze zpracovat (buď zrušen)';

  @override
  String get monobankCreateAccount => 'Vytvořit účet';

  @override
  String get monobankDescription =>
      'Import zůstatků a transakcí karet a pokladniček monobank pomocí osobního tokenu. monobank povoluje jeden požadavek za minutu: import dlouhého období trvá několik minut. Přístup pouze pro čtení: žádné platby se neprovádějí.';

  @override
  String get monobankHeadline => 'monobank Personal API (Ukrajina)';

  @override
  String get monobankJar => 'Pokladnička';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Načítání výpisů: $done z $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank povoluje jeden požadavek za minutu: další za $value s';
  }

  @override
  String get monobankToken => 'Osobní token';

  @override
  String get monobankTokenSteps =>
      'Jak získat osobní token:\n1. Otevřete api.monobank.ua v prohlížeči\n2. Naskenujte QR kód v aplikaci monobank a potvrďte přístup\n3. Zkopírujte token ze stránky\n4. Vložte jej níže a stiskněte „Připojit“\n5. Propojte každou kartu nebo pokladničku s účtem (nebo jej vytvořte) a importujte';

  @override
  String get monobankTokenTooltip =>
      'Vydává se na api.monobank.ua po naskenování QR kódu v aplikaci monobank; uložen šifrovaně';

  @override
  String get monzoApprove =>
      'Schvalte přístup v aplikaci Monzo a poté znovu stiskněte „Připojit“';

  @override
  String get monzoClientId => 'ID klienta';

  @override
  String get monzoClientSecret => 'Tajný klíč klienta';

  @override
  String get monzoClientSecretTooltip =>
      'Zobrazen u klienta OAuth na developers.monzo.com; uložen šifrovaně. Ponechte prázdné pro zachování uloženého klíče';

  @override
  String get monzoCode => 'Adresa stránky po přihlášení';

  @override
  String get monzoCodeTooltip =>
      'Pokud se Fingrom neotevřel automaticky, zkopírujte adresu z prohlížeče a vložte ji sem';

  @override
  String get monzoDescription =>
      'Import zůstatků a transakcí účtů Monzo s vlastním klientem OAuth registrovaným na developers.monzo.com (pouze pro osobní použití). Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get monzoExpired => 'Přístup k Monzo vypršel: připojte se znovu';

  @override
  String monzoFullHistory(Object value) {
    return 'Úplná historie je dostupná do $value: zvolte dřívější datum a importujte hned. Později Monzo poskytuje jen posledních 90 dní';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Spojené království)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo poskytuje jen posledních 90 dní: transakce se importují od $value';
  }

  @override
  String get monzoIncomplete =>
      'Vyplňte ID klienta, tajný klíč klienta a URL přesměrování';

  @override
  String get monzoRedirect => 'URL přesměrování';

  @override
  String get monzoRedirectTooltip =>
      'Nastavte přesně tuto adresu pro klienta OAuth; Monzo se na ni po přihlášení vrátí';

  @override
  String get monzoSteps =>
      'Jak se připojit:\n1. Přihlaste se na developers.monzo.com e-mailem svého účtu Monzo\n2. Otevřete Clients → New OAuth Client, zvolte „Confidential“ a nastavte URL přesměrování uvedenou níže\n3. Zkopírujte ID klienta a tajný klíč klienta, vložte je níže a stiskněte „Připojit“\n4. Otevřete odkaz zaslaný e-mailem, schvalte přístup v aplikaci Monzo a znovu stiskněte „Připojit“\n5. Importujte ihned: úplná historie je dostupná jen 5 minut po schválení, později jen posledních 90 dní';

  @override
  String get navigationTooltip => 'Otevřít hlavní nabídku';

  @override
  String netProfit(Object value) {
    return 'Zisk: $value';
  }

  @override
  String get noChartData =>
      'Chybí údaje (nebo jich není dostatek), aby se zobrazily';

  @override
  String get notificationAccessSettings => 'Přístup k oznámením';

  @override
  String get notificationAccessSteps =>
      'Jak udělit přístup:\n1. Stiskněte \"Udělit přístup\" pro otevření nastavení systému\n2. Povolte aplikaci Fingrom číst oznámení\n3. Pokud Android hlásí omezené nastavení: otevřete informace o aplikaci Fingrom → ⋮ → \"Povolit omezená nastavení\" a zkuste to znovu\n4. Vraťte se do Fingrom a vyberte aplikace, jejichž oznámení se mají číst';

  @override
  String get notificationAccounts => 'Klíčová slova účtů';

  @override
  String get notificationAccountsTooltip =>
      'Slova, podle kterých se v oznámení pozná účet (poslední číslice karty, název peněženky): napište slovo a stiskněte Enter pro přidání. Jinak se použije výchozí účet aplikace';

  @override
  String get notificationApps => 'Aplikace, jejichž oznámení se čtou';

  @override
  String notificationAutoImported(Object value) {
    return 'Přidáno z oznámení: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Rozpoznaná oznámení se přidávají bez potvrzení: ihned, když Fingrom běží, jinak při příštím spuštění. Nerozpoznaná čekají na kontrolu';

  @override
  String get notificationBalance => 'Klíčová slova zůstatku';

  @override
  String get notificationBalanceTooltip =>
      'Slova před částkou, která se má ignorovat (zůstatek, limit): napište slovo a stiskněte Enter pro přidání';

  @override
  String notificationCaptured(Object value) {
    return 'Zachycená oznámení: $value';
  }

  @override
  String get notificationClear => 'Vymazat zachycená';

  @override
  String get notificationCurrencyTooltip =>
      'Částky bez měny (např. Debit 20.00) se berou v této měně';

  @override
  String get notificationDefaultAccount => 'Výchozí účet';

  @override
  String get notificationDescription =>
      'Vytvářejte transakce z oznámení bankovních a platebních aplikací v tomto zařízení. Čtou se pouze oznámení vybraných aplikací a zůstávají v zařízení až do importu. Částka a měna se rozpoznají automaticky.';

  @override
  String get notificationGrant => 'Udělit přístup';

  @override
  String get notificationIncome => 'Klíčová slova příjmu';

  @override
  String get notificationIncomeTooltip =>
      'Slova, která označují oznámení jako příjem: napište slovo a stiskněte Enter pro přidání';

  @override
  String get notificationMerchant => 'Označení obchodníka';

  @override
  String get notificationMerchantTooltip =>
      'Slova, za kterými následuje dvojtečka a obchodník (Místo: Obchod): napište slovo a stiskněte Enter pro přidání';

  @override
  String get notificationNoApps =>
      'Zatím nebyla přijata žádná oznámení: aplikace se zde zobrazí poté, co odešlou oznámení';

  @override
  String get notificationUnparsed => 'Nerozpoznáno';

  @override
  String get notifyHeadline => 'Parser oznámení';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Prioritní pořadí';

  @override
  String get orderUnpin => 'Zobecněné pořadí';

  @override
  String get outputFile => 'Místo určení souboru';

  @override
  String get parseFile => 'Parsování souboru';

  @override
  String get password => 'Heslo';

  @override
  String get path => 'Název souboru (k uložení nebo načtení z něj)';

  @override
  String get paymentType => 'Interval platby';

  @override
  String get paymentsHeadline => 'Opakující se platby';

  @override
  String get pearDisabled => '-- zakázáno --';

  @override
  String get pearLoading => 'Probíhá...';

  @override
  String get peerAccept => 'akceptovat';

  @override
  String get peerAction => 'Akce';

  @override
  String get peerClosed => 'ukončeno';

  @override
  String get peerConnect => 'Připojit zařízení';

  @override
  String get peerConnectBtn => 'připojit';

  @override
  String get peerDelete => 'odstranit';

  @override
  String get peerDevice => 'Připojená zařízení';

  @override
  String get peerId => 'Identifikátor vašeho zařízení pro připojení';

  @override
  String get peerOffline => 'offline';

  @override
  String get peerOnline => 'připojené';

  @override
  String get peerOtherId => 'Identifikátor zařízení pro připojení';

  @override
  String get peerPending => 'čeká na';

  @override
  String get peerPing => 'ping';

  @override
  String get peerSent => 'Data jsou přenášena do připojených zařízení';

  @override
  String get peerStatus => 'Stav';

  @override
  String get peerSync => 'Přenos dat';

  @override
  String pickFile(Object value) {
    return 'Vybrat soubor .$value';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Zobrazeno v Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Připojit banku';

  @override
  String get plaidCountries => 'Země';

  @override
  String get plaidCountriesTooltip =>
      'ISO kódy zemí vašich bank oddělené čárkami (např. US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Import zůstatků a transakcí bank v USA, Kanadě, Spojeném království a Evropě přes Plaid s vlastními klíči z Plaid Dashboard (bezplatný tarif Trial umožňuje 10 skutečných připojení k bankám). Secret zůstává v tomto zařízení. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get plaidDisconnected =>
      'Připojení k bance vyžaduje vaši pozornost (např. nové přihlášení nebo obnovení souhlasu): připojte banku znovu';

  @override
  String get plaidEnvironment => 'Prostředí';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Vyplňte Client ID, secret a země';

  @override
  String get plaidLinkOpened =>
      'Přihlaste se do banky na otevřené stránce Plaid a poté se vraťte do Fingrom';

  @override
  String get plaidLinkPending =>
      'Na otevřené stránce Plaid zatím nebyla připojena žádná banka: dokončete ji, nebo znovu stiskněte „Připojit banku“';

  @override
  String get plaidNoItems =>
      'Zatím není připojena žádná banka: stiskněte „Připojit banku“';

  @override
  String get plaidNotReady =>
      'Plaid stále načítá transakce z banky: zkuste to znovu za několik minut';

  @override
  String get plaidSecret => 'Secret';

  @override
  String get plaidSecretTooltip =>
      'Secret zvoleného prostředí; uložen šifrovaně. Ponechte prázdné pro zachování uloženého';

  @override
  String get plaidSteps =>
      'Jak připojit:\n1. Zaregistrujte se na dashboard.plaid.com (pro bezplatný tarif Trial zvolte „Personal use“)\n2. Zkopírujte Client ID a secret prostředí (Developers → Keys)\n3. Vyplňte je níže spolu se zeměmi vašich bank (sandbox: testovací data, přihlášení do banky jako „user_good“ s heslem „pass_good“)\n4. Stiskněte „Připojit banku“ a přihlaste se do banky na otevřené stránce Plaid; po návratu do Fingrom stiskněte „Připojit“, pokud se účty nezobrazí\n5. Vyberte účet a kategorii rozpočtu a poté stiskněte „Importovat transakce“';

  @override
  String pongStatus(Object uuid) {
    return 'Přijatý požadavek z $uuid';
  }

  @override
  String get privatBankAdd => 'Přidat účet';

  @override
  String get privatBankDescription =>
      'Import zůstatků a transakcí podnikatelských účtů (OSVČ a firem) z Privat24 for Business pomocí tokenu Autoclient. Osobní účty API nepodporuje. Přístup je pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (Ukrajina)';

  @override
  String get privatBankIban => 'IBAN účtu';

  @override
  String get privatBankIbanInvalid => 'Zadejte ukrajinský IBAN: UA a 27 číslic';

  @override
  String get privatBankIbanTooltip =>
      'API neposkytuje seznam účtů: přidejte IBAN účtů jeden po druhém';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank připravuje výpisy (fáze $value): zkuste to znovu za několik minut';
  }

  @override
  String get privatBankRemove => 'Odebrat účet';

  @override
  String get privatBankToken => 'Token Autoclient';

  @override
  String get privatBankTokenSteps =>
      'Jak získat token Autoclient:\n1. Přihlaste se do Privat24 for Business\n2. Otevřete Integrace (Autoclient)\n3. Aktivujte ji a zkopírujte token\n4. Vložte jej níže a stiskněte „Připojit“\n5. Přidejte IBAN účtů k importu';

  @override
  String get privatBankTokenTooltip =>
      'Vydává se v Privat24 for Business v sekci Integrace (Autoclient); uloženo šifrovaně';

  @override
  String get processIsFinished => 'Dokončeno!';

  @override
  String progress(Object value) {
    return 'Pokrok: $value%';
  }

  @override
  String get raiseData => 'Přidání částky';

  @override
  String get recoveryHeadline => 'Obnovení';

  @override
  String get recoveryTooltip => 'Obnovení z';

  @override
  String get releases => 'Uvolňuje';

  @override
  String get reset => 'resetovat';

  @override
  String get returnBack => 'Vrátit zpět';

  @override
  String get roadmap => 'Plán cesty';

  @override
  String get saveNotification => 'Změny uloženy!';

  @override
  String get saveSettingsTooltip => 'Uložit';

  @override
  String get saveTooltip => 'Uložit do';

  @override
  String search(Object value) {
    return 'Zobrazit podle vzoru \'$value\'';
  }

  @override
  String get searchTooltip => 'Vyhledávání';

  @override
  String get secureBioNotMatch =>
      'Ověření se nezdařilo! Zkuste to prosím znovu';

  @override
  String get secureBioPromptReason => 'Pro pokračování se prosím ověřte';

  @override
  String get secureBioPromptTitle => 'Biometrické ověření';

  @override
  String get secureOtpCode => 'Jednorázové heslo';

  @override
  String get secureOtpCodeInvalid =>
      'Neplatné! Získejte nový kód a zadejte jej.';

  @override
  String get secureOtpDeactivated => 'Ochrana heslem je deaktivována';

  @override
  String get securePassword => 'Heslo (obnovovací fráze)';

  @override
  String get securePasswordEmpty => 'Heslo nesmí být prázdné!';

  @override
  String get securePasswordNotMatch => 'Hesla se neshodují!';

  @override
  String get securePasswordRepeat => 'Opakování hesla';

  @override
  String get securityHeadline => 'Bezpečnost';

  @override
  String get settingsBaseHeadline => 'Základy';

  @override
  String get settingsHeadline => 'Nastavení';

  @override
  String get settingsSaved => 'Nastavení uloženo!';

  @override
  String get simpleFinDescription =>
      'Import zůstatků a transakcí amerických bank a vydavatelů karet přes SimpleFIN Bridge. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge vrátil přístupovou adresu bez přihlašovacích údajů';

  @override
  String get simpleFinToken => 'Instalační token SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Instalační token neexistuje nebo již byl použit';

  @override
  String get simpleFinTokenInvalid => 'Neplatný instalační token SimpleFIN';

  @override
  String get simpleFinTokenTooltip =>
      'Vytváří se ve vašem SimpleFIN Bridge (např. bridge.simplefin.org) pro tuto aplikaci; lze jej použít pouze jednou';

  @override
  String get skipFromTotals => 'Vyloučit ze součtů';

  @override
  String get skipTooltip => 'Vynechat krok(y)';

  @override
  String get sortTooltip => 'Seřadit položky';

  @override
  String get sortingAmountAsc => 'Částka vzestupně';

  @override
  String get sortingAmountDesc => 'Částka sestupně';

  @override
  String get sortingCreatedAtAsc => 'Datum vytvoření vzestupně';

  @override
  String get sortingCreatedAtDesc => 'Datum vytvoření sestupně';

  @override
  String get sortingTitleAsc => 'Název vzestupně';

  @override
  String get sortingTitleDesc => 'Název sestupně';

  @override
  String get sortingUpdatedAtAsc => 'Datum aktualizace vzestupně';

  @override
  String get sortingUpdatedAtDesc => 'Datum aktualizace sestupně';

  @override
  String get spent => 'strávil';

  @override
  String get splitCancelTooltip => 'Zrušit rozdělení na měsíce';

  @override
  String get splitHeadline => 'Rozdělit účet';

  @override
  String get splitTooltip => 'Vyhlášení limitů za měsíc';

  @override
  String get starlingDescription =>
      'Import zůstatků a transakcí účtů Starling Bank pomocí osobního přístupového tokenu z vašeho bezplatného vývojářského účtu. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get starlingHeadline =>
      'Starling Bank Personal Access (Spojené království)';

  @override
  String get starlingScopes =>
      'Tokenu chybí oprávnění: vytvořte jej s rozsahy \"account:read\", \"balance:read\" a \"transaction:read\"';

  @override
  String get starlingToken => 'Osobní přístupový token';

  @override
  String get starlingTokenSteps =>
      'Jak získat osobní přístupový token:\n1. Zaregistrujte se na developer.starlingbank.com (zdarma)\n2. Otevřete Personal Access, přidejte svůj účet Starling a schvalte jej v aplikaci Starling\n3. Vytvořte token s rozsahy \"account:read\", \"balance:read\" a \"transaction:read\"\n4. Vložte jej níže a stiskněte „Připojit“';

  @override
  String get starlingTokenTooltip =>
      'Vytváří se na developer.starlingbank.com v sekci Personal Access; ukládá se šifrovaně';

  @override
  String get subscription =>
      'Jelikož se jedná o projekt s otevřeným zdrojovým kódem, předplatné neodemkne žádné další funkce. Sloužilo by však jako investice do neustálého vývoje a zlepšování aplikace a k zachování její dostupnosti.';

  @override
  String get subscriptionCoffee => 'Koupit kávu';

  @override
  String get subscriptionDonorbox => 'Předplatné prostřednictvím Donorboxu';

  @override
  String get subscriptionGithub => 'Přihlásit se přes GitHub';

  @override
  String get subscriptionHeadline => 'Sponzorství';

  @override
  String get subscriptionPatreon => 'Přihlásit se přes Patreon';

  @override
  String get subscriptionPaypal => 'Koupit kávu (PayPal)';

  @override
  String get subscriptionTooltip => 'Podpořte (sponzorství)';

  @override
  String get success => 'Úspěšný';

  @override
  String get summary => 'Shrnutí';

  @override
  String get symbol => 'Symbol';

  @override
  String get syncHeadline => 'Synchronizační zařízení';

  @override
  String get systemMode => 'Systém';

  @override
  String get tags => 'Štítky';

  @override
  String get tagsEmpty => 'Pro vybrané štítky nebylo nic nalezeno';

  @override
  String get tagsHeadline => 'Hledat podle štítků';

  @override
  String get tagsTooltip =>
      'Stiskněte Enter nebo napište čárku pro přidání štítku';

  @override
  String get tapToOpen => 'Klepnutím otevřete';

  @override
  String get targetAmount => 'Cílová částka';

  @override
  String get tellerAccessToken => 'Přístupový token';

  @override
  String get tellerAccessTokenTooltip =>
      'Zobrazí se na stránce připojení po propojení banky: vložte jej sem, pokud se Fingrom neotevřel automaticky';

  @override
  String get tellerAppId => 'ID aplikace';

  @override
  String get tellerAppIdTooltip =>
      'Zobrazeno v Teller Dashboard, začíná na \"app_\"';

  @override
  String get tellerCertificate => 'Certifikát (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Neplatný certifikát: očekává se blok PEM \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Vydává se v Teller Dashboard (Certificates); uložen šifrovaně. Ponechte prázdné pro zachování uloženého certifikátu';

  @override
  String get tellerConnectBank => 'Připojit banku';

  @override
  String get tellerConnectPage => 'Stránka připojení';

  @override
  String get tellerConnectPageTooltip =>
      'Otevře Teller Connect v prohlížeči a vrátí přístupový token do Fingrom';

  @override
  String get tellerDescription =>
      'Import zůstatků a transakcí amerických bank a vydavatelů karet přes Teller s vlastní aplikací registrovanou na teller.io (bezplatný tarif umožňuje 100 skutečných připojení k bankám). Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get tellerDisconnected =>
      'Připojení k bance vyžaduje vaši pozornost (např. nové přihlášení nebo potvrzovací kód): připojte banku znovu';

  @override
  String get tellerEnvironment => 'Prostředí';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Vyplňte ID aplikace; certifikát a soukromý klíč jsou nutné pro skutečná bankovní data';

  @override
  String get tellerKey => 'Soukromý klíč (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Neplatný soukromý klíč: očekává se blok PEM \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Stahuje se spolu s certifikátem; uložen šifrovaně. Ponechte prázdné pro zachování uloženého klíče';

  @override
  String get tellerMissingCertificate =>
      'Teller odmítl požadavek bez klientského certifikátu: nahrajte certifikát a soukromý klíč, nebo zvolte sandbox';

  @override
  String get tellerSteps =>
      'Jak se připojit:\n1. Zaregistrujte se na teller.io a otevřete Teller Dashboard\n2. Zkopírujte ID aplikace, poté vytvořte a stáhněte certifikát s jeho soukromým klíčem (Certificates)\n3. Vyplňte je níže a zvolte prostředí (sandbox: testovací data, přihlaste se do banky jako \"username\" s heslem \"password\")\n4. Stiskněte „Připojit banku“ a přihlaste se do své banky na otevřené stránce\n5. Vyberte účet a kategorii rozpočtu a stiskněte „Importovat transakce“';

  @override
  String get tellerUpload => 'Nahrát soubor';

  @override
  String get termPrivacy => 'Zásady ochrany osobních údajů';

  @override
  String get termUse => 'Podmínky používání';

  @override
  String get title => 'Název';

  @override
  String get titleAccountTooltip => 'Zadejte identifikátor účtu';

  @override
  String get titleBudgetTooltip => 'Zadejte název rozpočtové kategorie';

  @override
  String get titleGoal => 'Cíl';

  @override
  String get titleGoalTooltip => 'Definujte popis cíle';

  @override
  String get to => 'na';

  @override
  String get total => 'celkem';

  @override
  String get transactionFile => 'Soubor protokolu transakcí Fingrom (.log)';

  @override
  String get transferHeadline => 'Přenos';

  @override
  String get transferTooltip => 'Nastavit podrobnosti o přenosu';

  @override
  String get transfersHeadline => 'Převody';

  @override
  String get typeButton => 'Tlačítko';

  @override
  String get upDescription =>
      'Import zůstatků a transakcí výdajových a spořicích účtů Up pomocí osobního přístupového tokenu. Převody mezi propojenými účty Up (včetně Round Ups) se importují jako převody. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get upHeadline => 'Up Banking API (Austrálie)';

  @override
  String get upToken => 'Osobní přístupový token';

  @override
  String get upTokenSteps =>
      'Jak získat osobní přístupový token:\n1. Otevřete aplikaci Up a přejděte do Data sharing → Personal Access Token (nebo se přihlaste na api.up.com.au)\n2. Vytvořte token a zkopírujte jej (začíná na \"up:yeah:\"); nový token nahrazuje předchozí\n3. Vložte jej níže a stiskněte „Připojit“\n4. Propojte všechny účty Up (včetně spořicích), aby se převody mezi nimi importovaly jako převody';

  @override
  String get upTokenTooltip =>
      'Vytváří se v aplikaci Up nebo na api.up.com.au; ukládá se šifrovaně. Platný je pouze nejnovější token';

  @override
  String get updateAccountTooltip => 'Aktualizovat účet';

  @override
  String get updateBillTooltip => 'Aktualizovat účet';

  @override
  String get updateBudgetTooltip => 'Aktualizovat rozpočtovou kategorii';

  @override
  String get updateGoalTooltip => 'Aktualizovat cíl';

  @override
  String get updatePaymentTooltip => 'Aktualizovat platbu';

  @override
  String get username => 'Uživatelské jméno (účet)';

  @override
  String get uuid => 'Jedinečný identifikátor transakce';

  @override
  String get validTillDate => 'Platný termín';

  @override
  String get webDav => 'Webové distribuované autorizace a verzování (WebDav)';

  @override
  String get wiseDescription =>
      'Import zůstatků a transakcí víceměnových účtů Wise pomocí osobního tokenu API. Převody měn mezi propojenými zůstatky se importují jako převody. Přístup pouze pro čtení: neprovádějí se žádné platby.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles =>
      'Pro token nejsou k dispozici žádné profily Wise';

  @override
  String get wiseProfile => 'Profil';

  @override
  String get wiseScaRequired =>
      'Wise vyžaduje silné ověření klienta: otevřete výpis tohoto zůstatku v aplikaci Wise a zkuste to znovu';

  @override
  String get wiseToken => 'Osobní token API';

  @override
  String get wiseTokenSteps =>
      'Jak získat osobní token API:\n1. Přihlaste se na wise.com v prohlížeči (v mobilní aplikaci tokeny vytvořit nelze)\n2. Otevřete Nastavení → Integrace a nástroje → Tokeny API\n3. Zvolte „Přidat nový token“, pojmenujte jej (např. Fingrom) a vyberte přístup „Pouze pro čtení“\n4. Potvrďte dvoufázovým ověřením a zkopírujte token\n5. Vložte jej níže a stiskněte „Připojit“';

  @override
  String get wiseTokenTooltip =>
      'Vytváří se ve Wise v Nastavení → Tokeny API (pouze pro čtení, je-li k dispozici); ukládá se šifrovaně';

  @override
  String get zoomState => 'Přiblížení / oddálení';
}
