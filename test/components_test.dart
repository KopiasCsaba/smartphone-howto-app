import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smartphonehowto/app/i10n/app_localizations_delegate.dart';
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

  test('Shared file names lose the temporary-copy prefix', () {
    expect(displayFileName('/data/cache/shr3463889409269036921_shared_pdf_file.pdf'), 'shared_pdf_file.pdf');
    expect(displayFileName('/data/cache/photo.jpg'), 'photo.jpg');
  });
}
