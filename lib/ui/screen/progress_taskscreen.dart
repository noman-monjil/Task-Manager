import 'package:flutter/material.dart';

class progresstaskscreen extends StatefulWidget {
  const progresstaskscreen({super.key});

  @override
  State<progresstaskscreen> createState() => _progresstaskscreenState();
}

class _progresstaskscreenState extends State<progresstaskscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("PROGRESS TASK SCREEN"),
          ],
        ),
      )
    );
  }
}
