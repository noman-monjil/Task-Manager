import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:task_manager/ui/screen/sign_up_screen.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

import 'new_Password.dart';

class forgotpasswordOTPscreen extends StatefulWidget {
  const forgotpasswordOTPscreen({super.key});

  @override
  State<forgotpasswordOTPscreen> createState() =>
      _forgotpasswordOTPscreenState();
}

class _forgotpasswordOTPscreenState extends State<forgotpasswordOTPscreen> {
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
                'PIN VERIFICATION',
                style: textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                "A 6 digit's varification otp code send to your email address",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              PinCodeTextField(
                length: 6,
                obscureText: false,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(5),
                  fieldHeight: 50,
                  fieldWidth: 40,
                  activeFillColor: Colors.white,
                ),
                animationDuration: Duration(milliseconds: 300),
                backgroundColor: Colors.blue.shade50,
                enableActiveFill: false,

                appContext: context,
              ),

              SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(

                ),

                onPressed: _onTapverifybutton,
                child: Text("verify",),
              ),
              SizedBox(height: 13),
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
            recognizer: TapGestureRecognizer()..onTap = _OnTapSignin,
          ),
        ],
      ),
    );
  }



  void _onTapverifybutton() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>newpassword(),),);
  }

  void _OnTapSignin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => signInScreen()),
    );
  }
}
