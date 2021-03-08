import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class VerifierFormField extends StatefulWidget {
  final String label;
  final String desiredInput;
  final bool caseSensitive;
  final bool isFinished;
  final Function onDesiredInput;

  final String initialValue;

  VerifierFormField({this.label, this.desiredInput, this.onDesiredInput, this.initialValue, this.caseSensitive = true, this.isFinished = false});

  @override
  _VerifierFormFieldState createState() => _VerifierFormFieldState();
}

class _VerifierFormFieldState extends State<VerifierFormField> {
  bool completed = false;
  bool soFarSoGood;

  @override
  Widget build(BuildContext ctx) {
    completed = widget.isFinished || completed;

    return Column(
      children: [
        ListTile(
          selected: completed,
          selectedTileColor: Colors.lightGreen,
          contentPadding: EdgeInsets.all(completed ? 4 : 0),
          trailing: completed
              ? Icon(
                  Icons.check,
                  color: Colors.black,
                  size: 40,
                )
              : null,
          title: TextFormField(
            initialValue: widget.initialValue,
            onChanged: (value) {
              setState(() {
                soFarSoGood = value == widget.desiredInput.substring(0, value.length);
              });

              if (value == widget.desiredInput || (!widget.caseSensitive && value.toLowerCase() == widget.desiredInput.toLowerCase())) {
                if (completed != true) {
                  widget.onDesiredInput();
                  setState(() {
                    completed = true;
                  });
                }
              }
            },
            decoration: new InputDecoration(
              labelText: widget.label,
              fillColor: Colors.white,
              border: new OutlineInputBorder(
                borderRadius: new BorderRadius.circular(25.0),
                borderSide: new BorderSide(),
              ),
              //fillColor: Colors.green
            ),
            style: new TextStyle(
              fontFamily: "Poppins",
            ),
          ),
        ),
        if (!completed && soFarSoGood != null)
          Text(
            T(ctx).verifiableFormField(soFarSoGood),
            style: TextStyle(color: soFarSoGood ? Colors.green : Colors.red),
          )
      ],
    );
  }
}
