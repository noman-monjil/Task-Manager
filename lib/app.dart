import 'package:flutter/material.dart';
import 'package:task_manager/ui/screen/signin_screen.dart';
import 'package:task_manager/ui/screen/splass_screen.dart';
import 'package:task_manager/utils/appcolor.dart';

class taskmanager extends StatelessWidget {
  const taskmanager({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        inputDecorationTheme: _inputdecorationtheme(),
        elevatedButtonTheme: _elevatedButtonThemeData(),
      ),

      home: const splasscreen(),
    );
  }
}

InputDecorationTheme _inputdecorationtheme() {
  return InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.black),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.black),
    ),
  );
}

ElevatedButtonThemeData _elevatedButtonThemeData() {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Appcolor.themecolor,
      foregroundColor: Colors.white,
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16, vertical: 15),
      fixedSize: Size.fromWidth(double.maxFinite),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
