// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/controller/deep_link/deep_link_handler.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_client.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_importer.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_settings.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/_classes/structure/bill_app_data.dart';
import 'package:app_finance/_classes/structure/interface_app_data.dart';
import 'package:app_finance/_classes/structure/invoice_app_data.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

const token = 'access-sandbox-de3ce8ef';

final accountJson = {
  'account_id': 'acc_1',
  'name': 'Plaid Checking',
  'official_name': 'Plaid Gold Standard 0% Interest Checking',
  'mask': '0000',
  'type': 'depository',
  'subtype': 'checking',
  'balances': {'available': 100, 'current': 110.5, 'iso_currency_code': 'USD', 'unofficial_currency_code': null},
};

Map<String, dynamic> transaction(String id, num amount, {String date = '2026-11-20', bool pending = false}) => {
      'transaction_id': id,
      'account_id': 'acc_1',
      'amount': amount,
      'iso_currency_code': 'USD',
      'unofficial_currency_code': null,
      'date': date,
      'name': 'Item $id',
      'merchant_name': null,
      'pending': pending,
    };

http.Response error(int status, String code, String message, {String? display}) => http.Response(
      jsonEncode({
        'error_type': 'ITEM_ERROR',
        'error_code': code,
        'error_message': message,
        'display_message': display,
        'request_id': 'req',
      }),
      status,
    );

