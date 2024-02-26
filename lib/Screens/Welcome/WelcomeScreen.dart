import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../App/Constants.dart';
import '../../App/i10n/Vocabulary.dart';
import '../../Components/RSSReader.dart';
import '../../Components/SimplePopupMenuButton.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(T(context).welcomeTitle),
        actions: [
          SimplePopupMenuButton(
            options: T(context).welcomeMenuLabels,
            groupName: "",
            // ignore: unnecessary_this
            onSelect: (String k, String selectedItem) => this.selectElement(context, k, selectedItem),
          )
        ],
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: ListView(
            children: [
              Text(T(context).welcomeContentTitle, style: Theme.of(context).textTheme.displaySmall),
              const Divider(height: 10, color: Colors.transparent),
              Text(T(context).welcomeContent, style: Theme.of(context).textTheme.titleLarge),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).exerciseButton, onPressed: () => Navigator.of(context).pushNamed(Nav.EXERCISE)),
              // MainButton(title: T(ctx).openCourse, onPressed: () => launchURL("https://androidfromzero.com")),
              // Divider(height: 20, color: Colors.transparent),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).iconsListButton, onPressed: () => Navigator.of(context).pushNamed(Nav.COMMON_ICONS)),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).featuredAppsButton, onPressed: () => Navigator.of(context).pushNamed(Nav.FEATURED_APPS)),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).openWebsite, onPressed: () => launchUrlString("https://androidfromzero.com")),
              const Divider(height: 10, color: Colors.transparent),
              // Divider(height: 30, color: Colors.black),
              const Divider(height: 10, color: Colors.transparent),
              const RSSReader(),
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
            TextButton(child: Text(T(ctx).welcomeLicenseWebsite), onPressed: () => launchUrlString("https://androidfromzero.com")),
          ],
        );
        break;
      case Vocabulary.welcomeMenuLabelFeedbackIndex:
        launchUrlString("https://androidfromzero.com/contact/");
        break;
    }
  }
}

class MainButton extends StatelessWidget {
  final String title;
  final void Function() onPressed;

  const MainButton({
    super.key,
   required this.title,
   required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            // style: Theme.of(ctx).textTheme.headline5,
            textAlign: TextAlign.right,
          ),
        ),
      ),
    );
  }
}
