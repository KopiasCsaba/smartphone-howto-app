import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:learn_android/Components/VerifiableFormField.dart';
import 'package:provider/provider.dart';

class CursorExerciseScreen3 extends StatefulWidget {
  @override
  _CursorExerciseScreen3State createState() => _CursorExerciseScreen3State();
}

class _CursorExerciseScreen3State extends State<CursorExerciseScreen3> {
  List<int> finishedTasks = [];

  final int taskCount = 8;

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2));
    return Text("Under construction");
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise10p2Title + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise10p2step1_1_Intro),
              HorizontalDivider(height: 20),
              MarkdownBody(
                data: T(ctx).exercise10p2step1_1_Instruction,
                styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
              ),
              HorizontalDivider(height: 20),
              VerifierFormField(
                label: T(ctx).exercise10_FieldName,
                desiredInput: T(ctx).exercise10p2step1_1_desiredText,
                onDesiredInput: () => finishTask(0),
                caseSensitive: false,
              ),
              HorizontalDivider(height: 20),
              RaisedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }
}
