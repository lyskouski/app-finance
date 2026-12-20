// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/date_format_helper.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/storage/file_parser.dart';
import 'package:csv/csv.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

typedef AppImportResult = ({List<List<dynamic>> rows, int skipped});

class AppImportRow {
  final Map<String, int> index;
  final List<dynamic> line;

  const AppImportRow(this.index, this.line);

  // Value of the first column (by its normalized name) present in the file and filled in the row
  String? get(List<String> aliases) {
    for (final alias in aliases) {
      final pos = index[alias];
      if (pos == null || pos >= line.length) {
        continue;
      }
      final value = line[pos]?.toString().trim() ?? '';
      if (value.isNotEmpty) {
        return value;
      }
    }
    return null;
  }

  String lower(List<String> aliases) => get(aliases)?.toLowerCase() ?? '';
}

// CSV export of another personal finance application
class AppImportProfile {
  final String id;
  final String name;
  // Columns (normalized names) recognizing the export
  final List<String> signature;
  final List<String> date;
  final List<String> title;
  final List<String> category;
  final List<String> account;
  // Account of an income, when it differs from the one of an expense (double-entry exports)
  final List<String> incomeAccount;
  final List<String> currency;
  // Signed amount: negative for expenses (unless the type column says otherwise)
  final List<String> amount;
  // Separate (unsigned) amounts of expenses and income
  final List<String> outflow;
  final List<String> inflow;
  final List<String> type;
  final Set<String> incomeTypes;
  final Set<String> transferTypes;
  final List<String> uuid;
  final bool Function(AppImportRow row)? isTransfer;

  const AppImportProfile({
    required this.id,
    required this.name,
    required this.signature,
    required this.date,
    this.title = const [],
    this.category = const [],
    this.account = const [],
    this.incomeAccount = const [],
    this.currency = const [],
    this.amount = const [],
    this.outflow = const [],
    this.inflow = const [],
    this.type = const [],
    this.incomeTypes = const {},
    this.transferTypes = const {},
    this.uuid = const [],
    this.isTransfer,
  });
}

class AppImportParser {
  static const header = [
    FileParser.attrBillUuid,
    FileParser.attrBillAmount,
    FileParser.attrBillComment,
    FileParser.attrCategoryName,
    FileParser.attrAccountName,
    FileParser.attrBillDate,
    FileParser.attrBillType,
    FileParser.attrBillCurrency,
  ];

  // Dates are normalized, whatever the application writes
  static const dateFormat = 'yyyy-MM-dd HH:mm:ss';

