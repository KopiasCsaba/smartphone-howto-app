import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:provider/provider.dart';

class NavigationDrawerExerciseScreen extends StatefulWidget {
  @override
  _NavigationDrawerExerciseScreenState createState() => _NavigationDrawerExerciseScreenState();
}

class _NavigationDrawerExerciseScreenState extends State<NavigationDrawerExerciseScreen> {
  int task1Count = 0;

  bool isTask1Done() => (task1Count >= 5);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN));
    return Scaffold(
      drawer: getDrawer(context, () {
        setState(() {
          task1Count++;
        });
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
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).exercise3NavDraw_intro, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n\n"),
              Text(T(ctx).exercise3NavDraw_instruction1, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n"),
              if (task1Count > 0)
                Text(
                  T(ctx).exercise3NavDraw_good1(task1Count),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isTask1Done() ? Colors.green : Colors.black),
                ),
              Divider(
                height: 3,
                color: Colors.transparent,
              ),
              if (isTask1Done())
                Text(
                  "👏👏👏👏👏👏👏👏👏",
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                ),
              Text("\n"),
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

Drawer getDrawer(BuildContext ctx, Function onElementSelect) => Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: ListView(
        // Important: Remove any padding from the ListView.
        padding: EdgeInsets.zero,
        children: <Widget>[
          DrawerHeader(
            child: Text(T(ctx).exercise4NavDraw_drawerHeader),
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
          ),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(1)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(2)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(3)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(4)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(5)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(6)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(7)), onTap: onElementSelect),
          ListTile(title: Text(T(ctx).exercise4NavDraw_drawerItem(8)), onTap: onElementSelect),
        ],
      ),
    );
