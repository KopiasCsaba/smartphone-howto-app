import 'package:flutter/material.dart';
import 'package:learn_android/App/Common.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/Components/RSSReader.dart';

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
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).exerciseButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXERCISE)),
              Divider(height: 20, color: Colors.transparent),
              // MainButton(title: T(ctx).openCourse, onPressed: () => launchURL("https://androidfromzero.com")),
              // Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).openWebsite, onPressed: () => launchURL("https://androidfromzero.com")),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).iconsListButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.COMMON_ICONS)),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).featuredAppsButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.FEATURED_APPS)),
              Divider(height: 10, color: Colors.transparent),
              Divider(height: 30, color: Colors.black),
              Divider(height: 10, color: Colors.transparent),
              RSSReader(),
            ],
          ),
        ),
      ),
    );
  }
}

class MainButton extends StatelessWidget {
  final String title;
  final Function onPressed;

  const MainButton({
    Key key,
    this.title,
    this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext ctx) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: Theme.of(ctx).textTheme.headline5,
            textAlign: TextAlign.right,
          ),
        ),
      ),
    );
  }
}
