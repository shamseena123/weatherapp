// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:weather_app/data_provider/weather_data_provider.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherRespository {
  final WeatherDataProvider weatherDataProvider;
  WeatherRespository(this.weatherDataProvider);
  Future<WeatherModel> getCurrentWeather() async {
    try {
      String cityName = ' New Delhi';
      final weatherData = await WeatherDataProvider().getCurrentWeather(
        cityName,
      );

      final data = jsonDecode(weatherData);

      if (data['cod'].toString() != '200') {
        throw 'An unexpected error occured';
      }

      return WeatherModel.fromMap(data);
    } catch (e) {
      throw e.toString();
    }
  }
}
