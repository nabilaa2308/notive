import 'package:get/get.dart';
import 'package:notive/app/modules/main/controllers/main_controller.dart';
import 'package:notive/app/modules/subject/controllers/subject_controller.dart';

class HomeController extends GetxController {

  void home() {
    Get.find<MainController>().switchToHome();
  }

  void subject() {
    Get.find<MainController>().switchToSubject();
  }

  void calendar() {
    Get.find<MainController>().switchToCalendar();
  }

  void profile() {
    Get.find<MainController>().switchToProfile();
  }

  final SubjectController subjectController = Get.find();
}
