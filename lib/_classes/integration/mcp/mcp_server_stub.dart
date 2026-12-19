// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/integration/mcp/mcp_protocol.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_settings.dart';

class McpServer {
  static bool get isSupported => false;

  final McpProtocol protocol;
  final String token;
  final int port;

  McpServer({required this.protocol, required this.token, this.port = McpSettings.defaultPort});

  bool get isRunning => false;

  int? get boundPort => null;

  Future<void> start() async => throw UnsupportedError('MCP server is not available on this platform');

  Future<void> stop() async {}
}
