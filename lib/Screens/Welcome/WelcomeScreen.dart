import 'package:flutter/material.dart';
import 'package:learn_android/App/Common.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/Components/RSSReader.dart';
import 'package:learn_android/Components/SimplePopupMenuButton.dart';
import 'package:package_info_plus/package_info_plus.dart';

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) {
    return Scaffold(
      appBar: AppBar(
        title: Text(T(ctx).welcomeTitle),
        actions: [
          SimplePopupMenuButton(
            options: T(ctx).welcomeMenuLabels,
            groupName: "",
            onSelect: (String k, String selectedItem) => this.selectElement(ctx, k, selectedItem),
          )
        ],
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).welcomeContentTitle, style: Theme.of(ctx).textTheme.headline3),
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).welcomeContent, style: Theme.of(ctx).textTheme.headline6),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).exerciseButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.EXERCISE)),
              // MainButton(title: T(ctx).openCourse, onPressed: () => launchURL("https://androidfromzero.com")),
              // Divider(height: 20, color: Colors.transparent),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).iconsListButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.COMMON_ICONS)),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).featuredAppsButton, onPressed: () => Navigator.of(ctx).pushNamed(Nav.FEATURED_APPS)),
              Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(ctx).openWebsite, onPressed: () => launchURL("https://androidfromzero.com")),
              Divider(height: 10, color: Colors.transparent),
              // Divider(height: 30, color: Colors.black),
              Divider(height: 10, color: Colors.transparent),
              RSSReader(),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> selectElement(BuildContext ctx, String key, String selectedItem) async {
    int selection = T(ctx).welcomeMenuLabels.indexOf(selectedItem);
    switch (selection) {
      case Vocabulary.welcomeMenuLabelAboutIndex:
        PackageInfo packageInfo = await PackageInfo.fromPlatform();

        showAboutDialog(
          context: ctx,
          applicationVersion: "${packageInfo.version}-${packageInfo.buildNumber}",
          applicationLegalese: T(ctx).welcomeLicenseText,
          applicationIcon: SizedBox(width: 100, child: Image.asset('assets/app/ic_launcher.png')),
          children: [
            TextButton(child: Text(T(ctx).welcomeLicenseWebsite), onPressed: () => launchURL("https://androidfromzero.com")),
          ],
        );
        break;
      case Vocabulary.welcomeMenuLabelFeedbackIndex:
        launchURL("https://androidfromzero.com/contact/");
        break;
    }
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
