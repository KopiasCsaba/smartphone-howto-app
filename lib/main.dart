import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import 'app/constants.dart';
import 'app/theme.dart';
import 'app/i10n/app_localizations_delegate.dart';
import 'app/i10n/vocabulary.dart';
import 'bl/services/app_prefs.dart';
import 'screens/common_icons/common_icons.dart';
import 'screens/exercise/exercise_screen.dart';
import 'screens/exercises/application_bars_exercise_screen.dart';
import 'screens/exercises/buttons_and_links_exercise_screen.dart';
import 'screens/exercises/cursor_exercise_screen1.dart';
import 'screens/exercises/cursor_exercise_screen2.dart';
import 'screens/exercises/cursor_exercise_screen3.dart';
import 'screens/exercises/dialogs_exercise_screen.dart';
import 'screens/exercises/double_tap_exercise_screen.dart';
import 'screens/exercises/drag_exercise_screen.dart';
import 'screens/exercises/feedback_exercise_screen.dart';
import 'screens/exercises/keyboard_exercise_screen1.dart';
import 'screens/exercises/keyboard_exercise_screen2.dart';
import 'screens/exercises/keyboard_exercise_screen3.dart';
import 'screens/exercises/keyboard_exercise_screen4.dart';
import 'screens/exercises/loading_indicators.dart';
import 'screens/exercises/long_press_exercise_screen.dart';
import 'screens/exercises/navigation_drawer_exercise_screen.dart';
import 'screens/exercises/scrolling_exercise_screen.dart';
import 'screens/exercises/share_exercise1.dart';
import 'screens/exercises/share_exercise2.dart';
import 'screens/exercises/tabs_exercise_screen.dart';
import 'screens/exercises/tap_exercise_screen.dart';
import 'screens/exercises/the_menu_exercise_screen.dart';
import 'screens/exercises/zoom_exercise_screen.dart';
import 'screens/featured_apps/featured_apps.dart';
import 'screens/welcome/welcome_screen.dart';

// Keep in sync with MainActivity.SHARE_CHANNEL.
const shareChannel = MethodChannel('com.smartphonehowto.app/share');

late NavigationService navigationService;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  navigationService = NavigationService();
  registerPhotoLicenses();
  await AppPrefs().init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: AppPrefs()),
      ],
      child: const MyApp(),
    ),
  );
}

