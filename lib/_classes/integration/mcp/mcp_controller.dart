// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/integration/mcp/mcp_protocol.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_server_stub.dart'
    if (dart.library.io) 'package:app_finance/_classes/integration/mcp/mcp_server_io.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_settings.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_source.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_tools.dart';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';

typedef McpState = ({bool isRunning, String? error});

class McpController {
  static bool get isSupported => McpServer.isSupported;

  static final state = ValueNotifier<McpState>((isRunning: false, error: null));

  static McpServer? _server;

  static Future<void> restore(McpSource Function() source) async {
    if (isSupported && McpSettings.load().isEnabled) {
      await start(source());
    }
  }

  static Future<void> start(McpSource source) async {
    await stop();
    final settings = McpSettings.load();
    String version = '1.0.0';
    try {
      version = (await PackageInfo.fromPlatform()).version;
    } catch (_) {
      // Default version
    }
    final server = McpServer(
      protocol: McpProtocol(McpTools(source, canWrite: () => McpSettings.load().allowWrite), version: version),
      token: await McpSettings.loadToken(),
      port: settings.port,
    );
    try {
      await server.start();
      _server = server;
      state.value = (isRunning: true, error: null);
    } catch (e) {
      state.value = (isRunning: false, error: e.toString());
    }
  }

  static Future<void> stop() async {
    final server = _server;
    _server = null;
    await server?.stop();
    state.value = (isRunning: false, error: null);
  }
}
