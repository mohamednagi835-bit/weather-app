import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Models/Weather_model.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';

class WeatherdataBuilder extends StatelessWidget {
  final WeatherModel weatherModel;
  const WeatherdataBuilder({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            getTheme(weatherModel.weatherDesc)[300]!,
            getTheme(weatherModel.weatherDesc)[50]!,
            getTheme(weatherModel.weatherDesc),
          ],
          begin: AlignmentGeometry.topCenter,
          end: AlignmentGeometry.bottomCenter,
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              weatherModel.reigon,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(weatherModel.latestUpdate, style: TextStyle(fontSize: 20)),
            SizedBox(height: 5),
            Row(
              children: [
                Spacer(flex: 1),
                Image.network(weatherModel.pic, width: 100, height: 100),
                Spacer(flex: 3),
                Text(
                  weatherModel.avgTemp.round().toString(),
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28),
                ),
                Spacer(flex: 3),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('max temp : ${weatherModel.maxTemp.round()}'),
                    Text('min temp : ${weatherModel.minTemp.round()}'),
                  ],
                ),
                Spacer(flex: 1),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              weatherModel.weatherDesc,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
