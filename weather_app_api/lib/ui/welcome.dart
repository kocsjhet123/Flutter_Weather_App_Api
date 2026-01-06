import 'package:flutter/material.dart';
import 'package:weather_app_api/model/background_color.dart';
import 'package:weather_app_api/model/city.dart';
import 'package:weather_app_api/ui/home.dart';

class Welcome extends StatefulWidget {
  const Welcome({super.key});

  @override
  State<Welcome> createState() => _WelcomeState();
}

class _WelcomeState extends State<Welcome> {
  BackgroundColor bgColor = BackgroundColor();
  City? selectedCity;
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: myAppBar(context), body: myBody());
  }

  // Hàm tạo AppBar
  PreferredSizeWidget myAppBar(BuildContext context) {
    return AppBar(
      title: const Text('Welcome', style: TextStyle(color: Colors.white)),
      centerTitle: true,
      backgroundColor: bgColor.primaryColor.withValues(alpha: 0.5),
      leading: IconButton(
        onPressed: () {
          Navigator.pop(context);
        },
        icon: Icon(Icons.arrow_back, color: Colors.white),
      ),
    );
  }

  // body
  Widget myBody() {
    return Container(
      padding: const EdgeInsets.all(60),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Hãy chọn thành phố của bạn",
              style: TextStyle(
                fontSize: 20,
                color: const Color.fromARGB(255, 100, 126, 210),
              ),
            ),
            const SizedBox(height: 10),

            // chon thành phố
            DropdownButtonFormField<City>(
              initialValue: selectedCity,
              decoration: InputDecoration(
                labelText: 'Vui lòng chọn thành phố',
                labelStyle: const TextStyle(
                  color: Color.fromARGB(255, 108, 126, 133),
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              items: City.citiesList.map((City city) {
                return DropdownMenuItem<City>(
                  value: city,
                  child: Text(city.city),
                );
              }).toList(),
              onChanged: (City? value) {
                setState(() {
                  selectedCity = value;
                });
              },
            ),

            //nút xác nhận
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: bgColor.secondaryColor,
                minimumSize: const Size(150, 40),
              ),
              onPressed: () {
                if (selectedCity != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Thành phố đã chọn là ${selectedCity?.city}',
                      ),
                      duration: Duration(seconds: 1),
                    ),
                  );
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Home(cityData: selectedCity!),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Vui lòng chọn một thành phố!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                }
              },
              child: const Text(
                'Xác Nhận',
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
