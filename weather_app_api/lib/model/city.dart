class City {
  final String city;
  final double lat; // Thêm vĩ độ
  final double lon; // Thêm kinh độ
  final bool isDefault;

  const City({
    required this.city,
    required this.lat,
    required this.lon,
    this.isDefault = false,
  });

  static const List<City> citiesList = [
    City(city: 'Hà Nội', lat: 21.0285, lon: 105.8542, isDefault: true),
    City(city: 'TP Hồ Chí Minh', lat: 10.8231, lon: 106.6297),
    City(city: 'Thừa Thiên Huế', lat: 16.4637, lon: 107.5909),
    City(city: 'Đà Nẵng', lat: 16.0544, lon: 108.2022),
  ];
}
