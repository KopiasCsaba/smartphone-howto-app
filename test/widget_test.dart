// The legacy library is imported on purpose: it checks that the compatibility bridge hands the
// app's theme to dependencies that still use it (flutter_markdown_plus, photo_view).
// ignore: deprecated_member_use
import 'package:flutter/material.dart' as legacy;
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartphonehowto/app/theme.dart';
import 'package:smartphonehowto/bl/services/app_prefs.dart';
import 'package:smartphonehowto/main.dart';

Future<void> pumpApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  ReceiveSharingIntent.setMockValues(initialMedia: [], mediaStream: const Stream.empty());
  navigationService = NavigationService();
  await AppPrefs().init();

  await tester.pumpWidget(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => AppPrefs())],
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
}
