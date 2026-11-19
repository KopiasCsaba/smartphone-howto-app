import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/clipboard_checking_input.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/verifiable_form_field.dart';
import 'package:provider/provider.dart';
import '../../components/exercise_title.dart';

class CursorExerciseScreen3 extends StatefulWidget {
  const CursorExerciseScreen3({super.key});

  @override
  State<CursorExerciseScreen3> createState() => CursorExerciseScreen3State();
}

class CursorExerciseScreen3State extends State<CursorExerciseScreen3> {
  final int taskCount = 4;
  List<int> finishedTasks = [];

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.exeCursorExerciseScreen3);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  void initState() {
    ClipboardData data = const ClipboardData(text: '');
    Clipboard.setData(data);
    super.initState();
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeCursorExerciseScreen3));

    return Scaffold(
      appBar: AppBar(title: ExerciseTitle(T(ctx).exercise11Heading3, completed: isCompleted)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise11p3step1_1_Intro),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                ClipboardCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p3step1_1_initialValue,
                  desiredSelection: T(ctx).exercise11p3step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(0),
                ),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step1_1_Instruction2,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise11p3step1_1_desiredSelection,
                  onDesiredInput: () => finishTask(1),
                  isFinished: isFinished(1),
                  caseSensitive: false,
                ),
                const HorizontalDivider(height: 40),
                Divider(height: 20, thickness: 3, color: Theme.of(ctx).colorScheme.onSurface),
                const HorizontalDivider(height: 40),

                /// ===================
                MarkdownBody(
                  data: T(ctx).exercise11p3step2_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                ClipboardCheckingInput(
                  label: T(ctx).exercise10_FieldName,
                  initialValue: T(ctx).exercise11p3step2_1_initialValue,
                  desiredSelection: T(ctx).exercise11p3step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(2),
                ),
                const HorizontalDivider(height: 20),
                MarkdownBody(
                  data: T(ctx).exercise11p3step2_1_Instruction2,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                VerifierFormField(
                  label: T(ctx).exercise10_FieldName,
                  desiredInput: T(ctx).exercise11p3step2_1_desiredSelection,
                  onDesiredInput: () => finishTask(3),
                  isFinished: isFinished(3),
                  caseSensitive: false,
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
