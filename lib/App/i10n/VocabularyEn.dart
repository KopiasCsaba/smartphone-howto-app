import 'Vocabulary.dart';

class VocabularyEn extends Vocabulary {
  String get generalBack => "Back";

  /// Welcome screen
  String get welcomeTitle => "Learn Android";

  String get welcomeContentTitle => "Welcome";

  String get welcomeContent => "I'm glad that you installed this application! You could choose from the following options:";

  String get exerciseButton => "Excercise";

  String get openCourse => "Open course";

  /// Exercise screen
  String exerciseCompletedTitle(bool completed) => completed == true ? " (completed)" : "";

  String get exerciseClearCompleted => "Clear completed exercises";

  String get exerciseTitle => "Exercises";

  String get exerciseContentTitle => "Let's exercise!";

  String get exerciseContent => "The following list of exercises will help you understand the fundamental concepts in android's user interface.";

  String get exerciseOpen => "Open exercise";

  String get exercise1Heading => "1. Gestures";

  String get exercise1p1 => "1.1. Swipe";

  String get exercise1DoubleTap => "1.3. Double tap";

  /// == Tap exercise
  String get exercise1Tap => "1.2. Tap";

  String get exercise1Tap_intro => """The simplest gesture is called a tap. This is the same as a click while referring to your computer, but it happens with your finger instead of your mouse.

Therefore a tap is a single, short touch of the display!
""";

  String get exercise1Tap_Instruction => "Tap 5 times on the square below!";

  String get exercise1Tap_BoxText => "Tap here!";

  String exercise1Tap_TapGood(int n) => "Very good!\nYou have tapped $n times!";

  String get exercise1Tap_TapWrongLongPress => "Oh, that was a long press!";

  String get exercise1Tap_TapWrongDoubleTap => "Uh, that was a double tap!";

  String get exercise1p3 => "1.3. Long tap";

  String get exercise1p4 => "1.4. Zoom";

  String get exercise2Heading => "2. Scrolling";

  String get exercise3Heading => "3. Navigation drawer";

  String get exercise4Heading => "4. The menu ";

  String get exercise5Heading => "5. Dialogs";

  String get exercise6Heading => "6. Application bars";

  String get exercise7Heading => "7. Tabs";

  String get exercise8Heading => "8. Buttons and links";

  String get exercise9Heading => "9. Feedback indicators";

  String get exercise10Heading => "10. Keyboard";
}
