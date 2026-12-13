import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../provider/weather_provider.dart';
import 'widget/weather_info.dart';

class WeatherScreen extends ConsumerWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider);
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        actionsPadding: EdgeInsets.only(right: 10),
        title: Text('Dhaka\'s Weather'),
        centerTitle: true,
        backgroundColor: Colors.grey.shade200,
        actions: [
          IconButton(
            onPressed: () =>
                ref.read(weatherProvider.notifier).refreshWeather(),
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: weather.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (error, stackTrace) => Center(child: Text(error.toString())),
        data: (weather) => Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: Icon(Icons.cloud, size: 85, color: Colors.blue)),
            SizedBox(height: 10),
            Text(
              '${weather.main.temp}°C',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
            ),
            SizedBox(height: 10),
            Text(
              weather.weather[0].description.toUpperCase(),
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Row(
                mainAxisAlignment: .spaceBetween,
                children: [
                  WeatherInfo(
                    icon: Icons.thermostat,
                    title: 'Pressure',
                    value: weather.main.pressure.toString(),
                  ),
                  WeatherInfo(
                    icon: Icons.water_drop,
                    title: 'Humidiy',
                    value: weather.main.humidity.toString(),
                  ),
                  WeatherInfo(
                    icon: Icons.air,
                    title: 'Wind Speed',
                    value: '${weather.wind.speed} K',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
