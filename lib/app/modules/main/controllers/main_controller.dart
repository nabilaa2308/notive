import 'package:get/get.dart';

class MainController extends GetxController {
  final RxInt selectedIndex = 0.obs;

  void switchToHome() {
    selectedIndex.value = 0;
  }

  void switchToSubject() {
    selectedIndex.value = 1;
  }

  void switchToCalendar() {
    selectedIndex.value = 2;
  }

  void switchToProfile() {
    selectedIndex.value = 3;
  }
}
