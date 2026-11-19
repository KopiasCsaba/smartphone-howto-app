import 'package:material_ui/material_ui.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/gesture_training_block.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import 'package:provider/provider.dart';
import '../../components/exercise_title.dart';

class LongPressExerciseScreen extends StatefulWidget {
  const LongPressExerciseScreen({super.key});

  @override
  State<LongPressExerciseScreen> createState() => _LongPressExerciseScreenState();
}

class _LongPressExerciseScreenState extends State<LongPressExerciseScreen> {
  int tapCount = 0;
  TranslationKey? lastError;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeLongPressExerciseScreen));
    bool isStateDone = (tapCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise1LongPress, completed: isCompleted),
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
                            AppPrefs().setExerciseCompleted(Nav.exeLongPressExerciseScreen);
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
                      child: GestureTrainingBlock(label: T(ctx).exercise1LongPress_BoxText),
                    ),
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
