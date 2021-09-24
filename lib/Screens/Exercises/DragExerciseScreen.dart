import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class DragExerciseScreen extends StatefulWidget {
  @override
  _DragExerciseScreenState createState() => _DragExerciseScreenState();
}

class _DragExerciseScreenState extends State<DragExerciseScreen> {
  int dragCount = 0;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_DRAG_EXERCISE_SCREEN));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise1Drag + T(ctx).exerciseCompletedTitle(isCompleted),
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
                InfoCard((Vocabulary v) => v.exercise1Drag_intro),
                HorizontalDivider(height: 10),
                Text(T(ctx).exercise1Drag_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                HorizontalDivider(height: 10),
                DraggableBox(() {
                  dragCount++;
                  setState(() {});
                  if (dragCount >= 5) {
                    AppPrefs().setExerciseCompleted(Nav.EXE_DRAG_EXERCISE_SCREEN);
                  }
                }),
                HorizontalDivider(height: 10),
                ResultCard(
                  visible: (dragCount > 0),
                  success: isCompleted,
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise1Drag_good(dragCount),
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

class DraggableBox extends StatelessWidget {
  final Function onDragEnd;

  DraggableBox(this.onDragEnd);

  @override
  Widget build(BuildContext ctx) {
    double width = MediaQuery.of(ctx).size.width * 0.8;
    double height = MediaQuery.of(ctx).size.height * 0.3;
    Widget child = SizedBox(
      height: height,
      width: width,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.teal[400], width: 2),
          color: Colors.teal,
          borderRadius: BorderRadius.all(Radius.circular(7)),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(T(ctx).exercise1Drag_BoxText, style: Theme.of(ctx).textTheme.headline4, textAlign: TextAlign.center),
        ),
      ),
    );

    return Draggable<String>(
      onDragEnd: (_) {
        onDragEnd();
      },
      child: child,
      feedback: child,
      childWhenDragging: child,
    );
  }
}
