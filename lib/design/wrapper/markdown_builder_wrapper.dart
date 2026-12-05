// Copyright 2024 The terCAD team. All rights reserved.
// Use of this source code is governed by a CC BY-NC-ND 4.0 license that can be found in the LICENSE file.

import 'package:app_finance/_classes/herald/app_design.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class MarkdownBuilderWrapper extends StatelessWidget {
  final String url;
  final Widget Function(BuildContext, AsyncSnapshot<String>)? builder;
  final Function(String, String?, String)? onTapLink;

  const MarkdownBuilderWrapper({
    super.key,
    required this.url,
    this.builder,
    this.onTapLink,
  });

  static void openLink(String _, String? url, String __) {
    if (url != null && (url.contains('https://') || url.contains('mailto:'))) {
      launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: DefaultAssetBundle.of(context).loadString(url),
      builder: builder ??
          (BuildContext context, AsyncSnapshot<String> snapshot) {
            if (snapshot.hasData) {
              return Directionality(
                textDirection: AppDesign.getAlignment<TextDirection>(),
                child: Markdown(
                    data: (snapshot.data ?? '').replaceAll('../images', 'resource:assets/images'),
                    onTapLink: onTapLink ?? openLink),
              );
            }
            return Container();
          },
    );
  }
}
