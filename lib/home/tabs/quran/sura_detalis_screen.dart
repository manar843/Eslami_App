import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami_app/utils/app_color.dart';
import 'package:islami_app/home/tabs/quran/sure_content_item.dart';

import '../../model/sura_model.dart';

class SuraDetailsScreen extends StatefulWidget {
  static const String routeName = 'sureDetails';

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String>verses=[];

  @override
  Widget build(BuildContext context) {
    var args = ModalRoute.of(context)?.settings.arguments as SuraModel;
    if(verses.isEmpty){
    loadSuraFile(args.index);
    }
    return
      Scaffold(backgroundColor: Color(0xff202020),
        appBar: AppBar(
            backgroundColor: Color(0xff202020),
          iconTheme:IconThemeData(color: AppColor.primaryColor,)   ,
          centerTitle: true,
          title: Text(args.suraEnName,style: TextStyle(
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
                      args.suraArName,style: TextStyle(
                        color: AppColor.primaryColor
                        ,fontWeight: FontWeight.bold,
                        fontSize: 22
                    ),),
                     Expanded(
                         child: verses.isEmpty?
                             Center(
                               child: CircularProgressIndicator(
                                 color:AppColor.primaryColor ,
                               ),
                             )
                             :
                             ListView.builder(
                               itemCount: verses.length,
                                 itemBuilder: (context,index){
                               return SureContentItem(content:  verses[index],
                                 index: index,) ;
                             }
                             )
                     )
                  ],
                ),
              ),
            )
          ],
        )
    );
  }

  void loadSuraFile(int index)async{
    String suraContent=await rootBundle.loadString('assets/files/Suras/${index}.txt');
    // الايات
 List<String>sureLine  = suraContent.split('\n');
 for(int i =0;i< sureLine.length;i++){
 }
 verses=sureLine;
 setState(() {

 });
  }
}
