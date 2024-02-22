import 'package:flutter/material.dart';

typedef void SimplePopupMenuButtonSelection(String key, String selectedItem);

class SimplePopupMenuButton extends StatelessWidget {
  final List<String> options;
  final String groupName;
  final SimplePopupMenuButtonSelection onSelect;

  SimplePopupMenuButton({required this.options, required this.groupName, required this.onSelect});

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
