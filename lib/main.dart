import 'package:flutter/material.dart';
import 'package:islami_app/on_boarding.dart';
import 'package:islami_app/splash_screen.dart';

import 'home/home_screen.dart';
import 'home/tabs/quran_tab.dart';
import 'my_theme_app.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

   @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routeName,
      routes: {

        SplashScreen.routeName:(context)=>SplashScreen(),
        OnboardingScreen.routeName:(context)=>OnboardingScreen(),
        HomeScreen.routeName:(context)=>HomeScreen(),
        QuranTab.routeName:(context)=>QuranTab(),

      },
      theme: MyThemeData.darkTheme,
      themeMode: ThemeMode.dark ,
    );
  }
}
