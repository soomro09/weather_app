import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/models/weather_model.dart';
import '../../data/providers/weather_provider.dart';

class HomeController extends GetxController {
  final WeatherProvider _weatherProvider = WeatherProvider();

  final searchController = TextEditingController();

  var isLoading = false.obs;

  var errorMessage = ''.obs;

  /// Rxn allows null values means no weather data exists before first search
  var weather = Rxn<WeatherModel>();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    /// Dispose the controller to avoid memory leaks
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchWeather() async {

    /// .trim() prevent API call with accidental spaces
    final city = searchController.text.trim();

    if (city.isEmpty) {
      Get.snackbar('Oops!', 'Enter a city name');
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    weather.value = null;

    try {

      /// updating observable triggers Obx() to rebuild UI
      final result = await _weatherProvider.getWeather(city);
      weather.value = result;
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception :', '');
    } finally {

      /// finally ensures loading stops whether success or error
      isLoading.value = false;
    }
  }
}
