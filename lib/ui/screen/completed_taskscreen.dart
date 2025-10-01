import 'package:flutter/material.dart';

import '../../utils/appcolor.dart';
import '../widget/taskcard.dart';

class completedtaskscreen extends StatefulWidget {
  const completedtaskscreen({super.key});

  @override
  State<completedtaskscreen> createState() => _completedtaskscreenState();
}

class _completedtaskscreenState extends State<completedtaskscreen> {
  @override
  Widget build(BuildContext context) {
    return  ListView.separated(
      itemBuilder: (context, int) {
        return task_card();
      },
      separatorBuilder: (context, int) {
        return SizedBox(height: 5);
      },
      itemCount: 7,
    );
  }
}

