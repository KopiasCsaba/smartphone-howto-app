import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Screens/Exercises/LoadingIndicators.dart';
import 'package:learn_android/Screens/Exercises/ShareExercise1.dart';
import 'package:provider/provider.dart';
import 'App/Constants.dart';
import 'App/Theme.dart';
import 'App/i10n/AppLocalizationsDelegate.dart';
import 'App/i10n/Vocabulary.dart';
import 'Screens/Exercise/ExerciseScreen.dart';
import 'Screens/Exercises/ApplicationBarsExerciseScreen.dart';
import 'Screens/Exercises/ButtonsAndLinksExerciseScreen.dart';
import 'Screens/Exercises/CursorExerciseScreen1.dart';
import 'Screens/Exercises/CursorExerciseScreen2.dart';
import 'Screens/Exercises/CursorExerciseScreen3.dart';
import 'Screens/Exercises/DialogsExerciseScreen.dart';
import 'Screens/Exercises/DoubleTapExerciseScreen.dart';
import 'Screens/Exercises/DragExerciseScreen.dart';
import 'Screens/Exercises/FeedbackExerciseScreen.dart';
import 'Screens/Exercises/KeyboardExerciseScreen1.dart';
import 'Screens/Exercises/KeyboardExerciseScreen2.dart';
import 'Screens/Exercises/KeyboardExerciseScreen3.dart';
import 'Screens/Exercises/KeyboardExerciseScreen4.dart';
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
      onGenerateTitle: (context) => T(context).generalAppTitle,
      theme: themeData,
      initialRoute: Nav.MAIN,
      onGenerateRoute: (RouteSettings rs) {
        print('build route for ${rs.name}');
        var routes = {
          Nav.MAIN: (BuildContext ctx) => WelcomeScreen(),
          Nav.EXERCISE: (BuildContext ctx) => ExerciseScreen(),
          Nav.EXE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => TapExerciseScreen(),
          Nav.EXE_LONG_PRESS_EXERCISE_SCREEN: (BuildContext ctx) => LongPressExerciseScreen(),
          Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => DoubleTapExerciseScreen(),
          Nav.EXE_DRAG_EXERCISE_SCREEN: (BuildContext ctx) => DragExerciseScreen(),
          Nav.EXE_ZOOM_EXERCISE_SCREEN: (BuildContext ctx) => ZoomExerciseScreen(),
          Nav.EXE_SCROLLING_EXERCISE_SCREEN: (BuildContext ctx) => ScrollingExerciseScreen(),
          Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN: (BuildContext ctx) => NavigationDrawerExerciseScreen(),
          Nav.EXE_THEMENU_EXERCISE_SCREEN: (BuildContext ctx) => TheMenuExerciseScreen(),
          Nav.EXE_DIALOGS_EXERCISE_SCREEN: (BuildContext ctx) => DialogsExerciseScreen(),
          Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN: (BuildContext ctx) => ApplicationBarsExerciseScreen(),
          Nav.EXE_TABS_EXERCISE_SCREEN: (BuildContext ctx) => TabsExerciseScreen(),
          Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN: (BuildContext ctx) => ButtonsAndLinksExerciseScreen(),
          Nav.EXE_FEEDBACK_EXERCISE_SCREEN: (BuildContext ctx) => FeedbackExerciseScreen(),
          Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS: (BuildContext ctx) => LoadingIndicators(rs.arguments),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1: (BuildContext ctx) => KeyboardExerciseScreen1(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2: (BuildContext ctx) => KeyboardExerciseScreen2(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_3: (BuildContext ctx) => KeyboardExerciseScreen3(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_1: (BuildContext ctx) => CursorExerciseScreen1(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_2: (BuildContext ctx) => CursorExerciseScreen2(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_3: (BuildContext ctx) => CursorExerciseScreen3(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4: (BuildContext ctx) => KeyboardExerciseScreen4(),
          Nav.EXE_SHARE_EXERCISE_SCREEN_1: (BuildContext ctx) => ShareExerciseScreen1(),
          Nav.EXE_SHARE_EXERCISE_SCREEN_2: (BuildContext ctx) => ShareExerciseScreen1(),
        };

        if (!routes.containsKey(rs.name)) {
          return null;
        }
        WidgetBuilder builder = routes[rs.name];
        return MaterialPageRoute(builder: (ctx) => builder(ctx));
      },

      // routes: {
      //   Nav.MAIN: (BuildContext ctx) => WelcomeScreen(),
      //   Nav.EXERCISE: (BuildContext ctx) => ExerciseScreen(),
      //   Nav.EXE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => TapExerciseScreen(),
      //   Nav.EXE_LONG_PRESS_EXERCISE_SCREEN: (BuildContext ctx) => LongPressExerciseScreen(),
      //   Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => DoubleTapExerciseScreen(),
      //   Nav.EXE_DRAG_EXERCISE_SCREEN: (BuildContext ctx) => DragExerciseScreen(),
      //   Nav.EXE_ZOOM_EXERCISE_SCREEN: (BuildContext ctx) => ZoomExerciseScreen(),
      //   Nav.EXE_SCROLLING_EXERCISE_SCREEN: (BuildContext ctx) => ScrollingExerciseScreen(),
      //   Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN: (BuildContext ctx) => NavigationDrawerExerciseScreen(),
      //   Nav.EXE_THEMENU_EXERCISE_SCREEN: (BuildContext ctx) => TheMenuExerciseScreen(),
      //   Nav.EXE_DIALOGS_EXERCISE_SCREEN: (BuildContext ctx) => DialogsExerciseScreen(),
      //   Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN: (BuildContext ctx) => ApplicationBarsExerciseScreen(),
      //   Nav.EXE_TABS_EXERCISE_SCREEN: (BuildContext ctx) => TabsExerciseScreen(),
      //   Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN: (BuildContext ctx) => ButtonsAndLinksExerciseScreen(),
      //   Nav.EXE_FEEDBACK_EXERCISE_SCREEN: (BuildContext ctx) => FeedbackExerciseScreen(),
      //   Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS: (BuildContext ctx) => LoadingIndicators(),
      //   Nav.EXE_KEYBOARD_EXERCISE_SCREEN: (BuildContext ctx) => KeyboardExerciseScreen(),
      // },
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
