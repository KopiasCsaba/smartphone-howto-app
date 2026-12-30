import 'package:material_ui/material_ui.dart';

// ignore_for_file: non_constant_identifier_names

enum FeaturedAppLinkType { fDroid, googlePlay }

class FeaturedAppDescription {
  final String name;
  final String label;
  final Map<FeaturedAppLinkType, String> links;

  FeaturedAppDescription(this.name, this.label, this.links);
}

class IconDescription {
  final String name;
  final String description;
  final IconData icon;

  IconDescription(this.name, this.description, this.icon);
}

abstract class Vocabulary {
  static Vocabulary? of(BuildContext context) {
    return Localizations.of<Vocabulary>(context, Vocabulary);
  }

  String key(TranslationKey k) {
    return k(this);
  }

  String get generalLanguageShort => "en";

  String get generalAppTitle => "Smartphone How-To";

  String get generalBack => "Back";

  String get generalRetry => "Retry";

  String get generalCompleted => "Completed";

  /// "1 time", "2 times", ...
  String times(int n) => plural(n, "time", "times");

  /// "1 dialog", "2 dialogs", ...
  String plural(int n, String one, String other) => "$n ${n == 1 ? one : other}";

  /// Welcome screen
  String get welcomeTitle => "Smartphone How-To";

  String get welcomeContentTitle => "Welcome";

  String get welcomeContent => "This free companion app complements our 8+ hour video course, providing a hands-on way to illustrate basic concepts. \n\nWhat would you like to do?";

  String get exerciseButton => "Exercise";

  String get openWebsite => "Enroll in the course";

  /// Exercise screen
  String get exerciseCompletedLabel => "completed";

  String get exerciseClearCompleted => "Clear completed exercises";

  String get exerciseClearCompletedQuestion => "Clear all completed exercises? Their checkmarks will be removed.";

  String get exerciseClearCompletedConfirm => "Clear";

  String get generalCancel => "Cancel";

  String get exerciseTitle => "Exercises";

  String get exerciseContentTitle => "Let's exercise!";

  String get exerciseContent => "The following list of exercises will help you understand the fundamental concepts in Android's user interface. \n \n &nbsp;\n\n Follow along with the video course to get even more explanations about the topics.";

  String get exerciseOpen => "Open exercise";

  String get exercise1Heading => "1. Gestures";

  /// == Tap exercise
  String get exercise1Tap => "1.1. Tap";

  String get exercise1Tap_intro => """The simplest gesture is called a tap. This is the same as a click while referring to your computer, but it happens with your finger instead of your mouse.

Therefore a tap is a single, short touch of the display!""";

  String get exercise1Tap_Instruction => "Tap five times on the square below!";

  String get exercise1Tap_BoxText => "Tap here!";

  String exercise1Tap_good(int n) => "Very good!\nYou have tapped ${times(n)}!";

  String get exercise1Tap_TapWrongLongPress => "Oh, that was a long-press!";

  String get exercise1Tap_TapWrongDoubleTap => "Uh, that was a double-tap!";

  /// == Double-tap exercise
  String get exercise1DoubleTap => "1.2. Double-tap";

  String get exercise1DoubleTap_intro => """This one is also straightforward: as its name implies, it is two single taps right after each other.""";

  String get exercise1DoubleTap_Instruction => "Double-tap five times on the square below!";

  String get exercise1DoubleTap_BoxText => "Double-tap here!";

  String exercise1DoubleTap_good(int n) => "Very good!\nYou have double-tapped ${times(n)}!";

  String get exercise1DoubleTap_TapWrongLongPress => "Oh, that was a long-press!";

  String get exercise1DoubleTap_TapWrongSingleTap => "Uh, that was a single tap!";

  /// == Long-press exercise
  String get exercise1LongPress => "1.3. Long-press";

  String get exercise1LongPress_intro => """This one means a single touch of the screen for a more extended period. The touch should be at least a second long! Remember that a single tap was just about the length of an eye's blink, but this one is at least a second long!""";

  String get exercise1LongPress_Instruction => "Long-press five times on the square below!";

  String get exercise1LongPress_BoxText => "Long-press here!";

  String exercise1LongPress_good(int n) => "Very good!\nYou have long-pressed ${times(n)}!";

  String get exercise1LongPress_TapWrongTap => "Oh, that was a single tap!";

  String get exercise1LongPress_TapWrongDoubleTap => "Uh, that was a double-tap!";

  /// == Drag exercise
  String get exercise1Drag => "1.4. Drag";

  String get exercise1Drag_intro => """Dragging is when you tap and hold, and then you pull with your finger.\n\nJust grab and pull then release!""";

  String get exercise1Drag_Instruction => "Drag the box below five times!";

  String get exercise1Drag_BoxText => "Drag this box!";

  String exercise1Drag_good(int n) => "Very good!\nYou have dragged the box ${times(n)}!";

  /// == Zoom exercise
  String get exercise1Zoom => "1.5. Zoom & rotate";

  String get exercise1Zoom_intro => """Do this with two fingers touching the display simultaneously while changing the distance between your fingers as well as the rotation of your fingers with respect to each other!""";

