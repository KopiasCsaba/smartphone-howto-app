import 'package:material_ui/material_ui.dart';

import '../app/constants.dart';

/// [factor] times the system font size for Markdown, whose style sheet replaces the route's text
/// scale (system size × [routeTextScale]) instead of multiplying it.
TextScaler markdownTextScaler(BuildContext ctx, double factor) =>
    TextScaler.linear(MediaQuery.textScalerOf(ctx).scale(1) / routeTextScale * factor);

class HorizontalDivider extends StatelessWidget {
  final double height;

  const HorizontalDivider({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return Divider(height: height, thickness: 0, color: Colors.transparent);
  }
}
