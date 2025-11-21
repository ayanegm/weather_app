import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_application/cubit/weather_cubit.dart';
import 'package:weather_application/screens/home_page.dart';

class StartPage extends StatefulWidget {
  const StartPage({super.key});

  @override
  State<StartPage> createState() => _StartPageState();
}

class _StartPageState extends State<StartPage> {
  @override
        String? cityName;

  void getCityname(){
    if(cityName !=Null && cityName!.isNotEmpty){
      context.read<WeatherCubit>().getWeather(cityName!);
      final weatherCubit = context.read<WeatherCubit>();
      Navigator.push(context, MaterialPageRoute(builder: (context) {
return BlocProvider.value( // [هذا هو الحل لمشكلة Provider Not Found]
          value: weatherCubit,
          child: HomePage(cityName: cityName!),
        );      },));
    }
  }
  Widget build(BuildContext context) {
final mediaQueryData = MediaQuery.of(context);
    final screenHeight = mediaQueryData.size.height;
    final screenWidth = mediaQueryData.size.width;
    return Scaffold(
      body: SizedBox(height: MediaQuery.of(context).size.height,
        child: Stack(
          children: [
            Align(
              alignment: AlignmentDirectional(1, 1),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF953EA9),
                ),
                
                height: screenHeight*0.45,
                width: double.infinity,
              ),
            ),
            Align(
              alignment: AlignmentDirectional(-0.6, 0),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF673AB7),
                ),
                
                height: screenHeight*0.50,
                width: double.infinity,
              ),
            ),
            
            Align(
              alignment: AlignmentDirectional(0, -1.3),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 25, 7, 79),
                ),
                
                height: screenHeight*0.45,
                width: double.infinity,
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
                   SizedBox(height: 70,),
                    Container(height: 280,width: 280,
                    child: Image.asset('assets/weather.png'),),
                    Text('Weather App',style: TextStyle(color: Colors.white,fontSize: 35,fontWeight: FontWeight.bold),),
                    SizedBox(height: 50,),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            style: const TextStyle(color: Colors.white),
                            onChanged: (value) { // [إضافة]
                              setState(() {
                                cityName = value;
                              });
                            },
                            onSubmitted: (value) {
                              cityName = value; // تأكيد آخر قيمة
                              getCityname();
                            },
                            
                            decoration: InputDecoration(
                              hintText: 'enter the name of the city...',
                              hintStyle: TextStyle(fontStyle: FontStyle.italic,color: const Color.fromARGB(255, 199, 199, 199)),
                          
                            ),
                          ),
                        ),
                        IconButton(onPressed: () {
                          getCityname();
                        }, icon: Icon(Icons.send,color: Colors.white,))
                      ],
                    )
                    
   ] )
                )
       )
            ])
           ) );

  }
}