import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import '../../app/i10n/vocabulary.dart';

class LoadingIndicatorsArguments {
  LoadingIndicatorType type;

  LoadingIndicatorsArguments({required this.type});
}

enum LoadingIndicatorType {
  indefiniteCircular,
  indefiniteLinear,
  indefiniteAppBar,
  definiteCircular,
  definiteLinear,
  definiteAppBar,
}

List<LoadingIndicatorType> _circular = [LoadingIndicatorType.definiteCircular, LoadingIndicatorType.indefiniteCircular];
List<LoadingIndicatorType> _linear = [LoadingIndicatorType.definiteLinear, LoadingIndicatorType.indefiniteLinear];
List<LoadingIndicatorType> _definite = [LoadingIndicatorType.definiteCircular, LoadingIndicatorType.definiteLinear, LoadingIndicatorType.definiteAppBar];

class LoadingIndicators extends StatefulWidget {
  final LoadingIndicatorsArguments args;

  const LoadingIndicators(this.args, {super.key});

  @override
  State<LoadingIndicators> createState() => _LoadingIndicatorsState();
}

class _LoadingIndicatorsState extends State<LoadingIndicators> {
  bool definite = false;
  late Timer t;
  late int elements;
  int currentElement = 1;
  Random rng = Random();

  @override
  Widget build(BuildContext ctx) {
    PreferredSizeWidget? bottomIndicator;
    Widget mainIndicator;
    double? value = definite ? ((currentElement / elements)) : null;

    if (_circular.contains(widget.args.type)) {
      mainIndicator = Align(
          alignment: const Alignment(0, -0.3),
          child: SizedBox(
              width: 100,
              height: 100,
              child: CircularProgressIndicator(
                value: value,
              )));
    } else if (_linear.contains(widget.args.type)) {
      mainIndicator = Align(
          alignment: const Alignment(0, -0.3),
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

    String loadingText = definite ? T(ctx).exercise9Feedback_LoadingTextDefinite(elements, currentElement) : T(ctx).exercise9Feedback_LoadingTextIndefinite;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            T(ctx).exercise9Feedback_LoadingTitle(widget.args.type.index),
          ),
          bottom: bottomIndicator,
        ),
        body: Stack(
          children: [
            mainIndicator,
            Align(
                alignment: const Alignment(0, 0.2),
                child: Text(
                  loadingText,
                  style: Theme.of(ctx).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                )),
          ],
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
    t = Timer.periodic(const Duration(milliseconds: 1000), (timer) {
      if (currentElement >= elements) {
        timer.cancel();
        Navigator.pop(context);
        return;
      }
      setState(() {
        currentElement++;
      });
    });
  }

  @override
  void dispose() {
    t.cancel();
    super.dispose();
  }
}

const double _kMyLinearProgressIndicatorHeight = 6.0;

class MyLinearProgressIndicator extends LinearProgressIndicator implements PreferredSizeWidget {
  const MyLinearProgressIndicator({
    super.key,
    super.value,
    super.backgroundColor,
    super.valueColor,
  }) : preferredSize = const Size(double.infinity, _kMyLinearProgressIndicatorHeight);

  @override
  final Size preferredSize;
}
