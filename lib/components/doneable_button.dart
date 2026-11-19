import 'package:material_ui/material_ui.dart';

class DoneableButton extends StatelessWidget {
  final void Function()? onPressed;
  final Widget child;
  final bool done;

  const DoneableButton({super.key, required this.onPressed, required this.child, this.done = false});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (done) const Icon(Icons.check, size: 35),
          // Long labels wrap instead of overflowing once the check mark is shown.
          Flexible(child: child),
        ],
      ),
    );
  }
}
