import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/sign_up_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

import 'Home_bottomnavigationbar.dart';
import 'forgot_email_varification.dart';

class signInScreen extends StatefulWidget {
  const signInScreen({super.key});

  @override
  State<signInScreen> createState() => _signInScreenState();
}

class _signInScreenState extends State<signInScreen> {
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
              SafeArea(
                child: Text(
                  'Get started with',
                  style: textTheme.displaySmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              TextFormField(
                  keyboardType: TextInputType.emailAddress ,
                  decoration: InputDecoration(hintText: 'Email')),
              SizedBox(height: 15),
              TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Password')),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _onTapNextbutton,
                child: Icon(Icons.arrow_circle_right_outlined),
              ),
              TextButton(
                onPressed: _onTapforgotpassword,
                child: Text(
                  'Forgot password ?',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
              _buildRichText(),

              ///extract methode
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRichText() {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        text: "Don't have account? ",
        children: [
          TextSpan(
            text: 'sign up',
            style: TextStyle(
              color: Appcolor.themecolor,
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()..onTap =_onTapSignup
          ),
        ],
      ),
    );
  }

  void _onTapforgotpassword() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> forgotemailvarification()));
  }
  void _onTapNextbutton(){
    Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context)=>homebottomnavigationbar()), (value)=>false);
  }
  void _onTapSignup(){
    Navigator.pushReplacement(context, MaterialPageRoute(builder:(context)=>signupScreen()));
  }
}
