import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class ClipboardCheckingInput extends StatefulWidget {
  final String label;
  final String initialValue;
  final int maxLines;
  final String desiredSelection;

  final Function onDesiredInput;

  ClipboardCheckingInput({this.label, this.initialValue, this.desiredSelection, this.onDesiredInput, this.maxLines = 1});

  @override
  _ClipboardCheckingInputState createState() => _ClipboardCheckingInputState();
}

class _ClipboardCheckingInputState extends State<ClipboardCheckingInput> {
  bool completed = false;
  final myController = TextEditingController();
  String selectedText;

  @override
  void initState() {
    super.initState();

    // Start listening to changes.
    myController.addListener(_printLatestValue);
    myController.text = widget.initialValue;
  }

  String clipboardText;

  void _getClipboard() async {
    ClipboardData data = await Clipboard.getData(Clipboard.kTextPlain);

    setState(() {
      clipboardText = data.text;
    });
  }

  _printLatestValue() async {
    print("SELECTION: ${myController.selection.start} - ${myController.selection.end}  ");
    String w;

    ClipboardData data = await Clipboard.getData(Clipboard.kTextPlain);

    if (data.text == widget.desiredSelection) {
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
            readOnly: true,
            controller: myController,
            maxLines: widget.maxLines,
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
      ],
    );
  }
}
