class CurrentWeather {
  final double temperature;
  final double relativeHumidity;
  final double apparentTemperature;
  final int isDay;
  final double precipitation;
  final int weatherCode;
  final double windSpeed;

  CurrentWeather({
    required this.temperature, required this.relativeHumidity,
    required this.apparentTemperature, required this.isDay,
    required this.precipitation, required this.weatherCode,
    required this.windSpeed,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>? ?? {};
    return CurrentWeather(
      temperature: (current['temperature_2m'] as num?)?.toDouble() ?? 0.0,
      relativeHumidity: (current['relative_humidity_2m'] as num?)?.toDouble() ?? 0.0,
      apparentTemperature: (current['apparent_temperature'] as num?)?.toDouble() ?? 0.0,
      isDay: (current['is_day'] as num?)?.toInt() ?? 0,
      precipitation: (current['precipitation'] as num?)?.toDouble() ?? 0.0,
      weatherCode: (current['weather_code'] as num?)?.toInt() ?? 0,
      windSpeed: (current['wind_speed_10m'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

class HourlyPoint {
  final DateTime time;
  final double temperature;
  final double windSpeed;
  final int weatherCode;
  final double? humidity;
  final int? precipitationProb;

  HourlyPoint({
    required this.time, required this.temperature, required this.windSpeed,
    required this.weatherCode, this.humidity, this.precipitationProb,
  });
}

class DailyPoint {
  final DateTime date;
  final double tMax;
  final double tMin;
  final int weatherCode;
  final int? precipitationProbMax;
  final double? precipitationSum;

  DailyPoint({
    required this.date, required this.tMax, required this.tMin,
    required this.weatherCode, this.precipitationProbMax, this.precipitationSum,
  });
}

class WeatherBundle {
  final CurrentWeather current;
  final List<HourlyPoint> hourly;
  final List<DailyPoint> daily;

  WeatherBundle({required this.current, required this.hourly, required this.daily});
}