import 'package:weather_app/Models/Weather_model.dart';

class WeatherState {}

class WeatherLoadedState extends WeatherState {
  WeatherModel weatherModel;
  WeatherLoadedState(this.weatherModel);
}

class WeatherInitialState extends WeatherState {}

class WeatherFailureState extends WeatherState {}
