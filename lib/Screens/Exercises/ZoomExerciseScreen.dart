import 'dart:math';

import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

class ZoomExerciseScreen extends StatefulWidget {
  @override
  _ZoomExerciseScreenState createState() => _ZoomExerciseScreenState();
}

class _ZoomExerciseScreenState extends State<ZoomExerciseScreen> {
  int successCount = 0;
  int resetCount = 0;
  PhotoViewControllerBase controller;
  PhotoViewScaleStateController scaleStateController;
  int currentRotation = 0;
  int currentScale = 0;
  double initialScale;

  @override
  void initState() {
    controller = PhotoViewController()
      ..scale = 0.5
      ..outputStateStream.listen(onController);

    scaleStateController = PhotoViewScaleStateController()..outputScaleStateStream.listen(onScaleState);

    super.initState();
  }

  void onController(PhotoViewControllerValue value) {
    // print("onController ${value}");
    if (initialScale == null) {
      setState(() {
        initialScale = value.scale;
      });
    }

    double rDegree = ((value.rotation ?? 0) * 180 / pi) % 360;
    double rFullDev = 45.0;
    double rDev = min(rFullDev, rDegree > 360 - rFullDev ? 360 - rDegree : rDegree);
    print("degree: $rDegree, dev: $rDev, initialScale: ${initialScale} scale: ${value.scale}");

    double sMaxDev = 0.2;
    double sDev = (initialScale - (value?.scale ?? initialScale)).abs();
    setState(() {
      currentRotation = (rDev / rFullDev * 100).round();
      currentScale = min(100, sDev / sMaxDev * 100).toInt();
    });

    if (currentRotation == 100 && currentScale == 100 && resetCount >= successCount) {
      successCount++;
      if (successCount >= 5) {
        AppPrefs().setExerciseCompleted(Nav.EXE_ZOOM_EXERCISE_SCREEN);
      }
    }
  }

  void onScaleState(PhotoViewScaleState scaleState) {
    // print("onScaleState ${scaleState}");
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_ZOOM_EXERCISE_SCREEN));
    bool isDone = successCount >= 5;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise1Zoom + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Scrollbar(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: ListView(
                  shrinkWrap: true,
                  children: [
                    InfoCard((Vocabulary v) => v.exercise1Zoom_intro),
                    Text(T(ctx).exercise1Zoom_Instruction, style: Theme.of(ctx).textTheme.bodyText1),
                    Text("\n"),
                    Text(T(ctx).exercise1Zoom_currentValues(currentScale, currentRotation), style: Theme.of(ctx).textTheme.bodyText1),
                    Text("\n"),
                    if (successCount > 0)
                      Row(
                        children: [
                          Expanded(
                            flex: 7,
                            child: Text(
                              T(ctx).exercise1Zoom_good(successCount),
                              style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isDone ? Colors.green : Colors.black),
                            ),
                          ),
                          VerticalDivider(
                            width: 2,
                          ),
                          Expanded(
                            flex: 3,
                            child: Column(
                              children: [
                                if (successCount != resetCount)
                                  RaisedButton(
                                      color: Colors.lightGreen,
                                      onPressed: () {
                                        controller.reset();
                                        resetCount++;
                                      },
                                      child: Text(T(ctx).exercise1Zoom_reset)),
                                if (isDone)
                                  Text(
                                    "👏👏👏",
                                    textAlign: TextAlign.center,
                                    style: Theme.of(ctx).textTheme.bodyText1.copyWith(fontWeight: FontWeight.bold, color: isCompleted ? Colors.green : Colors.black),
                                  ),
                              ],
                            ),
                          )
                        ],
                      ),
                    RaisedButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(T(ctx).generalBack),
                    ),
                  ],
                ),
              ),
            ),
          ),
          GestureDetector(
            child: SizedBox(
              height: MediaQuery.of(ctx).size.height * 0.4,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 0.0),
                child: ClipRect(
                  child: PhotoView(
                    controller: controller,
                    scaleStateController: scaleStateController,
                    imageProvider: const AssetImage("assets/zoom.jpg"),
                    maxScale: PhotoViewComputedScale.covered * 15,
                    initialScale: PhotoViewComputedScale.contained * 0.8,
                    enableRotation: true,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
