import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:islami_app/utils/app_color.dart';

class AppStyles  {
  static TextStyle bold16White = GoogleFonts.actor(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static TextStyle bold22White = GoogleFonts.actor(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: Colors.white,
  );
  static TextStyle bold24primary = GoogleFonts.actor(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColor.primaryColor,
  );
  static TextStyle bold22primary = GoogleFonts.actor(
    fontSize: 22,
    fontWeight: FontWeight.bold,
    color: AppColor.primaryColor,
  );
  static TextStyle bold18Black = GoogleFonts.actor(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );
  static TextStyle bold23Black = GoogleFonts.actor(
    fontSize: 23,
    fontWeight: FontWeight.bold,
    color: Colors.black,
  );

}
