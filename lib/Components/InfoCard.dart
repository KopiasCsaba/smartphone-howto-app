import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class InfoCard extends StatelessWidget {
  final TranslationKey content;

  InfoCard(this.content);

  @override
  Widget build(BuildContext ctx) {
    return Card(
      color: Color.fromRGBO(231, 241, 255, 1),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            // child: Text(T(ctx).key(content), style: Theme.of(ctx).textTheme.bodyText1),
            child: RichText(
              text: TextSpan(children: [
                // WidgetSpan(child: Icon(Icons.info, size: 20)),
                // TextSpan(text: " "),
                // TextSpan(text: T(ctx).key(content).trim(), style: Theme.of(ctx).textTheme.bodyText1),
                WidgetSpan(
                    child: MarkdownBody(
                  data: T(ctx).key(content).trim(),
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                )),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
