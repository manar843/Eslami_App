import 'package:flutter/material.dart';
import 'package:islami_app/home/tabs/quran/sura_detalis_screen.dart';
import 'package:islami_app/on_boarding.dart';
import 'package:islami_app/provider/radio_provider.dart';
import 'package:islami_app/splash_screen.dart';
import 'package:provider/provider.dart';

import 'home/home_screen.dart';
import 'home/tabs/hdyth/hdyth_details_screen.dart';
import 'home/tabs/quran/quran_tab.dart';
import 'home/tabs/sabha_tab/sbha_tab.dart';
import 'utils/my_theme_app.dart';

void main() {
  runApp(  ChangeNotifierProvider(
    create: (context)=>RadioProvider(),
      child: MyApp()));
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
        SuraDetailsScreen.routeName:(context)=>SuraDetailsScreen(),
        HdythDetailsScreen.routeName:(context)=>HdythDetailsScreen(),
        SbhaTab.routeName:(context)=>SbhaTab(),
      },
      theme: MyThemeData.darkTheme,
      themeMode: ThemeMode.dark ,
    );
  }
}
