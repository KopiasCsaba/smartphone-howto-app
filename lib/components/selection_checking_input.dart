import 'package:flutter/material.dart';

import '../app/i10n/vocabulary.dart';

class SelectionCheckingInput extends StatefulWidget {
  final String label;
  final String initialValue;
  final int maxLines;
  final String desiredSelection;

  final Function onDesiredInput;

  const SelectionCheckingInput({super.key, required this.label, required this.initialValue, required this.desiredSelection, required this.onDesiredInput, this.maxLines = 1});

  @override
  _SelectionCheckingInputState createState() => _SelectionCheckingInputState();
}

class _SelectionCheckingInputState extends State<SelectionCheckingInput> {
  bool completed = false;
  final myController = TextEditingController();
  String? selectedText;

  @override
  void initState() {
    super.initState();

    // Start listening to changes.
    myController.addListener(_printLatestValue);
    myController.text = widget.initialValue;
  }

  _printLatestValue() {
    // print("SELECTION: ${myController.selection.start} - ${myController.selection.end}  ");
    String? w;
    if (myController.selection.start != -1 && myController.selection.end != -1) {
      w = myController.value.text.substring(myController.selection.start, myController.selection.end);
      // print('Selected: $w');

      if (w == widget.desiredSelection) {
        setState(() {
          completed = true;
        });
        widget.onDesiredInput();
      }
    }

    setState(() {
      selectedText = (w != null && w.isNotEmpty) ? w : null;
    });
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is removed from the
    // widget tree.
    myController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    return Column(
      children: [
        ListTile(
          selected: completed,
          // selectedTileColor: Colors.lightGreen,
          contentPadding: EdgeInsets.all(completed ? 4 : 0),
          trailing: completed
              ? const Icon(
                  Icons.check,
                  color: Colors.green,
                  size: 30,
                )
              : null,
          title: TextFormField(
            readOnly: true,
            controller: myController,
            maxLines: widget.maxLines,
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
        Text(
          T(ctx).selectionCheckingInputSelectedText(selectedText),
          // style: TextStyle(color: soFarSoGood ? Colors.green : Colors.red),
        )
      ],
    );
  }
}
