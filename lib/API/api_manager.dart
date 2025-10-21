
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:islami_app/API/api_constant.dart';
import 'package:islami_app/API/endPoints.dart';
import 'package:islami_app/model/RadioResponse.dart';
import 'package:islami_app/model/RecitersResponse.dart';

import '../model/TimeResponse.dart';
class ApiManger{
  //https://mp3quran.net/api/v3/radios?language=eng
 static Future<RadioResponse>  getRadio()async{
   Uri url =Uri.https(
     ApiConstant.baseUrlRadio,
     EndPoints.radioEndpoint,
      {'language':ApiConstant.language}
   );
   try{
     var response = await http.get(url);
     var responseBody = response.body;
     var json = jsonDecode(responseBody);
     return RadioResponse.fromJson(json);
   }catch (e){
     throw e;
   }
 }

 //https://www.mp3quran.net/api/v3/reciters?language=eng
static Future<RecitersResponse>getReciter( )async{
   Uri url=Uri.https(ApiConstant.baseUrlReciters,EndPoints.recitersEndpoint,
     {'language':ApiConstant.language}
   );
   try{
     var response = await http.get(url);
    var responseBody= response.body;
  var json=  jsonDecode(responseBody);
  return   RecitersResponse.fromJson(json);
   }
 catch(e){
     throw e;
 }
}

//https://api.aladhan.com/v1/timingsByCity/16-07-2024?city=cairo&country=egypt
  static Future<TimeResponse>getTime( )async{

    Uri url=Uri.https(ApiConstant.baseUrlTime,EndPoints.timeEndpoint,
        {
          'city':ApiConstant.city,
          'country': ApiConstant.country
        }
    );
    try{
      var response = await http.get(url);
      var responseBody= response.body;
      var json=  jsonDecode(responseBody);
      return   TimeResponse.fromJson(json);
    }
    catch(e){
      throw e;
    }
  }
}