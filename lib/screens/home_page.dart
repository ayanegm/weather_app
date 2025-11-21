import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_application/cubit/weather_cubit.dart';
import 'package:weather_application/widgets/custom_weather_widget.dart';

class HomePage extends StatelessWidget {
   HomePage({super.key, required this.cityName});
  final String cityName;
  @override
  Widget build(BuildContext context) {
    final mediaQueryData = MediaQuery.of(context);
    final screenHeight = mediaQueryData.size.height;
    final screenWidth = mediaQueryData.size.width;
    return Scaffold(
      backgroundColor: Colors.black,
      body:BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          if(state is WeatherSuccess){
            return SizedBox(height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
             Align(
              alignment: AlignmentDirectional(0, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF673AB7),
                ),
                
                height: screenHeight*0.5,
                width: screenWidth*0.6,
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0, -1.3),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.orange,
                ),
                
                height: screenHeight*0.5,
                width: screenWidth*0.6,
              ),
            ),
            BackdropFilter(filter: ImageFilter.blur(sigmaX: 100,sigmaY: 100,
            ),child: Container(
              decoration: BoxDecoration(color: Colors.transparent),
            ),),
            SizedBox(
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: Padding(
                padding: const EdgeInsets.only(top: 16.0,right: 16,left: 16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                   
                    Container(height: 280,width: 280,
                    child: Image.asset(getWeatherImage(state.weather.id)),),
                    Text("${state.weather.temp.toString()}°C",style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 45,
                      color: Colors.white
                    ),),
                    SizedBox(height: 20,),
                    Text(state.weather.description.toUpperCase(),style: TextStyle(color: Colors.white,
                    fontSize: 25
                    ),),
                   
                    SizedBox(height: 80,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(children: [
                            CustomWeatherWidget(imagePath: 'assets/sun.png',title: 'Sunrise',value:"${state.weather.sunrise.toString()}°C" ,),
                            SizedBox(height: 30,),
                            CustomWeatherWidget(imagePath: 'assets/night.png',title: 'Sunset',value: "${state.weather.sunset.toString()}°C",),
                          ],),
                        ),
                      Container(
                        height: 0.5,
                        width: screenWidth < 600 ? screenWidth * 0.20 : 300,
                        color: Colors.grey,
                        margin: EdgeInsets.symmetric(vertical: 8.0), // مسافة رأسيّة
                      ),
                        Expanded(
                          child: Column(children: [
                            CustomWeatherWidget(imagePath:'assets/hot.png' ,title: 'Temp max',value: "${state.weather.temp_max.toString()}°C",),
                            SizedBox(height: 30,),
                            CustomWeatherWidget(imagePath: 'assets/cold.png',title: 'Temp min',value: "${state.weather.temp_min.toString()}°C",),
                          ],),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              )
          ],
        ),
        );
          }
          else if(state is WeatherFailure){
            return Center(child: Text(state.errorMessage),);
          }
          else if(state is WeatherLoading){
            return Center(child: CircularProgressIndicator(),);
          }
          else{
            return Container();
          }
        },
      )
        
    );
  }
  String getWeatherImage(int weatherId){
    if(weatherId >=200 &&weatherId<300){
      return 'assets/storm.png';
    }
    else if(weatherId >=500 &&weatherId<600){
      return 'assets/rainy-day.png';
    }
    else if(weatherId >=600 &&weatherId<700){
      return 'assets/snow.png';
    }
    else if(weatherId >= 701 && weatherId < 800){ // [721 يقع ضمن هذا النطاق]
      return 'assets/haze.png'; // استخدم صورة تمثل الضباب الخفيف/الضباب
    }
    
    else if(weatherId ==800){
      return 'assets/clear-sky.png';
    }
    else if(weatherId >800 &&weatherId<900){
      return 'assets/cloud.png';
    }
    return '';
  }
}