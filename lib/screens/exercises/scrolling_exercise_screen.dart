import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';

class ScrollingExerciseScreen extends StatefulWidget {
  const ScrollingExerciseScreen({super.key});

  @override
  _ScrollingExerciseScreenState createState() => _ScrollingExerciseScreenState();
}

class _ScrollingExerciseScreenState extends State<ScrollingExerciseScreen> {
  int horizScrollCount = 0;
  int vertScrollCount = 0;
  TranslationKey? lastError;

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
              InfoCard((Vocabulary v) => v.exercise2Scrolling_intro),
              const HorizontalDivider(height: 10),
              Text(T(ctx).exercise2Scrolling_title1, style: Theme.of(ctx).textTheme.headlineMedium),
              const HorizontalDivider(height: 20),
              Text(T(ctx).exercise2Scrolling_instruction1, style: Theme.of(ctx).textTheme.bodyLarge),
              const HorizontalDivider(height: 10),
              SizedBox(
                height: 100.0,
                child: LongList(
                    axis: Axis.horizontal,
                    width: 93,
                    // onScrolled: () {
                    //   setState(() => horizScrollCount++);
                    //   if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                    //     AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                    //   }
                    // },
                    onLastTileTap: () {
                      setState(() => horizScrollCount++);
                      if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                        AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                      }
                    }),
              ),
              ResultCard(
                visible: horizScrollCount > 0,
                success: isHorizStateDone,
                complete: isHorizStateDone,
                content: (Vocabulary v) => v.exercise2Scrolling_good1(horizScrollCount),
              ),
              const HorizontalDivider(height: 30),
              Text(T(ctx).exercise2Scrolling_title2, style: Theme.of(ctx).textTheme.headlineMedium),
              const HorizontalDivider(height: 20),
              Text(T(ctx).exercise2Scrolling_instruction2, style: Theme.of(ctx).textTheme.bodyLarge),
              const HorizontalDivider(height: 10),
              SizedBox(
                height: 170,
                child: LongList(
                    axis: Axis.vertical,
                    height: 40,
                    onLastTileTap: () {
                      setState(() => vertScrollCount++);
                      if (horizScrollCount >= 5 && vertScrollCount >= 5) {
                        AppPrefs().setExerciseCompleted(Nav.EXE_SCROLLING_EXERCISE_SCREEN);
                      }
                    }),
              ),
              ResultCard(
                visible: vertScrollCount > 0,
                success: isVertStateDone,
                complete: isVertStateDone,
                content: (Vocabulary v) => v.exercise2Scrolling_good2(vertScrollCount),
              ),
              const HorizontalDivider(height: 80),
              FilledButton.icon(
                onPressed: () => Navigator.of(ctx).pop(),
                icon: const Icon(Icons.arrow_back),
                label: Text(T(ctx).generalBack),
                // child: Text(T(ctx).generalBack),
              ),
              const HorizontalDivider(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class LongList extends StatefulWidget {
  final Axis axis;
  final double? width;
  final double? height;
  final Function? onScrolled;
  final Function? onLastTileTap;

  const LongList({super.key, required this.axis, this.width, this.height, this.onLastTileTap, this.onScrolled});

  @override
  _LongListState createState() => _LongListState();
}

class _LongListState extends State<LongList> {
  final List<Color> colors = [const Color(0xFFBDBDBD), const Color(0xFFEEEEEE), Colors.grey, const Color(0xFFE0E0E0), const Color(0xFF757575)];
  late ScrollController _controller;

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
        if (widget.onScrolled != null) widget.onScrolled!();
      }
    }
    if (_controller.offset <= _controller.position.minScrollExtent && !_controller.position.outOfRange) {
      if (!lastAtBeginning) {
        setState(() {
          lastAtBeginning = true;
        });
        if (widget.onScrolled != null) widget.onScrolled!();
      }
    }
  }

  void onLastTileTap() {
    _controller.animateTo(0, duration: const Duration(milliseconds: 500), curve: Curves.ease);
    if (widget.onLastTileTap != null) widget.onLastTileTap!();
  }

  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.builder(
        controller: _controller,
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        padding: const EdgeInsets.all(8),
        scrollDirection: widget.axis,
        itemCount: 30,
        itemBuilder: (BuildContext context, int index) => GestureDetector(
          onTap: index == 29 ? () => onLastTileTap() : null,
          child: Card(
            color: colors[index % (colors.length - 1)],
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                  width: widget.width,
                  height: widget.height,
                  child: Center(
                      child: Text(
                    '# ${index + 1}',
                    style: Theme.of(ctx).textTheme.headlineMedium!.copyWith(fontWeight: FontWeight.bold),
                  ))),
            ),
          ),
        ),
      ),
    );
  }
}
