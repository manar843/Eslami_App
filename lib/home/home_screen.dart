import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_color.dart';
import 'package:islami_app/home/tabs/hdyth/hadth_tab.dart';
import 'package:islami_app/home/tabs/quran/quran_tab.dart';
import 'package:islami_app/home/tabs/radio/radio_tab.dart';
import 'package:islami_app/home/tabs/sabha_tab/sbha_tab.dart';
import 'package:islami_app/home/tabs/time/time_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;
  List<String> backgroundImage = [
    'assets/images/bg_quran.png',
    'assets/images/Background_hdyth.png',
    'assets/images/Background_sbha.png',
    'assets/images/Background_radio.png',
    'assets/images/Background_time.png',
  ];
  List<Widget> tabs = [
    QuranTab(),
    HadthTab(),
    SbhaTab(),
    RadioTab( ),
    TimeTab()
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image(
          image: AssetImage(backgroundImage[selectedIndex]),
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
        Scaffold(
          body: tabs[selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: selectedIndex,
            // ontap 3yza callback back el user 3yzha
            onTap: (index) {
              selectedIndex = index;
              setState(() {});
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: AppColor.primaryColor,
            items: [
              BottomNavigationBarItem(
                icon: builtButtomNavigatorBar(
                  index: 0,
                  imageIcon: 'assets/images/ic_quran.png',
                ),
                label: ' ',
              ),
              BottomNavigationBarItem(
                icon: builtButtomNavigatorBar(
                  index: 1,
                  imageIcon: 'assets/images/ic_hadth.png',
                ),
                label: ' ',
              ),
              BottomNavigationBarItem(
                icon: builtButtomNavigatorBar(
                  index: 2,
                  imageIcon: 'assets/images/ic_sbha.png',
                ),
                label: ' ',
              ),
              BottomNavigationBarItem(
                icon: builtButtomNavigatorBar(
                  index: 3,
                  imageIcon: 'assets/images/ic_radio.png',
                ),
                label: ' ',
              ),
              BottomNavigationBarItem(
                icon: builtButtomNavigatorBar(
                  index: 4,
                  imageIcon: 'assets/images/ic_time.png',
                ),
                label: ' ',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget builtButtomNavigatorBar({
    required int index,
    required String imageIcon,
  }) {
    return selectedIndex == index
        ? Container(
            padding: EdgeInsets.symmetric(vertical: 9, horizontal: 18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(66),
              color: AppColor.bgcolor,
            ),
            child: ImageIcon(AssetImage(imageIcon)),
          )
        : ImageIcon(AssetImage(imageIcon));
  }
}
