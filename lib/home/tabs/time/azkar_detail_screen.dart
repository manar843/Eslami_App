import 'package:flutter/material.dart';
import 'package:islami_app/model/AzkarModel.dart';
import 'package:islami_app/utils/app_color.dart';
import 'package:islami_app/utils/app_styles.dart';

class AzkarDetailScreen extends StatelessWidget {
  String azkarType;
    AzkarDetailScreen({super.key,required this.azkarType});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       backgroundColor: AppColor.primaryColor,
         title: Text(azkarType,style: AppStyles.bold23Black),centerTitle: true,
     ),
      body: FutureBuilder <List<AzkarModel>>(future: AzkarModel.loadAzkarModel(azkarType),
          builder: (context,snapshot){
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            var azkarList  = snapshot.data!;
            return ListView.separated(
              padding: EdgeInsets.all(11),
                itemBuilder: (context,index){
                  return Container(
                    margin: EdgeInsets.all(7),
                    padding:EdgeInsets.all(6) ,
                    decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColor.primaryColor,width: 3)),
                    child:Column(
                      children: [
                        Text(azkarList[index].content!
                          ,style: AppStyles.bold22White ,
                          textDirection: TextDirection.rtl ,),
                      if (azkarList[index].count != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      "التكرار: ${azkarList[index].count}",
                      style:   TextStyle(
                        color: AppColor.primaryColor,
                        fontSize: 23,
                      ),
                    ),)
                      ],
                    ) ,
                  );
                },
                separatorBuilder: (BuildContext, index){
                  return SizedBox(height: 16,);
                },
                itemCount: azkarList.length);
          }),
    );
  }
}
