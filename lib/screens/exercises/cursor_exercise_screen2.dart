import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/selection_checking_input.dart';
import 'package:provider/provider.dart';
import '../../components/exercise_title.dart';

class CursorExerciseScreen2 extends StatefulWidget {
  const CursorExerciseScreen2({super.key});

  @override
  State<CursorExerciseScreen2> createState() => _CursorExerciseScreen2State();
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
        AppPrefs().setExerciseCompleted(Nav.exeCursorExerciseScreen2);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeCursorExerciseScreen2));

    return Scaffold(
      appBar: AppBar(title: ExerciseTitle(T(ctx).exercise11Heading2, completed: isCompleted)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise11p2step1_1_Intro),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step1_1_initialValue,
                  desiredSelection: T(ctx).exercise11p2step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(0),
                ),
                const HorizontalDivider(height: 20),

                /// =============
                const HorizontalDivider(height: 20),

                MarkdownBody(
                  data: T(ctx).exercise11p2step1_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step1_2_initialValue,
                  desiredSelection: T(ctx).exercise11p2step1_2_desiredSelection,
                  onDesiredInput: () => finishTask(1),
                ),
                const HorizontalDivider(height: 20),

                /// =============
                InfoCard((Vocabulary v) => v.exercise11p2step2_1_Intro),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step2_1_initialValue,
                  desiredSelection: T(ctx).exercise11p2step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(2),
                ),
                const HorizontalDivider(height: 20),

                /// =============
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p2step2_2_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                SelectionCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p2step2_2_initialValue,
                  desiredSelection: T(ctx).exercise11p2step2_2_desiredSelection,
                  onDesiredInput: () => finishTask(3),
                ),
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
