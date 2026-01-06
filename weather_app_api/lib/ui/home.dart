import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/city.dart';
import 'package:weather_app_api/model/weathermodel.dart';
import 'package:weather_app_api/service/weather_api.dart';
import 'package:weather_app_api/widgets/weather_card.dart';
import 'package:weather_app_api/widgets/weather_item.dart';
import 'package:weather_app_api/widgets/weather_forecast.dart';

class Home extends StatefulWidget {
  final City cityData;
  const Home({super.key, required this.cityData});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  BackgroundColor bgColor = BackgroundColor();

  final WeatherApi _api = WeatherApi();

  WeatherModel? weatherData;
  List<WeatherModel>? forecastData;
  bool isLoading = true;
  late String currentDate;
  late City currentCity;

  @override
  void initState() {
    super.initState();
    currentCity = widget.cityData;
    currentDate = DateFormat('EEEE, dd/MM/yyyy').format(DateTime.now());
    _getWeather();
  }

  void _getWeather() async {
    setState(() {
      isLoading = true; // Hiện loading để người dùng biết đang tải dữ liệu mới
    });
    final data = await _api.getWeather(currentCity.lat, currentCity.lon);
    final forecast = await _api.getForecast(currentCity.lat, currentCity.lon);
    setState(() {
      weatherData = data;
      forecastData = forecast;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: myAppBar(context),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : weatherData == null
          ? const Center(child: Text("Lỗi tải dữ liệu"))
          : myBody(),
    );
  }

  PreferredSizeWidget myAppBar(BuildContext context) {
    return AppBar(
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Icon(Icons.location_on, size: 20),
          Text(currentCity.city, style: const TextStyle(fontSize: 18)),
          PopupMenuButton<City>(
            icon: const Icon(Icons.keyboard_arrow_down_outlined),
            color: bgColor.primaryColor,
            onSelected: (City newValue) {
              setState(() {
                currentCity = newValue;
              });
              _getWeather();
            },
            itemBuilder: (BuildContext context) {
              return City.citiesList.map((City city) {
                return PopupMenuItem<City>(
                  value: city,
                  child: Text(
                    city.city,
                    style: const TextStyle(color: Colors.white),
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Container(
        padding: const EdgeInsets.fromLTRB(50, 0, 50, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentCity.city,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text(
              currentDate,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 40),

            WeatherCard(bgColor: bgColor, weatherData: weatherData),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  WeatherItem(
                    bgColor: bgColor,
                    weatherData: weatherData,
                    text: 'Tốc độ gió',
                    value: weatherData!.windSpeed,
                    unit: ' m/s',
                    imgUrl: "assets/windspeed.png",
                  ),
                  WeatherItem(
                    bgColor: bgColor,
                    weatherData: weatherData,
                    text: 'Độ ẩm',
                    value: weatherData!.humidity.toDouble(),
                    unit: ' %',
                    imgUrl: "assets/humidity.png",
                  ),
                  WeatherItem(
                    bgColor: bgColor,
                    weatherData: weatherData,
                    text: 'Tầm nhìn',
                    value: weatherData!.visibility / 1000,
                    unit: ' km',
                    imgUrl: "assets/lightcloud.png",
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Dự báo 5 ngày tới",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            if (forecastData != null)
              WeatherForecast(
                forecastData: forecastData,
                bgColor: bgColor,
                cityName: currentCity.city,
              ),
          ],
        ),
      ),
    );
  }
}
