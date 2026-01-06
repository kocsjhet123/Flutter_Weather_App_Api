import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/weathermodel.dart';
import 'package:weather_app_api/ui/forecast_detail.dart';

class WeatherForecast extends StatelessWidget {
  const WeatherForecast({
    super.key,
    required this.forecastData,
    required this.bgColor,
    required this.cityName,
  });

  final List<WeatherModel>? forecastData;
  final BackgroundColor bgColor;
  final String cityName;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: forecastData!.map((item) {
          DateTime date = DateTime.parse(item.dtTxt!);
          String dayName = DateFormat('E').format(date);
          String dateStr = DateFormat('dd/MM').format(date);

          return GestureDetector(
            onTap: () {
              // Chuyển đến màn hình chi tiết
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      ForecastDetail(weatherData: item, cityName: cityName),
                ),
              );
            },
            child: Container(
              width: 100,
              margin: const EdgeInsets.only(right: 15),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: bgColor.primaryColor,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: bgColor.secondaryColor.withValues(alpha: 0.3),
                    offset: const Offset(0, 4),
                    blurRadius: 8,
                    spreadRadius: -2,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Text(
                    dayName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    dateStr,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Image.network(
                    "https://openweathermap.org/img/wn/${item.icon}.png",
                    width: 40,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${item.temp.toStringAsFixed(0)}°",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    item.description,
                    style: TextStyle(
                      fontSize: 10,
                      color: Colors.white.withValues(alpha: 0.7),
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
