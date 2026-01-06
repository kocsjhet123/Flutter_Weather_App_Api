import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/weathermodel.dart';

class ForecastDetail extends StatelessWidget {
  final WeatherModel weatherData;
  final String cityName;

  const ForecastDetail({
    super.key,
    required this.weatherData,
    required this.cityName,
  });

  @override
  Widget build(BuildContext context) {
    BackgroundColor bgColor = BackgroundColor();
    DateTime date = DateTime.parse(weatherData.dtTxt!);
    String formattedDate = DateFormat('EEEE, dd/MM/yyyy').format(date);

    return Scaffold(
      appBar: AppBar(
        title: Text('Chi tiết dự báo', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: bgColor.primaryColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [bgColor.primaryColor.withValues(alpha: 0.3), Colors.white],
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Thông tin ngày và thành phố
                Text(
                  cityName,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: bgColor.secondaryColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  formattedDate,
                  style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                ),
                SizedBox(height: 30),

                // Card chính hiển thị nhiệt độ và icon
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(30),
                  decoration: BoxDecoration(
                    color: bgColor.primaryColor,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: bgColor.secondaryColor.withValues(alpha: 0.3),
                        offset: Offset(0, 10),
                        blurRadius: 20,
                        spreadRadius: -5,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      // Icon thời tiết lớn
                      Image.network(
                        "https://openweathermap.org/img/wn/${weatherData.icon}@4x.png",
                        width: 150,
                        height: 150,
                      ),
                      SizedBox(height: 10),

                      // Nhiệt độ
                      Text(
                        "${weatherData.temp.toStringAsFixed(0)}°C",
                        style: TextStyle(
                          fontSize: 60,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: 10),

                      // Mô tả thời tiết
                      Text(
                        weatherData.description.toUpperCase(),
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // Chi tiết thông tin thời tiết
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.2),
                        offset: Offset(0, 5),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Thông tin chi tiết',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: bgColor.secondaryColor,
                        ),
                      ),
                      SizedBox(height: 20),

                      // Độ ẩm
                      _buildDetailRow(
                        icon: Icons.water_drop,
                        label: 'Độ ẩm',
                        value: '${weatherData.humidity}%',
                        color: Colors.blue,
                      ),
                      Divider(height: 30),

                      // Tốc độ gió
                      _buildDetailRow(
                        icon: Icons.air,
                        label: 'Tốc độ gió',
                        value: '${weatherData.windSpeed} m/s',
                        color: Colors.teal,
                      ),
                      Divider(height: 30),

                      // Tầm nhìn
                      _buildDetailRow(
                        icon: Icons.visibility,
                        label: 'Tầm nhìn',
                        value:
                            '${(weatherData.visibility / 1000).toStringAsFixed(1)} km',
                        color: Colors.orange,
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 30),

                // Thông tin bổ sung
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: bgColor.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: bgColor.primaryColor.withValues(alpha: 0.3),
                      width: 2,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildInfoBox(
                        icon: Icons.thermostat,
                        label: 'Nhiệt độ',
                        value: '${weatherData.temp.toStringAsFixed(1)}°C',
                        bgColor: bgColor,
                      ),
                      _buildInfoBox(
                        icon: Icons.compress,
                        label: 'Cảm giác',
                        value: '${weatherData.temp.toStringAsFixed(0)}°C',
                        bgColor: bgColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        SizedBox(width: 20),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey[700],
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoBox({
    required IconData icon,
    required String label,
    required String value,
    required BackgroundColor bgColor,
  }) {
    return Column(
      children: [
        Icon(icon, color: bgColor.secondaryColor, size: 32),
        SizedBox(height: 8),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey[600])),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: bgColor.secondaryColor,
          ),
        ),
      ],
    );
  }
}
