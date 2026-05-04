import 'radio.dart';

class RadioModel {
  List<Radio>? radios;

  RadioModel({this.radios});

  factory RadioModel.fromJson(Map<String, dynamic> json) => RadioModel(
    radios: (json['radios'] as List<dynamic>?)
        ?.map((e) => Radio.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'radios': radios?.map((e) => e.toJson()).toList(),
  };
}