  static final profiles = <AppImportProfile>[
    AppImportProfile(
      id: 'ivy',
      name: 'Ivy Wallet',
      signature: const ['date', 'title', 'category', 'account', 'amount', 'type', 'to account'],
      date: const ['date'],
      title: const ['title', 'description'],
      category: const ['category'],
      account: const ['account'],
      currency: const ['currency'],
      amount: const ['amount'],
      type: const ['type'],
      incomeTypes: const {'income'},
      transferTypes: const {'transfer'},
      uuid: const ['id'],
    ),
    AppImportProfile(
      id: 'cashew',
      name: 'Cashew',
      signature: const ['amount', 'title', 'note', 'date', 'income', 'category name'],
      date: const ['date'],
      title: const ['title', 'note'],
      category: const ['category name', 'subcategory name'],
      account: const ['account'],
      currency: const ['currency'],
      amount: const ['amount'],
      type: const ['income'],
      incomeTypes: const {'true'},
      isTransfer: (row) => row.lower(const ['category name']) == 'balance correction',
    ),
    AppImportProfile(
      id: 'ynab',
      name: 'YNAB (You Need A Budget)',
      signature: const ['account', 'date', 'payee', 'outflow', 'inflow'],
      date: const ['date'],
      title: const ['payee', 'memo'],
      category: const ['category', 'sub category', 'category group/category'],
      account: const ['account'],
      outflow: const ['outflow'],
      inflow: const ['inflow'],
      isTransfer: (row) => row.lower(const ['payee']).startsWith('transfer :'),
    ),
    AppImportProfile(
      id: 'mint',
      name: 'Mint (Intuit)',
      signature: const ['date', 'description', 'original description', 'amount', 'transaction type'],
      date: const ['date'],
      title: const ['description', 'notes', 'original description'],
      category: const ['category'],
      account: const ['account name'],
      amount: const ['amount'],
      type: const ['transaction type'],
      incomeTypes: const {'credit'},
      isTransfer: (row) => const {'transfer', 'credit card payment'}.contains(row.lower(const ['category'])),
    ),
    AppImportProfile(
      id: 'monefy',
      name: 'Monefy',
      signature: const ['date', 'account', 'category', 'amount', 'converted amount', 'description'],
      date: const ['date'],
      title: const ['description'],
      category: const ['category'],
      account: const ['account'],
      currency: const ['currency'],
      amount: const ['amount'],
      isTransfer: (row) => RegExp(r"^(to|from) '").hasMatch(row.lower(const ['category'])),
    ),
    AppImportProfile(
      id: 'spendee',
      name: 'Spendee',
      signature: const ['date', 'wallet', 'type', 'category name', 'amount'],
      date: const ['date'],
      title: const ['note', 'labels'],
      category: const ['category name'],
      account: const ['wallet'],
      currency: const ['currency'],
      amount: const ['amount'],
      type: const ['type'],
      incomeTypes: const {'income'},
      transferTypes: const {'transfer'},
    ),
    AppImportProfile(
      id: 'wallet',
      name: 'Wallet by BudgetBakers',
      signature: const ['account', 'category', 'amount', 'ref currency amount', 'type', 'payment type'],
      date: const ['date'],
      title: const ['payee', 'note'],
      category: const ['category', 'custom category'],
      account: const ['account'],
      currency: const ['currency'],
      amount: const ['amount'],
      type: const ['type'],
      incomeTypes: const {'income'},
      isTransfer: (row) => row.lower(const ['transfer']) == 'true',
    ),
    AppImportProfile(
      id: 'firefly',
      name: 'Firefly III',
      signature: const ['type', 'amount', 'currency code', 'description', 'date', 'source name', 'destination name'],
      date: const ['date'],
      title: const ['description', 'notes'],
      category: const ['category', 'budget'],
      account: const ['source name'],
      incomeAccount: const ['destination name'],
      currency: const ['currency code'],
      amount: const ['amount'],
      type: const ['type'],
      incomeTypes: const {'deposit'},
      transferTypes: const {'transfer', 'opening balance', 'reconciliation'},
      uuid: const ['journal id'],
    ),
    AppImportProfile(
      id: 'actual',
      name: 'Actual Budget',
      signature: const ['account', 'date', 'payee', 'notes', 'category', 'amount', 'split amount'],
      date: const ['date'],
      title: const ['payee', 'notes'],
      category: const ['category'],
      account: const ['account'],
      amount: const ['split amount', 'amount'],
      isTransfer: (row) => row.lower(const ['payee']).startsWith('transfer'),
    ),
    AppImportProfile(
      id: 'toshl',
      name: 'Toshl Finance',
      signature: const ['date', 'account', 'category', 'expense amount', 'income amount'],
      date: const ['date'],
      title: const ['description', 'tags'],
      category: const ['category'],
      account: const ['account'],
      currency: const ['currency'],
      outflow: const ['expense amount'],
      inflow: const ['income amount'],
      isTransfer: (row) => row.lower(const ['category']) == 'transfer',
    ),
    AppImportProfile(
      id: 'bluecoins',
      name: 'Bluecoins',
      signature: const ['type', 'date', 'item or payee', 'amount', 'parent category', 'account type'],
      date: const ['date'],
      title: const ['item or payee', 'notes'],
      category: const ['category', 'parent category'],
      account: const ['account'],
      currency: const ['currency'],
      amount: const ['amount'],
      type: const ['type'],
      incomeTypes: const {'income', 'i'},
      transferTypes: const {'transfer', 't', 'new account'},
    ),
    AppImportProfile(
      id: 'goodbudget',
      name: 'Goodbudget',
      signature: const ['date', 'envelope', 'account', 'name', 'amount'],
      date: const ['date'],
      title: const ['name', 'notes'],
      category: const ['envelope'],
      account: const ['account'],
      amount: const ['amount'],
      isTransfer: (row) => row.get(const ['envelope']) == null && row.lower(const ['details']).contains('transfer'),
    ),
  ];

  static AppImportProfile? find(String id) => profiles.where((e) => e.id == id).firstOrNull;

  static bool isApp(String format) => find(format) != null;

  // Normalized column name: case, `_`, extra spaces and Bluecoins-like numbering `(1)` are ignored
  static String normalize(dynamic value) => value
      .toString()
      .replaceAll('\uFEFF', '')
      .toLowerCase()
      .replaceFirst(RegExp(r'^\s*\(\d+\)\s*'), '')
      .replaceAll(RegExp(r'[_\s]+'), ' ')
      .trim();

  static List<List<dynamic>> readCsv(String content) {
    final eol = content.contains('\r\n') ? '\r\n' : '\n';
    final head = content.split(eol).first;
    final delimiter = [',', ';', '\t'].reduce((a, b) => b.allMatches(head).length > a.allMatches(head).length ? b : a);
    return CsvToListConverter(fieldDelimiter: delimiter, eol: eol, shouldParseNumbers: false)
        .convert(content)
        .where((line) => line.any((e) => e.toString().trim().isNotEmpty))
        .toList();
  }

  static Map<String, int> _index(List<dynamic> header) {
    final result = <String, int>{};
    for (int i = 0; i < header.length; i++) {
      result.putIfAbsent(normalize(header[i]), () => i);
    }
    return result;
  }

