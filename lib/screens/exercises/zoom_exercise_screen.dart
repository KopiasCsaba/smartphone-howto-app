import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:photo_view/photo_view.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/exercise_title.dart';

class ZoomExerciseScreen extends StatefulWidget {
  const ZoomExerciseScreen({super.key});

  @override
  State<ZoomExerciseScreen> createState() => _ZoomExerciseScreenState();
}

class _ZoomExerciseScreenState extends State<ZoomExerciseScreen> {
  static const double defaultScale = 0.1;
  static const defaultRotation = 45 * pi / 180;
  int successCount = 0;
  int resetCount = 0;
  late PhotoViewControllerBase controller;
  late PhotoViewScaleStateController scaleStateController;
  int currentRotation = 0;
  int currentScale = 0;
  double? initialScale;
  Widget? resultWidget;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    controller = PhotoViewController()
      ..rotation = 0.9
      ..scale = defaultScale
      ..outputStateStream.listen(onController);
    reset();
    scaleStateController = PhotoViewScaleStateController()..outputScaleStateStream.listen(onScaleState);

    super.initState();
  }

  void reset() {
    controller.rotation = defaultRotation;
    controller.scale = defaultScale;
  }

  void onController(PhotoViewControllerValue value) {
    if (initialScale == null) {
      setState(() {
        initialScale = value.scale;
      });
    }

    double rDegree = ((value.rotation) * 180 / pi) % 360;
    double rDev = rDegree > 180 ? 360 - rDegree : rDegree;

    double sMaxDev = 0.15;
    double sDev = (initialScale! - (value.scale ?? initialScale ?? 1)).abs();
    setState(() {
      currentRotation = 100 - (((rDev / 45) * 100).round());
      currentScale = min(100, sDev / sMaxDev * 100).toInt();
    });

    if (currentRotation > 90 && currentScale >= 100 && resetCount >= successCount) {
      setState(() {
        successCount++;
        if (successCount >= 5) {
          AppPrefs().setExerciseCompleted(Nav.exeZoomExerciseScreen);
        }
      });

      Timer(const Duration(milliseconds: 1000), () {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          curve: Curves.easeOut,
          duration: const Duration(milliseconds: 200),
        );
      });
    }
  }

  void onScaleState(PhotoViewScaleState scaleState) {
  }

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeZoomExerciseScreen));
    bool isDone = successCount >= 5;

    if (successCount == resetCount) {
      resultWidget = Table(columnWidths: const {
        0: FlexColumnWidth(10),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(10),
      }, children: [
        TableRow(children: [
          TableCell(child: Center(child: Text(T(ctx).exercise1Zoom_scale))),
          const TableCell(child: VerticalDivider(width: 1)),
          TableCell(child: Center(child: Text(T(ctx).exercise1Zoom_rotation))),
        ]),
        TableRow(children: [
          TableCell(
              child: LinearProgressIndicator(
            value: currentScale / 100,
            minHeight: 10,
            valueColor: AlwaysStoppedAnimation<Color>(currentScale < 100 ? Colors.orange : Colors.green),
          )),
          const TableCell(child: VerticalDivider(width: 1)),
          TableCell(
              child: LinearProgressIndicator(
            value: currentRotation / 100,
            valueColor: AlwaysStoppedAnimation<Color>(currentRotation < 90 ? Colors.orange : Colors.green),
            minHeight: 10,
          )),
        ]),
      ]);
    } else {
      resultWidget = ConstrainedBox(
        constraints: const BoxConstraints(minWidth: double.infinity),
        child: FilledButton(
          onPressed: () {
            setState(() {
              resetCount++;
            });
            reset();
          },
          child: Text(T(ctx).exercise1Zoom_reset),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: ExerciseTitle(T(ctx).exercise1Zoom, completed: isCompleted),
      ),
      body: Column(
        children: [
          Expanded(
            child: Scrollbar(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InfoCard((Vocabulary v) => v.exercise1Zoom_intro),
                      const HorizontalDivider(height: 10),
                      Text(T(ctx).exercise1Zoom_Instruction, style: Theme.of(ctx).textTheme.bodyLarge),
                      ResultCard(
                        visible: (successCount > 0),
                        success: isDone,
                        complete: isDone,
                        content: (Vocabulary v) => v.exercise1Zoom_good(successCount),
                      ),

                      const HorizontalDivider(height: 10),
                      AnimatedSwitcher(
                        switchInCurve: Curves.fastOutSlowIn,
                        switchOutCurve: Curves.fastOutSlowIn,
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          return ScaleTransition(scale: animation, child: child);
                        },
                        duration: const Duration(milliseconds: 700),
                        child: resultWidget,
                      ),

                      const HorizontalDivider(height: 10),
                      FilledButton.icon(
                        onPressed: () => Navigator.of(ctx).pop(),
                        icon: const Icon(Icons.arrow_back),
                        label: Text(T(ctx).generalBack),
                      ),
                      const HorizontalDivider(height: 20),
                    ],
                  ),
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
                    initialScale: defaultScale,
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
