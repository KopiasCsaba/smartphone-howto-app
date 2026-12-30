import 'dart:io';

import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:smartphonehowto/app/constants.dart';
import 'package:smartphonehowto/app/i10n/app_localizations_delegate.dart';
import 'package:smartphonehowto/app/i10n/vocabulary.dart';
import 'package:smartphonehowto/components/info_card.dart';
import 'package:smartphonehowto/components/verifiable_form_field.dart';
import 'package:smartphonehowto/screens/exercises/share_exercise2.dart';

Future<int Function()> pumpField(WidgetTester tester, {String desired = 'hello', String? initialValue}) async {
  var done = 0;
  await tester.pumpWidget(MaterialApp(
    localizationsDelegates: const [AppLocalizationsDelegate()],
    home: Scaffold(
      body: VerifierFormField(
        label: 'Message',
        desiredInput: desired,
        initialValue: initialValue,
        caseSensitive: false,
        onDesiredInput: () => done++,
      ),
    ),
  ));
  await tester.pumpAndSettle();
  return () => done;
}

void main() {
  testWidgets('A capital first letter is not reported as a mismatch', (tester) async {
    await pumpField(tester);
    await tester.enterText(find.byType(TextFormField), 'H');
    await tester.pump();
    expect(find.text('(So far so good!)'), findsOneWidget);
  });

  testWidgets('A keyboard suggestion with a trailing space completes the task', (tester) async {
    final done = await pumpField(tester);
    await tester.enterText(find.byType(TextFormField), 'hello ');
    await tester.pump();
    expect(done(), 1);
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('Deleting a given sentence is not shown as an error', (tester) async {
    await pumpField(tester, desired: '', initialValue: 'Delete this whole sentence!');
    await tester.enterText(find.byType(TextFormField), 'Delete this whole sentence');
    await tester.pump();
    expect(find.text('(There is a mismatch already!)'), findsNothing);
  });

  testWidgets('Retry restores the sentence and hides the hint and itself', (tester) async {
    await pumpField(tester, desired: '', initialValue: 'Delete this whole sentence!');
    await tester.enterText(find.byType(TextFormField), 'Delete this');
    await tester.pump();
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();
    expect(find.text('Retry'), findsNothing);
    expect(find.textContaining('So far so good'), findsNothing);
    expect(find.textContaining('mismatch'), findsNothing);
    expect(find.text('Delete this whole sentence!'), findsOneWidget);
  });

  testWidgets('Explanation cards follow the system font size', (tester) async {
    // The routes scale text by routeTextScale on top of the system setting (here 150 %).
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: const [AppLocalizationsDelegate()],
      home: MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.5 * routeTextScale)),
        child: Scaffold(body: SingleChildScrollView(child: InfoCard((Vocabulary v) => v.exercise12p2step1_1_Intro))),
      ),
    ));
    await tester.pumpAndSettle();
    final text = tester.widget<RichText>(find.descendant(of: find.byType(MarkdownBody), matching: find.byType(RichText)).first);
    expect(text.textScaler.scale(10), closeTo(10 * 1.5 * 1.4, 0.001));
  });

  test('A shared text file is a file, shared text is text', () {
    final dir = Directory.systemTemp.createTempSync('share');
    final file = File('${dir.path}/shr5007_anote.txt')..writeAsStringSync('note');
    expect(isTextShare(SharedMediaFile(path: file.path, type: SharedMediaType.text, mimeType: 'text/plain')), isFalse);
    expect(isTextShare(SharedMediaFile(path: 'Hello there', type: SharedMediaType.text)), isTrue);
    expect(isTextShare(SharedMediaFile(path: 'https://example.com', type: SharedMediaType.url)), isTrue);
    dir.deleteSync(recursive: true);
  });

  test('Shared file names lose the temporary-copy prefix', () {
    expect(displayFileName('/data/cache/shr3463889409269036921_shared_pdf_file.pdf'), 'shared_pdf_file.pdf');
    expect(displayFileName('/data/cache/photo.jpg'), 'photo.jpg');
  });
}
