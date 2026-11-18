import 'dart:math';

import 'package:flutter/material.dart';

import '../app/i10n/vocabulary.dart';

class VerifierFormField extends StatefulWidget {
  final String label;
  final String desiredInput;
  final bool caseSensitive;
  final bool isFinished;
  final Function onDesiredInput;

  final String? initialValue;

  final bool useStillError;

  const VerifierFormField({super.key, required this.label, required this.desiredInput, required this.onDesiredInput, this.initialValue, this.caseSensitive = true, this.isFinished = false, this.useStillError = false});

  @override
  _VerifierFormFieldState createState() => _VerifierFormFieldState();
}

class _VerifierFormFieldState extends State<VerifierFormField> {
  bool completed = false;
  bool? soFarSoGood;

  late TextEditingController c;

  @override
  void initState() {
    super.initState();
    c = TextEditingController(text: widget.initialValue);
  }

  @override
  Widget build(BuildContext ctx) {
    // print("${widget.label} - finished: ${widget.isFinished ? "t" : "f"} - completed: ${completed ? "t" : "f"} sofarSoGood: $soFarSoGood");
    completed = widget.isFinished || completed;

    return Column(
      children: [
        ListTile(
          // selected: completed,
          selectedTileColor: Colors.lightGreen,
          contentPadding: EdgeInsets.all(completed ? 4 : 0),
          trailing: completed
              ? const Icon(
                  Icons.check,
                  color: Colors.green,
                  size: 30,
                )
              : null,
          title: TextFormField(
            controller: c,
            // initialValue: widget.initialValue,
            onChanged: (value) {
              // print(value);
              setState(() {
                soFarSoGood = value == widget.desiredInput.substring(0, min(value.length, widget.desiredInput.length));
              });

              if (value == widget.desiredInput || (!widget.caseSensitive && value.toLowerCase() == widget.desiredInput.toLowerCase())) {
                if (completed != true) {
                  setState(() {
                    // print("COMPLETED!");
                    completed = true;
                  });
                  widget.onDesiredInput();
                }
              }
            },
            decoration: InputDecoration(
              labelText: widget.label,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(25.0),
                borderSide: const BorderSide(),
              ),
              //fillColor: Colors.green
            ),
            style: const TextStyle(
              fontFamily: "Poppins",
            ),
          ),
        ),
        if (!completed && soFarSoGood != null)
          Text(
            T(ctx).verifiableFormField(soFarSoGood, widget.useStillError),
            style: TextStyle(color: soFarSoGood! ? Colors.green : Colors.red),
          ),
        if (c.text != widget.initialValue && (widget.initialValue?.isNotEmpty ?? false) && !completed)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => c.text = widget.initialValue ?? "",
              icon: const Icon(Icons.refresh),
              label: Text(T(ctx).generalRetry),
            ),
          ),
      ],
    );
  }
}
