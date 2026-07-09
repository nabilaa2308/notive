import 'package:get/get.dart';
import 'package:notive/app/modules/home/controllers/home_controller.dart';
import 'package:notive/app/modules/main/controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.put(MainController(), permanent: true);
  }
}
