import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:provider/provider.dart';

class TapExerciseScreen extends StatefulWidget {
  @override
  _TapExerciseScreenState createState() => _TapExerciseScreenState();
}

class _TapExerciseScreenState extends State<TapExerciseScreen> {
  int tapCount = 0;
  TranslationKey lastError;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_TAP_EXERCISE_SCREEN));
    bool isStateDone = (tapCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise1Tap + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise1Tap_intro),
              Text("\n"),
              Text(T(ctx).exercise1Tap_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n"),
              SizedBox(
                height: MediaQuery.of(ctx).size.width * 0.5,
                child: FractionallySizedBox(
                  child: InkWell(
                    onTap: () {
                      setState(() {
                        setState(() {
                          tapCount++;
                        });
                        if (isStateDone) {
                          AppPrefs().setExerciseCompleted(Nav.EXE_TAP_EXERCISE_SCREEN);
                        }
                        lastError = null;
                      });
                    },
                    onDoubleTap: () {
                      setState(() {
                        lastError = (Vocabulary v) => v.exercise1Tap_TapWrongDoubleTap;
                      });
                    },
                    onLongPress: () {
                      setState(() {
                        lastError = (Vocabulary v) => v.exercise1Tap_TapWrongLongPress;
                      });
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.lightGreen[400], width: 2),
                        color: Colors.lightGreen,
                        borderRadius: BorderRadius.all(Radius.circular(7)),
                      ),
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(T(ctx).exercise1Tap_BoxText, style: Theme.of(ctx).textTheme.headline4),
                      ),
                    ),
                  ),
                  widthFactor: 0.8,
                  heightFactor: 1,
                  // heightFactor: 0.8,
                ),
              ),
              Text("\n"),
              if (tapCount > 0 && lastError == null)
                Text(
                  T(ctx).exercise1Tap_good(tapCount),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                ),
              Divider(
                height: 3,
                color: Colors.transparent,
              ),
              if (lastError != null)
                Text(
                  T(ctx).key(lastError),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: Colors.red),
                ),
              if (isStateDone)
                Text(
                  "👏👏👏👏👏👏👏👏👏",
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                ),
              Text("\n"),
              RaisedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }
}
