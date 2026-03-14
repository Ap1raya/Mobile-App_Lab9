import 'package:flutter/material.dart';
import '../models/weather_models.dart';
import '../services/weather_service.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherService _service = WeatherService();

  WeatherBundle? weatherData;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchWeatherForLocation(double lat, double lon) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners(); // แจ้งเตือน UI ว่ากำลังโหลด

    try {
      weatherData = await _service.fetchAll(lat: lat, lon: lon);
    } catch (e) {
      errorMessage = 'ไม่สามารถดึงข้อมูลได้: $e';
    } finally {
      isLoading = false;
      notifyListeners(); // แจ้งเตือน UI ว่าโหลดเสร็จแล้ว
    }
  }
}