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
        children: [
          done
              ? const Icon(
                  Icons.check,
                  color: Colors.black,
                  size: 35,
                )
              : Container(),
          child,
        ],
      ),
    );
  }
}
