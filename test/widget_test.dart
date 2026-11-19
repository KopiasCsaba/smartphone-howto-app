import 'dart:math';

// The legacy library is imported on purpose: it checks that the compatibility bridge hands the
// app's theme to dependencies that still use it (flutter_markdown_plus, photo_view).
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartphonehowto/app/i10n/app_localizations_delegate.dart';
import 'package:smartphonehowto/app/i10n/vocabulary_en.dart';
import 'package:smartphonehowto/app/theme.dart';
import 'package:smartphonehowto/bl/services/app_prefs.dart';
import 'package:smartphonehowto/components/exercise_title.dart';
import 'package:smartphonehowto/components/sponsor_card.dart';
import 'package:smartphonehowto/main.dart';
import 'package:smartphonehowto/screens/exercises/share_exercise2.dart';

Future<void> pumpApp(WidgetTester tester, {List<SharedMediaFile> initialMedia = const []}) async {
  SharedPreferences.setMockInitialValues({});
  ReceiveSharingIntent.setMockValues(initialMedia: initialMedia, mediaStream: const Stream.empty());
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

  testWidgets('Welcome screen shows the sponsor card with its button', (WidgetTester tester) async {
    await pumpApp(tester);

    await tester.scrollUntilVisible(find.byType(SponsorCard), 300, scrollable: find.byType(Scrollable).first);
    expect(find.byType(SponsorCard), findsOneWidget);
    expect(find.text('Enjoying Smartphone How-To?'), findsOneWidget);
    final button = find.descendant(of: find.byType(SponsorCard), matching: find.byKey(const Key('sponsorButton')));
    expect(button, findsOneWidget);
    expect(find.descendant(of: button, matching: find.text('Sponsor')), findsOneWidget);

    // Simulate a device without a browser: the launch fails and the fallback SnackBar shows.
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('plugins.flutter.io/url_launcher'),
      (MethodCall call) async => false,
    );
    await tester.tap(button);
    await tester.pumpAndSettle();
    expect(find.text('No browser found to open ${SponsorCard.sponsorUrl}'), findsOneWidget);
  });

  testWidgets('An unreadable share opens the share exercise with a friendly message', (WidgetTester tester) async {
    await pumpApp(tester, initialMedia: [SharedMediaFile(path: unreadableShareMarker, type: SharedMediaType.text)]);

    expect(find.byType(ShareExerciseScreen2), findsOneWidget);
    expect(find.byKey(const Key('shareUnreadable')), findsOneWidget);
    expect(find.textContaining(unreadableShareMarker), findsNothing);
    expect(AppPrefs().getShareCount(), 0);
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
