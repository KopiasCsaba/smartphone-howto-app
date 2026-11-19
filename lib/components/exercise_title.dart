import 'package:material_ui/material_ui.dart';

import '../app/i10n/vocabulary.dart';

/// App bar title of an exercise: shrinks a long title to fit instead of cutting it off,
/// and marks a completed exercise with a check icon.
class ExerciseTitle extends StatelessWidget {
  final String title;
  final bool completed;

  const ExerciseTitle(this.title, {super.key, this.completed = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(title),
          ),
        ),
        if (completed)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 8),
            child: Icon(Icons.check_circle, semanticLabel: T(context).exerciseCompletedLabel),
          ),
      ],
    );
  }
}
