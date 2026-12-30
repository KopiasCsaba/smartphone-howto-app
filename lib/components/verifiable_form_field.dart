import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../app/i10n/vocabulary.dart';
import 'checked_input_decoration.dart';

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
  State<VerifierFormField> createState() => _VerifierFormFieldState();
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

  bool get _isEditing => widget.useStillError || (widget.initialValue?.isNotEmpty ?? false);

  String _norm(String s) => widget.caseSensitive ? s : s.toLowerCase();

  @override
  Widget build(BuildContext ctx) {
    completed = widget.isFinished || completed;

    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: CompletionBackground(
            completed: completed,
            child: TextFormField(
              controller: c,
              // Wrap long sentences instead of hiding their end, but keep the "done" key.
              maxLines: null,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              onChanged: (raw) {
                // A tapped keyboard suggestion appends a space: ignore trailing whitespace.
                final value = _norm(raw.trimRight());
                final desired = _norm(widget.desiredInput);
                setState(() {
                  soFarSoGood = value == desired.substring(0, min(value.length, desired.length));
                });

                if (value == desired) {
                  if (completed != true) {
                    setState(() {
                      completed = true;
                    });
                    widget.onDesiredInput();
                  }
                }
              },
              decoration: checkedInputDecoration(label: widget.label, completed: completed),
              style: const TextStyle(
                fontFamily: "Poppins",
              ),
            ),
          ),
        ),
        if (!completed && soFarSoGood != null)
          Text(
            T(ctx).verifiableFormField(soFarSoGood, _isEditing),
            // While editing a given sentence (e.g. deleting it), "not matching yet" is expected
            // progress, not an error.
            style: TextStyle(color: soFarSoGood! ? Colors.green : (_isEditing ? Colors.brown : Colors.red)),
          ),
        if (c.text != widget.initialValue && (widget.initialValue?.isNotEmpty ?? false) && !completed)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => setState(() {
                c.text = widget.initialValue ?? "";
                soFarSoGood = null;
              }),
              icon: const Icon(Icons.refresh),
              label: Text(T(ctx).generalRetry),
            ),
          ),
      ],
    );
  }
}
