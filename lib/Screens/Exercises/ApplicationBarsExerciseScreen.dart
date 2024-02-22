import 'package:flutter/material.dart';
import '../../App/Constants.dart';
import '../../App/i10n/Vocabulary.dart';
import '../../BL/Services/AppPrefs.dart';
import '../../Components/Common.dart';
import '../../Components/DoneableButton.dart';
import '../../Components/InfoCard.dart';
import '../../Components/ResultCard.dart';
import 'package:provider/provider.dart';


class ApplicationBarsExerciseScreen extends StatefulWidget {
  @override
  _ApplicationBarsExerciseScreenState createState() => _ApplicationBarsExerciseScreenState();
}

class _ApplicationBarsExerciseScreenState extends State<ApplicationBarsExerciseScreen> with TickerProviderStateMixin {
  int eventCount = 0;
  late AnimationController appbarGlowAC;
  late Animation<Color?> appbarGlowA;
  late AnimationController leadingGlowAC;
  late Animation<Color?> leadingGlowA;
  late AnimationController trailingGlowAC;
  late Animation<Color?> trailingGlowA;
  final globalKey = GlobalKey<ScaffoldState>();

  bool drawerEnabled = false;
  bool iconsEnabled = false;
  bool overflowEnabled = false;
  int appbarTitle = 0;

  List<int> finishedTasks = [];

  bool isStateDone() => (finishedTasks.length >= 7);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  void initState() {
    super.initState();

    appbarGlowAC = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);

    appbarGlowA = ColorTween(begin: Colors.orange, end: Colors.black38)
        .animate(
      CurvedAnimation(parent: appbarGlowAC, curve: Curves.bounceInOut),
    )
      ..addListener(() {
        setState(() {});
      });

