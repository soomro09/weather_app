import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weather_app/app/modules/home/widgets/info_tile_widget.dart';

import '../../../data/models/weather_model.dart';

class WeatherCardWidget extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCardWidget({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            colors: [Colors.blue.shade600, Colors.blue.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              weather.cityName,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),

            Text(
              '${weather.temperature.toStringAsFixed(1)}°C',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                InfoTileWidget(
                  icon: Icons.water_drop,
                  value: '${weather.humidity}%',
                  label: 'Humidity',
                ),
                InfoTileWidget(
                  icon: Icons.air,
                  value: '${weather.windSpeed} m/s',
                  label: 'Wind',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
