import 'package:beginner_v1dot1/WheatherApp/Model/WeatherModel.dart';
import 'package:beginner_v1dot1/WheatherApp/Services/WeatherServices.dart';
import 'package:flutter/material.dart';

class Weatherprovider extends ChangeNotifier {
  Weathermodel? weathermodel;

  Future<void> fetchWeather() async {
    weathermodel = await Weatherservices.getWeather();
    notifyListeners();
  }
}
