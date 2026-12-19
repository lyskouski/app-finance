// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/integration/mcp/mcp_source.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/structure/account_app_data.dart';
import 'package:app_finance/_classes/structure/bill_app_data.dart';
import 'package:app_finance/_classes/structure/budget_app_data.dart';
import 'package:app_finance/_classes/structure/currency_app_data.dart';
import 'package:app_finance/_classes/structure/goal_app_data.dart';
import 'package:app_finance/_classes/structure/invoice_app_data.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';

class McpToolException implements Exception {
  final String message;

  McpToolException(this.message);

  @override
  String toString() => message;
}

typedef McpTool = ({
  String name,
  String title,
  String description,
  Map<String, dynamic> inputSchema,
  Map<String, dynamic> Function(Map<String, dynamic> args) call,
});

class McpTools {
  static const defaultLimit = 50;
  static const maxLimit = 500;
  static const maxTitle = 255;

  final McpSource source;
  final DateTime Function() now;

  final bool Function() canWrite;

  McpTools(this.source, {DateTime Function()? now, bool Function()? canWrite})
      : now = now ?? DateTime.now,
        canWrite = canWrite ?? (() => false);

  List<McpTool> get available => [...tools, if (canWrite()) ...writeTools];

  bool isWrite(McpTool tool) => writeTools.contains(tool);

  static const _dateSchema = {
    'type': 'string',
    'description': 'Date as YYYY-MM-DD (or a full ISO 8601 timestamp)',
  };

  late final List<McpTool> tools = [
    (
      name: 'get_summary',
      title: 'Financial summary',
      description: 'Overview of the finances: default currency, net worth over all accounts, '
          'expenses and income of the current period (as shown on the home screen), '
          'and the number of accounts, budgets, goals and transactions.',
      inputSchema: {'type': 'object', 'properties': <String, dynamic>{}},
      call: (_) => getSummary(),
    ),
    (
      name: 'list_accounts',
      title: 'Accounts',
      description: 'Accounts (cash, bank, cards, deposits, credits, ...) with their current balance and currency.',
      inputSchema: {'type': 'object', 'properties': <String, dynamic>{}},
      call: (_) => listAccounts(),
    ),
    (
      name: 'list_budgets',
      title: 'Budget categories',
      description: 'Budget categories with their limit, the amount spent in the current period '
          '(month, week or year, by the budget type) and the remaining amount. '
          'A limit between 0 and 1 is a share of the income, not an amount.',
      inputSchema: {'type': 'object', 'properties': <String, dynamic>{}},
      call: (_) => listBudgets(),
    ),
    (
      name: 'list_goals',
      title: 'Goals',
      description: 'Saving goals with their target amount, progress (0..1) and deadline.',
      inputSchema: {'type': 'object', 'properties': <String, dynamic>{}},
      call: (_) => listGoals(),
    ),
    (
      name: 'list_currencies',
      title: 'Exchange rates',
      description: 'Exchange rates used by the application: 1 unit of `from` equals `rate` units of `to`.',
      inputSchema: {'type': 'object', 'properties': <String, dynamic>{}},
      call: (_) => listCurrencies(),
    ),
    (
      name: 'list_transactions',
      title: 'Transactions',
      description: 'Transactions, newest first: expenses (bills), income, and transfers between accounts. '
          'Amounts are positive, in the currency of the transaction. '
          'Filter by kind, period, account, budget category, tag or text.',
      inputSchema: {
        'type': 'object',
        'properties': {
          'kind': {
            'type': 'string',
            'enum': ['all', 'expense', 'income', 'transfer'],
            'description': 'Type of transactions, default `all`',
          },
          'from': {..._dateSchema, 'description': 'Start of the period, inclusive (YYYY-MM-DD)'},
          'to': {..._dateSchema, 'description': 'End of the period, inclusive (YYYY-MM-DD)'},
          'account': {'type': 'string', 'description': 'Account uuid or name'},
          'category': {'type': 'string', 'description': 'Budget category uuid or name (expenses only)'},
          'tag': {'type': 'string', 'description': 'Tag, without `#`'},
          'search': {'type': 'string', 'description': 'Text to find in the title, case-insensitive'},
          'limit': {
            'type': 'integer',
            'minimum': 1,
            'maximum': maxLimit,
            'description': 'Maximum number of transactions, default $defaultLimit',
          },
        },
      },
      call: listTransactions,
    ),
    (
      name: 'get_spending_by_category',
      title: 'Spending by category',
      description: 'Expenses of a period grouped by budget category, in the currency of each category, '
          'largest first. The period defaults to the current calendar month.',
      inputSchema: {
        'type': 'object',
        'properties': {
          'from': {..._dateSchema, 'description': 'Start of the period, inclusive (YYYY-MM-DD)'},
          'to': {..._dateSchema, 'description': 'End of the period, inclusive (YYYY-MM-DD)'},
        },
      },
      call: getSpendingByCategory,
    ),
  ];

