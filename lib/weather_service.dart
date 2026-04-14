import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = "07b0122cd460c430f9e98bc8bdf7c402";

  Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("Không tìm thấy thành phố");
    }
  }
}