/// The stock photos in the app, one entry each on the Licenses screen (About > View licenses).
void registerPhotoLicenses() {
  const photos = [
    ('assets/menu/summer.jpg', 'Larisa-K', 'https://pixabay.com/users/larisa-k-1107275/', 'https://pixabay.com/photos/flowers-meadow-sunlight-summer-276014/'),
    ('assets/menu/winter.jpg', 'JillWellington', 'https://pixabay.com/users/jillwellington-334088/', 'https://pixabay.com/photos/valentines-day-heart-cup-coffee-624440/'),
    ('assets/tabs/cabinet_en.jpg', 'Counselling', 'https://pixabay.com/users/counselling-440107/', 'https://pixabay.com/photos/hanging-files-file-cabinet-order-1920437/'),
  ];
  LicenseRegistry.addLicense(() => Stream.fromIterable([
        for (final (asset, author, profile, source) in photos)
          LicenseEntryWithLineBreaks(
            ['Photo: $asset'],
            'Photo by $author ($profile) on Pixabay: $source\n\n'
            'Used under the Pixabay Content License: https://pixabay.com/service/license-summary/',
          ),
      ]));
}

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// Pushes the route once the navigator exists (a share can arrive before the first frame).
  void navigateTo(String routeName, ShareExerciseScreen2Arguments args, {int attempts = 20}) {
    final NavigatorState? navigator = navigatorKey.currentState;
    if (navigator != null) {
      // A new share replaces the share page on top instead of stacking another one, so Back leaves it.
      navigator.pushNamedAndRemoveUntil(routeName, (Route<dynamic> r) => r.settings.name != routeName, arguments: args);
    } else if (attempts > 0) {
      WidgetsBinding.instance.addPostFrameCallback((_) => navigateTo(routeName, args, attempts: attempts - 1));
      WidgetsBinding.instance.scheduleFrame();
    }
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late StreamSubscription _intentDataStreamSubscription;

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
    // Content shared with the app while it is running
    _intentDataStreamSubscription = ReceiveSharingIntent.instance.getMediaStream().listen((List<SharedMediaFile> value) {
      if (value.isEmpty) {
        return;
      }
      openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: value));
    }, onError: (Object err) => debugPrint('getMediaStream error: $err'));
    // MainActivity holds back shared files it copies in the background until Dart listens.
    shareChannel.invokeMethod<void>('ready').catchError((Object _) {}, test: (e) => e is MissingPluginException);

    // Content shared with the app while it was closed
    ReceiveSharingIntent.instance.getInitialMedia().then((List<SharedMediaFile> value) {
      if (value.isNotEmpty) {
        openShareScreen(ShareExerciseScreen2Arguments(sharedFiles: List.of(value)));
      }
      // Handled once: don't hand the same share out again later.
      ReceiveSharingIntent.instance.reset();
    });
  }

  void openShareScreen(ShareExerciseScreen2Arguments args) {
    // Can be called while the app is still starting: navigate after the current frame.
    WidgetsBinding.instance.addPostFrameCallback((_) => navigationService.navigateTo(Nav.exeShareExerciseScreen2, args));
    // A share the app couldn't read doesn't count towards the exercise.
    if (!(args.sharedFiles?.every(isUnreadableShare) ?? false)) {
      AppPrefs().incrementShareCount();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigationService.navigatorKey,
      onGenerateTitle: (context) => T(context).generalAppTitle,
      theme: themeData,
      darkTheme: darkThemeData,
      themeMode: ThemeMode.system,
      // Lets dependencies that still use package:flutter/material.dart (flutter_markdown_plus,
      // photo_view) see this app's theme and localizations.
      // ignore: deprecated_member_use
      builder: (BuildContext context, Widget? child) => MaterialUiCompatibilityBridge(child: child!),
      initialRoute: Nav.main,
      onGenerateRoute: (RouteSettings rs) {
        var routes = {
          Nav.main: (BuildContext ctx) => const WelcomeScreen(),
          Nav.exercise: (BuildContext ctx) => const ExerciseScreen(),
          Nav.featuredApps: (BuildContext ctx) => const FeaturedApps(),
          Nav.commonIcons: (BuildContext ctx) => const CommonIcons(),
          Nav.exeTapExerciseScreen: (BuildContext ctx) => const TapExerciseScreen(),
          Nav.exeLongPressExerciseScreen: (BuildContext ctx) => const LongPressExerciseScreen(),
          Nav.exeDoubleTapExerciseScreen: (BuildContext ctx) => const DoubleTapExerciseScreen(),
          Nav.exeDragExerciseScreen: (BuildContext ctx) => const DragExerciseScreen(),
          Nav.exeZoomExerciseScreen: (BuildContext ctx) => const ZoomExerciseScreen(),
          Nav.exeScrollingExerciseScreen: (BuildContext ctx) => const ScrollingExerciseScreen(),
          Nav.exeNavigationdrawerExerciseScreen: (BuildContext ctx) => const NavigationDrawerExerciseScreen(),
          Nav.exeThemenuExerciseScreen: (BuildContext ctx) => const TheMenuExerciseScreen(),
          Nav.exeDialogsExerciseScreen: (BuildContext ctx) => const DialogsExerciseScreen(),
          Nav.exeApplicationbarsExerciseScreen: (BuildContext ctx) => const ApplicationBarsExerciseScreen(),
          Nav.exeTabsExerciseScreen: (BuildContext ctx) => const TabsExerciseScreen(),
          Nav.exeButtonsandlinksExerciseScreen: (BuildContext ctx) => const ButtonsAndLinksExerciseScreen(),
          Nav.exeFeedbackExerciseScreen: (BuildContext ctx) => const FeedbackExerciseScreen(),
          Nav.exeFeedbackExerciseScreenIndicators: (BuildContext ctx) => LoadingIndicators(rs.arguments as LoadingIndicatorsArguments),
          Nav.exeKeyboardExerciseScreen1: (BuildContext ctx) => const KeyboardExerciseScreen1(),
          Nav.exeKeyboardExerciseScreen2: (BuildContext ctx) => const KeyboardExerciseScreen2(),
          Nav.exeKeyboardExerciseScreen3: (BuildContext ctx) => const KeyboardExerciseScreen3(),
          Nav.exeCursorExerciseScreen1: (BuildContext ctx) => const CursorExerciseScreen1(),
          Nav.exeCursorExerciseScreen2: (BuildContext ctx) => const CursorExerciseScreen2(),
          Nav.exeCursorExerciseScreen3: (BuildContext ctx) => const CursorExerciseScreen3(),
          Nav.exeKeyboardExerciseScreen4: (BuildContext ctx) => const KeyboardExerciseScreen4(),
          Nav.exeShareExerciseScreen1: (BuildContext ctx) => const ShareExerciseScreen1(),
          Nav.exeShareExerciseScreen2: (BuildContext ctx) => ShareExerciseScreen2(rs.arguments != null ? rs.arguments as ShareExerciseScreen2Arguments : null),
        };

        if (!routes.containsKey(rs.name)) {
          return null;
        }
        Widget builder(BuildContext context) {
          final MediaQueryData data = MediaQuery.of(context);
          return MediaQuery(
            // scale(1) == the system's linear text scale factor (what textScaleFactor used to return)
            data: data.copyWith(textScaler: TextScaler.linear(data.textScaler.scale(1) * routeTextScale)),
            // Keeps bottom buttons, bars and SnackBars clear of the gesture/navigation bar (the
            // screens draw edge-to-edge); the strip behind the bar gets the page background.
            child: ColoredBox(
              color: Theme.of(context).colorScheme.surface,
              child: SafeArea(
                top: false,
                // Each route gets its own messenger, so a SnackBar never follows the user to another screen.
                child: ScaffoldMessenger(child: routes[rs.name]!(context)),
              ),
            ),
          );
        }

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
        ...GlobalMaterialLocalizations.delegates,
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
