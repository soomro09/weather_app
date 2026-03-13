class WeatherModel {
  final String cityName;
  final double temperature;
  final int humidity;
  final String description;
  final double windSpeed;

  WeatherModel({
    required this.cityName,
    required this.temperature,
    required this.humidity,
    required this.description,
    required this.windSpeed,
  });

  /// factory constructor maps raw API JSON to clean Dart object
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'], /// Lahore
      temperature: json['main']['temp'].toDouble(), /// 24.5
      humidity: json['main']['humidity'],  /// 50
      description: json['weather'][0]['description'], /// sunny, [0] because weather is list
      windSpeed: json['wind']['speed'].toDouble(), /// 2.5
    );
  }
}
