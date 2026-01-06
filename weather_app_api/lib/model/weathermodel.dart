class WeatherModel {
  final String description;
  final String icon;
  final double temp;
  final double visibility;
  final int humidity;
  final double windSpeed;
  final String? dtTxt; // lấy dữ liệu ngày giờ

  WeatherModel({
    required this.description,
    required this.icon,
    required this.temp,
    required this.visibility,
    required this.humidity,
    required this.windSpeed,
    this.dtTxt,
  });
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      description: json['weather'][0]['description'],
      icon: json['weather'][0]['icon'],
      temp: (json['main']['temp'] as num).toDouble(),
      visibility: json['visibility'] ?? 0,
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      dtTxt: json['dt_txt'],
    );
  }
}
