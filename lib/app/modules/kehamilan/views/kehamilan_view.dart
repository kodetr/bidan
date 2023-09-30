import 'package:bidan/app/modules/kehamilan/controllers/kehamilan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_kehamilan.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class KehamilanView extends GetView<KehamilanController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT KEHAMILAN'),
        leading: IconButton(
          onPressed: () {
            Get.toNamed(Routes.KEHAMILANLIST);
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
                    CustomFormField(
                      title: 'Hari Pertama Haid Terakhir (HPHT)',
                      controller: controller.hariPertamaHaidTerakhirController,
                      readOnly: true,
                      onTap: () async {
                        DateTime? pickerDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2000),
                          lastDate: DateTime(2101),
                        );

                        if (pickerDate != null) {
                          String formatDate1 =
                              DateFormat('dd MMMM yyyy').format(pickerDate);

                          controller.hariPertamaHaidTerakhirController.text =
                              formatDate1;

                          String formatDate2 =
                              DateFormat('yyyy-MM-dd').format(pickerDate);
                          DateTime lmpDate = DateTime.parse(formatDate2);
                          DateTime edd = lmpDate.add(const Duration(days: 280));
                          String formattedEDD =
                              "${edd.year}-${edd.month.toString().padLeft(2, '0')}-${edd.day.toString().padLeft(2, '0')}";

                          DateTime date = DateTime.parse(formattedEDD);
                          String formatDate3 =
                              DateFormat('dd MMMM yyyy').format(date);

                          controller.hariPerkiraanLahirController.text =
                              formatDate3;

                          PrefKehamilan.saveHariPertamaHaidTerakhir(
                              formatDate1);
                          PrefKehamilan.saveHariPerkiraanLahir(formatDate3);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Hari Perkiraan Lahir (HPL)',
                      controller: controller.hariPerkiraanLahirController,
                      readOnly: true,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Riwayat komplikasi kehamilan dan persalinan sebelumnya',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15),
                          ),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                        hint: Obx(
                          () => controller
                                      .riwayatKomplikasiKehamilandanPersalinanSebelumnya
                                      .value ==
                                  ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller
                                      .riwayatKomplikasiKehamilandanPersalinanSebelumnya
                                      .value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'HAP',
                          'HPP',
                          'HDK',
                          'Preeklampsia',
                          'Eklampsia',
                          'Infeksi',
                          'DM',
                          'Gagal Jantung',
                        ].map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(
                              value,
                              style:
                                  blackTextStyle.copyWith(fontWeight: medium),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) async {
                          controller
                              .riwayatKomplikasiKehamilandanPersalinanSebelumnya
                              .value = value.toString();
                          PrefKehamilan
                              .saveRiwayatKomplikasiKehamilandanPersalinanSebelumnya(
                                  controller
                                      .riwayatKomplikasiKehamilandanPersalinanSebelumnya
                                      .value);
                        },
                      )),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Riwayat Penyakit',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15),
                          ),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                        hint: Obx(
                          () => controller.riwayatPenyakit == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.riwayatPenyakit.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Tidak ada',
                          'Hipertensi',
                          'Jantung',
                          'Tyroid',
                          'Alergi',
                          'Autoimun',
                          'Diabetes',
                          'Asma',
                          'TB',
                          'Jiwa',
                          'Sifilis',
                          'Hepatitis B',
                          'HIV',
                          'IMS',
                          'Lainnya',
                        ].map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(
                              value,
                              style:
                                  blackTextStyle.copyWith(fontWeight: medium),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) async {
                          controller.riwayatPenyakit.value = value.toString();
                          PrefKehamilan.saveRiwayatPenyakit(
                              controller.riwayatPenyakit.value);
                        },
                      )),
                    ),
                    Obx(() => controller.riwayatPenyakit.value == 'Lainnya'
                        ? CustomFormField(
                            title: '',
                            controller: controller.riwayatPenyakitController,
                          )
                        : Container()),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Riwayat Penyakit Keluarga',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15),
                          ),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                        hint: Obx(
                          () => controller.riwayatPenyakitKeluarga == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.riwayatPenyakitKeluarga.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Tidak ada',
                          'Hipertensi',
                          'Jantung',
                          'Tyroid',
                          'Alergi',
                          'Autoimun',
                          'Diabetes',
                          'Asma',
                          'TB',
                          'Jiwa',
                          'Sifilis',
                          'Hepatitis',
                          'Hepatitis B',
                          'HIV',
                          'IMS',
                          'Lainnya',
                        ].map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(
                              value,
                              style:
                                  blackTextStyle.copyWith(fontWeight: medium),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) async {
                          controller.riwayatPenyakitKeluarga.value =
                              value.toString();
                          PrefKehamilan.saveRiwayatPenyakitKeluarga(
                              controller.riwayatPenyakitKeluarga.value);
                        },
                      )),
                    ),
                    Obx(() =>
                        controller.riwayatPenyakitKeluarga.value == 'Lainnya'
                            ? CustomFormField(
                                title: '',
                                controller: controller
                                    .riwayatPenyakitKeluargaController,
                              )
                            : Container()),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Riwayat Perilaku Beresiko',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15),
                          ),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                          child: DropdownButton(
                        hint: Obx(
                          () => controller.riwayatPrilakuBeresiko.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.riwayatPrilakuBeresiko.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Tidak ada',
                          'Merokok',
                          'Alkohol',
                          'Pola Makan Berisiko',
                          'Penyelahgunaan Narkoba',
                          'Aktivitas Fisik Kurang',
                          'Perokok Pasif',
                          'Lainnya',
                        ].map((value) {
                          return DropdownMenuItem(
                            value: value,
                            child: Text(
                              value,
                              style:
                                  blackTextStyle.copyWith(fontWeight: medium),
                            ),
                          );
                        }).toList(),
                        onChanged: (value) async {
                          controller.riwayatPrilakuBeresiko.value =
                              value.toString();
                          PrefKehamilan.saveRiwayatPerilakuBerisiko(
                              controller.riwayatPrilakuBeresiko.value);
                        },
                      )),
                    ),
                    Obx(() =>
                        controller.riwayatPrilakuBeresiko.value == 'Lainnya'
                            ? CustomFormField(
                                title: '',
                                controller:
                                    controller.riwayatPrilakuBeresikoController,
                              )
                            : Container()),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'BB Sebelum Hamil (kg)',
                      controller: controller.bbSebelumHamilController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != "") {
                          int bb = int.parse(value);
                          double tb =
                              double.parse(controller.tBController.text);
                          double imt = bb / ((tb / 100) * (tb / 100));
                          controller.iMTController.text =
                              imt.ceilToDouble().toString();

                          PrefKehamilan.saveBBSebelumHamil(int.parse(value));
                          PrefKehamilan.saveIMT(imt.ceilToDouble());
                        } else {
                          controller.iMTController.text = "0";
                          PrefKehamilan.saveIMT(0);
                          PrefKehamilan.saveBBSebelumHamil(0);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'TB (cm)',
                      controller: controller.tBController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != "") {
                          int bb = int.parse(
                              controller.bbSebelumHamilController.text);
                          double tb = double.parse(value);
                          double imt = bb / ((tb / 100) * (tb / 100));
                          controller.iMTController.text =
                              imt.ceilToDouble().toString();

                          PrefKehamilan.saveTB(double.parse(value));
                          PrefKehamilan.saveIMT(imt.ceilToDouble());
                        } else {
                          controller.iMTController.text = "0";
                          PrefKehamilan.saveIMT(0);
                          PrefKehamilan.saveTB(0);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'IMT',
                      controller: controller.iMTController,
                      inputType: TextInputType.number,
                      readOnly: true,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Kehamilan (G)',
                      inputType: TextInputType.number,
                      controller: controller.kehamilanController,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Persalinan (P)',
                      inputType: TextInputType.number,
                      controller: controller.persalinanController,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Keguguran (A)',
                      inputType: TextInputType.number,
                      controller: controller.keguguranController,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Anak Hidup (H)',
                      inputType: TextInputType.number,
                      controller: controller.anakHidupController,
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Obx(
                      () => CustomFillButton(
                        title: controller.isLoading.isFalse
                            ? "Simpan"
                            : "Tunggu...",
                        onPressed: () async {
                          if (controller.isLoading.isFalse) {
                            controller.add(context);
                          }
                        },
                      ),
                    ),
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
