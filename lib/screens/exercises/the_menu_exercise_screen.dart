import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/actionable_image_card.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';
import '../../components/simple_popup_menu_button.dart';

class TheMenuExerciseScreen extends StatefulWidget {
  const TheMenuExerciseScreen({super.key});

  @override
  _TheMenuExerciseScreenState createState() => _TheMenuExerciseScreenState();
}

class _TheMenuExerciseScreenState extends State<TheMenuExerciseScreen> {
  LinkedHashMap<String, String?> selections = LinkedHashMap<String, String?>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        selections[T(context).exercise4TheMenu_appPopupTitle] = null;
        selections[T(context).getExercise4TheMenuPhotoCardTitle(0)] = null;
        selections[T(context).getExercise4TheMenuPhotoCardTitle(1)] = null;

        selections[T(context).getExercise4TheMenuAnimalName(0)] = null;
        selections[T(context).getExercise4TheMenuAnimalName(1)] = null;
      }); // executes after build
    });
  } //   T(context).getExercise4TheMenuPhotoCardTitle(0): "he",
  //   T(context).getExercise4TheMenuPhotoCardTitle(0): null,
  //   T(context).getExercise4TheMenuPhotoCardTitle(0): null,
  //   T(context).getExercise4TheMenuPhotoCardTitle(0): null,
  // });

  void selectElement(String key, String selectedItem) {
    setState(() {
      selections[key] = selectedItem;
    });

    if (selections.values.fold(0, (prev, now) => prev += now == null ? 1 : 0) == 0) {
      AppPrefs().setExerciseCompleted(Nav.EXE_THEMENU_EXERCISE_SCREEN);
    }
  }

  @override
  Widget build(BuildContext ctx) {
    int selected = selections.values.fold(0, (previousValue, element) => previousValue += element == null ? 0 : 1);
    bool taskDone = selections.values.length - selected == 0;
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_THEMENU_EXERCISE_SCREEN));
    return Scaffold(
      appBar: AppBar(
        title: Text(
          T(ctx).exercise4TheMenu + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
        actions: <Widget>[
          SimplePopupMenuButton(
            options: T(ctx).exercise4TheMenu_appLabels,
            groupName: T(ctx).exercise4TheMenu_appPopupTitle,
            onSelect: selectElement,
          )
        ],
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise4TheMenu_intro),
                const HorizontalDivider(height: 10),
                Text(T(ctx).exercise4TheMenu_instruction1, style: Theme.of(ctx).textTheme.bodyLarge),
                const HorizontalDivider(height: 10),
                Text(T(ctx).exercise4TheMenu_photoTitle, style: Theme.of(ctx).textTheme.headlineMedium),
                SizedBox(height: 200, child: SeasonList(onSelect: selectElement)),
                const HorizontalDivider(height: 10),
                Text(T(ctx).exercise4TheMenu_animalsTitle, style: Theme.of(ctx).textTheme.headlineMedium),
                AnimalList(onSelect: selectElement),
                const HorizontalDivider(height: 10),
                Text(T(ctx).getExercise4TheMenu_resultsTitle(selections.entries.length, selected), style: Theme.of(ctx).textTheme.headlineMedium),
                ListView(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  children: selections.entries
                      .map((e) => ListTile(
                            title: Text(e.key),
                            trailing: Text(
                              e.value ?? "?",
                              style: TextStyle(color: e.value == null ? Colors.red : Colors.green),
                            ),
                          ))
                      .toList(),
                ),
                ResultCard(
                  visible: taskDone,
                  success: taskDone,
                  complete: taskDone,
                  content: (Vocabulary v) => v.generalCompleted,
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
}

class SeasonList extends StatefulWidget {
  final SimplePopupMenuButtonSelection onSelect;

  const SeasonList({super.key, required this.onSelect});

  @override
  _SeasonListState createState() => _SeasonListState();
}

class _SeasonListState extends State<SeasonList> {
  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.builder(
        physics: const ClampingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 2,
        itemBuilder: (BuildContext context, int index) => Card(
          child: SizedBox(
            height: 200,
            width: 200,
            child: ActionableImageCard(title: T(ctx).getExercise4TheMenuPhotoCardTitle(index), imageAssetPath: 'assets/menu/${['summer', 'winter', 'autumn', 'spring'][index]}.jpg', action: SimplePopupMenuButton(options: T(ctx).exercise4TheMenu_groupLabels, groupName: T(ctx).getExercise4TheMenuPhotoCardTitle(index), onSelect: widget.onSelect)),
          ),
        ),
      ),
    );
  }
}

class AnimalList extends StatefulWidget {
  final SimplePopupMenuButtonSelection onSelect;

  const AnimalList({super.key, required this.onSelect});

  @override
  _AnimalListState createState() => _AnimalListState();
}

class _AnimalListState extends State<AnimalList> {
  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.separated(
        separatorBuilder: (context, index) => const Divider(
          height: 10,
          thickness: 1,
          color: Colors.black,
        ),
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.vertical,
        itemCount: 2 + 2,
        itemBuilder: (BuildContext context, int index) {
          if (index == 0 || index == 3) {
            return Container(); // zero height: not visible
          }

          String title = T(ctx).getExercise4TheMenuAnimalName(index - 1);
          return ListTile(
            title: Text(title),
            trailing: SimplePopupMenuButton(options: T(ctx).exercise4TheMenu_groupLabels, groupName: title, onSelect: widget.onSelect),
          );
        },
      ),
    );
  }
}
