import 'package:dio/dio.dart';

class WeatherWebService {
  final Dio dio;

  WeatherWebService({required this.dio});
 Future<Response> getWeatherResponse(String cityName)async{
   return  dio.get("https://api.openweathermap.org/data/2.5/weather?q=${cityName}&appid=4fdfb3e57ea38db6c047057a0e8a7ab7&units=metric");
   //the onoly job for this  file is to make the request
  }
}