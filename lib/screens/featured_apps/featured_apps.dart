import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../app/i10n/vocabulary.dart';
import '../../components/info_card.dart';

class FeaturedApps extends StatelessWidget {
  const FeaturedApps({super.key});

  @override
  Widget build(BuildContext context) {
    List<FeaturedAppDescription> fas = T(context).featuredApps;
    fas.sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      appBar: AppBar(title: Text(T(context).featuredAppsButton)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: ListView(
            children: [
              Text(T(context).featuredAppsTitle, style: Theme.of(context).textTheme.displaySmall),
              const Divider(height: 10, color: Colors.transparent),
              InfoCard((Vocabulary v) => v.featuredAppsContent),
              const Divider(height: 20, color: Colors.transparent),
              ListView.builder(
                physics: const ScrollPhysics(),
                shrinkWrap: true,
                reverse: false,
                itemBuilder: (_, int index) => FeaturedAppLE(app: fas[index]),
                itemCount: fas.length,
              ),
              const Divider(height: 20, color: Colors.transparent),
              FilledButton.icon(onPressed: () => Navigator.of(context).pop(), icon: const Icon(Icons.arrow_back), label: Text(T(context).generalBack)),
            ],
          ),
        ),
      ),
    );
  }
}

class FeaturedAppLE extends StatelessWidget {
  final FeaturedAppDescription app;

  const FeaturedAppLE({super.key, required this.app});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        app.name,
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(app.label),
          const SizedBox(height: 5),
          Align(
            alignment: Alignment.centerRight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (app.links.containsKey(FeaturedAppLinkType.fDroid))
                  SizedBox(
                    height: 38.3,
                    child: GestureDetector(
                      onTap: () => launchUrlString(app.links[FeaturedAppLinkType.fDroid]!),
                      child: Image.asset('assets/featured/get-it-on-fdroid.png'),
                    ),
                  ),
                const SizedBox(height: 8),
                if (app.links.containsKey(FeaturedAppLinkType.googlePlay))
                  SizedBox(
                    height: 38,
                    child: GestureDetector(
                      onTap: () => launchUrlString(app.links[FeaturedAppLinkType.googlePlay]!),
                      child: Image.asset('assets/featured/google-play-badge.png'),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
