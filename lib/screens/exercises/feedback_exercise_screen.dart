import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/doneable_button.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../screens/exercises/loading_indicators.dart';
import '../../components/exercise_title.dart';

class FeedbackExerciseScreen extends StatefulWidget {
  const FeedbackExerciseScreen({super.key});

  @override
  State<FeedbackExerciseScreen> createState() => _FeedbackExerciseScreenState();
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
        AppPrefs().setExerciseCompleted(Nav.exeFeedbackExerciseScreen);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeFeedbackExerciseScreen));

    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise9Heading, completed: isCompleted),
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
                  InfoCard((Vocabulary v) => v.exercise9Feedback_intro),
                  const HorizontalDivider(height: 20),
                  Text(T(ctx).exercise9Feedback_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                  const HorizontalDivider(height: 20),
                  Text(T(ctx).exercise9Feedback_Step1ProgressIndicatorHeading, style: Theme.of(ctx).textTheme.headlineMedium),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Intro2),
                  const HorizontalDivider(height: 10),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteAppBar));
                        finishTask(0);
                      },
                      done: isFinished(0),
                      child: Text(T(ctx).exercise9Feedback_Step2AppBar)),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteLinear));

                        finishTask(1);
                      },
                      done: isFinished(1),
                      child: Text(T(ctx).exercise9Feedback_Step2Linear)),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.definiteCircular));

                        finishTask(2);
                      },
                      done: isFinished(2),
                      child: Text(T(ctx).exercise9Feedback_Step2Circular)),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Intro3),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteAppBar));

                        finishTask(3);
                      },
                      done: isFinished(3),
                      child: Text(T(ctx).exercise9Feedback_Step3AppBar)),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteLinear));

                        finishTask(4);
                      },
                      done: isFinished(4),
                      child: Text(T(ctx).exercise9Feedback_Step3Linear)),
                  DoneableButton(
                      onPressed: () {
                        Navigator.of(ctx).pushNamed(Nav.exeFeedbackExerciseScreenIndicators, arguments: LoadingIndicatorsArguments(type: LoadingIndicatorType.indefiniteCircular));

                        finishTask(5);
                      },
                      done: isFinished(5),
                      child: Text(T(ctx).exercise9Feedback_Step3Circular)),

                  Text(T(ctx).exercise9Feedback_Step4SnackBarHeading, style: Theme.of(ctx).textTheme.headlineMedium),
                  InfoCard((Vocabulary v) => v.exercise9Feedback_Step4SnackBarIntro),
                  const HorizontalDivider(height: 10),
                  DoneableButton(
                      onPressed: () {
                        ScaffoldMessenger.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss);
                        ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                          content: Text(T(ctx).exercise9Feedback_Step4Sn1Text),
                          duration: const Duration(seconds: 10),
                        ));
                        finishTask(6);
                      },
                      done: isFinished(6),
                      child: Text(T(ctx).exercise9Feedback_Step4ShowSn(1))),
                  DoneableButton(
                      onPressed: () {
                        ScaffoldMessenger.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss);
                        ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
                          content: Text(T(ctx).exercise9Feedback_Step4Sn2Text),
                          duration: const Duration(seconds: 20),
                          // A SnackBar with an action would otherwise stay until dismissed.
                          persist: false,
                          action: SnackBarAction(
                            backgroundColor: Colors.orange,
                            textColor: Colors.black,
                            label: T(ctx).exercise9Feedback_Step4Sn2Btn,
                            onPressed: () => ScaffoldMessenger.of(ctx).hideCurrentSnackBar(reason: SnackBarClosedReason.dismiss),
                          ),
                        ));
                        finishTask(7);
                      },
                      done: isFinished(7),
                      child: Text(T(ctx).exercise9Feedback_Step4ShowSn(2))),

                  const HorizontalDivider(height: 40),
                  ResultCard(
                    visible: finishedTasks.isNotEmpty,
                    success: isStateDone(),
                    complete: isCompleted,
                    content: (Vocabulary v) => v.exercise9Feedback_DialogGood(finishedTasks.length, isStateDone()),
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
      ),
    );
  }
}
