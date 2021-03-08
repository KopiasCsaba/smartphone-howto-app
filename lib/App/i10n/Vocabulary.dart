import 'package:flutter/material.dart';

abstract class Vocabulary {
  static Vocabulary of(BuildContext context) {
    return Localizations.of<Vocabulary>(context, Vocabulary);
  }

  String key(TranslationKey k) {
    return k(this);
  }

  String get generalLanguageShort;

  String get generalAppTitle;

  /// General
  String get generalBack;

  String get generalCompleted;

  /// Welcome screen

  String get welcomeTitle;

  String get welcomeContentTitle;

  String get welcomeContent;

  String get exerciseButton;

  String get openCourse;

  /// Exercise screen
  String exerciseCompletedTitle(bool completed);

  String get exerciseClearCompleted;

  String get exerciseTitle;

  String get exerciseContentTitle;

  String get exerciseContent;

  String get exerciseOpen;

  String get exercise1Heading;

  /// == Tap exercise

  String get exercise1Tap;

  String get exercise1Tap_intro;

  String get exercise1Tap_Instruction;

  String get exercise1Tap_BoxText;

  String exercise1Tap_good(int n);

  String get exercise1Tap_TapWrongLongPress;

  String get exercise1Tap_TapWrongDoubleTap;

  /// == Double tap exercise

  String get exercise1DoubleTap;

  String get exercise1DoubleTap_intro;

  String get exercise1DoubleTap_Instruction;

  String get exercise1DoubleTap_BoxText;

  String exercise1DoubleTap_good(int n);

  String get exercise1DoubleTap_TapWrongLongPress;

  String get exercise1DoubleTap_TapWrongSingleTap;

  /// == Long tap exercise
  String get exercise1LongPress;

  String get exercise1LongPress_intro;

  String get exercise1LongPress_Instruction;

  String get exercise1LongPress_BoxText;

  String exercise1LongPress_good(int n);

  String get exercise1LongPress_TapWrongTap;

  String get exercise1LongPress_TapWrongDoubleTap;

  /// == Drag exercise
  String get exercise1Drag;

  String get exercise1Drag_intro;

  String get exercise1Drag_Instruction;

  String get exercise1Drag_BoxText;

  String exercise1Drag_good(int n);

  /// == Zoom exercise
  String get exercise1Zoom;

  String get exercise1Zoom_intro;

  String get exercise1Zoom_Instruction;

  String exercise1Zoom_good(int n);

  String get exercise1Zoom_scale;

  String get exercise1Zoom_rotation;

  String get exercise1Zoom_reset;

  /// == Scrolling exercise

  String get exercise2Scrolling;

  String get exercise2Scrolling_intro;

  String get exercise2Scrolling_instruction1;

  String get exercise2Scrolling_title1;

  String get exercise2Scrolling_instruction2;

  String get exercise2Scrolling_title2;

  String exercise2Scrolling_good1(int n);

  String exercise2Scrolling_good2(int n);

  /// == Navigation drawer exercise
  String get exercise3NavDraw;

  String get exercise3NavDraw_intro;

  String get exercise3NavDraw_instruction1;

  String exercise3NavDraw_good1(int n);

  String get exercise3NavDraw_drawerHeader;

  String exercise3NavDraw_drawerItem(int n);

  /// == The Menu

  String get exercise4Heading;

  String get exercise4TheMenu;

  String get exercise4TheMenu_intro;

  String get exercise4TheMenu_instruction1;

  String exercise4TheMenu_good1(int n);

  String get exercise4TheMenu_photoTitle;

  String getExercise4TheMenuPhotoCardTitle(int n);

  String get exercise4TheMenu_animalsTitle;

  String getExercise4TheMenuAnimalName(int n);

  String getExercise4TheMenu_resultsTitle(int all, int selected);

  List<String> get exercise4TheMenu_appLabels;

  String get exercise4TheMenu_appPopupTitle;

  List<String> get exercise4TheMenu_groupLabels;

  String get exercise2Heading;

