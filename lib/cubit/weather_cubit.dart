import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:weather_application/data/product_repo.dart';
import 'package:weather_application/models/weather_model.dart';

part 'weather_state.dart';


class WeatherCubit extends Cubit<WeatherState>{
  WeatherCubit({required this.weatherRepo}):super(WeatherInitial());
  final WeatherRepo weatherRepo;
  getWeather(String cityName)async{
    emit(WeatherLoading());
 WeatherModel weather=await weatherRepo.getWeather(cityName); //repo return the model

 emit(WeatherSuccess(weather: weather)); 
}

}