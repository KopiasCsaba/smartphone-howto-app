import 'package:flutter/material.dart';
import '../../App/Constants.dart';
import '../../App/i10n/Vocabulary.dart';
import '../../BL/Services/AppPrefs.dart';
import '../../Components/Common.dart';
import '../../Components/InfoCard.dart';
import '../../Components/ResultCard.dart';
import 'package:provider/provider.dart';

class LongPressExerciseScreen extends StatefulWidget {
  const LongPressExerciseScreen({super.key});

  @override
  _LongPressExerciseScreenState createState() => _LongPressExerciseScreenState();
}

class _LongPressExerciseScreenState extends State<LongPressExerciseScreen> {
  int tapCount = 0;
  TranslationKey? lastError;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_LONG_PRESS_EXERCISE_SCREEN));
    bool isStateDone = (tapCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise1LongPress + T(ctx).exerciseCompletedTitle(isCompleted),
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
                InfoCard((Vocabulary v) => v.exercise1LongPress_intro),
                const Text("\n"),
                Text(T(ctx).exercise1LongPress_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                const Text("\n"),
                SizedBox(
                  height: MediaQuery.of(ctx).size.width * 0.5,
                  child: FractionallySizedBox(
                    widthFactor: 0.8,
                    heightFactor: 1,
                    child: InkWell(
                      onLongPress: () {
                        setState(() {
                          tapCount++;
                          if (tapCount >= 5) {
                            AppPrefs().setExerciseCompleted(Nav.EXE_LONG_PRESS_EXERCISE_SCREEN);
                          }
                          lastError = null;
                        });
                      },
                      onDoubleTap: () {
                        setState(() {
                          lastError = (Vocabulary v) => v.exercise1LongPress_TapWrongDoubleTap;
                        });
                      },
                      onTap: () {
                        setState(() {
                          lastError = (Vocabulary v) => v.exercise1LongPress_TapWrongTap;
                        });
                      },
                      child: Ink(
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.teal, width: 2),
                          color: Colors.teal,
                          borderRadius: const BorderRadius.all(Radius.circular(7)),
                        ),
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(T(ctx).exercise1LongPress_BoxText, style: Theme.of(ctx).textTheme.headlineMedium, textAlign: TextAlign.center),
                        ),
                      ),
                    ),
                    // heightFactor: 0.8,
                  ),
                ),
                const HorizontalDivider(height: 10),
                ResultCard(
                  visible: (tapCount > 0 && lastError == null),
                  success: isStateDone,
                  complete: isStateDone,
                  content: (Vocabulary v) => v.exercise1LongPress_good(tapCount),
                ),
                if (lastError != null)
                  Text(
                    T(ctx).key(lastError!),
                    textAlign: TextAlign.center,
                    style: Theme.of(ctx).textTheme.bodyLarge!.copyWith(fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                const HorizontalDivider(height: 20),
                FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.arrow_back),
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
