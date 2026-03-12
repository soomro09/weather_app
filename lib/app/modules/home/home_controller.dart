import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../data/models/weather_model.dart';
import '../../data/providers/weather_provider.dart';

class HomeController extends GetxController {
  final WeatherProvider _weatherProvider = WeatherProvider();

  final searchController = TextEditingController();

  var isLoading = false.obs;

  var errorMessage = ''.obs;

  var weather = Rxn<WeatherModel>();

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  Future<void> fetchWeather() async {
    final city = searchController.text.trim();

    if (city.isEmpty) {
      Get.snackbar('Oops!', 'Enter a city name');
      return;
    }

    isLoading.value = true;
    errorMessage.value = '';

    weather.value = null;

    try {
      final result = await _weatherProvider.getWeather(city);
      weather.value = result;
    } catch (e) {
      errorMessage.value = e.toString().replaceAll('Exception :', '');
    } finally {
      isLoading.value = false;
    }
  }
}
