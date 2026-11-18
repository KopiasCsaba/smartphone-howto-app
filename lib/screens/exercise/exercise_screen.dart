import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/info_card.dart';

class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({super.key});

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
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          // padding: const EdgeInsets.fromLTRB(20,0,20,10),
          child: ListView(
            children: [
              Text(T(ctx).exerciseContentTitle, style: Theme.of(ctx).textTheme.displaySmall),
              const Divider(height: 10, color: Colors.transparent),
              InfoCard((Vocabulary v) => v.exerciseContent),
              // Text(T(ctx).exerciseContent, style: Theme.of(ctx).textTheme.titleLarge),
              const Divider(height: 20, color: Colors.transparent),

              /// === GESTURES
              Text(T(ctx).exercise1Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exercise1Tap, screen: Nav.EXE_TAP_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1DoubleTap, screen: Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1LongPress, screen: Nav.EXE_LONG_PRESS_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1Drag, screen: Nav.EXE_DRAG_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise1Zoom, screen: Nav.EXE_ZOOM_EXERCISE_SCREEN),
              Exercise(title: (v) => v.exercise2Scrolling, screen: Nav.EXE_SCROLLING_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === NAV DRAWER
              Text(T(ctx).exercise3Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === THE MENU
              Text(T(ctx).exercise4Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_THEMENU_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === DIALOGS
              Text(T(ctx).exercise5Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_DIALOGS_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === Application bars
              Text(T(ctx).exercise6Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === TABS
              Text(T(ctx).exercise7Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_TABS_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === Buttons and links
              Text(T(ctx).exercise8Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === Feedback indicators
              Text(T(ctx).exercise9Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.EXE_FEEDBACK_EXERCISE_SCREEN),
              const Divider(height: 30, color: Colors.transparent),

              /// === Keyboard
              Text(T(ctx).exercise10Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise10Heading1, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1),
              // Basic typing
              Exercise(title: (v) => v.exercise10Heading2, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2),
              // Delete, Capital letters, enter
              Exercise(title: (v) => v.exercise10Heading3, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_3),
              // Special characters
              Exercise(title: (v) => v.exercise10Heading4, screen: Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4),
              const Divider(height: 30, color: Colors.transparent),

              /// === Cursor
              Text(T(ctx).exercise11Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise11Heading1, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_1),
              Exercise(title: (v) => v.exercise11Heading2, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_2),
              Exercise(title: (v) => v.exercise11Heading3, screen: Nav.EXE_CURSOR_EXERCISE_SCREEN_3),
              const Divider(height: 30, color: Colors.transparent),

              /// === SHARE
              Text(T(ctx).exercise12Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise12Heading1, screen: Nav.EXE_SHARE_EXERCISE_SCREEN_1),
              Exercise(title: (v) => v.exercise12Heading2, screen: Nav.EXE_SHARE_EXERCISE_SCREEN_2),
              const Divider(height: 30, color: Colors.transparent),

              FilledButton(
                onPressed: () => AppPrefs().clearCompletedExercises(),
                child: Text(T(ctx).exerciseClearCompleted),
              ),
              const Divider(height: 20, color: Colors.transparent),
            ],
          ),
        ),
      ),
    );
  }
}

class Exercise extends StatelessWidget {
  final TranslationKey title;
  final String screen;

  const Exercise({
    super.key,
   required this.title,
   required this.screen,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      child: ListTile(
        leading: context.select((AppPrefs s) => s.isExerciseCompleted(screen))
            ? const Icon(
                Icons.check,
                color: Colors.green,
              )
            : null,
        onTap: () => Navigator.of(context).pushNamed(screen),
        title: Text(T(context).key(title), textAlign: TextAlign.left),
        trailing: const Icon(Icons.keyboard_arrow_right),
      ),
    );
  }
}
