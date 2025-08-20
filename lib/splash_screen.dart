import 'dart:async';

 import 'package:flutter/material.dart';
import 'on_boarding.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  static const String routeName='splash';

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, OnboardingScreen.routeName);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color(0xff202020),
      body:Center(
        child: Column(
          children: [
            Expanded(
                child: Center(child: Image(image: AssetImage('assets/images/islamiLogo.png')))) ,
            Image(image: AssetImage('assets/images/routegold.png')),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Supervised by Mohamed Nabil',style: TextStyle(color: Color(0xffDAB98D)),),
            )

          ],
        ),
      ) ,
    );
  }
}
