import 'package:flutter/material.dart';

class HorizontalDivider extends StatelessWidget {
  final double height;

  const HorizontalDivider({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Divider(height: height, thickness: 0, color: Colors.transparent);
  }
}
