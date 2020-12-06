import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:provider/provider.dart';
import 'App/Constants.dart';
import 'App/Theme.dart';
import 'App/i10n/AppLocalizationsDelegate.dart';
import 'Screens/Exercise/ExerciseScreen.dart';
import 'Screens/Exercises/ApplicationBarsExerciseScreen.dart';
import 'Screens/Exercises/ButtonsAndLinksExerciseScreen.dart';
import 'Screens/Exercises/DialogsExerciseScreen.dart';
import 'Screens/Exercises/DoubleTapExerciseScreen.dart';
import 'Screens/Exercises/DragExerciseScreen.dart';
import 'Screens/Exercises/FeedbackExerciseScreen.dart';
import 'Screens/Exercises/KeyboardExerciseScreen.dart';
import 'Screens/Exercises/LongPressExerciseScreen.dart';
import 'Screens/Exercises/NavigationDrawerExerciseScreen.dart';
import 'Screens/Exercises/ScrollingExerciseScreen.dart';
import 'Screens/Exercises/TabsExerciseScreen.dart';
import 'Screens/Exercises/TapExerciseScreen.dart';
import 'Screens/Exercises/TheMenuExerciseScreen.dart';
import 'Screens/Exercises/ZoomExerciseScreen.dart';
import 'Screens/Welcome/WelcomeScreen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppPrefs().init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AppPrefs()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: themeData,
      initialRoute: Nav.MAIN,
      routes: {
        Nav.MAIN: (BuildContext ctx) => WelcomeScreen(),
        Nav.EXCERCISE: (BuildContext ctx) => ExerciseScreen(),
        Nav.EXC_TAP_EXERCISE_SCREEN: (BuildContext ctx) => TapExerciseScreen(),
        Nav.EXC_LONG_PRESS_EXERCISE_SCREEN: (BuildContext ctx) => LongPressExerciseScreen(),
        Nav.EXC_DOUBLE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => DoubleTapExerciseScreen(),
        Nav.EXC_DRAG_EXERCISE_SCREEN: (BuildContext ctx) => DragExerciseScreen(),
        Nav.EXC_SCROLLING_EXERCISE_SCREEN: (BuildContext ctx) => ScrollingExerciseScreen(),
        Nav.EXC_ZOOM_EXERCISE_SCREEN: (BuildContext ctx) => ZoomExerciseScreen(),
        Nav.EXC_SCROLLING_EXERCISE_SCREEN: (BuildContext ctx) => ScrollingExerciseScreen(),
        Nav.EXC_NAVIGATIONDRAWER_EXERCISE_SCREEN: (BuildContext ctx) => NavigationDrawerExerciseScreen(),
        Nav.EXC_THEMENU_EXERCISE_SCREEN: (BuildContext ctx) => TheMenuExerciseScreen(),
        Nav.EXC_DIALOGS_EXERCISE_SCREEN: (BuildContext ctx) => DialogsExerciseScreen(),
        Nav.EXC_APPLICATIONBARS_EXERCISE_SCREEN: (BuildContext ctx) => ApplicationBarsExerciseScreen(),
        Nav.EXC_TABS_EXERCISE_SCREEN: (BuildContext ctx) => TabsExerciseScreen(),
        Nav.EXC_BUTTONSANDLINKS_EXERCISE_SCREEN: (BuildContext ctx) => ButtonsAndLinksExerciseScreen(),
        Nav.EXC_FEEDBACK_EXERCISE_SCREEN: (BuildContext ctx) => FeedbackExerciseScreen(),
        Nav.EXC_KEYBOARD_EXERCISE_SCREEN: (BuildContext ctx) => KeyboardExerciseScreen(),
      },
      supportedLocales: [
        Locale('en', ''),
      ],
      localizationsDelegates: [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale?.languageCode == locale?.languageCode && supportedLocale?.countryCode == locale?.countryCode) {
            return supportedLocale;
          }
        }
        return supportedLocales?.first;
      },
    );
  }
}
