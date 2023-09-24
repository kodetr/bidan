import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/shared/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemantauanView extends GetView<PemantauanController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT PEMANTAUAN'),
        leading: IconButton(
          onPressed: () {
            // Get.toNamed(Routes.KEHAMILANLIST);
          },
          icon: Icon(
            Icons.arrow_back,
            color: blackColor,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              const SizedBox(
                height: 20,
              ),
              Container(
                padding: const EdgeInsets.all(22),
                margin: const EdgeInsets.only(bottom: 30),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: whiteColor,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // CustomFormField(
                    //   title: 'Hari Perkiraan Lahir (HPL)',
                    //   controller: controller.hariPerkiraanLahirController,
                    //   readOnly: true,
                    // ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
