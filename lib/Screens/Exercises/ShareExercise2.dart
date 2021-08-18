import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:receive_sharing_intent/receive_sharing_intent.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';

class ShareExerciseScreen2Arguments {
  List<SharedMediaFile> sharedFiles;
  String sharedText;

  ShareExerciseScreen2Arguments({this.sharedFiles, this.sharedText});

  @override
  String toString() {
    return 'ShareExerciseScreen2Arguments{sharedFiles: $sharedFiles (${sharedFiles?.length ?? -1}), sharedText: $sharedText  (${sharedText?.length ?? -1})}';
  }

  bool isEmpty() {
    return (this.sharedFiles == null || this.sharedFiles.length == 0) && (this.sharedText == null || this.sharedText.length == 0);
  }
}

class ShareExerciseScreen2 extends StatefulWidget {
  final ShareExerciseScreen2Arguments args;

  ShareExerciseScreen2(this.args, {Key key}) : super(key: key);

  @override
  _ShareExerciseScreen2State createState() => _ShareExerciseScreen2State();
}

class _ShareExerciseScreen2State extends State<ShareExerciseScreen2> {
  ScrollController _scrollController = new ScrollController();

  List<int> finishedTasks = [];

  final int taskCount = 5;

  bool isStateDone() => (finishedTasks.length >= taskCount);

  void finishTask(int i) {
    setState(() {
      if (!isFinished(i)) {
        finishedTasks.add(i);
      }
      if (isStateDone()) {
        AppPrefs().setExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_2);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  // @override
  // void didUpdateWidget(ShareExerciseScreen2 oldWidget) {
  //   super.didUpdateWidget(oldWidget);
  //
  //   print("didUpdateWidget");
  //   if (!(this.widget?.args?.isEmpty() ?? true)) {
  //     print("XXXXXXXXXXXXXXXIGEN");
  //     _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
  //   }
  // }

  @override
  Widget build(BuildContext ctx) {
    final ShareExerciseScreen2Arguments args = ModalRoute.of(ctx)?.settings?.arguments;

    print("BUIDLING!");
    print(widget.args);
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_2));
    List<SharedMediaFile> sharedFiles = (widget.args?.sharedFiles) ?? [];
    String sharedText = widget.args?.sharedText ?? "";
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise12Heading2 + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            controller: _scrollController,
            children: [
              InfoCard((Vocabulary v) => v.exercise12p2step1_1_Intro),
              HorizontalDivider(height: 20),

              /// ----------------------------
              MarkdownBody(
                data: T(ctx).exercise12p2step1_1_Instruction,
                styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
              ),
              HorizontalDivider(height: 20),
              Text(T(ctx).exercise12p2_incomingData, style: Theme.of(ctx).textTheme.headline4),
              Text(""),
              // /// ----------------------------
              if (sharedFiles.length > 0 || sharedText.length > 0)
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(10.0)),
                    color: Colors.green,
                  ),
                  child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.max,
                        children: <Widget>[
                          if (sharedFiles.length > 0) Text(T(ctx).exercise12p2_sharedFilesHeadline, style: Theme.of(ctx).textTheme.headline5),
                          if (sharedFiles.length > 0) FileRenderer(widget.args?.sharedFiles),
                          if (sharedText.length > 0) Text(T(ctx).exercise12p2_sharedTextHeadline, style: Theme.of(ctx).textTheme.headline5),
                          if (sharedText.length > 0) Text(sharedText, style: TextStyle(fontSize: 15), textAlign: TextAlign.left)
                        ],
                      )),
                ),
              if (sharedFiles.length == 0 && sharedText.length == 0)
                Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Container(
                    color: Colors.red,
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(T(ctx).exercise12p2_nothingShared, style: Theme.of(ctx).textTheme.headline6),
                    ),
                  ),
                ),
              Text("\n"),
              ResultCard(
                visible: AppPrefs().getShareCount() > 0,
                success: AppPrefs().getShareCount() >= taskCount,
                complete: AppPrefs().getShareCount() >= taskCount,
                content: (Vocabulary v) => v.exercise12p2__Good(AppPrefs().getShareCount(), taskCount),
              ),
              HorizontalDivider(height: 20),
              ElevatedButton(
                onPressed: () => Navigator.of(ctx).popAndPushNamed(Nav.EXERCISE),
                child: Text(T(ctx).generalBack),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    if (AppPrefs().getShareCount() >= taskCount) {
      AppPrefs().setExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_2);
    }

    print("didUpdateWidget");
    if (!(this.widget?.args?.isEmpty() ?? true)) {
      print("XXXXXXXXXXXXXXXIGEN");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      });
    }
  }
}

class FileRenderer extends StatelessWidget {
  const FileRenderer(
    this.sharedFiles, {
    Key key,
  }) : super(key: key);
  final List<SharedMediaFile> sharedFiles;

  @override
  Widget build(BuildContext ctx) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: sharedFiles.map((f) {
          String type = f.type.toString().replaceFirst("SharedMediaType.", "");
          // if (type.toLowerCase() == "image") {
          //   return Image.file(new File(f.path));
          // } else {
          return Text(T(ctx).exercise12formatIncomingUnknownFile(f.path.split('/').last, type));
          // }
        }).toList());
    // return Text((widget.args?.sharedFiles ?? []).map((f) => "{Path: ${f.path}, Type: ${f.type.toString().replaceFirst("SharedMediaType.", "")}}\n").join(",\n") ?? "");
  }
}
