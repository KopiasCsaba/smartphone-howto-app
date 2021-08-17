import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/ActionableImageCard.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:learn_android/Components/SimplePopupMenuButton.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class ShareExerciseScreen1 extends StatefulWidget {
  @override
  _ShareExerciseScreen1State createState() => _ShareExerciseScreen1State();
}

class _ShareExerciseScreen1State extends State<ShareExerciseScreen1> {
  List<int> finishedTasks = [];

  final int taskCount = 2;

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_1);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_1));

    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise12Heading1 + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise12p1step1_1_Intro),
              HorizontalDivider(height: 20),

              /// ----------------------------
              MarkdownBody(
                data: T(ctx).exercise12p1step1_1_Instruction,
                styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
              ),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise12SharingText, style: Theme.of(ctx).textTheme.headline4),

              TextField(
                  readOnly: true,
                  maxLines: 3,
                  decoration: InputDecoration(
                      contentPadding: EdgeInsets.only(top: 20), // add padding to adjust text
                      isDense: true,
                      hintText: T(ctx).exercise12Text,
                      suffixIcon: Padding(
                          padding: EdgeInsets.only(top: 15), // add padding to adjust icon
                          child: TextButton(
                            child: Icon(Icons.share),
                            onPressed: () {
                              Share.share(T(ctx).exercise12Text);
                            },
                          )))),
              Text("\n"),
              Text(T(ctx).exercise12SharingImage, style: Theme.of(ctx).textTheme.headline4),

              SizedBox(
                width: 200,
                height: 200,
                child: ActionableImageCard(
                    title: T(ctx).getExercise4TheMenuPhotoCardTitle(0),
                    imageAssetPath: 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][0]}.jpg',
                    action: SimplePopupMenuButton(
                      options: T(ctx).exercise4TheMenu_groupLabels,
                      groupName: T(ctx).getExercise4TheMenuPhotoCardTitle(0),
                      onSelect: (a, b) {},
                    )),
              ),

              Card(
                color: Colors.orange,
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    ListTile(
                      title: Text(T(ctx).getExercise12TheMenuPhotoCardTitle(0)),
                    ),
                    Stack(
                      alignment: Alignment.bottomRight,
                      fit: StackFit.loose,
                      children: [
                        Image.asset('assets/menu/${['summer', 'winter', 'autumn', 'spring'][0]}.jpg'),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                // border: Border.all(color: Colors.white, width: 2),
                                color: Colors.white,
                                borderRadius: BorderRadius.all(Radius.circular(7)),
                              ),
                              // child: _PMB(options: T(ctx).exercise4TheMenu_groupLabels, groupName: T(ctx).getExercise4TheMenuPhotoCardTitle(index), onSelect: widget.onSelect),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              //
              // VerifierFormField(
              //   label: T(ctx).exercise10_FieldName,
              //   initialValue: T(ctx).exercise11p1step1_1_initialValue,
              //   desiredInput: T(ctx).exercise11p1step1_1_desiredText,
              //   onDesiredInput: () => finishTask(0),
              //   caseSensitive: false,
              //   useStillError: true,
              // ),
              // HorizontalDivider(height: 40),
              //
              // /// ----------------------------
              // MarkdownBody(
              //   data: T(ctx).exercise11p1step1_2_Instruction,
              //   styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
              // ),
              // HorizontalDivider(height: 20),
              //
              // VerifierFormField(
              //   label: T(ctx).exercise10_FieldName,
              //   initialValue: T(ctx).exercise11p1step1_2_initialValue,
              //   desiredInput: T(ctx).exercise11p1step1_2_desiredText,
              //   onDesiredInput: () => finishTask(1),
              //   caseSensitive: false,
              //   useStillError: true,
              // ),
              // HorizontalDivider(height: 20),
              //
              // /// ----------------------------

              ResultCard(
                visible: finishedTasks.length > 0,
                success: isStateDone(),
                complete: isCompleted,
                content: (Vocabulary v) => v.exercise10p2_Good(finishedTasks.length, taskCount),
              ),
              HorizontalDivider(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }
}
