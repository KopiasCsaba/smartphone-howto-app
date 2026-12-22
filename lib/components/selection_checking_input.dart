import 'package:material_ui/material_ui.dart';

import '../app/i10n/vocabulary.dart';
import 'checked_input_decoration.dart';

class SelectionCheckingInput extends StatefulWidget {
  final String label;
  final String initialValue;
  /// null (default) wraps the sentence, so no word is cut off at the field edge.
  final int? maxLines;
  final String desiredSelection;

  final Function onDesiredInput;

  const SelectionCheckingInput({super.key, required this.label, required this.initialValue, required this.desiredSelection, required this.onDesiredInput, this.maxLines});

  @override
  State<SelectionCheckingInput> createState() => _SelectionCheckingInputState();
}

class _SelectionCheckingInputState extends State<SelectionCheckingInput> {
  bool completed = false;
  final myController = TextEditingController();
  String? selectedText;

  @override
  void initState() {
    super.initState();

    myController.addListener(_checkSelection);
    myController.text = widget.initialValue;
  }

  void _checkSelection() {
    String? w;
    if (myController.selection.start != -1 && myController.selection.end != -1) {
      w = myController.value.text.substring(myController.selection.start, myController.selection.end);

      if (w == widget.desiredSelection && !completed) {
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
    myController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext ctx) {
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: CompletionBackground(
            completed: completed,
            child: TextFormField(
              readOnly: true,
              controller: myController,
              maxLines: widget.maxLines,
              // The wide horizontal padding keeps the text, and so the selection handles, out of
              // the system back-gesture zone at the screen edges (gesture navigation).
              decoration: checkedInputDecoration(label: widget.label, completed: completed, horizontalPadding: 28),
              style: const TextStyle(
                fontFamily: "Poppins",
              ),
            ),
          ),
        ),
        Text(
          T(ctx).selectionCheckingInputSelectedText(selectedText),
        )
      ],
    );
  }
}
