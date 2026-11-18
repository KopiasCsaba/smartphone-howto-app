import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/actionable_image_card.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/simple_popup_menu_button.dart';

class ShareExerciseScreen1 extends StatefulWidget {
  const ShareExerciseScreen1({super.key});

  @override
  _ShareExerciseScreen1State createState() => _ShareExerciseScreen1State();
}

class _ShareExerciseScreen1State extends State<ShareExerciseScreen1> {
  List<int> finishedTasks = [];

  final int taskCount = 6;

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
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise12p1step1_1_Intro),
                const HorizontalDivider(height: 20),

                /// ----------------------------
                MarkdownBody(
                  data: T(ctx).exercise12p1step1_1_Instruction,
                  styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
                ),
                const HorizontalDivider(height: 20),
                Text(T(ctx).exercise12SharingText, style: Theme.of(ctx).textTheme.headlineMedium),

                TextField(
                    readOnly: true,
                    maxLines: 3,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: isFinished(0) ? Colors.green : null,
                        contentPadding: const EdgeInsets.only(top: 20),
                        // add padding to adjust text
                        isDense: true,
                        hintText: T(ctx).exercise12Text,
                        suffixIcon: Padding(
                            padding: const EdgeInsets.only(top: 15), // add padding to adjust icon
                            child: TextButton(
                              child: const Icon(Icons.share),
                              onPressed: () {
                                SharePlus.instance.share(ShareParams(text: T(ctx).exercise12Text));
                                finishTask(0);
                              },
                            )))),
                const Text("\n"),
                TextField(
                    readOnly: true,
                    maxLines: 3,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: isFinished(1) ? Colors.green : null,
                        contentPadding: const EdgeInsets.only(top: 20),
                        // add padding to adjust text
                        isDense: true,
                        hintText: T(ctx).exercise12Text2,
                        suffixIcon: Padding(
                            padding: const EdgeInsets.only(top: 15), // add padding to adjust icon
                            child: TextButton(
                              child: const Icon(Icons.share),
                              onPressed: () {
                                SharePlus.instance.share(ShareParams(text: T(ctx).exercise12Text2));
                                finishTask(1);
                              },
                            )))),
                const Text("\n"),
                TextField(
                    readOnly: true,
                    maxLines: 3,
                    decoration: InputDecoration(
                        filled: true,
                        fillColor: isFinished(4) ? Colors.green : null,
                        contentPadding: const EdgeInsets.only(top: 20),
                        // add padding to adjust text
                        isDense: true,
                        hintText: T(ctx).exercise12Text3,
                        suffixIcon: Padding(
                            padding: const EdgeInsets.only(top: 15), // add padding to adjust icon
                            child: TextButton(
                              child: const Icon(Icons.share),
                              onPressed: () {
                                SharePlus.instance.share(ShareParams(text: T(ctx).exercise12Text3));
                                finishTask(4);
                              },
                            )))),
                const Text("\n\n"),
                Text(T(ctx).exercise12SharingImage, style: Theme.of(ctx).textTheme.headlineMedium),
                const Text("\n"),
                Column(
                  children: [
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: ActionableImageCard(
                        color: isFinished(2) ? Colors.green : null,
                        title: T(ctx).getExercise4TheMenuPhotoCardTitle(1),
                        imageAssetPath: 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][1]}.jpg',
                        action: TextButton(
                          style: ButtonStyle(
                            foregroundColor: WidgetStateProperty.resolveWith((state) => Colors.black),
                          ),
                          child: const Icon(Icons.share),
                          onPressed: () async {
                            String path = 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][1]}.jpg';
                            await shareFile(path, T(ctx).exercise12ImgShare1Text);
                            finishTask(2);
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 200,
                      height: 200,
                      child: ActionableImageCard(
                          color: isFinished(3) ? Colors.green : null,
                          title: T(ctx).getExercise4TheMenuPhotoCardTitle(0),
                          imageAssetPath: 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][0]}.jpg',
                          action: SimplePopupMenuButton(
                            options: T(ctx).exercise12shareLabels1,
                            groupName: T(ctx).getExercise12TheMenuPhotoCardTitle(0),
                            onSelect: (a, b) async {
                              if (b == T(ctx).exercise12shareLabels1share) {
                                String path = 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][0]}.jpg';
                                await shareFile(path, T(ctx).exercise12ImgShare2Text);
                                finishTask(3);
                              }
                            },
                          )),
                    ),
                  ],
                ),
                const Text("\n"),
                Text(T(ctx).exercise12ShareFile, style: Theme.of(ctx).textTheme.headlineMedium),
                const Text("\n"),
                ListTile(
                  tileColor: isFinished(5) ? Colors.green : null,
                  leading: const Icon(
                    Icons.file_copy,
                    color: Colors.black,
                  ),
                  title: const Text("shared_pdf_file.pdf"),
                  trailing: TextButton(
                    style: ButtonStyle(
                      foregroundColor: WidgetStateProperty.resolveWith((state) => Colors.black),
                    ),
                    child: const Icon(Icons.share),
                    onPressed: () async {
                      await shareFile('assets/share/shared_pdf_file.pdf', T(ctx).exercise12PdfShareText);
                      finishTask(5);
                    },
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
                //   styleSheet: MarkdownStyleSheet(textScaler: const TextScaler.linear(1.2)),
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
                  visible: finishedTasks.isNotEmpty,
                  success: isStateDone(),
                  complete: isCompleted,
                  content: (Vocabulary v) => v.exercise10p2_Good(finishedTasks.length, taskCount),
                ),
                const HorizontalDivider(height: 20),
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
    );
  }

  Future<void> shareFile(String path, String text) async {
    final Directory docDir = await getApplicationDocumentsDirectory();
    final String localPath = docDir.path;
    File file = File('$localPath/${path.split('/').last}');
    final imageBytes = await rootBundle.load(path);
    final buffer = imageBytes.buffer;
    await file.writeAsBytes(buffer.asUint8List(imageBytes.offsetInBytes, imageBytes.lengthInBytes));

    SharePlus.instance.share(ShareParams(files: [XFile(file.path)], text: text));
  }
}
