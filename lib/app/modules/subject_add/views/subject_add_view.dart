import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/subject_add_controller.dart';

class SubjectAddView extends GetView<SubjectAddController> {
  const SubjectAddView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SubjectAddView'),
        centerTitle: true,
      ),
      body: Center(
        child: Container(
          margin: EdgeInsets.all(10),
          child: Column(
            children: [TextField(
              controller: controller.txtNama,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                ),
                  filled: true,
                  hintStyle: TextStyle(color: Colors.grey),
                  hintText: "Masukkan Nama",
                  fillColor: Colors.white
              ),
            ),
              ElevatedButton(
                onPressed: () => controller.OnPressedButtonSimpan(), 
                child: Text("Simpan"))
            ],
          ),
        ),
      ),
    );
  }
}
