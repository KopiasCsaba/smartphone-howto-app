import 'package:flutter/material.dart';
import '../../App/i10n/Vocabulary.dart';

import '../../App/Constants.dart';
import '../../BL/Services/AppPrefs.dart';
import '../../Components/Common.dart';
import '../../Components/InfoCard.dart';
import '../../Components/ResultCard.dart';
import 'package:provider/provider.dart';

class NavigationDrawerExerciseScreen extends StatefulWidget {
  const NavigationDrawerExerciseScreen({super.key});

  @override
  _NavigationDrawerExerciseScreenState createState() => _NavigationDrawerExerciseScreenState();
}

class _NavigationDrawerExerciseScreenState extends State<NavigationDrawerExerciseScreen> {
  int task1Count = 0;

  bool isTask1Done() => (task1Count >= 5);

  List<int> disabledElements = [];

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN));
    return Scaffold(
      drawer: getDrawer(context, disabledElements, (int index) {
        setState(() {
          task1Count++;
          disabledElements.add(index);
        });
        ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise3NavDraw_onTap(T(ctx).exercise3NavDraw_drawerItem(index)))));

        if (isTask1Done()) {
          AppPrefs().setExerciseCompleted(Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN);
        }
        Navigator.pop(context);
      }),
      appBar: AppBar(
        title: Text(
          T(ctx).exercise3NavDraw + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise3NavDraw_intro),
                const HorizontalDivider(height: 10),
                Text(T(ctx).exercise3NavDraw_instruction1, style: Theme.of(ctx).textTheme.bodyLarge),
                const HorizontalDivider(height: 10),
                const HorizontalDivider(height: 10),
                ResultCard(
                  visible: (task1Count > 0),
                  success: isTask1Done(),
                  complete: isTask1Done(),
                  content: (Vocabulary v) => v.exercise3NavDraw_good1(task1Count),
                ),
                const HorizontalDivider(height: 20),
                FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(T(ctx).generalBack),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Drawer getDrawer(BuildContext ctx, List<int> disabledElements, Function onElementSelect) => Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: Builder(
        builder: (context) {
          List<Widget> elements = [];

          for (int i = 1; i <= 8; i++) {
            bool disabled = disabledElements.contains(i);
            elements.add(
              ListTile(
                title: Text(T(ctx).exercise3NavDraw_drawerItem(i), style: TextStyle(color: disabled ? Colors.grey : Colors.black)),
                onTap: disabled ? null : () => onElementSelect(i),
              ),
            );
          }
          return ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                decoration:  BoxDecoration(
                  color: Theme.of(context).primaryColor,
                ),
                child: Text(T(ctx).exercise3NavDraw_drawerHeader,style:Theme.of(ctx).textTheme.headlineLarge!.copyWith(color:Colors.white)),
              ),
              ...elements
            ],
          );
        },
      ),
    );