  String get exercise1Zoom_Instruction => "Rotate the image to be horizontal, and scale it up! Restart when done. Do it five times!";

  String exercise1Zoom_good(int n) => "You have rotated & scaled ${times(n)}!";

  String get exercise1Zoom_scale => "Scale";

  String get exercise1Zoom_rotation => "Rotation";

  String get exercise1Zoom_reset => "Restart";

  /// == Scrolling exercise
  String get exercise2Scrolling => "1.6. Scrolling";

  String get exercise2Scrolling_intro => """When the content - like webpages or lists - is taller or wider than the available screen real estate, there is no way to show the full content at once.""";

  String get exercise2Scrolling_instruction1 => "Scroll to the 30th (last) tile and tap it! The list then jumps back to the start. Do it five times!";

  String get exercise2Scrolling_title1 => "Horizontal scrolling";

  String get exercise2Scrolling_instruction2 => "Do the same again, but this time scroll vertically!";

  String get exercise2Scrolling_title2 => "Vertical scrolling";

  String exercise2Scrolling_good1(int n) => n >= 5 ? "Very good! You have scrolled ${times(n)}!" : "You reached the 30th tile ${times(n)}, ${5 - n} more to go!";

  String exercise2Scrolling_good2(int n) => exercise2Scrolling_good1(n);

  /// == Navigation drawer exercise
  String get exercise3Heading => "2. Navigation drawer";

  String get exercise3NavDraw => "2.1. Navigation drawer";

  String get exercise3NavDraw_intro => """The purpose of the navigation drawer is to let you switch between separate top-level parts of an application.
  
You can open the drawer by tapping on the three horizontal lines!

 ![](resource:assets/description/nav.png#140x140)
""";

  String get exercise3NavDraw_instruction1 => "Open the drawer and select an element five times!";

  String exercise3NavDraw_good1(int n) => "Very good! You did that ${times(n)}!";

  String get exercise3NavDraw_drawerHeader => "Navigation Drawer";

  List<String> exercise3NavDraw_drawerItems = ["Home", "Settings", "Profile", "Photos"];
  List<List<Icon>> exercise3NavDraw_drawerIcons = [
    [const Icon(Icons.home), const Icon(Icons.home_outlined)],
    [const Icon(Icons.settings), const Icon(Icons.settings_outlined)],
    [const Icon(Icons.person), const Icon(Icons.person_outlined)],
    [const Icon(Icons.browse_gallery), const Icon(Icons.browse_gallery_outlined)],
  ];

  String exercise3NavDraw_drawerItem(int n) => n < exercise3NavDraw_drawerItems.length ? exercise3NavDraw_drawerItems[n] : "Menu #$n";

  List<Icon> exercise3NavDraw_drawerIcon(int n) => n < exercise3NavDraw_drawerIcons.length ? exercise3NavDraw_drawerIcons[n] : [const Icon(Icons.widgets), const Icon(Icons.widgets_outlined)];

  String exercise3NavDraw_onTap(String s) => "Good job! You have selected '$s'!";

  /// == The Menu

  String get exercise4Heading => "3. The menu";

  String get exercise4TheMenu => "3.1. The menu";

  String get exercise4TheMenu_intro => """When you see an icon with three vertical dots, that usually means that you can open a menu right there to do or change something!

These menus let you select from multiple options relating to the app or a part of an application. 

 ![](resource:assets/description/menu.png#140x140)
""";

  String get exercise4TheMenu_instruction1 => "Find all five menus ( ⋮ ), and use them! One of them is tricky, think out of the box and look around very carefully, to find it!";

  String get exercise4TheMenu_photoTitle => "Seasons";

  String getExercise4TheMenuPhotoCardTitle(int n) => ["☀️️ Summer", "❄️️ Winter"][n];

  String get exercise4TheMenu_animalsTitle => "Animals";

  String getExercise4TheMenuAnimalName(int n) => ["🐕 Dog", "🐈 Cat"][n];

  List<String> get exercise4TheMenu_groupLabels => ["Like", "Dislike", "~Uncertain", "It depends"];

  List<String> get exercise4TheMenu_appLabels => ["Feeling good", "Feeling awesome", "Feeling marvelous", "Feeling okay"];

  String get exercise4TheMenu_appPopupTitle => "😊 Mood (this is tricky!)";

  String getExercise4TheMenu_resultsTitle(int all, int selected) => "Results ($selected/$all)";

  String get exercise5Heading => "4. Dialogs";

  String get exercise5Intro => """A dialog is a window that appears in front of an app’s content to provide important information or require you to do something.

When a dialog opens, it blocks the interaction with everything else in the app, interrupting its usage.

You can often dismiss these by tapping on the darkened area, but sometimes, you are required to press one of the options provided to you.
""";

  String get exercise5_Instruction => "Open the following dialogs, and read them!";

  String exercise5_DialogOpener(int n) => "Open dialog #$n";

  String get exercise5_Dialog1Title => "Basic dialog";

  String get exercise5_Dialog1Content => "This is now above everything. You should do something with it. In this case, you can press two buttons to get out of here. Feel free to do that!";

