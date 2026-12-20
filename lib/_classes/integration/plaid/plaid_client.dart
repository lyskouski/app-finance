// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:http/http.dart' as http;

// Plaid API (https://plaid.com/docs/api/)
class PlaidException implements Exception {
  final String message;
  final int? statusCode;
  final String? code;

  const PlaidException(this.message, [this.statusCode, this.code]);

  bool get isDisconnected => const {
        'ITEM_LOGIN_REQUIRED',
        'PENDING_EXPIRATION',
        'PENDING_DISCONNECT',
        'ACCESS_NOT_GRANTED',
        'NO_ACCOUNTS',
        'INSUFFICIENT_CREDENTIALS',
      }.contains(code);

  bool get isNotReady => code == 'PRODUCT_NOT_READY';

  @override
  String toString() => message;
}

enum PlaidEnvironment {
  sandbox('https://sandbox.plaid.com'),
  production('https://production.plaid.com');

  final String url;

  const PlaidEnvironment(this.url);

  static PlaidEnvironment parse(String? value) => values.where((e) => e.name == value).firstOrNull ?? sandbox;
}

class PlaidLinkToken {
  final String linkToken;
  final Uri? hostedLinkUrl;

  const PlaidLinkToken({required this.linkToken, this.hostedLinkUrl});
}

class PlaidLinkResult {
  final String publicToken;
  final String institution;

  const PlaidLinkResult({required this.publicToken, this.institution = ''});
}

class PlaidAccount {
  final String id;
  final String name;
  final String? mask;
  final String currency;
  final String type;
  final double? current;
  final double? available;

  const PlaidAccount({
    required this.id,
    required this.name,
    required this.currency,
    this.mask,
    this.type = '',
    this.current,
    this.available,
  });

  double? get balance => current ?? available;

  factory PlaidAccount.fromJson(Map<String, dynamic> json) {
    final balances = json['balances'] is Map ? json['balances'] as Map : const {};
    final name = (json['name'] ?? '').toString().trim();
    return PlaidAccount(
      id: json['account_id'].toString(),
      name: name.isNotEmpty ? name : (json['official_name'] ?? '').toString().trim(),
      mask: json['mask']?.toString(),
      currency: (balances['iso_currency_code'] ?? balances['unofficial_currency_code'] ?? '').toString(),
      type: (json['type'] ?? '').toString(),
      current: (balances['current'] as num?)?.toDouble(),
      available: (balances['available'] as num?)?.toDouble(),
    );
  }
}

class PlaidTransaction {
  final String id;
  final String accountId;
  final DateTime? date;
  final double amount;
  final String? currency;
  final String description;
  final bool pending;

  const PlaidTransaction({
    required this.id,
    required this.accountId,
    required this.amount,
    required this.description,
    this.currency,
    this.date,
    this.pending = false,
  });

  factory PlaidTransaction.fromJson(Map<String, dynamic> json) {
    final merchant = (json['merchant_name'] ?? '').toString().trim();
    final amount = json['amount'];
    if (amount is! num) {
      throw PlaidException(AppLocale.labels.integrationInvalidAmount('$amount'));
    }
    return PlaidTransaction(
      id: json['transaction_id'].toString(),
      accountId: (json['account_id'] ?? '').toString(),
      date: DateTime.tryParse((json['date'] ?? '').toString()),
      amount: -amount.toDouble(),
      currency: (json['iso_currency_code'] ?? json['unofficial_currency_code'])?.toString(),
      description: merchant.isNotEmpty ? merchant : (json['name'] ?? '').toString().trim(),
      pending: json['pending'] == true,
    );
  }
}

class PlaidClient {
  static const timeout = Duration(seconds: 90);
  static const pageSize = 500;
  static const clientName = 'Fingrom';

  final http.Client _client;
  final PlaidEnvironment environment;
  final String clientId;
  final String secret;

  PlaidClient({
    required this.clientId,
    required this.secret,
    this.environment = PlaidEnvironment.sandbox,
    http.Client? client,
  }) : _client = client ?? http.Client();

  void close() => _client.close();

  static String _date(DateTime value) =>
      '${value.year.toString().padLeft(4, '0')}-${value.month.toString().padLeft(2, '0')}-${value.day.toString().padLeft(2, '0')}';

