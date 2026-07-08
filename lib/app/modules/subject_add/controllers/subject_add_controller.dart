import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:notive/app/modules/subject/controllers/subject_controller.dart';

class SubjectAddController extends GetxController {
  
  TextEditingController txtNama = TextEditingController();

  final subjectController = Get.find<SubjectController>();

  void OnPressedButtonSimpan(){
    String nama = txtNama.text;
    if (nama == "") {
      AwesomeDialog(
        context: Get.context!,
        dialogType: DialogType.error,
        animType: AnimType.rightSlide,
        headerAnimationLoop: false,
        title: 'Error',
        desc:
            'Data Masih Kosong!',
        btnOkOnPress: () {},
        btnOkIcon: Icons.cancel,
        btnOkColor: Colors.red,
      ).show();
    } else {
      subjectController.ListSubject.add({"nama": nama});
      Get.back();
    }
  }
}
