import 'package:bidan/app/data/models/kehamilan.dart';
import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_list_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/result_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemantauanListView extends GetView<PemantauanListController> {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.PASIENLIST);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('FORM PEMANTAUAN'),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed(Routes.PEMANTAUAN);
          },
          backgroundColor: purpleColor,
          child: const Icon(Icons.add),
        ),
        body: buildResult(),
      ),
    );
  }

  Widget buildResult() {
    return FutureBuilder(
        future: controller.getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
              // margin:
              //     const EdgeInsets.only(left: 25, right: 25, bottom: 10, top: 10),
              // child: Obx(
              //   () => (controller.all.isEmpty)
              //       ? const Center(
              //           child: Text("Tidak ada data"),
              //         )
              //       : ListView.builder(
              //           scrollDirection: Axis.vertical,
              //           shrinkWrap: true,
              //           itemCount: controller.all.length,
              //           itemBuilder: (context, index) {
              //             Kehamilan k = controller.all[index];
              //             return ResultKehamilan(
              //               hariPertamaHaidTerakhir: k.hariPertamaHaidTerakhir,
              //               hariPerkiraanLahir: k.hariPerkiraanLahir,
              //               riwayatKomplikasiKehamilandanPersalinanSebelumnya: k
              //                   .riwayatKomplikasiKehamilandanPersalinanSebelumnya,
              //               riwayatPenyakit: k.riwayatPenyakit,
              //               riwayatPenyakitKeluarga: k.riwayatPenyakitKeluarga,
              //               riwayatPerilakuBerisiko: k.riwayatPerilakuBerisiko,
              //               bbSebelumHamil: k.bbSebelumHamil,
              //               TB: k.tB,
              //               IMT: k.iMT,
              //               Kehamilan: k.kehamilan,
              //               persalinan: k.persalinan,
              //               keguguran: k.keguguran,
              //               anakHidup: k.anakHidup,
              //               onTap: () {
              //                 showOptionDialog(context);
              //               },
              //             );
              //           },
              //         ),
              // ),
              );
        });
  }

  showOptionDialog(BuildContext context) {
    Widget optionOne = SimpleDialogOption(
      child: const Text('Ubah'),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget optionTwo = SimpleDialogOption(
      child: const Text('Hapus'),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );

    SimpleDialog dialog = SimpleDialog(
      title: const Text('Pilihan'),
      children: <Widget>[
        optionOne,
        optionTwo,
      ],
    );

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return dialog;
      },
    );
  }
}
