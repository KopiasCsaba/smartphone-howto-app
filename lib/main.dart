import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Screens/CommonIcons/CommonIcons.dart';
import 'package:learn_android/Screens/Exercises/LoadingIndicators.dart';
import 'package:learn_android/Screens/Exercises/ShareExercise1.dart';
import 'package:learn_android/Screens/FeaturedApps/FeaturedApps.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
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
import 'Screens/Exercises/ShareExercise2.dart';
import 'Screens/Exercises/TabsExerciseScreen.dart';
import 'Screens/Exercises/TapExerciseScreen.dart';
import 'Screens/Exercises/TheMenuExerciseScreen.dart';
import 'Screens/Exercises/ZoomExerciseScreen.dart';
import 'Screens/Welcome/WelcomeScreen.dart';

NavigationService navigationService;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  navigationService = NavigationService();
  print("XXXX NAV KEY: ${navigationService.navigatorKey}");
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

class NavigationService {
  // https://medium.com/flutter-community/navigate-without-context-in-flutter-with-a-navigation-service-e6d76e880c1c
  final GlobalKey<NavigatorState> navigatorKey = new GlobalKey<NavigatorState>();

  Future<dynamic> navigateTo(String routeName, ShareExerciseScreen2Arguments args) {
    print("Navigating..");
    print(navigatorKey);
    print(args);
    return navigatorKey.currentState.pushNamed(routeName, arguments: args);
  }
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  StreamSubscription _intentDataStreamSubscription;
  List<SharedMediaFile> _sharedFiles;
  String _sharedText;
  String initialRoute = Nav.MAIN;

  void initState() {
    super.initState();
    checkShareState();
  }

  void checkShareState() {
    _intentDataStreamSubscription = ReceiveSharingIntent.getMediaStream().listen((List<SharedMediaFile> value) {
      if (value == null || value.length == 0) {
        return;
      }
      print(navigationService);
      print("XXXX Shared 1:" + (_sharedFiles?.map((f) => f.path)?.join(",") ?? ""));
      openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: value));
    }, onError: (err) {
      print("XXXX getIntentDataStream error: $err");
    });

    // For sharing images coming from outside the app while the app is closed
    ReceiveSharingIntent.getInitialMedia().then((List<SharedMediaFile> value) {
      if (value == null || value.length == 0) {
        return;
      }
      print(navigationService);
      print("XXXX Shared 2:" + (value?.map((f) => f.path)?.join(",") ?? ""));
      openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: value));
    });

    // For sharing or opening urls/text coming from outside the app while the app is in the memory
    _intentDataStreamSubscription = ReceiveSharingIntent.getTextStream().listen((String value) {
      if (value == null || value == "") {
        return;
      }
      print(navigationService);
      print("XXXX Shared 3:" + value);
      openShareScreen(ShareExerciseScreen2Arguments(sharedText: value));
    }, onError: (err) {
      print("XXXX getLinkStream error: $err");
    });

    // For sharing or opening urls/text coming from outside the app while the app is closed
    ReceiveSharingIntent.getInitialText().then((String value) {
      if (value == null || value == "") {
        return;
      }
      print(navigationService);
      print("XXXX Shared 4:" + value ?? "");
      openShareScreen(ShareExerciseScreen2Arguments(sharedText: value));
    });
  }

  void openShareScreen(ShareExerciseScreen2Arguments args) {
    print("openShareScreen!");

    initialRoute = Nav.EXE_SHARE_EXERCISE_SCREEN_2;
    // Because it is called from the initState, we should not be doing that
    WidgetsBinding.instance.addPostFrameCallback((_) {
      navigationService.navigateTo(Nav.EXE_SHARE_EXERCISE_SCREEN_2, args);
    });
    AppPrefs().incrementShareCount();
    // });
  }

  @override
  Widget build(BuildContext context) {
    print("build");
    return MaterialApp(
      navigatorKey: navigationService.navigatorKey,
      onGenerateTitle: (context) => T(context).generalAppTitle,
      theme: themeData,
      initialRoute: initialRoute,
      onGenerateRoute: (RouteSettings rs) {
        print('build route for ${rs.name} (initial route is: $initialRoute) (arguments: ${rs.arguments}) )');
        var routes = {
          Nav.MAIN: (BuildContext ctx) => WelcomeScreen(),
          Nav.EXERCISE: (BuildContext ctx) => ExerciseScreen(),
          Nav.FEATURED_APPS: (BuildContext ctx) => FeaturedApps(),
          Nav.COMMON_ICONS: (BuildContext ctx) => CommonIcons(),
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
          Nav.EXE_SHARE_EXERCISE_SCREEN_2: (BuildContext ctx) => ShareExerciseScreen2(rs.arguments),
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