  String get exercise5_Dialog1OkButton => "OK";

  String get exercise5_Dialog1OkCancel => "CANCEL";

  String get exercise5_Dialog2Title => "Information dialog";

  String get exercise5_Dialog2Content => """This dialog has one button, but try to close it without pushing that button!
Do you see the darkened area around this dialog?

Tap on it to close this dialog!""";

  String get exercise5_Dialog2OkButton => "OK";

  String get exercise5_Dialog2OkButtonMessage => "Close this dialog by tapping outside of it!";

  String exercise5_DialogGood(int n) => "You have opened and closed ${plural(n, "dialog", "dialogs")}!";

  String get exercise6Heading => "5. Application bars";

  List<String> get exercise6AppBars_Title => ["> This is the APP BAR <", "> YES! <"];

  List<String> get exercise6AppBars_MenuOptions => ["Like", "About", "Share"];

  String get exercise6AppBars_Intro => "The thick bar on the top of the application is the app bar.";

  String get exercise6AppBars_Instruction => "Execute all of the following options!";

  String get exercise6AppBars_Step1ButtonTitle => "Show me the app bar!";

  String get exercise6AppBars_Step2Heading => "The left side";

  String get exercise6AppBars_Step2Description => """The leftmost side of the app bar could have two functions:
1: If it is a back-pointing arrow (<-), it will navigate back to the previous screen.
2: If it is a "sandwich" (☰), then it will open the navigation drawer!

Press the following buttons, and tap on the left side of the app bar in both cases!""";

  String get exercise6AppBars_Step2Back => "Show the \"Navigate back\" (<-) version!";

  String get exercise6AppBars_Step2BackSnackbar => "If this weren't a demo, the previous page would have popped back!";

  String get exercise6AppBars_SnackbarForHeartAction => "Glad you liked it!";

  String get exercise6AppBars_SnackbarForInfoAction => "This would show some information on a real-world application!";

  String get exercise6AppBars_SnackbarForMenuAction => "This is an example menu element!";

  String get exercise6AppBars_Step2Sandwich => "Show the \"Navigation drawer\" (☰) version!";

  String get exercise6AppBars_Step3Heading => "In between";

  String get exercise6AppBars_Step3Description => """In the center of the app bar, you can see a title. This title is usually the title of the current screen, or even the title of the app.
This helps you to always know where you are inside the application.""";

  String get exercise6AppBars_Step3ButtonTitle => "Change the title!";

  String get exercise6AppBars_Step4Heading => "On the right side";

  String get exercise6AppBars_Step4Description => """The right side may be empty. But it may contain icons or a menu.

Press the following buttons, and tap on the right-side icons and menus! (No real action is going to be executed)""";

  String get exercise6AppBars_Step4ButtonTitle1 => "Show me some icons!";

  String get exercise6AppBars_Step4ButtonTitle2 => "Show me a menu!";

  String get exercise6AppBars_Step4ButtonTitle3 => "Show me both!";

  /// === TABS
  String get exercise7Heading => "6. Tabs";

  String exercise7Tabs_intro(bool bottom) => """What you see now on the ${bottom ? "bottom" : "top"} is a classic navigation element that is called tabs.

This element is similar to the actual paper-based posting tray. There are multiple pages marked with their own label.

It works very quickly. Just tap on any of the titles ${bottom ? "at the bottom" : "at the top"} and the corresponding view will appear!
""";

  String exercise7Tabs_Instruction1(bool bottom) => "Tap through all the tabs ${bottom ? "below" : "above"} and read the instructions in them to complete this exercise!";

  String get exercise7Tabs_Intro2 => "Now, the tab bar can be under or above the content that is changing.";

  String get exercise7Tabs_Instruction2 => "Change tab bar position";

  String get exercise7Tabs_Intro3 => "You can switch between tabs by swiping to the left or right!";

  String get exercise7Tabs_Instruction3 => "Swipe left or right here, or anywhere inside this view!";

  String get exercise7Tabs_intro4 => """ Very good! """;

  String exercise7Tabs_DialogGood(int n, bool stateDone) => "You have visited ${stateDone ? "all " : ""}${plural(n, "tab", "tabs")}!";

  /// == BUTTONS

  String get exercise8Heading => "7. Buttons";

  String get exercise8Tap_intro => """Buttons are part of almost everything digital. You can press them to execute some action, like switching to a different part of an app, sending in some comments, and so on.

You have probably already met them, but still, let's spend some time understanding what they can look like.

""";

  String get exercise8Tap_Instruction => "Read the description of every button that you will see below and press every one of them!";

  String get exercise8Tap_Intro2 => """Buttons can have a wide range of designs, but there are three main looks that they might have.
  
The reason for all this is the question of emphasis. The design of a button reveals how important the executed function is.
  """;

  String get exercise8Tap_Step2Contained => "Contained button";

  String get exercise8Tap_Step2Outlined => "Outlined button";

  String get exercise8Tap_Step2Text => "Text button";

  String get exercise8Tap_Intro3 => "Buttons can be disabled. This means that for some reason, you cannot press the button.";

