import 'package:dio/dio.dart';
import 'package:minimal_weather_app/model/weather_model.dart';

class WeatherService {
  final Dio dio;

  const WeatherService({required this.dio});

  final String api =
      'https://api.openweathermap.org/data/2.5/weather?q=Dhaka,BD&appid=e4ad0851a86e73dbd5b6048bcb2cf5a3&units=metric';

  Future<Weather> getWeather() async {
    try {
      final response = await dio.get(api);

      final data = response.data as Map<String, dynamic>;
      return Weather.fromJson(data);
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
