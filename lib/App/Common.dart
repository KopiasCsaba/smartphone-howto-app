import 'package:url_launcher/url_launcher.dart';

void launchURL(String _url) async => await canLaunch(_url) ? await launch(_url) : print('Could not launch $_url');
void launchURL(String _url) async => await canLaunch(_url) ? await launch(_url) : print('Could not launch $_url');
