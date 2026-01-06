import 'package:flutter/material.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/weathermodel.dart';

class WeatherCard extends StatelessWidget {
  const WeatherCard({
    super.key,
    required this.bgColor,
    required this.weatherData,
  });

  final BackgroundColor bgColor;
  final WeatherModel? weatherData;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      decoration: BoxDecoration(
        color: bgColor.primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: bgColor.secondaryColor.withValues(alpha: 0.5),
            offset: const Offset(0, 20),
            blurRadius: 10,
            spreadRadius: -12,
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -140,
            left: -40,
            child: Image.network(
              "https://openweathermap.org/img/wn/${weatherData!.icon}@4x.png",
              width: 300,
            ),
          ),

          Positioned(
            bottom: 20,
            left: 20,
            child: Text(
              weatherData!.description.toUpperCase(),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Positioned(
            top: 10,
            right: 20,
            child: Text(
              "${weatherData!.temp.toStringAsFixed(0)}°",
              style: const TextStyle(
                fontSize: 70,
                color: Color.fromARGB(255, 170, 232, 246),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
