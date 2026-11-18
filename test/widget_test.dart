import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:smartphonehowto/bl/services/app_prefs.dart';
import 'package:smartphonehowto/main.dart';

void main() {
  testWidgets('App starts and shows the welcome screen', (WidgetTester tester) async {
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

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(FilledButton), findsWidgets);
  });
}
