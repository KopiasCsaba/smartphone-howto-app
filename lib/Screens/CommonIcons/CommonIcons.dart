import 'package:flutter/material.dart';
import 'package:learn_android/App/Common.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/Components/InfoCard.dart';

class CommonIcons extends StatelessWidget {
  @override
  Widget build(BuildContext ctx) {
    List<IconDescription> cis = T(ctx).commonIconDescriptions;
    cis.sort((a, b) => a.name.compareTo(b.name));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).commonIconsTitle)),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              Text(T(ctx).commonIconsTitle, style: Theme.of(ctx).textTheme.headline3),
              Divider(height: 10, color: Colors.transparent),
              InfoCard((Vocabulary v) => v.commonIconsContent),
              Divider(height: 20, color: Colors.transparent),
              ListView.builder(
                physics: ScrollPhysics(),
                shrinkWrap: true,
                reverse: false,
                itemBuilder: (_, int index) => CommonIconLE(icon: cis[index]),
                itemCount: cis.length,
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

class CommonIconLE extends StatelessWidget {
  final IconDescription icon;

  const CommonIconLE({Key key, this.icon}) : super(key: key);

  @override
  Widget build(BuildContext ctx) {
    return ListTile(
      title: Text(
        icon.name,
        style: Theme.of(ctx).textTheme.headline5.copyWith(fontWeight: FontWeight.bold),
      ),
      subtitle: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(icon.description),
          SizedBox(height: 5),
          Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: EdgeInsetsDirectional.all(6),
                color: Colors.lightBlue[100],
                child: Icon(
                  icon.icon,
                  size: 100,
                ),
              )),
          SizedBox(height: 15),
        ],
      ),
    );
  }
}
