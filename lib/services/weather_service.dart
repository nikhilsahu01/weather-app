import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherService{
  final String apiKey = '2a07fcd7c85b3486500b4c038f2165d5';
  
  Future<double> getTemperature(String city) async{
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric'
    );

    final response = await http.get(url);

    if(response.statusCode == 200){
      final data = jsonDecode(response.body);

      return data['main']['temp'];

    } else{
      throw Exception('data not Loaded');
    }
  }
}