  String get exercise8Tap_Step3Contained => "Contained disabled button";

  String get exercise8Tap_Step3Outlined => "Outlined disabled button";

  String get exercise8Tap_Step3Text => "Text disabled button";

  String exercise8Tap_DialogGood(int n, bool stateDone) => "You have pushed ${stateDone ? "all " : ""}${plural(n, "button", "buttons")}!";

  String get exercise9Heading => "8. Feedback indicators";

  String get exercise9Feedback_intro => """Let's see the different ways applications use to provide feedback to you!

Feedback might be given to inform you that something is loading, or processing is in progress.

""";

  String get exercise9Feedback_Instruction => "Read the description of every section that you see below this, and check out every feedback indicator!";

  String get exercise9Feedback_Step1ProgressIndicatorHeading => "Progress Indicator";

  String get exercise9Feedback_Intro2 => """Some apps might show some animation which will indicate that something is in progress!
  
Let's see a few examples!

""";

  String get exercise9Feedback_Step2AppBar => "App bar loading indicator";

  String get exercise9Feedback_Step2Linear => "Linear loading indicator";

  String get exercise9Feedback_Step2Circular => "Circular loading indicator";

  String get exercise9Feedback_Intro3 => """
The previous examples provided enough information to guess how long the process will last roughly.
This was because they contained some steadily increasing animation and an informative label.  

But sometimes, it is not possible to know how long a process will last.
In this situation, these animations are "indefinite", and you can only hope that they will finish soon.

Here are a few examples of this!
""";

  String get exercise9Feedback_Step3AppBar => "Indefinite app bar loading indicator";

  String get exercise9Feedback_Step3Linear => "Indefinite linear loading indicator";

  String get exercise9Feedback_Step3Circular => "Indefinite circular loading indicator";

  /// The order should be equal to loading_indicators.dart:LoadingIndicatorType
  String exercise9Feedback_LoadingTitle(int n) => [
        "Indef. circular indicator",
        "Indef. linear indicator",
        "Indef. app bar indicator",
        "Circular indicator",
        "Linear indicator",
        "App bar indicator",
      ][n];

  String exercise9Feedback_LoadingTextDefinite(int elements, int currentElement) => "Processing strawberries...\n$currentElement of $elements done";

  String get exercise9Feedback_LoadingTextIndefinite => "Please wait while processing fruits...";

  String exercise9Feedback_DialogGood(int n, bool stateDone) => "You have seen ${stateDone ? "all " : ""}${plural(n, "indicator", "indicators")}!";

  String get exercise9Feedback_Step4SnackBarHeading => "Snackbars";

  String get exercise9Feedback_Step4SnackBarIntro => """Snackbars are little, non-interruptive notifications.
They appear near the bottom of the screen, above everything else.

Snackbars usually contain low-priority but useful information.
""";

  String exercise9Feedback_Step4ShowSn(int n) => "Show Snackbar #$n";

  String get exercise9Feedback_Step4Sn1Text => "This is a snackbar. This will disappear in 10 seconds!";

  String get exercise9Feedback_Step4Sn2Text => "Sometimes snackbars provide an action button, just like this one!";

  String get exercise9Feedback_Step4Sn2Btn => "CLOSE";

  String get exercise10Heading => "9. Keyboard";

  String get exercise10Heading1 => "9.1. Opening and closing the keyboard";

  String get exercise10p1Title => exercise10Heading1;

  String get exercise10p1_Intro => """The keyboard is the primary way of input on your device.  
There is no select button or command to open it,
but the keyboard will **open** automatically when you need it!

The system knows that you'll need the keyboard, whenever
you tap into any text field!

To **open** the keyboard, tap into the text field below!     
          

To **close** the keyboard, tap the **down arrow** under the keyboard,
or go **back** with your device's back button or gesture!
   ![](resource:assets/keyboard/open/kbdclose.gif#240x256)
   
   """;

  String get exercise10p1Back => "Return to the exercises";

  String get exercise10p1_Instruction => """Open and close the keyboard five times!""";

  String get exercise10_FieldName => """Message""";

  String exercise10p1_Good(int open, int close) => "Keyboard opened ${times(open)} and closed ${times(close)}!";

  String get exercise10Heading2 => "9.2. Basic typing";

  String get exercise10p2Title => exercise10Heading2;

  String get exercise10p2step1_1_Intro => """# 1) Typing
Now you know how to open the keyboard.
  
By simply pressing on the keyboard's buttons, you can insert characters!

Let's exercise some typing!
""";

  String get exercise10p2step1_1_Instruction => """
Open the keyboard by tapping into the field, and type in: "**hello**"! """;

  String get exercise10p2step1_1_desiredText => "hello";

  String get exercise10p2step1_2_Instruction => """
Type "**interdisciplinary**" into the field below! """;

  String get exercise10p2step1_2_desiredText => "interdisciplinary";

  String get exercise10p2step2_1_Intro => """# 2) Deleting
Oftentimes you might want to delete characters,
for example, when you made a typo!

To delete characters, you need to use the backspace button, which looks like this:

   ![](resource:assets/keyboard/longpress/output_delete_en.png#100x100)
  
You can press it once, to delete a single character, or you can long-press it,
to keep deleting the characters!
""";

