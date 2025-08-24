import 'package:flutter/material.dart';
import 'package:islami_app/utils/app_color.dart';

class SureContentItem extends StatelessWidget {
 String content;
 int index;
 SureContentItem({required this.content,required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 14,right: 6,top:22),
      padding: EdgeInsets.symmetric(vertical: 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColor.primaryColor,
            width: 2,
          )
      ),
      child: Text(
        textDirection: TextDirection.rtl,
         textAlign: TextAlign.center ,
        '$content [${index+1}]',
        style:
        TextStyle(
          color: AppColor.primaryColor,
          fontWeight: FontWeight.bold,
          fontSize: 20
        )
        ,),
    );
  }
}
