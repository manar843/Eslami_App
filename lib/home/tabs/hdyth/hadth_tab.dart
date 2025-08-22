import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/home/app_color.dart';
import 'package:islami_app/home/model/hdyth_model.dart';

import 'hdyth_details_screen.dart';

class HadthTab extends StatefulWidget {
  @override
  State<HadthTab> createState() => _HadthTabState();
}

class _HadthTabState extends State<HadthTab> {
  List<HdythModel> hdythList = [];

  @override
  Widget build(BuildContext context) {
    if (hdythList.isEmpty) {
      loadHdythFile();
    }

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image(image: AssetImage('assets/images/islamiLogo.png')),

          CarouselSlider.builder(
            itemCount: hdythList.length,
            itemBuilder:
                (BuildContext context, int itemIndex, int pageViewIndex) =>
                    InkWell(
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          HdythDetailsScreen.routeName,
                          arguments: hdythList[itemIndex],
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.all(15),
                        margin: EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Color(0xffE2BE7F),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: hdythList.isEmpty
                            ? Center(
                                child: CircularProgressIndicator(
                                  color: AppColor.primaryColor,
                                ),
                              )
                            : SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Text(
                                      hdythList[itemIndex].title,
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 24,
                                      ),
                                    ),
                                    Text(
                                      hdythList[itemIndex].content.join(''),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                      ),
                    ),
            options: CarouselOptions(
              scrollDirection: Axis.horizontal,
              height: 555,
              viewportFraction: .75,
              aspectRatio: 16 / 9,
              initialPage: 0,
              enableInfiniteScroll: true,
              reverse: false,
              enlargeCenterPage: true,
              autoPlay: true,
              autoPlayInterval: Duration(seconds: 1),
              autoPlayAnimationDuration: Duration(milliseconds: 500),
              autoPlayCurve: Curves.fastOutSlowIn,

              enlargeFactor: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  loadHdythFile() async {
    for (int i = 1; i <= 50; i++) {
      String hdythContent = await rootBundle.loadString(
        'assets/files/Hadeeth/h$i.txt',
      );
      List<String> hdythLines = hdythContent.split('\n');
      for (int i = 0; i < hdythLines.length; i++) {
        print(hdythLines[i]);
      }
      String title = hdythLines[0];
      hdythLines.removeAt(0);
      HdythModel hdythModel = HdythModel(content: hdythLines, title: title);
      hdythList.add(hdythModel);
      setState(() {});
    }
  }
}
