import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/th_cities.dart';
import 'providers/weather_provider.dart';

// ... ส่วน main และ MyApp คงเดิม ...

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  City selectedCity = thaiCities.first;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadWeather();
    });
  }

  void _loadWeather() {
    context.read<WeatherProvider>().fetchWeatherForLocation(
          selectedCity.lat,
          selectedCity.lon,
        );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Scaffold(
      // ขยายเนื้อหาไปจนถึงด้านบนสุด (ใต้ Status bar)
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Weather Forecast', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          // การไล่เฉดสีพื้นหลังให้ดูเหมือนท้องฟ้า
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF4A90E2), Color(0xFF50E3C2)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Dropdown สวยๆ
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.white.withOpacity(0.3)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<City>(
                      isExpanded: true,
                      value: selectedCity,
                      dropdownColor: const Color(0xFF4A90E2),
                      icon: const Icon(Icons.location_on, color: Colors.white),
                      items: thaiCities.map((city) {
                        return DropdownMenuItem(
                          value: city,
                          child: Text(city.name, style: const TextStyle(fontSize: 18, color: Colors.white)),
                        );
                      }).toList(),
                      onChanged: (City? newCity) {
                        if (newCity != null) {
                          setState(() => selectedCity = newCity);
                          _loadWeather();
                        }
                      },
                    ),
                  ),
                ),
              ),
              
              Expanded(
                child: provider.isLoading
                    ? const Center(child: CircularProgressIndicator(color: Colors.white))
                    : provider.errorMessage != null
                        ? Center(child: Text(provider.errorMessage!, style: const TextStyle(color: Colors.white)))
                        : provider.weatherData == null
                            ? const Center(child: Text('ไม่มีข้อมูล', style: TextStyle(color: Colors.white)))
                            : _buildWeatherInfo(provider.weatherData!.current),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,
        onPressed: _loadWeather,
        child: const Icon(Icons.refresh, color: Color(0xFF4A90E2)),
      ),
    );
  }

  Widget _buildWeatherInfo(currentWeather) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            // ไอคอนสภาพอากาศหลัก
            const Icon(Icons.cloud_queue, size: 120, color: Colors.white),
            const SizedBox(height: 10),
            Text(
              '${currentWeather.temperature}°',
              style: const TextStyle(fontSize: 90, fontWeight: FontWeight.w200, color: Colors.white),
            ),
            Text(
              'Feels like ${currentWeather.apparentTemperature}°C',
              style: TextStyle(fontSize: 20, color: Colors.white.withOpacity(0.8)),
            ),
            const SizedBox(height: 40),
            
            // การ์ดข้อมูลรายละเอียด
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(25),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoCard(Icons.water_drop_outlined, '${currentWeather.relativeHumidity}%', 'Humidity'),
                  _buildInfoCard(Icons.air_rounded, '${currentWeather.windSpeed} km/h', 'Wind'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, size: 35, color: Colors.white),
        const SizedBox(height: 10),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
        Text(label, style: TextStyle(color: Colors.white.withOpacity(0.7), fontSize: 14)),
      ],
    );
  }
}