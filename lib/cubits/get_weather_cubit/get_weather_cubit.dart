import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/Models/Weather_model.dart';
import 'package:weather_app/Services/WeatherService.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit_states.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  late String errMessage;
  String? desc;
  GetWeatherCubit() : super(WeatherInitialState());

  getweather({required String city}) async {
    try {
      WeatherModel weatherModel = await Weatherservice(
        region: city,
      ).getweather();
      desc = weatherModel.weatherDesc;
      emit(WeatherLoadedState(weatherModel));
    } catch (e) {
      errMessage = e.toString();
      emit(WeatherFailureState());
    }
  }
}





// create states
// create cubit
// create fuction
// provide cubit
// integerate cubit
// trigger cubit