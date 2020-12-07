import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:provider/provider.dart';

class ScrollingExerciseScreen extends StatefulWidget {
  @override
  _ScrollingExerciseScreenState createState() => _ScrollingExerciseScreenState();
}

class _ScrollingExerciseScreenState extends State<ScrollingExerciseScreen> {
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
          child: ListView(
            children: [
              Text(T(ctx).exercise1Drag_intro, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n\n"),
              Text(T(ctx).exercise1Drag_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n"),
              DraggableBox(() {
                dragCount++;
                setState(() {});
                if (dragCount >= 5) {
                  AppPrefs().setExerciseCompleted(Nav.EXE_DRAG_EXERCISE_SCREEN);
                }
              }),
              Text("\n"),
              if (dragCount > 0)
                Text(
                  T(ctx).exercise1Drag_good(dragCount),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                ),
              Divider(
                height: 3,
                color: Colors.transparent,
              ),
              if (dragCount >= 5)
                Text(
                  "👏👏👏👏👏👏👏👏👏",
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                ),
              Text("\n"),
              SizedBox(
                height: 200,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: <Widget>[
                    Container(
                      width: 160.0,
                      color: Colors.red,
                    ),
                    Container(
                      width: 160.0,
                      color: Colors.blue,
                    ),
                    Container(
                      width: 160.0,
                      color: Colors.green,
                    ),
                    Container(
                      width: 160.0,
                      color: Colors.yellow,
                    ),
                    Container(
                      width: 160.0,
                      color: Colors.orange,
                    ),
                  ],
                ),
              ),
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
//
// class MoveableStackItem extends StatefulWidget {
//   @override
//   State<StatefulWidget> createState() {
//     return _MoveableStackItemState();
//   }
// }
//
// class _MoveableStackItemState extends State<MoveableStackItem> {
//   double xPosition = 0;
//   double yPosition = 0;
//   Color color;
//
//   @override
//   void initState() {
//     color = Colors.green;
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       top: yPosition,
//       left: xPosition,
//       child: GestureDetector(
//         onPanUpdate: (tapInfo) {
//           setState(() {
//             xPosition += tapInfo.delta.dx;
//             yPosition += tapInfo.delta.dy;
//           });
//         },
//         child: Container(
//           width: 150,
//           height: 150,
//           color: color,
//         ),
//       ),
//     );
//   }
// }

class DraggableBox extends StatelessWidget {
  final Function onDragEnd;

  DraggableBox(this.onDragEnd);

  @override
  Widget build(BuildContext ctx) {
    double width = MediaQuery.of(ctx).size.width * 0.8;
    double height = MediaQuery.of(ctx).size.width * 0.4;
    Widget child = SizedBox(
      height: height,
      width: width,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.lightGreen[400], width: 2),
          color: Colors.lightGreen,
          borderRadius: BorderRadius.all(Radius.circular(7)),
        ),
        child: Align(
          alignment: Alignment.center,
          child: Text(T(ctx).exercise1Drag_BoxText, style: Theme.of(ctx).textTheme.headline4),
        ),
      ),
    );

    Widget child2 = Text("NA");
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
