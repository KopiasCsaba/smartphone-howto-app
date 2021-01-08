import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class KeyboardExerciseScreen4 extends StatefulWidget {
  @override
  _KeyboardExerciseScreen4State createState() => _KeyboardExerciseScreen4State();
}

class _KeyboardExerciseScreen4State extends State<KeyboardExerciseScreen4> {
  int eventCount = 0;

// https://pub.dev/packages/flutter_keyboard_visibility
  bool isStateDone() => (eventCount >= 5);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_4));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise10Heading)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise10p1_Intro),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise10p1_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 20),

              new TextFormField(
                decoration: new InputDecoration(
                  labelText: T(ctx).exercise10p1_FieldName,
                  fillColor: Colors.white,
                  border: new OutlineInputBorder(
                    borderRadius: new BorderRadius.circular(25.0),
                    borderSide: new BorderSide(),
                  ),
                  //fillColor: Colors.green
                ),
                style: new TextStyle(
                  fontFamily: "Poppins",
                ),
              ),

              //
              //
              //
              ResultCard(
                visible: eventCount > 0,
                success: isStateDone(),
                complete: isCompleted,
                content: (Vocabulary v) => v.exercise10p1_Good(eventCount, eventCount),
              ),
              HorizontalDivider(height: 20),
              RaisedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }
}
