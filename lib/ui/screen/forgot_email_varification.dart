import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/sign_up_screen.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

import 'forgot_password_OTPscreen.dart';

class forgotemailvarification extends StatefulWidget {
  const forgotemailvarification({super.key});

  @override
  State<forgotemailvarification> createState() => _forgotemailvarificationState();
}

class _forgotemailvarificationState extends State<forgotemailvarification> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Your Email Address',
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text("A 6 digit's varification otp code send to your email address",style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              TextFormField(
                  keyboardType: TextInputType.emailAddress ,
                  decoration: InputDecoration(hintText: 'Email')),

              SizedBox(height: 30),
              ElevatedButton(
                onPressed: _onTapNextbutton,
                child: Icon(Icons.arrow_circle_right_outlined),
              ),
              SizedBox(height: 13,),
              _haveaccount(),

              ///extract methode
            ],
          ),
        ),
      ),
    );
  }

  Widget _haveaccount() {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        text: " Have account? ",
        children: [
          TextSpan(
              text: 'sign in',
              style: TextStyle(
                color: Appcolor.themecolor,
                fontWeight: FontWeight.bold,
              ),
              recognizer: TapGestureRecognizer()..onTap =_OnTapSignin
          ),
        ],
      ),
    );
  }


  void _onTapNextbutton(){
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => forgotpasswordOTPscreen()),);
  }
  void _OnTapSignin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => signInScreen()),
    );
  }
}
