import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';

import 'package:flutter/material.dart';
import 'package:learn_android/App/Constants.dart';
import 'package:learn_android/App/i10n/Vocabulary.dart';
import 'package:learn_android/BL/Services/AppPrefs.dart';
import 'package:learn_android/Components/Common.dart';
import 'package:learn_android/Components/InfoCard.dart';
import 'package:learn_android/Components/ResultCard.dart';
import 'package:provider/provider.dart';

class TheMenuExerciseScreen extends StatefulWidget {
  @override
  _TheMenuExerciseScreenState createState() => _TheMenuExerciseScreenState();
}

class _TheMenuExerciseScreenState extends State<TheMenuExerciseScreen> {
  LinkedHashMap<String, String> selections = new LinkedHashMap();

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
          _PMB(
            options: T(ctx).exercise4TheMenu_appLabels,
            groupName: T(ctx).exercise4TheMenu_appPopupTitle,
            onSelect: this.selectElement,
          )
        ],
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: ListView(
            children: [
              InfoCard((Vocabulary v) => v.exercise4TheMenu_intro),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise4TheMenu_instruction1, style: Theme.of(ctx).textTheme.bodyText1),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise4TheMenu_photoTitle, style: Theme.of(ctx).textTheme.headline4),
              SizedBox(height: 200, child: SeasonList(onSelect: this.selectElement)),
              HorizontalDivider(height: 10),
              Text(T(ctx).exercise4TheMenu_animalsTitle, style: Theme.of(ctx).textTheme.headline4),
              AnimalList(onSelect: this.selectElement),
              HorizontalDivider(height: 10),
              Text(T(ctx).getExercise4TheMenu_resultsTitle(selections.entries.length, selected), style: Theme.of(ctx).textTheme.headline4),
              ListView(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                children: selections.entries
                    .map((e) => ListTile(
                          title: Text(e.key),
                          trailing: Text(
                            e.value == null ? "?" : e.value,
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
              HorizontalDivider(height: 20),
              RaisedButton(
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

class SeasonList extends StatefulWidget {
  final _PMBSelection onSelect;

  SeasonList({Key key, this.onSelect}) : super(key: key);

  @override
  _SeasonListState createState() => _SeasonListState();
}

class _SeasonListState extends State<SeasonList> {
  ScrollController _controller;

  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.builder(
        controller: _controller,
        physics: ClampingScrollPhysics(),
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        itemCount: 2,
        itemBuilder: (BuildContext context, int index) => Card(
          child: SizedBox(
            height: 200,
            width: 200,
            child: Card(
              color: Colors.orange,
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    title: Text(T(ctx).getExercise4TheMenuPhotoCardTitle(index)),
                  ),
                  Stack(
                    alignment: Alignment.bottomRight,
                    fit: StackFit.loose,
                    children: [
                      Image.asset('assets/menu/${['summer', 'winter', 'autumn', 'spring'][index]}.jpg'),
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
                            child: _PMB(options: T(ctx).exercise4TheMenu_groupLabels, groupName: T(ctx).getExercise4TheMenuPhotoCardTitle(index), onSelect: widget.onSelect),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AnimalList extends StatefulWidget {
  final _PMBSelection onSelect;

  AnimalList({Key key, this.onSelect}) : super(key: key);

  @override
  _AnimalListState createState() => _AnimalListState();
}

class _AnimalListState extends State<AnimalList> {
  @override
  Widget build(BuildContext ctx) {
    return Scrollbar(
      child: ListView.separated(
        separatorBuilder: (context, index) => Divider(
          height: 10,
          thickness: 1,
          color: Colors.black,
        ),
        physics: NeverScrollableScrollPhysics(),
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
            trailing: _PMB(options: T(ctx).exercise4TheMenu_groupLabels, groupName: title, onSelect: widget.onSelect),
          );
        },
      ),
    );
  }
}

typedef void _PMBSelection(String key, String selectedItem);

class _PMB extends StatelessWidget {
  final List<String> options;
  final String groupName;
  final _PMBSelection onSelect;

  _PMB({this.options, this.groupName, this.onSelect});

  @override
  Widget build(BuildContext ctx) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        this.onSelect(groupName, value);
      },
      itemBuilder: (BuildContext context) {
        return options.map((String choice) {
          return PopupMenuItem<String>(
            enabled: !choice.startsWith('~'),
            value: choice.replaceAll('~', ''),
            child: Text(choice.replaceAll('~', '')),
          );
        }).toList();
      },
    );
  }
}
