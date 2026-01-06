import 'package:flutter/material.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/ui/welcome.dart';

class GetStarted extends StatelessWidget {
  const GetStarted({super.key});
  final String imgGetStarted = "assets/get-started.png";

  @override
  Widget build(BuildContext context) {
    //lấy kích thước màn hình của thiết bị
    Size size = MediaQuery.of(context).size;

    BackgroundColor bgColor = BackgroundColor();
    return Scaffold(
      body: Container(
        width: size.width,
        height: size.height,
        color: bgColor.primaryColor.withValues(alpha: 0.5),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ảnh bắt đầu
              Image.asset(imgGetStarted),
              const SizedBox(height: 20),
              // nút bắt đầu
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: bgColor.secondaryColor,
                  minimumSize: Size(size.width * 0.5, 50),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const Welcome()),
                  );
                },
                child: const Text(
                  'Bắt Đầu',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
