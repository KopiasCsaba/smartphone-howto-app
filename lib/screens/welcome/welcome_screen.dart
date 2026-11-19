import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../components/simple_popup_menu_button.dart';
import '../../components/sponsor_card.dart';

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
            onSelect: (String k, String selectedItem) => selectElement(context, k, selectedItem),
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
              MainButton(title: T(context).exerciseButton, onPressed: () => Navigator.of(context).pushNamed(Nav.exercise)),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).iconsListButton, onPressed: () => Navigator.of(context).pushNamed(Nav.commonIcons)),
              const Divider(height: 20, color: Colors.transparent),
              MainButton(title: T(context).featuredAppsButton, onPressed: () => Navigator.of(context).pushNamed(Nav.featuredApps)),
              const Divider(height: 100, color: Colors.transparent),
              MainButton(title: T(context).openWebsite, onPressed: () => launchUrlString("https://smartphonehowto.com")),
              const SponsorCard(),
              const Divider(height: 10, color: Colors.transparent),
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
        if (!ctx.mounted) return;

        showAboutDialog(
          context: ctx,
          applicationVersion: "${packageInfo.version}-${packageInfo.buildNumber}",
          applicationLegalese: T(ctx).welcomeLicenseText,
          // Smaller, rounded icon: leaves the app name room to fit on one line.
          applicationIcon: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: SizedBox(width: 64, child: Image.asset('assets/app/ic_launcher.png')),
          ),
          children: [
            TextButton(child: Text(T(ctx).welcomeLicenseWebsite), onPressed: () => launchUrlString("https://smartphonehowto.com")),
          ],
        );
        break;
      case Vocabulary.welcomeMenuLabelFeedbackIndex:
        launchUrlString("https://smartphonehowto.com/#contact");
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
            style: const TextStyle(fontSize: 25.0),
            textAlign: TextAlign.right,
          ),
        ),
      ),
    );
  }
}
