import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/exercise_title.dart';

class DialogsExerciseScreen extends StatefulWidget {
  const DialogsExerciseScreen({super.key});

  @override
  State<DialogsExerciseScreen> createState() => _DialogsExerciseScreenState();
}

class _DialogsExerciseScreenState extends State<DialogsExerciseScreen> {
  int eventCount = 0;
  final Set<int> closedDialogs = {};

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeDialogsExerciseScreen));

    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise5Heading, completed: isCompleted),
      ),
      body: Builder(
        builder: (ctx) => Scrollbar(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoCard((Vocabulary v) => v.exercise5Intro),
                  const HorizontalDivider(height: 20),
                  Text(T(ctx).exercise5_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                  const HorizontalDivider(height: 10),
                  FilledButton(
                    child: Text(T(ctx).exercise5_DialogOpener(1)),
                    onPressed: () {
                      showDialog(
                          barrierDismissible: false,
                          context: ctx,
                          // Dialog #1 teaches closing with its buttons: the back gesture is blocked too.
                          builder: (ctx) => PopScope(
                              canPop: false,
                              child: AlertDialog(
                                title: Text(T(ctx).exercise5_Dialog1Title),
                                content: Text(T(ctx).exercise5_Dialog1Content),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      dialogDismiss(ctx, 1);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog1OkCancel),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      dialogDismiss(ctx, 1);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog1OkButton),
                                  ),
                                ],
                              )));
                    },
                  ),
                  const HorizontalDivider(height: 10),
                  FilledButton(
                    child: Text(T(ctx).exercise5_DialogOpener(2)),
                    onPressed: () {
                      showDialog<AlertDialog>(
                          barrierDismissible: true,
                          context: ctx,
                          builder: (_) => PopScope(
                              onPopInvokedWithResult: (bool didPop, Object? result) {
                                if (didPop) dialogDismiss(ctx, 2, close: false);
                              },
                              child: AlertDialog(
                                title: Text(T(ctx).exercise5_Dialog2Title),
                                content: Text(T(ctx).exercise5_Dialog2Content),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      final snackBar = SnackBar(
                                        content: Text(T(ctx).exercise5_Dialog2OkButtonMessage),
                                        duration: const Duration(seconds: 3),
                                      );

                                      ScaffoldMessenger.of(ctx).showSnackBar(snackBar);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog2OkButton),
                                  ),
                                ],
                              )));
                    },
                  ),
                  const HorizontalDivider(height: 10),
                  ResultCard(
                    visible: (eventCount > 0),
                    success: closedDialogs.length == 2,
                    complete: closedDialogs.length == 2,
                    content: (Vocabulary v) => v.exercise5_DialogGood(closedDialogs.length),
                  ),
                  const HorizontalDivider(height: 30),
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
      ),
    );
  }

  /// [dialog] is 1 or 2: the exercise is complete once both dialogs were opened and closed.
  void dialogDismiss(BuildContext ctx, int dialog, {bool close = true}) {
    if (close) {
      Navigator.of(ctx).pop();
    }
    final wasComplete = closedDialogs.length == 2;
    setState(() {
      eventCount++;
      closedDialogs.add(dialog);
    });
    if (!wasComplete && closedDialogs.length == 2) {
      AppPrefs().setExerciseCompleted(Nav.exeDialogsExerciseScreen);
    }
  }
}
