import 'package:flutter/material.dart';

class TaskSummeryCard extends StatelessWidget {
  const TaskSummeryCard({super.key, required this.title, required this.count});

  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 7),
      child: SizedBox(
        height: 80,
        width: 100,
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(7.0),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  FittedBox(child: Text("$title")),
                  Text("$count"),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}