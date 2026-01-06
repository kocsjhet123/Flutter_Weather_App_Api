import 'package:dio/dio.dart';
import 'package:weather_app_api/model/weathermodel.dart';

class WeatherApi {
  final Dio _dio = Dio();
  final String apiKey = '1d9946fe90a42f7b37b24a09bf9605ec';

  // Lấy dữ liệu thời tiết dựa trên vĩ độ và kinh độ
  Future<WeatherModel?> getWeather(double lat, double lon) async {
    try {
      // lưu kết quả trả về từ API
      Response response = await _dio.get(
        'https://api.openweathermap.org/data/2.5/weather',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': apiKey,
          'units': 'metric',
          'lang': 'vi',
        },
      );
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      }
    } on DioException catch (e) {
      print("Lỗi Dio: ${e.message}");
    }
    return null;
  }

  // lấy dữ báo 5 ngày
  Future<List<WeatherModel>?> getForecast(double lat, double lon) async {
    try {
      Response response = await _dio.get(
        'https://api.openweathermap.org/data/2.5/forecast',
        queryParameters: {
          'lat': lat,
          'lon': lon,
          'appid': apiKey,
          'units': 'metric',
          'lang': 'vi',
        },
      );
      if (response.statusCode == 200) {
        List<dynamic> list = response.data['list'];
        List<WeatherModel> forecast = [];
        // Lọc lấy dữ liệu lúc 12:00 trưa mỗi ngày
        for (var item in list) {
          if (item['dt_txt'].contains("12:00:00")) {
            forecast.add(WeatherModel.fromJson(item));
          }
        }
        return forecast;
      }
    } catch (e) {
      print("Lỗi lấy dự báo: $e");
    }
    return null;
  }
}
