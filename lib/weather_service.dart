import 'dart:convert' show json;
import 'package:http/http.dart' as http;

class WeatherService {
  final String apiKey = 'a7484516ca909098b4d3c1711cae3df1';

  Future<Map<String, dynamic>> getWeather(String city) async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey';

    final response = await http.get(Uri.parse(url));

    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception("API ERROR: ${response.body}");
    }
  }
}
