// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';
import 'dart:math';

import 'package:app_finance/_classes/controller/encryption_handler.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';

class McpSettings {
  static const defaultPort = 47390;
  static const path = '/mcp';

  final bool isEnabled;
  final int port;
  final bool allowWrite;

  const McpSettings({this.isEnabled = false, this.port = defaultPort, this.allowWrite = false});

  String get url => 'http://127.0.0.1:$port$path';

  Map<String, dynamic> toJson() => {'enabled': isEnabled, 'port': port, 'write': allowWrite};

  factory McpSettings.fromJson(Map<String, dynamic> json) => McpSettings(
        isEnabled: json['enabled'] == true,
        port: json['port'] is int ? json['port'] : defaultPort,
        allowWrite: json['write'] == true,
      );

  McpSettings copyWith({bool? isEnabled, int? port, bool? allowWrite}) => McpSettings(
        isEnabled: isEnabled ?? this.isEnabled,
        port: port ?? this.port,
        allowWrite: allowWrite ?? this.allowWrite,
      );

  static McpSettings load() {
    final value = AppPreferences.get(AppPreferences.prefMcp);
    if (value == null || value.isEmpty) {
      return const McpSettings();
    }
    try {
      return McpSettings.fromJson(jsonDecode(value));
    } on FormatException {
      return const McpSettings();
    }
  }

  Future<void> save() => AppPreferences.set(AppPreferences.prefMcp, jsonEncode(toJson()));

  static bool isValidPort(int? port) => port != null && port >= 1024 && port <= 65535;

  static Future<String> loadToken() async {
    final value = AppPreferences.get(AppPreferences.prefMcpToken);
    if (value != null && value.isNotEmpty) {
      try {
        return EncryptionHandler.decrypt(value);
      } catch (_) {
        // Regenerated below
      }
    }
    return resetToken();
  }

  static Future<String> resetToken() async {
    final random = Random.secure();
    final token = base64UrlEncode(List<int>.generate(32, (_) => random.nextInt(256))).replaceAll('=', '');
    await AppPreferences.set(AppPreferences.prefMcpToken, EncryptionHandler.encrypt(token));
    return token;
  }
}
