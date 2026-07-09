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
      floatingActionButton: FloatingActionButton(
        onPressed: () => controller.onPressedButtonTambah(),
        child: Icon(Icons.add),
      ),
    );
  }
}


