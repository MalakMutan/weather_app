import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherModel {
  final String apiKey = '932d30282641ec26d0d303168561a489'; // حطي مفتاحك هنا

  Future<dynamic> getCityWeather(String cityName) async {
    try {
      var url = Uri.parse(
          'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey&units=metric'
      );

      http.Response response = await http.get(url);

      if (response.statusCode == 200) {
        var decodedData = jsonDecode(response.body);
        return decodedData;
      } else {
        print('Failed to get weather data: ${response.statusCode}');
        print(response.body);
        return null;
      }
    } catch (e) {
      print('Error: $e');
      return null;
    }
  }
}
