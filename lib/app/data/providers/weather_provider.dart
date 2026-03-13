import 'package:dio/dio.dart';

import '../models/weather_model.dart';

class WeatherProvider {
  final Dio _dio = Dio(
    BaseOptions(

      /// All requests start with this URL automatically
      baseUrl: 'https://api.openweathermap.org/data/2.5/',

      /// Give up to 10 seconds to connect to API
      connectTimeout: const Duration(seconds: 10),

      /// Give up to 10 seconds to receive data from API
      receiveTimeout: const Duration(seconds: 10),

      queryParameters: {

        /// appid added to every request automatically so no repetition is needed
        'appid': '1c3d03f9daf8b65aab32216cad0680e6',

        /// metric = celsius | imperial = fahrenheit
        'units': 'metric',
      },
    ),
  );

  Future<WeatherModel> getWeather(String cityName) async {
    try {
      final Response response = await _dio.get(
        'weather',

        /// final URL = baseURL + weather + queryParameters

        queryParameters: {'q': cityName},
      );

      /// Convert raw JSON response to clean WeatherModel object
      return WeatherModel.fromJson(response.data);
    } on DioException catch (e) {

      /// DioException catches all network related errors
      if (e.response?.statusCode == 404) {
        throw Exception('City not found! Check the spelling and try again.');
      } else if (e.response?.statusCode == 401) {
        throw Exception('Invalid API Key! ');
      } else {
        throw Exception('Something went wrong: ${e.message}');
      }
    }
  }
}