  String get exercise3Heading;

  /// == The Dialogs
  String get exercise5Heading;

  String get exercise5Intro;

  String get exercise5_Instruction;

  String exercise5_DialogOpener(int n);

  String get exercise5_Dialog1Title;

  String get exercise5_Dialog1Content;

  String get exercise5_Dialog1OkButton;

  String get exercise5_Dialog1OkCancel;

  String get exercise5_Dialog2Title;

  String get exercise5_Dialog2Content;

  String get exercise5_Dialog2OkButton;

  String exercise5_DialogGood(int n);

  String get exercise5_Dialog2OkButtonMessage;

  /// == APP BARS
  String get exercise6Heading;

  List<String> get exercise6AppBars_Title;

  List<String> get exercise6AppBars_MenuOptions;

  String get exercise6AppBars_Intro;

  String get exercise6AppBars_Instruction;

  String get exercise6AppBars_Step1ButtonTitle;

  String get exercise6AppBars_Step2Heading;

  String get exercise6AppBars_Step2Description;

  String get exercise6AppBars_Step2Back;

  String get exercise6AppBars_Step2BackSnackbar;

  String get exercise6AppBars_Step2Sandwich;

  String get exercise6AppBars_Step3Heading;

  String get exercise6AppBars_Step3Description;

  String get exercise6AppBars_Step3ButtonTitle;

  String get exercise6AppBars_Step4Heading;

  String get exercise6AppBars_Step4Description;

  String get exercise6AppBars_Step4ButtonTitle1;

  String get exercise6AppBars_Step4ButtonTitle2;

  String get exercise6AppBars_Step4ButtonTitle3;

  /// == TABS
  String get exercise7Heading;

  String exercise7Tabs_intro(bool bottom);

  String exercise7Tabs_Instruction1(bool bottom);

  String get exercise7Tabs_Intro2;

  String get exercise7Tabs_Instruction2;

  String get exercise7Tabs_Intro3;

  String get exercise7Tabs_Instruction3;

  String get exercise7Tabs_intro4;

  String exercise7Tabs_DialogGood(int n, bool stateDone);

  /// == BUTTONS
  String get exercise8Heading;

  String get exercise8Tap_intro;

  String get exercise8Tap_Instruction;

  String get exercise8Tap_Intro2;

  String get exercise8Tap_Step2Contained;

  String get exercise8Tap_Step2Outlined;

  String get exercise8Tap_Step2Text;

  String get exercise8Tap_Intro3;

  String get exercise8Tap_Step3Contained;

  String get exercise8Tap_Step3Outlined;

  String get exercise8Tap_Step3Text;

  String exercise8Tap_DialogGood(int n, bool stateDone);

  String get exercise9Heading;

  String get exercise9Feedback_intro;

  String get exercise9Feedback_Instruction;

  String get exercise9Feedback_Intro2;

  String get exercise9Feedback_Step1ProgressIndicatorHeading;

  String exercise9Feedback_LoadingTitle(int n);

  String exercise9Feedback_LoadingTextDefinite(int $elements, int $currentElement);

  String get exercise9Feedback_LoadingTextIndefinite;

  String get exercise9Feedback_Step2AppBar;

  String get exercise9Feedback_Intro3;

  String exercise9Feedback_DialogGood(int n, bool stateDone);

  String get exercise9Feedback_Step2Linear;

  String get exercise9Feedback_Step2Circular;

  String get exercise9Feedback_Step3AppBar;

  String get exercise9Feedback_Step3Linear;

  String get exercise9Feedback_Step3Circular;

  String get exercise9Feedback_Step4SnackBarHeading;

  String get exercise9Feedback_Step4SnackBarIntro;

  String exercise9Feedback_Step4ShowSn(int n);

  String get exercise9Feedback_Step4Sn1Text;

  String get exercise9Feedback_Step4Sn2Text;

  String get exercise9Feedback_Step4Sn2Btn;

  String get exercise10Heading;

  String get exercise10Heading1;

  String get exercise10p1Title;

