import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

class LoadingIndicatorsArguments {
  LoadingIndicatorType type;

  LoadingIndicatorsArguments({this.type});
}

enum LoadingIndicatorType {
  indefiniteCircular,
  indefiniteLinear,
  indefiniteAppBar,
  definiteCircular,
  definiteLinear,
  definiteAppBar,
}

List<LoadingIndicatorType> _circular = [
  LoadingIndicatorType.definiteCircular,
  LoadingIndicatorType.indefiniteCircular
];
List<LoadingIndicatorType> _linear = [
  LoadingIndicatorType.definiteLinear,
  LoadingIndicatorType.indefiniteLinear
];
List<LoadingIndicatorType> _definite = [
  LoadingIndicatorType.definiteCircular,
  LoadingIndicatorType.definiteLinear,
  LoadingIndicatorType.definiteAppBar
];

class LoadingIndicators extends StatefulWidget {
  final LoadingIndicatorsArguments args;

  LoadingIndicators(this.args, {Key key}) : super(key: key);

  @override
  _LoadingIndicatorsState createState() => _LoadingIndicatorsState();
}

class _LoadingIndicatorsState extends State<LoadingIndicators> {
  bool definite = false;
  Timer t;
  int elements;
  int currentElement = 1;
  Random rng = new Random();

  @override
  Widget build(BuildContext ctx) {
    Widget bottomIndicator;
    Widget mainIndicator;
    double value = definite ? ( (currentElement / elements)) : null;

    if (_circular.contains(widget.args.type)) {
      mainIndicator = Align(
          alignment: Alignment(0, -0.1),
          child: SizedBox(
              width: 100,
              height: 100,
              child: CircularProgressIndicator(
                value: value,
              )));
    } else if (_linear.contains(widget.args.type)) {
      mainIndicator = Align(
          alignment: Alignment(0, -0.1),
          child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.8,
              height: 10,
              child: LinearProgressIndicator(
                value: value,
              )));
    } else {
      mainIndicator = Container();
      bottomIndicator = MyLinearProgressIndicator(
        value: value,
      );
    }

    String loadingText = definite
        ? T(ctx).exercise9Feedback_LoadingTextDefinite(elements, currentElement)
        : T(ctx).exercise9Feedback_LoadingTextIndefinite;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            T(ctx).exercise9Feedback_LoadingTitle(widget.args.type.index),
          ),
          bottom: bottomIndicator,
        ),
        body: Container(
          child: Stack(
            children: [
              mainIndicator,
              Align(
                  alignment: Alignment(0, 0.2),
                  child: Text(
                    loadingText,
                    style: Theme.of(ctx).textTheme.bodyText1,
                    textAlign: TextAlign.center,
                  )),
            ],
          ),
        ));
  }

  @override
  void initState() {
    super.initState();

    if (_definite.contains(widget.args.type)) {
      setState(() {
        definite = true;
      });
    }

    elements = (definite ? 10 : 5) + rng.nextInt(5);
    t = Timer.periodic(Duration(milliseconds: 1000), (timer) {
      setState(() {
        currentElement++;
      });
      if (currentElement > elements) {
        Navigator.pop(context);
      }
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }
}

const double _kMyLinearProgressIndicatorHeight = 6.0;

class MyLinearProgressIndicator extends LinearProgressIndicator
    implements PreferredSizeWidget {
  MyLinearProgressIndicator({
    Key key,
    double value,
    Color backgroundColor,
    Animation<Color> valueColor,
  }) : super(
          key: key,
          value: value,
          backgroundColor: backgroundColor,
          valueColor: valueColor,
        ) {
    preferredSize = Size(double.infinity, _kMyLinearProgressIndicatorHeight);
  }

  @override
  Size preferredSize;
}