  static bool matches(AppImportProfile profile, List<dynamic> header) {
    final index = _index(header);
    return profile.signature.every(index.containsKey);
  }

  static AppImportProfile? detect(List<dynamic> header) => profiles.where((e) => matches(e, header)).firstOrNull;

  static AppImportResult parse(String format, String content) {
    final profile = find(format);
    if (profile == null) {
      throw ArgumentError.value(format, 'format');
    }
    final data = readCsv(content);
    if (data.isEmpty || !matches(profile, data.first)) {
      throw FormatException(AppLocale.labels.importFormatMismatch(profile.name));
    }
    return convert(profile, data);
  }

  static AppImportResult convert(AppImportProfile profile, List<List<dynamic>> data) {
    final index = _index(data.first);
    final rows = data.skip(1).map((line) => AppImportRow(index, line)).toList();
    final format = _detectDateFormat(rows.map((row) => row.get(profile.date)).whereType<String>());
    final result = <List<dynamic>>[header];
    final occurrences = <String, int>{};
    var skipped = 0;
    for (final row in rows) {
      final type = row.lower(profile.type);
      final rawDate = row.get(profile.date);
      double amount;
      bool isIncome;
      if (profile.outflow.isNotEmpty) {
        final outflow = parseAmount(row.get(profile.outflow)).abs();
        final inflow = parseAmount(row.get(profile.inflow)).abs();
        isIncome = inflow > outflow;
        amount = (inflow - outflow).abs();
      } else {
        final value = parseAmount(row.get(profile.amount));
        isIncome = profile.type.isNotEmpty && type.isNotEmpty ? profile.incomeTypes.contains(type) : value > 0;
        amount = value.abs();
      }
      if (rawDate == null ||
          amount == 0 ||
          profile.transferTypes.contains(type) ||
          (profile.isTransfer?.call(row) ?? false)) {
        skipped++;
        continue;
      }
      final date = _parseDate(rawDate, format);
      final title = <String>{
        for (final alias in profile.title)
          if (row.get([alias]) case final String value) value,
      }.join(' — ');
      final account =
          isIncome && profile.incomeAccount.isNotEmpty ? row.get(profile.incomeAccount) : row.get(profile.account);
      final category = isIncome ? null : row.get(profile.category);
      final currency = row.get(profile.currency)?.toUpperCase();
      final fingerprint = row.get(profile.uuid) ??
          [account, date, amount.toStringAsFixed(2), isIncome, currency, title, category].join('|');
      final occurrence = occurrences.update(fingerprint, (value) => value + 1, ifAbsent: () => 0);
      result.add([
        const Uuid().v5(Namespace.url.value, 'app:${profile.id}:$fingerprint#$occurrence'),
        amount.toString(),
        title,
        category,
        account,
        date,
        isIncome ? AppLocale.labels.flowTypeInvoice : AppLocale.labels.bill,
        currency != null && RegExp(r'^[A-Z]{3}$').hasMatch(currency) ? currency : null,
      ]);
    }
    return (rows: result, skipped: skipped);
  }

  // Amount written as `-1,234.56`, `1.234,56 €`, `$12.00`, `(12.00)` or `12,5`
  static double parseAmount(String? value) {
    if (value == null) {
      return 0.0;
    }
    final isNegative = value.contains('-') || value.contains('−') || RegExp(r'^\s*\(.*\)\s*$').hasMatch(value);
    var digits = value.replaceAll(RegExp(r'[^\d.,]'), '');
    final dot = digits.lastIndexOf('.');
    final comma = digits.lastIndexOf(',');
    if (dot >= 0 && comma >= 0) {
      final decimal = dot > comma ? '.' : ',';
      final thousands = decimal == '.' ? ',' : '.';
      digits = digits.replaceAll(thousands, '').replaceAll(decimal, '.');
    } else if (comma >= 0) {
      final isThousands = ','.allMatches(digits).length > 1 || digits.length - comma - 1 == 3;
      digits = isThousands ? digits.replaceAll(',', '') : digits.replaceAll(',', '.');
    } else if ('.'.allMatches(digits).length > 1) {
      digits = digits.replaceAll('.', '');
    }
    final result = double.tryParse(digits) ?? 0.0;
    return isNegative ? -result : result;
  }

  static String? _detectDateFormat(Iterable<String> values) {
    final samples = values.where((e) => DateTime.tryParse(e) == null).take(100).toList();
    if (samples.isEmpty) {
      return null;
    }
    return DateFormatHelper().detectFormat(samples, AppLocale.code, const ['am', 'pm']);
  }

  static String _parseDate(String value, String? format) {
    var date = DateTime.tryParse(value);
    if (date == null && format != null) {
      date = DateFormat(format).tryParse(value);
    }
    // Left as is: the date format can be corrected before parsing
    return date != null ? DateFormat(dateFormat).format(date.toLocal()) : value;
  }
}
