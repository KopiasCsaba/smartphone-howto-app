import 'package:companion_app_v2/App/Common.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../App/i10n/Vocabulary.dart';
import '../BL/Services/AppPrefs.dart';

class RSSReader extends StatefulWidget {
  @override
  _RSSReaderState createState() => _RSSReaderState();
}

class _RSSReaderState extends State<RSSReader> {
  @override
  Widget build(BuildContext ctx) {
    // @TODO Fix this, webfeed is too old, conflicts on intl
    return Text("");
  }

}
// class _RSSReaderState extends State<RSSReader> {
//   static const String FEED_URL = 'https://androidfromzero.com/feed/';
//
//   RssFeed _feed; // RSS Feed Object
//   String _rssContent;
//
//   load() async {
//     loadFeed().then((result) {
//       if (null == result || result.toString().isEmpty) {
//         return;
//       }
//
//       // Method to help refresh the RSS data.
//       setState(() {
//         _feed = result;
//       });
//     });
//   }
//
//   Future<RssFeed> loadFeed() async {
//     try {
//       final client = http.Client();
//       final response = await client.get(Uri.parse(FEED_URL));
//       if (response?.body != null && response.body.trim() != "") {
//         AppPrefs().setRssContent(response.body);
//       }
//       // return RssFeed.parse(response.body);
//     } catch (e) {
//       // handle any exceptions here
//     }
//     return null;
//   }
//
//   // call the load() method which loads the RSS feed and UI.
//   @override
//   void initState() {
//     super.initState();
//     load();
//   }
//
//   @override
//   Widget build(BuildContext ctx) {
//     _rssContent = ctx.select((AppPrefs s) => s.getRssContent());
//     try {
//       _feed = RssFeed.parse(_rssContent);
//     } catch (e) {}
//
//     if (null == _feed || null == _feed.items) {
//       return Container();
//     }
//
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.stretch,
//       children: <Widget>[
//         Text(T(ctx).rssHeader1, style: Theme.of(ctx).textTheme.headline3),
//         Divider(height: 10, color: Colors.transparent),
//         RichText(
//           text: TextSpan(children: [
//             // WidgetSpan(child: Icon(Icons.info, size: 20)),
//             // TextSpan(text: " "),
//             // TextSpan(text: T(ctx).key(content).trim(), style: Theme.of(ctx).textTheme.bodyText1),
//             WidgetSpan(
//                 child: MarkdownBody(
//               onTapLink: (text, url, title) {
//                 launchUrlString(url ?? "");
//               },
//               data: T(ctx).rssHeader2.trim(),
//               styleSheet: MarkdownStyleSheet(textScaleFactor: 1.4),
//             )),
//           ]),
//         ),
//         Divider(height: 10, color: Colors.transparent),
//         Container(
//           child: ListView.builder(
//             physics: ScrollPhysics(),
//             shrinkWrap: true,
//             padding: EdgeInsets.all(5.0),
//             itemCount: _feed.items.length,
//             itemBuilder: buildArticle,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget buildArticle(BuildContext context, int index) {
//     final item = _feed.items[index];
//     return Card(
//       elevation: 2.0,
//       margin: new EdgeInsets.symmetric(horizontal: 0.0, vertical: 2.0),
//       child: ListTile(
//         contentPadding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
//         title: Padding(
//           padding: const EdgeInsets.fromLTRB(0, 0, 0, 5),
//           child: Text(item.title, style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.w500), maxLines: 3, overflow: TextOverflow.ellipsis),
//         ),
//         subtitle: Text(item.description.toString(), style: TextStyle(fontSize: 15.0, fontWeight: FontWeight.w300), maxLines: 3, overflow: TextOverflow.ellipsis),
//         trailing: Icon(Icons.keyboard_arrow_right, color: Colors.black, size: 30.0),
//         leading: Container(
//           padding: EdgeInsets.only(right: 12.0),
//           decoration: new BoxDecoration(border: new Border(right: new BorderSide(width: 1.0, color: Colors.black))),
//           child: Icon(Icons.web, color: Colors.black),
//         ),
//         // contentPadding: EdgeInsets.all(5.0),
//         onTap: () => launchURL(item.link),
//       ),
//     );
//   }
// }
