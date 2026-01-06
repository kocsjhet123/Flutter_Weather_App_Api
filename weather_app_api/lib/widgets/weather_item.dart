import 'package:flutter/material.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/weathermodel.dart';

class WeatherItem extends StatelessWidget {
  const WeatherItem({
    super.key,
    required this.bgColor,
    required this.weatherData,
    required this.text,
    required this.value,
    required this.unit,
    required this.imgUrl,
  });

  final BackgroundColor bgColor;
  final WeatherModel? weatherData;
  final String text;
  final double value;
  final String unit;
  final String imgUrl;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(text, style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 8),
        Container(
          padding: EdgeInsets.all(10),
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            color: bgColor.primaryColor,
            borderRadius: BorderRadius.all(Radius.circular(15)),
          ),
          child: Image.asset(imgUrl),
        ),
        const SizedBox(height: 8),
        Text(value.toString() + unit),
      ],
    );
  }
}
