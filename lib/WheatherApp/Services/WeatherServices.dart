import 'package:beginner_v1dot1/WheatherApp/Model/WeatherModel.dart';
import 'package:dio/dio.dart';

class Weatherservices {
  static Dio dio = Dio();

  static Future<Weathermodel> getWeather() async {
    Response respone = await dio.get(
      'https://iats.runasp.net/api/Country/GetCountries',
    );
    return Weathermodel.fromJson(respone.data);
  }
}
