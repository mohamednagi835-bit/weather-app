import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Screens/Search_screen.dart';
import 'package:weather_app/Screens/No_weather.dart';
import 'package:weather_app/Screens/WeatherData_builder.dart';
import 'package:weather_app/Screens/Weather_data.dart';
import 'package:weather_app/Widgets/err_widget.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit_states.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return SearchScreen();
                  },
                ),
              );
            },
            icon: Icon(Icons.search),
          ),
        ],
      ),
      body: BlocBuilder<GetWeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is WeatherInitialState) {
            return NoWeather();
          } else if (state is WeatherLoadedState)
            return WeatherdataBuilder(weatherModel: state.weatherModel);
          else {
            var tempcubit = BlocProvider.of<GetWeatherCubit>(context);
            return Center(child: Text(tempcubit.errMessage));
          }
        },
      ),
    );
  }
}
