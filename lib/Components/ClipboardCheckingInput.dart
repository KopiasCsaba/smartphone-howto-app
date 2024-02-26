import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ClipboardCheckingInput extends StatefulWidget {
  final String label;
  final String initialValue;
  final int maxLines;
  final String desiredSelection;

  final Function onDesiredInput;

  const ClipboardCheckingInput({super.key, required this.label, required this.initialValue, required this.desiredSelection, required this.onDesiredInput, this.maxLines = 1});

  @override
  _ClipboardCheckingInputState createState() => _ClipboardCheckingInputState();
}

class _ClipboardCheckingInputState extends State<ClipboardCheckingInput> {
  bool completed = false;
  final myController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Start listening to changes.
    myController.addListener(_printLatestValue);
    myController.text = widget.initialValue;
  }

  // void _getClipboard() async {
  //   ClipboardData data = await Clipboard.getData(Clipboard.kTextPlain);
  //
  //   setState(() {
  //     clipboardText = data.text;
  //   });
  // }

  _printLatestValue() async {
    // print("SELECTION: ${myController.selection.start} - ${myController.selection.end}  ");

    ClipboardData? data = await Clipboard.getData(Clipboard.kTextPlain);

    if (data != null && data.text == widget.desiredSelection) {
      setState(() {
        completed = true;
      });
      widget.onDesiredInput();
    }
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
      ],
    );
  }
}
