import 'package:flutter_app2/WeatherApp/models/weather_model.dart';
import 'package:http/http.dart' as http;
import'dart:convert';

class WeatherServices {

  final String apiKey='c77393f5969ff0b7748a871a44131dcc';


  Future<WeatherModel> getWeather(String city) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey'
    );
    final response = await http.get(url);

    if (response.statusCode == 200){
      return WeatherModel.fromJson(json.decode(response.body));
    }
    else{
      throw Exception('Failed to load weather data');
    }
  }
}