import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import 'App/Constants.dart';
import 'App/Theme.dart';
import 'App/i10n/AppLocalizationsDelegate.dart';
import 'App/i10n/Vocabulary.dart';
import 'BL/Services/AppPrefs.dart';
import 'Screens/CommonIcons/CommonIcons.dart';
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
import 'Screens/Exercises/LoadingIndicators.dart';
import 'Screens/Exercises/LongPressExerciseScreen.dart';
import 'Screens/Exercises/NavigationDrawerExerciseScreen.dart';
import 'Screens/Exercises/ScrollingExerciseScreen.dart';
import 'Screens/Exercises/ShareExercise1.dart';
import 'Screens/Exercises/ShareExercise2.dart';
import 'Screens/Exercises/TabsExerciseScreen.dart';
import 'Screens/Exercises/TapExerciseScreen.dart';
import 'Screens/Exercises/TheMenuExerciseScreen.dart';
import 'Screens/Exercises/ZoomExerciseScreen.dart';
import 'Screens/FeaturedApps/FeaturedApps.dart';
import 'Screens/Welcome/WelcomeScreen.dart';

late NavigationService navigationService;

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
      child: const MyApp(),
    ),
  );
}

class NavigationService {
  // https://medium.com/flutter-community/navigate-without-context-in-flutter-with-a-navigation-service-e6d76e880c1c
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic> navigateTo(String routeName, ShareExerciseScreen2Arguments args) {
    print("Navigating..");
    print(navigatorKey);
    print(args);
    return navigatorKey.currentState!.pushNamed(routeName, arguments: args);
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription _intentDataStreamSubscription;
  String initialRoute = Nav.MAIN;

  @override
  void initState() {
    super.initState();
    checkShareState();
  }

  @override
  void dispose() {
    _intentDataStreamSubscription.cancel();
    super.dispose();
  }

  void checkShareState() {
    // @TODO FIX THIS
    _intentDataStreamSubscription = ReceiveSharingIntent.instance.getMediaStream().listen((List<SharedMediaFile> value) {
      if (value.isEmpty) {
        return;
      }
      print(value);
      openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: value));
    }, onError: (err) {
      print("XXXX getIntentDataStream error: $err");
    });
    //
    // For sharing images coming from outside the app while the app is closed
    ReceiveSharingIntent.instance.getInitialMedia().then((List<SharedMediaFile> value) {
      if (value.isEmpty) {
        return;
      }
      print(navigationService);
      openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: value));
    });

    //   // For sharing or opening urls/text coming from outside the app while the app is in the memory
    //   _intentDataStreamSubscription = ReceiveSharingIntent.getTextStream().listen((String value) {
    //     if (value == null || value == "") {
    //       return;
    //     }
    //     print(navigationService);
    //     print("XXXX Shared 3:" + value);
    //     openShareScreen(ShareExerciseScreen2Arguments(sharedText: value));
    //   }, onError: (err) {
    //     print("XXXX getLinkStream error: $err");
    //   });
    //
    //   // For sharing or opening urls/text coming from outside the app while the app is closed
    //   ReceiveSharingIntent.getInitialText().then((String value) {
    //     if (value == null || value == "") {
    //       return;
    //     }
    //     print(navigationService);
    //     print("XXXX Shared 4:" + value ?? "");
    //     openShareScreen(ShareExerciseScreen2Arguments(sharedText: value));
    //   });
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
          Nav.MAIN: (BuildContext ctx) => const WelcomeScreen(),
          Nav.EXERCISE: (BuildContext ctx) => const ExerciseScreen(),
          Nav.FEATURED_APPS: (BuildContext ctx) => const FeaturedApps(),
          Nav.COMMON_ICONS: (BuildContext ctx) => const CommonIcons(),
          Nav.EXE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => const TapExerciseScreen(),
          Nav.EXE_LONG_PRESS_EXERCISE_SCREEN: (BuildContext ctx) => const LongPressExerciseScreen(),
          Nav.EXE_DOUBLE_TAP_EXERCISE_SCREEN: (BuildContext ctx) => const DoubleTapExerciseScreen(),
          Nav.EXE_DRAG_EXERCISE_SCREEN: (BuildContext ctx) => const DragExerciseScreen(),
          Nav.EXE_ZOOM_EXERCISE_SCREEN: (BuildContext ctx) => const ZoomExerciseScreen(),
          Nav.EXE_SCROLLING_EXERCISE_SCREEN: (BuildContext ctx) => const ScrollingExerciseScreen(),
          Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN: (BuildContext ctx) => const NavigationDrawerExerciseScreen(),
          Nav.EXE_THEMENU_EXERCISE_SCREEN: (BuildContext ctx) => const TheMenuExerciseScreen(),
          Nav.EXE_DIALOGS_EXERCISE_SCREEN: (BuildContext ctx) => const DialogsExerciseScreen(),
          Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN: (BuildContext ctx) => const ApplicationBarsExerciseScreen(),
          Nav.EXE_TABS_EXERCISE_SCREEN: (BuildContext ctx) => const TabsExerciseScreen(),
          Nav.EXE_BUTTONSANDLINKS_EXERCISE_SCREEN: (BuildContext ctx) => const ButtonsAndLinksExerciseScreen(),
          Nav.EXE_FEEDBACK_EXERCISE_SCREEN: (BuildContext ctx) => const FeedbackExerciseScreen(),
          Nav.EXE_FEEDBACK_EXERCISE_SCREEN_INDICATORS: (BuildContext ctx) => LoadingIndicators(rs.arguments as LoadingIndicatorsArguments),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1: (BuildContext ctx) => const KeyboardExerciseScreen1(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_2: (BuildContext ctx) => const KeyboardExerciseScreen2(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_3: (BuildContext ctx) => const KeyboardExerciseScreen3(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_1: (BuildContext ctx) => const CursorExerciseScreen1(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_2: (BuildContext ctx) => const CursorExerciseScreen2(),
          Nav.EXE_CURSOR_EXERCISE_SCREEN_3: (BuildContext ctx) => const CursorExerciseScreen3(),
          Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4: (BuildContext ctx) => const KeyboardExerciseScreen4(),
          Nav.EXE_SHARE_EXERCISE_SCREEN_1: (BuildContext ctx) => const ShareExerciseScreen1(),
          Nav.EXE_SHARE_EXERCISE_SCREEN_2: (BuildContext ctx) => ShareExerciseScreen2(rs.arguments != null ? rs.arguments as ShareExerciseScreen2Arguments : null),
        };

        if (!routes.containsKey(rs.name)) {
          return null;
        }
        WidgetBuilder builder = (BuildContext context) {
          final MediaQueryData data = MediaQuery.of(context);
          return MediaQuery(
            // scale(1) == the system's linear text scale factor (what textScaleFactor used to return)
            data: data.copyWith(textScaler: TextScaler.linear(data.textScaler.scale(1) * 1.2)),
            child: routes[rs.name]!(context),
          );
        };

        return PageRouteBuilder(
            settings: rs, // Pass this to make popUntil(), pushNamedAndRemoveUntil(), works
            pageBuilder: (context, animation, secondaryAnimation) => builder(context),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final tween = Tween(begin: const Offset(1, 0), end: Offset.zero).chain(CurveTween(curve: Curves.easeInOutCirc));

              return SlideTransition(
                position: animation.drive(tween),
                child: child,
              );
            });
      },
      supportedLocales: const [
        Locale('en', ''),
      ],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      localeResolutionCallback: (locale, supportedLocales) {
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale?.languageCode && supportedLocale.countryCode == locale?.countryCode) {
            return supportedLocale;
          }
        }
        return supportedLocales.first;
      },
    );
  }
}
