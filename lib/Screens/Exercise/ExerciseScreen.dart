import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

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
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).exerciseContent, style: Theme.of(ctx).textTheme.headline6),
              Divider(height: 20, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise1Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_SWIPE_EXERCISE_SCREEN), title: (v) => v.exercise1p1),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_TAP_EXERCISE_SCREEN), title: (v) => v.exercise1p2),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_LONGTAP_EXERCISE_SCREEN), title: (v) => v.exercise1p3),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_ZOOM_EXERCISE_SCREEN), title: (v) => v.exercise1p4),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise2Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_SCROLLING_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise3Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_NAVIGATIONDRAWER_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise4Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_THEMENU_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise5Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_DIALOGS_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise6Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_APPLICATIONBARS_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise7Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_TABS_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise8Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_BUTTONSANDLINKS_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise9Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_FEEDBACK_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              /// ===
              Text(T(ctx).exercise10Heading, style: Theme.of(ctx).textTheme.headline4),
              Divider(height: 10, color: Colors.transparent),
              Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXC_KEYBOARD_EXERCISE_SCREEN), title: (v) => v.excerciseOpen),
              Divider(height: 30, color: Colors.transparent),

              // /// ===
              // Text(T(ctx).exercise9Heading, style: Theme.of(ctx).textTheme.headline4),
              // Divider(height: 10, color: Colors.transparent),
              // Exercise(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXCERCISE), title: (v) => v.exercise9p1),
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

  const Exercise({
    Key key,
    this.onPressed,
    this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext ctx) {
    return InkWell(
      child: ListTile(
        onTap: onPressed,
        title: Text(T(ctx).key(title), textAlign: TextAlign.left),
        trailing: Icon(Icons.keyboard_arrow_right),
      ),
    );
  }
}
