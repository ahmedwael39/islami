import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:islami/api/api_servece.dart';
import 'package:islami/models/radio_model/radio_model.dart';
import 'package:islami/models/reciter_model/reciter_model.dart';
import 'package:islami/models/time_model/time_model.dart';


class ApiManager {
  // 🔹 API 1: Radios
  static Future<RadioModel> getRadios() async {
    Uri uri = Uri.https(ApiServece.baseUrl, ApiServece.radiosEndpoint);
    var response = await http.get(uri);
    var json = jsonDecode(response.body);
    return RadioModel.fromJson(json);
  }

  // 🔹 API 2: Reciters
  static Future<ReciterModel> getReciters() async {
    Uri uri = Uri.https(ApiServece.baseUrl, ApiServece.recitersEndpoint);
    var response = await http.get(uri);
    var json = jsonDecode(response.body);
    return ReciterModel.fromJson(json);
  }

  static Future<TimeModel> getTime() async {
    try {
      String data = DateFormat("dd-MM-yyyy").format(DateTime.now());
      Uri uri = Uri.https('api.aladhan.com', '/v1/timingsByCity/$data', {
        'city': 'cairo',
        'country': 'egypt',
      });

      var response = await http.get(uri);
      var json = jsonDecode(response.body);
      return TimeModel.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
