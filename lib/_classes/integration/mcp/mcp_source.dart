// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/structure/currency/exchange.dart';
import 'package:app_finance/_classes/structure/interface_app_data.dart';
import 'package:flutter_currency_picker/flutter_currency_picker.dart';

abstract class McpSource {
  bool get isLoading;

  Currency? get defaultCurrency;

  List<dynamic> getList(AppDataType type);

  dynamic getByUuid(String uuid);

  double getTotal(AppDataType type);

  dynamic add(InterfaceAppData value);
}

class AppDataSource implements McpSource {
  final AppData store;

  AppDataSource(this.store);

  @override
  bool get isLoading => store.isLoading;

  @override
  Currency? get defaultCurrency => Exchange.defaultCurrency;

  @override
  List<dynamic> getList(AppDataType type) => store.getList(type, false);

  @override
  dynamic getByUuid(String uuid) => store.getByUuid(uuid, false);

  @override
  double getTotal(AppDataType type) => store.getTotal(type);

  @override
  dynamic add(InterfaceAppData value) => store.add(value);
}
