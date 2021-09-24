import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class TabsExerciseScreen extends StatefulWidget {
  @override
  _TabsExerciseScreenState createState() => _TabsExerciseScreenState();
}

class _TabsExerciseScreenState extends State<TabsExerciseScreen> with TickerProviderStateMixin {
  bool bottom = true;
  TabController tc;

  List<int> finishedTasks = [0];

  bool isStateDone() => (finishedTasks.length >= 4);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_TABS_EXERCISE_SCREEN);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_TABS_EXERCISE_SCREEN));

    return Scaffold(
      appBar: AppBar(
        bottom: bottom ? null : getTabBar(ctx),
        title: Text(
          T(ctx).exercise7Heading + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      bottomNavigationBar: !bottom ? null : Container(color: Colors.orange, child: getTabBar(ctx)),
      body: TabBarView(
        children: <Widget>[
          getTab1(ctx),
          getTab2(ctx),
          getTab3(ctx),
          getTab4(ctx),
        ],
        controller: tc,
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    tc = TabController(length: 4, vsync: this);
    tc.addListener(() {
      // setState(() {
      //   _selectedIndex = _controller.index;
      // });
      print("Selected Index: " + tc.index.toString());
      finishTask(tc.index);
    });
  }

  @override
  void dispose() {
    tc.dispose();

    super.dispose();
  }

  TabBar getTabBar(BuildContext ctx) {
    return TabBar(
      controller: tc,
      indicatorColor: Colors.black,
      labelColor: Colors.black,
      unselectedLabelColor: Colors.black54,
      indicatorSize: TabBarIndicatorSize.tab,
      indicatorWeight: 10,
      isScrollable: true,
      tabs: <Widget>[
        Tab(icon: Icon(Icons.home), text: 'Home'),
        Tab(icon: RotatedBox(quarterTurns: 1, child: Icon(Icons.compare_arrows_rounded)), text: 'Up&Down'),
        Tab(icon: Icon(Icons.compare_arrows_rounded), text: 'Swipe'),
        Tab(icon: Icon(Icons.info), text: 'Info'),
      ],
    );
  }

  Widget getTab1(BuildContext ctx) {
    return Scrollbar(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoCard((Vocabulary v) => v.exercise7Tabs_intro(bottom)),
              HorizontalDivider(height: 20),

              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.asset('assets/tabs/cabinet_${T(ctx).generalLanguageShort}.jpg'),
              ),
              // ResultCard(
              //   visible: (tapCount > 0 && lastError == null),
              //   success: isStateDone,
              //   complete: isStateDone,
              //   content: (Vocabulary v) => v.exercise1Tap_good(tapCount),
              // ),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise7Tabs_Instruction1(bottom), style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 10),
              ElevatedButton.icon(
                onPressed: () => Navigator.of(ctx).pop(),
                icon: Icon(Icons.arrow_back),
                label: Text(T(ctx).generalBack),
                // child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget getTab2(BuildContext ctx) {
    return Scrollbar(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_Intro2),
            HorizontalDivider(height: 20),
            HorizontalDivider(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  bottom = !bottom;
                });
              },
              child: Text(T(ctx).exercise7Tabs_Instruction2),
            ),
            HorizontalDivider(height: 100),
            ResultCard(
              visible: finishedTasks.length > 0,
              success: isStateDone(),
              complete: isStateDone(),
              content: (Vocabulary v) => v.exercise7Tabs_DialogGood(finishedTasks.length, isStateDone()),
            ),
          ],
        ),
      ),
    );
  }

  Widget getTab3(BuildContext ctx) {
    return Scrollbar(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_Intro3),
            HorizontalDivider(height: 10),
            Text(T(ctx).exercise7Tabs_Instruction3, style: Theme.of(ctx).textTheme.bodyText1),
            HorizontalDivider(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.arrow_back_ios,
                  size: 150,
                ),
                RotatedBox(
                    quarterTurns: 2,
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 150,
                    )),
              ],
            ),
            HorizontalDivider(height: 100),
            ResultCard(
              visible: finishedTasks.length > 0,
              success: isStateDone(),
              complete: isStateDone(),
              content: (Vocabulary v) => v.exercise7Tabs_DialogGood(finishedTasks.length, isStateDone()),
            ),
          ],
        ),
      ),
    );
  }

  Widget getTab4(BuildContext ctx) {
    return Scrollbar(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_intro4),
            HorizontalDivider(height: 20),
            ResultCard(
              visible: finishedTasks.length > 0,
              success: isStateDone(),
              complete: isStateDone(),
              content: (Vocabulary v) => v.exercise7Tabs_DialogGood(finishedTasks.length, isStateDone()),
            ),
            HorizontalDivider(height: 10),
            HorizontalDivider(height: 30),
            ElevatedButton.icon(
              onPressed: () => Navigator.of(ctx).pop(),
              icon: Icon(Icons.arrow_back),
              label: Text(T(ctx).generalBack),
              // child: Text(T(ctx).generalBack),
            )
          ],
        ),
      ),
    );
  }
}
