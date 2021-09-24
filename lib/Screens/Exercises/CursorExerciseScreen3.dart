import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/ClipboardCheckingInput.dart';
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
  final int taskCount = 4;
  List<int> finishedTasks = [];

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_CURSOR_EXERCISE_SCREEN_3);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  void initState() {
    ClipboardData data = ClipboardData(text: '');
    Clipboard.setData(data);
    super.initState();
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_CURSOR_EXERCISE_SCREEN_3));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise11Heading3 + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise11p3step1_1_Intro),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                ClipboardCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p3step1_1_initialValue,
                  desiredSelection: T(ctx).exercise11p3step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(0),
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step1_1_Instruction2,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise11p3step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(1),
                  isFinished: isFinished(1),
                  caseSensitive: false,
                ),
                HorizontalDivider(height: 40),
                Divider(height: 20, thickness: 3, color: Colors.black),
                HorizontalDivider(height: 40),

                /// ===================
                MarkdownBody(
                  data: T(ctx).exercise11p3step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                HorizontalDivider(height: 20),
                ClipboardCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p3step2_1_initialValue,
                  desiredSelection: T(ctx).exercise11p3step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(2),
                ),
                HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step2_1_Instruction2,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise11p3step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(3),
                  isFinished: isFinished(3),
                  caseSensitive: false,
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
