import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

class ScrollingExerciseScreen extends StatefulWidget {
  @override
  _ScrollingExerciseScreenState createState() => _ScrollingExerciseScreenState();
}

class _ScrollingExerciseScreenState extends State<ScrollingExerciseScreen> {
  int horizScrollCount = 0;
  int vertScrollCount = 0;
  TranslationKey lastError;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN));
    bool isHorizStateDone = (horizScrollCount >= 5);
    bool isVertStateDone = (vertScrollCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise2Scrolling + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(T(ctx).exercise2Scrolling_intro, style: Theme.of(ctx).textTheme.bodyText1),
              Text("\n"),
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).exercise2Scrolling_instruction1, style: Theme.of(ctx).textTheme.bodyText1),
              SizedBox(
                height: 100.0,
                child: LongList(
                  axis: Axis.horizontal,
                  width: 93,
                  onScrolled: () {
                    setState(() => horizScrollCount++);
                    if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                      AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                    }
                  },
                ),
              ),
              if (horizScrollCount > 0)
                Text(
                  T(ctx).exercise2Scrolling_good1(horizScrollCount),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isHorizStateDone ? Colors.green : Colors.black),
                ),
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).exercise2Scrolling_instruction1, style: Theme.of(ctx).textTheme.bodyText1),
              SizedBox(
                height: 170,
                child: LongList(
                  axis: Axis.vertical,
                  height: 40,
                  onScrolled: () {
                    setState(() => vertScrollCount++);
                    if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                      AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                    }
                  },
                ),
              ),
              if (vertScrollCount > 0)
                Text(
                  T(ctx).exercise2Scrolling_good2(vertScrollCount),
                  textAlign: TextAlign.center,
                  style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isVertStateDone ? Colors.green : Colors.black),
                ),
              Text("\n"),
              Divider(height: 3, color: Colors.transparent),
              if (isHorizStateDone)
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
      // Scrollbar(
      //   child: Padding(
      //     padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      //     child: ListView(
      //       children: [
      //         Text(T(ctx).exercise2Scrolling_intro, style: Theme.of(ctx).textTheme.bodyText1),
      //         Text("\n\n"),
      //         Text(T(ctx).exercise2Scrolling_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
      //         Text("\n"),
      //         ListView(
      //           scrollDirection: Axis.horizontal,
      //           children: <Widget>[
      //             Container(
      //               width: 160.0,
      //               color: Colors.red,
      //             ),
      //             Container(
      //               width: 160.0,
      //               color: Colors.blue,
      //             ),
      //             Container(
      //               width: 160.0,
      //               color: Colors.green,
      //             ),
      //             Container(
      //               width: 160.0,
      //               color: Colors.yellow,
      //             ),
      //             Container(
      //               width: 160.0,
      //               color: Colors.orange,
      //             ),
      //           ],
      //         ),
      //
      //         Text("\n"),
      //         if (tapCount > 0 && lastError == null)
      //           Text(
      //             T(ctx).exercise2Scrolling_good(tapCount),
      //             textAlign: TextAlign.center,
      //             style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
      //           ),
      //         Divider(
      //           height: 3,
      //           color: Colors.transparent,
      //         ),
      //         if (lastError != null)
      //           Text(
      //             T(ctx).key(lastError),
      //             textAlign: TextAlign.center,
      //             style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: Colors.red),
      //           ),
      //         if (isStateDone)
      //           Text(
      //             "👏👏👏👏👏👏👏👏👏",
      //             textAlign: TextAlign.center,
      //             style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
      //           ),
      //         Text("\n"),
      //         RaisedButton(
      //           onPressed: () => Navigator.of(ctx).pop(),
      //           child: Text(T(ctx).generalBack),
      //         )
      //       ],
      //     ),
      //   ),
      // ),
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
    _controller.addListener(_scrollListener);
    super.initState();
  }

  _scrollListener() {
    if (_controller.offset >= _controller.position.maxScrollExtent && !_controller.position.outOfRange) {
      print("reach the bottom");
      if (lastAtBeginning) {
        setState(() {
          lastAtBeginning = false;
        });
        widget.onScrolled();
      }
    }
    if (_controller.offset <= _controller.position.minScrollExtent && !_controller.position.outOfRange) {
      if (!lastAtBeginning) {
        setState(() {
          lastAtBeginning = true;
        });
        widget.onScrolled();
      }
    }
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
