// Copyright 2026 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'dart:convert';

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_controller.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_settings.dart';
import 'package:app_finance/_classes/integration/mcp/mcp_source.dart';
import 'package:app_finance/_classes/storage/app_data.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/design/wrapper/input_wrapper.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class McpWidget extends StatefulWidget {
  const McpWidget({super.key});

  @override
  McpWidgetState createState() => McpWidgetState();
}

class McpWidgetState extends State<McpWidget> {
  late McpSettings settings;
  final port = TextEditingController();
  String? token;
  bool isLoading = false;
  bool isTokenVisible = false;
  String? error;

  @override
  void initState() {
    super.initState();
    settings = McpSettings.load();
    port.text = settings.port.toString();
    McpSettings.loadToken().then((value) {
      if (mounted) {
        setState(() => token = value);
      }
    });
  }

  @override
  void dispose() {
    port.dispose();
    super.dispose();
  }

  static String claudeCodeCommand(String url, String token) =>
      'claude mcp add --transport http fingrom $url --header "Authorization: Bearer $token"';

  static String jsonConfig(String url, String token) => const JsonEncoder.withIndent('  ').convert({
        'mcpServers': {
          'fingrom': {
            'command': 'npx',
            'args': ['-y', 'mcp-remote', url, '--header', 'Authorization: Bearer $token'],
          },
        },
      });

  Future<void> _run(Future<void> Function() callback) async {
    setState(() {
      isLoading = true;
      error = null;
    });
    try {
      await callback();
    } on FormatException catch (e) {
      error = e.message;
    } catch (e) {
      error = e.toString();
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  McpSource get source => AppDataSource(Provider.of<AppData>(context, listen: false));

  Future<void> toggle(bool isEnabled) => _run(() async {
        final store = source;
        final value = int.tryParse(port.text.trim());
        if (!McpSettings.isValidPort(value)) {
          throw FormatException(AppLocale.labels.mcpPortInvalid);
        }
        settings = settings.copyWith(isEnabled: isEnabled, port: value);
        await settings.save();
        if (isEnabled) {
          await McpController.start(store);
        } else {
          await McpController.stop();
        }
      });

  Future<void> setWrite(bool allowWrite) => _run(() async {
        settings = settings.copyWith(allowWrite: allowWrite);
        await settings.save();
      });

  Future<void> resetToken() => _run(() async {
        final store = source;
        token = await McpSettings.resetToken();
        if (McpController.state.value.isRunning) {
          await McpController.start(store);
        }
      });

  void copy(String value) {
    Clipboard.setData(ClipboardData(text: value));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocale.labels.copiedToClipboard)));
  }

  Widget buildValue(BuildContext context, String title, String value, {Widget? trailing, Key? key}) {
    final textTheme = context.textTheme;
    return ListTile(
      key: key,
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: textTheme.bodyMedium),
      subtitle: Text(value, style: textTheme.bodyLarge),
      trailing: Row(mainAxisSize: MainAxisSize.min, children: [
        if (trailing != null) trailing,
        IconButton(
          icon: const Icon(Icons.copy),
          tooltip: AppLocale.labels.copiedToClipboard,
          onPressed: () => copy(value),
        ),
      ]),
    );
  }

  Widget buildConnection(BuildContext context, String token) {
    final url = settings.url;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        buildValue(context, AppLocale.labels.mcpUrl, url, key: const ValueKey('mcp_url')),
        buildValue(
          context,
          AppLocale.labels.mcpToken,
          isTokenVisible ? token : '•' * 16,
          key: const ValueKey('mcp_token'),
          trailing: IconButton(
            icon: Icon(isTokenVisible ? Icons.visibility_off : Icons.visibility),
            onPressed: () => setState(() => isTokenVisible = !isTokenVisible),
          ),
        ),
        ThemeHelper.hIndent,
        Wrap(
          spacing: ThemeHelper.getIndent(),
          runSpacing: ThemeHelper.getIndent(),
          children: [
            OutlinedButton.icon(
              key: const ValueKey('mcp_copy_command'),
              icon: const Icon(Icons.terminal),
              label: Text(AppLocale.labels.mcpCopyCommand),
              onPressed: () => copy(claudeCodeCommand(url, token)),
            ),
            OutlinedButton.icon(
              key: const ValueKey('mcp_copy_config'),
              icon: const Icon(Icons.data_object),
              label: Text(AppLocale.labels.mcpCopyConfig),
              onPressed: () => copy(jsonConfig(url, token)),
            ),
            TextButton.icon(
              key: const ValueKey('mcp_reset_token'),
              icon: const Icon(Icons.key),
              label: Text(AppLocale.labels.mcpResetToken),
              onPressed: isLoading ? null : resetToken,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    return ValueListenableBuilder<McpState>(
      valueListenable: McpController.state,
      builder: (context, state, _) {
        final failure = error ?? state.error;
        return Column(
          crossAxisAlignment: AppDesign.getAlignment(),
          children: [
            Text(AppLocale.labels.mcpDescription, style: textTheme.bodyMedium),
            ThemeHelper.hIndent,
            Text(AppLocale.labels.mcpPrivacy, style: textTheme.bodyMedium?.copyWith(color: colorScheme.primary)),
            ThemeHelper.hIndent2x,
            InputWrapper.text(
              title: AppLocale.labels.mcpPort,
              controller: port,
              isDisabled: state.isRunning || isLoading,
              inputType: TextInputType.number,
              formatter: [FilteringTextInputFormatter.digitsOnly],
            ),
            SwitchListTile(
              key: const ValueKey('mcp_enable'),
              contentPadding: EdgeInsets.zero,
              title: Text(AppLocale.labels.mcpEnable),
              value: state.isRunning,
              onChanged: isLoading ? null : toggle,
            ),
            SwitchListTile(
              key: const ValueKey('mcp_write'),
              contentPadding: EdgeInsets.zero,
              title: Text(AppLocale.labels.mcpWrite),
              subtitle: Text(AppLocale.labels.mcpWriteHint),
              value: settings.allowWrite,
              onChanged: isLoading ? null : setWrite,
            ),
            if (failure != null) ...[
              Text(failure, style: textTheme.bodyLarge?.copyWith(color: colorScheme.error)),
              ThemeHelper.hIndent,
            ],
            if (state.isRunning && token != null) buildConnection(context, token!),
          ],
        );
      },
    );
  }
}
