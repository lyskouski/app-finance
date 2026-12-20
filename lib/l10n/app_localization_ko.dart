// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get a =>
      'RUN `dart run grinder sort-translations --quiet` FOR ORDERING';

  @override
  String get aboutHeadline => '정보';

  @override
  String get account => '계정';

  @override
  String get accountFrom => '계정에서';

  @override
  String get accountHeadline => '계정';

  @override
  String get accountTo => '계정으로 이동';

  @override
  String get accountTooltip => '계좌 개설';

  @override
  String get accountType => '계좌 유형';

  @override
  String get accountTypeTooltip => '계좌 유형 선택';

  @override
  String get activate => '활성화';

  @override
  String get actualData => '과거 데이터';

  @override
  String get addAccountTooltip => '계정 추가';

  @override
  String get addBudgetTooltip => '새 예산 카테고리 추가';

  @override
  String get addGoalTooltip => '새 목표 추가';

  @override
  String get addMainTooltip => '청구서, 수입 또는 이체 추가';

  @override
  String afterNDays(Object value) {
    return '$value일 후';
  }

  @override
  String get akahuAppToken => 'App ID 토큰';

  @override
  String get akahuDescription =>
      'Akahu에 연결된 뉴질랜드 은행의 잔액과 거래를 본인의 무료 개인 앱으로 가져옵니다. Akahu는 자체 일정(매일)에 따라 은행 데이터를 새로 고치므로 최신 거래가 나중에 표시될 수 있습니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get akahuHeadline => 'Akahu Personal App (뉴질랜드)';

  @override
  String get akahuInactive =>
      'Akahu가 이 계좌에 대한 접근 권한을 잃었습니다. my.akahu.nz/connections에서 다시 연결하세요';

  @override
  String get akahuIncomplete => 'App ID 토큰과 사용자 액세스 토큰을 입력하세요';

  @override
  String get akahuRefresh => '데이터 새로 고침';

  @override
  String get akahuRefreshed =>
      'Akahu에 은행에서 새 데이터를 가져오도록 요청했습니다. 몇 분 후에 가져오기를 다시 시도하세요(시간당 최대 1회)';

  @override
  String get akahuSteps =>
      '토큰 받는 방법:\n1. my.akahu.nz에 가입하고 은행을 연결합니다\n2. \"Developers\" 페이지를 열고 개발자 약관에 동의한 뒤 다중 인증을 설정합니다\n3. App ID 토큰과 사용자 액세스 토큰을 복사합니다\n4. 아래에 붙여 넣고 \"연결\"을 누릅니다';

  @override
  String get akahuTokenTooltip =>
      'my.akahu.nz의 \"Developers\" 페이지에 표시됩니다. 암호화되어 저장됩니다';

  @override
  String get akahuUserToken => '사용자 액세스 토큰';

  @override
  String get amountFrom => '시작 금액';

  @override
  String get amountTo => '종료 금액';

  @override
  String appBuild(Object build) {
    return '빌드: $build';
  }

  @override
  String get appInitHeadline => '프로젝트 초기화';

  @override
  String get appStartHeadline => '초기 설정';

  @override
  String get appTitle => 'Fingrom';

  @override
  String appVersion(Object version) {
    return '버전 $version';
  }

  @override
  String get automationHeadline => '자동화';

  @override
  String get automationTypeDays => '며칠 후';

  @override
  String get backTooltip => '뒤로 돌아가기';

  @override
  String get balance => '실제 잔액';

  @override
  String get balanceDate => '잔액 날짜 업데이트';

  @override
  String get balanceDateTooltip => '이 날짜 이전의 결과 및 수입은 잔액에 영향을 미치지 않습니다.';

  @override
  String get balanceTooltip => '잔액 설정';

  @override
  String get bankAccount => '은행 계좌';

  @override
  String get bill => '청구서';

  @override
  String get billHeadline => '청구서';

  @override
  String get billSetTooltip => '금액 설정';

  @override
  String billSum(Object value) {
    return '청구서: $value';
  }

  @override
  String get billTooltip => '청구서 열기';

  @override
  String get billTypeTooltip => '[유형] 청구서, 수입 또는 이체';

  @override
  String get brightnessTheme => '밝기 테마';

  @override
  String get btnAdd => '추가';

  @override
  String get btnCancel => '취소';

  @override
  String get btnConfirm => '확인';

  @override
  String get btnMore => '더 보기';

  @override
  String get budget => '예산 카테고리';

  @override
  String get budgetHeadline => '예산';

  @override
  String get budgetLimit => '월별 한도';

  @override
  String get budgetLimitHeadline => '한도 조정';

  @override
  String get budgetPositive => '예산, 요약 처리기';

  @override
  String get budgetPositiveOff => '부정적인 값 무시';

  @override
  String get budgetPositiveOn => '부정적인 값 포함';

  @override
  String get budgetRelativeLimit => '월별 상대 계수';

  @override
  String get budgetTooltip => '열린 예산 유형';

  @override
  String get budgetType => '예산 책정 간격';

  @override
  String get budgetTypeAsIs => '무제한';

  @override
  String get budgetTypeFixed => '고정';

  @override
  String get budgetTypeMonth => '매월';

  @override
  String get budgetTypeRelative => '상대';

  @override
  String get budgetTypeWeek => '매주';

  @override
  String get budgetTypeYear => '연간';

  @override
  String get cash => '현금';

  @override
  String get chartBarRace => '카테고리별 바 경쟁';

  @override
  String get chartFlow => '흐름 차트: 카테고리별 수입과 지출';

  @override
  String get chartFlowCarried => '이월';

  @override
  String get chartFlowDeficit => '초과 지출';

  @override
  String get chartFlowOther => '기타';

  @override
  String get chartFlowUnspent => '미사용';

  @override
  String get chartForecast => '예측 차트';

  @override
  String get chartOHLC => '캔들스틱(OHLC) 차트';

  @override
  String get chartYtdExpense => '연도별 비용';

  @override
  String get clear => '드롭 가치';

  @override
  String get closeTooltip => '닫기';

  @override
  String get closedAt => '완료된 날짜까지';

  @override
  String get cmpChart => '다이어그램';

  @override
  String get cmpRecent => '최근 항목';

  @override
  String get cmpRecentCount => '목록 크기';

  @override
  String get coAuthor => '저자';

  @override
  String get coConsult => '어드바이저';

  @override
  String get coDeveloper => '개발자';

  @override
  String get coNew => '참여';

  @override
  String get coPromoter => '프로모터';

  @override
  String get coTranslator => '번역가';

  @override
  String get coef => '계수';

  @override
  String get collapse => '접기(복원) 섹션';

  @override
  String get color => '색상';

  @override
  String get colorApp => '사용자 지정';

  @override
  String get colorBackground => '배경';

  @override
  String get colorDark => '다크';

  @override
  String get colorInversePrimary => '역 기본';

  @override
  String get colorInverseSurface => '역 표면';

  @override
  String get colorLight => '빛';

  @override
  String get colorOnInverseSurface => '역 표면 켜기';

  @override
  String get colorOnSecondary => '보조에';

  @override
  String get colorOnSecondaryContainer => '컨테이너에';

  @override
  String get colorPrimary => '기본';

  @override
  String get colorRestore => '팔레트 재설정';

  @override
  String get colorSecondary => '보조';

  @override
  String get colorSystem => '기본값';

  @override
  String get colorTheme => '팔레트';

  @override
  String get colorTooltip => '색상 선택';

  @override
  String get colorType => '색상 유형';

  @override
  String get colorUser => '개인';

  @override
  String columnMap(Object value) {
    return '\'$value\' 열에 대한 매핑';
  }

  @override
  String columnMapTooltip(Object value) {
    return '\'$value\' - 열 매핑 선택';
  }

  @override
  String get completeGoalTooltip => '목표 완료';

  @override
  String get confirmHeader => '작업 확인';

  @override
  String get confirmTooltip => '확실하신가요? 이 작업은 실행 취소할 수 없습니다.';

  @override
  String get contributors => '기여자';

  @override
  String get conversion => '전환';

  @override
  String conversionMessage(Object currency) {
    return '$currency 로 전환';
  }

  @override
  String get copiedToClipboard => '클립보드에 복사됨';

  @override
  String get createAccountHeader => '새 계정 만들기';

  @override
  String get createAccountTooltip => '새 계정 만들기';

  @override
  String get createBillHeader => '새 트랜잭션 만들기';

  @override
  String get createBillTooltip => '새 청구서 추가';

  @override
  String get createBudgetHeader => '새 예산 카테고리';

  @override
  String get createBudgetTooltip => '새 예산 카테고리 만들기';

  @override
  String get createGoalHeader => '목표 만들기';

  @override
  String get createGoalTooltip => '새 목표 추가';

  @override
  String get createIncomeTooltip => '새 수입 추가';

  @override
  String get createPaymentTooltip => '새 결제 추가';

  @override
  String get createTransferTooltip => '이체 생성';

  @override
  String get credit => '크레딧';

  @override
  String get creditCard => '신용 카드';

  @override
  String get currency => '통화';

  @override
  String get currencyAddHeadline => '통화 교환';

  @override
  String get currencyAddTooltip => '환율 추가';

  @override
  String get currencyDefault => '기본 통화';

  @override
  String get currencyDistribution => '배포';

  @override
  String currencyExchange(Object from, Object to) {
    return '통화 교환: $from -> $to';
  }

  @override
  String get currencyHeadline => '통화';

  @override
  String currencyIn(Object value) {
    return '에서 $value';
  }

  @override
  String get currencyShort => '통화';

  @override
  String get currencyTooltip => '통화 유형(코드)';

  @override
  String get currencyUpdateTooltip => '환율 업데이트';

  @override
  String get currentDate => '현재 날짜 포인터';

  @override
  String get customAddTooltip => '위젯 추가';

  @override
  String get customDeleteTooltip => '사용자 지정 삭제';

  @override
  String get customSaveTooltip => '사용자 지정 저장';

  @override
  String get customizeTooltip => '페이지 사용자 지정';

  @override
  String get darkMode => '어둡게';

  @override
  String get dateFormat => '날짜 형식';

  @override
  String get dateRange => '날짜 범위';

  @override
  String get dateTooltip => '날짜 선택';

  @override
  String get dayMonday => '월요일';

  @override
  String get daySaturday => '토요일';

  @override
  String get dayStartOfMonth => '이달의 시작';

  @override
  String get dayStartOfWeek => '주 시작';

  @override
  String get daySunday => '일요일';

  @override
  String get deactivateAction => '비밀번호 보호를 비활성화하세요';

  @override
  String get debitCard => '직불 카드';

  @override
  String def(Object value) {
    return '\'$value\'의 기본값';
  }

  @override
  String get deleteAccountTooltip => '계정 비활성화';

  @override
  String get deleteBillTooltip => '청구서 삭제';

  @override
  String get deleteBudgetTooltip => '예산 카테고리 비활성화';

  @override
  String get deleteGoalTooltip => '목표 삭제';

  @override
  String get deleteInvoiceTooltip => '인보이스 삭제';

  @override
  String get deletePaymentTooltip => '결제 삭제';

  @override
  String get deleteTooltip => '삭제';

  @override
  String get deleteTransferTooltip => '송금 삭제';

  @override
  String get deposit => '입금';

  @override
  String get description => '설명';

  @override
  String get descriptionTooltip => '비용 세부 정보 설정';

  @override
  String get design => '디자인 모드(문화권별)';

  @override
  String get designAsiaGeneral => '아시아 일반';

  @override
  String get designGermany => '독일';

  @override
  String get designGlobal => '글로벌';

  @override
  String get designRtlGeneral => '오른쪽에서 왼쪽 레터링';

  @override
  String get details => '세부 정보';

  @override
  String get detailsTooltip => '****2345 - 숫자 마지막 4자리';

  @override
  String get dtAm => 'am';

  @override
  String get dtAmPm => '오전/오후 시간(0~11)';

  @override
  String get dtDay => '월의 일';

  @override
  String get dtEscape => '텍스트 이스케이프';

  @override
  String get dtHalfHour => '오전/오후 시간(1~12)';

  @override
  String get dtHour => '시간(일 단위)(0~23)';

  @override
  String get dtMinute => '분(시간)';

  @override
  String get dtMonth => '연도 내 월';

  @override
  String get dtNamedDay => '요일';

  @override
  String get dtPm => 'pm';

  @override
  String get dtQuote => '작은따옴표';

  @override
  String get dtSecond => '초 단위';

  @override
  String get dtYear => '년';

  @override
  String get editAccountHeader => '계정 업데이트';

  @override
  String get editAccountTooltip => '계정 수정';

  @override
  String get editBillHeader => '청구서 업데이트';

  @override
  String get editBillTooltip => '청구서 편집';

  @override
  String get editBudgetHeader => '예산 카테고리 업데이트';

  @override
  String get editBudgetTooltip => '예산 카테고리 편집';

  @override
  String get editGoalHeader => '목표 업데이트';

  @override
  String get editGoalTooltip => '목표 편집';

  @override
  String get editInvoiceTooltip => '인보이스 편집';

  @override
  String get editPaymentTooltip => '결제 수정';

  @override
  String get editTooltip => '편집';

  @override
  String get editTransferTooltip => '전송 편집';

  @override
  String get enableBankingAppId => '애플리케이션 ID';

  @override
  String get enableBankingBank => '은행';

  @override
  String get enableBankingCode => '인증 후 열린 페이지 주소';

  @override
  String get enableBankingCodeTooltip =>
      '은행에서 접근을 승인한 후 브라우저의 주소를 복사하여 여기에 붙여넣으세요';

  @override
  String get enableBankingCountry => '국가 (ISO 코드, 예: DE)';

  @override
  String get enableBankingDescription =>
      'enablebanking.com에 등록한 자체 애플리케이션으로 Enable Banking API(PSD2)를 통해 유럽 은행의 잔액과 거래 내역을 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get enableBankingHeadline => 'Enable Banking (EU)';

  @override
  String get enableBankingIncomplete => '애플리케이션 ID, 개인 키, 리디렉션 URL 및 국가를 입력하세요';

  @override
  String get enableBankingKey => '개인 키 (PEM)';

  @override
  String get enableBankingKeyInvalid =>
      '잘못된 개인 키: PEM 블록 \"PRIVATE KEY\"가 필요합니다';

  @override
  String get enableBankingKeyNotRsa => '잘못된 개인 키: RSA 키가 필요합니다';

  @override
  String get enableBankingKeyTooltip =>
      'Enable Banking Control Panel에서 애플리케이션과 함께 생성되며 암호화되어 저장됩니다. 저장된 키를 유지하려면 비워 두세요';

  @override
  String get enableBankingLoadBanks => '은행 불러오기';

  @override
  String get enableBankingNoAuthPage => 'Enable Banking에서 인증 페이지를 반환하지 않았습니다';

  @override
  String get enableBankingNoCode => '주소에서 인증 코드를 찾을 수 없습니다';

  @override
  String get enableBankingRedirect => '리디렉션 URL';

  @override
  String get enableBankingRedirectTooltip =>
      '애플리케이션에 등록된 주소로, 인증 후 은행이 이 주소로 돌아옵니다';

  @override
  String get enableBankingStateMismatch => '이 주소는 다른 인증에 속합니다. 다시 연결하세요';

  @override
  String get encryptionMode => '데이터 암호화';

  @override
  String error(Object value) {
    return '오류입니다: $value';
  }

  @override
  String get errorExpired => '카드가 만료되었습니다.';

  @override
  String get errorNegative => '음수일 수 없습니다! 오류를 수정하세요.';

  @override
  String get example => '예제';

  @override
  String get expand => '섹션 확장';

  @override
  String get expense => '비용 금액';

  @override
  String get expenseDateTime => '청구지';

  @override
  String get expenseHeadline => '비용';

  @override
  String get expenseTransfer => '이체 금액';

  @override
  String exportFile(Object value) {
    return '.$value 파일로 내보내기';
  }

  @override
  String get exportFileHint => '지출과 수입은 월별로 한 시트씩 스프레드시트에 저장됩니다';

  @override
  String get exportToFile => '파일로 내보내기';

  @override
  String get failData => '금액 공제';

  @override
  String get finTsApproved => '은행 앱에서 승인됨';

  @override
  String get finTsBankCode => '은행 코드 (BLZ)';

  @override
  String get finTsCustomerId => '고객 ID (사용자 ID와 다른 경우)';

  @override
  String get finTsDescription =>
      'FinTS 4.1(PIN/TAN)을 지원하는 은행에서 잔액과 거래 내역을 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get finTsHeadline => 'Financial Transaction Services (FinTS 4.1)';

  @override
  String get finTsIncomplete => '서버 URL, 은행 코드, 사용자 ID 및 제품 등록 번호를 입력하세요';

  @override
  String finTsLoginChanged(Object value) {
    return '은행이 로그인 정보를 변경했습니다. 사용자 ID 또는 고객 ID를 업데이트하세요: $value';
  }

  @override
  String finTsLoginRefused(Object value) {
    return '은행이 이전 로그인을 거부했습니다: $value. 입력한 PIN으로 다시 시도하시겠습니까?';
  }

  @override
  String get finTsPin => 'PIN';

  @override
  String get finTsPinHint => '이 세션에서만 사용되며 저장되지 않습니다';

  @override
  String get finTsProductId => '제품 등록 번호';

  @override
  String get finTsProductIdTooltip => 'Deutsche Kreditwirtschaft가 앱 제작사에 발급합니다';

  @override
  String get finTsTan => 'TAN';

  @override
  String get finTsTanHeadline => '거래 인증 (TAN)';

  @override
  String get finTsTanMedium => 'TAN 매체 선택';

  @override
  String get finTsTanMethod => 'TAN 방식 선택';

  @override
  String get finTsUrl => '은행의 FinTS 서버 URL';

  @override
  String get finTsUserId => '사용자 ID (로그인)';

  @override
  String get finTsVersion => '프로토콜 버전';

  @override
  String get finTsWebUnsupported =>
      '은행 서버는 브라우저에서의 접근을 허용하지 않습니다. 데스크톱 또는 모바일 앱을 사용하세요.';

  @override
  String get flowTypeInvoice => '인보이스';

  @override
  String get flowTypeTooltip => '금액 유형: 청구서, 송장';

  @override
  String get forecastData => '예상';

  @override
  String get from => '에서';

  @override
  String get goNextTooltip => '다음 단계로 이동';

  @override
  String get goalHeadline => '목표';

  @override
  String goalProfit(Object value) {
    return '목표: $value';
  }

  @override
  String get goalProfitTooltip => '이익 대 목표 목표';

  @override
  String get goalTooltip => '목표 열기';

  @override
  String get hasEncrypted => '한 번 설정하면 변경할 수 없습니다.';

  @override
  String get helpTooltip => '[도움말] 해당 페이지에 대한 설명 표시';

  @override
  String get homeHeadline => '홈';

  @override
  String get homeTooltip => '메인 페이지로 돌아가기';

  @override
  String get hour => '시간';

  @override
  String get icon => '아이콘';

  @override
  String get iconTooltip => '아이콘 선택';

  @override
  String get ignoreTooltip => '무시';

  @override
  String get importAppHint => '다른 앱에서 거래를 CSV 파일로 내보낸 다음 여기에서 파일을 선택하세요';

  @override
  String get importFileHint => '거래 내역 파일이나 은행 명세서를 선택한 다음 열을 매핑하세요';

  @override
  String importFormatMismatch(Object value) {
    return '파일이 $value에서 내보낸 것으로 보이지 않습니다';
  }

  @override
  String get importFromApp => '다른 앱에서 가져오기';

  @override
  String get importFromFile => '파일에서 가져오기';

  @override
  String get importHeadline => '가져오기/내보내기';

  @override
  String importNotImported(Object value) {
    return '가져오지 않음 (이체, 예정 또는 빈 항목): $value';
  }

  @override
  String get income => '수입 금액';

  @override
  String get incomeHeadline => '수입';

  @override
  String get incomeHealth => '소득 건강 레이더';

  @override
  String get incomeTooltip => '수입 세부 정보 설정';

  @override
  String get integrationAccessDenied => '접근 권한이 취소되었거나 자격 증명이 올바르지 않습니다';

  @override
  String get integrationConnect => '연결';

  @override
  String get integrationDateFrom => '거래 가져오기 시작일';

  @override
  String get integrationDefaultBudgetCategory => '기본 예산 카테고리';

  @override
  String get integrationDisconnect => '연결 해제';

  @override
  String get integrationForget => '접근 정보 삭제';

  @override
  String get integrationHeadline => '통합';

  @override
  String integrationHttpError(Object value) {
    return '서비스가 오류로 응답했습니다 (HTTP $value)';
  }

  @override
  String get integrationHttpsRequired => '보안(HTTPS) 주소만 허용됩니다';

  @override
  String get integrationImport => '거래 가져오기';

  @override
  String integrationImported(Object added, Object pending, Object skipped) {
    return '가져옴: $added, 이미 있어 건너뜀: $skipped, 대기 중(가져오지 않음): $pending';
  }

  @override
  String integrationInvalidAmount(Object value) {
    return '잘못된 금액: $value';
  }

  @override
  String get integrationNoAccounts => '은행에서 제공한 계좌가 없습니다';

  @override
  String get integrationPaymentRequired => '서비스 접근에 결제가 필요합니다';

  @override
  String get integrationSelectTarget => '가져올 계좌와 예산 카테고리를 선택하세요';

  @override
  String integrationServiceError(Object value) {
    return '서비스 메시지: $value';
  }

  @override
  String get integrationUnexpectedResponse => '서비스의 예기치 않은 응답';

  @override
  String get investecApiKey => 'API 키';

  @override
  String get investecClientId => '클라이언트 ID';

  @override
  String get investecCredentialsTooltip =>
      'Investec Online의 Investec Developer → API keys에서 생성합니다. 암호화되어 저장됩니다';

  @override
  String get investecDescription =>
      '자체 API 키를 사용하여 Programmable Banking API를 통해 Investec Private Banking 계좌(남아프리카 공화국)의 잔액과 거래를 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get investecHeadline => 'Investec Programmable Banking (남아프리카 공화국)';

  @override
  String get investecIncomplete => '클라이언트 ID, 시크릿, API 키를 입력하세요';

  @override
  String get investecSandbox => '샌드박스(테스트 데이터)';

  @override
  String get investecSecret => '시크릿';

  @override
  String get investecSteps =>
      'API 키 받는 방법:\n1. Investec Online에 로그인하고 Investec Developer(Programmable Banking)에 등록합니다\n2. API keys를 열고 계좌 및 거래에 접근할 수 있는 키를 생성합니다\n3. 2단계 인증으로 확인하고 클라이언트 ID, 시크릿, API 키를 복사합니다\n4. 아래에 붙여 넣고 \"연결\"을 누릅니다';

  @override
  String get invoiceHeadline => '인보이스';

  @override
  String invoiceSum(Object value) {
    return '송장 $value';
  }

  @override
  String get isCleaned => '기존 데이터 제거';

  @override
  String get isCreated => '이미 생성되었으면 다음 단계를 따르세요!';

  @override
  String get isEncrypted => '파일이 암호화됨(기본값)';

  @override
  String get isRequired => '필수';

  @override
  String get language => '언어';

  @override
  String get left => '왼쪽';

  @override
  String get lightMode => '빛';

  @override
  String get link => '유니폼 리소스 로케이터(URL)';

  @override
  String get managerHeadline => '관리자';

  @override
  String get mcpCopyCommand => 'Claude Code 명령 복사';

  @override
  String get mcpCopyConfig => 'JSON 구성 복사';

  @override
  String get mcpDescription =>
      'Claude와 같은 AI 어시스턴트가 Model Context Protocol을 통해 계좌, 예산, 목표, 거래를 읽을 수 있도록 합니다. 서버는 이 앱 안에서 실행되며, 아래 액세스 토큰을 사용하는 이 컴퓨터의 연결만 허용합니다. 거래 추가를 허용하지 않는 한 읽기 전용입니다.';

  @override
  String get mcpEnable => 'MCP 서버 실행';

  @override
  String get mcpHeadline => 'AI 어시스턴트 (MCP)';

  @override
  String get mcpPort => '포트';

  @override
  String get mcpPortInvalid => '포트는 1024에서 65535 사이의 숫자여야 합니다';

  @override
  String get mcpPrivacy => '어시스턴트가 읽은 내용은 해당 제공업체로 전송됩니다. 사용하지 않을 때는 서버를 끄세요.';

  @override
  String get mcpResetToken => '새 토큰';

  @override
  String get mcpToken => '액세스 토큰';

  @override
  String get mcpUrl => '서버 주소';

  @override
  String get mcpWrite => '지출, 수입, 이체 추가 허용';

  @override
  String get mcpWriteHint =>
      '어시스턴트가 새 거래를 기록할 수 있으며, 기존 거래는 절대 변경되지 않습니다. 적용하려면 어시스턴트를 다시 연결하세요';

  @override
  String get meaning => '의미';

  @override
  String get metricsHeadline => '메트릭';

  @override
  String get metricsTooltip => '메트릭';

  @override
  String get milestones => '마일스톤';

  @override
  String get minute => '분';

  @override
  String get missingContent => '파일을 처리할 수 없음(취소됨)';

  @override
  String get monobankCreateAccount => '계좌 만들기';

  @override
  String get monobankDescription =>
      '개인 토큰으로 monobank 카드와 저금통의 잔액 및 거래를 가져옵니다. monobank는 분당 한 번의 요청만 허용하므로 긴 기간을 가져오는 데 몇 분이 걸립니다. 읽기 전용 액세스: 결제는 이루어지지 않습니다.';

  @override
  String get monobankHeadline => 'monobank Personal API (우크라이나)';

  @override
  String get monobankJar => '저금통';

  @override
  String monobankProgress(Object done, Object total) {
    return '거래 내역 요청 중: $done / $total';
  }

  @override
  String monobankRateLimit(Object value) {
    return 'monobank는 분당 한 번의 요청만 허용: 다음 요청까지 $value초';
  }

  @override
  String get monobankToken => '개인 토큰';

  @override
  String get monobankTokenSteps =>
      '개인 토큰을 받는 방법:\n1. 브라우저에서 api.monobank.ua를 엽니다\n2. monobank 앱으로 QR 코드를 스캔하고 액세스를 승인합니다\n3. 페이지에서 토큰을 복사합니다\n4. 아래에 붙여넣고 \"연결\"을 누릅니다\n5. 각 카드 또는 저금통을 계좌에 연결(또는 생성)하고 가져옵니다';

  @override
  String get monobankTokenTooltip =>
      'monobank 앱에서 QR 코드를 스캔한 후 api.monobank.ua에서 발급됩니다. 암호화되어 저장됩니다';

  @override
  String get monzoApprove => 'Monzo 앱에서 접근을 승인한 후 \"연결\"을 다시 누르세요';

  @override
  String get monzoClientId => '클라이언트 ID';

  @override
  String get monzoClientSecret => '클라이언트 시크릿';

  @override
  String get monzoClientSecretTooltip =>
      'developers.monzo.com의 OAuth 클라이언트에 표시되며 암호화되어 저장됩니다. 저장된 시크릿을 유지하려면 비워 두세요';

  @override
  String get monzoCode => '로그인 후 열린 페이지 주소';

  @override
  String get monzoCodeTooltip =>
      'Fingrom이 자동으로 열리지 않았다면 브라우저의 주소를 복사하여 여기에 붙여넣으세요';

  @override
  String get monzoDescription =>
      'developers.monzo.com에 등록한 자체 OAuth 클라이언트로 Monzo 계좌의 잔액과 거래를 가져옵니다(개인 용도 전용). 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get monzoExpired => 'Monzo 접근 권한이 만료되었습니다. 다시 연결하세요';

  @override
  String monzoFullHistory(Object value) {
    return '전체 내역은 $value까지 이용할 수 있습니다. 더 이른 날짜를 선택하고 지금 가져오세요. 이후에는 Monzo가 최근 90일만 제공합니다';
  }

  @override
  String get monzoHeadline => 'Monzo Developer API (영국)';

  @override
  String monzoHistoryLimited(Object value) {
    return 'Monzo는 최근 90일만 제공합니다. 거래는 $value부터 가져옵니다';
  }

  @override
  String get monzoIncomplete => '클라이언트 ID, 클라이언트 시크릿, 리디렉션 URL을 입력하세요';

  @override
  String get monzoRedirect => '리디렉션 URL';

  @override
  String get monzoRedirectTooltip =>
      'OAuth 클라이언트에 정확히 이 주소를 설정하세요. 로그인 후 Monzo가 이 주소로 돌아옵니다';

  @override
  String get monzoSteps =>
      '연결 방법:\n1. Monzo 계정의 이메일로 developers.monzo.com에 로그인합니다\n2. Clients → New OAuth Client를 열고 \"Confidential\"을 선택한 뒤 아래에 표시된 리디렉션 URL을 설정합니다\n3. 클라이언트 ID와 클라이언트 시크릿을 복사하여 아래에 붙여 넣고 \"연결\"을 누릅니다\n4. 이메일로 받은 링크를 열고 Monzo 앱에서 접근을 승인한 뒤 \"연결\"을 다시 누릅니다\n5. 바로 가져오세요: 전체 내역은 승인 후 5분 동안만 이용할 수 있으며, 이후에는 최근 90일만 제공됩니다';

  @override
  String get navigationTooltip => '메인 메뉴 열기';

  @override
  String netProfit(Object value) {
    return '수익: $value';
  }

  @override
  String get noChartData => '표시할 데이터가 누락되었거나 충분하지 않습니다.';

  @override
  String get notificationAccessSettings => '알림 접근';

  @override
  String get notificationAccessSteps =>
      '접근 권한을 부여하는 방법:\n1. \"접근 허용\"을 눌러 시스템 설정을 엽니다\n2. Fingrom이 알림을 읽도록 허용합니다\n3. Android에서 제한된 설정이라고 표시되면: Fingrom 앱 정보 → ⋮ → \"제한된 설정 허용\"을 연 후 다시 시도합니다\n4. Fingrom으로 돌아와 알림을 읽을 앱을 선택합니다';

  @override
  String get notificationAccounts => '계좌 키워드';

  @override
  String get notificationAccountsTooltip =>
      '알림에서 계좌를 식별하는 단어(카드 끝자리, 지갑 이름): 단어를 입력하고 Enter 키를 눌러 추가하세요. 일치하지 않으면 앱의 기본 계좌가 사용됩니다';

  @override
  String get notificationApps => '알림을 읽을 앱';

  @override
  String notificationAutoImported(Object value) {
    return '알림에서 추가됨: $value';
  }

  @override
  String get notificationAutoTooltip =>
      '인식된 알림은 확인 없이 추가됩니다: Fingrom 실행 중에는 즉시, 그렇지 않으면 다음 실행 시. 인식되지 않은 알림은 검토를 기다립니다';

  @override
  String get notificationBalance => '잔액 키워드';

  @override
  String get notificationBalanceTooltip =>
      '무시할 금액(잔액, 한도) 앞에 오는 단어: 단어를 입력하고 Enter 키를 눌러 추가하세요';

  @override
  String notificationCaptured(Object value) {
    return '수집된 알림: $value';
  }

  @override
  String get notificationClear => '수집된 알림 지우기';

  @override
  String get notificationCurrencyTooltip =>
      '통화가 없는 금액(예: 출금 20.00)은 이 통화로 처리됩니다';

  @override
  String get notificationDefaultAccount => '기본 계좌';

  @override
  String get notificationDescription =>
      '이 기기의 은행 및 결제 앱 알림에서 거래를 생성합니다. 선택한 앱의 알림만 읽으며, 가져올 때까지 기기에 보관됩니다. 금액과 통화는 자동으로 인식됩니다.';

  @override
  String get notificationGrant => '접근 허용';

  @override
  String get notificationIncome => '수입 키워드';

  @override
  String get notificationIncomeTooltip =>
      '알림을 수입으로 표시하는 단어: 단어를 입력하고 Enter 키를 눌러 추가하세요';

  @override
  String get notificationMerchant => '가맹점 레이블';

  @override
  String get notificationMerchantTooltip =>
      '콜론과 가맹점이 뒤따르는 단어(위치: 상점): 단어를 입력하고 Enter 키를 눌러 추가하세요';

  @override
  String get notificationNoApps => '아직 받은 알림이 없습니다: 앱이 알림을 보내면 여기에 표시됩니다';

  @override
  String get notificationUnparsed => '인식되지 않음';

  @override
  String get notifyHeadline => '알림 파서';

  @override
  String get ok => '확인';

  @override
  String get orderPin => '우선순위가 지정된 주문';

  @override
  String get orderUnpin => '일반 순서';

  @override
  String get outputFile => '파일 대상';

  @override
  String get parseFile => '파일 분석';

  @override
  String get password => '비밀번호';

  @override
  String get path => '파일 이름(저장 또는 로드할 파일 이름)';

  @override
  String get paymentType => '결제 간격';

  @override
  String get paymentsHeadline => '정기 결제';

  @override
  String get pearDisabled => '-- 비활성화됨 --';

  @override
  String get pearLoading => '진행 중...';

  @override
  String get peerAccept => '수락';

  @override
  String get peerAction => '동작';

  @override
  String get peerClosed => '종료됨';

  @override
  String get peerConnect => '장치 연결';

  @override
  String get peerConnectBtn => '연결';

  @override
  String get peerDelete => '삭제';

  @override
  String get peerDevice => '연결된 장치';

  @override
  String get peerId => '연결할 장치 식별자';

  @override
  String get peerOffline => '오프라인';

  @override
  String get peerOnline => '연결됨';

  @override
  String get peerOtherId => '연결용 장치 식별자';

  @override
  String get peerPending => '대기 중';

  @override
  String get peerPing => '핑';

  @override
  String get peerSent => '연결된 장치로 데이터가 전송됨';

  @override
  String get peerStatus => '상태';

  @override
  String get peerSync => '데이터 전송';

  @override
  String pickFile(Object value) {
    return '.$value-파일 선택';
  }

  @override
  String get plaidClientId => 'Client ID';

  @override
  String get plaidClientIdTooltip =>
      'Plaid Dashboard에 표시됩니다(Developers → Keys)';

  @override
  String get plaidConnectBank => '은행 연결';

  @override
  String get plaidCountries => '국가';

  @override
  String get plaidCountriesTooltip =>
      '은행이 있는 국가의 ISO 코드, 쉼표로 구분(예: US, CA, GB, DE)';

  @override
  String get plaidDescription =>
      'Plaid Dashboard의 자체 키로 Plaid를 통해 미국, 캐나다, 영국, 유럽 은행의 잔액과 거래 내역을 가져옵니다(무료 Trial 요금제는 실제 은행 연결 10개 허용). 시크릿은 이 기기에만 저장됩니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get plaidDisconnected =>
      '은행 연결에 확인이 필요합니다(예: 새 로그인 또는 동의 갱신). 은행을 다시 연결하세요';

  @override
  String get plaidEnvironment => '환경';

  @override
  String get plaidHeadline => 'Plaid (US, CA, UK, EU)';

  @override
  String get plaidIncomplete => 'Client ID, 시크릿, 국가를 입력하세요';

  @override
  String get plaidLinkOpened => '열린 Plaid 페이지에서 은행에 로그인한 후 Fingrom으로 돌아오세요';

  @override
  String get plaidLinkPending =>
      '열린 Plaid 페이지에서 아직 연결된 은행이 없습니다. 절차를 완료하거나 \"은행 연결\"을 다시 누르세요';

  @override
  String get plaidNoItems => '아직 연결된 은행이 없습니다. \"은행 연결\"을 누르세요';

  @override
  String get plaidNotReady =>
      'Plaid가 아직 은행에서 거래 내역을 가져오는 중입니다. 몇 분 후에 다시 시도하세요';

  @override
  String get plaidSecret => '시크릿';

  @override
  String get plaidSecretTooltip =>
      '선택한 환경의 시크릿이며 암호화되어 저장됩니다. 저장된 값을 유지하려면 비워 두세요';

  @override
  String get plaidSteps =>
      '연결 방법:\n1. dashboard.plaid.com에 가입합니다(무료 Trial 요금제는 \"Personal use\" 선택)\n2. 환경의 Client ID와 시크릿을 복사합니다(Developers → Keys)\n3. 은행이 있는 국가와 함께 아래에 입력합니다(sandbox: 테스트 데이터, 은행에 \"user_good\" / \"pass_good\"으로 로그인)\n4. \"은행 연결\"을 누르고 열린 Plaid 페이지에서 은행에 로그인합니다. Fingrom으로 돌아와 계좌가 표시되지 않으면 \"연결\"을 누릅니다\n5. 계좌와 예산 카테고리를 선택한 후 \"거래 가져오기\"를 누릅니다';

  @override
  String pongStatus(Object uuid) {
    return '$uuid 에서 요청을 받음';
  }

  @override
  String get privatBankAdd => '계좌 추가';

  @override
  String get privatBankDescription =>
      'Autoclient 토큰으로 Privat24 for Business의 사업자 계좌(개인사업자 및 법인)의 잔액과 거래 내역을 가져옵니다. 개인 계좌는 API에서 지원되지 않습니다. 읽기 전용 접근으로 결제는 이루어지지 않습니다.';

  @override
  String get privatBankHeadline => 'PrivatBank Autoclient (우크라이나)';

  @override
  String get privatBankIban => '계좌 IBAN';

  @override
  String get privatBankIbanInvalid => '우크라이나 IBAN을 입력하세요: UA 다음에 27자리 숫자';

  @override
  String get privatBankIbanTooltip =>
      'API는 계좌 목록을 제공하지 않습니다: 계좌의 IBAN을 하나씩 추가하세요';

  @override
  String privatBankNotReady(Object value) {
    return 'PrivatBank에서 거래 내역서를 준비 중입니다(단계 $value): 몇 분 후에 다시 시도하세요';
  }

  @override
  String get privatBankRemove => '계좌 삭제';

  @override
  String get privatBankToken => 'Autoclient 토큰';

  @override
  String get privatBankTokenSteps =>
      'Autoclient 토큰을 받는 방법:\n1. Privat24 for Business에 로그인합니다\n2. 연동(Autoclient)을 엽니다\n3. 활성화하고 토큰을 복사합니다\n4. 아래에 붙여넣고 \"연결\"을 누릅니다\n5. 가져올 계좌의 IBAN을 추가합니다';

  @override
  String get privatBankTokenTooltip =>
      'Privat24 for Business의 연동(Autoclient)에서 발급되며, 암호화되어 저장됩니다';

  @override
  String get processIsFinished => '완료!';

  @override
  String progress(Object value) {
    return '진행 중입니다: $value%';
  }

  @override
  String get raiseData => '금액 추가';

  @override
  String get recoveryHeadline => '복구';

  @override
  String get recoveryTooltip => '복구 대상';

  @override
  String get releases => '릴리스';

  @override
  String get reset => '재설정';

  @override
  String get returnBack => '뒤로 돌아가기';

  @override
  String get roadmap => '로드맵';

  @override
  String get saveNotification => '변경 사항이 저장되었습니다!';

  @override
  String get saveSettingsTooltip => '저장';

  @override
  String get saveTooltip => '저장 대상';

  @override
  String search(Object value) {
    return '\'$value\' 패턴으로 표시';
  }

  @override
  String get searchTooltip => '찾다';

  @override
  String get secureBioNotMatch => '인증에 실패했습니다! 다시 시도해주세요';

  @override
  String get secureBioPromptReason => '계속하려면 인증해주세요';

  @override
  String get secureBioPromptTitle => '생체 인증';

  @override
  String get secureOtpCode => '일회용 비밀번호 코드';

  @override
  String get secureOtpCodeInvalid => '유효하지 않은 코드입니다! 새로운 코드를 받아서 입력해주세요.';

  @override
  String get secureOtpDeactivated => '비밀번호 보호가 비활성화되었습니다';

  @override
  String get securePassword => '비밀번호 (복구 문구)';

  @override
  String get securePasswordEmpty => '비밀번호를 비워 둘 수 없습니다!';

  @override
  String get securePasswordNotMatch => '비밀번호가 일치하지 않습니다!';

  @override
  String get securePasswordRepeat => '비밀번호 재입력';

  @override
  String get securityHeadline => '보안';

  @override
  String get settingsBaseHeadline => '기본 사항';

  @override
  String get settingsHeadline => '설정';

  @override
  String get settingsSaved => '설정이 저장되었습니다!';

  @override
  String get simpleFinDescription =>
      'SimpleFIN Bridge를 통해 미국 은행 및 카드 발급사의 잔액과 거래 내역을 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get simpleFinHeadline => 'SimpleFIN Bridge (US)';

  @override
  String get simpleFinNoCredentials =>
      'SimpleFIN Bridge가 자격 증명 없는 접근 주소를 반환했습니다';

  @override
  String get simpleFinToken => 'SimpleFIN 설정 토큰';

  @override
  String get simpleFinTokenClaimed => '설정 토큰이 존재하지 않거나 이미 사용되었습니다';

  @override
  String get simpleFinTokenInvalid => '잘못된 SimpleFIN 설정 토큰';

  @override
  String get simpleFinTokenTooltip =>
      '이 앱을 위해 SimpleFIN Bridge(예: bridge.simplefin.org)에서 생성하며 한 번만 사용할 수 있습니다';

  @override
  String get skipFromTotals => '합계에서 제외';

  @override
  String get skipTooltip => '단계 건너뛰기';

  @override
  String get sortTooltip => '항목 정렬';

  @override
  String get sortingAmountAsc => '금액 (오름차순)';

  @override
  String get sortingAmountDesc => '금액 (내림차순)';

  @override
  String get sortingCreatedAtAsc => '생성일 (오름차순)';

  @override
  String get sortingCreatedAtDesc => '생성일 (내림차순)';

  @override
  String get sortingTitleAsc => '제목 (오름차순)';

  @override
  String get sortingTitleDesc => '제목 (내림차순)';

  @override
  String get sortingUpdatedAtAsc => '업데이트 날짜 (오름차순)';

  @override
  String get sortingUpdatedAtDesc => '업데이트 날짜 (내림차순)';

  @override
  String get spent => '지출';

  @override
  String get splitCancelTooltip => '월별 분할 취소';

  @override
  String get splitHeadline => '청구서 분할';

  @override
  String get splitTooltip => '월별 한도 선언';

  @override
  String get starlingDescription =>
      '무료 개발자 계정의 개인 액세스 토큰으로 Starling Bank 계좌의 잔액과 거래를 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get starlingHeadline => 'Starling Bank Personal Access (영국)';

  @override
  String get starlingScopes =>
      '토큰에 권한이 부족합니다: \"account:read\", \"balance:read\", \"transaction:read\" 범위로 토큰을 만드세요';

  @override
  String get starlingToken => '개인 액세스 토큰';

  @override
  String get starlingTokenSteps =>
      '개인 액세스 토큰 받는 방법:\n1. developer.starlingbank.com에 가입합니다(무료)\n2. Personal Access를 열고 Starling 계정을 추가한 뒤 Starling 앱에서 승인합니다\n3. \"account:read\", \"balance:read\", \"transaction:read\" 범위로 토큰을 만듭니다\n4. 아래에 붙여 넣고 \"연결\"을 누릅니다';

  @override
  String get starlingTokenTooltip =>
      'developer.starlingbank.com의 Personal Access에서 생성합니다. 암호화되어 저장됩니다';

  @override
  String get subscription =>
      '오픈소스 프로젝트이므로 구독한다고 해서 추가 기능이 제공되지는 않습니다. 하지만 애플리케이션의 지속적인 발전과 개선, 가용성 유지를 위한 투자로 활용될 수 있습니다.';

  @override
  String get subscriptionCoffee => '커피 구매';

  @override
  String get subscriptionDonorbox => '도너박스를 통해 구독하기';

  @override
  String get subscriptionGithub => '깃허브를 통해 구독하기';

  @override
  String get subscriptionHeadline => '후원하기';

  @override
  String get subscriptionPatreon => 'Patreon을 통해 구독';

  @override
  String get subscriptionPaypal => '커피 구매(PayPal)';

  @override
  String get subscriptionTooltip => '지원(스폰서십)';

  @override
  String get success => '성공';

  @override
  String get summary => '요약';

  @override
  String get symbol => '기호';

  @override
  String get syncHeadline => '장치 동기화';

  @override
  String get systemMode => '시스템';

  @override
  String get tags => '태그';

  @override
  String get tagsEmpty => '선택한 태그에 해당하는 항목이 없습니다';

  @override
  String get tagsHeadline => '태그로 검색';

  @override
  String get tagsTooltip => '태그를 추가하려면 Enter 키를 누르거나 쉼표를 입력하세요';

  @override
  String get tapToOpen => '탭하여 열기';

  @override
  String get targetAmount => '목표 금액';

  @override
  String get tellerAccessToken => '액세스 토큰';

  @override
  String get tellerAccessTokenTooltip =>
      '은행을 연결한 후 연결 페이지에 표시됩니다. Fingrom이 자동으로 열리지 않았다면 여기에 붙여 넣으세요';

  @override
  String get tellerAppId => '애플리케이션 ID';

  @override
  String get tellerAppIdTooltip => 'Teller Dashboard에 표시되며 \"app_\"로 시작합니다';

  @override
  String get tellerCertificate => '인증서 (PEM)';

  @override
  String get tellerCertificateInvalid =>
      '잘못된 인증서: PEM 블록 \"CERTIFICATE\"가 필요합니다';

  @override
  String get tellerCertificateTooltip =>
      'Teller Dashboard(Certificates)에서 발급되며 암호화되어 저장됩니다. 저장된 인증서를 유지하려면 비워 두세요';

  @override
  String get tellerConnectBank => '은행 연결';

  @override
  String get tellerConnectPage => '연결 페이지';

  @override
  String get tellerConnectPageTooltip =>
      '브라우저에서 Teller Connect를 열고 액세스 토큰을 Fingrom으로 반환합니다';

  @override
  String get tellerDescription =>
      'teller.io에 등록한 자체 애플리케이션으로 Teller를 통해 미국 은행 및 카드 발급사의 잔액과 거래 내역을 가져옵니다(무료 요금제는 실제 은행 연결 100개 허용). 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get tellerDisconnected =>
      '은행 연결에 확인이 필요합니다(예: 새 로그인 또는 확인 코드). 은행을 다시 연결하세요';

  @override
  String get tellerEnvironment => '환경';

  @override
  String get tellerHeadline => 'Teller (US)';

  @override
  String get tellerIncomplete =>
      '애플리케이션 ID를 입력하세요. 실제 은행 데이터에는 인증서와 개인 키가 필요합니다';

  @override
  String get tellerKey => '개인 키 (PEM)';

  @override
  String get tellerKeyInvalid => '잘못된 개인 키: PEM 블록 \"PRIVATE KEY\"가 필요합니다';

  @override
  String get tellerKeyTooltip =>
      '인증서와 함께 다운로드되며 암호화되어 저장됩니다. 저장된 키를 유지하려면 비워 두세요';

  @override
  String get tellerMissingCertificate =>
      '클라이언트 인증서가 없어 Teller가 요청을 거부했습니다. 인증서와 개인 키를 업로드하거나 sandbox를 선택하세요';

  @override
  String get tellerSteps =>
      '연결 방법:\n1. teller.io에 가입하고 Teller Dashboard를 엽니다\n2. 애플리케이션 ID를 복사한 다음 개인 키가 포함된 인증서를 생성하여 다운로드합니다(Certificates)\n3. 아래에 입력하고 환경을 선택합니다(sandbox: 테스트 데이터, 은행에 \"username\"과 \"password\"로 로그인)\n4. \"은행 연결\"을 누르고 열린 페이지에서 은행에 로그인합니다\n5. 계좌와 예산 카테고리를 선택한 후 \"거래 가져오기\"를 누릅니다';

  @override
  String get tellerUpload => '파일 업로드';

  @override
  String get termPrivacy => '개인정보 보호정책';

  @override
  String get termUse => '이용 약관';

  @override
  String get title => '제목';

  @override
  String get titleAccountTooltip => '계정 식별자 입력';

  @override
  String get titleBudgetTooltip => '예산 카테고리 이름 입력';

  @override
  String get titleGoal => '목표';

  @override
  String get titleGoalTooltip => '목표 설명 정의';

  @override
  String get to => '에';

  @override
  String get total => '합계';

  @override
  String get transactionFile => '핑프롬 트랜잭션 로그 파일(.log)';

  @override
  String get transferHeadline => '전송';

  @override
  String get transferTooltip => '전송 세부 정보 설정';

  @override
  String get transfersHeadline => '전송';

  @override
  String get typeButton => '버튼';

  @override
  String get upDescription =>
      '개인 액세스 토큰으로 Up 지출 계좌와 저축 계좌의 잔액과 거래를 가져옵니다. 연결된 Up 계좌 간 이체(Round Ups 포함)는 이체로 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get upHeadline => 'Up Banking API (호주)';

  @override
  String get upToken => '개인 액세스 토큰';

  @override
  String get upTokenSteps =>
      '개인 액세스 토큰 받는 방법:\n1. Up 앱을 열고 Data sharing → Personal Access Token으로 이동합니다(또는 api.up.com.au에 로그인합니다)\n2. 토큰을 만들고 복사합니다(\"up:yeah:\"로 시작합니다). 새 토큰은 이전 토큰을 대체합니다\n3. 아래에 붙여 넣고 \"연결\"을 누릅니다\n4. 모든 Up 계좌(저축 계좌 포함)를 연결하면 계좌 간 이체를 이체로 가져옵니다';

  @override
  String get upTokenTooltip =>
      'Up 앱 또는 api.up.com.au에서 생성합니다. 암호화되어 저장됩니다. 최신 토큰만 유효합니다';

  @override
  String get updateAccountTooltip => '계정 업데이트';

  @override
  String get updateBillTooltip => '청구서 업데이트';

  @override
  String get updateBudgetTooltip => '예산 카테고리 업데이트';

  @override
  String get updateGoalTooltip => '목표 업데이트';

  @override
  String get updatePaymentTooltip => '결제 업데이트';

  @override
  String get username => '사용자 이름(계정)';

  @override
  String get uuid => '고유 거래 식별자';

  @override
  String get validTillDate => '유효 기간';

  @override
  String get webDav => '웹 분산 저작 및 버전 관리(WebDav)';

  @override
  String get wiseDescription =>
      '개인 API 토큰으로 Wise 다중 통화 계좌의 잔액과 거래를 가져옵니다. 연결된 잔액 간 환전은 이체로 가져옵니다. 읽기 전용 접근이며 결제는 이루어지지 않습니다.';

  @override
  String get wiseHeadline => 'Wise API (Global)';

  @override
  String get wiseNoProfiles => '이 토큰으로 사용할 수 있는 Wise 프로필이 없습니다';

  @override
  String get wiseProfile => '프로필';

  @override
  String get wiseScaRequired =>
      'Wise에서 강력한 고객 인증을 요구합니다: Wise 앱에서 이 잔액의 명세서를 연 후 다시 시도하세요';

  @override
  String get wiseToken => '개인 API 토큰';

  @override
  String get wiseTokenSteps =>
      '개인 API 토큰 받는 방법:\n1. 브라우저에서 wise.com에 로그인합니다(모바일 앱에서는 토큰을 만들 수 없음)\n2. 설정 → 연동 및 도구 → API 토큰을 엽니다\n3. \"새 토큰 추가\"를 선택하고 이름(예: Fingrom)을 지정한 뒤 \"읽기 전용\" 권한을 선택합니다\n4. 2단계 인증으로 확인하고 토큰을 복사합니다\n5. 아래에 붙여 넣고 \"연결\"을 누릅니다';

  @override
  String get wiseTokenTooltip =>
      'Wise의 설정 → API 토큰에서 생성합니다(가능하면 읽기 전용). 암호화되어 저장됩니다';

  @override
  String get zoomState => '줌인/줌아웃';
}
