import 'package:flutter/material.dart';

class HorizontalDivider extends StatelessWidget {
  final double height;

  HorizontalDivider({@required this.height});

  @override
  Widget build(BuildContext ctx) {
    return Divider(height: height, thickness: 0, color: Colors.transparent);
  }
}
