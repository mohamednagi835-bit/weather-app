import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class WeatherModel {
  final double maxTemp;
  final double minTemp;
  final String weatherDesc;
  final String reigon;
  final String latestUpdate;
  final double avgTemp;
  final String pic;

  WeatherModel({
    required this.maxTemp,
    required this.minTemp,
    required this.weatherDesc,
    required this.reigon,
    required this.latestUpdate,
    required this.avgTemp,
    required this.pic,
  });
}
