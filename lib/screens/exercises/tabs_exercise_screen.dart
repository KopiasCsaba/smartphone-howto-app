import 'package:flutter/material.dart';
import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import 'package:provider/provider.dart';

class TabsExerciseScreen extends StatefulWidget {
  const TabsExerciseScreen({super.key});

  @override
  _TabsExerciseScreenState createState() => _TabsExerciseScreenState();
}

class _TabsExerciseScreenState extends State<TabsExerciseScreen> with TickerProviderStateMixin {
  bool bottom = true;
  late TabController tc;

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
        controller: tc,
        children: <Widget>[
          getTab1(ctx),
          getTab2(ctx),
          getTab3(ctx),
          getTab4(ctx),
        ],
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
      print("Selected Index: ${tc.index}");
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
      tabs: const <Widget>[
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
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InfoCard((Vocabulary v) => v.exercise7Tabs_intro(bottom)),
              const HorizontalDivider(height: 20),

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
              const HorizontalDivider(height: 10),
              Text(T(ctx).exercise7Tabs_Instruction1(bottom), style: Theme.of(ctx).textTheme.bodyLarge),
              const HorizontalDivider(height: 10),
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

  Widget getTab2(BuildContext ctx) {
    return Scrollbar(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_Intro2),
            const HorizontalDivider(height: 20),
            const HorizontalDivider(height: 20),
            FilledButton(
              onPressed: () {
                setState(() {
                  bottom = !bottom;
                });
              },
              child: Text(T(ctx).exercise7Tabs_Instruction2),
            ),
            const HorizontalDivider(height: 100),
            ResultCard(
              visible: finishedTasks.isNotEmpty,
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
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_Intro3),
            const HorizontalDivider(height: 10),
            Text(T(ctx).exercise7Tabs_Instruction3, style: Theme.of(ctx).textTheme.bodyLarge),
            const HorizontalDivider(height: 20),
            const Row(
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
            const HorizontalDivider(height: 100),
            ResultCard(
              visible: finishedTasks.isNotEmpty,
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
        padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
        child: ListView(
          children: [
            InfoCard((Vocabulary v) => v.exercise7Tabs_intro4),
            const HorizontalDivider(height: 20),
            ResultCard(
              visible: finishedTasks.isNotEmpty,
              success: isStateDone(),
              complete: isStateDone(),
              content: (Vocabulary v) => v.exercise7Tabs_DialogGood(finishedTasks.length, isStateDone()),
            ),
            const HorizontalDivider(height: 10),
            const HorizontalDivider(height: 30),
            FilledButton.icon(
              onPressed: () => Navigator.of(ctx).pop(),
              icon: const Icon(Icons.arrow_back),
              label: Text(T(ctx).generalBack),
              // child: Text(T(ctx).generalBack),
            )
          ],
        ),
      ),
    );
  }
}
