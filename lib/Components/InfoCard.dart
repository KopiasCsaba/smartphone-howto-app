import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class InfoCard extends StatelessWidget {
  final TranslationKey content;

  InfoCard(this.content);

  @override
  Widget build(BuildContext ctx) {
    return Card(
      color: Colors.blue[100],
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(T(ctx).key(content), style: Theme.of(ctx).textTheme.bodyText1),
          ),
        ],
      ),
    );
  }
}
