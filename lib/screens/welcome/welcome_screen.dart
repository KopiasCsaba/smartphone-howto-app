import 'package:material_ui/material_ui.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../components/simple_popup_menu_button.dart';
import '../licenses/licenses_screen.dart';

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
              MainButton(
                key: const Key('enrollButton'),
                title: T(context).openWebsite,
                onPressed: () => openCourseWebsite(context),
              ),
              const Divider(height: 10, color: Colors.transparent),
            ],
          ),
        ),
      ),
    );
  }

  static const String courseUrl = "https://smartphonehowto.com";

  static const String feedbackUrl = "$courseUrl/#contact";

  static Future<void> openCourseWebsite(BuildContext ctx) => openInBrowser(ctx, courseUrl);

  /// Opens [url] in the browser, with a SnackBar fallback on devices without one.
  static Future<void> openInBrowser(BuildContext ctx, String url) async {
    bool opened;
    try {
      opened = await launchUrlString(url, mode: LaunchMode.externalApplication);
    } catch (_) {
      opened = false;
    }
    if (!opened && ctx.mounted) {
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(content: Text(T(ctx).noBrowser(url)), duration: const Duration(seconds: 4)),
      );
    }
  }

  Future<void> selectElement(BuildContext ctx, String key, String selectedItem) async {
    int selection = T(ctx).welcomeMenuLabels.indexOf(selectedItem);
    switch (selection) {
      case Vocabulary.welcomeMenuLabelAboutIndex:
        PackageInfo packageInfo = await PackageInfo.fromPlatform();
        if (!ctx.mounted) return;

        final String version = "${packageInfo.version}-${packageInfo.buildNumber}";
        // Smaller, rounded icon: leaves the app name room to fit on one line.
        final Widget icon = ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(width: 64, child: Image.asset('assets/app/ic_launcher.png')),
        );
        // Like showAboutDialog, but "View licenses" opens the app's own Licenses screen, which
        // lists the photo credits (with links) before the software licenses.
        showDialog<void>(
          context: ctx,
          builder: (BuildContext dctx) {
            final MaterialLocalizations l = MaterialLocalizations.of(dctx);
            return AlertDialog(
              scrollable: true,
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      icon,
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: ListBody(children: [
                            Text(T(dctx).generalAppTitle, style: Theme.of(dctx).textTheme.headlineSmall),
                            Text(version, style: Theme.of(dctx).textTheme.bodyMedium),
                            const SizedBox(height: 18),
                            Text(T(dctx).welcomeLicenseText, style: Theme.of(dctx).textTheme.bodySmall),
                          ]),
                        ),
                      ),
                    ],
                  ),
                  TextButton(child: Text(T(dctx).welcomeLicenseWebsite), onPressed: () => launchUrlString("https://smartphonehowto.com")),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(dctx).pop();
                    Navigator.of(ctx).pushNamed(Nav.licenses, arguments: LicensesScreenArguments(version, icon));
                  },
                  child: Text(l.viewLicensesButtonLabel),
                ),
                TextButton(onPressed: () => Navigator.of(dctx).pop(), child: Text(l.closeButtonLabel)),
              ],
            );
          },
        );
        break;
      case Vocabulary.welcomeMenuLabelFeedbackIndex:
        openInBrowser(ctx, feedbackUrl);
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
