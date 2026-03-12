import 'package:dio/dio.dart';

import '../models/weather_model.dart';

class WeatherProvider {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.openweathermap.org/data/2.5/',

      connectTimeout: const Duration(seconds: 10),

      receiveTimeout: const Duration(seconds: 10),

      queryParameters: {
        'appid': '1c3d03f9daf8b65aab32216cad0680e6',

        'units': 'metric',
      },
    ),
  );

  Future<WeatherModel> getWeather(String cityName) async {
    try {
      final Response response = await _dio.get(
        'weather',
        queryParameters: {'q': cityName},
      );

      return WeatherModel.fromJson(response.data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        throw Exception('City not found! Check the spelling and try again.');
      } else if (e.response?.statusCode == 401) {
        throw Exception('Invalid APY Key! ');
      } else {
        throw Exception('Something went wrong: ${e.message}');
      }
    }
  }
}
