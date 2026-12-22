import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/info_card.dart';

class ExerciseScreen extends StatefulWidget {
  const ExerciseScreen({super.key});

  @override
  State<ExerciseScreen> createState() => _ExerciseScreenState();
}

class _ExerciseScreenState extends State<ExerciseScreen> {
  ScrollController sc = ScrollController();

  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exerciseTitle)),
      body: Scrollbar(
        thickness: 10,
        controller: sc,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).exerciseContentTitle, style: Theme.of(ctx).textTheme.displaySmall),
              const Divider(height: 10, color: Colors.transparent),
              InfoCard((Vocabulary v) => v.exerciseContent),
              const Divider(height: 20, color: Colors.transparent),

              /// === GESTURES
              Text(T(ctx).exercise1Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exercise1Tap, screen: Nav.exeTapExerciseScreen),
              Exercise(title: (v) => v.exercise1DoubleTap, screen: Nav.exeDoubleTapExerciseScreen),
              Exercise(title: (v) => v.exercise1LongPress, screen: Nav.exeLongPressExerciseScreen),
              Exercise(title: (v) => v.exercise1Drag, screen: Nav.exeDragExerciseScreen),
              Exercise(title: (v) => v.exercise1Zoom, screen: Nav.exeZoomExerciseScreen),
              Exercise(title: (v) => v.exercise2Scrolling, screen: Nav.exeScrollingExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === NAV DRAWER
              Text(T(ctx).exercise3Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeNavigationdrawerExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === THE MENU
              Text(T(ctx).exercise4Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeThemenuExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === DIALOGS
              Text(T(ctx).exercise5Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeDialogsExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === Application bars
              Text(T(ctx).exercise6Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeApplicationbarsExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === TABS
              Text(T(ctx).exercise7Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeTabsExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === Buttons and links
              Text(T(ctx).exercise8Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeButtonsandlinksExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === Feedback indicators
              Text(T(ctx).exercise9Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              Exercise(title: (v) => v.exerciseOpen, screen: Nav.exeFeedbackExerciseScreen),
              const Divider(height: 30, color: Colors.transparent),

              /// === Keyboard
              Text(T(ctx).exercise10Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise10Heading1, screen: Nav.exeKeyboardExerciseScreen1),
              // Basic typing
              Exercise(title: (v) => v.exercise10Heading2, screen: Nav.exeKeyboardExerciseScreen2),
              // Delete, Capital letters, enter
              Exercise(title: (v) => v.exercise10Heading3, screen: Nav.exeKeyboardExerciseScreen3),
              // Special characters
              Exercise(title: (v) => v.exercise10Heading4, screen: Nav.exeKeyboardExerciseScreen4),
              const Divider(height: 30, color: Colors.transparent),

              /// === Cursor
              Text(T(ctx).exercise11Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise11Heading1, screen: Nav.exeCursorExerciseScreen1),
              Exercise(title: (v) => v.exercise11Heading2, screen: Nav.exeCursorExerciseScreen2),
              Exercise(title: (v) => v.exercise11Heading3, screen: Nav.exeCursorExerciseScreen3),
              const Divider(height: 30, color: Colors.transparent),

              /// === SHARE
              Text(T(ctx).exercise12Heading, style: Theme.of(ctx).textTheme.headlineMedium),
              const Divider(height: 10, color: Colors.transparent),
              // Open
              Exercise(title: (v) => v.exercise12Heading1, screen: Nav.exeShareExerciseScreen1),
              Exercise(title: (v) => v.exercise12Heading2, screen: Nav.exeShareExerciseScreen2),
              const Divider(height: 30, color: Colors.transparent),

              FilledButton(
                onPressed: () => confirmClearCompleted(ctx),
                child: Text(T(ctx).exerciseClearCompleted),
              ),
              const Divider(height: 20, color: Colors.transparent),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> confirmClearCompleted(BuildContext ctx) async {
    final confirmed = await showDialog<bool>(
      context: ctx,
      builder: (dCtx) => AlertDialog(
        content: Text(T(dCtx).exerciseClearCompletedQuestion),
        actions: [
          TextButton(onPressed: () => Navigator.of(dCtx).pop(false), child: Text(T(dCtx).generalCancel)),
          TextButton(onPressed: () => Navigator.of(dCtx).pop(true), child: Text(T(dCtx).exerciseClearCompletedConfirm)),
        ],
      ),
    );
    if (confirmed == true) AppPrefs().clearCompletedExercises();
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
