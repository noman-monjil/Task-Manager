import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/sign_up_screen.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

import 'forgot_email_varification.dart';

class newpassword extends StatefulWidget {
  const newpassword({super.key});

  @override
  State<newpassword> createState() => _newpasswordState();
}

class _newpasswordState extends State<newpassword> {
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
                'Set Password',
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "Minimum password length 8 character with latter and number combination",
              ),
              SizedBox(height: 10),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(hintText: 'Password'),
              ),
              SizedBox(height: 20),
              TextFormField(
                obscureText: true,
                decoration: InputDecoration(hintText: 'Confirm password'),
              ),
              SizedBox(height: 10),
              ElevatedButton(
                onPressed: _onTapSigninn,
                child: Text('confirm',style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold),),
              ),
              SizedBox(height: 10,),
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
        text: " Have account? ",
        children: [
          TextSpan(
            text: 'sign in',
            style: TextStyle(
              color: Appcolor.themecolor,
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()..onTap = _onTapSigninn,
          ),
        ],
      ),
    );
  }




  void _onTapSigninn() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => signInScreen()),
    );
  }
}
