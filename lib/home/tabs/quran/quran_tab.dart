import 'package:flutter/material.dart';
import 'package:islami_app/home/model/sura_model.dart';
import 'package:islami_app/home/tabs/quran/sura_detalis_screen.dart';
import 'package:islami_app/home/tabs/quran/sura_widget.dart';
import 'package:islami_app/utils/app_styles.dart';

import '../../../utils/app_color.dart';

class QuranTab extends StatefulWidget {
  static const String routeName = 'QuranTab';

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  ///object mn TextEditingController to control in textFiled if what user wrote
  final TextEditingController searchController = TextEditingController();

  late List<SuraModel> allSuras;
  late List<SuraModel> filteredSuras;

  /// this method dy b implement before Widget build
  @override
  void initState() {
    super.initState();

    /// update list allSuras
    allSuras = List.generate(
      SuraModel.AyaNumber.length,
      (index) => SuraModel.getSureModel(index),
    );

    /// before flutter n show  kol sores
    filteredSuras = List.from(allSuras);
  }

  ///لما الـ Widget اللي شايل الـ controller يختفي من الشاشة، لازم نحرّر الموارد دي عشان ما يحصلش memory leak.
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var screenSize=MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Image(
            image: AssetImage('assets/images/bg_quran.png'),
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Image(image: AssetImage('assets/images/islamiLogo.png')),
                SizedBox(height: screenSize.height*.001),
                TextField(
                  style: TextStyle(color: Colors.white, fontSize: 22),
                  controller: searchController,
                  onChanged: (value) {
                    ///where هاتلي ال حقق الشؤط بتاع البحث بس
                    filteredSuras = allSuras.where((sura) {
                      return sura.suraArName.contains(value) ||
                          sura.suraEnName.toLowerCase().contains(
                            value.toLowerCase(),
                          );
                    }).toList();
                    setState(() {});
                  },
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5.0)),
                      borderSide: BorderSide(color: Color(0xffE2BE7F)),
                    ),

                    prefixIcon: ImageIcon(
                      AssetImage("assets/images/quranIcon 1.png"),
                      color: Color(0xffE2BE7F),
                      size: 24,
                    ),
                    hintText: 'Sura Name',
                    hintStyle: AppStyles.bold16White,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.zero,
                      borderSide: const BorderSide(color: Color(0xffE2BE7F)),
                    ),

                    enabledBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Color(0xffE2BE7F),
                        width: 2.0,
                      ),

                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: screenSize.height*.02),
                Row(
                  children: [
                    Text(
                      'Most Recently',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                SizedBox(
                  height: screenSize.height*.18,
                  width:  screenSize.width*.99,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.all(16),
                    margin: EdgeInsets.symmetric(horizontal: 3),
                        decoration: BoxDecoration(
                          color: Color(0xffE2BE7F),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                children: [
                                  Text(
                                    " Al-Anbiya  ",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "   الأنبياء   ",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "  112 Verses",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Image(
                              image: AssetImage('assets/images/forquran.png'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: screenSize.height*.02),
                Row(
                  children: [
                    Text(
                      'Suras List',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenSize.height*.02),
                Expanded(
                  child: filteredSuras.isEmpty
                      ? Center(
                          child: Text(
                            "لا يوجد نتائج\n No results found",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: filteredSuras.length,
                          itemBuilder: (context, index) {
                            final sura = filteredSuras[index];
                            return Column(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.of(context).pushNamed(
                                      SuraDetailsScreen.routeName,
                                      arguments: sura,
                                    );
                                  },
                                  child: SuraWidget(sureModel: sura),
                                ),
                                Divider(
                                  height: 14,
                                  endIndent: 15,
                                  indent: 15,
                                  thickness: 1.3,
                                ),
                              ],
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
