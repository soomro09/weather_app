import 'package:get/get.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {

    /// lazyPut creates HomeController only when first needed saves memory
    Get.lazyPut(() => HomeController());
  }
}
