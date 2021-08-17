import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:provider/provider.dart';

class ExerciseScreen extends StatefulWidget {
  @override
  _ExerciseScreenState createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  ScrollController sc = ScrollController();

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exerciseTitle)),
      body: Scrollbar(
        thickness: 10,
        // isAlwaysShown: true,
        controller: sc,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).exerciseContentTitle, style: Theme.of(ctx).textTheme.headline3),
              // Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).exerciseContent, style: Theme.of(ctx).textTheme.headline6),
              // Divider(height: 20, color: Colors.transparent),

              /// === GESTURES
              Text(T(ctx).exercise1Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exercise1Tap, screen: Nav.EXE_TAP_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1DoubleTap, screen: Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1LongPress, screen: Nav.EXE_LONG_PRESS_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1Drag, screen: Nav.EXE_DRAG_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1Zoom, screen: Nav.EXE_ZOOM_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise2Scrolling, screen: Nav.EXE_SCROLLING_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === NAV DRAWER
              Text(T(ctx).exercise3Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === THE MENU
              Text(T(ctx).exercise4Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_THEMENU_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === DIALOGS
              Text(T(ctx).exercise5Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_DIALOGS_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === Application bars
              Text(T(ctx).exercise6Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === TABS
              Text(T(ctx).exercise7Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_TABS_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === Buttons and links
              Text(T(ctx).exercise8Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === Feedback indicators
              Text(T(ctx).exercise9Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_FEEDBACK_EXERCISE_SCREEN),
              Divider(height: 30, color: Colors.transparent),

              /// === Keyboard
              Text(T(ctx).exercise10Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise10Heading1, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1),
              // Basic typing
              Exercise(title: (v) => v.exercise10Heading2, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2),
              // Delete, Capital letters, enter
              Exercise(title: (v) => v.exercise10Heading3, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_3),
              // Special characters
              Exercise(title: (v) => v.exercise10Heading4, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4),
              Divider(height: 30, color: Colors.transparent),

              /// === Cursor
              Text(T(ctx).exercise11Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise11Heading1, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_1),
              Exercise(title: (v) => v.exercise11Heading2, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_2),
              Exercise(title: (v) => v.exercise11Heading3, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_3),
              Divider(height: 30, color: Colors.transparent),

              /// === SHARE
              Text(T(ctx).exercise12Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise12Heading1, screen: Nav.EXE_SHARE_EXERCISE_SCREEN_1),
              Exercise(title: (v) => v.exercise12Heading2, screen: Nav.EXE_SHARE_EXERCISE_SCREEN_2),
              Divider(height: 30, color: Colors.transparent),

              ElevatedButton(
                onPressed: () => AppPrefs().clearCompletedExercises(),
                child: Text(T(ctx).exerciseClearCompleted),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class Exercise extends StatelessWidget {
  final Future<Object> Function() onPressed;
  final TranslationKey title;
  final String screen;

  const Exercise({
    Key key,
    this.onPressed,
    this.title,
    this.screen,
  }) : super(key: key);

  @override
  Widget build(BuildContext ctx) {
    return InkWell(
      child: ListTile(
        leading: ctx.select((AppPrefs s) => s.isExerciseCompleted(screen))
            ? Icon(
                Icons.check,
                color: Colors.green,
              )
            : null,
        onTap: () => Navigator.of(ctx).pushNamed(screen),
        title: Text(T(ctx).key(title), textAlign: TextAlign.left),
        trailing: Icon(Icons.keyboard_arrow_right),
      ),
    );
  }
}
