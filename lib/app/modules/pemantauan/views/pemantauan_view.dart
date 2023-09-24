import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_formulir_pemantauan.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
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
                      title: 'ID Ibu',
                      controller: controller.idIbuController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveIDIbu(value);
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
                        PrefFormulirPemantauan.saveNamaIbu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'HPHT',
                      controller: controller.hPHTController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveHPHT(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'HPL',
                      controller: controller.hPLController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveHPL(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Usia Kehamilan',
                      controller: controller.usiaKehamilanController,
                      inputType: TextInputType.number,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveUsiaKehamilan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Trimester',
                      controller: controller.trimesterController,
                      inputType: TextInputType.number,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveTrimester(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // TODO: ganti pakai dropdown
                    CustomFormField(
                      title: 'Kunjungan',
                      controller: controller.kunjunganController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveKunjungan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tanggal ANC',
                      controller: controller.tanggalANCController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveTanggalANC(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // TODO: ganti pakai dropdown
                    CustomFormField(
                      title: 'Diperiksa Oleh',
                      controller: controller.diperiksaOlehController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDiperiksaOleh(value);
                      },
                    ),

                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nama Pemeriksa',
                      controller: controller.namaPemeriksaController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveNamaPemeriksa(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'BB Sekarang',
                      controller: controller.bBSekarangController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveBBSekarang(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Status Gizi',
                      controller: controller.statusGiziController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveStatusGizi(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    // TODO: ganti pakai dropdown
                    CustomFormField(
                      title: 'Data Pemeriksaan Fisik',
                      controller: controller.dataPemeriksaanFisikController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDataPemeriksaanFisik(value);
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
                        PrefFormulirPemantauan.saveNadi(value);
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
                        PrefFormulirPemantauan.saveRespiratoryRate(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Suhu Badan',
                      controller: controller.suhuBadanController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveSuhuBadan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tekanan Darah Sis',
                      controller: controller.tekananDarahSisController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveTekananDarahSis(value);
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
                        PrefFormulirPemantauan.saveTekananDarahDias(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Map',
                      controller: controller.mapController,
                      inputType: TextInputType.number,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveMap(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Data Pemeriksaan Kehamilan',
                      controller: controller.dataPemeriksaanKehamilanController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDataPemeriksaanKehamilan(
                            value);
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
                        PrefFormulirPemantauan.saveTinggiFundusUteri(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Jumlah Janin',
                      controller: controller.jumlahJaninController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveJumlahJanin(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'komplikasi Kehamilan Saat Ini',
                      controller:
                          controller.komplikasiKehamilanSaatIniController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveKomplikasiKehamilanSaatIni(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan HB',
                      controller: controller.dilakukanPemeriksaanHBController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPemeriksaanHB(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan Protein Urin',
                      controller:
                          controller.dilakukanPemeriksaanProteinUrinController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan
                            .saveDilakukanPemeriksaanProteinUrin(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan Reduksi Gula Darah',
                      controller: controller
                          .dilakukanPemeriksaanReduksiGulaDarahController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefFormulirPemantauan
                            .saveDilakukanPemeriksaanReduksiGulaDarah(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan HIV',
                      controller: controller.dilakukanPemeriksaanHIVController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPemeriksaanHIV(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan Sifilis',
                      controller:
                          controller.dilakukanPemeriksaanSifilisController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPemeriksaanSifilis(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Peeriksaan HBsAg',
                      controller: controller.dilakukanPeeriksaanHBsAgController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPeeriksaanHBsAg(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan Malaria',
                      controller:
                          controller.dilakukanPemeriksaanMalariaController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPemeriksaanMalaria(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan TBC',
                      controller: controller.dilakukanPemeriksaanTBCController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDilakukanPemeriksaanTBC(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'USG',
                      controller: controller.uSGController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveUSG(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Diagnosa',
                      controller: controller.diagnosaController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveDiagnosa(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Faktor Risiko Preeklampsia',
                      controller: controller.faktorRisikoPreeklampsiaController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveFaktorRisikoPreeklampsia(
                            value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Faktor Risiko Kehamilan',
                      controller: controller.faktorRisikoKehamilanController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveFaktorRisikoKehamilan(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Kunjungan Ulang',
                      controller: controller.kunjunganUlangController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveKunjunganUlang(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Kesimpulan',
                      controller: controller.kesimpulanController,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveKesimpulan(value);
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
