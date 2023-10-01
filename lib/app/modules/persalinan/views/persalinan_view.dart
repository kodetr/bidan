import 'package:bidan/app/modules/persalinan/controllers/persalinan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_persalinan.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PersalinanView extends GetView<PersalinanController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT PERSALINAN'),
        leading: IconButton(
          onPressed: () {
            Get.toNamed(Routes.PASIENLIST);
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
                      title: 'ID Pasien',
                      controller: controller.idPasienController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefPersalinan.saveIDPasien(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nama Ibu',
                      controller: controller.namaIbuController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefPersalinan.saveNamaIbu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tekanan Darah (Sis)',
                      controller: controller.tekananDarahSisController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveTekananDarahSis(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tekanan Darah (Dias)',
                      controller: controller.tekananDarahDiasController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveTekananDarahDias(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Suhu (Celcius)',
                      controller: controller.suhuController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveSuhu(double.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nadi (x/menit)',
                      controller: controller.nadiController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveNadi(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Respiratory Rate (x/menit)',
                      controller: controller.respiratoryRateController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveRespiratoryRate(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Usia Kehamilan',
                      controller: controller.usiaKehamilanController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveUsiaKehamilan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Usia Kehamilan Menurut HPHT',
                      controller: controller.usiaKehamilanMenurutHPHTController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveUsiaKehamilanMenurutHPHT(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tinggi Fundus Uteri (cm)',
                      controller: controller.tinggiFundusUteriController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveTinggiFundusUteri(
                              int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Detak Jantung (x/menit)',
                      controller: controller.detakJantungController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveDetakJantung(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Presentasi',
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
                          () => controller.presentasi.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.presentasi.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Kepala',
                          'Bokong',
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
                          controller.presentasi.value = value.toString();
                          PrefPersalinan.savePresentasi(value.toString());
                        },
                      )),
                    ),
                    Obx(
                      () => controller.presentasi.value == 'Lainnya'
                          ? CustomFormField(
                              title: '',
                              controller: controller.presentasiController,
                            )
                          : Container(),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Keadaan Bayi',
                      controller: controller.keadaanBayiController,
                      onChanged: (value) async {
                        PrefPersalinan.saveKeadaanBayi(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Keadaan Ibu',
                      controller: controller.keadaanIbuController,
                      onChanged: (value) async {
                        PrefPersalinan.saveKeadaanIbu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Pilih Penolong Persalinan',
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
                          () => controller.pilihPenolongPersalinan.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.pilihPenolongPersalinan.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Keluarga',
                          'Dukun',
                          'Bidan',
                          'Dokter Umum',
                          'Spog',
                          'Lainnya',
                          'Tidak Ada',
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
                          controller.pilihPenolongPersalinan.value =
                              value.toString();
                          PrefPersalinan.savePilihPenolongPersalinan(
                              value.toString());
                        },
                      )),
                    ),
                    Obx(
                      () =>
                          controller.pilihPenolongPersalinan.value == 'Lainnya'
                              ? CustomFormField(
                                  title: '',
                                  controller: controller
                                      .pilihPenolongPersalinanController,
                                )
                              : Container(),
                    ),
                    Obx(
                      () => controller.pilihPenolongPersalinan.value !=
                              'Tidak Ada'
                          ? const SizedBox(
                              height: 16,
                            )
                          : Container(),
                    ),
                    Obx(
                      () => controller.pilihPenolongPersalinan.value !=
                              'Tidak Ada'
                          ? CustomFormField(
                              title: 'Nama Penolong Persalinan',
                              controller:
                                  controller.namaPenolongPersalinanController,
                              onChanged: (value) async {
                                PrefPersalinan.saveNamaPenolongPersalinan(
                                    value);
                              },
                            )
                          : Container(),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tanggal Persalinan',
                      controller: controller.tanggalPersalinanController,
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
                          controller.tanggalPersalinanController.text =
                              formatDate1;
                          PrefPersalinan.saveTanggalPersalinan(formatDate1);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Jam Persalinan',
                      readOnly: true,
                      controller: controller.jamPersalinanController,
                      onTap: () async {
                        TimeOfDay selectedTime = TimeOfDay.now();
                        TimeOfDay? picked = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                        );
                        if (picked != null && picked != selectedTime) {
                          selectedTime = picked;
                          controller.jamPersalinanController.text =
                              selectedTime.format(context).toString();
                          PrefPersalinan.saveJamPersalinan(
                              selectedTime.format(context).toString());
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Pemeriksaan Persalinan Ibu',
                      controller: controller.pemeriksaanPersalinanIbuController,
                      onChanged: (value) async {
                        PrefPersalinan.savePemeriksaanPersalinanIbu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Manajemen Aktif Kala 3',
                      controller: controller.manajemenAktifKala3Controller,
                      onChanged: (value) async {
                        PrefPersalinan.saveManajemenAktifKala3(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'IMD',
                      controller: controller.iMDController,
                      onChanged: (value) async {
                        PrefPersalinan.saveIMD(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Komplikasi 1',
                      controller: controller.komplikasi1Controller,
                      onChanged: (value) async {
                        PrefPersalinan.saveKomplikasi1(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Komplikasi 2',
                      controller: controller.komplikasi2Controller,
                      onChanged: (value) async {
                        PrefPersalinan.saveKomplikasi2(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Identitas Bayi',
                      controller: controller.identitasBayiController,
                      onChanged: (value) async {
                        PrefPersalinan.saveIdentitasBayi(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'BB Saat Lahir (Gram)',
                      controller: controller.bBSaatLahirController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.saveBBSaatLahir(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'PB Saat Lahir',
                      controller: controller.pBSaatLahirController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefPersalinan.savePBSaatLahir(int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Komplikasi Persalinan',
                      controller: controller.komplikasiPersalinanController,
                      onChanged: (value) async {
                        PrefPersalinan.saveKomplikasiPersalinan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nifas',
                      controller: controller.nifasController,
                      onChanged: (value) async {
                        PrefPersalinan.saveNifas(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Kesimpulan',
                      controller: controller.kesimpulanController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefPersalinan.saveKesimpulan(value);
                      },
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
