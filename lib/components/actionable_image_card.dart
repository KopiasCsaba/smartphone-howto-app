import 'package:flutter/material.dart';

class ActionableImageCard extends StatelessWidget {
  final String title;

  final String imageAssetPath;
  final Widget action;

  final Color? color;

  const ActionableImageCard({super.key, required this.title, required this.imageAssetPath, required this.action, this.color});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          ListTile(
            title: Text(title),
          ),
          Stack(
            alignment: Alignment.bottomRight,
            fit: StackFit.loose,
            children: [
              Image.asset(imageAssetPath),
              Align(
                alignment: Alignment.bottomRight,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: const BoxDecoration(
                      // border: Border.all(color: Colors.white, width: 2),
                      color: Colors.white,
                      borderRadius: BorderRadius.all(Radius.circular(7)),
                    ),
                    child: action,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
