import 'package:flutter/material.dart';
import 'package:islami_app/home/app_color.dart';

class SbhaTab extends StatefulWidget {
 static const String routeName='sbha';

  @override
  State<SbhaTab> createState() => _SbhaTabState();
}

class _SbhaTabState extends State<SbhaTab> {
 int counter=0;
 int index=0;
 List<String>azkar=[
   'سبحان الله',
       'الحمد لله',
       'الله اكبر ',
       'لا اله الا الله',
 ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image(image: AssetImage('assets/images/islamiLogo.png')),
          Text(
            textAlign: TextAlign.center,
            'سَبِّحِ اسْمَ رَبِّكَ الأعلى',style: TextStyle(
            color: Colors.white,
            fontSize: 36,
            fontWeight: FontWeight.bold
          ),),
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  top:0,
                  left: 111,
                  child: Image(image: AssetImage('assets/images/sbha_head.png',),
                    ),
                ),
                Positioned(
                  top: 73,
                  child: Image(image: AssetImage('assets/images/SebhaBody.png',),
                   ),
                ),
                Positioned(
                  top: 212,
                  child: GestureDetector(
                    onTap: ontap,
                    child: Column(
                      children: [
                        Text(azkar[index],
                          style: TextStyle(color: AppColor.primaryColor,fontSize: 40,fontWeight: FontWeight.bold),),
                        Text('$counter' ,
                          style: TextStyle(color: AppColor.primaryColor,fontSize: 40,fontWeight: FontWeight.bold),),

                      ],
                    ),
                  ),
                ),


              ],
            ),
          )
        ],
      ),
    );

  }
void ontap (){
     counter++;
     if(counter%33==0){
       index++;
     }
     if(index==azkar.length){
       index=0;
     }
     setState(() {
     });

 }
///////////////el tnyn dy b3d

  ///////////////el tnyn dy b3d

 String changeZakar() {
   int step = counter % 132;
   if (step >= 0 && step <= 33) {
     return azkar[0];
   } else if (step >= 33 && step <= 66) {
     return azkar[1];
   }else if (step>=66 && step<=99){
return azkar[2];
   }
   else if (step>=99 && step<=132){
     return azkar[3];
   }
   else {
     return '';
   }
 }

}