  String get exercise10p1_Intro;

  String get exercise10p1_Instruction;

  String get exercise10_FieldName;

  String exercise10p1_Good(int open, int close);

  String get exercise10Heading2;

  String get exercise10p2Title;

  String get exercise10p2step1_1_Intro;

  String get exercise10p2step1_1_Instruction;

  String get exercise10p2step1_1_desiredText;

  String get exercise10p2step3_1_Intro;

  String get exercise10p2step3_2_Instruction;

  String get exercise10p2step3_2_desiredText;

  String get exercise10p2step3_1_Instruction;

  String get exercise10p2step3_1_desiredText;

  String get exercise10p2step1_2_Instruction;

  String get exercise10p2step1_2_desiredText;

  String get exercise10p2step2_1_Intro;

  String get exercise10p2step2_1_Instruction;

  String get exercise10p2step2_1_desiredText;

  String get exercise10p2step2_1_baseText;

  String get exercise10p2step2_2_Instruction;

  String get exercise10p2step4_1_Intro;

  String exercise10p2_Good(int tasksDone, int taskCount);

  String get exercise10p2step4_1_Instruction;

  String get exercise10p2step4_1_desiredText;

  String get exercise10p2step4_2_Instruction;

  String get exercise10p2step4_2_desiredText;

  String get exercise10p3Title;

  String get exercise10p3step1_1_Intro;

  String get exercise10p3step1_1_Instruction;

  String get exercise10p3step1_1_desiredText;

  String get exercise10p3step2_1_Intro;

  String get exercise10p3step2_1_Instruction;

  String get exercise10p3step2_1_desiredText;

  String get exercise10Heading3;

  String get exercise10Heading4;

  String get exercise10p4Title => "Pages of the keyboard";

  String get exercise10p4step1_1_Intro => """# Pages
Your keyboard contains quite a few more characters than that you have used already!

We are talking about the ones that did not fit on a single button,
and not even in the alternative sections shown before.

Where are the =, the ^ the { or } characters you might wonder!
Wonder no more, we are going to find them all!

You can switch back and forth between these three pages with three buttons:

 * ?123
 * =\<
 * ABC



Please take your time to understand the following image that visualizes which button leads to which page!

The **green** lines will lead you down the list of pages while
the **red** ones will lead you back!
""";

  String get exercise10p4step1_1_Intro2 => """## Numbers & signs page
Let's exercise the use of the second page, the numbers & signs page!
  """;

  String get exercise10p4step1_1_Instruction => """Type "res_ons_ble" (with the underscores) to the field below!""";

  String get exercise10p4step1_1_desiredText => "res_ons_ble";

  String get exercise10p4step1_2_Instruction => """Type "10€*20€ is 200€!" (with the use of the second page of the kbd.) to the field below!""";

  String get exercise10p4step1_2_desiredText => "10€*20€ is 200€!";

  String get exercise10p4step2_1_Intro2 => """## Symbols
Now let's see what's on the third page!
  """;

  String get exercise10p4step2_1_Instruction => """Type "2*2=4" to the field below!""";

  String get exercise10p4step2_1_desiredText => "2*2=4";

  String get exercise10p4step2_2_Instruction => """Type "20°C = 68°F" to the field below!""";

  String get exercise10p4step2_2_desiredText => "20°C = 68°F";

  String get exercise10p4step2_3_Instruction => """Type "I like apple π!" to the field below!""";

  String get exercise10p4step2_3_desiredText => "I like apple π!";

  String get exercise10p2step3_3_Instruction;

  String get exercise10p2step3_3_desiredText;

  String get exercise10p2Step3_notAvailable;

  String verifiableFormField(bool soFarSoGood) => soFarSoGood == null
      ? ""
      : soFarSoGood == true
          ? "(So far so good!)"
          : "(There is a mismatch already!)";
}

Vocabulary T(BuildContext ctx) {
  return Vocabulary.of(ctx);
}

typedef String TranslationKey(Vocabulary v);
// typedef x Map<String, dynamic>;
