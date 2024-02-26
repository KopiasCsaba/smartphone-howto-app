import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import '../../App/Constants.dart';
import '../../App/i10n/Vocabulary.dart';
import '../../BL/Services/AppPrefs.dart';
import '../../Components/Common.dart';
import '../../Components/InfoCard.dart';
import '../../Components/ResultCard.dart';

class ShareExerciseScreen2Arguments {
  List<SharedMediaFile>? sharedFiles;
  String? sharedText;

  ShareExerciseScreen2Arguments({this.sharedFiles, this.sharedText});

  @override
  String toString() {
    return 'ShareExerciseScreen2Arguments{sharedFiles: $sharedFiles (${sharedFiles?.length ?? -1}), sharedText: $sharedText  (${sharedText?.length ?? -1})}';
  }

  bool isEmpty() {
    return (sharedFiles == null || sharedFiles!.isEmpty) && (sharedText == null || sharedText!.isEmpty);
  }
}

class ShareExerciseScreen2 extends StatefulWidget {
  final ShareExerciseScreen2Arguments? args;

  const ShareExerciseScreen2(this.args, {super.key});

  @override
  _ShareExerciseScreen2State createState() => _ShareExerciseScreen2State();
}

class _ShareExerciseScreen2State extends State<ShareExerciseScreen2> {
  final ScrollController _scrollController = ScrollController();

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
    Object? oArgs = ModalRoute.of(ctx)?.settings.arguments;
    final ShareExerciseScreen2Arguments? args = oArgs != null ? oArgs as ShareExerciseScreen2Arguments : null;

    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_SHARE_EXERCISE_SCREEN_2));
    List<SharedMediaFile> sharedFiles = (widget.args?.sharedFiles) ?? [];
    String sharedText = widget.args?.sharedText ?? "";
    return Scaffold(
      appBar: AppBar(title: Text(T(ctx).exercise12Heading2 + T(ctx).exerciseCompletedTitle(isCompleted))),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise12p2step1_1_Intro),
                const HorizontalDivider(height: 20),

                /// ----------------------------
                MarkdownBody(
                  data: T(ctx).exercise12p2step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaleFactor: 1.2),
                ),
                const HorizontalDivider(height: 20),
                Text(T(ctx).exercise12p2_incomingData, style: Theme.of(ctx).textTheme.headlineMedium),
                const Text(""),
                // /// ----------------------------
                if (sharedFiles.isNotEmpty || sharedText.isNotEmpty)
                  Container(
                    decoration: const BoxDecoration(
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
                            if (sharedFiles.isNotEmpty) Text(T(ctx).exercise12p2_sharedFilesHeadline, style: Theme.of(ctx).textTheme.headlineSmall),
                            if (sharedFiles.isNotEmpty) FileRenderer(widget.args?.sharedFiles),
                            if (sharedText.isNotEmpty) Text(T(ctx).exercise12p2_sharedTextHeadline, style: Theme.of(ctx).textTheme.headlineSmall),
                            if (sharedText.isNotEmpty) Text(sharedText, style: const TextStyle(fontSize: 15), textAlign: TextAlign.left)
                          ],
                        )),
                  ),
                if (sharedFiles.isEmpty && sharedText.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      color: Colors.red,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(T(ctx).exercise12p2_nothingShared, style: Theme.of(ctx).textTheme.titleLarge),
                      ),
                    ),
                  ),
                const Text("\n"),
                ResultCard(
                  visible: AppPrefs().getShareCount() > 0,
                  success: AppPrefs().getShareCount() >= taskCount,
                  complete: AppPrefs().getShareCount() >= taskCount,
                  content: (Vocabulary v) => v.exercise12p2__Good(AppPrefs().getShareCount(), taskCount),
                ),
                const HorizontalDivider(height: 20),
                FilledButton(
                  onPressed: () => Navigator.of(ctx).popAndPushNamed(Nav.EXERCISE),
                  child: Text(T(ctx).generalBack),
                ),
                const HorizontalDivider(height: 20),
              ],
            ),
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
    if (!(widget.args?.isEmpty() ?? true)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      });
    }
  }
}

class FileRenderer extends StatelessWidget {
  const FileRenderer(
    this.sharedFiles, {
    super.key,
  });

  final List<SharedMediaFile>? sharedFiles;

  @override
  Widget build(BuildContext context) {
    if (sharedFiles == null) {
      return Container();
    }

    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: sharedFiles!.map((f) {
          String type = f.type.toString().replaceFirst("SharedMediaType.", "");
          print("type ${f.type} msg: ${f.message} path: ${f.path} mime: ${f.mimeType}");

          if (type.toLowerCase() == "text") {
            return Text(T(context).exercise12formatIncomingUnknownFile(f.path ?? "", type));
          } else if (type.toLowerCase() == "image") {
            return Image.file(File(f.path));
          } else {
            return Text(T(context).exercise12formatIncomingUnknownFile(f.path.split('/').last, type));
          }
        }).toList());
    // return Text((widget.args?.sharedFiles ?? []).map((f) => "{Path: ${f.path}, Type: ${f.type.toString().replaceFirst("SharedMediaType.", "")}}\n").join(",\n") ?? "");
  }
}
