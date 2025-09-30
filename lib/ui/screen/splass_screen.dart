import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';

class splasscreen extends StatefulWidget {
  const splasscreen({super.key});

  @override
  State<splasscreen> createState() => _splasscreenState();
}

class _splasscreenState extends State<splasscreen> {
  @override
  void initState() {

    super.initState();
    _movetonextscreen();

  }
  Future<void> _movetonextscreen() async{
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>signInScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome 😀 !",style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold,fontSize: 40),),
            Text("to Task Manager",style: TextStyle(color: Colors.green,fontSize: 20,fontWeight: FontWeight.bold),),

          ],
        ),
      )

    );
  }
}
