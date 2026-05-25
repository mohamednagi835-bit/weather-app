import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:weather_app/Models/Weather_model.dart';
import 'package:weather_app/Screens/WeatherData_builder.dart';
import 'package:weather_app/Services/WeatherService.dart';
//import 'package:weather_app/Screens/Home_page.dart';

class WeatherData extends StatefulWidget {
  final String reigon;
  const WeatherData({super.key, required this.reigon});

  @override
  State<WeatherData> createState() => _WeatherDataState();
}

class _WeatherDataState extends State<WeatherData> {
  Future<WeatherModel>? future;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    future = Weatherservice(region: widget.reigon).getweather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: future,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return WeatherdataBuilder(weatherModel: snapshot.data!);
          } else if (snapshot.hasError) {
            return Center(child: Text('Error happened'));
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}
