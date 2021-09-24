import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class ButtonsAndLinksExerciseScreen extends StatefulWidget {
  @override
  _ButtonsAndLinksExerciseScreenState createState() => _ButtonsAndLinksExerciseScreenState();
}

class _ButtonsAndLinksExerciseScreenState extends State<ButtonsAndLinksExerciseScreen> {
  int eventCount = 0;

  List<int> finishedTasks = [];

  bool isStateDone() => (finishedTasks.length >= 3);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise8Heading + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise8Tap_intro),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise8Tap_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                HorizontalDivider(height: 10),
                InfoCard((Vocabulary v) => v.exercise8Tap_Intro2),
                HorizontalDivider(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          finishTask(0);
                        },
                        child: DoneableContent(child: Text(T(ctx).exercise8Tap_Step2Contained), done: isFinished(0)),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          finishTask(1);
                        },
                        child: DoneableContent(child: Text(T(ctx).exercise8Tap_Step2Outlined), done: isFinished(1)),
                      ),
                      TextButton(
                        onPressed: () {
                          finishTask(2);
                        },
                        child: DoneableContent(child: Text(T(ctx).exercise8Tap_Step2Text), done: isFinished(2)),
                      ),
                    ],
                  ),
                ),
                InfoCard((Vocabulary v) => v.exercise8Tap_Intro3),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // ignore: missing_required_param
                      ElevatedButton(
                        child: Text(T(ctx).exercise8Tap_Step3Contained),
                      ),
                      // ignore: missing_required_param
                      OutlinedButton(
                        child: Text(T(ctx).exercise8Tap_Step3Outlined),
                      ),
                      // ignore: missing_required_param
                      TextButton(
                        child: Text(T(ctx).exercise8Tap_Step3Text),
                      ),
                    ],
                  ),
                ),
                HorizontalDivider(height: 20),
                ResultCard(
                  visible: finishedTasks.length > 0,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise8Tap_DialogGood(finishedTasks.length, isStateDone()),
                ),
                HorizontalDivider(height: 40),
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

class DoneableContent extends StatelessWidget {
  final Widget child;
  final bool done;

  DoneableContent({this.child, this.done = false});

  @override
  Widget build(BuildContext ctx) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        done
            ? Icon(
                Icons.check,
                color: Colors.green,
              )
            : Container(),
        child,
      ],
    );
  }
}
