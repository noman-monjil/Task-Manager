import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/appBar_reuse.dart';
import 'package:task_manager/ui/screen/cancel_taskscreen.dart';
import 'package:task_manager/ui/screen/new_taskscreen.dart';
import 'package:task_manager/ui/screen/progress_taskscreen.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

import 'completed_taskscreen.dart';

class homebottomnavigationbar extends StatefulWidget {
  const homebottomnavigationbar({super.key});

  @override
  State<homebottomnavigationbar> createState() =>
      _homebottomnavigationbarState();
}

class _homebottomnavigationbarState extends State<homebottomnavigationbar> {
  int _selecteditem=0;
  final List<Widget> _screen=[
    newtaskscreen(),
    completedtaskscreen(),
    canceltaskscreen(),
    progresstaskscreen(),

  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myappbar(context),
       body: _screen[_selecteditem],
      bottomNavigationBar: NavigationBar(

        selectedIndex: _selecteditem,
        onDestinationSelected: (int index){
          _selecteditem=index;
          setState(() {

          });

        },
        destinations: const [

          NavigationDestination(icon: Icon(Icons.new_label), label: 'new'),
          NavigationDestination(icon: Icon(Icons.check_box), label: 'completed'),
          NavigationDestination(icon: Icon(Icons.close), label: 'canceled'),
          NavigationDestination(icon: Icon(Icons.check_box), label: 'progress'),
        ],
      ),
    );
  }
  void Ontaplogout()
  {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>signInScreen()));
  }
}
