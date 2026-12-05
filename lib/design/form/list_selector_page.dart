// Copyright 2023 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:app_finance/_classes/herald/app_locale.dart';
import 'package:app_finance/_configs/design_type.dart';
import 'package:app_finance/design/form/list_selector_item.dart';
import 'package:app_finance/_configs/theme_helper.dart';
import 'package:app_finance/_ext/build_context_ext.dart';
import 'package:app_finance/_ext/color_ext.dart';
import 'package:app_finance/design/form/simple_input.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_grid_layout/flutter_grid_layout.dart';
import 'package:provider/provider.dart';

typedef FntSelectorCallback = Widget Function(
  List<ListSelectorItem> options,
  NavigatorState nav,
);

class ListSelectorPage<T extends Object?> extends StatefulWidget {
  final T? result;
  final List<ListSelectorItem> options;
  final String tooltip;
  final FntSelectorCallback? itemBuilder;
  final void Function(T?)? onTap;

  const ListSelectorPage({
    super.key,
    required this.options,
    required this.tooltip,
    this.result,
    this.itemBuilder,
    this.onTap,
  });

  @override
  State<StatefulWidget> createState() => ListSelectorPageState<T>();
}

class ListSelectorPageState<T extends Object?> extends State<ListSelectorPage<T>> {
  final controller = TextEditingController();
  final focus = FocusNode();
  Animation<double>? _animation;
  late NavigatorState nav;
  dynamic result;
  List<ListSelectorItem> options = [];
  String value = '';

  @override
  void initState() {
    result = widget.result;
    options = widget.options;
    controller.addListener(() => controller.text.isEmpty && value.isEmpty ? () {} : setState(filter));
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _waitForTransition());
  }

  @override
  void dispose() {
    _animation?.removeStatusListener(_onTransition);
    controller.dispose();
    focus.dispose();
    super.dispose();
  }

  void _waitForTransition() {
    if (!mounted) {
      return;
    }
    _animation = ModalRoute.of(context)?.animation;
    if (_animation == null || _animation!.isCompleted) {
      _showKeyboard();
    } else {
      _animation!.addStatusListener(_onTransition);
    }
  }

  void _onTransition(AnimationStatus status) {
    if (status.isCompleted) {
      _animation?.removeStatusListener(_onTransition);
      _showKeyboard();
    }
  }

  void _showKeyboard() {
    if (!mounted) {
      return;
    }
    if (focus.hasFocus) {
      SystemChannels.textInput.invokeMethod('TextInput.show');
    } else {
      focus.requestFocus();
    }
  }

  void filter() {
    value = controller.text;
    options = widget.options.where((e) => e.match(value)).toList();
  }

  void onTap(T? item) {
    if (widget.onTap != null) {
      widget.onTap!(item);
    } else {
      nav.pop<T>(item);
    }
  }

  Widget itemBuilder(List<ListSelectorItem> options) =>
      widget.itemBuilder?.call(options, nav) ??
      ListView.builder(
        itemCount: options.length,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            tileColor: index % 2 == 0 ? context.colorScheme.primary.withValues(alpha: 0.05) : null,
            hoverColor: context.colorScheme.primary.withValues(alpha: 0.15),
            title: options[index].suggest(context),
            onTap: () => onTap(options[index] as T),
          );
        },
      );

  @override
  Widget build(BuildContext context) {
    final design = Provider.of<AppDesign>(context, listen: false);
    if (design.value == AppDesignType.germany) {
      options.sort((a, b) => a.name.compareTo(b.name));
    }
    final indent = ThemeHelper.getIndent();
    nav = Navigator.of(context);
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(backgroundColor: context.colorScheme.primary, toolbarHeight: 0),
        body: Column(
          crossAxisAlignment: AppDesign.getAlignment(),
          mainAxisAlignment: AppDesign.getAlignment<MainAxisAlignment>(),
          children: [
            Container(
              padding: EdgeInsets.all(ThemeHelper.getIndent()),
              width: double.infinity,
              decoration: BoxDecoration(
                color: context.colorScheme.surface,
                boxShadow: [
                  BoxShadow(
                    color: context.colorScheme.onSurface.withValues(alpha: 0.1),
                    offset: const Offset(0, 1),
                    blurRadius: 3,
                    spreadRadius: 1,
                  ),
                  BoxShadow(
                    color: context.colorScheme.surface,
                    offset: const Offset(0, 3),
                    blurRadius: 0,
                    spreadRadius: 0,
                  ),
                ],
                border: Border(bottom: BorderSide(width: 4, color: context.colorScheme.surface.withValues(alpha: 0.2))),
              ),
              child: Container(
                decoration: BoxDecoration(
                  color: context.colorScheme.surface,
                  border: Border.all(color: context.colorScheme.onSurface.withValues(alpha: 0.1)),
                  borderRadius: BorderRadius.all(Radius.circular(indent / 2)),
                ),
                height: ThemeHelper.barHeight + indent,
                width: double.infinity,
                padding: EdgeInsets.all(indent / 2),
                child: GridContainer(
                  alignment: AppDesign.getAlignment<MainAxisAlignment>(),
                  rows: [null, ThemeHelper.barHeight / 2, ThemeHelper.barHeight / 2, ThemeHelper.barHeight, indent],
                  // ignore: prefer_const_literals_to_create_immutables
                  columns: [ThemeHelper.barHeight],
                  children: [
                    GridItem(
                      start: const Size(0, 0),
                      end: const Size(2, 1),
                      child: SimpleInput(
                        controller: controller,
                        focusNode: focus,
                        tooltip: widget.tooltip,
                        withLabel: true,
                        forceFocus: true,
                        onFieldSubmitted: (String value) =>
                            onTap(widget.options.where((e) => e.match(value)).firstOrNull as T?),
                      ),
                    ),
                    GridItem(
                      start: const Size(1, 0),
                      end: const Size(3, 1),
                      child: IconButton(
                        tooltip: AppLocale.labels.clear,
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all<Color>(
                            context.colorScheme.surface.mesh(context.colorScheme.primary.withValues(alpha: 1), 0.1),
                          ),
                        ),
                        icon: const Icon(Icons.clear),
                        onPressed: () => onTap(null),
                      ),
                    ),
                    GridItem(
                      start: const Size(3, 0),
                      end: const Size(4, 1),
                      child: IconButton(
                        tooltip: AppLocale.labels.returnBack,
                        icon: const Icon(Icons.rotate_left_rounded),
                        onPressed: () => onTap(result as T?),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (result != null)
              ListTile(
                tileColor: context.colorScheme.primary.withValues(alpha: 0.15),
                hoverColor: context.colorScheme.primary.withValues(alpha: 0.20),
                title: widget.options.where((e) => e.equal(result)).firstOrNull?.build(context) ?? ThemeHelper.emptyBox,
                onTap: () => onTap(result as T?),
              ),
            Expanded(child: Padding(padding: EdgeInsets.all(indent), child: itemBuilder(options))),
          ],
        ),
      ),
    );
  }
}
