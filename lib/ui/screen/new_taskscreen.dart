import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/add_new_taskscreen.dart';
import 'package:task_manager/utils/appcolor.dart';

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
        onPressed: _OnTapnewtask,
        child: Icon(Icons.add,),
      ),

      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              Card(
                child: SizedBox(
                  height: 70,
                  width: 100,
                  child: Column(
          
                    children: [
                      Text('9',style: Theme.of(context).textTheme.titleLarge,),
                      Text('New')
                    ],
                  ),
                ),
              ),
              Card(
                child: SizedBox(
                  height: 70,
                  width: 90,
                  child: Column(

                    children: [
                      Text('2',style: Theme.of(context).textTheme.titleLarge,),
                      Text('Completed')
                    ],
                  ),
                ),
              ),
              Card(
                child: SizedBox(
                  height: 70,
                  width: 90,
                  child: Column(

                    children: [
                      Text('2',style: Theme.of(context).textTheme.titleLarge,),
                      Text('Cancelled')
                    ],
                  ),
                ),
              ),
              Card(
                child: SizedBox(
                  height: 70,
                  width: 90,
                  child: Column(

                    children: [
                      Text('9',style: Theme.of(context).textTheme.titleLarge,),
                      Text('progress')
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      )
    );
  }
  void _OnTapnewtask()
  {
    Navigator.push(context, MaterialPageRoute(builder: (context)=>addnewtaskscreen()));
  }
}
