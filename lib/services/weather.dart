import 'location.dart';
import 'networking.dart';

class WeatherModel {
  // Lấy thời tiết theo vị trí GPS
  Future<Map<String, dynamic>> getLocationWeather() async {
    final location = Location();
    await location.getCurrentLocation();
    return _fetch(location.latitude, location.longitude, 'Vị trí của bạn');
  }

  // Lấy thời tiết theo tên thành phố (tìm toạ độ trước, rồi gọi thời tiết)
  Future<Map<String, dynamic>> getCityWeather(String cityName) async {
    final geo = await NetworkHelper(
      'https://geocoding-api.open-meteo.com/v1/search'
      '?name=${Uri.encodeComponent(cityName)}&count=1',
    ).getData();

    final results = geo['results'];
    if (results == null || results.isEmpty) {
      throw Exception('Không tìm thấy "$cityName"');
    }
    final place = results[0];
    return _fetch(
      (place['latitude'] as num).toDouble(),
      (place['longitude'] as num).toDouble(),
      place['name'] as String,
    );
  }

  Future<Map<String, dynamic>> _fetch(double lat, double lon, String name) async {
    final data = await NetworkHelper(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$lat&longitude=$lon'
      '&current=temperature_2m,weather_code&timezone=auto',
    ).getData();

    return {
      'temp': (data['current']['temperature_2m'] as num).round(),
      'code': data['current']['weather_code'] as int,
      'city': name,
    };
  }

  // Mã thời tiết (chuẩn WMO) -> biểu tượng
  String getWeatherIcon(int code) {
    if (code == 0) return '☀️';
    if (code <= 3) return '⛅';
    if (code == 45 || code == 48) return '🌫️';
    if (code >= 51 && code <= 57) return '🌦️';
    if (code >= 61 && code <= 67) return '🌧️';
    if (code >= 71 && code <= 77) return '❄️';
    if (code >= 80 && code <= 82) return '🌧️';
    if (code == 85 || code == 86) return '❄️';
    if (code >= 95) return '⛈️';
    return '🤷';
  }

  String getMessage(int temp) {
    if (temp > 30) return 'Trời nóng, nhớ uống nước 🥤';
    if (temp > 22) return 'Dễ chịu, mặc áo thun là đủ 👕';
    if (temp > 15) return 'Hơi mát, mang áo khoác nhẹ 🧥';
    return 'Trời lạnh, hãy mặc ấm 🧣';
  }
}