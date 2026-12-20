// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Despre';

  @override
  String get account => 'Cont';

  @override
  String get accountFrom => 'De la cont';

  @override
  String get accountHeadline => 'Conturi';

  @override
  String get accountTo => 'La cont';

  @override
  String get accountTooltip => 'Conturi deschise';

  @override
  String get accountType => 'Tip cont';

  @override
  String get accountTypeTooltip => 'Alegeți tipul de cont';

  @override
  String get activate => 'Activați';

  @override
  String get actualData => 'Date istorice';

  @override
  String get addAccountTooltip => 'Adăugați cont';

  @override
  String get addBudgetTooltip => 'Adăugați o nouă categorie bugetară';

  @override
  String get addGoalTooltip => 'Adăugați un nou obiectiv';

  @override
  String get addMainTooltip => 'Adaugă factură , venit sau transfer';

  @override
  String afterNDays(Object value) {
    return 'după $value zile';
  }

  @override
  String get akahuAppToken => 'Token App ID';

  @override
  String get akahuDescription =>
      'Importă soldurile și tranzacțiile băncilor din Noua Zeelandă conectate la Akahu cu propria aplicație personală gratuită. Akahu actualizează datele de la bănci după propriul program (zilnic), așa că cele mai recente tranzacții pot apărea mai târziu. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Noua Zeelandă)';

  @override
  String get akahuInactive =>
      'Akahu a pierdut accesul la acest cont: reconectați-l pe my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Completați tokenul App ID și tokenul de acces al utilizatorului';

  @override
  String get akahuRefresh => 'Reîmprospătare date';

  @override
  String get akahuRefreshed =>
      'I s-a cerut lui Akahu să preia date noi de la bănci: reîncercați importul peste câteva minute (cel mult o dată pe oră)';

  @override
  String get akahuSteps =>
      'Cum obțineți tokenurile:\n1. Înregistrați-vă pe my.akahu.nz și conectați-vă băncile\n2. Deschideți pagina „Developers”, acceptați condițiile pentru dezvoltatori și configurați autentificarea multifactor\n3. Copiați tokenul App ID și tokenul de acces al utilizatorului\n4. Lipiți-le mai jos și apăsați „Conectare”';

  @override
  String get akahuTokenTooltip =>
      'Afișat pe pagina „Developers” de pe my.akahu.nz; stocat criptat';

  @override
  String get akahuUserToken => 'Token de acces al utilizatorului';

  @override
  String get amountFrom => 'De la Sumă';

  @override
  String get amountTo => 'Către Sumă';

  @override
  String appBuild(Object build) {
    return 'Construiește: $build';
  }

  @override
  String get appInitHeadline => 'Inițializare proiect';

  @override
  String get appStartHeadline => 'Configurare inițială';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Versiune: $version';
  }

  @override
  String get automationHeadline => 'Automatizare';

  @override
  String get automationTypeDays => 'după câteva zile';

  @override
  String get backTooltip => 'Revenire înapoi';

  @override
  String get balance => 'Sold real';

  @override
  String get balanceDate => 'Data actualizării soldului';

  @override
  String get balanceDateTooltip =>
      'Rezultatele și veniturile anterioare acestei date nu vor afecta soldul';

  @override
  String get balanceTooltip => 'Setați soldul';

  @override
  String get bankAccount => 'Cont bancar';

  @override
  String get bill => 'Factură';

  @override
  String get billHeadline => 'Facturi';

  @override
  String get billSetTooltip => 'Setați suma';

  @override
  String billSum(Object value) {
    return 'Facturi: $value';
  }

  @override
  String get billTooltip => 'Facturi deschise';

  @override
  String get billTypeTooltip => '[Tip] Factură, Venit sau Transfer';

  @override
  String get brightnessTheme => 'Tema Luminozitate';

  @override
  String get btnAdd => 'Adaugă';

  @override
  String get btnCancel => 'Anulare';

  @override
  String get btnConfirm => 'Confirmare';

  @override
  String get btnMore => 'Mai multe';

  @override
  String get budget => 'Categoria Buget';

  @override
  String get budgetHeadline => 'Buget';

  @override
  String get budgetLimit => 'Limita pe lună';

  @override
  String get budgetLimitHeadline => 'Ajustări ale limitei';

  @override
  String get budgetPositive => 'Buget, Manager de Rezumat';

  @override
  String get budgetPositiveOff => 'Ignorați valorile negative';

  @override
  String get budgetPositiveOn => 'Includeți valorile negative';

  @override
  String get budgetRelativeLimit => 'Coeficient relativ pe lună';

  @override
  String get budgetTooltip => 'Tipuri de bugete deschise';

  @override
  String get budgetType => 'Interval de bugetare';

  @override
  String get budgetTypeAsIs => 'Nelimitat';

  @override
  String get budgetTypeFixed => 'Fix';

  @override
  String get budgetTypeMonth => 'lunar';

  @override
  String get budgetTypeRelative => 'Relative';

  @override
  String get budgetTypeWeek => 'săptămânal';

  @override
  String get budgetTypeYear => 'yearly';

  @override
  String get cash => 'Numerar';

  @override
  String get chartBarRace => 'Bar Race pentru categorii';

  @override
  String get chartFlow =>
      'Diagramă de flux: venituri și cheltuieli pe categorii';

  @override
  String get chartFlowCarried => 'Reportat';

  @override
  String get chartFlowDeficit => 'Depășire';

  @override
  String get chartFlowOther => 'Altele';

  @override
  String get chartFlowUnspent => 'Necheltuit';

  @override
  String get chartForecast => 'Diagrama de prognoză';

  @override
  String get chartOHLC => 'Diagrama lumânărilor (OHLC)';

  @override
  String get chartYtdExpense => 'Cheltuieli YTD';

  @override
  String get clear => 'Drop Valoare';

  @override
  String get closeTooltip => 'Închidere';

  @override
  String get closedAt => 'Terminat până la Data';

  @override
  String get cmpChart => 'Diagrame';

  @override
  String get cmpRecent => 'Elemente recente';

  @override
  String get cmpRecentCount => 'Dimensiune listă';

  @override
  String get coAuthor => 'author';

  @override
  String get coConsult => 'consilier';

  @override
  String get coDeveloper => 'dezvoltator';

  @override
  String get coNew => 'Participă';

  @override
  String get coPromoter => 'promoter';

  @override
  String get coTranslator => 'traducător';

  @override
  String get coef => 'coef.';

  @override
  String get collapse => 'Reducerea (restaurarea) secțiunii';

  @override
  String get color => 'Culoare';

  @override
  String get colorApp => 'Personalizat';

  @override
  String get colorBackground => 'Fundal';

  @override
  String get colorDark => 'Întunecat';

  @override
  String get colorInversePrimary => 'Inverse primar';

  @override
  String get colorInverseSurface => 'Suprafață inversă';

  @override
  String get colorLight => 'Luminoasă';

  @override
  String get colorOnInverseSurface => 'Pe suprafața inversă';

  @override
  String get colorOnSecondary => 'Pe secundar';

  @override
  String get colorOnSecondaryContainer => 'Pe recipient';

  @override
  String get colorPrimary => 'Primar';

  @override
  String get colorRestore => 'Resetarea paletei';

  @override
  String get colorSecondary => 'Secundară';

  @override
  String get colorSystem => 'Implicit';

  @override
  String get colorTheme => 'Paletă';

  @override
  String get colorTooltip => 'Selectați o culoare';

  @override
  String get colorType => 'Tip culoare';

  @override
  String get colorUser => 'Personal';

  @override
  String columnMap(Object value) {
    return 'Mapare pentru coloana \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - Alegeți maparea coloanei';
  }

  @override
  String get completeGoalTooltip => 'Finalizați obiectivul';

  @override
  String get confirmHeader => 'Confirmați acțiunea';

  @override
  String get confirmTooltip =>
      'Sunteți sigur? Această acțiune nu poate fi anulată.';

  @override
  String get contributors => 'Contributori';

  @override
  String get conversion => 'Conversie';

  @override
  String conversionMessage(Object currency) {
    return 'Încasat în $currency';
  }

  @override
  String get copiedToClipboard => 'Copiată în clipboard';

  @override
  String get createAccountHeader => 'Creați un cont nou';

  @override
  String get createAccountTooltip => 'Crearea unui cont nou';

  @override
  String get createBillHeader => 'Crearea unei noi tranzacții';

  @override
  String get createBillTooltip => 'Adăugare factură nouă';

  @override
  String get createBudgetHeader => 'Categorie bugetară nouă';

  @override
  String get createBudgetTooltip => 'Crearea unei noi categorii de buget';

  @override
  String get createGoalHeader => 'Creare obiectiv';

  @override
  String get createGoalTooltip => 'Adăugați un nou obiectiv';

  @override
  String get createIncomeTooltip => 'Adăugați un nou venit';

  @override
  String get createPaymentTooltip => 'Adaugă o nouă plată';

  @override
  String get createTransferTooltip => 'Creare transfer';

  @override
  String get credit => 'Credit';

  @override
  String get creditCard => 'Card de credit';

  @override
  String get currency => 'Monedă';

  @override
  String get currencyAddHeadline => 'Schimb valutar';

  @override
  String get currencyAddTooltip => 'Adăugați rata de schimb valutar';

  @override
  String get currencyDefault => 'Valută implicită';

  @override
  String get currencyDistribution => 'Distribuție';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Schimb valutar: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Currencies';

  @override
  String currencyIn(Object value) {
    return 'În $value';
  }

  @override
  String get currencyShort => 'Curr.';

  @override
  String get currencyTooltip => 'Tipul de monedă (Cod)';

  @override
  String get currencyUpdateTooltip => 'Actualizarea ratei valutei';

  @override
  String get currentDate => 'Data curentă Pointer';

  @override
  String get customAddTooltip => 'Adăugați Widget';

  @override
  String get customDeleteTooltip => 'Ștergeți personalizarea';

  @override
  String get customSaveTooltip => 'Salvare personalizare';

  @override
  String get customizeTooltip => 'Personalizați pagina';

  @override
  String get darkMode => 'Întuneric';

  @override
  String get dateFormat => 'Format dată';

  @override
  String get dateRange => 'Interval de date';

  @override
  String get dateTooltip => 'Selectați data';

  @override
  String get dayMonday => 'Luni';

  @override
  String get daySaturday => 'Sâmbătă';

  @override
  String get dayStartOfMonth => 'Începutul lunii';

  @override
  String get dayStartOfWeek => 'Începutul săptămânii';

  @override
  String get daySunday => 'Duminică';

  @override
  String get deactivateAction => 'Dezactivează protecția cu parolă';

  @override
  String get debitCard => 'Card de debit';

  @override
  String def(Object value) {
    return 'Valoare implicită pentru \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Dezactivare cont';

  @override
  String get deleteBillTooltip => 'Ștergere factură';

  @override
  String get deleteBudgetTooltip => 'Dezactivare categorie bugetară';

  @override
  String get deleteGoalTooltip => 'Ștergere obiectiv';

  @override
  String get deleteInvoiceTooltip => 'Ștergere factură';

  @override
  String get deletePaymentTooltip => 'Ștergere plată';

  @override
  String get deleteTooltip => 'Ștergere';

  @override
  String get deleteTransferTooltip => 'Ștergere Transfer';

  @override
  String get deposit => 'Deposit';

  @override
  String get description => 'Descriere';

  @override
  String get descriptionTooltip => 'Setare detalii cheltuieli';

  @override
  String get design => 'Mod de proiectare (specific culturii)';

  @override
  String get designAsiaGeneral => 'Asia General';

  @override
  String get designGermany => 'Germany';

  @override
  String get designGlobal => 'Global';

  @override
  String get designRtlGeneral => 'Scriere de la dreapta la stânga';

  @override
  String get details => 'Detalii';

  @override
  String get detailsTooltip => '****2345 - ultimele 4 cifre ale numărului';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'ora în am/pm (0~11)';

  @override
  String get dtDay => 'ziua în lună';

  @override
  String get dtEscape => 'scăpare pentru text';

  @override
  String get dtHalfHour => 'ora în am/pm (1~12)';

  @override
  String get dtHour => 'ora în zi (0~23)';

  @override
  String get dtMinute => 'minut în oră';

  @override
  String get dtMonth => 'luna în an';

  @override
  String get dtNamedDay => 'ziua săptămânii';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'citat simplu';

  @override
  String get dtSecond => 'secundă în minut';

  @override
  String get dtYear => 'year';

  @override
  String get editAccountHeader => 'Actualizare cont';

  @override
  String get editAccountTooltip => 'Editare cont';

  @override
  String get editBillHeader => 'Actualizare factură';

  @override
  String get editBillTooltip => 'Editare factură';

  @override
  String get editBudgetHeader => 'Actualizare categorie buget';

  @override
  String get editBudgetTooltip => 'Editare categorie buget';

  @override
  String get editGoalHeader => 'Actualizare obiectiv';

  @override
  String get editGoalTooltip => 'Editare obiectiv';

  @override
  String get editInvoiceTooltip => 'Edit Invoice';

  @override
  String get editPaymentTooltip => 'Editare plată';

  @override
  String get editTooltip => 'Edit';

  @override
  String get editTransferTooltip => 'Editare transfer';

  @override
  String get enableBankingAppId => 'ID aplicație';

  @override
  String get enableBankingBank => 'Bancă';

  @override
  String get enableBankingCode => 'Adresa paginii deschise după autorizare';

  @override
  String get enableBankingCodeTooltip =>
      'Confirmați accesul la bancă, apoi copiați adresa din browser și lipiți-o aici';

  @override
  String get enableBankingCountry => 'Țară (cod ISO, de ex. RO)';

  @override
  String get enableBankingDescription =>
      'Importă solduri și tranzacții de la băncile europene prin API-ul Enable Banking (PSD2) cu propria aplicație înregistrată pe enablebanking.com. Acces doar în citire: nu se efectuează plăți.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Completați ID-ul aplicației, cheia privată, URL-ul de redirecționare și țara';

  @override
  String get enableBankingKey => 'Cheie privată (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Cheie privată nevalidă: se așteaptă un bloc PEM \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Cheie privată nevalidă: se așteaptă o cheie RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Creată împreună cu aplicația în Enable Banking Control Panel; stocată criptat. Lăsați gol pentru a păstra cheia stocată';

  @override
  String get enableBankingLoadBanks => 'Încarcă băncile';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking nu a returnat nicio pagină de autorizare';

  @override
  String get enableBankingNoCode =>
      'Nu s-a găsit niciun cod de autorizare în adresă';

  @override
  String get enableBankingRedirect => 'URL de redirecționare';

  @override
  String get enableBankingRedirectTooltip =>
      'Înregistrat pentru aplicație; banca revine la el după autorizare';

  @override
  String get enableBankingStateMismatch =>
      'Adresa aparține altei autorizări, conectați-vă din nou';

  @override
  String get encryptionMode => 'Criptarea datelor';

  @override
  String error(Object value) {
    return 'Eroare: $value';
  }

  @override
  String get errorExpired => 'Card expirat';

  @override
  String get errorNegative =>
      'Nu poate fi negativ! Vă rugăm, corectați eroarea';

  @override
  String get example => 'Exemplu';

  @override
  String get expand => 'Extindeți secțiunea';

  @override
  String get expense => 'Valoarea cheltuielilor';

  @override
  String get expenseDateTime => 'Facturate la';

  @override
  String get expenseHeadline => 'Cheltuieli';

  @override
  String get expenseTransfer => 'Suma transferului';

  @override
  String exportFile(Object value) {
    return 'Export ca .$value-file';
  }

  @override
  String get exportFileHint =>
      'Cheltuielile și veniturile sunt salvate într-o foaie de calcul, câte o foaie pe lună';

  @override
  String get exportToFile => 'Export în fișier';

  @override
  String get failData => 'Suma dedusă';

  @override
  String get finTsApproved => 'Aprobat în aplicația băncii';

  @override
  String get finTsBankCode => 'Cod bancar (BLZ)';

  @override
  String get finTsCustomerId =>
      'ID client (dacă diferă de ID-ul de utilizator)';

  @override
  String get finTsDescription =>
      'Importă solduri și tranzacții de la băncile care acceptă FinTS 4.1 (PIN/TAN). Acces doar în citire: nu se efectuează plăți.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Completați URL-ul serverului, codul bancar, ID-ul de utilizator și numărul de înregistrare al produsului';

  @override
  String finTsLoginChanged(Object value) {
    return 'Banca a modificat datele de autentificare, actualizați ID-ul de utilizator sau ID-ul client: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'Banca a refuzat autentificarea anterioară: $value. Reîncercați cu PIN-ul introdus?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint =>
      'Folosit doar pentru această sesiune și niciodată salvat';

  @override
  String get finTsProductId => 'Număr de înregistrare al produsului';

  @override
  String get finTsProductIdTooltip =>
      'Emis de Deutsche Kreditwirtschaft producătorului aplicației';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Autentificarea tranzacției (TAN)';

  @override
  String get finTsTanMedium => 'Selectați suportul TAN';

  @override
  String get finTsTanMethod => 'Selectați metoda TAN';

  @override
  String get finTsUrl => 'URL-ul serverului FinTS al băncii';

  @override
  String get finTsUserId => 'ID utilizator (login)';

  @override
  String get finTsVersion => 'Versiunea protocolului';

  @override
  String get finTsWebUnsupported =>
      'Serverele băncilor nu permit accesul dintr-un browser. Folosiți aplicația desktop sau mobilă.';

  @override
  String get flowTypeInvoice => 'Factură';

  @override
  String get flowTypeTooltip => 'Tip sumă: Factură, factură';

  @override
  String get forecastData => 'Prognoză';

  @override
  String get from => 'de la';

  @override
  String get goNextTooltip => 'Următorul';

  @override
  String get goalHeadline => 'Obiective';

  @override
  String goalProfit(Object value) {
    return 'Ținta obiectivelor: $value';
  }

  @override
  String get goalProfitTooltip => 'Profit vs Obiectivele țintă';

  @override
  String get goalTooltip => 'Obiective deschise';

  @override
  String get hasEncrypted => 'Odată stabilite, nu pot fi modificate';

  @override
  String get helpTooltip => '[Ajutor] Afișează descrierea paginii respective';

  @override
  String get homeHeadline => 'Acasă';

  @override
  String get homeTooltip => 'Înapoi la pagina principală';

  @override
  String get hour => 'Oră';

  @override
  String get icon => 'Pictogramă';

  @override
  String get iconTooltip => 'Selectați pictograma';

  @override
  String get ignoreTooltip => 'Ignorați';

  @override
  String get importAppHint =>
      'Exportați tranzacțiile într-un fișier CSV în cealaltă aplicație, apoi alegeți fișierul aici';

  @override
  String get importFileHint =>
      'Alegeți un fișier cu tranzacții sau un extras bancar, apoi asociați-i coloanele';

  @override
  String importFormatMismatch(Object value) {
    return 'Fișierul nu pare un export din $value';
  }

  @override
  String get importFromApp => 'Import din altă aplicație';

  @override
  String get importFromFile => 'Import din fișier';

  @override
  String get importHeadline => 'Import / Export';

  @override
  String importNotImported(Object value) {
    return 'Neimportate (transferuri, planificate sau goale): $value';
  }

  @override
  String get income => 'Valoarea venitului';

  @override
  String get incomeHeadline => 'Venit';

  @override
  String get incomeHealth => 'Radar sănătate venit';

  @override
  String get incomeTooltip => 'Setați detaliile privind venitul';

  @override
  String get integrationAccessDenied =>
      'Accesul a fost revocat sau datele de autentificare sunt incorecte';

  @override
  String get integrationConnect => 'Conectare';

  @override
  String get integrationDateFrom => 'Importă tranzacțiile din';

  @override
  String get integrationDefaultBudgetCategory => 'Categorie implicită de buget';

  @override
  String get integrationDisconnect => 'Deconectare';

  @override
  String get integrationForget => 'Uită accesul';

  @override
  String get integrationHeadline => 'Integrări';

  @override
  String integrationHttpError(Object value) {
    return 'Serviciul a răspuns cu o eroare (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Sunt permise doar adrese securizate (HTTPS)';

  @override
  String get integrationImport => 'Importă tranzacții';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Importate: $added, omise deoarece există deja: $skipped, în așteptare (neimportate): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Sumă nevalidă: $value';
  }

  @override
  String get integrationNoAccounts => 'Banca nu a furnizat niciun cont';

  @override
  String get integrationPaymentRequired =>
      'Serviciul solicită o plată pentru acces';

  @override
  String get integrationSelectTarget =>
      'Selectați contul și categoria de buget pentru import';

  @override
  String integrationServiceError(Object value) {
    return 'Mesajul serviciului: $value';
  }

  @override
  String get integrationUnexpectedResponse =>
      'Răspuns neașteptat al serviciului';

  @override
  String get investecApiKey => 'Cheie API';

  @override
  String get investecClientId => 'ID client';

  @override
  String get investecCredentialsTooltip =>
      'Creat în Investec Online în Investec Developer → API keys; stocat criptat';

  @override
  String get investecDescription =>
      'Importă soldurile și tranzacțiile conturilor Investec Private Banking (Africa de Sud) prin Programmable Banking API cu propriile chei API. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get investecHeadline =>
      'Investec Programmable Banking (Africa de Sud)';

  @override
  String get investecIncomplete =>
      'Completați ID-ul clientului, secretul și cheia API';

  @override
  String get investecSandbox => 'Sandbox (date de test)';

  @override
  String get investecSecret => 'Secret';

  @override
  String get investecSteps =>
      'Cum obțineți cheile API:\n1. Conectați-vă la Investec Online și înscrieți-vă în Investec Developer (Programmable Banking)\n2. Deschideți API keys și creați o cheie cu acces la conturi și tranzacții\n3. Confirmați-o cu verificarea în doi pași și copiați ID-ul clientului, secretul și cheia API\n4. Lipiți-le mai jos și apăsați „Conectare”';

  @override
  String get invoiceHeadline => 'Facturi';

  @override
  String invoiceSum(Object value) {
    return 'Facturi: $value';
  }

  @override
  String get isCleaned => 'Eliminarea datelor existente';

  @override
  String get isCreated => 'Deja create, urmați pașii următori!';

  @override
  String get isEncrypted => 'Fișierul este criptat (implicit)';

  @override
  String get isRequired => 'necesar';

  @override
  String get language => 'Limba';

  @override
  String get left => 'stânga';

  @override
  String get lightMode => 'Lumină';

  @override
  String get link => 'Localizator uniform de resurse (URL)';

  @override
  String get managerHeadline => 'Manager';

  @override
  String get mcpCopyCommand => 'Copiază comanda pentru Claude Code';

  @override
  String get mcpCopyConfig => 'Copiază configurația JSON';

  @override
  String get mcpDescription =>
      'Permiteți asistenților AI precum Claude să citească conturile, bugetele, obiectivele și tranzacțiile prin Model Context Protocol. Serverul rulează în această aplicație și acceptă conexiuni doar de pe acest computer cu tokenul de acces de mai jos. Este doar pentru citire, cu excepția cazului în care permiteți adăugarea de tranzacții.';

  @override
  String get mcpEnable => 'Rulează serverul MCP';

  @override
  String get mcpHeadline => 'Asistenți AI (MCP)';

  @override
  String get mcpPort => 'Port';

  @override
  String get mcpPortInvalid =>
      'Portul trebuie să fie un număr între 1024 și 65535';

  @override
  String get mcpPrivacy =>
      'Ce citește un asistent este trimis furnizorului său. Opriți serverul când nu îl folosiți.';

  @override
  String get mcpResetToken => 'Token nou';

  @override
  String get mcpToken => 'Token de acces';

  @override
  String get mcpUrl => 'Adresa serverului';

  @override
  String get mcpWrite =>
      'Permite adăugarea de cheltuieli, venituri și transferuri';

  @override
  String get mcpWriteHint =>
      'Un asistent poate înregistra tranzacții noi; cele existente nu sunt modificate niciodată. Reconectați asistentul pentru a aplica';

  @override
  String get meaning => 'Înțeles';

  @override
  String get metricsHeadline => 'Metrică';

  @override
  String get metricsTooltip => 'Măsurători';

  @override
  String get milestones => 'Etape';

  @override
  String get minute => 'Minut';

  @override
  String get missingContent => 'Fișierul nu poate fi procesat (fie anulat)';

  @override
  String get monobankCreateAccount => 'Creează cont';

  @override
  String get monobankDescription =>
      'Import de solduri și tranzacții ale cardurilor și pușculițelor monobank cu un token personal. monobank permite o cerere pe minut: importul unei perioade lungi durează câteva minute. Acces doar pentru citire: nu se efectuează plăți.';

  @override
  String get monobankHeadline => 'monobank Personal API (Ucraina)';

  @override
  String get monobankJar => 'Pușculiță';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Se solicită extrasele: $done din $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank permite o cerere pe minut: următoarea în $value s';
  }

  @override
  String get monobankToken => 'Token personal';

  @override
  String get monobankTokenSteps =>
      'Cum obțineți un token personal:\n1. Deschideți api.monobank.ua într-un browser\n2. Scanați codul QR cu aplicația monobank și confirmați accesul\n3. Copiați tokenul de pe pagină\n4. Lipiți-l mai jos și apăsați „Conectare”\n5. Asociați fiecare card sau pușculiță cu un cont (sau creați unul) și importați';

  @override
  String get monobankTokenTooltip =>
      'Emis pe api.monobank.ua după scanarea codului QR în aplicația monobank; stocat criptat';

  @override
  String get monzoApprove =>
      'Aprobați accesul în aplicația Monzo, apoi apăsați din nou „Conectare”';

  @override
  String get monzoClientId => 'ID client';

  @override
  String get monzoClientSecret => 'Secret client';

  @override
  String get monzoClientSecretTooltip =>
      'Afișat pentru clientul OAuth pe developers.monzo.com; stocat criptat. Lăsați gol pentru a păstra secretul stocat';

  @override
  String get monzoCode => 'Adresa paginii deschise după autentificare';

  @override
  String get monzoCodeTooltip =>
      'Dacă Fingrom nu s-a deschis automat, copiați adresa din browser și lipiți-o aici';

  @override
  String get monzoDescription =>
      'Importă soldurile și tranzacțiile conturilor Monzo cu propriul client OAuth înregistrat pe developers.monzo.com (doar pentru uz personal). Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get monzoExpired => 'Accesul la Monzo a expirat: conectați-vă din nou';

  @override
  String monzoFullHistory(Object value) {
    return 'Istoricul complet este disponibil până la $value: alegeți o dată anterioară și importați acum. Ulterior Monzo oferă doar ultimele 90 de zile';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Regatul Unit)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo oferă doar ultimele 90 de zile: tranzacțiile sunt importate din $value';
  }

  @override
  String get monzoIncomplete =>
      'Completați ID-ul clientului, secretul clientului și URL-ul de redirecționare';

  @override
  String get monzoRedirect => 'URL de redirecționare';

  @override
  String get monzoRedirectTooltip =>
      'Setați exact această adresă pentru clientul OAuth; Monzo revine la ea după autentificare';

  @override
  String get monzoSteps =>
      'Cum vă conectați:\n1. Conectați-vă la developers.monzo.com cu e-mailul contului Monzo\n2. Deschideți Clients → New OAuth Client, alegeți „Confidential” și setați URL-ul de redirecționare afișat mai jos\n3. Copiați ID-ul clientului și secretul clientului, lipiți-le mai jos și apăsați „Conectare”\n4. Deschideți linkul trimis prin e-mail, aprobați accesul în aplicația Monzo și apăsați din nou „Conectare”\n5. Importați imediat: istoricul complet este disponibil doar 5 minute după aprobare, ulterior doar ultimele 90 de zile';

  @override
  String get navigationTooltip => 'Deschideți meniul principal';

  @override
  String netProfit(Object value) {
    return 'Profit: $value';
  }

  @override
  String get noChartData =>
      'Datele lipsesc (sau nu sunt suficiente) pentru a fi afișate';

  @override
  String get notificationAccessSettings => 'Acces la notificări';

  @override
  String get notificationAccessSteps =>
      'Cum se acordă accesul:\n1. Apăsați \"Acordă acces\" pentru a deschide setările sistemului\n2. Permiteți aplicației Fingrom să citească notificările\n3. Dacă Android semnalează o setare restricționată: deschideți Informații aplicație Fingrom → ⋮ → \"Permite setările restricționate\" și reîncercați\n4. Reveniți în Fingrom și selectați aplicațiile ale căror notificări vor fi citite';

  @override
  String get notificationAccounts => 'Cuvinte cheie pentru conturi';

  @override
  String get notificationAccountsTooltip =>
      'Cuvinte care identifică contul într-o notificare (ultimele cifre ale cardului, numele portofelului): tastați un cuvânt și apăsați Enter pentru a-l adăuga. Altfel se folosește contul implicit al aplicației';

  @override
  String get notificationApps => 'Aplicații ale căror notificări sunt citite';

  @override
  String notificationAutoImported(Object value) {
    return 'Adăugate din notificări: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Notificările recunoscute sunt adăugate fără confirmare: imediat cât timp Fingrom rulează, altfel la următoarea pornire. Cele nerecunoscute așteaptă verificarea';

  @override
  String get notificationBalance => 'Cuvinte cheie pentru sold';

  @override
  String get notificationBalanceTooltip =>
      'Cuvinte care preced o sumă de ignorat (sold, limită): tastați un cuvânt și apăsați Enter pentru a-l adăuga';

  @override
  String notificationCaptured(Object value) {
    return 'Notificări capturate: $value';
  }

  @override
  String get notificationClear => 'Șterge capturate';

  @override
  String get notificationCurrencyTooltip =>
      'Sumele fără monedă (de ex. Debit 20,00) sunt luate în această monedă';

  @override
  String get notificationDefaultAccount => 'Cont implicit';

  @override
  String get notificationDescription =>
      'Creați tranzacții din notificările aplicațiilor bancare și de plată de pe acest dispozitiv. Sunt citite doar notificările aplicațiilor selectate, care rămân pe dispozitiv până la import. Suma și moneda sunt recunoscute automat.';

  @override
  String get notificationGrant => 'Acordă acces';

  @override
  String get notificationIncome => 'Cuvinte cheie pentru venit';

  @override
  String get notificationIncomeTooltip =>
      'Cuvinte care marchează o notificare ca venit: tastați un cuvânt și apăsați Enter pentru a-l adăuga';

  @override
  String get notificationMerchant => 'Etichete comerciant';

  @override
  String get notificationMerchantTooltip =>
      'Cuvinte urmate de două puncte și un comerciant (Locație: Magazin): tastați un cuvânt și apăsați Enter pentru a-l adăuga';

  @override
  String get notificationNoApps =>
      'Nu s-au primit încă notificări: aplicațiile apar aici după ce trimit o notificare';

  @override
  String get notificationUnparsed => 'Nerecunoscut';

  @override
  String get notifyHeadline => 'Notificări Parser';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Ordine prioritizată';

  @override
  String get orderUnpin => 'Ordine generalizată';

  @override
  String get outputFile => 'Destinație pentru fișier';

  @override
  String get parseFile => 'Parsează fișierul';

  @override
  String get password => 'Parolă';

  @override
  String get path =>
      'Numele fișierului (în care se salvează sau din care se încarcă)';

  @override
  String get paymentType => 'Interval de plată';

  @override
  String get paymentsHeadline => 'Plăți recurente';

  @override
  String get pearDisabled => '-- dezactivat --';

  @override
  String get pearLoading => 'În curs...';

  @override
  String get peerAccept => 'acceptați';

  @override
  String get peerAction => 'Acțiune';

  @override
  String get peerClosed => 'Terminat';

  @override
  String get peerConnect => 'Conectarea dispozitivului';

  @override
  String get peerConnectBtn => 'conectare';

  @override
  String get peerDelete => 'șterge';

  @override
  String get peerDevice => 'Dispozitive conectate';

  @override
  String get peerId => 'Identificatorul dispozitivului dvs. pentru conectare';

  @override
  String get peerOffline => 'offline';

  @override
  String get peerOnline => 'conectat';

  @override
  String get peerOtherId => 'Identificatorul dispozitivului pentru conexiune';

  @override
  String get peerPending => 'în așteptare';

  @override
  String get peerPing => 'ping';

  @override
  String get peerSent =>
      'Datele sunt transferate către dispozitivele conectate';

  @override
  String get peerStatus => 'Stare';

  @override
  String get peerSync => 'Transfer de date';

  @override
  String pickFile(Object value) {
    return 'Preluare .$value-file';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Afișat în Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Conectare bancă';

  @override
  String get plaidCountries => 'Țări';

  @override
  String get plaidCountriesTooltip =>
      'Codurile ISO ale țărilor băncilor dvs., separate prin virgulă (de ex. US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Importă solduri și tranzacții de la bănci din SUA, Canada, Regatul Unit și Europa prin Plaid cu propriile chei din Plaid Dashboard (planul gratuit Trial permite 10 conexiuni bancare reale). Secretul rămâne pe acest dispozitiv. Acces doar în citire: nu se efectuează plăți.';

  @override
  String get plaidDisconnected =>
      'Conexiunea cu banca necesită atenția dvs. (de ex. o nouă autentificare sau reînnoirea consimțământului): conectați din nou banca';

  @override
  String get plaidEnvironment => 'Mediu';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Completați Client ID, secretul și țările';

  @override
  String get plaidLinkOpened =>
      'Autentificați-vă la bancă pe pagina Plaid deschisă, apoi reveniți în Fingrom';

  @override
  String get plaidLinkPending =>
      'Pe pagina Plaid deschisă nu a fost conectată încă nicio bancă: finalizați-o sau apăsați din nou „Conectare bancă”';

  @override
  String get plaidNoItems =>
      'Nicio bancă nu este conectată încă: apăsați „Conectare bancă”';

  @override
  String get plaidNotReady =>
      'Plaid încă preia tranzacțiile de la bancă: încercați din nou peste câteva minute';

  @override
  String get plaidSecret => 'Secret';

  @override
  String get plaidSecretTooltip =>
      'Secretul mediului ales; stocat criptat. Lăsați gol pentru a păstra secretul stocat';

  @override
  String get plaidSteps =>
      'Cum vă conectați:\n1. Înregistrați-vă pe dashboard.plaid.com (alegeți „Personal use” pentru planul gratuit Trial)\n2. Copiați Client ID și secretul mediului (Developers → Keys)\n3. Completați-le mai jos împreună cu țările băncilor dvs. (sandbox: date de test, autentificare la o bancă cu „user_good” și „pass_good”)\n4. Apăsați „Conectare bancă” și autentificați-vă la bancă pe pagina Plaid deschisă; înapoi în Fingrom, apăsați „Conectare” dacă conturile nu sunt afișate\n5. Selectați contul și categoria de buget, apoi apăsați „Importă tranzacții”';

  @override
  String pongStatus(Object uuid) {
    return 'Cerere preluată de la $uuid';
  }

  @override
  String get privatBankAdd => 'Adaugă cont';

  @override
  String get privatBankDescription =>
      'Importă soldurile și tranzacțiile conturilor de afaceri (PFA și companii) din Privat24 for Business cu un token Autoclient. Conturile personale nu sunt acceptate de API. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (Ucraina)';

  @override
  String get privatBankIban => 'IBAN-ul contului';

  @override
  String get privatBankIbanInvalid =>
      'Introduceți un IBAN ucrainean: UA urmat de 27 de cifre';

  @override
  String get privatBankIbanTooltip =>
      'API-ul nu oferă o listă de conturi: adăugați IBAN-urile conturilor unul câte unul';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank pregătește extrasele (faza $value): reîncercați peste câteva minute';
  }

  @override
  String get privatBankRemove => 'Elimină contul';

  @override
  String get privatBankToken => 'Token Autoclient';

  @override
  String get privatBankTokenSteps =>
      'Cum obțineți un token Autoclient:\n1. Autentificați-vă în Privat24 for Business\n2. Deschideți Integrare (Autoclient)\n3. Activați-o și copiați tokenul\n4. Lipiți-l mai jos și apăsați „Conectare”\n5. Adăugați IBAN-urile conturilor de importat';

  @override
  String get privatBankTokenTooltip =>
      'Emis în Privat24 for Business la Integrare (Autoclient); stocat criptat';

  @override
  String get processIsFinished => 'Terminat!';

  @override
  String progress(Object value) {
    return 'Progres: $value%';
  }

  @override
  String get raiseData => 'Adăugare sumă';

  @override
  String get recoveryHeadline => 'Recuperare';

  @override
  String get recoveryTooltip => 'Recuperare din';

  @override
  String get releases => 'Eliberări';

  @override
  String get reset => 'resetare';

  @override
  String get returnBack => 'Revenire înapoi';

  @override
  String get roadmap => 'Foaie de parcurs';

  @override
  String get saveNotification => 'Modificări salvate!';

  @override
  String get saveSettingsTooltip => 'Salvare';

  @override
  String get saveTooltip => 'Salvare către';

  @override
  String search(Object value) {
    return 'Afișare după modelul \'$value\'';
  }

  @override
  String get searchTooltip => 'Căutare';

  @override
  String get secureBioNotMatch =>
      'Autentificare eșuată! Vă rugăm să încercați din nou';

  @override
  String get secureBioPromptReason =>
      'Vă rugăm să vă autentificați pentru a continua';

  @override
  String get secureBioPromptTitle => 'Autentificare biometrică';

  @override
  String get secureOtpCode => 'Cod parolă unică';

  @override
  String get secureOtpCodeInvalid =>
      'Cod invalid! Vă rugăm să generați un cod nou și să-l introduceți';

  @override
  String get secureOtpDeactivated => 'Protecția cu parolă este dezactivată';

  @override
  String get securePassword => 'Parolă (Frază de recuperare)';

  @override
  String get securePasswordEmpty => 'Parola nu poate fi goală!';

  @override
  String get securePasswordNotMatch => 'Parolele nu se potrivesc!';

  @override
  String get securePasswordRepeat => 'Repetă parola';

  @override
  String get securityHeadline => 'Securitate';

  @override
  String get settingsBaseHeadline => 'Principii de bază';

  @override
  String get settingsHeadline => 'Setări';

  @override
  String get settingsSaved => 'Setări salvate!';

  @override
  String get simpleFinDescription =>
      'Importă solduri și tranzacții de la băncile și emitenții de carduri din SUA printr-un SimpleFIN Bridge. Acces doar în citire: nu se efectuează plăți.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge a returnat o adresă de acces fără date de autentificare';

  @override
  String get simpleFinToken => 'Token de configurare SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'Tokenul de configurare nu există sau a fost deja folosit';

  @override
  String get simpleFinTokenInvalid => 'Token de configurare SimpleFIN nevalid';

  @override
  String get simpleFinTokenTooltip =>
      'Creat în SimpleFIN Bridge (de ex. bridge.simplefin.org) pentru această aplicație; poate fi folosit o singură dată';

  @override
  String get skipFromTotals => 'Excludere din totaluri';

  @override
  String get skipTooltip => 'Sari peste pas(e)';

  @override
  String get sortTooltip => 'Sortați elementele';

  @override
  String get sortingAmountAsc => 'Suma crescătoare';

  @override
  String get sortingAmountDesc => 'Suma descrescătoare';

  @override
  String get sortingCreatedAtAsc => 'Creat la crescător';

  @override
  String get sortingCreatedAtDesc => 'Creat la descrescător';

  @override
  String get sortingTitleAsc => 'Titlu crescător';

  @override
  String get sortingTitleDesc => 'Titlu descrescător';

  @override
  String get sortingUpdatedAtAsc => 'Actualizat la crescător';

  @override
  String get sortingUpdatedAtDesc => 'Actualizat la descrescător';

  @override
  String get spent => 'cheltuite';

  @override
  String get splitCancelTooltip => 'Anulare împărțire pe lună';

  @override
  String get splitHeadline => 'Împarte factura';

  @override
  String get splitTooltip => 'Declararea limitelor pe lună';

  @override
  String get starlingDescription =>
      'Importă soldurile și tranzacțiile conturilor Starling Bank cu un token de acces personal din contul dvs. gratuit de dezvoltator. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get starlingHeadline => 'Starling Bank Personal Access (Regatul Unit)';

  @override
  String get starlingScopes =>
      'Tokenului îi lipsește o permisiune: creați-l cu domeniile \"account:read\", \"balance:read\" și \"transaction:read\"';

  @override
  String get starlingToken => 'Token de acces personal';

  @override
  String get starlingTokenSteps =>
      'Cum obțineți un token de acces personal:\n1. Înregistrați-vă pe developer.starlingbank.com (gratuit)\n2. Deschideți Personal Access, adăugați contul Starling și aprobați-l în aplicația Starling\n3. Creați un token cu domeniile \"account:read\", \"balance:read\" și \"transaction:read\"\n4. Lipiți-l mai jos și apăsați „Conectare”';

  @override
  String get starlingTokenTooltip =>
      'Creat pe developer.starlingbank.com în Personal Access; stocat criptat';

  @override
  String get subscription =>
      'Fiind un proiect open-source, abonarea nu va debloca nicio funcție suplimentară. Cu toate acestea, ar servi ca o investiție în evoluția și îmbunătățirea continuă a aplicației și pentru a păstra disponibilitatea acesteia.';

  @override
  String get subscriptionCoffee => 'Cumpărați o cafea';

  @override
  String get subscriptionDonorbox => 'Abonați-vă prin Donorbox';

  @override
  String get subscriptionGithub => 'Abonați-vă prin GitHub';

  @override
  String get subscriptionHeadline => 'Sponsorizare';

  @override
  String get subscriptionPatreon => 'Abonare prin Patreon';

  @override
  String get subscriptionPaypal => 'Cumpărați o cafea (PayPal)';

  @override
  String get subscriptionTooltip => 'Susțineți (sponsorizare)';

  @override
  String get success => 'Reușită';

  @override
  String get summary => 'Rezumat';

  @override
  String get symbol => 'Simbol';

  @override
  String get syncHeadline => 'Dispozitive de sincronizare';

  @override
  String get systemMode => 'System';

  @override
  String get tags => 'Etichete';

  @override
  String get tagsEmpty => 'Nu s-a găsit nimic pentru etichetele selectate';

  @override
  String get tagsHeadline => 'Căutare după etichete';

  @override
  String get tagsTooltip =>
      'Apăsați Enter sau tastați o virgulă pentru a adăuga o etichetă';

  @override
  String get tapToOpen => 'Atingeți pentru a deschide';

  @override
  String get targetAmount => 'Suma țintă';

  @override
  String get tellerAccessToken => 'Token de acces';

  @override
  String get tellerAccessTokenTooltip =>
      'Afișat de pagina de conectare după asocierea unei bănci: lipiți-l aici dacă Fingrom nu a fost deschis automat';

  @override
  String get tellerAppId => 'ID aplicație';

  @override
  String get tellerAppIdTooltip =>
      'Afișat în Teller Dashboard, începe cu \"app_\"';

  @override
  String get tellerCertificate => 'Certificat (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Certificat nevalid: se așteaptă un bloc PEM \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Emis în Teller Dashboard (Certificates); stocat criptat. Lăsați gol pentru a păstra certificatul stocat';

  @override
  String get tellerConnectBank => 'Conectare bancă';

  @override
  String get tellerConnectPage => 'Pagina de conectare';

  @override
  String get tellerConnectPageTooltip =>
      'Deschide Teller Connect într-un browser și returnează tokenul de acces către Fingrom';

  @override
  String get tellerDescription =>
      'Importă solduri și tranzacții de la băncile și emitenții de carduri din SUA prin Teller cu propria aplicație înregistrată pe teller.io (planul gratuit permite 100 de conexiuni bancare reale). Acces doar în citire: nu se efectuează plăți.';

  @override
  String get tellerDisconnected =>
      'Conexiunea cu banca necesită atenția dvs. (de ex. o nouă autentificare sau un cod de confirmare): conectați din nou banca';

  @override
  String get tellerEnvironment => 'Mediu';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Completați ID-ul aplicației; certificatul și cheia privată sunt necesare pentru datele bancare reale';

  @override
  String get tellerKey => 'Cheie privată (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Cheie privată nevalidă: se așteaptă un bloc PEM \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Descărcată împreună cu certificatul; stocată criptat. Lăsați gol pentru a păstra cheia stocată';

  @override
  String get tellerMissingCertificate =>
      'Teller a respins cererea fără un certificat de client: încărcați certificatul și cheia privată sau alegeți sandbox';

  @override
  String get tellerSteps =>
      'Cum vă conectați:\n1. Înregistrați-vă pe teller.io și deschideți Teller Dashboard\n2. Copiați ID-ul aplicației, apoi creați și descărcați un certificat cu cheia sa privată (Certificates)\n3. Completați-le mai jos și alegeți mediul (sandbox: date de test, autentificați-vă la o bancă cu \"username\" și \"password\")\n4. Apăsați „Conectare bancă” și autentificați-vă la banca dvs. pe pagina deschisă\n5. Selectați contul și categoria de buget, apoi apăsați „Importă tranzacții”';

  @override
  String get tellerUpload => 'Încărcare fișier';

  @override
  String get termPrivacy => 'Politica de confidențialitate';

  @override
  String get termUse => 'Termeni de utilizare';

  @override
  String get title => 'Titlu';

  @override
  String get titleAccountTooltip => 'Introduceți identificatorul contului';

  @override
  String get titleBudgetTooltip => 'Introduceți numele categoriei bugetare';

  @override
  String get titleGoal => 'Obiectiv';

  @override
  String get titleGoalTooltip => 'Definiți descrierea obiectivului';

  @override
  String get to => 'la';

  @override
  String get total => 'total';

  @override
  String get transactionFile =>
      'Fișierul jurnal al tranzacțiilor Fingrom (.log)';

  @override
  String get transferHeadline => 'Transfer';

  @override
  String get transferTooltip => 'Setați detaliile transferului';

  @override
  String get transfersHeadline => 'Transferuri';

  @override
  String get typeButton => 'Buton';

  @override
  String get upDescription =>
      'Importă soldurile și tranzacțiile conturilor de cheltuieli și de economii Up cu un token de acces personal. Transferurile dintre conturile Up asociate (inclusiv Round Ups) sunt importate ca transferuri. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get upHeadline => 'Up Banking API (Australia)';

  @override
  String get upToken => 'Token de acces personal';

  @override
  String get upTokenSteps =>
      'Cum obțineți un token de acces personal:\n1. Deschideți aplicația Up și accesați Data sharing → Personal Access Token (sau conectați-vă pe api.up.com.au)\n2. Creați un token și copiați-l (începe cu \"up:yeah:\"); un token nou îl înlocuiește pe cel anterior\n3. Lipiți-l mai jos și apăsați „Conectare”\n4. Asociați fiecare cont Up (inclusiv cele de economii) pentru ca transferurile dintre ele să fie importate ca transferuri';

  @override
  String get upTokenTooltip =>
      'Creat în aplicația Up sau pe api.up.com.au; stocat criptat. Doar cel mai recent token este valid';

  @override
  String get updateAccountTooltip => 'Actualizare cont';

  @override
  String get updateBillTooltip => 'Actualizare factură';

  @override
  String get updateBudgetTooltip => 'Actualizare categorie buget';

  @override
  String get updateGoalTooltip => 'Actualizare obiectiv';

  @override
  String get updatePaymentTooltip => 'Actualizare plată';

  @override
  String get username => 'Nume utilizator (cont)';

  @override
  String get uuid => 'Identificator unic al tranzacției';

  @override
  String get validTillDate => 'Factură valabilă';

  @override
  String get webDav => 'Autorizare și versiune distribuite pe web (WebDav)';

  @override
  String get wiseDescription =>
      'Importă soldurile și tranzacțiile conturilor multivalută Wise cu un token API personal. Conversiile dintre soldurile asociate sunt importate ca transferuri. Accesul este doar pentru citire: nu se efectuează plăți.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles =>
      'Nu există profiluri Wise disponibile pentru token';

  @override
  String get wiseProfile => 'Profil';

  @override
  String get wiseScaRequired =>
      'Wise solicită autentificarea strictă a clientului: deschideți extrasul acestui sold în aplicația Wise, apoi reîncercați';

  @override
  String get wiseToken => 'Token API personal';

  @override
  String get wiseTokenSteps =>
      'Cum obțineți un token API personal:\n1. Conectați-vă la wise.com într-un browser (tokenurile nu pot fi create în aplicația mobilă)\n2. Deschideți Setări → Integrări și instrumente → Tokenuri API\n3. Alegeți „Adăugați un token nou”, denumiți-l (de ex. Fingrom) și selectați accesul „Doar citire”\n4. Confirmați cu verificarea în doi pași și copiați tokenul\n5. Lipiți-l mai jos și apăsați „Conectare”';

  @override
  String get wiseTokenTooltip =>
      'Creat în Wise în Setări → Tokenuri API (doar citire, dacă este disponibil); stocat criptat';

  @override
  String get zoomState => 'Măriți / Micșorați';
}
