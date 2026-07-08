import 'package:get/get.dart';
import 'package:notive/app/modules/subject/controllers/subject_controller.dart';
import 'package:notive/app/routes/app_pages.dart';

class HomeController extends GetxController {
  
  void home(){
    Get.offNamed(Routes.HOME);
  }
  void subject(){
    Get.offNamed(Routes.SUBJECT);
  }

  final SubjectController subjectController = Get.find();


  // List ListSubject = [].obs;
}
