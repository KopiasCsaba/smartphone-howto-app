import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:learn_android/Components/SelectionCheckingInput.dart';
import 'package:provider/provider.dart';

class CursorExerciseScreen2 extends StatefulWidget {
  @override
  _CursorExerciseScreen2State createState() => _CursorExerciseScreen2State();
}

class _CursorExerciseScreen2State extends State<CursorExerciseScreen2> {
  List<int> finishedTasks = [];

  final int taskCount = 4;

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_CURSOR_EXERCISE_SCREEN_2);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_CURSOR_EXERCISE_SCREEN_2));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise11Heading2 + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise11p2step1_1_Intro),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step1_1_initialValue,
                  desiredSelection: T(ctx).exercise11p2step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(0),
                ),
                HorizontalDivider(height: 20),

                /// =============
                HorizontalDivider(height: 20),

                MarkdownBody(
                  data: T(ctx).exercise11p2step1_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step1_2_initialValue,
                  desiredSelection: T(ctx).exercise11p2step1_2_desiredSelection,
                  onDesiredInput: () => finishTask(1),
                ),
                HorizontalDivider(height: 20),

                /// =============
                InfoCard((Vocabulary v) => v.exercise11p2step2_1_Intro),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step2_1_initialValue,
                  desiredSelection: T(ctx).exercise11p2step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(2),
                ),
                HorizontalDivider(height: 20),

                /// =============
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step2_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step2_2_initialValue,
                  desiredSelection: T(ctx).exercise11p2step2_2_desiredSelection,
                  onDesiredInput: () => finishTask(3),
                ),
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
