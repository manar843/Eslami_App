import 'package:flutter/material.dart';

class MyThemeData{
  static final ThemeData darkTheme =ThemeData (
    scaffoldBackgroundColor:Colors.transparent,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
    selectedItemColor:Colors.white,
    unselectedItemColor: Colors.black,
    showSelectedLabels: true,
  )    ,
  );
}