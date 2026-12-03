import 'package:flutter/material.dart';
import '../services/weather.dart';
import 'city_screen.dart';
import 'location_screen.dart';

class LoadingScreen extends StatefulWidget {
  const LoadingScreen({super.key});

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  String? error;

  @override
  void initState() {
    super.initState();
    loadByGps();
  }

  void goToWeather(Map<String, dynamic> data) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LocationScreen(weather: data)),
    );
  }

  Future<void> loadByGps() async {
    setState(() => error = null);
    try {
      final data = await WeatherModel().getLocationWeather();
      if (!mounted) return;
      goToWeather(data);
    } catch (e) {
      if (!mounted) return;
      setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  Future<void> loadByCity() async {
    final city = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CityScreen()),
    );
    if (city == null || city.trim().isEmpty) return;
    try {
      final data = await WeatherModel().getCityWeather(city.trim());
      if (!mounted) return;
      goToWeather(data);
    } catch (e) {
      if (!mounted) return;
      setState(() => error = e.toString().replaceFirst('Exception: ', ''));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: error == null
            ? const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Đang lấy vị trí và thời tiết...'),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(error!, textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: loadByGps,
                      child: const Text('Thử lại GPS'),
                    ),
                    TextButton(
                      onPressed: loadByCity,
                      child: const Text('Nhập tên thành phố'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}