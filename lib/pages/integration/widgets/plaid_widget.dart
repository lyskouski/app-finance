// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/controller/deep_link/deep_link_handler.dart';
import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_client.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_importer.dart';
import 'package:app_finance/_classes/integration/plaid/plaid_settings.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_classes/storage/app_preferences.dart';
import 'package:app_finance/_classes/storage/transaction_log.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/button/full_sized_button_widget.dart';
import 'package:app_finance/design/form/list_selector_item.dart';
import 'package:app_finance/design/generic/loading_widget.dart';
import 'package:app_finance/design/wrapper/input_wrapper.dart';
import 'package:app_finance/pages/integration/widgets/enablebanking_widget.dart' show UrlLauncher;
import 'package:app_finance/pages/integration/widgets/integration_account_card.dart';
import 'package:http/http.dart' as http;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class PlaidBankAccount extends IntegrationTarget {
  final PlaidAccount account;
  final PlaidItem item;

  PlaidBankAccount(this.account, this.item, {super.appAccount, super.category, required super.from});

  String get title {
    final number = account.mask != null && account.mask!.isNotEmpty ? '…${account.mask}' : '';
    return [
      item.institution,
      [account.name, number].where((e) => e.isNotEmpty).join(' '),
    ].where((e) => e.isNotEmpty).join(' — ');
  }
}

class PlaidWidget extends StatefulWidget {
  final http.Client? httpClient;
  final UrlLauncher? launcher;

  const PlaidWidget({super.key, this.httpClient, this.launcher});

  @override
  PlaidWidgetState createState() => PlaidWidgetState();
}

class PlaidWidgetState extends State<PlaidWidget> {
  static const postingDelay = Duration(days: 10);

  // Languages of the Link interface (https://plaid.com/docs/api/link/#link-token-create-request-language)
  static const languages = {'da', 'de', 'en', 'es', 'et', 'fr', 'it', 'lt', 'lv', 'nl', 'no', 'pl', 'pt', 'ro', 'sv'};

  late final PlaidSettings settings;
  late final TextEditingController clientId;
  late final TextEditingController countryCodes;
  final secret = TextEditingController();
  List<PlaidItem> items = [];
  List<PlaidBankAccount> accounts = [];
  String? disconnected;
  bool isLoading = false;
  String? error;
  String? notice;

  @override
  void initState() {
    super.initState();
    settings = PlaidSettings.load();
    items = PlaidSettings.loadItems();
    clientId = TextEditingController(text: settings.clientId);
    countryCodes = TextEditingController(text: settings.countryCodes);
    DeepLinkHandler.plaidCallback.addListener(onLink);
    WidgetsBinding.instance.addPostFrameCallback((_) => onLink());
  }

  @override
  void dispose() {
    DeepLinkHandler.plaidCallback.removeListener(onLink);
    for (final controller in [clientId, countryCodes, secret]) {
      controller.dispose();
    }
    super.dispose();
  }

  static String get language {
    final code = AppLocale.code.split(RegExp('[_-]')).first;
    return languages.contains(code) ? code : 'en';
  }

