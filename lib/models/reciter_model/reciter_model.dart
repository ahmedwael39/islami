import 'reciter.dart';

class ReciterModel {
  List<Reciter>? reciters;

  ReciterModel({this.reciters});

  factory ReciterModel.fromJson(Map<String, dynamic> json) => ReciterModel(
    reciters: (json['reciters'] as List<dynamic>?)
        ?.map((e) => Reciter.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  Map<String, dynamic> toJson() => {
    'reciters': reciters?.map((e) => e.toJson()).toList(),
  };
}
