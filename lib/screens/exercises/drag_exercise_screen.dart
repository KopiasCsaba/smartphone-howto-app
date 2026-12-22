import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/exercise_title.dart';

class DragExerciseScreen extends StatefulWidget {
  const DragExerciseScreen({super.key});

  @override
  State<DragExerciseScreen> createState() => _DragExerciseScreenState();
}

class _DragExerciseScreenState extends State<DragExerciseScreen> {
  int dragCount = 0;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeDragExerciseScreen));
    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise1Drag, completed: isCompleted),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise1Drag_intro),
                 const Text("\n"),
                Text(T(ctx).exercise1Drag_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                 const Text("\n"),
                DraggableBox(() {
                  dragCount++;
                  setState(() {});
                  if (dragCount >= 5) {
                    AppPrefs().setExerciseCompleted(Nav.exeDragExerciseScreen);
                  }
                }),
                const HorizontalDivider(height: 10),
                ResultCard(
                  visible: (dragCount > 0),
                  success: isCompleted,
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise1Drag_good(dragCount),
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

class DraggableBox extends StatelessWidget {
  final Function onDragEnd;

  /// Logical pixels the box must travel for a release to count as a drag.
  static const double minDragDistance = 24;

  const DraggableBox(this.onDragEnd, {super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width * 0.8;
    double height = MediaQuery.of(context).size.height * 0.3;
    Widget child = SizedBox(
      height: height,
      width: width,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.teal, width: 2),
          color: Colors.teal,
          borderRadius: const BorderRadius.all(Radius.circular(7)),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(T(context).exercise1Drag_BoxText, style: Theme.of(context).textTheme.headlineMedium!.copyWith(fontSize: 30.0, color: Colors.white), textAlign: TextAlign.center),
        ),
      ),
    );

    return Draggable<String>(
      onDragEnd: (details) {
        // Draggable starts on pointer-down, so a plain tap or long-press also "ends a drag".
        // Count it only if the box really moved.
        final box = context.findRenderObject() as RenderBox?;
        if (box == null) return;
        if ((details.offset - box.localToGlobal(Offset.zero)).distance >= minDragDistance) {
          onDragEnd();
        }
      },
      feedback: child,
      childWhenDragging: child,
      child: child,
    );
  }
}
