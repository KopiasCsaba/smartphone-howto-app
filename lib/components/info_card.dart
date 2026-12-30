import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../app/i10n/vocabulary.dart';
import 'common.dart';

class InfoCard extends StatelessWidget {
  final TranslationKey content;

  const InfoCard(this.content, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      // Warm beige in light mode; a dark warm tone in dark mode, where the text is light.
      color: Theme.of(context).brightness == Brightness.dark ? const Color(0xFF3A2A17) : const Color(0xFFF9EAD2),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: RichText(
              text: TextSpan(children: [
                WidgetSpan(
                    child: MarkdownBody(
                  data: T(context).key(content).trim(),
                  styleSheet: MarkdownStyleSheet(textScaler: markdownTextScaler(context, 1.4)),
                )),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
