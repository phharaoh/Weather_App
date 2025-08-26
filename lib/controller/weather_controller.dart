import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:weather_app/model/location_model.dart';

class WeatherController extends ChangeNotifier {
  LocationModel? _location;

  LocationModel? get location => _location;

  Future<void> initWeather() async {
    try {
      final Response res = await Dio().get(
        'https://api.weatherapi.com/v1/current.json?key=d2209a70879f4d068b0152158252008&q=Zagazig&aqi=no',
      );
      _location = LocationModel.fromJson(res.data);
      notifyListeners();
    } catch (e) {
      log(e.toString());
      notifyListeners();
    }
  }
}
