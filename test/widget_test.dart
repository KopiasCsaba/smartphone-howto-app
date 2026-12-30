import 'dart:async';
import 'dart:math';

// The legacy library is imported on purpose: it checks that the compatibility bridge hands the
// app's theme to dependencies that still use it (flutter_markdown_plus, photo_view).
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartphonehowto/app/i10n/app_localizations_delegate.dart';
import 'package:smartphonehowto/app/i10n/vocabulary.dart';
import 'package:smartphonehowto/app/i10n/vocabulary_en.dart';
import 'package:smartphonehowto/app/theme.dart';
import 'package:smartphonehowto/bl/services/app_prefs.dart';
import 'package:smartphonehowto/components/exercise_title.dart';
import 'package:smartphonehowto/main.dart';
import 'package:smartphonehowto/screens/licenses/licenses_screen.dart';
import 'package:smartphonehowto/screens/welcome/welcome_screen.dart';
import 'package:smartphonehowto/screens/exercises/share_exercise2.dart';

Future<void> pumpApp(WidgetTester tester, {List<SharedMediaFile> initialMedia = const [], Stream<List<SharedMediaFile>> mediaStream = const Stream.empty()}) async {
  SharedPreferences.setMockInitialValues({});
  ReceiveSharingIntent.setMockValues(initialMedia: initialMedia, mediaStream: mediaStream);
  navigationService = NavigationService();
  await AppPrefs().init();

  await tester.pumpWidget(
    MultiProvider(
      providers: [ChangeNotifierProvider.value(value: AppPrefs())],
      child: const MyApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('App starts and shows the welcome screen', (WidgetTester tester) async {
    await pumpApp(tester);

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(FilledButton), findsWidgets);
  });

  testWidgets('Markdown content renders with the app theme', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.tap(find.byType(FilledButton).first);
    await tester.pumpAndSettle();

    final markdown = find.byType(MarkdownBody).first;
    expect(markdown, findsOneWidget);
    final legacyTheme = legacy.Theme.of(tester.element(markdown));
    expect(legacyTheme.colorScheme.primary, themeData.colorScheme.primary);
  });

  testWidgets('Welcome screen shows the enroll button and no sponsor card', (WidgetTester tester) async {
    await pumpApp(tester);

    final button = find.byKey(const Key('enrollButton'));
    await tester.scrollUntilVisible(button, 300, scrollable: find.byType(Scrollable).first);
    expect(find.descendant(of: button, matching: find.text('Enroll in the course')), findsOneWidget);
    expect(find.textContaining('Sponsor'), findsNothing);

    // Simulate a device without a browser: the launch fails and the fallback SnackBar shows.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      (MethodCall call) async => false,
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('No browser found to open ${WelcomeScreen.courseUrl}'), findsOneWidget);
  });

  testWidgets('An unreadable share opens the share exercise with a friendly message', (WidgetTester tester) async {
    await pumpApp(tester, initialMedia: [SharedMediaFile(path: unreadableShareMarker, type: SharedMediaType.text)]);

    expect(find.byType(ShareExerciseScreen2), findsOneWidget);
    expect(find.byKey(const Key('shareUnreadable')), findsOneWidget);
    expect(find.textContaining(unreadableShareMarker), findsNothing);
    expect(AppPrefs().getShareCount(), 0);
  });

  testWidgets('Shares received while the app is open replace the share page instead of stacking', (WidgetTester tester) async {
    final shares = StreamController<List<SharedMediaFile>>();
    await pumpApp(tester, mediaStream: shares.stream);

    for (final text in ['first', 'second', 'third']) {
      shares.add([SharedMediaFile(path: text, type: SharedMediaType.text)]);
      // The listener only registers a post-frame callback: draw a frame so it runs.
      await tester.pump();
      tester.binding.scheduleFrame();
      await tester.pumpAndSettle();
    }
    expect(find.byType(ShareExerciseScreen2, skipOffstage: false), findsOneWidget);
    expect(find.text('third'), findsOneWidget);

    // Back leads straight out of the share page.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(ShareExerciseScreen2, skipOffstage: false), findsNothing);
    expect(AppPrefs().getShareCount(), 3);
    await shares.close();
  });

  testWidgets('About > View licenses lists the photo credits first, with links', (WidgetTester tester) async {
    PackageInfo.setMockInitialValues(appName: 'x', packageName: 'x', version: '9.9.9', buildNumber: '99', buildSignature: '');
    await pumpApp(tester);

    await tester.tap(find.byTooltip('Show menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About').last);
    await tester.pumpAndSettle();
    expect(find.text('9.9.9-99'), findsOneWidget);
    await tester.tap(find.text('View licenses'));
    await tester.pumpAndSettle();

    expect(find.byType(LicensesScreen), findsOneWidget);
    final links = tester.widgetList<LinkText>(find.byType(LinkText, skipOffstage: false)).map((l) => l.url).toList();
    for (final photo in photoCredits) {
      expect(links, containsAll([photo.authorUrl, photo.sourceUrl]));
    }
    expect(links, contains(cc0Url));
    expect(photoCredits.map((p) => p.asset), ['assets/menu/summer.jpg', 'assets/menu/winter.jpg', 'assets/tabs/cabinet_en.jpg']);
    // Photos come before the software licenses.
    final software = find.byKey(const Key('softwareLicenses'), skipOffstage: false);
    expect(tester.getTopLeft(find.text('Photos')).dy, lessThan(tester.getTopLeft(software).dy));

    await tester.ensureVisible(software);
    await tester.pumpAndSettle();
    await tester.tap(software);
    await tester.pumpAndSettle();
    expect(find.byType(LicensePage), findsOneWidget);
  });

  test('Telegram has no dead F-Droid link', () {
    final telegram = VocabularyEn().featuredApps.firstWhere((a) => a.name == 'Telegram');
    expect(telegram.links.containsKey(FeaturedAppLinkType.fDroid), isFalse);
    expect(telegram.links[FeaturedAppLinkType.googlePlay], contains('org.telegram.messenger'));
  });

  testWidgets('A completed exercise shows a check icon instead of a longer title', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [AppLocalizationsDelegate()],
      home: Scaffold(appBar: AppBar(title: const ExerciseTitle('9.3. Special buttons on the keyboard', completed: true))),
    ));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('Counters use singular and plural forms', () {
    final v = VocabularyEn();
    expect(v.exercise2Scrolling_good1(1), 'You reached the 30th tile 1 time, 4 more to go!');
    expect(v.exercise2Scrolling_good1(5), 'Very good! You have scrolled 5 times!');
    expect(v.exercise5_DialogGood(1), 'You have opened and closed 1 dialog!');
    expect(v.getExercise4TheMenu_resultsTitle(5, 1), 'Results (1/5)');
  });

  test('Text in the primary colour meets WCAG AA on the surface in both themes', () {
    double contrast(Color a, Color b) {
      final la = a.computeLuminance(), lb = b.computeLuminance();
      return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
    }

    for (final theme in [themeData, darkThemeData]) {
      final cs = theme.colorScheme;
      expect(contrast(cs.primary, cs.surface), greaterThanOrEqualTo(4.5), reason: '${cs.brightness}');
      expect(contrast(cs.primary, cs.surfaceContainerHigh), greaterThanOrEqualTo(4.5), reason: '${cs.brightness} dialog');
      expect(contrast(cs.onPrimaryContainer, cs.primaryContainer), greaterThanOrEqualTo(4.5), reason: '${cs.brightness} filled button');
    }
    expect(darkThemeData.brightness, Brightness.dark);
  });
}
