import 'package:material_ui/material_ui.dart';

import '../../app/i10n/vocabulary.dart';
import '../welcome/welcome_screen.dart';

/// A stock photo shown in the app and where it comes from.
class PhotoCredit {
  final String asset;
  final String author;
  final String authorUrl;
  final String sourceUrl;

  const PhotoCredit(this.asset, this.author, this.authorUrl, this.sourceUrl);
}

/// All three were published on Pixabay before 9 January 2019: under section 4 of the Pixabay
/// terms (https://pixabay.com/service/terms/) such content is CC0.
const List<PhotoCredit> photoCredits = [
  PhotoCredit('assets/menu/summer.jpg', 'Larisa-K', 'https://pixabay.com/users/larisa-k-1107275/', 'https://pixabay.com/photos/flowers-meadow-sunlight-summer-276014/'),
  PhotoCredit('assets/menu/winter.jpg', 'JillWellington', 'https://pixabay.com/users/jillwellington-334088/', 'https://pixabay.com/photos/valentines-day-heart-cup-coffee-624440/'),
  PhotoCredit('assets/tabs/cabinet_en.jpg', 'Counselling', 'https://pixabay.com/users/counselling-440107/', 'https://pixabay.com/photos/hanging-files-file-cabinet-order-1920437/'),
];

const String cc0Url = 'https://creativecommons.org/publicdomain/zero/1.0/';
const String pixabayTermsUrl = 'https://pixabay.com/service/terms/';

/// Photo credits first, with links, then the button to the licenses of the software packages.
class LicensesScreen extends StatelessWidget {
  final LicensesScreenArguments args;

  const LicensesScreen(this.args, {super.key});

  @override
  Widget build(BuildContext ctx) {
    final textTheme = Theme.of(ctx).textTheme;
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).licensesTitle)),
      body: Scrollbar(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          children: [
            Text(T(ctx).licensesPhotosHeading, style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(T(ctx).licensesPhotosIntro),
            Wrap(children: [
              LinkText(T(ctx).licensesCc0, cc0Url),
              LinkText(T(ctx).licensesPixabayTerms, pixabayTermsUrl),
            ]),
            for (final photo in photoCredits) _PhotoCreditCard(photo),
            const SizedBox(height: 20),
            Text(T(ctx).licensesSoftwareHeading, style: textTheme.headlineSmall),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.icon(
                key: const Key('softwareLicenses'),
                onPressed: () => showLicensePage(
                  context: ctx,
                  applicationName: T(ctx).generalAppTitle,
                  applicationVersion: args.version,
                  applicationIcon: args.icon,
                  applicationLegalese: T(ctx).welcomeLicenseText,
                ),
                icon: const Icon(Icons.description_outlined),
                label: Text(T(ctx).licensesSoftwareButton),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class LicensesScreenArguments {
  final String version;
  final Widget icon;

  const LicensesScreenArguments(this.version, this.icon);
}

class _PhotoCreditCard extends StatelessWidget {
  final PhotoCredit photo;

  const _PhotoCreditCard(this.photo);

  @override
  Widget build(BuildContext ctx) {
    return Card(
      margin: const EdgeInsets.only(top: 12),
      clipBehavior: Clip.antiAlias,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(photo.asset, width: 96, height: 96, fit: BoxFit.cover, excludeFromSemantics: true),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(photo.asset.split('/').last, style: Theme.of(ctx).textTheme.titleMedium),
                  LinkText(T(ctx).licensesPhotoBy(photo.author), photo.authorUrl),
                  LinkText(T(ctx).licensesPhotoSource, photo.sourceUrl),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Underlined text in the primary colour that opens [url] in the browser.
class LinkText extends StatelessWidget {
  final String text;
  final String url;

  const LinkText(this.text, this.url, {super.key});

  @override
  Widget build(BuildContext ctx) {
    final color = Theme.of(ctx).colorScheme.primary;
    return Semantics(
      link: true,
      child: InkWell(
        onTap: () => WelcomeScreen.openInBrowser(ctx, url),
        child: Padding(
          // Keeps the tap target at least 48 dp high.
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
          child: Text(text, style: TextStyle(color: color, decoration: TextDecoration.underline, decorationColor: color)),
        ),
      ),
    );
  }
}
