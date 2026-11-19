import 'package:material_ui/material_ui.dart';

import '../app/i10n/vocabulary.dart';

class ResultCard extends StatefulWidget {
  final TranslationKey content;
  final bool success;
  final bool complete;
  final bool visible;

  const ResultCard({super.key, required this.content, required this.success, required this.visible, required this.complete});

  @override
  State<ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool isCompleted() {
    return widget.success && widget.complete;
  }

  @override
  void didUpdateWidget(ResultCard oldWidget) {
    if (widget.complete) {
      _controller.forward();
    } else {
      _controller.reset();
    }
    super.didUpdateWidget(oldWidget);
  }

  @override
  Widget build(BuildContext ctx) {
    if (!widget.visible) {
      return Container();
    }
    return Card(
      color: isCompleted() ? Colors.lightGreen[300] : Colors.blue[50],
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        trailing: !isCompleted()
            ? null
            : RotationTransition(
                turns: Tween(begin: 0.9, end: 1.1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic)),
                child: const Text(
                  "🎉",
                  style: TextStyle(fontSize: 26),
                )),
        title: Text(
          T(ctx).key(widget.content),
          // The card is light green/blue in both themes, so the text stays dark.
          style: Theme.of(ctx).textTheme.bodyLarge!.copyWith(color: Colors.black87),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
