import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:notive/app/modules/subject/controllers/subject_controller.dart';

import 'app/routes/app_pages.dart';

void main() {
  Get.put(SubjectController(), permanent: true);
  runApp(
    GetMaterialApp(
      title: "Application",
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    ),
  );
}
