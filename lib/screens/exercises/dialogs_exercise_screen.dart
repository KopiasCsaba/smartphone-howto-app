import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';

class DialogsExerciseScreen extends StatefulWidget {
  const DialogsExerciseScreen({super.key});

  @override
  _DialogsExerciseScreenState createState() => _DialogsExerciseScreenState();
}

class _DialogsExerciseScreenState extends State<DialogsExerciseScreen> {
  int eventCount = 0;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_DIALOGS_EXERCISE_SCREEN));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise5Heading + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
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
                          builder: (ctx) => AlertDialog(
                                title: Text(T(ctx).exercise5_Dialog1Title),
                                content: Text(T(ctx).exercise5_Dialog1Content),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      dialogDismiss(ctx);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog1OkCancel),
                                  ),
                                  TextButton(
                                    // textColor: Color(0xFF6200EE),
                                    onPressed: () {
                                      dialogDismiss(ctx);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog1OkButton),
                                  ),
                                ],
                              ));
                    },
                  ),
                  const HorizontalDivider(height: 10),
                  FilledButton(
                    child: Text(T(ctx).exercise5_DialogOpener(2)),
                    onPressed: () {
                      showDialog<AlertDialog>(
                          barrierDismissible: true,
                          context: ctx,
                          builder: (_) => WillPopScope(
                              onWillPop: () {
                                dialogDismiss(ctx, close: false);
                                return Future.value(true);
                              },
                              child: AlertDialog(
                                title: Text(T(ctx).exercise5_Dialog2Title),
                                content: Text(T(ctx).exercise5_Dialog2Content),
                                actions: [
                                  TextButton(
                                    // textColor: Color(0xFF6200EE),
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
                      // x.catchError((e) => print(e));
                    },
                  ),
                  const HorizontalDivider(height: 10),
                  ResultCard(
                    visible: (eventCount > 0),
                    success: eventCount >= 2,
                    complete: eventCount >= 2,
                    content: (Vocabulary v) => v.exercise5_DialogGood(eventCount),
                  ),
                  const HorizontalDivider(height: 30),
                  FilledButton.icon(
                    onPressed: () => Navigator.of(ctx).pop(),
                    icon: const Icon(Icons.arrow_back),
                    label: Text(T(ctx).generalBack),
                    // child: Text(T(ctx).generalBack),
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

  void dialogDismiss(BuildContext ctx, {bool close = true}) {
    if (close) {
      Navigator.of(ctx).pop();
    }
    setState(() {
      eventCount++;
    });
    if (eventCount == 2) {
      AppPrefs().setExerciseCompleted(Nav.EXE_DIALOGS_EXERCISE_SCREEN);
    }
  }
}
