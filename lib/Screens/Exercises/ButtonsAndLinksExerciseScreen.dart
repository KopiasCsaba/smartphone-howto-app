import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class ButtonsAndLinksExerciseScreen extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise8Heading)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [],
          ),
        ),
      ),
    );
  }
}
