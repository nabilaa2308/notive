import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SubjectEditController extends GetxController {
  TextEditingController txtNama = TextEditingController();

  @override
  void onReady() {
    var argument = Get.arguments;
    txtNama.text = argument["nama"];
  }

  void onPressedButtonUpdate(){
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
      Get.back(result: {"nama":nama});
    }
  }
}
