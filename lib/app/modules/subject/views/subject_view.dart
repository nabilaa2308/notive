import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/subject_controller.dart';

class SubjectView extends GetView<SubjectController> {
  const SubjectView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SubjectView'), 
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: Obx(
        () => ListView.builder(
          itemCount: controller.ListSubject.length,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              margin: EdgeInsets.all(10),
              child: ListTile(
                tileColor: Colors.blueAccent,
                title: Text("Nama : " + controller.ListSubject[index]["nama"]),
                // subtitle: Text("Nomor : "),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      onPressed: () {
                        controller.onPressedIconDelete(index);
                      },
                      icon: Icon(Icons.delete),
                    ),
                    IconButton(
                      onPressed: () {
                        controller.onPressedIconEdit(
                          index,
                          controller.ListSubject[index],
                        );
                      },
                      icon: Icon(Icons.edit),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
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
              onPressed: () => controller.home(),
            ),
            navButton(icon: Icons.folder, label: "Subjects", onPressed: () {}),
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

      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.onPressedButtonTambah(),
        child: Icon(Icons.add),
      ),
    );
  }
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
