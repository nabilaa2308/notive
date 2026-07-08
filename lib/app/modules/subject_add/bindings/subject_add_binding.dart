import 'package:get/get.dart';

import '../controllers/subject_add_controller.dart';

class SubjectAddBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SubjectAddController>(
      () => SubjectAddController(),
    );
  }
}
