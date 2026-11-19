import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

class ClipboardCheckingInput extends StatefulWidget {
  final String label;
  final String initialValue;
  /// null (default) wraps the sentence, so no word is cut off at the field edge.
  final int? maxLines;
  final String desiredSelection;

  final Function onDesiredInput;

  const ClipboardCheckingInput({super.key, required this.label, required this.initialValue, required this.desiredSelection, required this.onDesiredInput, this.maxLines});

  @override
  State<ClipboardCheckingInput> createState() => _ClipboardCheckingInputState();
}

class _ClipboardCheckingInputState extends State<ClipboardCheckingInput> {
  bool completed = false;
  final myController = TextEditingController();

  @override
  void initState() {
    super.initState();

    myController.addListener(_checkClipboard);
    myController.text = widget.initialValue;
  }

  Future<void> _checkClipboard() async {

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
    myController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    return Column(
      children: [
        ListTile(
          selected: completed,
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
