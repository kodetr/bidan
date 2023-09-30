import 'package:bidan/app/modules/persalinan/controllers/persalinan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_persalinan.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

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
                      title: 'Tekanan DarahSis',
                      controller: controller.tekananDarahSisController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveTekananDarahSis(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tekanan Darah Dias',
                      controller: controller.tekananDarahDiasController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveTekananDarahDias(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Suhu',
                      controller: controller.suhuController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveSuhu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nadi',
                      controller: controller.nadiController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveNadi(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Respiratory Rate',
                      controller: controller.respiratoryRateController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveRespiratoryRate(value);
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
                      title: 'Tinggi Fundus Uteri',
                      controller: controller.tinggiFundusUteriController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveTinggiFundusUteri(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Detak Jantung',
                      controller: controller.detakJantungController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveDetakJantung(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // TODO menggunakan dropdown
                    CustomFormField(
                      title: 'Presentasi',
                      controller: controller.presentasiController,
                      onChanged: (value) async {
                        PrefPersalinan.savePresentasi(value);
                      },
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
                    CustomFormField(
                      title: 'Pilih Penolong Persalinan',
                      controller: controller.pilihPenolongPersalinanController,
                      onChanged: (value) async {
                        PrefPersalinan.savePilihPenolongPersalinan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nama Penolong Persalinan',
                      controller: controller.namaPenolongPersalinanController,
                      onChanged: (value) async {
                        PrefPersalinan.saveNamaPenolongPersalinan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tanggal Persalinan',
                      controller: controller.tanggalPersalinanController,
                      onChanged: (value) async {
                        PrefPersalinan.saveTanggalPersalinan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Jam Persalinan',
                      controller: controller.jamPersalinanController,
                      onChanged: (value) async {
                        PrefPersalinan.saveJamPersalinan(value);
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
                      title: 'Manajemen Aktif Kala3',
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
                      title: 'BB Saat Lahir',
                      controller: controller.bBSaatLahirController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPersalinan.saveBBSaatLahir(value);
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
                        PrefPersalinan.savePBSaatLahir(value);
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
