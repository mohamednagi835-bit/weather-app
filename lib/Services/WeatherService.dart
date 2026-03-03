import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:weather_app/Models/Weather_model.dart';

class Weatherservice {
  final Dio dio = Dio();
  final String region;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = 'b50d826e6c1b4107a49140631260901';
  Weatherservice({required this.region});

  Future<WeatherModel> getweather() async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?key=$apiKey&q=$region&days=1&aqi=no&alerts=no',
      );
      Map<String, dynamic> jsondata = response.data;
      Map<String, dynamic> location = jsondata['location'];
      Map<String, dynamic> forecast = jsondata['forecast'];
      List<dynamic> forecastday = forecast['forecastday'];
      Map<String, dynamic> day = forecastday[0]['day'];
      String date = forecastday[0]['date'];
      List<dynamic> hour = forecastday[0]['hour'];
      String time = hour[0]['time'];
      Map<String, dynamic> current = jsondata['current'];
      Map<String, dynamic> condition = current['condition'];

      WeatherModel weatherModel = WeatherModel(
        maxTemp: day['maxtemp_c'],
        minTemp: day['mintemp_c'],
        weatherDesc: condition['text'],
        reigon: location['name'],
        latestUpdate: current['last_updated'],
        avgTemp: day['avgtemp_c'],
        pic: 'https:${jsondata['current']['condition']['icon']}',
      );
      print(response);
      return weatherModel;
      /*
      log(day['maxtemp_c'].toString());
      log(location['name']);
      log(date);
      log(time);
      log(condition['text']);
      */
    } on DioException catch (e) {
      // log(e.toString());
      final String errMessage;
      if (e.response == null) {
        errMessage = 'There is an error';
      } else {
        errMessage = e.response!.data['error']['message'];
      }
      throw Exception(errMessage);
    } catch (e) {
      throw Exception('There is an error');
    }
  }
}
