import 'package:material_ui/material_ui.dart';

typedef SimplePopupMenuButtonSelection = void Function(String key, String selectedItem);

class SimplePopupMenuButton extends StatelessWidget {
  final List<String> options;
  final String groupName;
  final SimplePopupMenuButtonSelection onSelect;

  const SimplePopupMenuButton({super.key, required this.options, required this.groupName, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      onSelected: (value) {
        onSelect(groupName, value);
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
