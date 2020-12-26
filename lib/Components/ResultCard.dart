import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class ResultCard extends StatefulWidget {
  final TranslationKey content;
  final bool success;
  final bool complete;
  final bool visible;

  ResultCard({this.content, this.success, this.visible, this.complete});

  @override
  _ResultCardState createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard> with SingleTickerProviderStateMixin {
  AnimationController _controller;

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
    if (!this.widget.visible) {
      return Container();
    }
    return Card(
      color: widget.success ? Colors.lightGreen[300] : Colors.blue[50],
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        trailing: !widget.complete
            ? null
            : RotationTransition(
                turns: Tween(begin: 0.9, end: 1.1).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOutCubic)),
                child: Text(
                  "🎉",
                  style: TextStyle(fontSize: 26),
                )),
        title: Text(
          T(ctx).key(widget.content),
          style: Theme.of(ctx).textTheme.bodyText1,
          textAlign: TextAlign.center,
        ),
      ),
      // child: Column(
      //   children: [
      //     Row(
      //       children: [
      //         Icon(Icons.build),
      //         Padding(
      //           padding: const EdgeInsets.all(8.0),
      //           child: Text(
      //             T(ctx).key(content),
      //             style: Theme.of(ctx).textTheme.bodyText1,
      //             textAlign: TextAlign.center,
      //           ),
      //         ),
      //       ],
      //     )
      //   ],
      // ),
    );
  }
}
