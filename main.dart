import 'package:flutter/material.dart';

void main() {
  runApp(const WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cuaca App',
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              const Text(
                'Malang',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 40),

              const Text(
                '25°',
                style: TextStyle(fontSize: 100, fontWeight: FontWeight.w400),
              ),

              const Spacer(), 

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  WeatherItem(
                    day: 'Minggu',
                    icon: Icons.sunny,
                    temp: '20°C',
                  ),
                  WeatherItem(
                    day: 'Senin',
                    icon: Icons.cloudy_snowing,
                    temp: '23°C',
                  ),
                  WeatherItem(
                    day: 'Selasa',
                    icon: Icons.cloud,
                    temp: '22°C',
                  ),
                ],
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

class WeatherItem extends StatelessWidget {
  final String day;
  final IconData icon;
  final String temp;

  const WeatherItem({
    super.key,
    required this.day,
    required this.icon,
    required this.temp,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(day),
        const SizedBox(height: 8),
        Icon(icon, size: 40),
        const SizedBox(height: 8),
        Text(temp),
      ],
    );
  }
}
