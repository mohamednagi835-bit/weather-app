import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Screens/Home_page.dart';
import 'package:weather_app/Screens/Search_screen.dart';
import 'package:weather_app/Services/WeatherService.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit_states.dart';

void main() {
  runApp(const weaterApp());
}

class weaterApp extends StatefulWidget {
  const weaterApp({super.key});

  @override
  State<weaterApp> createState() => _weaterAppState();
}

class _weaterAppState extends State<weaterApp> {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) {
          var tempcubit = BlocProvider.of<GetWeatherCubit>(context);
          return BlocBuilder<GetWeatherCubit, WeatherState>(
            builder: (context, state) {
              return MaterialApp(
                debugShowCheckedModeBanner: false,
                home: HomePage(),
                theme: ThemeData(
                  useMaterial3: false,
                  primarySwatch: getTheme(tempcubit.desc),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

MaterialColor getTheme(String? weatherCondition) {
  if (weatherCondition == null) return Colors.blue;

  final condition = weatherCondition.toLowerCase();

  // ☀️ Sunny / Clear
  if (condition.contains('sunny') || condition.contains('clear')) {
    return Colors.orange;
  }

  // 🌤️ Cloudy / Overcast / Mist / Fog
  if (condition.contains('cloud') ||
      condition.contains('overcast') ||
      condition.contains('mist') ||
      condition.contains('fog')) {
    return Colors.blueGrey;
  }

  // ⛈️ Thunder
  if (condition.contains('thunder')) {
    return Colors.deepPurple;
  }

  // ❄️ Snow / Sleet / Ice / Freezing
  if (condition.contains('snow') ||
      condition.contains('sleet') ||
      condition.contains('ice') ||
      condition.contains('freezing')) {
    return Colors.cyan;
  }

  // 🌧️ Rain / Drizzle / Showers
  if (condition.contains('rain') ||
      condition.contains('drizzle') ||
      condition.contains('shower')) {
    return Colors.blue;
  }

  return Colors.blue;
}
