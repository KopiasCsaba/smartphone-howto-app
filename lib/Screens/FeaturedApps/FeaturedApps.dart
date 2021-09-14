import 'package:flutter/material.dart';
import 'package:learn_android/App/Common.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class FeaturedApps extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) {
    List<FeaturedAppDescription> fas = T(ctx).featuredApps;
    fas.sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).featuredAppsButton)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).featuredAppsTitle, style: Theme.of(ctx).textTheme.headline3),
              Divider(height: 10, color: Colors.transparent),
              Text(T(ctx).featuredAppsContent, style: Theme.of(ctx).textTheme.headline6),
              Divider(height: 20, color: Colors.transparent),
              ListView.builder(
                physics: ScrollPhysics(),
                shrinkWrap: true,
                reverse: false,
                itemBuilder: (_, int index) => FeaturedAppLE(app: fas[index]),
                itemCount: fas.length,
              ),
              Divider(height: 20, color: Colors.transparent),
              ElevatedButton(onPressed: () => Navigator.of(ctx).pop(), child: Text(T(ctx).generalBack)),
            ],
          ),
        ),
      ),
    );
  }
}

class FeaturedAppLE extends StatelessWidget {
  final FeaturedAppDescription app;

  const FeaturedAppLE({Key key, this.app}) : super(key: key);

  @override
  Widget build(BuildContext ctx) {
    return ListTile(
      title: Text(
        app.name,
        style: Theme.of(ctx).textTheme.headline5.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(app.label),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: app.links.containsKey(FeaturedAppLinkType.FDroid) ? () => launchURL(app.links[FeaturedAppLinkType.FDroid]) : null, child: Text("F-Droid")),
              SizedBox(width: 5),
              ElevatedButton(onPressed: app.links.containsKey(FeaturedAppLinkType.GooglePlay) ? () => launchURL(app.links[FeaturedAppLinkType.GooglePlay]) : null, child: Text("Google Play")),
            ],
          ),
        ],
      ),
    );
  }
}
