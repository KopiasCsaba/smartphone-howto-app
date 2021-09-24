import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class DoubleTapExerciseScreen extends StatefulWidget {
  @override
  _DoubleTapExerciseScreenState createState() => _DoubleTapExerciseScreenState();
}

class _DoubleTapExerciseScreenState extends State<DoubleTapExerciseScreen> {
  int tapCount = 0;
  TranslationKey lastError;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN));
    bool isStateDone = (tapCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise1DoubleTap + T(ctx).exerciseCompletedTitle(isCompleted),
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
                InfoCard((Vocabulary v) => v.exercise1DoubleTap_intro),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise1DoubleTap_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                HorizontalDivider(height: 10),
                SizedBox(
                  height: MediaQuery.of(ctx).size.width * 0.5,
                  child: FractionallySizedBox(
                    child: InkWell(
                      onDoubleTap: () {
                        setState(() {
                          tapCount++;
                          if (tapCount == 5) {
                            AppPrefs().setExerciseCompleted(Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN);
                          }
                          lastError = null;
                        });
                      },
                      onTap: () {
                        setState(() {
                          lastError = (Vocabulary v) => v.exercise1DoubleTap_TapWrongSingleTap;
                        });
                      },
                      onLongPress: () {
                        setState(() {
                          lastError = (Vocabulary v) => v.exercise1DoubleTap_TapWrongLongPress;
                        });
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.teal[400], width: 2),
                          color: Colors.teal,
                          borderRadius: BorderRadius.all(Radius.circular(7)),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                            T(ctx).exercise1DoubleTap_BoxText,
                            style: Theme.of(ctx).textTheme.headline4,
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                    widthFactor: 0.8,
                    heightFactor: 1,
                    // heightFactor: 0.8,
                  ),
                ),
                HorizontalDivider(height: 10),
                ResultCard(
                  visible: (tapCount > 0 && lastError == null),
                  success: isStateDone,
                  complete: isStateDone,
                  content: (Vocabulary v) => v.exercise1DoubleTap_good(tapCount),
                ),
                if (lastError != null)
                  Text(
                    T(ctx).key(lastError),
                    textAlign: TextAlign.center,
                    style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                HorizontalDivider(height: 20),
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
