import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/constants.dart';
import '../../app/i10n/vocabulary.dart';
import '../../bl/services/app_prefs.dart';
import '../../components/common.dart';
import '../../components/info_card.dart';
import '../../components/result_card.dart';

class NavigationDrawerExerciseScreen extends StatefulWidget {
  const NavigationDrawerExerciseScreen({super.key});

  @override
  _NavigationDrawerExerciseScreenState createState() => _NavigationDrawerExerciseScreenState();
}

class _NavigationDrawerExerciseScreenState extends State<NavigationDrawerExerciseScreen> {
  int task1Count = 0;

  bool isTask1Done() => (task1Count >= 5);

  List<int> disabledElements = [];
  int selectedIndex = 0;

  @override
  Widget build(BuildContext ctx) {
    bool isCompleted = ctx.select((AppPrefs s) => s.isExerciseCompleted(Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN));
    return Scaffold(
      drawer: getDrawer(context, selectedIndex, (int index) {
        setState(() {
          task1Count++;
          selectedIndex = index;
        });
        ScaffoldMessenger.of(ctx).hideCurrentSnackBar();
        ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(content: Text(T(ctx).exercise3NavDraw_onTap(T(ctx).exercise3NavDraw_drawerItem(index)))));

        if (isTask1Done()) {
          AppPrefs().setExerciseCompleted(Nav.EXE_NAVIGATIONDRAWER_EXERCISE_SCREEN);
        }
        Navigator.pop(context);
      }),
      appBar: AppBar(
        title: Text(
          T(ctx).exercise3NavDraw + T(ctx).exerciseCompletedTitle(isCompleted),
        ),
      ),
      body: Scrollbar(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                InfoCard((Vocabulary v) => v.exercise3NavDraw_intro),
                const HorizontalDivider(height: 10),
                Text(T(ctx).exercise3NavDraw_instruction1, style: Theme.of(ctx).textTheme.bodyLarge),
                const HorizontalDivider(height: 10),
                const HorizontalDivider(height: 10),
                ResultCard(
                  visible: (task1Count > 0),
                  success: isTask1Done(),
                  complete: isTask1Done(),
                  content: (Vocabulary v) => v.exercise3NavDraw_good1(task1Count),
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
//
// Drawer getDrawer(BuildContext ctx, List<int> disabledElements, Function onElementSelect) => Drawer(
//       // Add a ListView to the drawer. This ensures the user can scroll
//       // through the options in the drawer if there isn't enough vertical
//       // space to fit everything.
//       child: Builder(
//         builder: (context) {
//           List<Widget> elements = [];
//
//           for (int i = 1; i <= 8; i++) {
//             bool disabled = disabledElements.contains(i);
//             elements.add(
//               ListTile(
//                 title: Text(T(ctx).exercise3NavDraw_drawerItem(i), style: TextStyle(color: disabled ? Colors.grey : Colors.black)),
//                 onTap: disabled ? null : () => onElementSelect(i),
//               ),
//             );
//           }
//           return ListView(
//             // Important: Remove any padding from the ListView.
//             padding: EdgeInsets.zero,
//             children: <Widget>[
//               DrawerHeader(
//                 decoration: BoxDecoration(
//                   color: Theme.of(context).primaryColor,
//                 ),
//                 child: Text(T(ctx).exercise3NavDraw_drawerHeader, style: const TextStyle(fontSize: 30)),
//               ),
//               ...elements
//             ],
//           );
//         },
//       ),
//     );

NavigationDrawer getDrawer(BuildContext context, int selectedIndex, void Function(int) onElementSelect) {
  List<Widget> elements = [];

  for (int i = 0; i <= 8; i++) {
    elements.add(NavigationDrawerDestination(
      label: Text(T(context).exercise3NavDraw_drawerItem(i)),
      icon: T(context).exercise3NavDraw_drawerIcon(i)[0],
      selectedIcon: T(context).exercise3NavDraw_drawerIcon(i)[1],
    ));

    if (i % 2 == 0) {
      elements.add(const Padding(
        padding: EdgeInsets.fromLTRB(28, 16, 28, 10),
        child: Divider(),
      ));
    }
  }

  return NavigationDrawer(
    selectedIndex: selectedIndex,
    onDestinationSelected: onElementSelect,
    // onDestinationSelected: handleScreenChanged,
    // selectedIndex: screenIndex,
    children: <Widget>[
      Padding(
        padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
        child: Text(
          T(context).exercise3NavDraw_drawerHeader,
          style: Theme.of(context).textTheme.titleSmall,
        ),
      ),
      // ...destinations.map(
      //       (ExampleDestination destination) {
      //     return NavigationDrawerDestination(
      //       label: Text(destination.label),
      //       icon: destination.icon,
      //       selectedIcon: destination.selectedIcon,
      //     );
      //   },
      // ),
      const Padding(padding: EdgeInsets.fromLTRB(28, 16, 28, 10), child: Divider()),
      ...elements,
    ],
  );
}
