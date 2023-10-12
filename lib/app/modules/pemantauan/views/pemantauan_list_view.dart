import 'package:bidan/app/data/models/formulir_pemantauan.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_list_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/forms.dart';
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
            // Get.toNamed(Routes.PEMANTAUAN);
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) {
                return dialogOption(
                  context,
                );
              },
            );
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
            margin:
                const EdgeInsets.only(bottom: 10, top: 10, left: 10, right: 10),
            child: Obx(
              () => (controller.all.isEmpty)
                  ? const Center(
                      child: Text("Tidak ada data"),
                    )
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3),
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: controller.all.length,
                      itemBuilder: (context, index) {
                        FormulirPemantauan f = controller.all[index];
                        return ResultListPemantauan(
                          kunjungan: f.kunjungan,
                          onTap: () {
                            showOptionDialog(context, f.idPemantauan);
                          },
                        );
                      },
                    ),
            ),
          );
        });
  }

  showOptionDialog(BuildContext context, int? idPemantauan) {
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
        controller.delete(idPemantauan!);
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

  dialogOption(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        padding: const EdgeInsets.all(30),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Data Pasien',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomFormField(
                // controller: controller.searchControl,
                title: 'Cari Nama / No Ponsel ...',
                isShowTitle: false,
                onChanged: (value) async {
                  controller.pasienListC
                      .searchItems(controller.pasienListC.searchControl.text);
                },
              ),
              const SizedBox(
                height: 20,
              ),
              Obx(
                () => (controller.pasienListC.searchResults.isEmpty)
                    ? const Center(
                        child: Text("Tidak ada data"),
                      )
                    : GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          mainAxisSpacing: 17,
                          crossAxisSpacing: 17,
                          crossAxisCount: 2,
                          childAspectRatio: 1 / 1.2,
                        ),
                        scrollDirection: Axis.vertical,
                        shrinkWrap: true,
                        itemCount: controller.pasienListC.searchResults.length,
                        itemBuilder: (context, index) {
                          Pasien pasien =
                              controller.pasienListC.searchResults[index];
                          return ResultItemFormPemantauan(
                            widgetImage: pasien.image != null
                                ? MemoryImage(pasien.image!)
                                : const AssetImage('assets/profile.png')
                                    as ImageProvider,
                            name: '${pasien.namaIbu}',
                            phone: '${pasien.noHPNoWa}',
                            onTap: () {},
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
