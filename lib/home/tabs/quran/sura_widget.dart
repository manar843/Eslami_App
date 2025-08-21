import 'package:flutter/material.dart';

import '../../model/sura_model.dart';

class SuraWidget extends StatelessWidget {
 SuraModel sureModel;
 SuraWidget({ required this.sureModel});


  @override
  Widget build(BuildContext context) {
    return
      Row(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
           ImageIcon(
            AssetImage('assets/images/fahrs.png'),
            color: Colors.white,
            size: 50,
          ),
           Text(
              textAlign: TextAlign.center,
             '${sureModel.index}',style: TextStyle(
             color: Colors.white,
             fontSize: 15,
             fontWeight: FontWeight.bold,
           ),)
         ]
        ),
        SizedBox(width: 17),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              sureModel.suraEnName,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '${sureModel.suraVrNum}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Spacer(),
        Text(
          sureModel.suraArName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ) ;
  }
}