  String get exercise10p2step2_1_Instruction => """Now let's delete the text from the field below!""";

  String get exercise10p2step2_1_desiredText => "";

  String get exercise10p2step2_1_baseText => "Delete this whole sentence!";

  String get exercise10p2step3_1_Intro => """# 3) Alternative characters
Many characters
have an alternate character in their corner.
  
   ![](resource:assets/keyboard/longpress/longpress_hl_en.png#100x100)
   
   
   ![](resource:assets/keyboard/longpress/longpress_hl2_en.png#300x100)
  
If you need to type that character, **long-press** on that letter instead of just simply tapping on it!
""";

  String get exercise10p2step3_1_Instruction => """Type a full smiley, this: "**:-)**" into the following text field! """;

  String get exercise10p2step3_1_desiredText => ":-)";

  String get exercise10p2step3_2_Instruction => """Type in "**1001*2002+30?**" into the field below! """;

  String get exercise10p2step3_2_desiredText => "1001*2002+30?";

  String get exercise10p2step3_3_Instruction => """Type in "**123456**" into the field below! """;

  String get exercise10p2step3_3_desiredText => "123456";

  String get exercise10p2Step3_notAvailable => "I don't have those!";

  String get exercise10p2step4_1_Intro => """# 4) Even more alternative characters

Sometimes there is more than one alternate character available!

In this situation, you need to keep your finger down, and drag it above the one that you want to insert, and release it when your finger is above that character!

Just like this:

![](resource:assets/keyboard/longpress/output_spec_vid.gif#200x100)


As you see, you can find a lot of punctuation marks under the dot (.) button!


Depending on your language, you might want to type some accented version of a character,
such as 
 * a -> á
 * o -> ó/ö/ő 


In this case, you need to long-press the appropriate "base" letter:

![](resource:assets/keyboard/longpress/output_char9_en.png#300x100)
   
or:

![](resource:assets/keyboard/longpress/output_chara_en.png#300x100)
  

""";

  String get exercise10p2step4_1_Instruction => """Type "**johndoe@example.com**" into the following text field! """;

  String get exercise10p2step4_1_desiredText => "johndoe@example.com";

  String get exercise10p2step4_2_Instruction => """Type in "**a/b/c**" into the field below! """;

  String get exercise10p2step4_2_desiredText => "a/b/c";

  String exercise10p2_Good(int tasksDone, int taskCount) => tasksDone == taskCount ? "You have completed all the tasks!" : "You have completed $tasksDone/$taskCount tasks!";

  String get exercise10p3Title => exercise10Heading3;

  String get exercise10p3step1_1_Intro => """# 1) Space
The first special button we'll check out here now is the space bar!
  
This is very simple. Usually, it is in the middle of the bottom row!

![](resource:assets/keyboard/specials/output_spacebar_en.png)

With this, you can insert a space between words!
  
""";

  String get exercise10p3step1_1_Instruction => """Type "**what a wonderful world**" into the field below! """;

  String get exercise10p3step1_1_desiredText => "what a wonderful world";

  String get exercise10p3step2_1_Intro => """# 2) Capital letters
On the left-hand side, there is an upwards pointing arrow, which is the shift key.

If you press it once, the next letter you type will be CAPITAL.

See it in action here:

![](resource:assets/keyboard/specials/shift.gif)
 
""";

  String get exercise10p3step2_1_Instruction => """Type "**Parrots are BEAUTIFUL!**" into the field below! """;

  String get exercise10p3step2_1_desiredText => "Parrots are BEAUTIFUL!";

  String get exercise10Heading3 => "9.3. Special buttons";

  String get exercise10Heading4 => "9.4. Pages of the keyboard";

  String get exercise10p4Title => exercise10Heading4;

  String get exercise10p4step1_1_Intro => """# Pages
Your keyboard contains quite a few more characters than you have used already!

We are talking about the ones that did not fit on a single button,
and not even in the alternative sections shown before.

Where are the =, the ^, the { or } characters, you might wonder!
Wonder no more, we are going to find them all!

You can switch back and forth between these three pages with three buttons:

 * `?123`
 * `=\\<`
 * `ABC`



Please take your time to understand the following image that visualizes which button leads to which page!

The **green** lines will lead you down the list of pages while
the **red** ones will lead you back!
""";

  String get exercise10p4step1_1_Intro2 => """## Numbers & signs page
Let's exercise the use of the second page, the numbers & signs page!
  """;

  String get exercise10p4step1_1_Instruction => """Type "**res_ons_ble**" (with the underscores) into the field below!""";

  String get exercise10p4step1_1_desiredText => "res_ons_ble";

  String get exercise10p4step1_2_Instruction => """Type "**10€*20€ is 200€!**" into the field below! (You will find the € sign on the third page, behind the `=\\<` button.)""";

  String get exercise10p4step1_2_desiredText => "10€*20€ is 200€!";

  String get exercise10p4step2_1_Intro2 => """## Symbols
Now let's see what's on the third page!
  """;

