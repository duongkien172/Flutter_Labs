import 'package:flutter/material.dart';
import '../services/weather.dart';
import '../utilities/constants.dart';
import 'city_screen.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key, required this.weather});

  final Map<String, dynamic> weather;

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final WeatherModel model = WeatherModel();
  late Map<String, dynamic> weather;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    weather = widget.weather;
  }

  Future<void> update(Future<Map<String, dynamic>> Function() fetch) async {
    setState(() => loading = true);
    try {
      final data = await fetch();
      if (!mounted) return;
      setState(() => weather = data);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> pickCity() async {
    final city = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const CityScreen()),
    );
    if (city == null || city.trim().isEmpty) return;
    update(() => model.getCityWeather(city.trim()));
  }

  @override
  Widget build(BuildContext context) {
    final int temp = weather['temp'];
    final int code = weather['code'];
    final String city = weather['city'];

    return Scaffold(
      body: Container(
        constraints: const BoxConstraints.expand(),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.lightBlue.shade700, Colors.indigo.shade900],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    iconSize: 40,
                    color: Colors.white,
                    icon: const Icon(Icons.near_me),
                    onPressed:
                        loading ? null : () => update(model.getLocationWeather),
                  ),
                  IconButton(
                    iconSize: 40,
                    color: Colors.white,
                    icon: const Icon(Icons.location_city),
                    onPressed: loading ? null : pickCity,
                  ),
                ],
              ),
              Expanded(
                child: loading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      )
                    : Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('$temp°', style: kTempTextStyle),
                              Text(model.getWeatherIcon(code),
                                  style: kConditionTextStyle),
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              '${model.getMessage(temp)}\n$city',
                              textAlign: TextAlign.center,
                              style: kMessageTextStyle,
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}