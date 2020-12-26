import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:provider/provider.dart';

class ApplicationBarsExerciseScreen extends StatefulWidget {
  @override
  _ApplicationBarsExerciseScreenState createState() => _ApplicationBarsExerciseScreenState();
}

class _ApplicationBarsExerciseScreenState extends State<ApplicationBarsExerciseScreen> {
  int eventCount = 0;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_APPLICATIONBARS_EXERCISE_SCREEN));
    bool isStateDone = (eventCount >= 5);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise6AppBars_Title + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise6AppBars_Intro),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise6AppBars_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 10),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step1ButtonTitle),
                onPressed: () {},
              ),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise6AppBars_Step2Heading, style: Theme.of(ctx).textTheme.headline4),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise6AppBars_Step2Description, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 20),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step2Back),
                onPressed: () {},
              ),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step2Sandwitch),
                onPressed: () {},
              ),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise6AppBars_Step3Heading, style: Theme.of(ctx).textTheme.headline4),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise6AppBars_Step3Description, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 20),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step3ButtonTitle),
                onPressed: () {},
              ),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise6AppBars_Step4Heading, style: Theme.of(ctx).textTheme.headline4),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise6AppBars_Step4Description, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 20),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle1),
                onPressed: () {},
              ),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle2),
                onPressed: () {},
              ),
              RaisedButton(
                child: Text(T(ctx).exercise6AppBars_Step4ButtonTitle3),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
