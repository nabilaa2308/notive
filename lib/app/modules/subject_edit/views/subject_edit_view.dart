import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/subject_edit_controller.dart';

class SubjectEditView extends GetView<SubjectEditController> {
  const SubjectEditView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SubjectEditView'),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(
                controller: controller.txtNama,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2)
                  ),
                ),
              ),
            ElevatedButton.icon(
              onPressed: ()=>controller.onPressedButtonUpdate(),
              icon: Icon(Icons.update), 
              label: Text("Update"))
            ],
          ),
        ),
      ),
    );
  }
}
