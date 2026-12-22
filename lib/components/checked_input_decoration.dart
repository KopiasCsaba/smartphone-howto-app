import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _radius = BorderRadius.all(Radius.circular(25.0));

/// Room kept free on the right of every exercise field for the [CompletionBackground] checkmark.
/// It is reserved all the time, so completing a task never reflows the text.
const double completionCheckRoom = 56;

/// Decoration for the exercise text fields: a rounded outline whose label gains a checkmark and
/// whose border turns green once the task is done. Nothing changes size on completion, so the
/// text never reflows under the learner's finger (e.g. while dragging a selection handle).
InputDecoration checkedInputDecoration({required String label, required bool completed, double horizontalPadding = 20}) {
  final done = Colors.green.shade700;
  return InputDecoration(
    label: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label),
        if (completed) ...[
          const SizedBox(width: 4),
          Icon(Icons.check, color: done, size: 20),
        ],
      ],
    ),
    contentPadding: EdgeInsets.fromLTRB(horizontalPadding, 16, completionCheckRoom, 16),
    border: const OutlineInputBorder(borderRadius: _radius, borderSide: BorderSide()),
    enabledBorder: completed ? OutlineInputBorder(borderRadius: _radius, borderSide: BorderSide(color: done, width: 2)) : null,
    focusedBorder: completed ? OutlineInputBorder(borderRadius: _radius, borderSide: BorderSide(color: done, width: 2)) : null,
  );
}

/// Paints behind an exercise field: a light green tint and a big checkmark on the right once
/// [completed]. When a task is completed while on screen, the checkmark pops in, grows past its
/// size, settles, then fades to a faint watermark that stays; a light haptic tick goes with it.
/// It never takes layout space and ignores touches.
class CompletionBackground extends StatefulWidget {
  final bool completed;
  final Widget child;

  const CompletionBackground({super.key, required this.completed, required this.child});

  @override
  State<CompletionBackground> createState() => _CompletionBackgroundState();
}

class _CompletionBackgroundState extends State<CompletionBackground> with SingleTickerProviderStateMixin {
  static const double _restingOpacity = 0.22;

  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));

  late final Animation<double> _scale = TweenSequence<double>([
    TweenSequenceItem(tween: Tween(begin: 0.3, end: 1.25).chain(CurveTween(curve: Curves.easeOut)), weight: 25),
    TweenSequenceItem(tween: Tween(begin: 1.25, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)), weight: 15),
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 60),
  ]).animate(_c);

  late final Animation<double> _opacity = TweenSequence<double>([
    TweenSequenceItem(tween: ConstantTween(1.0), weight: 55),
    TweenSequenceItem(tween: Tween(begin: 1.0, end: _restingOpacity).chain(CurveTween(curve: Curves.easeIn)), weight: 45),
  ]).animate(_c);

  @override
  void initState() {
    super.initState();
    // Already done when the field appears (e.g. revisiting): show the resting state, no fanfare.
    if (widget.completed) _c.value = 1.0;
  }

  @override
  void didUpdateWidget(CompletionBackground old) {
    super.didUpdateWidget(old);
    if (widget.completed && !old.completed) {
      HapticFeedback.mediumImpact();
      _c.forward(from: 0);
    } else if (!widget.completed && old.completed) {
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final done = Colors.green.shade600;
    return Stack(
      children: [
        if (widget.completed)
          Positioned.fill(
            child: IgnorePointer(
              child: DecoratedBox(
                decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: _radius),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: AnimatedBuilder(
                      animation: _c,
                      builder: (_, child) => Opacity(
                        opacity: _opacity.value,
                        child: Transform.scale(scale: _scale.value, child: child),
                      ),
                      child: Icon(Icons.check_circle, color: done, size: 40),
                    ),
                  ),
                ),
              ),
            ),
          ),
        widget.child,
      ],
    );
  }
}
