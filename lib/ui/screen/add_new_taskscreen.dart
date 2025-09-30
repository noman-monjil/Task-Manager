import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/appBar_reuse.dart';

class addnewtaskscreen extends StatefulWidget {
  const addnewtaskscreen({super.key});

  @override
  State<addnewtaskscreen> createState() => _addnewtaskscreenState();
}

class _addnewtaskscreenState extends State<addnewtaskscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: myappbar(context),
      body:  Padding(
        padding: const EdgeInsets.all(40),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Add New Task',
              style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: 20,),
              TextFormField(
                decoration: InputDecoration(
                  hintText: 'Title'
                ),
              ),
              SizedBox(height: 20,),
              TextFormField(
                maxLines: 7,
                decoration: InputDecoration(
          
                  hintText: 'description'
                ),
              ),
              SizedBox(height: 20,),
              ElevatedButton(onPressed: (){}, child: Icon(Icons.arrow_circle_right_outlined))
            ],
          ),
        ),
      ),
    );
  }
}
