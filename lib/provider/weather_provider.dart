import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:minimal_weather_app/model/weather_model.dart';
import 'package:minimal_weather_app/service/weather_service.dart';

final dioProvider = Provider<Dio>((ref) => Dio());

final weatherServiceProvider = Provider<WeatherService>((ref) {
  final dio = ref.watch(dioProvider);
  return WeatherService(dio: dio);
});

final weatherProvider = AsyncNotifierProvider<WeatherServiceAsync, Weather>(
  WeatherServiceAsync.new,
);

class WeatherServiceAsync extends AsyncNotifier<Weather> {
  @override
  FutureOr<Weather> build() async {
    final weatherService = ref.watch(weatherServiceProvider);
    return await weatherService.getWeather();
  }

  Future<void> refreshWeather() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final weatherService = ref.read(weatherServiceProvider);
      return await weatherService.getWeather();
    });
  }
}