  String verifiableFormField(bool? soFarSoGood, bool useStillError) => soFarSoGood == null
      ? ""
      : soFarSoGood == true
          ? "(So far so good!)"
          : useStillError
              ? "(It's not quite matching yet)"
              : "(There is a mismatch already!)";

  String get exercise10p4step2_1_Instruction => """Type "**2*2=4**" into the field below!""";

  String get exercise10p4step2_1_desiredText => "2*2=4";

  String get exercise10p4step2_2_Instruction => """Type "**20°C = 68°F**" into the field below!""";

  String get exercise10p4step2_2_desiredText => "20°C = 68°F";

  String get exercise10p4step2_3_Instruction => """Type "**I like apple π!**" into the field below!""";

  String get exercise10p4step2_3_desiredText => "I like apple π!";

  String get exercise11Heading => "10. Cursor";

  String get exercise11Heading1 => "10.1. Placement of the cursor";

  String get exercise11Heading2 => "10.2. Selecting text";

  String get exercise11Heading3 => "10.3. Copy & Paste";

  String get exercise11p1step1_1_Intro => """# Cursor position
  
When you tap inside a text field, a small vertical line will appear in it. That is the cursor.
  
The cursor signifies where your keyboard actions (insert or delete) will take place!
  
It will be placed wherever you tap inside a given text. If you want to put the cursor between two letters, just tap there, and check where the cursor appears!
If it appeared on the wrong spot, tap again and again until you get it right!
  """;

  String get exercise11p1step1_1_Instruction => "The following sentence has 4 missing characters! Insert them in the correct positions!";

  String get exercise11p1step1_1_initialValue => "Te sky is bue! Te grass is gren!";

  String get exercise11p1step1_1_desiredText => "The sky is blue! The grass is green!";

  String get exercise11p1step1_2_Instruction => "Delete both \"**FOOBAR**\" words from the following sentence, leaving a single space between the remaining words!";

  String get exercise11p1step1_2_initialValue => "There is a FOOBAR table with a red FOOBAR cloth on it!";

  String get exercise11p1step1_2_desiredText => "There is a table with a red cloth on it!";

  String get exercise11p2step1_1_Intro => """# 1) Initiating a selection
    
In the previous exercise, we've seen how to put the cursor anywhere inside of an existing text.
Now, to select a word, you need to double-tap on it! Or if you prefer, you can long-press on it too!

When you select a word, it will look like this!
![](resource:assets/keyboard/selection/selection.png#300x100)
  
  """;

  String get exercise11p2step1_1_Instruction => "Select the word \"**melon**\" in the following sentence!";

  String get exercise11p2step1_1_initialValue => "My favorite fruits are: banana, melon, apple, orange!";

  String get exercise11p2step1_1_desiredSelection => "melon";

  String get exercise11p2step1_2_Instruction => "Select the word \"**Android**\" in the following sentence!";

  String get exercise11p2step1_2_initialValue => "I'm learning the Android operating system!";

  String get exercise11p2step1_2_desiredSelection => "Android";

  String selectionCheckingInputSelectedText(String? text) => text == null ? "" : "Current selection: '$text'";

  String get exercise11p2step2_1_Intro => """# 2) Changing the selection
    
When you start the selection mode, two blobs appear at the beginning and the end of the selection.

You can drag those around to modify the selection!

![](resource:assets/keyboard/selection/selection_2_mod.png#300x100)

  """;

  String get exercise11p2step2_1_Instruction => "Select the section \"**beautiful creatures**\" in the following sentence!";

  String get exercise11p2step2_1_initialValue => "Butterflies are beautiful creatures";

  String get exercise11p2step2_1_desiredSelection => "beautiful creatures";

  String get exercise11p2step2_2_Instruction => "Select the section \"**ing, snow**\" in the following sentence!";

  String get exercise11p2step2_2_initialValue => "Winter sports: skiing, snowboarding, sledding.";

  String get exercise11p2step2_2_desiredSelection => "ing, snow";

  String get exercise11p3step1_1_Intro => """# Copy & Paste
   
It often happens that you want to copy one piece of text from one place to another.

Typing it again and again would be tedious, so there is a different solution!

You can copy the selected text into an "invisible pocket", and you can paste from there into anywhere else!

 1. Select the section that you need:
![](resource:assets/keyboard/copypaste/copy.png#300x100)
 1. Press the "**COPY**" button in the small menu above the selection!
 1. Long-press into the field where you want to paste
 1. Select "**PASTE**" from the appearing menu
![](resource:assets/keyboard/copypaste/paste.png#200x200)
    
  """;

  String get exercise11p3step1_1_Instruction => "**SELECT & COPY** the word \"**melon**\" in the following sentence!";

  String get exercise11p3step1_1_initialValue => "My favorite fruits are: banana, melon, apple, orange!";

  String get exercise11p3step1_1_Instruction2 => "**PASTE** into the field below:";

  String get exercise11p3step1_1_desiredSelection => "melon";

  String get exercise11p3step2_1_Instruction => "**SELECT & COPY** the section \"**breezes through**\" in the following sentence!";

  String get exercise11p3step2_1_initialValue => "Fresh air breezes through the park.";

