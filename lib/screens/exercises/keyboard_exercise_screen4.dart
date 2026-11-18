import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/verifiable_form_field.dart';
import 'package:provider/provider.dart';

class KeyboardExerciseScreen4 extends StatefulWidget {
  const KeyboardExerciseScreen4({super.key});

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
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise10p4step1_1_Intro),
                const HorizontalDivider(height: 10),
                Image.asset('assets/keyboard/pages/output_pages_${T(ctx).generalLanguageShort}.png'),
                const HorizontalDivider(height: 20),
                InfoCard((Vocabulary v) => v.exercise10p4step1_1_Intro2),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step1_1_desiredText,
                  onDesiredInput: () => finishTask(0),
                  caseSensitive: false,
                ),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step1_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step1_2_desiredText,
                  onDesiredInput: () => finishTask(1),
                  caseSensitive: false,
                ),

                ///

                const HorizontalDivider(height: 20),
                InfoCard((Vocabulary v) => v.exercise10p4step2_1_Intro2),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_1_desiredText,
                  onDesiredInput: () => finishTask(2),
                  caseSensitive: false,
                ),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_2_desiredText,
                  onDesiredInput: () => finishTask(3),
                  caseSensitive: false,
                ),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise10p4step2_3_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),

                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise10p4step2_3_desiredText,
                  onDesiredInput: () => finishTask(4),
                  caseSensitive: false,
                ),

                //
                //
                //
                const HorizontalDivider(height: 20),
                ResultCard(
                  visible: finishedTasks.isNotEmpty,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise10p2_Good(finishedTasks.length, taskCount),
                ),
                const HorizontalDivider(height: 20),
                FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(T(ctx).generalBack),
                ),
                const HorizontalDivider(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
