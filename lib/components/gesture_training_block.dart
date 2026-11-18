import 'package:material_ui/material_ui.dart';

class GestureTrainingBlock extends StatelessWidget {
  final String label;

  const GestureTrainingBlock({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Ink(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.teal, width: 2),
        color: Colors.teal,
        borderRadius: const BorderRadius.all(Radius.circular(7)),
      ),
      child: Align(
        alignment: Alignment.center,
        child: Text(label, style: const TextStyle(fontSize: 30.0, color: Colors.white), textAlign: TextAlign.center),
      ),
    );
  }
}