PlaidClient createClient(Future<http.Response> Function(http.Request request) handler) => PlaidClient(
      clientId: 'client_1',
      secret: 'secret_1',
      client: MockClient(handler),
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    AppPreferences.pref = await SharedPreferences.getInstance();
  });

  group('PlaidClient', () {
    test('signs requests with the client id and the secret', () async {
      final requests = <http.Request>[];
      final client = createClient((request) async {
        requests.add(request);
        return http.Response(
            jsonEncode({
              'accounts': [accountJson],
              'item': {}
            }),
            200);
      });
      final accounts = await client.getAccounts(token);
      expect(requests.single.method, 'POST');
      expect(requests.single.url.toString(), 'https://sandbox.plaid.com/accounts/get');
      expect(jsonDecode(requests.single.body), {'client_id': 'client_1', 'secret': 'secret_1', 'access_token': token});
      expect(accounts.single.id, 'acc_1');
      expect(accounts.single.name, 'Plaid Checking');
      expect(accounts.single.mask, '0000');
      expect(accounts.single.currency, 'USD');
      expect(accounts.single.balance, 110.5);

      final production = PlaidClient(
        clientId: 'c',
        secret: 's',
        environment: PlaidEnvironment.production,
        client: MockClient((request) async {
          requests.add(request);
          return http.Response(jsonEncode({'accounts': []}), 200);
        }),
      );
      await production.getAccounts(token);
      expect(requests.last.url.host, 'production.plaid.com');
    });

    test('creates a Hosted Link session, also in update mode', () async {
      final bodies = <Map<String, dynamic>>[];
      final client = createClient((request) async {
        bodies.add(jsonDecode(request.body));
        return http.Response(
            jsonEncode({'link_token': 'link-sandbox-1', 'hosted_link_url': 'https://secure.plaid.com/hl/abc'}), 200);
      });
      final link = await client.createLinkToken(
        userId: 'user_1',
        countryCodes: ['US', 'CA'],
        language: 'en',
        redirectUri: PlaidSettings.callbackUrl,
      );
      expect(link.linkToken, 'link-sandbox-1');
      expect(link.hostedLinkUrl.toString(), 'https://secure.plaid.com/hl/abc');
      expect(bodies.last['user'], {'client_user_id': 'user_1'});
      expect(bodies.last['products'], ['transactions']);
      expect(bodies.last['country_codes'], ['US', 'CA']);
      expect(bodies.last['hosted_link'], {'completion_redirect_uri': 'fingrom://integration/plaid'});
      expect(bodies.last.containsKey('access_token'), isFalse);

      await client.createLinkToken(userId: 'user_1', countryCodes: ['US'], language: 'en', accessToken: token);
      expect(bodies.last['access_token'], token);
      expect(bodies.last.containsKey('products'), isFalse);
    });

    test('collects public tokens of the Link session and exchanges them', () async {
      final client = createClient((request) async {
        if (request.url.path == '/item/public_token/exchange') {
          return http.Response(jsonEncode({'access_token': token, 'item_id': 'item_1'}), 200);
        }
        return http.Response(
            jsonEncode({
              'link_token': 'link-sandbox-1',
              'link_sessions': [
                {
                  'link_session_id': 's1',
                  'results': {
                    'item_add_results': [
                      {
                        'public_token': 'public-sandbox-1',
                        'institution': {'institution_id': 'ins_109508', 'name': 'First Platypus Bank'},
                      },
                    ],
                  },
                },
                {'link_session_id': 's2', 'results': null},
              ],
            }),
            200);
      });
      final results = await client.getLinkResults('link-sandbox-1');
      expect(results.single.publicToken, 'public-sandbox-1');
      expect(results.single.institution, 'First Platypus Bank');
      final exchanged = await client.exchangePublicToken('public-sandbox-1');
      expect(exchanged.accessToken, token);
      expect(exchanged.itemId, 'item_1');
    });

    test('pages transactions by offset', () async {
      final bodies = <Map<String, dynamic>>[];
      final client = createClient((request) async {
        final body = jsonDecode(request.body) as Map<String, dynamic>;
        bodies.add(body);
        final offset = body['options']['offset'] as int;
        final page = offset == 0
            ? List.generate(PlaidClient.pageSize, (i) => transaction('txn_$i', 1.5))
            : [transaction('txn_last', -2500, pending: true)];
        return http.Response(jsonEncode({'transactions': page, 'total_transactions': PlaidClient.pageSize + 1}), 200);
      });
      final result =
          await client.getTransactions(token, 'acc_1', from: DateTime(2026, 11, 1), to: DateTime(2026, 12, 1));
      expect(result.length, PlaidClient.pageSize + 1);
      expect(bodies.length, 2);
      expect(bodies.first['start_date'], '2026-11-01');
      expect(bodies.first['end_date'], '2026-12-01');
      expect(bodies.first['options'], {
        'account_ids': ['acc_1'],
        'count': PlaidClient.pageSize,
        'offset': 0,
      });
      expect(bodies.last['options']['offset'], PlaidClient.pageSize);
      // Plaid reports money spent as a positive value
      expect(result.first.amount, -1.5);
      expect(result.first.date, DateTime(2026, 11, 20));
      expect(result.last.amount, 2500);
      expect(result.last.pending, isTrue);
    });

    test('prefers the merchant name to the raw description', () {
      final json = transaction('txn_1', 3.1)..['merchant_name'] = 'Coffee Shop';
      expect(PlaidTransaction.fromJson(json).description, 'Coffee Shop');
      expect(
          () => PlaidTransaction.fromJson(transaction('txn_2', 1)..['amount'] = 'x'), throwsA(isA<PlaidException>()));
    });

    test('maps errors', () async {
      var response = error(400, 'ITEM_LOGIN_REQUIRED', 'the login details of this item have changed');
      final client = createClient((_) async => response);
      await expectLater(
        client.getAccounts(token),
        throwsA(isA<PlaidException>()
            .having((e) => e.isDisconnected, 'isDisconnected', isTrue)
            .having((e) => e.message, 'message', AppLocale.labels.plaidDisconnected)),
      );
      response = error(400, 'PRODUCT_NOT_READY', 'the requested product is not yet ready');
      await expectLater(
        client.getAccounts(token),
        throwsA(isA<PlaidException>()
            .having((e) => e.isNotReady, 'isNotReady', isTrue)
            .having((e) => e.message, 'message', AppLocale.labels.plaidNotReady)),
      );
      response = error(400, 'INVALID_API_KEYS', 'invalid client_id or secret provided');
      await expectLater(client.getAccounts(token),
          throwsA(isA<PlaidException>().having((e) => e.message, 'message', AppLocale.labels.integrationAccessDenied)));
      response = error(400, 'INSTITUTION_DOWN', 'raw', display: 'The bank is unavailable');
      await expectLater(
          client.getAccounts(token),
          throwsA(isA<PlaidException>().having(
              (e) => e.message, 'message', AppLocale.labels.integrationServiceError('The bank is unavailable'))));
      response = http.Response('', 500);
      await expectLater(
          client.getAccounts(token),
          throwsA(
              isA<PlaidException>().having((e) => e.message, 'message', AppLocale.labels.integrationHttpError('500'))));
    });

    test('removes an item', () async {
      final requests = <http.Request>[];
      final client = createClient((request) async {
        requests.add(request);
        return http.Response(jsonEncode({'request_id': 'r'}), 200);
      });
      await client.removeItem(token);
      expect(requests.single.url.path, '/item/remove');
      expect(jsonDecode(requests.single.body)['access_token'], token);
    });
  });

  group('PlaidImporter', () {
    test('imports posted transactions once and skips pending ones', () {
      final added = <String, InterfaceAppData>{};
      final importer = PlaidImporter(exists: added.containsKey, add: (item, uuid) => added[uuid] = item);
      final account = PlaidAccount.fromJson(accountJson);
      final transactions = [
        PlaidTransaction.fromJson(transaction('txn_1', 12.5)),
        PlaidTransaction.fromJson(transaction('txn_2', -2500)),
        PlaidTransaction.fromJson(transaction('txn_3', 5, pending: true)),
      ];
      final result = importer.run(source: account, transactions: transactions, account: 'A', category: 'C');
      expect(result, (added: 2, skipped: 0, pending: 1));
      final bill = added[PlaidImporter.uuidOf('acc_1', 'txn_1')] as BillAppData;
      expect(bill.details, 12.5);
      expect(bill.title, 'Item txn_1');
      expect(bill.currency?.code, 'USD');
      expect(bill.createdAt, DateTime(2026, 11, 20));
      expect(added[PlaidImporter.uuidOf('acc_1', 'txn_2')], isA<InvoiceAppData>());

      final repeated = importer.run(source: account, transactions: transactions, account: 'A', category: 'C');
      expect(repeated, (added: 0, skipped: 2, pending: 1));
    });
  });

  group('PlaidSettings', () {
    test('stores the configuration, the encrypted secret and items', () async {
      final settings = PlaidSettings(clientId: 'client_1', environment: PlaidEnvironment.production)
        ..countryCodes = 'us, ca;gb'
        ..linkToken = 'link-1'
        ..links['acc_1'] = 'uuid'
        ..imported['acc_1'] = DateTime(2026, 11, 20);
      await settings.save();
      final loaded = PlaidSettings.load();
      expect(loaded.clientId, 'client_1');
      expect(loaded.environment, PlaidEnvironment.production);
      expect(loaded.countries, ['US', 'CA', 'GB']);
      expect(loaded.userId, settings.userId);
      expect(loaded.linkToken, 'link-1');
      expect(loaded.linkItem, isNull);
      expect(loaded.links, {'acc_1': 'uuid'});
      expect(loaded.imported, {'acc_1': DateTime(2026, 11, 20)});

      await PlaidSettings.saveSecret('secret_1');
      expect(AppPreferences.get(AppPreferences.prefPlaidSecret), isNot(contains('secret_1')));
      expect(PlaidSettings.loadSecret(), 'secret_1');
      await PlaidSettings.clearSecret();
      expect(PlaidSettings.loadSecret(), isNull);

      const item = PlaidItem(id: 'item_1', accessToken: token, institution: 'Bank');
      await PlaidSettings.saveItems([item]);
      expect(AppPreferences.get(AppPreferences.prefPlaidItems), isNot(contains(token)));
      expect(PlaidSettings.loadItems().single.toJson(), item.toJson());
      await PlaidSettings.saveItems([]);
      expect(PlaidSettings.loadItems(), isEmpty);
    });

    test('recognizes the Hosted Link callback', () {
      expect(DeepLinkHandler.isPlaidCallback(Uri.parse(PlaidSettings.callbackUrl)), isTrue);
      expect(DeepLinkHandler.isPlaidCallback(Uri.parse('fingrom://integration/teller')), isFalse);
    });

    test('replaces a bank login connected again', () {
      const first = PlaidItem(id: 'item_1', accessToken: 'a');
      const second = PlaidItem(id: 'item_2', accessToken: 'b');
      const again = PlaidItem(id: 'item_1', accessToken: 'c', institution: 'Bank');
      final result = PlaidSettings.merge([first, second], again);
      expect(result.map((e) => e.id), ['item_2', 'item_1']);
      expect(result.last.accessToken, 'c');
    });
  });
}
