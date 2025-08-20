import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  static const String routeName = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      bottomNavigationBar:BottomNavigationBar(
          items:  [
            BottomNavigationBarItem(
                icon:  ImageIcon( AssetImage('assets/images/ic_quran.png' ),color: Colors.black,
                ),label: ' '

            ),
            BottomNavigationBarItem(
                icon:  ImageIcon( AssetImage('assets/images/ic_hadth.png'), color: Colors.black
                ),label: ' '

            ),
            BottomNavigationBarItem(
                icon:  ImageIcon( AssetImage('assets/images/ic_sbha.png'),color: Colors.black
                ),label: ' '

            ),
            BottomNavigationBarItem(
                icon:  ImageIcon( AssetImage('assets/images/ic_radio.png'),color: Colors.black
                ),label: ' '

            ),
            BottomNavigationBarItem(
                icon:  ImageIcon( AssetImage('assets/images/ic_time.png'),color: Colors.black
                ),label: ' '

            ),
        
      ]) ,
    );
  }
}
