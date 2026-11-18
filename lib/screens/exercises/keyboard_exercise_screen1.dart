import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_keyboard_visibility/flutter_keyboard_visibility.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import 'package:provider/provider.dart';

class KeyboardExerciseScreen1 extends StatefulWidget {
  const KeyboardExerciseScreen1({super.key});

  @override
  _KeyboardExerciseScreen1State createState() => _KeyboardExerciseScreen1State();
}

class _KeyboardExerciseScreen1State extends State<KeyboardExerciseScreen1> {
  int openCount = 0;
  int closeCount = 0;
  final ScrollController _scrollController = ScrollController();

  late StreamSubscription<bool> kvc;

  bool isStateDone() => (openCount >= 5 && closeCount >= 5);

  @override
  void initState() {
    super.initState();

    var keyboardVisibilityController = KeyboardVisibilityController();
    // Query
    print('Keyboard visibility direct query: ${keyboardVisibilityController.isVisible}');

    // Subscribe
    kvc = keyboardVisibilityController.onChange.listen((bool visible) {
      setState(() {
        if (visible) {
          openCount++;
        } else {
          closeCount++;
        }
      });
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1);
      }

      Timer(const Duration(milliseconds: 1000), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          curve: Curves.easeOut,
          duration: const Duration(milliseconds: 200),
        );
      });
      print('Keyboard visibility update. Is visible: $visible');
    });
  }

  @override
  void dispose() {
    kvc.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_KEYBOARD_EXERCISE_SCREEN_1));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise10p1Title + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise10p1_Intro),
                const HorizontalDivider(height: 20),
                Text(T(ctx).exercise10p1_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                const HorizontalDivider(height: 20),

                TextFormField(
                  decoration: InputDecoration(
                    labelText: T(ctx).exercise10_FieldName,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25.0),
                      borderSide: const BorderSide(),
                    ),
                  ),
                  style: const TextStyle(
                    fontFamily: "Poppins",
                  ),
                ),

                //
                const HorizontalDivider(height: 20),
                //
                ResultCard(
                  visible: openCount > 0,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise10p1_Good(openCount, closeCount),
                ),
                const HorizontalDivider(height: 20),
                FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(T(ctx).exercise10p1Back),
                ),
                const HorizontalDivider(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
