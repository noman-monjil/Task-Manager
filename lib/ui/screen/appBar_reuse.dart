import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';

import '../../utils/appcolor.dart';


  PreferredSizeWidget myappbar(BuildContext context)
  {
    return AppBar(
      title: Row(
        children: [
          CircleAvatar(backgroundImage: AssetImage('assets/noman.jpg')),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('   Abdul Al Noman'),
              Text('     Active', style: TextStyle(fontSize: 16)),
            ],
          ),
        ],
      ),
      backgroundColor: Appcolor.themecolor,
      actions: [
        IconButton(onPressed: (){
          Navigator.pushReplacement(context,
              MaterialPageRoute(builder: (context)=>signInScreen()));
        }, icon: Icon(Icons.login_outlined))
      ],

    );

  }
