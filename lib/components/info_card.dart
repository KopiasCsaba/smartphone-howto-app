import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';

import '../app/i10n/vocabulary.dart';

class InfoCard extends StatelessWidget {
  final TranslationKey content;

  const InfoCard(this.content, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Color.fromRGBO(249, 234, 210, 1),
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
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.4)),
                )),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
