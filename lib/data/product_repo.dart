import 'package:dio/dio.dart';
import 'package:weather_application/data/product_web_service.dart';
import 'package:weather_application/models/weather_model.dart';

class WeatherRepo {
final WeatherWebService service;

  WeatherRepo({required this.service});

Future<WeatherModel>getWeather(String cityName)async{
 final Response response=await service.getWeatherResponse(cityName);
   final dynamic data=WeatherModel.fromJson(response.data);
      return data;
}
}
 