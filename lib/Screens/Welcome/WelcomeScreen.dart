import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).welcomeTitle)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).welcomeContentTitle, style: Theme.of(ctx).textTheme.headline3),
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).welcomeContent, style: Theme.of(ctx).textTheme.headline6),
              Divider(height: 20, color: Colors.transparent),
              RaisedButton(onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXCERCISE), child: Text(T(ctx).exerciseButton)),
              RaisedButton(onPressed: null, child: Text(T(ctx).openCourse)),
            ],
          ),
        ),
      ),
    );
  }
}
