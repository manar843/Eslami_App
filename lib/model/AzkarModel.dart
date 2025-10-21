import 'dart:convert';

import 'package:flutter/services.dart';

/// category : "أذكار الصباح"
/// count : "1"
/// description : ""
/// reference : ""
/// content : "أَصْـبَحْنا وَأَصْـبَحَ المُـلْكُ لله وَالحَمدُ لله ، لا إلهَ إلاّ اللّهُ وَحدَهُ لا شَريكَ لهُ، لهُ المُـلكُ ولهُ الحَمْـد، وهُوَ على كلّ شَيءٍ قدير"

class AzkarModel {
  AzkarModel({
      this.category, 
      this.count, 
      this.description, 
      this.reference, 
      this.content,});

  AzkarModel.fromJson(dynamic json) {
    category = json['category'];
    count = json['count'];
    description = json['description'];
    reference = json['reference'];
    content = json['content'];
  }
  String? category;
  String? count;
  String? description;
  String? reference;
  String? content;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['category'] = category;
    map['count'] = count;
    map['description'] = description;
    map['reference'] = reference;
    map['content'] = content;
    return map;
  }
  static Future<List<AzkarModel>> loadAzkarModel(String azkarType) async {
    // تحميل محتوى الملف JSON من مجلد الأصول
    var content = await rootBundle.loadString('assets/files/azkar/azkar.json');

    // تحويل النص إلى JSON
    var data = jsonDecode(content);

    // التأكد إن النوع المطلوب موجود وهو List
    if (data[azkarType] is List) {
      List<AzkarModel> azkar = (data[azkarType] as List)
          .map((e) => AzkarModel.fromJson(e))
          .toList();

      return azkar;
    } else {
      throw Exception('Azkar type "$azkarType" not found or not a list');
    }
  }
  static Future<List<String>> loadAzkarTypes() async {
    var content = await rootBundle.loadString('assets/files/azkar/azkar.json');
    var data = jsonDecode(content);
    return data.keys.toList().cast<String>(); // ["أذكار الصباح", "أذكار المساء", ...]
  }

}