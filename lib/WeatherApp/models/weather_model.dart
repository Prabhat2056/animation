class WeatherModel {

  final String city;
  final double temperature;
  //final String condition;
  final String description;
  final int humidity;
  final double windSpeed;
  final int sunrise;
  final int sunset;
  //final String iconUrl;

  WeatherModel({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
    required this.sunrise,
    required this.sunset,
    //required this.condition,
    //required this.iconUrl,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json['name'],
      description: json['weather'][0]['description'],
      humidity: json['main']['humidity'],
      sunrise: json['sys']['sunrise'],
      sunset: json['sys']['sunset'],
      temperature: json['main']['temp'] - 273.15, // Convert from Kelvin to Celsius
      windSpeed: json['wind']['speed'],
      //condition: json['weather'][0]['description'],
      //iconUrl: 'http://openweathermap.org/img/wn/${json['weather'][0]['icon']}@2x.png',
    );
  }
}