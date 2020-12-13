import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:provider/provider.dart';

class TheMenuExerciseScreen extends StatefulWidget {
  @override
  _TheMenuExerciseScreenState createState() => _TheMenuExerciseScreenState();
}

class _TheMenuExerciseScreenState extends State<TheMenuExerciseScreen> {
  int task1Count = 0;

  bool isTask1Done() => (task1Count >= 5);

  List<int> disabledElements = [];

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_THEMENU_EXERCISE_SCREEN));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise4TheMenu + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
        actions: <Widget>[
          PopupMenuButton<String>(
            onSelected: null,
            itemBuilder: (BuildContext context) {
              return {'Logout', 'Settings'}.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(choice),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).exercise4TheMenu_intro, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n\n"),
              Text(T(ctx).exercise4TheMenu_instruction1, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n"),
              SizedBox(
                height: 170,
                child: LongList(
                  axis: Axis.vertical,
                  height: 40,
                  onScrolled: () {
                    // setState(() => vertScrollCount++);
                    // if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                    //   AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                    // }
                  },
                ),
              ),
              if (task1Count > 0)
                Text(
                  T(ctx).exercise4TheMenu_good1(task1Count),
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

class LongList extends StatefulWidget {
  final Axis axis;
  final double width;
  final double height;
  final Function onScrolled;

  LongList({Key key, this.axis, this.width, this.height, this.onScrolled}) : super(key: key);

  @override
  _LongListState createState() => _LongListState();
}

class _LongListState extends State<LongList> {
  final List<Color> colors = [Colors.red, Colors.teal, Colors.purpleAccent, Colors.orange, Colors.purple, Colors.amber, Colors.blueAccent];
  ScrollController _controller;

  bool lastAtBeginning = true;

  @override
  void initState() {
    _controller = ScrollController();
    super.initState();
  }

  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.builder(
        controller: _controller,
        physics: ClampingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: widget.axis,
        itemCount: 30,
        itemBuilder: (BuildContext context, int index) => Card(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
                width: widget.width,
                height: widget.height,
                child: Center(
                    child: Text(
                  '# ${index + 1}',
                  style: Theme.of(ctx).textTheme.headline4.copyWith(fontWeight: FontWeight.bold),
                ))),
          ),
          color: colors[index % (colors.length - 1)],
        ),
      ),
    );
  }
}