  static const _writeSchema = {
    'title': {'type': 'string', 'maxLength': maxTitle, 'description': 'Description, e.g. the payee'},
    'amount': {'type': 'number', 'exclusiveMinimum': 0, 'description': 'Positive amount'},
    'currency': {
      'type': 'string',
      'description': 'ISO 4217 code; default is the currency of the (source) account. '
          'Another currency needs an exchange rate to the accounts (and category) in `list_currencies`',
    },
    'date': {
      'type': 'string',
      'description': 'Date as YYYY-MM-DD (or a full ISO 8601 timestamp); default is now',
    },
    'tags': {
      'type': 'array',
      'items': {'type': 'string'},
      'description': 'Tags, without `#`',
    },
  };

  late final List<McpTool> writeTools = [
    (
      name: 'add_expense',
      title: 'Add expense',
      description: 'Records an expense (bill) paid from an account in a budget category. '
          'The account balance and the budget are updated. Returns the transaction and the new balance. '
          'Confirm the details with the user before calling: it is not undone automatically.',
      inputSchema: {
        'type': 'object',
        'properties': {
          ..._writeSchema,
          'account': {'type': 'string', 'description': 'Account uuid or name, paid from'},
          'category': {'type': 'string', 'description': 'Budget category uuid or name'},
        },
        'required': ['title', 'amount', 'account', 'category'],
      },
      call: addExpense,
    ),
    (
      name: 'add_income',
      title: 'Add income',
      description: 'Records income received to an account. The account balance is updated. '
          'Returns the transaction and the new balance. '
          'Confirm the details with the user before calling: it is not undone automatically.',
      inputSchema: {
        'type': 'object',
        'properties': {
          ..._writeSchema,
          'account': {'type': 'string', 'description': 'Account uuid or name, received to'},
        },
        'required': ['title', 'amount', 'account'],
      },
      call: addIncome,
    ),
    (
      name: 'add_transfer',
      title: 'Add transfer',
      description: 'Records a transfer of money between two accounts. Both balances are updated. '
          'Returns the transaction and the new balances. '
          'Confirm the details with the user before calling: it is not undone automatically.',
      inputSchema: {
        'type': 'object',
        'properties': {
          ..._writeSchema,
          'title': {..._writeSchema['title']!, 'description': 'Description, optional'},
          'fromAccount': {'type': 'string', 'description': 'Account uuid or name, sent from'},
          'toAccount': {'type': 'string', 'description': 'Account uuid or name, received to'},
        },
        'required': ['amount', 'fromAccount', 'toAccount'],
      },
      call: addTransfer,
    ),
  ];

  // Write tools are found even when not allowed: their call explains how to allow them
  McpTool? find(String name) => [...tools, ...writeTools].where((tool) => tool.name == name).firstOrNull;

  static double _round(num value) => double.parse(value.toStringAsFixed(2));

  static String _date(DateTime value) => value.toIso8601String().substring(0, 10);

  String? _title(String? uuid) => uuid == null ? null : source.getByUuid(uuid)?.title;

  Map<String, dynamic> getSummary() {
    final transactions = source.getList(AppDataType.bills).length + source.getList(AppDataType.invoice).length;
    return {
      'defaultCurrency': source.defaultCurrency?.code,
      'netWorth': _round(source.getTotal(AppDataType.accounts)),
      'currentPeriod': {
        'expenses': _round(source.getTotal(AppDataType.bills)),
        'income': _round(source.getTotal(AppDataType.invoice)),
      },
      'count': {
        'accounts': source.getList(AppDataType.accounts).length,
        'budgets': source.getList(AppDataType.budgets).length,
        'goals': source.getList(AppDataType.goals).length,
        'transactions': transactions,
      },
      'today': _date(now()),
    };
  }

