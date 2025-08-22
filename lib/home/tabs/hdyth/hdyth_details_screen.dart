import 'package:flutter/material.dart';

import '../../app_color.dart';
import '../../model/hdyth_model.dart';

class HdythDetailsScreen extends StatelessWidget {
  static const String routeName='hdyth_details';

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as HdythModel;
    return   Scaffold(backgroundColor: Color(0xff202020),
        appBar: AppBar(
          backgroundColor: Color(0xff202020),
          iconTheme:IconThemeData(color: AppColor.primaryColor,)   ,
          centerTitle: true,
          title: Text(args.title,style: TextStyle(
              color: AppColor.primaryColor
              ,fontWeight: FontWeight.bold,
              fontSize: 20
          ),),

        ),
        body:Stack(
          children: [
            Image(
              image: AssetImage('assets/images/Soura Details Screen.png',),
              fit: BoxFit.fill,
              width: double.infinity,
              height: double.infinity,
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(17.0),
                child: Column(
                  children: [
                    Text(
                      args.title,style: TextStyle(
                        color: AppColor.primaryColor
                        ,fontWeight: FontWeight.bold,
                        fontSize: 22
                    ),),
                      Expanded(
                        child: ListView(
                          children: [
                            Container(
                              margin: EdgeInsets.symmetric(vertical: 14 ),
                              padding: EdgeInsets.all(22),
                              child: Text(
                                textDirection: TextDirection.rtl ,
                                args.content.join(''),style: TextStyle(
                                  color: AppColor.primaryColor
                                  ,fontWeight: FontWeight.bold,
                                  fontSize: 24
                              ),),
                            ),
                          ],

                        ),
                      ),
                    
                  ],
                ),
              ),
            )
          ],
        )
    );
  }
}
