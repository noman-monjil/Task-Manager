import 'package:flutter/material.dart';

class canceltaskscreen extends StatefulWidget {
  const canceltaskscreen({super.key});

  @override
  State<canceltaskscreen> createState() => _canceltaskscreenState();
}

class _canceltaskscreenState extends State<canceltaskscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("CANCEL TASK SCREEN"),
          ],
        ),
      )
    );
  }
}
