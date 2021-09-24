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

class KeyboardExerciseScreen4 extends StatefulWidget {
  @override
  _KeyboardExerciseScreen4State createState() => _KeyboardExerciseScreen4State();
}

class _KeyboardExerciseScreen4State extends State<KeyboardExerciseScreen4> {
  List<int> finishedTasks = [];
  final int taskCount = 5;

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise10p4Title + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise10p4step1_1_Intro),
                HorizontalDivider(height: 10),
                Image.asset('assets/keyboard/pages/output_pages_${T(ctx).generalLanguageShort}.png'),
                HorizontalDivider(height: 20),
                InfoCard((Vocabulary v) => v.exercise10p4step1_1_Intro2),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step1_1_desiredText,
                  onDesiredInput: () => finishTask(0),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step1_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step1_2_desiredText,
                  onDesiredInput: () => finishTask(1),
                  caseSensitive: false,
                ),

                ///

                HorizontalDivider(height: 20),
                InfoCard((Vocabulary v) => v.exercise10p4step2_1_Intro2),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_1_desiredText,
                  onDesiredInput: () => finishTask(2),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_2_desiredText,
                  onDesiredInput: () => finishTask(3),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_3_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_3_desiredText,
                  onDesiredInput: () => finishTask(4),
                  caseSensitive: false,
                ),

                //
                //
                //
                HorizontalDivider(height: 20),
                ResultCard(
                  visible: finishedTasks.length > 0,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise10p2_Good(finishedTasks.length, taskCount),
                ),
                HorizontalDivider(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: Icon(Icons.arrow_back),
                  label: Text(T(ctx).generalBack),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
