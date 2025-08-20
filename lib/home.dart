import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'home';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff202020),
      body: Center(
        child: Stack(
          children: [
            Image(
              image: AssetImage('assets/images/quran_bg.png'),
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Image(image: AssetImage('assets/images/islamiLogo.png')),
                  SizedBox(height: 20, ),
                  TextField(
                    decoration: InputDecoration(
                      prefixIcon: ImageIcon(
                        AssetImage("assets/images/quranIcon 1.png"),
                        color: Color(0xffE2BE7F),
                        size: 24,
                      ),
                      hintText: 'Sura Name',
                      hintStyle: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.zero,
                        borderSide: const BorderSide(color: Color(0xffE2BE7F)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Color(0xffE2BE7F),
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.zero,
                      ),
                    ),
                  ),
                  SizedBox(height: 15, ),
                  Row(
                    children: [
                      Text('Most Recently',style: TextStyle(color:   Color(0xffE2BE7F),fontWeight: FontWeight.bold,fontSize: 16),),
                    ],
                  ),
                  SizedBox(height: 10,),
                  SizedBox(
                    height: 170,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return Container(
                          padding:   EdgeInsets.all(16) ,
                         margin: EdgeInsets.symmetric(horizontal:  5),
                          decoration: BoxDecoration(
                            color: Color(0xffE2BE7F),
                            borderRadius: BorderRadius.circular(30),
                          ),
                         child:Row(children: [
                           Padding(
                             padding: const EdgeInsets.all(16.0),
                             child: Column(
                               children: [
                                 Text(" Al-Anbiya  "
                                   ,style: TextStyle(
                                       color: Colors.black,
                                       fontSize: 24,
                                       fontWeight: FontWeight.bold,
                                     ), ),
                                 Text("   الأنبياء   "
                                   ,style: TextStyle(
                                     color: Colors.black,
                                     fontSize: 24,
                                     fontWeight: FontWeight.bold,
                                   ), ),
                                 Text("  112 Verses"
                                   ,style: TextStyle(
                                     color: Colors.black,
                                     fontSize: 20,
                                     fontWeight: FontWeight.bold,
                                   ), ),
                               ],
                             ),
                           ),
                           Image(image: AssetImage('assets/images/forquran.png')),

                         ],)

                        );
                      },
                    ),
                  ),
                  SizedBox(height: 10,),
                  Row(
                    children: [
                      Text('Suras List',style: TextStyle(color:   Colors.white,fontWeight: FontWeight.bold,fontSize: 16),),
                    ],
                  ),
                  SizedBox(height: 15, ),
                  SizedBox(
                    height: 277,
                    child: ListView.builder(
                      itemCount: 20,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                             Row(
                                children: [
                               ImageIcon(AssetImage('assets/images/fahrs.png', ),color: Colors.white, size:50 ,)  ,
                             SizedBox(width: 17,),
                               Column(
                                 crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                   Text("Al-Fatiha  "
                                     ,style: TextStyle(
                                       color: Colors.white,
                                       fontSize: 24,
                                       fontWeight: FontWeight.bold,
                                     ), ),
                                   Text("   7 Verses   "
                                     ,style: TextStyle(
                                       color: Colors.white,
                                       fontSize: 16,
                                       fontWeight: FontWeight.bold,
                                     ), ),
                                 ],
                               ),
                               Spacer(),
                               Text("الفاتحه "
                                 ,style: TextStyle(
                                   color: Colors.white,
                                   fontSize: 24,
                                   fontWeight: FontWeight.bold,
                                 ), ),
                             ],),
                            Divider(height: 10,),
                          ],
                        );
                      },
                    ),
                  ),

                ],
              ),
            ),
            ]),


        ),

    );
  }
}
