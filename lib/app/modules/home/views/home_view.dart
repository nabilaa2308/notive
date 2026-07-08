import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:notive/app/modules/subject/controllers/subject_controller.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notive'),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),

      body: Obx(() {
          if (controller.subjectController.ListSubject.isEmpty) {
            return emptyState();
          } else {
            return dashboardState();
          }
        }),
        bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.grey[200],
          border: Border(top: BorderSide(color: Colors.grey)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            navButton(
              icon: Icons.home,
              label: "Home",
              onPressed: () {},
            ),
            navButton(
              icon: Icons.folder, 
              label: "Subjects", 
              onPressed: () => controller.subject()),
            navButton(
              icon: Icons.calendar_today,
              label: "Calendar",
              onPressed: () => controller.home(),
            ),
            navButton(
              icon: Icons.person,
              label: "Profile",
              onPressed: () => controller.subject(),
            ),
          ],
        ),
      ),
      floatingActionButton: Obx(() {
        if (controller.subjectController.ListSubject.isEmpty) {
          return SizedBox();
        } else {
          return FloatingActionButton(
            onPressed: () => Get.toNamed('/subject-add'),
            child: const Icon(Icons.add),
          );
        }
      }),
    );
  }
}

Widget emptyState() {
  return Center(
    child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assets/empty.png", height: 200),

          const SizedBox(height: 20),

          const Text(
            "No subjects yet",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          const Text(
            "Create your first subject to start managing tasks",
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () => Get.toNamed('/subject-add'),
            child: const Text("+ Create Subject"),
          ),
        ],
      ),
    ),
  );
}

Widget dashboardState() {
  return SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🔹 Weekly Brief
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            "Weekly Brief",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            infoCard("3", "Assignments due"),
            infoCard("2", "Upcoming exams"),
          ],
        ),

        // 🔹 Course Library
        Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            "Course Library",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),

        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemCount: Get.find<SubjectController>().ListSubject.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 1.2,
          ),
          itemBuilder: (context, index) {
            var data = Get.find<SubjectController>().ListSubject[index];

            return Card(
              margin: const EdgeInsets.all(10),
              child: Center(
                child: Text(data["nama"]),
              ),
            );
          },
        ),
      ],
    ),
  );
}

Widget infoCard(String angka, String label) {
  return Container(
    padding: const EdgeInsets.all(16),
    width: 150,
    decoration: BoxDecoration(
      color: Colors.grey[200],
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      children: [
        Text(angka, style: TextStyle(fontSize: 20)),
        Text(label),
      ],
    ),
  );
}

Widget navButton({
  required IconData icon,
  required String label,
  required VoidCallback onPressed,
}) {
  return Expanded(
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 20),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    ),
  );
}
