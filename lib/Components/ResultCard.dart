import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class ResultCard extends StatelessWidget {
  final TranslationKey content;
  final bool success;
  final bool visible;

  ResultCard({this.content, this.success, this.visible});

  @override
  Widget build(BuildContext ctx) {
    if (!this.visible) {
      return Container();
    }
    return Card(
      color: success ? Colors.lightGreen[300] : Colors.blue[50],
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(T(ctx).key(content), style: Theme.of(ctx).textTheme.bodyText1),
          ),
        ],
      ),
    );
  }
}
