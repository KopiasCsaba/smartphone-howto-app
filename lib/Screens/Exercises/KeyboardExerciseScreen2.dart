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

class KeyboardExerciseScreen2 extends StatefulWidget {
  @override
  _KeyboardExerciseScreen2State createState() => _KeyboardExerciseScreen2State();
}

class _KeyboardExerciseScreen2State extends State<KeyboardExerciseScreen2> {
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

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise10p2Title + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise10p2step1_1_Intro),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p2step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName + "EZAZ",
                  desiredInput: T(ctx).exercise10p2step1_1_desiredText,
                  onDesiredInput: () => finishTask(0),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p2step1_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step1_2_desiredText,
                  onDesiredInput: () => finishTask(1),
                  caseSensitive: false,
                ),

                /// ====================
                HorizontalDivider(height: 40),
                InfoCard((Vocabulary v) => v.exercise10p2step2_1_Intro),
                HorizontalDivider(height: 10),
                MarkdownBody(
                  data: T(ctx).exercise10p2step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step2_1_desiredText,
                  initialValue: T(ctx).exercise10p2step2_1_baseText,
                  onDesiredInput: () => finishTask(2),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),

                /// ====================
                HorizontalDivider(height: 40),
                InfoCard((Vocabulary v) => v.exercise10p2step3_1_Intro),
                HorizontalDivider(height: 10),
                MarkdownBody(
                  data: T(ctx).exercise10p2step3_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step3_1_desiredText,
                  onDesiredInput: () => finishTask(3),
                  isFinished: isFinished(3),
                  caseSensitive: false,
                ),
                Align(alignment: Alignment.centerRight, child: OutlinedButton(onPressed: () => finishTask(3), child: Text(T(ctx).exercise10p2Step3_notAvailable))),

                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p2step3_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step3_2_desiredText,
                  onDesiredInput: () => finishTask(4),
                  caseSensitive: false,
                  isFinished: isFinished(4),
                ),

                Align(alignment: Alignment.centerRight, child: OutlinedButton(onPressed: () => finishTask(4), child: Text(T(ctx).exercise10p2Step3_notAvailable))),

                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p2step3_3_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step3_3_desiredText,
                  onDesiredInput: () => finishTask(7),
                  isFinished: isFinished(7),
                  caseSensitive: false,
                ),

                Align(alignment: Alignment.centerRight, child: OutlinedButton(onPressed: () => finishTask(7), child: Text(T(ctx).exercise10p2Step3_notAvailable))),

                /// ====================
                HorizontalDivider(height: 40),
                InfoCard((Vocabulary v) => v.exercise10p2step4_1_Intro),
                HorizontalDivider(height: 10),
                MarkdownBody(
                  data: T(ctx).exercise10p2step4_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step4_1_desiredText,
                  onDesiredInput: () => finishTask(5),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p2step4_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p2step4_2_desiredText,
                  onDesiredInput: () => finishTask(6),
                  caseSensitive: false,
                ),

                /// ====================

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
                  // child: Text(T(ctx).generalBack),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
