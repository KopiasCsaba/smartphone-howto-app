import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';

class ButtonsAndLinksExerciseScreen extends StatefulWidget {
  const ButtonsAndLinksExerciseScreen({super.key});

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
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise8Tap_intro),
                const HorizontalDivider(height: 20),
                Text(T(ctx).exercise8Tap_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                const HorizontalDivider(height: 10),
                InfoCard((Vocabulary v) => v.exercise8Tap_Intro2),
                const HorizontalDivider(height: 10),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      FilledButton(
                        onPressed: () {
                          finishTask(0);
                        },
                        child: DoneableContent(done: isFinished(0), child: Text(T(ctx).exercise8Tap_Step2Contained)),
                      ),
                      OutlinedButton(
                        onPressed: () {
                          finishTask(1);
                        },
                        child: DoneableContent(done: isFinished(1), child: Text(T(ctx).exercise8Tap_Step2Outlined)),
                      ),
                      TextButton(
                        onPressed: () {
                          finishTask(2);
                        },
                        child: DoneableContent(done: isFinished(2), child: Text(T(ctx).exercise8Tap_Step2Text)),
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
                      FilledButton(
                        onPressed: null,
                        child: Text(T(ctx).exercise8Tap_Step3Contained),
                      ),
                      OutlinedButton(
                        onPressed: null,
                        child: Text(T(ctx).exercise8Tap_Step3Outlined),
                      ),
                      // ignore: missing_required_param
                      TextButton(
                        onPressed: null,
                        child: Text(T(ctx).exercise8Tap_Step3Text),
                      ),
                    ],
                  ),
                ),
                const HorizontalDivider(height: 20),
                ResultCard(
                  visible: finishedTasks.isNotEmpty,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise8Tap_DialogGood(finishedTasks.length, isStateDone()),
                ),
                const HorizontalDivider(height: 40),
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

class DoneableContent extends StatelessWidget {
  final Widget child;
  final bool done;

  const DoneableContent({super.key, required this.child, this.done = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        done
            ? const Icon(
                Icons.check,
                color: Colors.black,
                size:30,
              )
            : Container(),
        child,
      ],
    );
  }
}
