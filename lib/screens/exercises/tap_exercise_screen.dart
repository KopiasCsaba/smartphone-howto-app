import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/gesture_training_block.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/exercise_title.dart';

class TapExerciseScreen extends StatefulWidget {
  const TapExerciseScreen({super.key});

  @override
  State<TapExerciseScreen> createState() => _TapExerciseScreenState();
}

class _TapExerciseScreenState extends State<TapExerciseScreen> {
  int tapCount = 0;
  TranslationKey? lastError;

  /// When the last counted tap landed. A double-tap recognizer would delay every single tap by
  /// [kDoubleTapTimeout] to rule out a second one, which makes the exercise feel sluggish.
  /// Instead each tap counts at once, and a second tap inside that window retroactively turns
  /// the pair into a double-tap.
  DateTime? lastTapAt;

  void onTap() {
    if (tapCount >= 5) return;
    final now = DateTime.now();
    final isDoubleTap = lastTapAt != null && now.difference(lastTapAt!) < kDoubleTapTimeout;
    setState(() {
      if (isDoubleTap) {
        tapCount--;
        lastTapAt = null;
        lastError = (Vocabulary v) => v.exercise1Tap_TapWrongDoubleTap;
        return;
      }
      tapCount++;
      lastTapAt = now;
      lastError = null;
      if (tapCount == 5) {
        AppPrefs().setExerciseCompleted(Nav.exeTapExerciseScreen);
      }
    });
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeTapExerciseScreen));
    bool isStateDone = (tapCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise1Tap, completed: isCompleted),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise1Tap_intro),
                const Text("\n"),
                Text(T(ctx).exercise1Tap_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                const Text("\n"),
                SizedBox(
                  height: MediaQuery.of(ctx).size.width * 0.5,
                  child: FractionallySizedBox(
                    widthFactor: 0.8,
                    heightFactor: 1,
                    child: InkWell(
                      onTap: onTap,
                      onLongPress: () {
                        setState(() {
                          lastError = (Vocabulary v) => v.exercise1Tap_TapWrongLongPress;
                        });
                      },
                      child: GestureTrainingBlock(label: T(context).exercise1Tap_BoxText),
                    ),
                  ),
                ),
                const HorizontalDivider(height: 10),
                ResultCard(
                  visible: (tapCount > 0 && lastError == null),
                  success: isStateDone,
                  complete: isStateDone,
                  content: (Vocabulary v) => v.exercise1Tap_good(tapCount),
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