  Future<void> _run(Future<void> Function(PlaidClient client) callback) async {
    setState(() {
      isLoading = true;
      error = null;
      notice = null;
    });
    PlaidClient? client;
    try {
      await saveSettings();
      final key = PlaidSettings.loadSecret();
      if (settings.clientId.isEmpty || key == null) {
        throw PlaidException(AppLocale.labels.plaidIncomplete);
      }
      client = PlaidClient(
        clientId: settings.clientId,
        secret: key,
        environment: settings.environment,
        client: widget.httpClient ?? http.Client(),
      );
      await callback(client);
    } on PlaidException catch (e) {
      error = e.message;
    } catch (e) {
      error = e.toString();
    } finally {
      if (widget.httpClient == null) {
        client?.close();
      }
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> saveSettings() async {
    final value = secret.text.trim();
    if (value.isNotEmpty) {
      await PlaidSettings.saveSecret(value);
      secret.clear();
    }
    settings
      ..clientId = clientId.text.trim()
      ..countryCodes = countryCodes.text.trim();
    await settings.save();
  }

  void onLink() {
    if (!mounted || DeepLinkHandler.plaidCallback.value == null) {
      return;
    }
    if (isLoading) {
      Future.delayed(const Duration(milliseconds: 300), onLink);
      return;
    }
    DeepLinkHandler.takePlaidCallback();
    connect();
  }

  Future<void> connectBank() => _run((client) async {
        if (settings.countries.isEmpty) {
          throw PlaidException(AppLocale.labels.plaidIncomplete);
        }
        final repair = disconnected != null ? items.where((e) => e.id == disconnected).firstOrNull : null;
        final link = await client.createLinkToken(
          userId: settings.userId,
          countryCodes: settings.countries,
          language: language,
          redirectUri: PlaidSettings.callbackUrl,
          accessToken: repair?.accessToken,
        );
        final page = link.hostedLinkUrl;
        if (link.linkToken.isEmpty || page == null) {
          throw PlaidException(AppLocale.labels.integrationUnexpectedResponse);
        }
        if (page.scheme != 'https') {
          throw PlaidException(AppLocale.labels.integrationHttpsRequired);
        }
        settings
          ..linkToken = link.linkToken
          ..linkItem = repair?.id;
        await settings.save();
        notice = AppLocale.labels.plaidLinkOpened;
        await (widget.launcher ?? (uri) => launchUrl(uri, mode: LaunchMode.externalApplication))(page);
      });

  Future<void> connect() => _run((client) async {
        final token = settings.linkToken;
        if (token != null) {
          await _collect(client, token);
        }
        if (items.isEmpty) {
          throw PlaidException(token != null ? AppLocale.labels.plaidLinkPending : AppLocale.labels.plaidNoItems);
        }
        await _loadAccounts(client);
      });

  Future<void> _collect(PlaidClient client, String token) async {
    final List<PlaidLinkResult> results;
    try {
      results = await client.getLinkResults(token);
    } on PlaidException catch (e) {
      if (e.code == 'INVALID_LINK_TOKEN') {
        await _closeLink();
        return;
      }
      rethrow;
    }
    final repaired = settings.linkItem;
    if (results.isEmpty && repaired == null) {
      return;
    }
    for (final result in results) {
      final exchanged = await client.exchangePublicToken(result.publicToken);
      items = PlaidSettings.merge(
        items,
        PlaidItem(id: exchanged.itemId, accessToken: exchanged.accessToken, institution: result.institution),
      );
    }
    await PlaidSettings.saveItems(items);
    if (disconnected == repaired) {
      disconnected = null;
    }
    await _closeLink();
  }

  Future<void> _closeLink() async {
    settings
      ..linkToken = null
      ..linkItem = null;
    await settings.save();
  }

  Future<void> _loadAccounts(PlaidClient client) async {
    final defaultBudget = AppPreferences.get(AppPreferences.prefBudget);
    final monthAgo = DateTime.now().subtract(const Duration(days: 30));
    final errors = <String>[];
    final result = <PlaidBankAccount>[];
    for (final item in items) {
      try {
        final list = await client.getAccounts(item.accessToken);
        for (final account in list) {
          result.add(PlaidBankAccount(
            account,
            item,
            appAccount: settings.links[account.id],
            category: defaultBudget,
            from: settings.imported[account.id] ?? monthAgo,
          ));
        }
      } on PlaidException catch (e) {
        if (e.isDisconnected) {
          disconnected = item.id;
        }
        final name = item.institution.isNotEmpty ? '${item.institution}: ' : '';
        errors.add('$name${e.message}');
      }
    }
    accounts = result;
    if (errors.isNotEmpty) {
      error = errors.join('\n');
    } else if (accounts.isEmpty) {
      notice = AppLocale.labels.integrationNoAccounts;
    }
  }

  Future<void> disconnect() async => setState(() => accounts = []);

  Future<void> forget() => _run((client) async {
        final current = items;
        items = [];
        accounts = [];
        disconnected = null;
        await PlaidSettings.saveItems(items);
        await _closeLink();
        for (final item in current) {
          try {
            await client.removeItem(item.accessToken);
          } on PlaidException {
            // Already removed or disconnected: nothing else to do
          }
        }
      });

  Future<void> importTransactions(PlaidBankAccount target) => _run((client) async {
        if (target.appAccount == null || target.category == null) {
          throw PlaidException(AppLocale.labels.integrationSelectTarget);
        }
        final state = Provider.of<AppData>(context, listen: false);
        final id = target.account.id;
        final last = settings.imported[id];
        final from = last != null && !target.from.isAfter(last) ? target.from.subtract(postingDelay) : target.from;
        final List<PlaidTransaction> transactions;
        try {
          transactions = await client.getTransactions(target.item.accessToken, id, from: from);
        } on PlaidException catch (e) {
          if (e.isDisconnected) {
            disconnected = target.item.id;
          }
          rethrow;
        }
        final importer = PlaidImporter(
          exists: (uuid) => state.getByUuid(uuid) != null,
          add: (value, uuid) => TransactionLog.save(state.add(value, uuid)),
        );
        final summary = importer.run(
          source: target.account,
          transactions: transactions,
          account: target.appAccount!,
          category: target.category!,
          prediction: state.prediction,
        );
        await state.restate();
        final today = DateTime.now();
        settings.links[id] = target.appAccount!;
        settings.imported[id] = DateTime(today.year, today.month, today.day);
        await settings.save();
        notice = AppLocale.labels.integrationImported(summary.added, summary.pending, summary.skipped);
      });

  Widget buildSettings(BuildContext context) {
    final stored = PlaidSettings.loadSecret() != null;
    return Column(
      crossAxisAlignment: AppDesign.getAlignment(),
      children: [
        Text(AppLocale.labels.plaidSteps, style: context.textTheme.bodyMedium),
        ThemeHelper.hIndent2x,
        InputWrapper.text(
          title: AppLocale.labels.plaidClientId,
          tooltip: AppLocale.labels.plaidClientIdTooltip,
          controller: clientId,
          isRequired: true,
        ),
        InputWrapper.text(
          title: AppLocale.labels.plaidSecret,
          tooltip: AppLocale.labels.plaidSecretTooltip,
          controller: secret,
          isRequired: !stored,
        ),
        InputWrapper.select(
          title: AppLocale.labels.plaidEnvironment,
          value: settings.environment.name,
          isRequired: true,
          options: <ListSelectorItem>[
            for (final env in PlaidEnvironment.values) ListSelectorItem(id: env.name, name: env.name),
          ],
          onChange: (value) => setState(() => settings.environment = PlaidEnvironment.parse(value)),
        ),
        InputWrapper.text(
          title: AppLocale.labels.plaidCountries,
          tooltip: AppLocale.labels.plaidCountriesTooltip,
          controller: countryCodes,
          isRequired: true,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            key: const ValueKey('plaid_connect_bank'),
            icon: const Icon(Icons.account_balance),
            onPressed: isLoading ? null : connectBank,
            label: Text(AppLocale.labels.plaidConnectBank),
          ),
        ),
      ],
    );
  }

  Widget buildAccount(BuildContext context, PlaidBankAccount item, AppData state) {
    final amount = item.account.balance;
    return IntegrationAccountCard(
      title: item.title,
      subtitle: amount != null ? '${AppLocale.labels.balance}: $amount ${item.account.currency}' : null,
      target: item,
      state: state,
      isDisabled: isLoading,
      onChanged: () => setState(() {}),
      onImport: () => importTransactions(item),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    return Consumer<AppData>(builder: (context, state, _) {
      return Column(
        crossAxisAlignment: AppDesign.getAlignment(),
        children: [
          Text(AppLocale.labels.plaidDescription, style: textTheme.bodyMedium),
          ThemeHelper.hIndent2x,
          if (accounts.isEmpty) buildSettings(context),
          ThemeHelper.hIndent2x,
          if (error != null) ...[
            Text(error!, style: textTheme.bodyLarge?.copyWith(color: colorScheme.error)),
            ThemeHelper.hIndent,
          ],
          if (notice != null) ...[
            Text(notice!, style: textTheme.bodyLarge),
            ThemeHelper.hIndent,
          ],
          if (isLoading)
            const Center(child: LoadingWidget(isLoading: true, size: Size(48, 48)))
          else ...[
            if (accounts.isNotEmpty)
              FullSizedButtonWidget(
                key: const ValueKey('plaid_disconnect'),
                icon: Icons.logout,
                onPressed: disconnect,
                title: AppLocale.labels.integrationDisconnect,
              )
            else
              FullSizedButtonWidget(
                key: const ValueKey('plaid_connect'),
                icon: Icons.login,
                onPressed: connect,
                title: AppLocale.labels.integrationConnect,
              ),
            if (accounts.isNotEmpty || disconnected != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  key: const ValueKey('plaid_add_bank'),
                  icon: const Icon(Icons.add_link),
                  onPressed: connectBank,
                  label: Text(AppLocale.labels.plaidConnectBank),
                ),
              ),
            if (items.isNotEmpty)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton.icon(
                  key: const ValueKey('plaid_forget'),
                  icon: const Icon(Icons.link_off),
                  onPressed: forget,
                  label: Text(AppLocale.labels.integrationForget),
                ),
              ),
          ],
          for (final item in accounts) buildAccount(context, item, state),
        ],
      );
    });
  }
}