  Map<String, dynamic> listAccounts() => {
        'accounts': source.getList(AppDataType.accounts).cast<AccountAppData>().map((item) {
          return {
            'uuid': item.uuid,
            'title': item.title,
            'type': item.type,
            'balance': _round(item.details),
            'currency': item.currency?.code,
            'description': item.description,
            'excludedFromTotals': item.skip,
            'validTill': _date(item.closedAt),
          };
        }).toList(),
      };

  Map<String, dynamic> listBudgets() => {
        'budgets': source.getList(AppDataType.budgets).cast<BudgetAppData>().map((item) {
          final limit = item.amountLimit;
          final isRelative = limit > 0 && limit < 1;
          return {
            'uuid': item.uuid,
            'title': item.title,
            'period': item.type.isEmpty ? 'month' : item.type,
            'currency': item.currency?.code,
            'spent': _round(item.amount),
            if (isRelative) 'limitShareOfIncome': limit,
            if (!isRelative) 'limit': limit > 0 ? _round(limit) : null,
            if (!isRelative && limit > 0) 'remaining': _round(limit - item.amount),
            'excludedFromTotals': item.skip,
          };
        }).toList(),
      };

  Map<String, dynamic> listGoals() => {
        'goals': source.getList(AppDataType.goals).cast<GoalAppData>().map((item) {
          return {
            'uuid': item.uuid,
            'title': item.title,
            'target': _round(item.details),
            'currency': item.currency?.code,
            'progress': _round(item.progress),
            'deadline': _date(item.closedAt),
            'description': item.description,
          };
        }).toList(),
      };

  Map<String, dynamic> listCurrencies() => {
        'defaultCurrency': source.defaultCurrency?.code,
        'rates': source.getList(AppDataType.currencies).cast<CurrencyAppData>().map((item) {
          return {
            'from': item.currencyFrom?.code,
            'to': item.currency?.code,
            'rate': item.details,
            'updatedAt': item.updatedAt.toIso8601String(),
          };
        }).toList(),
      };

  DateTime? _parseDate(Map<String, dynamic> args, String key, {bool isEnd = false}) {
    final value = args[key];
    if (value == null || value.toString().isEmpty) {
      return null;
    }
    final date = DateTime.tryParse(value.toString());
    if (date == null) {
      throw McpToolException('`$key` is not a date: $value');
    }
    if (isEnd && value.toString().length <= 10) {
      return DateTime(date.year, date.month, date.day + 1).subtract(const Duration(microseconds: 1));
    }
    return date;
  }

  Set<String> _resolve(AppDataType type, String? ref, String key) {
    if (ref == null || ref.isEmpty) {
      return {};
    }
    final name = ref.toLowerCase();
    final result = source
        .getList(type)
        .where((item) => item.uuid == ref || (item.title as String).toLowerCase() == name)
        .map<String>((item) => item.uuid as String)
        .toSet();
    if (result.isEmpty) {
      throw McpToolException('No $key matches `$ref`');
    }
    return result;
  }

