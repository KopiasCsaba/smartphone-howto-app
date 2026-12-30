import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:provider/provider.dart';
import 'package:receive_sharing_intent/receive_sharing_intent.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/exercise_title.dart';

/// Sent by MainActivity instead of a shared file the app has no permission to read.
const String unreadableShareMarker = "smartphonehowto:unreadable-share";

bool isUnreadableShare(SharedMediaFile f) => f.path == unreadableShareMarker;

/// Shared text and links carry the text itself as their path; a shared text file (type text too)
/// carries the path of its copy on the device.
bool isTextShare(SharedMediaFile f) =>
    (f.type == SharedMediaType.text || f.type == SharedMediaType.url) && !(f.path.startsWith('/') && File(f.path).existsSync());

/// The file name without its folder and the "shr<digits>_" prefix of the temporary copy.
String displayFileName(String path) => path.split('/').last.replaceFirst(RegExp(r'^shr\d+_'), '');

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
  State<ShareExerciseScreen2> createState() => _ShareExerciseScreen2State();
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
        AppPrefs().setExerciseCompleted(Nav.exeShareExerciseScreen2);
      }
    });
  }

  bool isFinished(int i) => finishedTasks.contains(i);

  @override
  Widget build(BuildContext ctx) {

    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.exeShareExerciseScreen2));
    List<SharedMediaFile> allSharedFiles = (widget.args?.sharedFiles) ?? [];
    bool unreadable = allSharedFiles.any(isUnreadableShare);
    List<SharedMediaFile> readable = allSharedFiles.where((f) => !isUnreadableShare(f)).toList();
    // Shared text and links arrive as "files" whose path is the text itself: show them as text.
    List<SharedMediaFile> sharedFiles = readable.where((f) => !isTextShare(f)).toList();
    String sharedText = [
      ...readable.where(isTextShare).map((f) => f.path),
      if ((widget.args?.sharedText ?? "").isNotEmpty) widget.args!.sharedText!,
    ].join("\n\n");
    return Scaffold(
      appBar: AppBar(title: ExerciseTitle(T(ctx).exercise12Heading2, completed: isCompleted)),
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
                  styleSheet: MarkdownStyleSheet(textScaler: markdownTextScaler(ctx, 1.2)),
                ),
                const HorizontalDivider(height: 20),
                Text(T(ctx).exercise12p2_incomingData, style: Theme.of(ctx).textTheme.headlineMedium),
                const Text(""),
                if (unreadable)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15.0),
                    child: Text(T(ctx).exercise12p2_unreadable, key: const Key('shareUnreadable'), style: Theme.of(ctx).textTheme.titleMedium),
                  ),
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
                            if (sharedFiles.isNotEmpty) Text(T(ctx).exercise12p2_sharedFilesHeadline, style: Theme.of(ctx).textTheme.headlineSmall!.copyWith(color: Colors.black)),
                            if (sharedFiles.isNotEmpty) DefaultTextStyle.merge(style: const TextStyle(color: Colors.black), child: FileRenderer(sharedFiles)),
                            if (sharedText.isNotEmpty) Text(T(ctx).exercise12p2_sharedTextHeadline, style: Theme.of(ctx).textTheme.headlineSmall!.copyWith(color: Colors.black)),
                            if (sharedText.isNotEmpty) Text(sharedText, style: const TextStyle(fontSize: 15, color: Colors.black), textAlign: TextAlign.left)
                          ],
                        )),
                  ),
                if (sharedFiles.isEmpty && sharedText.isEmpty && !unreadable && AppPrefs().getShareCount() > 0)
                  Text(T(ctx).exercise12p2_shareMore, style: Theme.of(ctx).textTheme.titleMedium),
                if (sharedFiles.isEmpty && sharedText.isEmpty && !unreadable && AppPrefs().getShareCount() == 0)
                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Container(
                      color: Colors.red,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(T(ctx).exercise12p2_nothingShared, style: Theme.of(ctx).textTheme.titleLarge!.copyWith(color: Colors.black)),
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
                FilledButton.icon(
                  onPressed: () => Navigator.of(ctx).popAndPushNamed(Nav.exercise),
                  icon: const Icon(Icons.arrow_back),
                  label: Text(T(ctx).generalBack),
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
      AppPrefs().setExerciseCompleted(Nav.exeShareExerciseScreen2);
    }

    if (!(widget.args?.isEmpty() ?? true)) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
        }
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

          if (type.toLowerCase() == "image") {
            return Image.file(
              File(f.path),
              errorBuilder: (context, error, stackTrace) => Text(T(context).exercise12p2_unreadable, key: const Key('shareUnreadable')),
            );
          } else {
            return Text(T(context).exercise12formatIncomingUnknownFile(displayFileName(f.path), type));
          }
        }).toList());
  }
}
