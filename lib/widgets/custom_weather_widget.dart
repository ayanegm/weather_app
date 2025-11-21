import 'package:flutter/material.dart';

class CustomWeatherWidget extends StatelessWidget {
  const CustomWeatherWidget({super.key, required this.imagePath, required this.title, required this.value});

  final String imagePath;
  final String title;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: 60,
          width: 60,
          child: Image.asset(imagePath),
        ),
        SizedBox(width: 12,),
        Container(
          height: 60,
          child: Padding(
            padding: const EdgeInsets.only(top:7.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,style: TextStyle(fontWeight: FontWeight.w300,color: Colors.white),),
                Text(value,style: TextStyle(fontWeight: FontWeight.w300,color: Colors.white),),
              ],
            ),
          ),
        )
      ],
    );
  }
}