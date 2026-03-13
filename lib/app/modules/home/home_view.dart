import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weather_app/app/modules/home/widgets/appbar_widget.dart';
import 'home_controller.dart';
import 'widgets/search_bar_widget.dart';
import 'widgets/weather_card_widget.dart';
import 'widgets/error_widget.dart';
import 'widgets/empty_widget.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {

    /// Get.find() grabs the controller already injected by HomeBinding
    final HomeController controller = Get.find<HomeController>();

    return Scaffold(
      appBar: WeatherAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            const SearchBarWidget(),

            const SizedBox(height: 30),

            /// Obx watches observables and rebuilds only this section when isLoading, errorMessage or weather changes
            Obx(() {
              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              if (controller.errorMessage.value.isNotEmpty) {
                return WeatherErrorWidget(
                  message: controller.errorMessage.value,
                );
              }

              if (controller.weather.value == null) {
                return const EmptyWidget();
              }

              /// weather stored in local variable to safely avoid null check operator on observable
              final weather = controller.weather.value!;
              return WeatherCardWidget(weather: weather);
            }),
          ],
        ),
      ),
    );
  }
}