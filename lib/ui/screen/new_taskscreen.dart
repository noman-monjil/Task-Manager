import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/add_new_taskscreen.dart';
import 'package:task_manager/utils/appcolor.dart';

import '../widget/task_summary_card.dart';
import '../widget/taskcard.dart';

class newtaskscreen extends StatefulWidget {
  const newtaskscreen({super.key});

  @override
  State<newtaskscreen> createState() => _newtaskscreenState();
}

class _newtaskscreenState extends State<newtaskscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Appcolor.themecolor,
        onPressed: _onTapaddnewtask,
        child: Icon(Icons.add),
      ),
      body: Column(
        children: [
          buildTaskSummeryCardSection(),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, int) {
                return task_card();
              },
              separatorBuilder: (context, int) {
                return SizedBox(height: 5);
              },
              itemCount: 7,
            ),
          ),
        ],
      ),
    );
  }



  void _onTapaddnewtask() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => addnewtaskscreen()),
    );
  }

  SingleChildScrollView buildTaskSummeryCardSection() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          TaskSummeryCard(title: 'new', count: 7),
          TaskSummeryCard(title: 'completed', count: 5),
          TaskSummeryCard(title: 'cancelled', count: 2),
          TaskSummeryCard(title: 'progressing', count: 8),
        ],
      ),
    );
  }
}




