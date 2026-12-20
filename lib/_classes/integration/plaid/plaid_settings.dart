// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/controller/deep_link/deep_link_handler.dart';
import 'package:app_finance/_classes/controller/encryption_handler.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_client.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:uuid/uuid.dart';

class PlaidItem {
  final String id;
  final String accessToken;
  final String institution;

  const PlaidItem({required this.id, required this.accessToken, this.institution = ''});

  Map<String, dynamic> toJson() => {'id': id, 'accessToken': accessToken, 'institution': institution};

  factory PlaidItem.fromJson(Map<String, dynamic> json) => PlaidItem(
        id: (json['id'] ?? '').toString(),
        accessToken: (json['accessToken'] ?? '').toString(),
        institution: (json['institution'] ?? '').toString(),
      );
}

class PlaidSettings {
  static const callbackUrl = '${DeepLinkHandler.scheme}://integration${DeepLinkHandler.plaidPath}';

  String clientId;
  PlaidEnvironment environment;
  // Comma separated ISO codes of the countries whose banks are offered by Link
  String countryCodes;
  // Stable pseudonymous id of the user required by Link
  String userId;
  // Link session opened in the browser; its result is collected on return
  String? linkToken;
  // Item repaired by the opened Link session (update mode)
  String? linkItem;
  // Plaid account id to the uuid of the application's account
  final Map<String, String> links;
  // Plaid account id to the last day transactions were imported for
  final Map<String, DateTime> imported;

  PlaidSettings({
    this.clientId = '',
    this.environment = PlaidEnvironment.sandbox,
    this.countryCodes = 'US',
    String? userId,
    this.linkToken,
    this.linkItem,
    Map<String, String>? links,
    Map<String, DateTime>? imported,
  })  : userId = userId ?? const Uuid().v4(),
        links = links ?? {},
        imported = imported ?? {};

  List<String> get countries => countryCodes
      .split(RegExp(r'[,;\s]+'))
      .map((e) => e.trim().toUpperCase())
      .where((e) => e.isNotEmpty)
      .toSet()
      .toList();

  Map<String, dynamic> toJson() => {
        'clientId': clientId,
        'environment': environment.name,
        'countryCodes': countryCodes,
        'userId': userId,
        if (linkToken != null) 'linkToken': linkToken,
        if (linkItem != null) 'linkItem': linkItem,
        'links': links,
        'imported': imported.map((key, value) => MapEntry(key, value.toIso8601String())),
      };

  factory PlaidSettings.fromJson(Map<String, dynamic> json) => PlaidSettings(
        clientId: json['clientId'] ?? '',
        environment: PlaidEnvironment.parse(json['environment']),
        countryCodes: json['countryCodes'] ?? 'US',
        userId: json['userId'],
        linkToken: json['linkToken'],
        linkItem: json['linkItem'],
        links: (json['links'] as Map<String, dynamic>? ?? {}).map((key, value) => MapEntry(key, value.toString())),
        imported: (json['imported'] as Map<String, dynamic>? ?? {}).map(
          (key, value) => MapEntry(key, DateTime.parse(value.toString())),
        ),
      );

  static PlaidSettings load() {
    final value = AppPreferences.get(AppPreferences.prefPlaid);
    if (value == null || value.isEmpty) {
      return PlaidSettings();
    }
    try {
      return PlaidSettings.fromJson(jsonDecode(value));
    } on FormatException {
      return PlaidSettings();
    }
  }

  Future<void> save() => AppPreferences.set(AppPreferences.prefPlaid, jsonEncode(toJson()));

  static String? _decrypt(String key) {
    final value = AppPreferences.get(key);
    if (value == null || value.isEmpty) {
      return null;
    }
    try {
      return EncryptionHandler.decrypt(value);
    } catch (_) {
      return null;
    }
  }

  static Future<void> _encrypt(String key, String value) => AppPreferences.set(key, EncryptionHandler.encrypt(value));

  static String? loadSecret() => _decrypt(AppPreferences.prefPlaidSecret);

  static Future<void> saveSecret(String secret) => _encrypt(AppPreferences.prefPlaidSecret, secret);

  static Future<void> clearSecret() => AppPreferences.clear(AppPreferences.prefPlaidSecret);

  static List<PlaidItem> loadItems() {
    final value = _decrypt(AppPreferences.prefPlaidItems);
    if (value == null) {
      return [];
    }
    try {
      return (jsonDecode(value) as List)
          .whereType<Map<String, dynamic>>()
          .map(PlaidItem.fromJson)
          .where((e) => e.accessToken.isNotEmpty)
          .toList();
    } catch (_) {
      return [];
    }
  }

  static Future<void> saveItems(List<PlaidItem> items) => items.isEmpty
      ? AppPreferences.clear(AppPreferences.prefPlaidItems)
      : _encrypt(AppPreferences.prefPlaidItems, jsonEncode(items.map((e) => e.toJson()).toList()));

  static List<PlaidItem> merge(List<PlaidItem> items, PlaidItem item) => [
        for (final e in items)
          if (e.accessToken != item.accessToken && (item.id.isEmpty || e.id != item.id)) e,
        item,
      ];
}
