// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/integration/mcp/mcp_tools.dart';

// JSON-RPC 2.0 messages of the Model Context Protocol (tools only), independent of the transport
class McpProtocol {
  static const serverName = 'fingrom';
  static const latestVersion = '2025-11-25';
  static const supportedVersions = [latestVersion, '2025-06-18', '2025-03-26', '2024-11-05'];

  static const parseError = -32700;
  static const invalidRequest = -32600;
  static const methodNotFound = -32601;
  static const invalidParams = -32602;
  static const internalError = -32603;

  static const instructions = 'Fingrom is a personal finance application. These tools read the user\'s '
      'accounts, budget categories, goals, exchange rates and transactions (expenses, income and transfers). '
      'Access is read-only. Start with `get_summary` for the default currency and today\'s date.';

  final McpTools tools;
  final String version;

  McpProtocol(this.tools, {this.version = '1.0.0'});

  // Response to a raw message, or null when nothing is to be sent back (notifications, responses)
  String? handleRaw(String body) {
    final Object? message;
    try {
      message = jsonDecode(body);
    } on FormatException catch (e) {
      return jsonEncode(_error(null, parseError, 'Parse error: ${e.message}'));
    }
    if (message is List) {
      // Batching was removed from the protocol since 2025-06-18
      return jsonEncode(_error(null, invalidRequest, 'Batch requests are not supported'));
    }
    if (message is! Map<String, dynamic>) {
      return jsonEncode(_error(null, invalidRequest, 'Invalid request'));
    }
    final response = handle(message);
    return response == null ? null : jsonEncode(response);
  }

  Map<String, dynamic>? handle(Map<String, dynamic> message) {
    final id = message['id'];
    final method = message['method'];
    if (message['jsonrpc'] != '2.0' || (method == null && id == null)) {
      return _error(id, invalidRequest, 'Invalid request');
    }
    // A notification or a response from the client: nothing to answer
    if (method == null || !message.containsKey('id')) {
      return null;
    }
    final params =
        message['params'] is Map<String, dynamic> ? message['params'] as Map<String, dynamic> : <String, dynamic>{};
    try {
      return switch (method) {
        'initialize' => _result(id, _initialize(params)),
        'ping' => _result(id, {}),
        'tools/list' => _result(id, {'tools': tools.tools.map(_describe).toList()}),
        'tools/call' => _callTool(id, params),
        _ => _error(id, methodNotFound, 'Method not found: $method'),
      };
    } catch (e) {
      return _error(id, internalError, e.toString());
    }
  }

  Map<String, dynamic> _initialize(Map<String, dynamic> params) {
    final requested = params['protocolVersion']?.toString();
    return {
      'protocolVersion': supportedVersions.contains(requested) ? requested : latestVersion,
      'capabilities': {
        'tools': {'listChanged': false},
      },
      'serverInfo': {'name': serverName, 'title': 'Fingrom', 'version': version},
      'instructions': instructions,
    };
  }

  static Map<String, dynamic> _describe(McpTool tool) => {
        'name': tool.name,
        'title': tool.title,
        'description': tool.description,
        'inputSchema': tool.inputSchema,
        'annotations': {
          'title': tool.title,
          'readOnlyHint': true,
          'destructiveHint': false,
          'idempotentHint': true,
          'openWorldHint': false,
        },
      };

  Map<String, dynamic> _callTool(dynamic id, Map<String, dynamic> params) {
    final tool = tools.find(params['name']?.toString() ?? '');
    if (tool == null) {
      return _error(id, invalidParams, 'Unknown tool: ${params['name']}');
    }
    if (tools.source.isLoading) {
      return _result(id, _toolError('Fingrom is still loading its data, try again in a moment'));
    }
    final args =
        params['arguments'] is Map<String, dynamic> ? params['arguments'] as Map<String, dynamic> : <String, dynamic>{};
    try {
      final value = tool.call(args);
      return _result(id, {
        'content': [
          {'type': 'text', 'text': jsonEncode(value)},
        ],
        'structuredContent': value,
        'isError': false,
      });
    } on McpToolException catch (e) {
      return _result(id, _toolError(e.message));
    }
  }

  static Map<String, dynamic> _toolError(String message) => {
        'content': [
          {'type': 'text', 'text': message},
        ],
        'isError': true,
      };

  static Map<String, dynamic> _result(dynamic id, Map<String, dynamic> result) => {
        'jsonrpc': '2.0',
        'id': id,
        'result': result,
      };

  static Map<String, dynamic> _error(dynamic id, int code, String message) => {
        'jsonrpc': '2.0',
        'id': id,
        'error': {'code': code, 'message': message},
      };
}
