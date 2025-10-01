import 'package:flutter/material.dart';

import '../../utils/appcolor.dart';

class task_card extends StatefulWidget {
  const task_card({
    super.key,
  });

  @override
  State<task_card> createState() => _task_cardState();
}

class _task_cardState extends State<task_card> {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "this is card",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              "I am writting a program that make a simple task manager apk",
            ),
            Text('9/30/2025'),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(
                    'new',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(10),
                  ),
                  side: BorderSide(color: Appcolor.themecolor),
                ),
                Wrap(
                  children: [
                    IconButton(
                      onPressed: ontapeditbutton,
                      icon: Icon(Icons.edit),
                    ),
                    IconButton(
                      onPressed: ontapDeltebutton,
                      icon: Icon(Icons.delete),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  void ontapeditbutton() {

    showDialog(context: context, builder:(context){
      return AlertDialog(
        title: Text('Edit status'),
        content: Column(
            mainAxisSize: MainAxisSize.min,
            children:
            ['new','completed','cancelled','progress'].map((e){
              return ListTile(
                onTap: ()
                {

                }
                ,title: Text(e),
              );
            }).toList()

        ),

        actions: [
          TextButton(onPressed: (){
            Navigator.pop(context);
          }, child:Text('cancel')),
          TextButton(onPressed: (){}, child:Text('ok')),
        ],
      );
    });
  }
  void ontapDeltebutton() {
    ///TODO
  }
}


