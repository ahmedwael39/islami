import 'dart:convert';

import 'package:flutter/services.dart';

class AzkarModel {
  AzkarModel({
    this.morningAzkar,
    this.eveningAzkar,
    this.afterPrayerAzkar,
    this.tasbeeh,
    this.sleepAzkar,
    this.wakeUpAzkar,
    this.quranDuas,
    this.prophetDuas,
  });

  List<AzkarItem>? morningAzkar;
  List<AzkarItem>? eveningAzkar;
  List<AzkarItem>? afterPrayerAzkar;
  List<AzkarItem>? tasbeeh;
  List<AzkarItem>? sleepAzkar;
  List<AzkarItem>? wakeUpAzkar;
  List<AzkarItem>? quranDuas;
  List<AzkarItem>? prophetDuas;

  AzkarModel.fromJson(Map<String, dynamic> json) {
    if (json['أذكار الصباح'] != null) {
      morningAzkar = [];
      json['أذكار الصباح'].forEach((v) {
        morningAzkar!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أذكار المساء'] != null) {
      eveningAzkar = [];
      json['أذكار المساء'].forEach((v) {
        eveningAzkar!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أذكار بعد السلام من الصلاة المفروضة'] != null) {
      afterPrayerAzkar = [];
      json['أذكار بعد السلام من الصلاة المفروضة'].forEach((v) {
        afterPrayerAzkar!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['تسابيح'] != null) {
      tasbeeh = [];
      json['تسابيح'].forEach((v) {
        tasbeeh!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أذكار النوم'] != null) {
      sleepAzkar = [];
      json['أذكار النوم'].forEach((v) {
        sleepAzkar!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أذكار الاستيقاظ'] != null) {
      wakeUpAzkar = [];
      json['أذكار الاستيقاظ'].forEach((v) {
        wakeUpAzkar!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أدعية قرآنية'] != null) {
      quranDuas = [];
      json['أدعية قرآنية'].forEach((v) {
        quranDuas!.add(AzkarItem.fromJson(v));
      });
    }
    if (json['أدعية الأنبياء'] != null) {
      prophetDuas = [];
      json['أدعية الأنبياء'].forEach((v) {
        prophetDuas!.add(AzkarItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (morningAzkar != null) {
      map['أذكار الصباح'] = morningAzkar!.map((v) => v.toJson()).toList();
    }
    if (eveningAzkar != null) {
      map['أذكار المساء'] = eveningAzkar!.map((v) => v.toJson()).toList();
    }
    if (afterPrayerAzkar != null) {
      map['أذكار بعد السلام من الصلاة المفروضة'] = afterPrayerAzkar!
          .map((v) => v.toJson())
          .toList();
    }
    if (tasbeeh != null) {
      map['تسابيح'] = tasbeeh!.map((v) => v.toJson()).toList();
    }
    if (sleepAzkar != null) {
      map['أذكار النوم'] = sleepAzkar!.map((v) => v.toJson()).toList();
    }
    if (wakeUpAzkar != null) {
      map['أذكار الاستيقاظ'] = wakeUpAzkar!.map((v) => v.toJson()).toList();
    }
    if (quranDuas != null) {
      map['أدعية قرآنية'] = quranDuas!.map((v) => v.toJson()).toList();
    }
    if (prophetDuas != null) {
      map['أدعية الأنبياء'] = prophetDuas!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class AzkarItem {
  AzkarItem({
    this.category,
    this.count,
    this.description,
    this.reference,
    this.content,
  });

  String? category;
  String? count;
  String? description;
  String? reference;
  String? content;

  AzkarItem.fromJson(Map<String, dynamic> json) {
    category = json['category'];
    count = json['count'];
    description = json['description'];
    reference = json['reference'];
    content = json['content'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['category'] = category;
    map['count'] = count;
    map['description'] = description;
    map['reference'] = reference;
    map['content'] = content;
    return map;
  }

  static Future<List<AzkarModel>> getAzkar(String azkartype) async {
    var getazkartext = await rootBundle.loadString('assets/azkar/azkar.json');
    var data = json.decode(getazkartext);
    List<AzkarModel> azkar = (data[azkartype] as List)
        .map((azkarmodel) => AzkarModel.fromJson(azkarmodel))
        .toList();
    return azkar;
  }
}
