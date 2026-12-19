// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:io';

import 'package:app_finance/_classes/integration/mcp/mcp_protocol.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_server_io.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_source.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_tools.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/structure/account_app_data.dart';
import 'package:app_finance/_classes/structure/bill_app_data.dart';
import 'package:app_finance/_classes/structure/budget_app_data.dart';
import 'package:app_finance/_classes/structure/invoice_app_data.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeSource implements McpSource {
  @override
  bool isLoading = false;

  final Map<AppDataType, List<dynamic>> data;

  FakeSource(this.data);

  @override
  Currency? get defaultCurrency => null;

  @override
  List<dynamic> getList(AppDataType type) => data[type] ?? [];

  @override
  dynamic getByUuid(String uuid) => data.values.expand((e) => e).where((e) => e.uuid == uuid).firstOrNull;

  @override
  double getTotal(AppDataType type) => type == AppDataType.accounts ? 1234.567 : 0.0;
}

FakeSource buildSource() => FakeSource({
      AppDataType.accounts: [
        AccountAppData(uuid: 'a1', title: 'Wallet', type: 'cash', details: 100.0),
        AccountAppData(uuid: 'a2', title: 'Bank', type: 'bank', details: 1134.567),
      ],
      AppDataType.budgets: [
        BudgetAppData(uuid: 'b1', title: 'Food', amountLimit: 300.0, amount: 120.0),
        BudgetAppData(uuid: 'b2', title: 'Rent', amountLimit: 0.0, amount: 500.0),
      ],
      AppDataType.bills: [
        BillAppData(
            uuid: 'x1', account: 'a1', category: 'b1', title: 'Coffee', details: 4.5, createdAt: DateTime(2026, 12, 1)),
        BillAppData(
            uuid: 'x2',
            account: 'a2',
            category: 'b1',
            title: 'Groceries',
            details: 60.0,
            createdAt: DateTime(2026, 12, 10, 18),
            tags: ['weekly'])
          ..exchangeCategory = 2.0,
        BillAppData(
            uuid: 'x3',
            account: 'a2',
            category: 'b2',
            title: 'Rent',
            details: 500.0,
            createdAt: DateTime(2026, 11, 30)),
      ],
      AppDataType.invoice: [
        InvoiceAppData(uuid: 'i1', title: 'Salary', account: 'a2', details: 2000.0, createdAt: DateTime(2026, 12, 5)),
        InvoiceAppData(
            uuid: 'i2',
            title: 'ATM',
            account: 'a1',
            accountFrom: 'a2',
            details: 50.0,
            createdAt: DateTime(2026, 12, 6)),
      ],
    });

