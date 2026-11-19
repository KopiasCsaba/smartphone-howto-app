import 'package:material_ui/material_ui.dart';

import '../../app/i10n/vocabulary.dart';
import '../../components/info_card.dart';

class CommonIcons extends StatelessWidget {
  const CommonIcons({super.key});

  @override
  Widget build(BuildContext context) {
    List<IconDescription> cis = T(context).commonIconDescriptions;
    cis.sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      appBar: AppBar(title: Text(T(context).commonIconsTitle)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: ListView(
            children: [
              Text(T(context).commonIconsTitle, style: Theme.of(context).textTheme.displaySmall),
              const Divider(height: 10, color: Colors.transparent),
              InfoCard((Vocabulary v) => v.commonIconsContent),
              const Divider(height: 20, color: Colors.transparent),
              ListView.builder(
                physics: const ScrollPhysics(),
                shrinkWrap: true,
                reverse: false,
                itemBuilder: (_, int index) => CommonIconLE(icon: cis[index]),
                itemCount: cis.length,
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

class CommonIconLE extends StatelessWidget {
  final IconDescription icon;

  const CommonIconLE({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        icon.name,
        style: Theme.of(context).textTheme.headlineSmall!.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon.description),
          const SizedBox(height: 5),
          Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsetsDirectional.all(6),
                color: Colors.lightBlue[100],
                child: Icon(
                  icon.icon,
                  size: 100,
                  color: Colors.black87, // the tile is light blue in both themes
                ),
              )),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