  Future<Map<String, dynamic>> _request(String path, Map<String, dynamic> body) async {
    final request = http.Request('POST', Uri.parse('${environment.url}$path'))
      ..headers['Content-Type'] = 'application/json'
      ..headers['Accept'] = 'application/json'
      ..body = jsonEncode({'client_id': clientId, 'secret': secret, ...body});
    final response = await http.Response.fromStream(await _client.send(request).timeout(timeout));
    final text = utf8.decode(response.bodyBytes);
    dynamic json;
    try {
      json = text.isEmpty ? null : jsonDecode(text);
    } on FormatException {
      json = null;
    }
    final status = response.statusCode;
    if (status >= 200 && status < 300) {
      if (json is! Map<String, dynamic>) {
        throw PlaidException(AppLocale.labels.integrationUnexpectedResponse);
      }
      return json;
    }
    final error = json is Map ? json : const {};
    final code = error['error_code']?.toString();
    final message = (error['display_message'] ?? error['error_message'])?.toString();
    final exception = PlaidException('', status, code);
    if (exception.isDisconnected) {
      throw PlaidException(AppLocale.labels.plaidDisconnected, status, code);
    }
    if (exception.isNotReady) {
      throw PlaidException(AppLocale.labels.plaidNotReady, status, code);
    }
    if (code == 'INVALID_API_KEYS' || code == 'INVALID_ACCESS_TOKEN' || status == 401 || status == 403) {
      throw PlaidException(AppLocale.labels.integrationAccessDenied, status, code);
    }
    throw PlaidException(
      message != null
          ? AppLocale.labels.integrationServiceError(message)
          : AppLocale.labels.integrationHttpError('$status'),
      status,
      code,
    );
  }

  Future<PlaidLinkToken> createLinkToken({
    required String userId,
    required List<String> countryCodes,
    required String language,
    String? redirectUri,
    String? accessToken,
  }) async {
    final json = await _request('/link/token/create', {
      'client_name': clientName,
      'user': {'client_user_id': userId},
      'country_codes': countryCodes,
      'language': language,
      if (accessToken != null)
        'access_token': accessToken
      else ...{
        'products': ['transactions'],
        'transactions': {'days_requested': 730},
      },
      'hosted_link': {
        if (redirectUri != null) 'completion_redirect_uri': redirectUri,
      },
    });
    final url = json['hosted_link_url']?.toString();
    return PlaidLinkToken(
      linkToken: (json['link_token'] ?? '').toString(),
      hostedLinkUrl: url != null ? Uri.tryParse(url) : null,
    );
  }

  Future<List<PlaidLinkResult>> getLinkResults(String linkToken) async {
    final json = await _request('/link/token/get', {'link_token': linkToken});
    final result = <PlaidLinkResult>[];
    for (final session in (json['link_sessions'] as List? ?? const []).whereType<Map>()) {
      final results = session['results'] is Map ? session['results'] as Map : const {};
      for (final item in (results['item_add_results'] as List? ?? const []).whereType<Map>()) {
        final token = (item['public_token'] ?? '').toString();
        if (token.isNotEmpty) {
          final institution = item['institution'] is Map ? item['institution'] as Map : const {};
          result.add(PlaidLinkResult(publicToken: token, institution: (institution['name'] ?? '').toString()));
        }
      }
    }
    return result;
  }

  Future<({String accessToken, String itemId})> exchangePublicToken(String publicToken) async {
    final json = await _request('/item/public_token/exchange', {'public_token': publicToken});
    final token = (json['access_token'] ?? '').toString();
    if (token.isEmpty) {
      throw PlaidException(AppLocale.labels.integrationUnexpectedResponse);
    }
    return (accessToken: token, itemId: (json['item_id'] ?? '').toString());
  }

  Future<List<PlaidAccount>> getAccounts(String accessToken) async {
    final json = await _request('/accounts/get', {'access_token': accessToken});
    return (json['accounts'] as List? ?? const [])
        .whereType<Map<String, dynamic>>()
        .map(PlaidAccount.fromJson)
        .toList();
  }

  Future<List<PlaidTransaction>> getTransactions(String accessToken, String accountId,
      {required DateTime from, DateTime? to}) async {
    final result = <PlaidTransaction>[];
    final end = to ?? DateTime.now();
    while (true) {
      final json = await _request('/transactions/get', {
        'access_token': accessToken,
        'start_date': _date(from),
        'end_date': _date(end),
        'options': {
          'account_ids': [accountId],
          'count': pageSize,
          'offset': result.length,
        },
      });
      final page = (json['transactions'] as List? ?? const [])
          .whereType<Map<String, dynamic>>()
          .map(PlaidTransaction.fromJson)
          .toList();
      result.addAll(page);
      final total = json['total_transactions'] as num? ?? 0;
      if (page.isEmpty || result.length >= total) {
        break;
      }
    }
    return result;
  }

  Future<void> removeItem(String accessToken) => _request('/item/remove', {'access_token': accessToken});
}