    leadingGlowAC = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);

    leadingGlowA = ColorTween(begin: Colors.transparent, end: Colors.black38).animate(
      CurvedAnimation(parent: leadingGlowAC, curve: Curves.bounceInOut),
    )
      ..addListener(() {
        setState(() {});
      });

    trailingGlowAC = AnimationController(duration: const Duration(milliseconds: 200), vsync: this);

    trailingGlowA = ColorTween(begin: Colors.transparent, end: Colors.black38).animate(
      CurvedAnimation(parent: trailingGlowAC, curve: Curves.bounceInOut),
    )
      ..addListener(() {
        setState(() {});
      });
  }

  void startAppbarGlow() {
    TickerFuture tf = appbarGlowAC.repeat(reverse: true);
    tf.timeout(Duration(seconds: 3), onTimeout: () {
      appbarGlowAC.forward(from: 0);
      appbarGlowAC.stop(canceled: true);
    });
  }

  void startLeadingGlow() {
    leadingGlowAC.forward(from: 0);
    leadingGlowAC.stop(canceled: true);
    TickerFuture tf = leadingGlowAC.repeat(reverse: true);
    tf.timeout(Duration(seconds: 3), onTimeout: () {
      leadingGlowAC.forward(from: 0);
      leadingGlowAC.stop(canceled: true);
    });
  }

  void startTrailingGlow() {
    trailingGlowAC.forward(from: 0);
    trailingGlowAC.stop(canceled: true);
    TickerFuture tf = trailingGlowAC.repeat(reverse: true);
    tf.timeout(Duration(seconds: 3), onTimeout: () {
      trailingGlowAC.forward(from: 0);
      trailingGlowAC.stop(canceled: true);
    });
  }

  @override
  void dispose() {
    appbarGlowAC.dispose();
    leadingGlowAC.dispose();
    trailingGlowAC.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN));

    return Scaffold(
      key: globalKey,
      drawer: drawerEnabled
          ? getDrawer(
        context,
            (int index) {
          Navigator.pop(context);
        },
      )
          : null,
      appBar: buildAppBar(ctx, isCompleted),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise6AppBars_Intro),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise6AppBars_Instruction, style: Theme
                    .of(ctx)
                    .textTheme
                    .bodyText1),
                HorizontalDivider(height: 10),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step1ButtonTitle),
                    onPressed: () {
                      startAppbarGlow();
                      finishTask(0);
                    },
                    done: isFinished(0)),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise6AppBars_Step2Heading, style: Theme
                    .of(ctx)
                    .textTheme
                    .headline4),
                HorizontalDivider(height: 10),
                Text(T(ctx).exercise6AppBars_Step2Description, style: Theme
                    .of(ctx)
                    .textTheme
                    .bodyText1),
                HorizontalDivider(height: 20),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step2Sandwich),
                    onPressed: () {
                      setState(() {
                        drawerEnabled = true;
                      });
                      startLeadingGlow();
                      finishTask(2);
                    },
                    done: isFinished(2)),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step2Back),
                    onPressed: () {
                      setState(() {
                        drawerEnabled = false;
                      });
                      startLeadingGlow();
                      finishTask(3);
                    },
                    done: isFinished(3)),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise6AppBars_Step3Heading, style: Theme
                    .of(ctx)
                    .textTheme
                    .headline4),
                HorizontalDivider(height: 10),
                Text(T(ctx).exercise6AppBars_Step3Description, style: Theme
                    .of(ctx)
                    .textTheme
                    .bodyText1),
                HorizontalDivider(height: 20),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step3ButtonTitle),
                    onPressed: () {
                      setState(() {
                        appbarTitle = (appbarTitle + 1) % T(ctx).exercise6AppBars_Title.length;
                      });
                      startAppbarGlow();
                      finishTask(4);
                    },
                    done: isFinished(4)),
                HorizontalDivider(height: 20),
                Text(T(ctx).exercise6AppBars_Step4Heading, style: Theme
                    .of(ctx)
                    .textTheme
                    .headline4),
                HorizontalDivider(height: 10),
                Text(T(ctx).exercise6AppBars_Step4Description, style: Theme
                    .of(ctx)
                    .textTheme
                    .bodyText1),
                HorizontalDivider(height: 20),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle1),
                    onPressed: () {
                      setState(() {
                        iconsEnabled = true;
                        overflowEnabled = false;
                      });
                      startTrailingGlow();
                      finishTask(5);
                    },
                    done: isFinished(5)),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle2),
                    onPressed: () {
                      setState(() {
                        iconsEnabled = false;
                        overflowEnabled = true;
                      });
                      startTrailingGlow();
                      finishTask(6);
                    },
                    done: isFinished(6)),
                DoneableButton(
                    child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle3),
                    onPressed: () {
                      setState(() {
                        iconsEnabled = true;
                        overflowEnabled = true;
                      });
                      startTrailingGlow();
                      finishTask(7);
                    },
                    done: isFinished(7)),
                HorizontalDivider(height: 10),
                ResultCard(
                  visible: isStateDone(),
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.generalCompleted,
                ),
                HorizontalDivider(height: 20),
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(),
                  icon: Icon(Icons.arrow_back),
                  label: Text(T(ctx).generalBack),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  AppBar buildAppBar(BuildContext ctx, bool isCompleted) {
    return AppBar(
      actions: [
        Container(
          color: trailingGlowA.value,
          child: Row(children: [
            if (iconsEnabled)
              IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: Icon(Icons.favorite),
                  onPressed: () {
                    ScaffoldMessenger.of(ctx).hideCurrentSnackBar();
                    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise6AppBars_SnackbarForHeartAction)));
                  }),
            if (iconsEnabled)
              IconButton(
                  visualDensity: VisualDensity.compact,
                  icon: Icon(Icons.info),
                  onPressed: () {
                    ScaffoldMessenger.of(ctx).hideCurrentSnackBar();
                    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise6AppBars_SnackbarForInfoAction)));
                  }),
            if (overflowEnabled)
              PopupMenuButton<String>(
                itemBuilder: (BuildContext context) {
                  return T(context).exercise6AppBars_MenuOptions.map((String choice) {
                    return PopupMenuItem<String>(
                      value: choice,
                      child: Text(choice),
                      onTap: () {
                        ScaffoldMessenger.of(ctx).hideCurrentSnackBar();
                        ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise6AppBars_SnackbarForMenuAction)));
                      },
                    );
                  }).toList();
                },
              )
          ]),
        )
      ],
      leading: GestureDetector(
        onTap: () {
          if (drawerEnabled) {
            // @TODO verify
            // globalKey.currentState.openDrawer();
            if (globalKey?.currentContext != null) {
              Scaffold.of(globalKey.currentContext!).openDrawer();
            }
          } else {
            ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise6AppBars_Step2BackSnackbar)));
          }
        },
        child: Container(
          color: leadingGlowA.value,
          child: drawerEnabled ? Icon(Icons.menu) : Icon(Icons.arrow_back),
        ),
      ),
      backgroundColor: appbarGlowA.value,
      title: Text(T(ctx).exercise6AppBars_Title[appbarTitle] + T(ctx).exerciseCompletedTitle(isCompleted)),
    );
  }
}

Drawer getDrawer(BuildContext ctx, Function onElementSelect) =>
    Drawer(
      // Add a ListView to the drawer. This ensures the user can scroll
      // through the options in the drawer if there isn't enough vertical
      // space to fit everything.
      child: Builder(
        builder: (context) {
          List<Widget> elements = [];

          for (int i = 1; i <= 8; i++) {
            elements.add(
              ListTile(
                title: Text(T(ctx).exercise3NavDraw_drawerItem(i), style: TextStyle(color: Colors.black)),
                onTap: () => onElementSelect(i),
              ),
            );
          }
          return ListView(
            // Important: Remove any padding from the ListView.
            padding: EdgeInsets.zero,
            children: <Widget>[
              DrawerHeader(
                child: Text(T(ctx).exercise3NavDraw_drawerHeader),
                decoration: BoxDecoration(
                  color: Colors.blue,
                ),
              ),
              ...elements
            ],
          );
        },
      ),
    );
