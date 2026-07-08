import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/subject/bindings/subject_binding.dart';
import '../modules/subject/views/subject_view.dart';
import '../modules/subject_add/bindings/subject_add_binding.dart';
import '../modules/subject_add/views/subject_add_view.dart';
import '../modules/subject_edit/bindings/subject_edit_binding.dart';
import '../modules/subject_edit/views/subject_edit_view.dart';
import '../modules/task/bindings/task_binding.dart';
import '../modules/task/views/task_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.SUBJECT,
      page: () => const SubjectView(),
      binding: SubjectBinding(),
    ),
    GetPage(
      name: _Paths.SUBJECT_ADD,
      page: () => const SubjectAddView(),
      binding: SubjectAddBinding(),
    ),
    GetPage(
      name: _Paths.SUBJECT_EDIT,
      page: () => const SubjectEditView(),
      binding: SubjectEditBinding(),
    ),
    GetPage(
      name: _Paths.TASK,
      page: () => const TaskView(),
      binding: TaskBinding(),
    ),
  ];
}
