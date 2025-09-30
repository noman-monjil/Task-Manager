import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';

import 'package:task_manager/utils/appcolor.dart';

class signupScreen extends StatefulWidget {
  const signupScreen({super.key});

  @override
  State<signupScreen> createState() => _signupScreenState();
}

class _signupScreenState extends State<signupScreen> {
  @override
  Widget build(BuildContext context) {
    TextTheme textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SafeArea(
                  child: Text(
                    'Join With Us',
                    style: textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                SizedBox(height: 15),
                TextFormField(
                  decoration: InputDecoration(hintText: 'First name'),
                ),
                SizedBox(height: 10),
                TextFormField(decoration: InputDecoration(hintText: 'Last name')),
                SizedBox(height: 10),
                TextFormField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(hintText: 'Mobile number'),
                ),
                SizedBox(height: 10),
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(hintText: 'Password'),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: _onTapNextbutton,
                  child: Icon(Icons.arrow_circle_right_outlined),
                ),
                SizedBox(height: 15),
                _Haveaccountsection(),
        
                ///extract methode
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _Haveaccountsection() {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
        text: " Have a account? ",
        children: [
          TextSpan(
            text: 'sign in',
            style: TextStyle(
              color: Appcolor.themecolor,
              fontWeight: FontWeight.bold,
            ),
            recognizer: TapGestureRecognizer()..onTap = _OnTapSignin,
          ),
        ],
      ),
    );
  }

  void _onTapNextbutton() {
    // TODO
  }

  void _OnTapSignin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => signInScreen()),
    );
  }
}
