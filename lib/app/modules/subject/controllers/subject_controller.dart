import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:get/get.dart';
import 'package:notive/app/routes/app_pages.dart';

class SubjectController extends GetxController {
  
  void home(){
    Get.offNamed(Routes.HOME);
  }
  void subject(){
    Get.offNamed(Routes.SUBJECT);
  }

  List ListSubject = [].obs;

  void onPressedButtonTambah() async {
    var DataSubject = await Get.toNamed(Routes.SUBJECT_ADD);
    if (DataSubject != null) {
      ListSubject.add(DataSubject);
    }
  }

  void onPressedIconDelete(int index){
    AwesomeDialog(
      context: Get.context!,
      dialogType: DialogType.question,
      animType: AnimType.rightSlide,
      headerAnimationLoop: true,
      title: "Konfirmasi Hapus Data",
      desc:
          "Anda yakin menghapus data ini ?",
      btnOkOnPress: () {
        ListSubject.removeAt(index);
      },
      btnCancelOnPress: () {},
    ).show();
  }

  void onPressedIconEdit(index, item) async {
    var DataSubject = await Get.toNamed(Routes.SUBJECT_EDIT, arguments: item);
    if (DataSubject != null) {
      ListSubject[index] = (DataSubject);
    }
  }
}
