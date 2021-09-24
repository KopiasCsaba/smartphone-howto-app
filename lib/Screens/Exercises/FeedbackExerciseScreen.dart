import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/DoneableButton.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:learn_android/Screens/Exercises/LoadingIndicators.dart';
import 'package:provider/provider.dart';

class FeedbackExerciseScreen extends StatefulWidget {
  @override
  _FeedbackExerciseScreenState createState() => _FeedbackExerciseScreenState();
}

class _FeedbackExerciseScreenState extends State<FeedbackExerciseScreen> {
  List<int> finishedTasks = [];

  bool isStateDone() => (finishedTasks.length >= 8);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_FEEDBACK_EXERCISE_SCREEN);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_FEEDBACK_EXERCISE_SCREEN));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise9Heading + T(ctx).exerciseCompletedTitle(isCompleted),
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
                  InfoCard((Vocabulary v) => v.exercise9Feedback_intro),
                  HorizontalDivider(height: 20),
                  Text(T(ctx).exercise9Feedback_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                  HorizontalDivider(height: 20),
                  Text(T(ctx).exercise9Feedback_Step1ProgressIndicatorHeading, style: Theme.of(ctx).textTheme.headline4),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Intro2),
                  HorizontalDivider(height: 10),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step2AppBar),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteAppBar));
                        finishTask(0);
                      },
                      done: isFinished(0)),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step2Linear),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteLinear));

                        finishTask(1);
                      },
                      done: isFinished(1)),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step2Circular),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteCircular));

                        finishTask(2);
                      },
                      done: isFinished(2)),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Intro3),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step3AppBar),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteAppBar));

                        finishTask(3);
                      },
                      done: isFinished(3)),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step3Linear),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteLinear));

                        finishTask(4);
                      },
                      done: isFinished(4)),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step3Circular),
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteCircular));

                        finishTask(5);
                      },
                      done: isFinished(5)),

                  Text(T(ctx).exercise9Feedback_Step4SnackBarHeading, style: Theme.of(ctx).textTheme.headline4),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Step4SnackBarIntro),
                  HorizontalDivider(height: 10),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step4ShowSn(1)),
                      onPressed: () {
                        Scaffold.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss);
                        Scaffold.of(ctx).showSnackBar(SnackBar(
                          content: Text(T(ctx).exercise9Feedback_Step4Sn1Text),
                          duration: Duration(seconds: 10),
                        ));
                        finishTask(6);
                      },
                      done: isFinished(6)),
                  DoneableButton(
                      child: Text(T(ctx).exercise9Feedback_Step4ShowSn(2)),
                      onPressed: () {
                        Scaffold.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss);
                        Scaffold.of(ctx).showSnackBar(SnackBar(
                          content: Text(T(ctx).exercise9Feedback_Step4Sn2Text),
                          duration: Duration(seconds: 20),
                          action: SnackBarAction(
                            label: T(ctx).exercise9Feedback_Step4Sn2Btn,
                            onPressed: () => Scaffold.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss),
                          ),
                        ));
                        finishTask(7);
                      },
                      done: isFinished(7)),

                  //
                  //
                  //
                  //

                  HorizontalDivider(height: 40),
                  ResultCard(
                    visible: finishedTasks.length > 0,
                    success: isStateDone(),
                    complete: isCompleted,
                    content: (Vocabulary v) => v.exercise9Feedback_DialogGood(finishedTasks.length, isStateDone()),
                  ),

                  HorizontalDivider(height: 20),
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
}
