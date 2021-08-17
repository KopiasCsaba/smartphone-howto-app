import 'package:flutter/material.dart';

class DoneableButton extends StatelessWidget {
  final Function onPressed;
  final Widget child;
  final bool done;

  DoneableButton({this.onPressed, this.child, this.done = false});

  @override
  Widget build(BuildContext ctx) {
    return ElevatedButton(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          done
              ? Icon(
                  Icons.check,
                  color: Colors.green,
                )
              : Container(),
          child,
        ],
      ),
      onPressed: onPressed,
    );
  }
}
