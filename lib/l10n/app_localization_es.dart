// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => 'Acerca de';

  @override
  String get account => 'Cuenta';

  @override
  String get accountFrom => 'De la cuenta';

  @override
  String get accountHeadline => 'Cuentas';

  @override
  String get accountTo => 'A la cuenta';

  @override
  String get accountTooltip => 'Abrir cuenta';

  @override
  String get accountType => 'Tipo de cuenta';

  @override
  String get accountTypeTooltip => 'Elegir tipo de cuenta';

  @override
  String get activate => 'Activar';

  @override
  String get actualData => 'Datos Historicos';

  @override
  String get addAccountTooltip => 'Añadir cuenta';

  @override
  String get addBudgetTooltip => 'Añadir nueva Categoría Presupuestaria';

  @override
  String get addGoalTooltip => 'Añadir nuevo Objetivo';

  @override
  String get addMainTooltip => 'Añadir factura, ingreso o transferencia';

  @override
  String afterNDays(Object value) {
    return 'después de $value días';
  }

  @override
  String get akahuAppToken => 'Token de App ID';

  @override
  String get akahuDescription =>
      'Importa saldos y transacciones de bancos de Nueva Zelanda conectados a Akahu con tu propia app personal gratuita. Akahu actualiza los datos de los bancos según su propio calendario (a diario), por lo que las últimas transacciones pueden aparecer más tarde. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get akahuHeadline => 'Akahu Personal App (Nueva Zelanda)';

  @override
  String get akahuInactive =>
      'Akahu ha perdido el acceso a esta cuenta: vuelve a conectarla en my.akahu.nz/connections';

  @override
  String get akahuIncomplete =>
      'Rellena el token de App ID y el token de acceso de usuario';

  @override
  String get akahuRefresh => 'Actualizar datos';

  @override
  String get akahuRefreshed =>
      'Se ha pedido a Akahu que obtenga datos nuevos de los bancos: vuelve a intentar la importación en unos minutos (como máximo una vez por hora)';

  @override
  String get akahuSteps =>
      'Cómo obtener los tokens:\n1. Regístrate en my.akahu.nz y conecta tus bancos\n2. Abre la página «Developers», acepta las condiciones para desarrolladores y configura la autenticación multifactor\n3. Copia el token de App ID y el token de acceso de usuario\n4. Pégalos abajo y pulsa «Conectar»';

  @override
  String get akahuTokenTooltip =>
      'Se muestra en la página «Developers» de my.akahu.nz; se guarda cifrado';

  @override
  String get akahuUserToken => 'Token de acceso de usuario';

  @override
  String get amountFrom => 'Importe inicial';

  @override
  String get amountTo => 'Importe final';

  @override
  String appBuild(Object build) {
    return 'Construir: $build';
  }

  @override
  String get appInitHeadline => 'Inicialización del Proyecto';

  @override
  String get appStartHeadline => 'Configuración inicial';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return 'Versión: $version';
  }

  @override
  String get automationHeadline => 'Automatización';

  @override
  String get automationTypeDays => 'después de algunos días';

  @override
  String get backTooltip => 'Volver atrás';

  @override
  String get balance => 'Saldo Actual';

  @override
  String get balanceDate => 'Fecha de actualización del saldo';

  @override
  String get balanceDateTooltip =>
      'Los resultados e ingresos anteriores a esta fecha no afectarán al saldo';

  @override
  String get balanceTooltip => 'Establecer Saldo';

  @override
  String get bankAccount => 'Cuenta bancaria';

  @override
  String get bill => 'Factura';

  @override
  String get billHeadline => 'Bills';

  @override
  String get billSetTooltip => 'Fijar Importe';

  @override
  String billSum(Object value) {
    return 'Facturas $value';
  }

  @override
  String get billTooltip => 'Abrir Facturas';

  @override
  String get billTypeTooltip => '[Tipo] Factura, Ingreso o Transferencia';

  @override
  String get brightnessTheme => 'Tema de brillo';

  @override
  String get btnAdd => 'Añadir';

  @override
  String get btnCancel => 'Cancel';

  @override
  String get btnConfirm => 'Confirm';

  @override
  String get btnMore => 'Más';

  @override
  String get budget => 'Categoría de presupuesto';

  @override
  String get budgetHeadline => 'Presupuestos';

  @override
  String get budgetLimit => 'Límite mensual';

  @override
  String get budgetLimitHeadline => 'Ajustes Límite';

  @override
  String get budgetPositive => 'Presupuesto, Manejador de Resumen';

  @override
  String get budgetPositiveOff => 'Ignorar valores negativos';

  @override
  String get budgetPositiveOn => 'Incluir valores negativos';

  @override
  String get budgetRelativeLimit => 'Coeficiente relativo por mes';

  @override
  String get budgetTooltip => 'Tipos de presupuesto abiertos';

  @override
  String get budgetType => 'Intervalo presupuestario';

  @override
  String get budgetTypeAsIs => 'Ilimitado';

  @override
  String get budgetTypeFixed => 'Fijo';

  @override
  String get budgetTypeMonth => 'mensual';

  @override
  String get budgetTypeRelative => 'Relativo';

  @override
  String get budgetTypeWeek => 'semanal';

  @override
  String get budgetTypeYear => 'anual';

  @override
  String get cash => 'Efectivo';

  @override
  String get chartBarRace => 'Carrera de Barras por Categorías';

  @override
  String get chartFlow => 'Diagrama de flujo: ingresos y gastos por categorías';

  @override
  String get chartFlowCarried => 'Arrastrado';

  @override
  String get chartFlowDeficit => 'Exceso de gasto';

  @override
  String get chartFlowOther => 'Otros';

  @override
  String get chartFlowUnspent => 'Sin gastar';

  @override
  String get chartForecast => 'Gráfico de Previsión';

  @override
  String get chartOHLC => 'Gráfico de Velas (OHLC)';

  @override
  String get chartYtdExpense => 'Gastos del año hasta la fecha';

  @override
  String get clear => 'Valor de Caída';

  @override
  String get closeTooltip => 'Cierre';

  @override
  String get closedAt => 'Finalizado hasta la Fecha';

  @override
  String get cmpChart => 'Diagrams';

  @override
  String get cmpRecent => 'Artículos recientes';

  @override
  String get cmpRecentCount => 'Tamaño de la lista';

  @override
  String get coAuthor => 'author';

  @override
  String get coConsult => 'asesor';

  @override
  String get coDeveloper => 'desarrollador';

  @override
  String get coNew => 'Únase a';

  @override
  String get coPromoter => 'promoter';

  @override
  String get coTranslator => 'traductor';

  @override
  String get coef => 'coeficiente';

  @override
  String get collapse => 'Contraer (Restaurar) la sección';

  @override
  String get color => 'Color';

  @override
  String get colorApp => 'Personalizado';

  @override
  String get colorBackground => 'Fondo';

  @override
  String get colorDark => 'Oscuro';

  @override
  String get colorInversePrimary => 'Primario inverso';

  @override
  String get colorInverseSurface => 'Superficie inversa';

  @override
  String get colorLight => 'Claro';

  @override
  String get colorOnInverseSurface => 'En Superficie Inversa';

  @override
  String get colorOnSecondary => 'En Secundario';

  @override
  String get colorOnSecondaryContainer => 'En contenedor';

  @override
  String get colorPrimary => 'Primario';

  @override
  String get colorRestore => 'Restablecer paleta';

  @override
  String get colorSecondary => 'Secundario';

  @override
  String get colorSystem => 'Por defecto';

  @override
  String get colorTheme => 'Palette';

  @override
  String get colorTooltip => 'Seleccione un color';

  @override
  String get colorType => 'Tipo de color';

  @override
  String get colorUser => 'Personal';

  @override
  String columnMap(Object value) {
    return 'Asignación para la columna \'$value\'';
  }

  @override
  String columnMapTooltip(Object value) {
    return '$value\' - Elija la Asignación de Columna';
  }

  @override
  String get completeGoalTooltip => 'Completar objetivo';

  @override
  String get confirmHeader => 'Confirmar Acción';

  @override
  String get confirmTooltip =>
      '¿Está seguro? Esta acción no se puede deshacer.';

  @override
  String get contributors => 'Colaboradores';

  @override
  String get conversion => 'Conversión';

  @override
  String conversionMessage(Object currency) {
    return 'Tomado en $currency';
  }

  @override
  String get copiedToClipboard => 'Copiado al portapapeles';

  @override
  String get createAccountHeader => 'Crear nueva cuenta';

  @override
  String get createAccountTooltip => 'Crear nueva cuenta';

  @override
  String get createBillHeader => 'Crear nueva transacción';

  @override
  String get createBillTooltip => 'Añadir nueva Factura';

  @override
  String get createBudgetHeader => 'Nueva Categoría Presupuestaria';

  @override
  String get createBudgetTooltip => 'Crear nueva Categoría Presupuestaria';

  @override
  String get createGoalHeader => 'Crear objetivo';

  @override
  String get createGoalTooltip => 'Añadir nuevo Objetivo';

  @override
  String get createIncomeTooltip => 'Añadir nuevo Ingreso';

  @override
  String get createPaymentTooltip => 'Añadir nuevo pago';

  @override
  String get createTransferTooltip => 'Crear transferencia';

  @override
  String get credit => 'Credit';

  @override
  String get creditCard => 'Tarjeta de crédito';

  @override
  String get currency => 'Moneda';

  @override
  String get currencyAddHeadline => 'Cambio de divisas';

  @override
  String get currencyAddTooltip => 'Añadir tipo de cambio';

  @override
  String get currencyDefault => 'Moneda por defecto';

  @override
  String get currencyDistribution => 'Distribución';

  @override
  String currencyExchange(Object from, Object to) {
    return 'Cambio de divisas: $from -> $to';
  }

  @override
  String get currencyHeadline => 'Divisas';

  @override
  String currencyIn(Object value) {
    return 'En $value';
  }

  @override
  String get currencyShort => 'Divisa';

  @override
  String get currencyTooltip => 'Tipo de moneda (Código)';

  @override
  String get currencyUpdateTooltip => 'Actualizar Tipo de Divisa';

  @override
  String get currentDate => 'Indicador de fecha actual';

  @override
  String get customAddTooltip => 'Añadir Widget';

  @override
  String get customDeleteTooltip => 'Eliminar personalización';

  @override
  String get customSaveTooltip => 'Guardar personalización';

  @override
  String get customizeTooltip => 'Customize Page';

  @override
  String get darkMode => 'Oscuro';

  @override
  String get dateFormat => 'Formato de fecha';

  @override
  String get dateRange => 'Rango de fechas';

  @override
  String get dateTooltip => 'Seleccionar fecha';

  @override
  String get dayMonday => 'Lunes';

  @override
  String get daySaturday => 'Sábado';

  @override
  String get dayStartOfMonth => 'Principios de mes';

  @override
  String get dayStartOfWeek => 'Inicio de semana';

  @override
  String get daySunday => 'Domingo';

  @override
  String get deactivateAction => 'Desactivar protección con contraseña';

  @override
  String get debitCard => 'Tarjeta de débito';

  @override
  String def(Object value) {
    return 'Valor por defecto para \'$value\'';
  }

  @override
  String get deleteAccountTooltip => 'Desactivar cuenta';

  @override
  String get deleteBillTooltip => 'Borrar Factura';

  @override
  String get deleteBudgetTooltip => 'Desactivar categoría presupuestaria';

  @override
  String get deleteGoalTooltip => 'Borrar Meta';

  @override
  String get deleteInvoiceTooltip => 'Borrar factura';

  @override
  String get deletePaymentTooltip => 'Borrar pago';

  @override
  String get deleteTooltip => 'Borrar';

  @override
  String get deleteTransferTooltip => 'Borrar Transferencia';

  @override
  String get deposit => 'Depositar';

  @override
  String get description => 'Descripción';

  @override
  String get descriptionTooltip => 'Establecer detalles de gastos';

  @override
  String get design => 'Modo de diseño (Cultura específica)';

  @override
  String get designAsiaGeneral => 'Asia General';

  @override
  String get designGermany => 'Alemania';

  @override
  String get designGlobal => 'Global';

  @override
  String get designRtlGeneral => 'Letras de derecha a izquierda';

  @override
  String get details => 'Detalles';

  @override
  String get detailsTooltip => '****2345 - últimas 4 cifras del número';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => 'hora en am/pm (0~11)';

  @override
  String get dtDay => 'día en mes';

  @override
  String get dtEscape => 'escape for text';

  @override
  String get dtHalfHour => 'hora en am/pm (1~12)';

  @override
  String get dtHour => 'hora en día (0~23)';

  @override
  String get dtMinute => 'minuto en hora';

  @override
  String get dtMonth => 'mes en año';

  @override
  String get dtNamedDay => 'día de la semana';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => 'comilla simple';

  @override
  String get dtSecond => 'segundo en minuto';

  @override
  String get dtYear => 'año';

  @override
  String get editAccountHeader => 'Actualizar cuenta';

  @override
  String get editAccountTooltip => 'Editar cuenta';

  @override
  String get editBillHeader => 'Actualizar factura';

  @override
  String get editBillTooltip => 'Editar factura';

  @override
  String get editBudgetHeader => 'Actualizar categoría presupuestaria';

  @override
  String get editBudgetTooltip => 'Editar categoría presupuestaria';

  @override
  String get editGoalHeader => 'Actualizar objetivo';

  @override
  String get editGoalTooltip => 'Edit Goal';

  @override
  String get editInvoiceTooltip => 'Editar factura';

  @override
  String get editPaymentTooltip => 'Editar pago';

  @override
  String get editTooltip => 'Edit';

  @override
  String get editTransferTooltip => 'Editar Transferencia';

  @override
  String get enableBankingAppId => 'ID de la aplicación';

  @override
  String get enableBankingBank => 'Banco';

  @override
  String get enableBankingCode =>
      'Dirección de la página abierta tras la autorización';

  @override
  String get enableBankingCodeTooltip =>
      'Confirma el acceso en el banco, luego copia la dirección del navegador y pégala aquí';

  @override
  String get enableBankingCountry => 'País (código ISO, p. ej., ES)';

  @override
  String get enableBankingDescription =>
      'Importa saldos y movimientos de bancos europeos mediante la API de Enable Banking (PSD2) con tu propia aplicación registrada en enablebanking.com. Acceso de solo lectura: no se realizan pagos.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete =>
      'Rellena el ID de la aplicación, la clave privada, la URL de redirección y el país';

  @override
  String get enableBankingKey => 'Clave privada (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      'Clave privada no válida: se espera un bloque PEM \"PRIVATE KEY\"';

  @override
  String get enableBankingKeyNotRsa =>
      'Clave privada no válida: se espera una clave RSA';

  @override
  String get enableBankingKeyTooltip =>
      'Se crea con la aplicación en el Enable Banking Control Panel; se guarda cifrada. Déjala vacía para conservar la clave guardada';

  @override
  String get enableBankingLoadBanks => 'Cargar bancos';

  @override
  String get enableBankingNoAuthPage =>
      'Enable Banking no devolvió ninguna página de autorización';

  @override
  String get enableBankingNoCode =>
      'No se encontró ningún código de autorización en la dirección';

  @override
  String get enableBankingRedirect => 'URL de redirección';

  @override
  String get enableBankingRedirectTooltip =>
      'Registrada para la aplicación; el banco vuelve a ella tras la autorización';

  @override
  String get enableBankingStateMismatch =>
      'La dirección pertenece a otra autorización, vuelve a conectar';

  @override
  String get encryptionMode => 'Codificación de datos';

  @override
  String error(Object value) {
    return 'Error: $value';
  }

  @override
  String get errorExpired => 'Tarjeta caducada';

  @override
  String get errorNegative =>
      '¡No puede ser negativa! Por favor, corrija el error';

  @override
  String get example => 'Ejemplo';

  @override
  String get expand => 'Expandir Sección';

  @override
  String get expense => 'Importe de los gastos';

  @override
  String get expenseDateTime => 'Facturados en';

  @override
  String get expenseHeadline => 'Gasto';

  @override
  String get expenseTransfer => 'Importe de la transferencia';

  @override
  String exportFile(Object value) {
    return 'Exportar como archivo .$value';
  }

  @override
  String get exportFileHint =>
      'Los gastos y los ingresos se guardan en una hoja de cálculo, una hoja por mes';

  @override
  String get exportToFile => 'Exportar a archivo';

  @override
  String get failData => 'Importe Deducción';

  @override
  String get finTsApproved => 'Aprobado en la aplicación bancaria';

  @override
  String get finTsBankCode => 'Código bancario (BLZ)';

  @override
  String get finTsCustomerId =>
      'ID de cliente (si es distinto del ID de usuario)';

  @override
  String get finTsDescription =>
      'Importa saldos y movimientos de bancos compatibles con FinTS 4.1 (PIN/TAN). Acceso de solo lectura: no se realizan pagos.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete =>
      'Rellena la URL del servidor, el código bancario, el ID de usuario y el número de registro del producto';

  @override
  String finTsLoginChanged(Object value) {
    return 'El banco ha cambiado los datos de acceso, actualiza el ID de usuario o de cliente: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return 'El banco rechazó el inicio de sesión anterior: $value. ¿Reintentar con el PIN introducido?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint => 'Se usa solo en esta sesión y nunca se guarda';

  @override
  String get finTsProductId => 'Número de registro del producto';

  @override
  String get finTsProductIdTooltip =>
      'Asignado por la Deutsche Kreditwirtschaft al fabricante de la aplicación';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => 'Autenticación de la operación (TAN)';

  @override
  String get finTsTanMedium => 'Seleccionar medio TAN';

  @override
  String get finTsTanMethod => 'Seleccionar método TAN';

  @override
  String get finTsUrl => 'URL del servidor FinTS del banco';

  @override
  String get finTsUserId => 'ID de usuario (inicio de sesión)';

  @override
  String get finTsVersion => 'Versión del protocolo';

  @override
  String get finTsWebUnsupported =>
      'Los servidores bancarios no permiten el acceso desde un navegador. Usa la aplicación de escritorio o móvil.';

  @override
  String get flowTypeInvoice => 'Factura';

  @override
  String get flowTypeTooltip => 'Tipo de Importe Albarán, Factura';

  @override
  String get forecastData => 'Previsión';

  @override
  String get from => 'desde';

  @override
  String get goNextTooltip => 'Siguiente';

  @override
  String get goalHeadline => 'Objetivos';

  @override
  String goalProfit(Object value) {
    return 'Objetivos: $value';
  }

  @override
  String get goalProfitTooltip => 'Beneficio vs Metas Objetivo';

  @override
  String get goalTooltip => 'Objetivos abiertos';

  @override
  String get hasEncrypted => 'Una vez establecidos, no se pueden cambiar';

  @override
  String get helpTooltip => '[Ayuda] Mostrar Descripción de esa Página';

  @override
  String get homeHeadline => 'Inicio';

  @override
  String get homeTooltip => 'Volver a la página principal';

  @override
  String get hour => 'Hora';

  @override
  String get icon => 'Icono';

  @override
  String get iconTooltip => 'Seleccionar icono';

  @override
  String get ignoreTooltip => 'Ignore';

  @override
  String get importAppHint =>
      'Exporte las transacciones a un archivo CSV en la otra aplicación y luego elija el archivo aquí';

  @override
  String get importFileHint =>
      'Elija un archivo con transacciones o un extracto bancario y luego asigne sus columnas';

  @override
  String importFormatMismatch(Object value) {
    return 'El archivo no parece una exportación de $value';
  }

  @override
  String get importFromApp => 'Importar desde otra aplicación';

  @override
  String get importFromFile => 'Importar desde archivo';

  @override
  String get importHeadline => 'Importar / Exportar';

  @override
  String importNotImported(Object value) {
    return 'No importadas (transferencias, programadas o vacías): $value';
  }

  @override
  String get income => 'Importe de los ingresos';

  @override
  String get incomeHeadline => 'Ingresos';

  @override
  String get incomeHealth => 'Radar de salud de ingresos';

  @override
  String get incomeTooltip => 'Establecer detalles de ingresos';

  @override
  String get integrationAccessDenied =>
      'El acceso se ha revocado o las credenciales son incorrectas';

  @override
  String get integrationConnect => 'Conectar';

  @override
  String get integrationDateFrom => 'Importar movimientos desde';

  @override
  String get integrationDefaultBudgetCategory =>
      'Categoría de presupuesto predeterminada';

  @override
  String get integrationDisconnect => 'Desconectar';

  @override
  String get integrationForget => 'Olvidar el acceso';

  @override
  String get integrationHeadline => 'Integraciones';

  @override
  String integrationHttpError(Object value) {
    return 'El servicio respondió con un error (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired =>
      'Solo se permiten direcciones seguras (HTTPS)';

  @override
  String get integrationImport => 'Importar movimientos';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return 'Importados: $added, omitidos por existir ya: $skipped, pendientes (no importados): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return 'Importe no válido: $value';
  }

  @override
  String get integrationNoAccounts =>
      'El banco no ha proporcionado ninguna cuenta';

  @override
  String get integrationPaymentRequired =>
      'El servicio requiere un pago para el acceso';

  @override
  String get integrationSelectTarget =>
      'Selecciona la cuenta y la categoría de presupuesto para la importación';

  @override
  String integrationServiceError(Object value) {
    return 'Mensaje del servicio: $value';
  }

  @override
  String get integrationUnexpectedResponse =>
      'Respuesta inesperada del servicio';

  @override
  String get investecApiKey => 'Clave de API';

  @override
  String get investecClientId => 'ID de cliente';

  @override
  String get investecCredentialsTooltip =>
      'Se crea en Investec Online en Investec Developer → API keys; se guarda cifrado';

  @override
  String get investecDescription =>
      'Importa saldos y transacciones de cuentas de Investec Private Banking (Sudáfrica) a través de la Programmable Banking API con tus propias claves de API. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get investecHeadline => 'Investec Programmable Banking (Sudáfrica)';

  @override
  String get investecIncomplete =>
      'Rellena el ID de cliente, el secreto y la clave de API';

  @override
  String get investecSandbox => 'Sandbox (datos de prueba)';

  @override
  String get investecSecret => 'Secreto';

  @override
  String get investecSteps =>
      'Cómo obtener las claves de API:\n1. Inicia sesión en Investec Online y regístrate en Investec Developer (Programmable Banking)\n2. Abre API keys y crea una clave con acceso a cuentas y transacciones\n3. Confírmala con la verificación en dos pasos y copia el ID de cliente, el secreto y la clave de API\n4. Pégalos abajo y pulsa «Conectar»';

  @override
  String get invoiceHeadline => 'Invoices';

  @override
  String invoiceSum(Object value) {
    return 'Facturas: $value';
  }

  @override
  String get isCleaned => 'Eliminar datos existentes';

  @override
  String get isCreated => 'Ya creado, siga los siguientes pasos';

  @override
  String get isEncrypted => 'El archivo está encriptado (por defecto)';

  @override
  String get isRequired => 'requerido';

  @override
  String get language => 'Language';

  @override
  String get left => 'izquierda';

  @override
  String get lightMode => 'Light';

  @override
  String get link => 'Uniform Resource Locator (URL)';

  @override
  String get managerHeadline => 'Gestor';

  @override
  String get mcpCopyCommand => 'Copiar comando para Claude Code';

  @override
  String get mcpCopyConfig => 'Copiar configuración JSON';

  @override
  String get mcpDescription =>
      'Permite que asistentes de IA como Claude lean tus cuentas, presupuestos, metas y transacciones mediante el Model Context Protocol. El servidor se ejecuta dentro de esta aplicación y solo acepta conexiones de este ordenador con el token de acceso de abajo. Es de solo lectura, salvo que permitas añadir transacciones.';

  @override
  String get mcpEnable => 'Ejecutar servidor MCP';

  @override
  String get mcpHeadline => 'Asistentes de IA (MCP)';

  @override
  String get mcpPort => 'Puerto';

  @override
  String get mcpPortInvalid => 'El puerto debe ser un número de 1024 a 65535';

  @override
  String get mcpPrivacy =>
      'Lo que lee un asistente se envía a su proveedor. Apaga el servidor cuando no lo uses.';

  @override
  String get mcpResetToken => 'Nuevo token';

  @override
  String get mcpToken => 'Token de acceso';

  @override
  String get mcpUrl => 'Dirección del servidor';

  @override
  String get mcpWrite => 'Permitir añadir gastos, ingresos y transferencias';

  @override
  String get mcpWriteHint =>
      'Un asistente puede registrar transacciones nuevas; las existentes nunca se modifican. Vuelve a conectar el asistente para aplicarlo';

  @override
  String get meaning => 'Meaning';

  @override
  String get metricsHeadline => 'Metrics';

  @override
  String get metricsTooltip => 'Métricas';

  @override
  String get milestones => 'Hitos';

  @override
  String get minute => 'Minuto';

  @override
  String get missingContent => 'No se puede procesar el archivo (o se cancela)';

  @override
  String get monobankCreateAccount => 'Crear cuenta';

  @override
  String get monobankDescription =>
      'Importación de saldos y movimientos de tarjetas y huchas de monobank con un token personal. monobank permite una solicitud por minuto: importar un período largo tarda varios minutos. Acceso de solo lectura: no se realizan pagos.';

  @override
  String get monobankHeadline => 'monobank Personal API (Ucrania)';

  @override
  String get monobankJar => 'Hucha';

  @override
  String monobankProgress(Object done, Object total) {
    return 'Solicitando extractos: $done de $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank permite una solicitud por minuto: la siguiente en $value s';
  }

  @override
  String get monobankToken => 'Token personal';

  @override
  String get monobankTokenSteps =>
      'Cómo obtener un token personal:\n1. Abra api.monobank.ua en un navegador\n2. Escanee el código QR con la aplicación monobank y confirme el acceso\n3. Copie el token de la página\n4. Péguelo abajo y pulse «Conectar»\n5. Vincule cada tarjeta o hucha a una cuenta (o cree una) e importe';

  @override
  String get monobankTokenTooltip =>
      'Se emite en api.monobank.ua tras escanear el código QR en la aplicación monobank; se guarda cifrado';

  @override
  String get monzoApprove =>
      'Aprueba el acceso en la app de Monzo y luego vuelve a pulsar «Conectar»';

  @override
  String get monzoClientId => 'ID de cliente';

  @override
  String get monzoClientSecret => 'Secreto de cliente';

  @override
  String get monzoClientSecretTooltip =>
      'Se muestra para el cliente OAuth en developers.monzo.com; se guarda cifrado. Déjalo vacío para conservar el secreto guardado';

  @override
  String get monzoCode =>
      'Dirección de la página abierta tras el inicio de sesión';

  @override
  String get monzoCodeTooltip =>
      'Si Fingrom no se ha abierto automáticamente, copia la dirección del navegador y pégala aquí';

  @override
  String get monzoDescription =>
      'Importa saldos y transacciones de cuentas de Monzo con tu propio cliente OAuth registrado en developers.monzo.com (solo para uso personal). El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get monzoExpired => 'El acceso a Monzo ha caducado: vuelve a conectar';

  @override
  String monzoFullHistory(Object value) {
    return 'El historial completo está disponible hasta las $value: elige una fecha anterior e importa ahora. Después, Monzo solo ofrece los últimos 90 días';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (Reino Unido)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo solo ofrece los últimos 90 días: los movimientos se importan desde el $value';
  }

  @override
  String get monzoIncomplete =>
      'Rellena el ID de cliente, el secreto de cliente y la URL de redirección';

  @override
  String get monzoRedirect => 'URL de redirección';

  @override
  String get monzoRedirectTooltip =>
      'Configura exactamente esta dirección para el cliente OAuth; Monzo vuelve a ella tras el inicio de sesión';

  @override
  String get monzoSteps =>
      'Cómo conectar:\n1. Inicia sesión en developers.monzo.com con el correo electrónico de tu cuenta de Monzo\n2. Abre Clients → New OAuth Client, elige «Confidential» y configura la URL de redirección que se muestra abajo\n3. Copia el ID de cliente y el secreto de cliente, pégalos abajo y pulsa «Conectar»\n4. Abre el enlace enviado por correo electrónico, aprueba el acceso en la app de Monzo y vuelve a pulsar «Conectar»\n5. Importa enseguida: el historial completo solo está disponible durante 5 minutos tras la aprobación; después, solo los últimos 90 días';

  @override
  String get navigationTooltip => 'Abrir menú principal';

  @override
  String netProfit(Object value) {
    return 'Beneficio: $value';
  }

  @override
  String get noChartData =>
      'Faltan datos (o no son suficientes) para mostrarlos';

  @override
  String get notificationAccessSettings => 'Acceso a notificaciones';

  @override
  String get notificationAccessSteps =>
      'Cómo conceder el acceso:\n1. Pulsa \"Conceder acceso\" para abrir los ajustes del sistema\n2. Permite que Fingrom lea las notificaciones\n3. Si Android indica un ajuste restringido: abre la información de la aplicación Fingrom → ⋮ → \"Permitir ajustes restringidos\" y vuelve a intentarlo\n4. Vuelve a Fingrom y selecciona las aplicaciones cuyas notificaciones se leerán';

  @override
  String get notificationAccounts => 'Palabras clave de cuentas';

  @override
  String get notificationAccountsTooltip =>
      'Palabras que identifican la cuenta en una notificación (últimos dígitos de la tarjeta, nombre del monedero): escriba una palabra y pulse Enter para añadirla. Si no, se usa la cuenta predeterminada de la aplicación';

  @override
  String get notificationApps => 'Aplicaciones cuyas notificaciones se leen';

  @override
  String notificationAutoImported(Object value) {
    return 'Añadidos desde notificaciones: $value';
  }

  @override
  String get notificationAutoTooltip =>
      'Las notificaciones reconocidas se añaden sin confirmación: al instante mientras Fingrom está abierto, si no, en el siguiente inicio. Las no reconocidas esperan revisión';

  @override
  String get notificationBalance => 'Palabras clave de saldo';

  @override
  String get notificationBalanceTooltip =>
      'Palabras que preceden a un importe a ignorar (saldo, límite): escriba una palabra y pulse Enter para añadirla';

  @override
  String notificationCaptured(Object value) {
    return 'Notificaciones capturadas: $value';
  }

  @override
  String get notificationClear => 'Borrar capturadas';

  @override
  String get notificationCurrencyTooltip =>
      'Los importes sin moneda (p. ej. Cargo 20,00) se toman en esta moneda';

  @override
  String get notificationDefaultAccount => 'Cuenta predeterminada';

  @override
  String get notificationDescription =>
      'Crea movimientos a partir de las notificaciones de las aplicaciones bancarias y de pago de este dispositivo. Solo se leen las notificaciones de las aplicaciones seleccionadas, que permanecen en el dispositivo hasta su importación. El importe y la moneda se reconocen automáticamente.';

  @override
  String get notificationGrant => 'Conceder acceso';

  @override
  String get notificationIncome => 'Palabras clave de ingreso';

  @override
  String get notificationIncomeTooltip =>
      'Palabras que marcan una notificación como ingreso: escriba una palabra y pulse Enter para añadirla';

  @override
  String get notificationMerchant => 'Etiquetas de comercio';

  @override
  String get notificationMerchantTooltip =>
      'Palabras seguidas de dos puntos y un comercio (Lugar: Tienda): escribe una palabra y pulsa Enter para añadirla';

  @override
  String get notificationNoApps =>
      'Aún no se han recibido notificaciones: las aplicaciones aparecen aquí después de publicar una notificación';

  @override
  String get notificationUnparsed => 'No reconocido';

  @override
  String get notifyHeadline => 'Notificaciones Parser';

  @override
  String get ok => 'OK';

  @override
  String get orderPin => 'Orden priorizado';

  @override
  String get orderUnpin => 'Orden generalizado';

  @override
  String get outputFile => 'Destino del fichero';

  @override
  String get parseFile => 'Analizar archivo';

  @override
  String get password => 'Contraseña';

  @override
  String get path => 'Nombre del archivo (para guardar en, o cargar desde)';

  @override
  String get paymentType => 'Intervalo de pago';

  @override
  String get paymentsHeadline => 'Pagos periódicos';

  @override
  String get pearDisabled => 'desactivado';

  @override
  String get pearLoading => 'En curso...';

  @override
  String get peerAccept => 'aceptar';

  @override
  String get peerAction => 'Acción';

  @override
  String get peerClosed => 'terminated';

  @override
  String get peerConnect => 'Connect Device';

  @override
  String get peerConnectBtn => 'connect';

  @override
  String get peerDelete => 'borrar';

  @override
  String get peerDevice => 'Connected Devices';

  @override
  String get peerId => 'Su identificador de dispositivo para la conexión';

  @override
  String get peerOffline => 'desconectado';

  @override
  String get peerOnline => 'connected';

  @override
  String get peerOtherId => 'Identificador de dispositivo para la conexión';

  @override
  String get peerPending => 'pendiente';

  @override
  String get peerPing => 'ping';

  @override
  String get peerSent =>
      'Los datos se transfieren a los Dispositivos conectados';

  @override
  String get peerStatus => 'Status';

  @override
  String get peerSync => 'Transferencia de datos';

  @override
  String pickFile(Object value) {
    return 'Recoger archivo .$value';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Se muestra en el Plaid Dashboard (Developers → Keys)';

  @override
  String get plaidConnectBank => 'Conectar banco';

  @override
  String get plaidCountries => 'Países';

  @override
  String get plaidCountriesTooltip =>
      'Códigos ISO de los países de tus bancos, separados por comas (p. ej., US, CA, GB, ES)';

  @override
  String get plaidDescription =>
      'Importa saldos y movimientos de bancos de EE. UU., Canadá, el Reino Unido y Europa mediante Plaid con tus propias claves del Plaid Dashboard (el plan gratuito Trial permite 10 conexiones bancarias reales). El secreto se queda en este dispositivo. Acceso de solo lectura: no se realizan pagos.';

  @override
  String get plaidDisconnected =>
      'La conexión con el banco requiere tu atención (p. ej., un nuevo inicio de sesión o renovar el consentimiento): vuelve a conectar el banco';

  @override
  String get plaidEnvironment => 'Entorno';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Rellena el Client ID, el secreto y los países';

  @override
  String get plaidLinkOpened =>
      'Inicia sesión en tu banco en la página de Plaid abierta y luego vuelve a Fingrom';

  @override
  String get plaidLinkPending =>
      'Aún no se ha conectado ningún banco en la página de Plaid abierta: termínala o vuelve a pulsar «Conectar banco»';

  @override
  String get plaidNoItems =>
      'Aún no hay ningún banco conectado: pulsa «Conectar banco»';

  @override
  String get plaidNotReady =>
      'Plaid aún está obteniendo los movimientos del banco: inténtalo de nuevo en unos minutos';

  @override
  String get plaidSecret => 'Secreto';

  @override
  String get plaidSecretTooltip =>
      'Secreto del entorno elegido; se guarda cifrado. Déjalo vacío para conservar el guardado';

  @override
  String get plaidSteps =>
      'Cómo conectar:\n1. Regístrate en dashboard.plaid.com (elige «Personal use» para el plan gratuito Trial)\n2. Copia el Client ID y el secreto del entorno (Developers → Keys)\n3. Rellénalos abajo junto con los países de tus bancos (sandbox: datos de prueba, inicia sesión en un banco como «user_good» con «pass_good»)\n4. Pulsa «Conectar banco» e inicia sesión en tu banco en la página de Plaid abierta; de vuelta en Fingrom, pulsa «Conectar» si no se muestran las cuentas\n5. Selecciona la cuenta y la categoría del presupuesto y pulsa «Importar movimientos»';

  @override
  String pongStatus(Object uuid) {
    return 'Petición tomada de $uuid';
  }

  @override
  String get privatBankAdd => 'Añadir cuenta';

  @override
  String get privatBankDescription =>
      'Importar saldos y transacciones de cuentas empresariales (autónomos y empresas) de Privat24 for Business con un token de Autoclient. La API no admite cuentas personales. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (Ucrania)';

  @override
  String get privatBankIban => 'IBAN de la cuenta';

  @override
  String get privatBankIbanInvalid =>
      'Introduzca un IBAN ucraniano: UA seguido de 27 dígitos';

  @override
  String get privatBankIbanTooltip =>
      'La API no proporciona una lista de cuentas: añada los IBAN de las cuentas uno a uno';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank está preparando los extractos (fase $value): vuelva a intentarlo en unos minutos';
  }

  @override
  String get privatBankRemove => 'Eliminar cuenta';

  @override
  String get privatBankToken => 'Token de Autoclient';

  @override
  String get privatBankTokenSteps =>
      'Cómo obtener un token de Autoclient:\n1. Inicie sesión en Privat24 for Business\n2. Abra Integración (Autoclient)\n3. Actívela y copie el token\n4. Péguelo abajo y pulse «Conectar»\n5. Añada los IBAN de las cuentas que desea importar';

  @override
  String get privatBankTokenTooltip =>
      'Se emite en Privat24 for Business en Integración (Autoclient); se guarda cifrado';

  @override
  String get processIsFinished => 'Finalizado';

  @override
  String progress(Object value) {
    return 'Progreso: $value%';
  }

  @override
  String get raiseData => 'Importe Adición';

  @override
  String get recoveryHeadline => 'Recuperación';

  @override
  String get recoveryTooltip => 'Recover From';

  @override
  String get releases => 'Libera';

  @override
  String get reset => 'Restablecer';

  @override
  String get returnBack => 'Volver atrás';

  @override
  String get roadmap => 'Hoja de ruta';

  @override
  String get saveNotification => 'Cambios guardados';

  @override
  String get saveSettingsTooltip => 'Guardar';

  @override
  String get saveTooltip => 'Guardar en';

  @override
  String search(Object value) {
    return 'Mostrar por patrón \'$value\'';
  }

  @override
  String get searchTooltip => 'Buscar';

  @override
  String get secureBioNotMatch => '¡Error de autenticación! Inténtalo de nuevo';

  @override
  String get secureBioPromptReason => 'Autentícate para continuar';

  @override
  String get secureBioPromptTitle => 'Autenticación biométrica';

  @override
  String get secureOtpCode => 'Código de contraseña de un solo uso';

  @override
  String get secureOtpCodeInvalid =>
      '¡No es válido! Por favor, obtenga un nuevo código e introdúzcalo.';

  @override
  String get secureOtpDeactivated =>
      'La protección con contraseña está desactivada';

  @override
  String get securePassword => 'Contraseña (Frase de recuperación)';

  @override
  String get securePasswordEmpty => '¡La contraseña no puede estar vacía!';

  @override
  String get securePasswordNotMatch => '¡Las contraseñas no coinciden!';

  @override
  String get securePasswordRepeat => 'Repetir contraseña';

  @override
  String get securityHeadline => 'Seguridad';

  @override
  String get settingsBaseHeadline => 'Básico';

  @override
  String get settingsHeadline => 'Configuración';

  @override
  String get settingsSaved => '¡Configuración guardada!';

  @override
  String get simpleFinDescription =>
      'Importa saldos y movimientos de bancos y emisores de tarjetas de EE. UU. mediante un SimpleFIN Bridge. Acceso de solo lectura: no se realizan pagos.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'El SimpleFIN Bridge devolvió una dirección de acceso sin credenciales';

  @override
  String get simpleFinToken => 'Token de configuración de SimpleFIN';

  @override
  String get simpleFinTokenClaimed =>
      'El token de configuración no existe o ya se ha utilizado';

  @override
  String get simpleFinTokenInvalid =>
      'Token de configuración de SimpleFIN no válido';

  @override
  String get simpleFinTokenTooltip =>
      'Se crea en tu SimpleFIN Bridge (p. ej., bridge.simplefin.org) para esta aplicación; solo puede usarse una vez';

  @override
  String get skipFromTotals => 'Excluir de los totales';

  @override
  String get skipTooltip => 'Saltar Paso(s)';

  @override
  String get sortTooltip => 'Ordenar elementos';

  @override
  String get sortingAmountAsc => 'Importe Ascendente';

  @override
  String get sortingAmountDesc => 'Importe Descendente';

  @override
  String get sortingCreatedAtAsc => 'Creado En Ascendente';

  @override
  String get sortingCreatedAtDesc => 'Creado En Descendente';

  @override
  String get sortingTitleAsc => 'Título Ascendente';

  @override
  String get sortingTitleDesc => 'Título Descendente';

  @override
  String get sortingUpdatedAtAsc => 'Actualizado En Ascendente';

  @override
  String get sortingUpdatedAtDesc => 'Actualizado En Descendente';

  @override
  String get spent => 'gastado';

  @override
  String get splitCancelTooltip => 'Anular división por mes';

  @override
  String get splitHeadline => 'Dividir la factura';

  @override
  String get splitTooltip => 'Declarar límites por mes';

  @override
  String get starlingDescription =>
      'Importa saldos y transacciones de cuentas de Starling Bank con un token de acceso personal de tu cuenta de desarrollador gratuita. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get starlingHeadline => 'Starling Bank Personal Access (Reino Unido)';

  @override
  String get starlingScopes =>
      'Al token le falta un permiso: créalo con los ámbitos \"account:read\", \"balance:read\" y \"transaction:read\"';

  @override
  String get starlingToken => 'Token de acceso personal';

  @override
  String get starlingTokenSteps =>
      'Cómo obtener un token de acceso personal:\n1. Regístrate en developer.starlingbank.com (gratis)\n2. Abre Personal Access, añade tu cuenta de Starling y apruébala en la app de Starling\n3. Crea un token con los ámbitos \"account:read\", \"balance:read\" y \"transaction:read\"\n4. Pégalo abajo y pulsa «Conectar»';

  @override
  String get starlingTokenTooltip =>
      'Se crea en developer.starlingbank.com en Personal Access; se guarda cifrado';

  @override
  String get subscription =>
      'Al tratarse de un proyecto de código abierto, la suscripción no desbloqueará ninguna función adicional. Sin embargo, serviría como inversión en la continua evolución y mejora de la aplicación, y para preservar su disponibilidad.';

  @override
  String get subscriptionCoffee => 'Comprar un café';

  @override
  String get subscriptionDonorbox => 'Suscribirse a través de Donorbox';

  @override
  String get subscriptionGithub => 'Suscribirse a través de GitHub';

  @override
  String get subscriptionHeadline => 'Patrocinio';

  @override
  String get subscriptionPatreon => 'Suscribirse a través de Patreon';

  @override
  String get subscriptionPaypal => 'Comprar un café (PayPal)';

  @override
  String get subscriptionTooltip => 'Apoyar (Patrocinio)';

  @override
  String get success => 'Éxito';

  @override
  String get summary => 'Resumen';

  @override
  String get symbol => 'Symbol';

  @override
  String get syncHeadline => 'Sincronizar dispositivos';

  @override
  String get systemMode => 'System';

  @override
  String get tags => 'Etiquetas';

  @override
  String get tagsEmpty =>
      'No se encontró nada para las etiquetas seleccionadas';

  @override
  String get tagsHeadline => 'Buscar por etiquetas';

  @override
  String get tagsTooltip =>
      'Pulse Enter o escriba una coma para añadir una etiqueta';

  @override
  String get tapToOpen => 'Tap to Open';

  @override
  String get targetAmount => 'Importe objetivo';

  @override
  String get tellerAccessToken => 'Token de acceso';

  @override
  String get tellerAccessTokenTooltip =>
      'Se muestra en la página de conexión tras vincular un banco: pégalo aquí si Fingrom no se ha abierto automáticamente';

  @override
  String get tellerAppId => 'ID de la aplicación';

  @override
  String get tellerAppIdTooltip =>
      'Se muestra en el Teller Dashboard, empieza por \"app_\"';

  @override
  String get tellerCertificate => 'Certificado (PEM)';

  @override
  String get tellerCertificateInvalid =>
      'Certificado no válido: se espera un bloque PEM \"CERTIFICATE\"';

  @override
  String get tellerCertificateTooltip =>
      'Se emite en el Teller Dashboard (Certificates); se guarda cifrado. Déjalo vacío para conservar el certificado guardado';

  @override
  String get tellerConnectBank => 'Conectar banco';

  @override
  String get tellerConnectPage => 'Página de conexión';

  @override
  String get tellerConnectPageTooltip =>
      'Abre Teller Connect en un navegador y devuelve el token de acceso a Fingrom';

  @override
  String get tellerDescription =>
      'Importa saldos y movimientos de bancos y emisores de tarjetas de EE. UU. mediante Teller con tu propia aplicación registrada en teller.io (el plan gratuito permite 100 conexiones bancarias reales). Acceso de solo lectura: no se realizan pagos.';

  @override
  String get tellerDisconnected =>
      'La conexión con el banco requiere tu atención (p. ej., un nuevo inicio de sesión o un código de confirmación): vuelve a conectar el banco';

  @override
  String get tellerEnvironment => 'Entorno';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      'Rellena el ID de la aplicación; el certificado y la clave privada son necesarios para los datos bancarios reales';

  @override
  String get tellerKey => 'Clave privada (PEM)';

  @override
  String get tellerKeyInvalid =>
      'Clave privada no válida: se espera un bloque PEM \"PRIVATE KEY\"';

  @override
  String get tellerKeyTooltip =>
      'Se descarga junto con el certificado; se guarda cifrada. Déjala vacía para conservar la clave guardada';

  @override
  String get tellerMissingCertificate =>
      'Teller ha rechazado la solicitud sin un certificado de cliente: sube el certificado y la clave privada, o elige sandbox';

  @override
  String get tellerSteps =>
      'Cómo conectar:\n1. Regístrate en teller.io y abre el Teller Dashboard\n2. Copia el ID de la aplicación y, a continuación, crea y descarga un certificado con su clave privada (Certificates)\n3. Rellénalos abajo y elige el entorno (sandbox: datos de prueba, inicia sesión en un banco como \"username\" con \"password\")\n4. Pulsa «Conectar banco» e inicia sesión en tu banco en la página abierta\n5. Selecciona la cuenta y la categoría de presupuesto y pulsa «Importar movimientos»';

  @override
  String get tellerUpload => 'Subir archivo';

  @override
  String get termPrivacy => 'Política de privacidad';

  @override
  String get termUse => 'Condiciones de uso';

  @override
  String get title => 'Title';

  @override
  String get titleAccountTooltip => 'Introducir identificador de cuenta';

  @override
  String get titleBudgetTooltip => 'Nombre de la categoría presupuestaria';

  @override
  String get titleGoal => 'Goal';

  @override
  String get titleGoalTooltip => 'Defina la descripción del objetivo';

  @override
  String get to => 'a';

  @override
  String get total => 'total';

  @override
  String get transactionFile =>
      'Archivo de registro de transacciones Fingrom (.log)';

  @override
  String get transferHeadline => 'Transferencia';

  @override
  String get transferTooltip => 'Establecer detalles de transferencia';

  @override
  String get transfersHeadline => 'Transferencias';

  @override
  String get typeButton => 'Botón';

  @override
  String get upDescription =>
      'Importa saldos y transacciones de cuentas de gastos y de ahorro de Up con un token de acceso personal. Las transferencias entre cuentas de Up vinculadas (incluidos los Round Ups) se importan como transferencias. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get upHeadline => 'Up Banking API (Australia)';

  @override
  String get upToken => 'Token de acceso personal';

  @override
  String get upTokenSteps =>
      'Cómo obtener un token de acceso personal:\n1. Abre la app de Up y ve a Data sharing → Personal Access Token (o inicia sesión en api.up.com.au)\n2. Crea un token y cópialo (empieza por \"up:yeah:\"); un token nuevo sustituye al anterior\n3. Pégalo abajo y pulsa «Conectar»\n4. Vincula todas las cuentas de Up (incluidas las de ahorro) para que las transferencias entre ellas se importen como transferencias';

  @override
  String get upTokenTooltip =>
      'Se crea en la app de Up o en api.up.com.au; se guarda cifrado. Solo el token más reciente es válido';

  @override
  String get updateAccountTooltip => 'Actualizar cuenta';

  @override
  String get updateBillTooltip => 'Actualizar factura';

  @override
  String get updateBudgetTooltip => 'Actualizar categoría presupuestaria';

  @override
  String get updateGoalTooltip => 'Actualizar objetivo';

  @override
  String get updatePaymentTooltip => 'Actualizar pago';

  @override
  String get username => 'Nombre de usuario (cuenta)';

  @override
  String get uuid => 'Identificador único de transacción';

  @override
  String get validTillDate => 'Fecha de validez';

  @override
  String get webDav =>
      'Autoría y control de versiones distribuido por la Web (WebDav)';

  @override
  String get wiseDescription =>
      'Importa saldos y transacciones de cuentas multidivisa de Wise con un token de API personal. Las conversiones entre saldos vinculados se importan como transferencias. El acceso es de solo lectura: no se realizan pagos.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles =>
      'No hay perfiles de Wise disponibles para el token';

  @override
  String get wiseProfile => 'Perfil';

  @override
  String get wiseScaRequired =>
      'Wise requiere una autenticación reforzada del cliente: abre el extracto de este saldo en la aplicación de Wise y vuelve a intentarlo';

  @override
  String get wiseToken => 'Token de API personal';

  @override
  String get wiseTokenSteps =>
      'Cómo obtener un token de API personal:\n1. Inicia sesión en wise.com desde un navegador (los tokens no se pueden crear en la app móvil)\n2. Abre Ajustes → Integraciones y herramientas → Tokens de API\n3. Elige «Añadir nuevo token», ponle un nombre (p. ej., Fingrom) y selecciona el acceso «Solo lectura»\n4. Confirma con la verificación en dos pasos y copia el token\n5. Pégalo abajo y pulsa «Conectar»';

  @override
  String get wiseTokenTooltip =>
      'Se crea en Wise en Ajustes → Tokens de API (de solo lectura, si está disponible); se guarda cifrado';

  @override
  String get zoomState => 'Acercar / Alejar';
}
