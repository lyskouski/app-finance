// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app_finance/_classes/integration/mcp/mcp_protocol.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_settings.dart';
import 'package:flutter/foundation.dart';

// MCP "Streamable HTTP" transport, answering every request with a single JSON response (no SSE streams).
// Bound to the loopback interface only, guarded by a bearer token and by Host/Origin checks
// against DNS rebinding.
class McpServer {
  static const maxBodySize = 1024 * 1024;
  static const _localHosts = {'127.0.0.1', 'localhost', '::1', '[::1]'};

  static bool get isSupported => !kIsWeb && (Platform.isLinux || Platform.isMacOS || Platform.isWindows);

  final McpProtocol protocol;
  final String token;
  final int port;
  HttpServer? _server;

  McpServer({required this.protocol, required this.token, this.port = McpSettings.defaultPort});

  bool get isRunning => _server != null;

  int? get boundPort => _server?.port;

  Future<void> start() async {
    if (_server != null) {
      return;
    }
    final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    server.listen((request) => handle(request).catchError((_) => _close(request, HttpStatus.internalServerError)));
    _server = server;
  }

  Future<void> stop() async {
    final server = _server;
    _server = null;
    await server?.close(force: true);
  }

  static bool _isLocal(String? host) => host != null && _localHosts.contains(host.toLowerCase());

  static bool isAllowedOrigin(String? origin) {
    if (origin == null) {
      return true;
    }
    return _isLocal(Uri.tryParse(origin)?.host);
  }

  static bool isAuthorized(String? header, String token) {
    const prefix = 'Bearer ';
    if (header == null || !header.startsWith(prefix)) {
      return false;
    }
    final given = utf8.encode(header.substring(prefix.length).trim());
    final expected = utf8.encode(token);
    int diff = given.length ^ expected.length;
    for (int i = 0; i < expected.length; i++) {
      diff |= expected[i] ^ (i < given.length ? given[i] : 0);
    }
    return diff == 0;
  }

  Future<void> handle(HttpRequest request) async {
    if (request.uri.path != McpSettings.path) {
      return _close(request, HttpStatus.notFound);
    }
    if (!_isLocal(request.headers.host) || !isAllowedOrigin(request.headers.value('origin'))) {
      return _close(request, HttpStatus.forbidden);
    }
    if (!isAuthorized(request.headers.value(HttpHeaders.authorizationHeader), token)) {
      request.response.headers.set(HttpHeaders.wwwAuthenticateHeader, 'Bearer');
      return _close(request, HttpStatus.unauthorized);
    }
    if (request.method != 'POST') {
      // No server-initiated stream (GET) and no sessions to terminate (DELETE)
      request.response.headers.set(HttpHeaders.allowHeader, 'POST');
      return _close(request, HttpStatus.methodNotAllowed);
    }
    if (request.contentLength > maxBodySize) {
      return _close(request, HttpStatus.requestEntityTooLarge);
    }
    final bytes = <int>[];
    await for (final chunk in request) {
      bytes.addAll(chunk);
      if (bytes.length > maxBodySize) {
        return _close(request, HttpStatus.requestEntityTooLarge);
      }
    }
    final answer = protocol.handleRaw(utf8.decode(bytes, allowMalformed: true));
    if (answer == null) {
      return _close(request, HttpStatus.accepted);
    }
    request.response
      ..statusCode = HttpStatus.ok
      ..headers.contentType = ContentType.json
      ..write(answer);
    await request.response.close();
  }

  static Future<void> _close(HttpRequest request, int status) async {
    request.response.statusCode = status;
    await request.response.close();
  }
}