  String get exercise11p3step2_1_Instruction2 => "**PASTE** into the field below:";

  String get exercise11p3step2_1_desiredSelection => "breezes through";

  String get exercise12Heading => "11. Share";

  String get exercise12Heading1 => "11.1. Sharing into applications";

  String get exercise12Heading2 => "11.2. Receiving shared data";

  String get exercise12p1step1_1_Intro => """# Sharing content
 
Any application might offer to share data with other applications.
* A messaging app might share text or images
* A gallery application might share photos
* A browser might share internet addresses

and so on.

This exercise will show you how the system and different apps will react if you share different kinds of information with them!

The universal sign for sharing on Android is this:
![](resource:assets/share/share.png)

When you see this icon, that means that you can share the related content!
  """;

  String get exercise12p1step1_1_Instruction => "The following list contains different types of content, let's share them all! Feel free to send them as text messages, email messages or IM messages to your friends & family!";

  String get exercise12SharingText => "Sharing text";

  String get exercise12Text => "I'm learning to use my Android device with https://smartphonehowto.com!";

  String get exercise12Text2 => "Over the mountains and the sea,\nYour river runs with love for me.";

  String get exercise12Text3 => "https://smartphonehowto.com";

  String get exercise12SharingImage => "Sharing photos";

  String getExercise12TheMenuPhotoCardTitle(int n) => ["☀️️ Summer", "❄️️ Winter"][n];

  String get exercise12ImgShare1Text => "Winter is awesome!";

  String get exercise12shareLabels1share => "Share";

  List<String> get exercise12shareLabels1 => ["~Delete~", "~Rename~", exercise12shareLabels1share];

  String get exercise12ImgShare2Text => "Summer is marvelous!";

  String get exercise12ShareFile => "Share files";

  String get exercise12PdfShareText => "This is a PDF file!";

  String get exercise12p2step1_1_Intro => """# Receiving shared content
  
This lesson is the opposite of the previous one. Now this application is
waiting for you to share some content with it!
 
When you share something, choose this application, and you'll be redirected here again!

   ![](resource:assets/share/share.gif#240x240)
  """;

  String get exercise12p2step1_1_Instruction => """Open other applications, and share content from them with this application!  
  
Examples:
 * Open a website and share its address. 
 * Highlight something on a website, and share it!
 * Open an image, and share it!
 * Select a file in the Files app and share it!
 * Open a message, and share it!
  
Do this five times!

(If you run out of ideas, you can repeat the same share action.)
  """;

  String get exercise12p2_nothingShared => "Nothing is shared with this app yet.";

  String get exercise12p2_shareMore => "Share something from another app to see it here.";

  String get exercise12p2_unreadable => "Sorry, this app could not open what you shared. Please try again, or share something else, for example a photo from your gallery.";

  String get exercise12p2_sharedFilesHeadline => "Shared files\n";

  String get exercise12p2_sharedTextHeadline => "Shared content\n";

  String exercise12formatIncomingUnknownFile(String fileName, String type) => "* $type: $fileName";

  String exercise12p2__Good(int tasksDone, int taskCount) => "You have shared content with this app ${times(tasksDone)}! ${taskCount - tasksDone > 0 ? "${taskCount - tasksDone} more to go!" : ""}";

  String get exercise12p2_incomingData => "Incoming content";

  String get featuredAppsButton => "Study featured apps";

  String get featuredAppsTitle => "Featured apps";

  String get featuredAppsContent => """These applications are featured in the course, each has a lesson on how to use them. 
  

Tap on the "Get it on..." badges to install them.""";

