import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_application/cubit/weather_cubit.dart';
import 'package:weather_application/data/product_repo.dart';
import 'package:weather_application/data/product_web_service.dart';
import 'package:weather_application/screens/home_page.dart';
import 'package:weather_application/screens/start_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(
        create: (context) => WeatherCubit(
          weatherRepo: WeatherRepo(
            service: WeatherWebService(dio: Dio())
            )), child: StartPage()),
    );
  }
}