  Map<String, dynamic> listTransactions(Map<String, dynamic> args) {
    final kind = (args['kind'] ?? 'all').toString();
    if (!['all', 'expense', 'income', 'transfer'].contains(kind)) {
      throw McpToolException('`kind` must be one of: all, expense, income, transfer');
    }
    final from = _parseDate(args, 'from');
    final to = _parseDate(args, 'to', isEnd: true);
    final accounts = _resolve(AppDataType.accounts, args['account']?.toString(), 'account');
    final categories = _resolve(AppDataType.budgets, args['category']?.toString(), 'category');
    final tag = args['tag']?.toString().replaceFirst('#', '').toLowerCase();
    final search = args['search']?.toString().toLowerCase();
    final limit = (args['limit'] is num ? (args['limit'] as num).toInt() : defaultLimit).clamp(1, maxLimit);

    bool isMatch(dynamic item, List<String> refs, List<String> tags) =>
        (from == null || !item.createdAt.isBefore(from)) &&
        (to == null || !item.createdAt.isAfter(to)) &&
        (accounts.isEmpty || refs.any(accounts.contains)) &&
        (tag == null || tag.isEmpty || tags.any((e) => e.toLowerCase() == tag)) &&
        (search == null || search.isEmpty || (item.title as String).toLowerCase().contains(search));

    final scope = <dynamic>[
      if (kind == 'all' || kind == 'expense')
        ...source
            .getList(AppDataType.bills)
            .cast<BillAppData>()
            .where((e) => categories.isEmpty || categories.contains(e.category))
            .where((e) => isMatch(e, [e.account], e.tags)),
      if (categories.isEmpty && kind != 'expense')
        ...source.getList(AppDataType.invoice).cast<InvoiceAppData>().where((e) {
          final isTransfer = e.accountFrom != null;
          return (kind == 'all' || (kind == 'transfer') == isTransfer) &&
              isMatch(e, [e.account, if (isTransfer) e.accountFrom!], e.tags);
        }),
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    return {
      'matched': scope.length,
      'returned': scope.length < limit ? scope.length : limit,
      'transactions': scope.take(limit).map(_transaction).toList(),
    };
  }

  Map<String, dynamic> _transaction(dynamic item) {
    final base = {
      'uuid': item.uuid,
      'date': (item.createdAt as DateTime).toIso8601String(),
      'title': item.title,
      'amount': _round(item.details),
      'currency': item.currency?.code,
    };
    if (item is BillAppData) {
      return {
        ...base,
        'kind': 'expense',
        'account': _title(item.account),
        'category': _title(item.category),
        'tags': item.tags,
        if (item.childOf != null) 'partOf': item.childOf,
      };
    }
    final invoice = item as InvoiceAppData;
    if (invoice.accountFrom != null) {
      return {
        ...base,
        'kind': 'transfer',
        'fromAccount': _title(invoice.accountFrom),
        'toAccount': _title(invoice.account),
        'tags': invoice.tags,
      };
    }
    return {...base, 'kind': 'income', 'account': _title(invoice.account), 'tags': invoice.tags};
  }

  Map<String, dynamic> getSpendingByCategory(Map<String, dynamic> args) {
    final today = now();
    final from = _parseDate(args, 'from') ?? DateTime(today.year, today.month);
    final to = _parseDate(args, 'to', isEnd: true) ?? today;
    final groups = <String, ({double spent, int count})>{};
    for (final BillAppData bill in source.getList(AppDataType.bills).cast<BillAppData>()) {
      if (bill.createdAt.isBefore(from) || bill.createdAt.isAfter(to)) {
        continue;
      }
      final value = (bill.details as double) * bill.exchangeCategory;
      final prev = groups[bill.category] ?? (spent: 0.0, count: 0);
      groups[bill.category] = (spent: prev.spent + value, count: prev.count + 1);
    }
    final result = groups.entries.map((entry) {
      final BudgetAppData? budget = source.getByUuid(entry.key);
      return {
        'uuid': entry.key,
        'title': budget?.title ?? '?',
        'currency': budget?.currency?.code,
        'spent': _round(entry.value.spent),
        'transactions': entry.value.count,
      };
    }).toList()
      ..sort((a, b) => (b['spent'] as double).compareTo(a['spent'] as double));
    return {
      'from': _date(from),
      'to': _date(to),
      'categories': result,
    };
  }

  String _resolveOne(AppDataType type, dynamic ref, String key) {
    final value = ref?.toString().trim() ?? '';
    if (value.isEmpty) {
      throw McpToolException('`$key` is required');
    }
    final scope = _resolve(type, value, key);
    if (scope.length > 1) {
      throw McpToolException('Several items match `$key` = `$value`, use the uuid');
    }
    return scope.first;
  }

  static String _text(Map<String, dynamic> args, String key, {bool isRequired = true}) {
    final value = args[key]?.toString().trim() ?? '';
    if (isRequired && value.isEmpty) {
      throw McpToolException('`$key` is required');
    }
    if (value.length > maxTitle) {
      throw McpToolException('`$key` is longer than $maxTitle characters');
    }
    return value;
  }

  static double _amount(Map<String, dynamic> args) {
    final value = args['amount'];
    if (value is! num || !value.isFinite || value <= 0) {
      throw McpToolException('`amount` must be a positive number');
    }
    return value.toDouble();
  }

  static Currency? _currency(Map<String, dynamic> args, Currency? fallback) {
    final code = args['currency']?.toString().trim().toUpperCase() ?? '';
    if (code.isEmpty) {
      return fallback;
    }
    final currency = CurrencyProvider.find(code);
    if (currency == null) {
      throw McpToolException('Unknown currency: $code');
    }
    return currency;
  }

  // Without a rate, the application would assume 1:1 and store it: refused instead
  void _checkRate(Currency? from, Currency? to) {
    if (from == null || to == null || from.code == to.code) {
      return;
    }
    if (source.getByUuid('${from.code}-${to.code}') == null) {
      throw McpToolException('No exchange rate ${from.code} to ${to.code} in Fingrom: '
          'record the amount in ${to.code}, or ask the user to add the rate');
    }
  }

  DateTime _createdAt(Map<String, dynamic> args) {
    final date = _parseDate(args, 'date');
    if (date == null) {
      return now();
    }
    final today = now();
    if (args['date'].toString().length <= 10 &&
        date.year == today.year &&
        date.month == today.month &&
        date.day == today.day) {
      return today;
    }
    return date;
  }

  static List<String> _tags(Map<String, dynamic> args) {
    final value = args['tags'];
    if (value == null) {
      return [];
    }
    if (value is! List) {
      throw McpToolException('`tags` must be a list of strings');
    }
    return value.map((e) => e.toString().trim().replaceFirst('#', '')).where((e) => e.isNotEmpty).toSet().toList();
  }

  Map<String, dynamic> _balance(String uuid) {
    final AccountAppData account = source.getByUuid(uuid);
    return {
      'uuid': account.uuid,
      'title': account.title,
      'balance': _round(account.details),
      'currency': account.currency?.code,
    };
  }

  void _checkWrite() {
    if (!canWrite()) {
      throw McpToolException('Adding transactions is not allowed: the user can allow it in Fingrom, '
          'Integrations, AI Assistants (MCP)');
    }
  }

  Map<String, dynamic> addExpense(Map<String, dynamic> args) {
    _checkWrite();
    final title = _text(args, 'title');
    final amount = _amount(args);
    final accountId = _resolveOne(AppDataType.accounts, args['account'], 'account');
    final categoryId = _resolveOne(AppDataType.budgets, args['category'], 'category');
    final AccountAppData account = source.getByUuid(accountId);
    final BudgetAppData budget = source.getByUuid(categoryId);
    final currency = _currency(args, account.currency);
    _checkRate(currency, account.currency);
    _checkRate(currency, budget.currency);
    final created = source.add(BillAppData(
      account: accountId,
      category: categoryId,
      title: title,
      details: amount,
      currency: currency,
      createdAt: _createdAt(args),
      tags: _tags(args),
    ));
    return {
      'created': _transaction(created),
      'balances': [_balance(accountId)],
    };
  }

  Map<String, dynamic> addIncome(Map<String, dynamic> args) {
    _checkWrite();
    final title = _text(args, 'title');
    final amount = _amount(args);
    final accountId = _resolveOne(AppDataType.accounts, args['account'], 'account');
    final AccountAppData account = source.getByUuid(accountId);
    final currency = _currency(args, account.currency);
    _checkRate(currency, account.currency);
    final created = source.add(InvoiceAppData(
      title: title,
      color: account.color,
      account: accountId,
      details: amount,
      currency: currency,
      createdAt: _createdAt(args),
      tags: _tags(args),
    ));
    return {
      'created': _transaction(created),
      'balances': [_balance(accountId)],
    };
  }

  Map<String, dynamic> addTransfer(Map<String, dynamic> args) {
    _checkWrite();
    final title = _text(args, 'title', isRequired: false);
    final amount = _amount(args);
    final fromId = _resolveOne(AppDataType.accounts, args['fromAccount'], 'fromAccount');
    final toId = _resolveOne(AppDataType.accounts, args['toAccount'], 'toAccount');
    if (fromId == toId) {
      throw McpToolException('`fromAccount` and `toAccount` must differ');
    }
    final AccountAppData from = source.getByUuid(fromId);
    final AccountAppData to = source.getByUuid(toId);
    final currency = _currency(args, from.currency);
    _checkRate(currency, from.currency);
    _checkRate(currency, to.currency);
    final created = source.add(InvoiceAppData(
      title: title,
      color: from.color,
      account: toId,
      accountFrom: fromId,
      details: amount,
      currency: currency,
      createdAt: _createdAt(args),
      tags: _tags(args),
    ));
    return {
      'created': _transaction(created),
      'balances': [_balance(fromId), _balance(toId)],
    };
  }
}
