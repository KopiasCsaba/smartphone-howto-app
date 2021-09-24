import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class DialogsExerciseScreen extends StatefulWidget {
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
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InfoCard((Vocabulary v) => v.exercise5Intro),
                  HorizontalDivider(height: 20),
                  Text(T(ctx).exercise5_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                  HorizontalDivider(height: 10),
                  ElevatedButton(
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
                  HorizontalDivider(height: 10),
                  ElevatedButton(
                    child: Text(T(ctx).exercise5_DialogOpener(2)),
                    onPressed: () {
                      Future<AlertDialog> x = showDialog(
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
                                        duration: Duration(seconds: 3),
                                      );

                                      Scaffold.of(ctx).showSnackBar(snackBar);
                                    },
                                    child: Text(T(ctx).exercise5_Dialog2OkButton),
                                  ),
                                ],
                              )));
                      x.catchError((e) => print(e));
                    },
                  ),
                  HorizontalDivider(height: 10),
                  ResultCard(
                    visible: (eventCount > 0),
                    success: eventCount >= 2,
                    complete: eventCount >= 2,
                    content: (Vocabulary v) => v.exercise5_DialogGood(eventCount),
                  ),
                  HorizontalDivider(height: 30),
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
    if (eventCount == 5) {
      AppPrefs().setExerciseCompleted(Nav.EXE_DIALOGS_EXERCISE_SCREEN);
    }
  }
}
