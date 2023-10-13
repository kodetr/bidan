import 'package:bidan/app/modules/pasien/controllers/pasien_controller.dart';
import 'package:bidan/app/shared/pref_formulir_pemantauan.dart';
import 'package:bidan/app/shared/pref_kehamilan.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:bidan/app/modules/pasien/controllers/pasien_list_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:bidan/app/widgets/pasien_service_item.dart';
import 'package:bidan/app/widgets/result_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasienListView extends GetView<PasienListController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PASIEN'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.toNamed(Routes.PASIEN);
        },
        backgroundColor: purpleColor,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(
          vertical: 8.0,
          horizontal: 24,
        ),
        children: [
          const SizedBox(
            height: 30,
          ),
          Text(
            'Search',
            style: blackTextStyle.copyWith(
              fontSize: 16,
              fontWeight: semiBold,
            ),
          ),
          const SizedBox(
            height: 14,
          ),
          CustomFormField(
            controller: controller.searchControl,
            title: 'Cari Nama / No Ponsel ...',
            isShowTitle: false,
            onChanged: (value) async {
              controller.searchItems(controller.searchControl.text);
            },
          ),
          buildResult(),
          const SizedBox(
            height: 274,
          ),
        ],
      ),
    );
  }

  Widget buildResult() {
    return Container(
      margin: const EdgeInsets.only(
        top: 40,
      ),
      child: FutureBuilder(
          future: controller.searchItems(''),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Pasien',
                  style: blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: semiBold,
                  ),
                ),
                const SizedBox(
                  height: 14,
                ),
                Obx(
                  () => (controller.searchResults.isEmpty)
                      ? const Center(
                          child: Text("Tidak ada data"),
                        )
                      : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            mainAxisSpacing: 17,
                            crossAxisSpacing: 17,
                            crossAxisCount: 2,
                          ),
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          itemCount: controller.searchResults.length,
                          itemBuilder: (context, index) {
                            Pasien pasien = controller.searchResults[index];
                            return ResultItemFormPemantauan(
                              widgetImage: pasien.image != null
                                  ? MemoryImage(pasien.image!)
                                  : const AssetImage('assets/profile.png')
                                      as ImageProvider,
                              name: '${pasien.namaIbu}',
                              phone: '${pasien.noHPNoWa}',
                              onTap: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return dialogOption(
                                      context,
                                      pasien,
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          }),
    );
  }

  dialogOption(BuildContext context, Pasien pasien) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        padding: const EdgeInsets.all(30),
        height: 230,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Pilihan',
                  style: blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: semiBold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    controller.updateImage(pasien.nomorRekamMedis!);
                  },
                  icon: const Icon(Icons.image, size: 20),
                ),
                IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.PASIEN, arguments: pasien);
                  },
                  icon: const Icon(Icons.edit, size: 20),
                ),
                IconButton(
                  onPressed: () {
                    showAlertDialog(context, pasien.nomorRekamMedis!);
                  },
                  icon: const Icon(Icons.delete, size: 20),
                ),
              ],
            ),
            const SizedBox(
              height: 13,
            ),
            Wrap(
              spacing: 20,
              runSpacing: 25,
              children: [
                PasienServiceItem(
                  iconUrl: 'assets/ic_reward.png',
                  title: 'Kehamilan',
                  onTap: () async {
                    Get.toNamed(Routes.KEHAMILANLIST);
                    await PrefPasien.saveIDPasien(pasien.nomorRekamMedis!);
                  },
                ),
                PasienServiceItem(
                  iconUrl: 'assets/ic_reward.png',
                  title: 'Pemantauan',
                  onTap: () async {
                    Get.toNamed(Routes.PEMANTAUANLIST);
                    await PrefPasien.saveIDPasien(pasien.nomorRekamMedis!);
                  },
                ),
                PasienServiceItem(
                  iconUrl: 'assets/ic_reward.png',
                  title: 'Persalinan',
                  onTap: () async {
                    CustomSnackBar.showToast(
                        context, "Masih dalam pengembangan");

                    // Get.toNamed(Routes.PERSALINAN);
                    // await PrefPasien.saveIDPasien(pasien.nomorRekamMedis!);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  showAlertDialog(BuildContext context, int idPasien) {
    Widget cancelButton = TextButton(
      child: const Text("Batal"),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text("Iya"),
      onPressed: () {
        controller.delete(idPasien);
        controller.deleteKehamilanIDpasien(idPasien);
        Navigator.pop(context);
      },
    );

    AlertDialog alert = AlertDialog(
      title: const Text("Pilihan"),
      content: const Text("Yakin ingin hapus?"),
      actions: [
        cancelButton,
        continueButton,
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