void main() {
  group('McpTools', () {
    late McpTools tools;

    setUp(() => tools = McpTools(buildSource(), now: () => DateTime(2026, 12, 19)));

    List<String> uuids(Map<String, dynamic> result) =>
        (result['transactions'] as List).map((e) => e['uuid'] as String).toList();

    test('lists accounts with rounded balances', () {
      final result = tools.listAccounts()['accounts'] as List;
      expect(result.map((e) => e['title']), ['Wallet', 'Bank']);
      expect(result.last['balance'], 1134.57);
    });

    test('lists budgets with remaining amount, unlimited ones without', () {
      final result = tools.listBudgets()['budgets'] as List;
      expect(result.first['remaining'], 180.0);
      expect(result.last['limit'], isNull);
      expect(result.last.containsKey('remaining'), false);
    });

    test('lists all transactions, newest first', () {
      expect(uuids(tools.listTransactions({})), ['x2', 'i2', 'i1', 'x1', 'x3']);
    });

    test('filters transactions by kind', () {
      expect(uuids(tools.listTransactions({'kind': 'expense'})), ['x2', 'x1', 'x3']);
      expect(uuids(tools.listTransactions({'kind': 'income'})), ['i1']);
      expect(uuids(tools.listTransactions({'kind': 'transfer'})), ['i2']);
    });

    test('includes the whole last day of a period', () {
      expect(uuids(tools.listTransactions({'from': '2026-12-01', 'to': '2026-12-10'})), ['x2', 'i2', 'i1', 'x1']);
    });

    test('filters by account name, category, tag, and text', () {
      expect(uuids(tools.listTransactions({'account': 'wallet'})), ['i2', 'x1']);
      expect(uuids(tools.listTransactions({'category': 'b1'})), ['x2', 'x1']);
      expect(uuids(tools.listTransactions({'tag': '#Weekly'})), ['x2']);
      expect(uuids(tools.listTransactions({'search': 'sal'})), ['i1']);
    });

    test('limits the result and reports the number of matches', () {
      final result = tools.listTransactions({'limit': 2});
      expect(result['matched'], 5);
      expect(result['returned'], 2);
      expect(uuids(result), ['x2', 'i2']);
    });

    test('rejects unknown references and dates', () {
      expect(() => tools.listTransactions({'account': 'Nope'}), throwsA(isA<McpToolException>()));
      expect(() => tools.listTransactions({'from': 'yesterday'}), throwsA(isA<McpToolException>()));
      expect(() => tools.listTransactions({'kind': 'other'}), throwsA(isA<McpToolException>()));
    });

    test('groups spending of the current month by category currency', () {
      final result = tools.getSpendingByCategory({});
      expect(result['from'], '2026-12-01');
      final categories = result['categories'] as List;
      expect(categories, hasLength(1));
      expect(categories.first['title'], 'Food');
      expect(categories.first['spent'], 124.5);
      expect(categories.first['transactions'], 2);
    });

    test('summarizes totals', () {
      final result = tools.getSummary();
      expect(result['netWorth'], 1234.57);
      expect(result['today'], '2026-12-19');
      expect(result['count']['transactions'], 5);
    });
  });

  group('McpProtocol', () {
    late FakeSource source;
    late McpProtocol protocol;

    setUp(() {
      source = buildSource();
      protocol = McpProtocol(McpTools(source), version: '9.9.9');
    });

    Map<String, dynamic> call(String method, [Map<String, dynamic>? params]) => protocol.handle({
          'jsonrpc': '2.0',
          'id': 1,
          'method': method,
          if (params != null) 'params': params,
        })!;

    test('negotiates the protocol version', () {
      expect(call('initialize', {'protocolVersion': '2025-06-18'})['result']['protocolVersion'], '2025-06-18');
      expect(call('initialize', {'protocolVersion': '1999-01-01'})['result']['protocolVersion'],
          McpProtocol.latestVersion);
      final result = call('initialize')['result'];
      expect(result['serverInfo']['version'], '9.9.9');
      expect(result['capabilities'], contains('tools'));
    });

    test('does not answer notifications', () {
      expect(protocol.handle({'jsonrpc': '2.0', 'method': 'notifications/initialized'}), isNull);
    });

    test('lists read-only tools', () {
      final tools = call('tools/list')['result']['tools'] as List;
      expect(tools.map((e) => e['name']), contains('list_transactions'));
      expect(tools.every((e) => e['annotations']['readOnlyHint'] == true), true);
    });

    test('calls a tool with text and structured content', () {
      final result = call('tools/call', {'name': 'list_accounts'})['result'];
      expect(result['isError'], false);
      expect(jsonDecode(result['content'].first['text']), result['structuredContent']);
    });

    test('reports wrong arguments as a tool error', () {
      final result = call('tools/call', {
        'name': 'list_transactions',
        'arguments': {'account': 'Nope'},
      })['result'];
      expect(result['isError'], true);
    });

    test('reports loading as a tool error', () {
      source.isLoading = true;
      expect(call('tools/call', {'name': 'list_accounts'})['result']['isError'], true);
    });

    test('rejects unknown methods and tools', () {
      expect(call('resources/list')['error']['code'], McpProtocol.methodNotFound);
      expect(call('tools/call', {'name': 'delete_all'})['error']['code'], McpProtocol.invalidParams);
    });

    test('rejects malformed and batch messages', () {
      expect(jsonDecode(protocol.handleRaw('{')!)['error']['code'], McpProtocol.parseError);
      expect(jsonDecode(protocol.handleRaw('[]')!)['error']['code'], McpProtocol.invalidRequest);
      expect(
          jsonDecode(protocol.handleRaw('{"id": 1, "method": "ping"}')!)['error']['code'], McpProtocol.invalidRequest);
    });
  });

  group('McpServer', () {
    const token = 'secret-token';
    late McpServer server;
    late HttpClient client;

    setUp(() async {
      server = McpServer(protocol: McpProtocol(McpTools(buildSource())), token: token, port: 0);
      await server.start();
      client = HttpClient();
    });

    tearDown(() async {
      client.close(force: true);
      await server.stop();
    });

    Future<({int status, String body})> send(
      String method, {
      String path = '/mcp',
      Object? body,
      String? auth = 'Bearer $token',
      Map<String, String> headers = const {},
    }) async {
      final request = await client.openUrl(method, Uri.parse('http://127.0.0.1:${server.boundPort}$path'));
      if (auth != null) {
        request.headers.set(HttpHeaders.authorizationHeader, auth);
      }
      headers.forEach(request.headers.set);
      if (body != null) {
        request.headers.contentType = ContentType.json;
        request.write(jsonEncode(body));
      }
      final response = await request.close();
      return (status: response.statusCode, body: await response.transform(utf8.decoder).join());
    }

    const ping = {'jsonrpc': '2.0', 'id': 7, 'method': 'ping'};

    test('answers an authorized request', () async {
      final result = await send('POST', body: ping);
      expect(result.status, HttpStatus.ok);
      expect(jsonDecode(result.body)['id'], 7);
    });

    test('accepts notifications without a body', () async {
      final result = await send('POST', body: {'jsonrpc': '2.0', 'method': 'notifications/initialized'});
      expect(result.status, HttpStatus.accepted);
    });

    test('requires the token', () async {
      expect((await send('POST', body: ping, auth: null)).status, HttpStatus.unauthorized);
      expect((await send('POST', body: ping, auth: 'Bearer wrong')).status, HttpStatus.unauthorized);
    });

    test('rejects foreign origins and hosts', () async {
      final origin = await send('POST', body: ping, headers: {'origin': 'https://evil.example'});
      expect(origin.status, HttpStatus.forbidden);
      final host = await send('POST', body: ping, headers: {'host': 'evil.example'});
      expect(host.status, HttpStatus.forbidden);
      final local = await send('POST', body: ping, headers: {'origin': 'http://localhost:6274'});
      expect(local.status, HttpStatus.ok);
    });

    test('serves only POST on the MCP path', () async {
      expect((await send('GET')).status, HttpStatus.methodNotAllowed);
      expect((await send('POST', path: '/other', body: ping)).status, HttpStatus.notFound);
    });
  });

  test('compares tokens', () {
    expect(McpServer.isAuthorized('Bearer abc', 'abc'), true);
    expect(McpServer.isAuthorized('Bearer abcd', 'abc'), false);
    expect(McpServer.isAuthorized('Bearer ab', 'abc'), false);
    expect(McpServer.isAuthorized('abc', 'abc'), false);
  });
}