  List<FeaturedAppDescription> get featuredApps => [
        FeaturedAppDescription(
          "Firefox",
          "Internet browser",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/org.mozilla.fennec_fdroid",
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=org.mozilla.firefox",
          },
        ),
        FeaturedAppDescription(
          "Google Maps",
          "Map & Navigation",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=com.google.android.apps.maps",
          },
        ),
        FeaturedAppDescription(
          "Google Mail",
          "E-Mail",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=com.google.android.gm",
          },
        ),
        FeaturedAppDescription(
          "YouTube",
          "Video sharing platform",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/search?q=youtube",
          },
        ),
        FeaturedAppDescription(
          "Telegram",
          "Instant messaging & video calls",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=org.telegram.messenger",
          },
        ),
        FeaturedAppDescription(
          "Messenger",
          "Text and Video Chat for Free",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=com.facebook.orca",
          },
        ),
        FeaturedAppDescription(
          "Viber Messenger",
          "Free Video Calls & Group Chats",
          {
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=com.viber.voip",
          },
        ),
        FeaturedAppDescription(
          "NewPipe",
          "Lightweight YouTube frontend",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/org.schabi.newpipe/",
          },
        ),
        FeaturedAppDescription(
          "Fossify Gallery",
          "Video & Photo Manager & Editor",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/org.fossify.gallery/",
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=org.fossify.gallery",
          },
        ),
        FeaturedAppDescription(
          "Send Reduced",
          "Resize images easily",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/mobi.omegacentauri.SendReduced/",
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=mobi.omegacentauri.SendReduced",
          },
        ),
        FeaturedAppDescription(
          "Material flashlight",
          "Easy-to-use flashlight",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/co.garmax.materialflashlight/",
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=co.garmax.materialflashlight",
          },
        ),
        FeaturedAppDescription(
          "AdAway",
          "Advertisement blocker",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/org.adaway/",
          },
        ),
        FeaturedAppDescription(
          "DiskUsage",
          "Visual storage space usage inspector",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/com.google.android.diskusage/",
          },
        ),
        FeaturedAppDescription(
          "MuPDF",
          "Lightweight PDF & E-Book reader",
          {
            FeaturedAppLinkType.fDroid: "https://f-droid.org/packages/com.artifex.mupdf.viewer.app/",
            FeaturedAppLinkType.googlePlay: "https://play.google.com/store/apps/details?id=com.artifex.mupdf.viewer.app",
          },
        ),
      ];

  String get iconsListButton => "Study common icons";

  String get commonIconsTitle => "Common icons";

  String get commonIconsContent => """This is a reference for commonly used icons.""";

  List<IconDescription> get commonIconDescriptions => [
        IconDescription("More options", "Three vertical dots. This usually opens a small menu containing more options.", Icons.more_vert),
        IconDescription("Menu", "Three horizontal bars. This opens the navigation drawer on the left.", Icons.menu),
        IconDescription("Trash", "Pressing this will delete or remove the current element or the selected elements.", Icons.delete),
        IconDescription("Refresh", "Reload or refresh. E.g. a webpage.", Icons.refresh),
        IconDescription("Checkmark", "Finish or apply something. Also it might mean that something is selected.", Icons.done),
        IconDescription("Download", "Download something. E.g. a file.", Icons.get_app),
        IconDescription("Help", "Opens up the manual or lets you contact support.", Icons.help),
        IconDescription("Settings", "Open the settings of the application or the system.", Icons.settings),
        IconDescription("Favourite", "Mark something as favourite. E.g. a contact of yours.", Icons.star_rate),
        IconDescription("Send", "Send or publish something. E.g. a text message or a post.", Icons.send),
        IconDescription("Cloud", "Connection to an online service.", Icons.cloud),
        IconDescription("Share", "Share something with other applications.", Icons.share),
        IconDescription("Contacts", "Contacts list.", Icons.contacts),
        IconDescription("Search", "Find what you are looking for.", Icons.search),
        IconDescription("Back", "Go back to the previous app or page.", Icons.arrow_back_rounded),
        IconDescription("WiFi", "WiFi internet connection.", Icons.wifi),
        IconDescription("GSM", "Cellular connection.", Icons.signal_cellular_4_bar),
        IconDescription("Message", "A text message.", Icons.message),
        IconDescription("Missed call", "You have missed a call.", Icons.phone_missed),
        IconDescription("Bluetooth", "Bluetooth.", Icons.bluetooth),
        IconDescription("Calendar", "Calendar.", Icons.calendar_today),
        IconDescription("Alarm", "An alarm is set, or the symbol for setting an alarm.", Icons.alarm),
        IconDescription("Airplane mode", "Indicates or enables airplane mode, which turns off mobile network connections. Wi-Fi and Bluetooth can be turned back on.", Icons.airplanemode_active),
        IconDescription("Microphone", "Symbolizes a microphone. Usually it starts voice input, for example to dictate text instead of typing it.", Icons.mic),
        IconDescription("Edit", "Enables you to edit the selected piece of content.", Icons.edit),
        IconDescription("Close", "Close the current view.", Icons.close),
      ];

  static const int welcomeMenuLabelFeedbackIndex = 0;
  static const int welcomeMenuLabelAboutIndex = 1;

  List<String> get welcomeMenuLabels {
    List<String> l = List.filled(2, "");
    l[welcomeMenuLabelAboutIndex] = "About";
    l[welcomeMenuLabelFeedbackIndex] = "Send feedback";
    return l;
  }

  String get welcomeLicenseText => "Free software, licensed under the GNU GPL v3 or later. The names and logos of third-party products and companies shown in the application are the property of their respective owners and may also be trademarks.";

  String get welcomeLicenseWebsite => "https://smartphonehowto.com";

  String get licensesTitle => "Licenses";

  String get licensesPhotosHeading => "Photos";

  String get licensesPhotosIntro => "The photos below come from Pixabay. They were published there before 9 January 2019, so under section 4 of the Pixabay terms they are in the public domain (CC0). Credit is not required, but we are glad to give it.";

  String get licensesCc0 => "CC0 1.0 public domain dedication";

  String get licensesPixabayTerms => "Pixabay terms, section 4";

  String licensesPhotoBy(String author) => "Photo by $author";

  String get licensesPhotoSource => "Source on Pixabay";

  String get licensesSoftwareHeading => "Software";

  String get licensesSoftwareButton => "Open-source licenses";

  String noBrowser(String url) => "No browser found to open $url";
}

Vocabulary T(BuildContext ctx) {
  return Vocabulary.of(ctx)!;
}

typedef TranslationKey = String Function(Vocabulary v);
