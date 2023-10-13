import 'package:bidan/app/modules/pemantauan/controllers/pemantauan_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_formulir_pemantauan.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:bidan/app/widgets/timelane.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PemantauanView extends GetView<PemantauanController> {
  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT PEMANTAUAN'),
        leading: IconButton(
          onPressed: () {
            Get.toNamed(Routes.PEMANTAUANLIST);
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
              Row(
                children: [
                  Timeline(no: '1', title: 'Dasar', color: purpleColor),
                  Divider(),
                  Timeline(no: '2', title: 'Antropometri', color: greyColor),
                  Timeline(no: '3', title: 'Vital', color: greyColor),
                  Timeline(no: '4', title: 'Kehamilan', color: greyColor),
                  Timeline(no: '5', title: 'Kesampilan', color: greyColor),
                ],
              ),
              const SizedBox(
                height: 30,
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
                      controller: controller.idPasienController,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefFormulirPemantauan.saveIDPasien(value);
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
                    Text(
                      'Kunjungan',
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
                          () => controller.kunjungan.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.kunjungan.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'K1',
                          'K2',
                          'K3',
                          'K4',
                          'K5',
                          'K6',
                          'K7',
                          'K8',
                          'K9',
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
                          controller.kunjungan.value = value.toString();
                          PrefFormulirPemantauan.saveKunjungan(
                              value.toString());
                        },
                      )),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Tanggal ANC',
                      controller: controller.tanggalANCController,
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

                          controller.tanggalANCController.text = formatDate1;

                          PrefFormulirPemantauan.saveTanggalANC(formatDate1);
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Diperiksa Oleh',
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
                          () => controller.diperiksaOleh.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.diperiksaOleh.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Bidan',
                          'Perawat',
                          'Dokter Umum',
                          'SpoG',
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
                          controller.diperiksaOleh.value = value.toString();
                          PrefFormulirPemantauan.saveDiperiksaOleh(
                              value.toString());
                        },
                      )),
                    ),
                    Obx(() => controller.diperiksaOleh.value == 'Lainnya'
                        ? CustomFormField(
                            title: 'Keterangan',
                            controller: controller.diperiksaOlehController,
                          )
                        : Container()),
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
                      title: 'BB Sekarang (kg)',
                      controller: controller.bBSekarangController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != "") {
                          PrefFormulirPemantauan.saveBBSekarang(
                              int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Status Gizi (cm)',
                      controller: controller.statusGiziController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != "") {
                          PrefFormulirPemantauan.saveStatusGizi(
                              double.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Data Pemeriksaan Fisik',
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
                          () => controller.dataPemeriksaanFisik.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.dataPemeriksaanFisik.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Normal',
                          'Konjungtiva',
                          'Sklera',
                          'Kulit',
                          'Leher',
                          'Gigi dan Mulit',
                          'THT',
                          'Jantung',
                          'Paru',
                          'Tungkai Atas',
                          'Tungkai Bawah',
                          'Kaki bengkak',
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
                          controller.dataPemeriksaanFisik.value =
                              value.toString();
                          PrefFormulirPemantauan.saveDataPemeriksaanFisik(
                              value.toString());
                        },
                      )),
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
                          PrefFormulirPemantauan.saveNadi(int.parse(value));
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
                          PrefFormulirPemantauan.saveRespiratoryRate(
                              int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Suhu Badan (Celcius)',
                      controller: controller.suhuBadanController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefFormulirPemantauan.saveSuhuBadan(
                              double.parse(value));
                        }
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
                        if (value != "") {
                          double hasil = ((2 *
                                      double.parse(controller
                                          .tekananDarahDiasController.text) +
                                  double.parse(value)) /
                              3);

                          controller.mapController.text =
                              hasil.ceilToDouble().toString();
                          PrefFormulirPemantauan.saveTekananDarahSis(
                              int.parse(value));

                          PrefFormulirPemantauan.saveMap(hasil.ceilToDouble());
                        } else {
                          controller.mapController.text = "0";
                          PrefFormulirPemantauan.saveTekananDarahSis(0);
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
                        if (value != "") {
                          double hasil = ((2 * double.parse(value) +
                                  double.parse(controller
                                      .tekananDarahSisController.text)) /
                              3);

                          controller.mapController.text =
                              hasil.ceilToDouble().toString();
                          PrefFormulirPemantauan.saveTekananDarahDias(
                              int.parse(value));

                          PrefFormulirPemantauan.saveMap(hasil.ceilToDouble());
                        } else {
                          controller.mapController.text = "0";
                          PrefFormulirPemantauan.saveTekananDarahDias(0);
                        }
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
                      title: 'Tinggi Fundus Uteri (cm)',
                      controller: controller.tinggiFundusUteriController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefFormulirPemantauan.saveTinggiFundusUteri(
                              int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Jumlah Janin',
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
                          () => controller.jumlahJanin.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.jumlahJanin.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'Tidak Diketahui',
                          'Tunggal',
                          'Ganda',
                          '>2',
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
                          controller.jumlahJanin.value = value.toString();
                          PrefFormulirPemantauan.saveJumlahJanin(
                              value.toString());
                        },
                      )),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Komplikasi Kehamilan Saat Ini',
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
                          () => controller.komplikasiKehamilanSaatIni.value ==
                                  ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.komplikasiKehamilanSaatIni.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'HDK',
                          'Perdarahan',
                          'Abortus',
                          'Infeksi',
                          'KPD',
                          'THT',
                          'HAP',
                          'Preeklampsia',
                          'Eklampsia',
                          'Hiperemesis Gravidarum',
                          'Obesitas',
                          'KEK',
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
                          controller.komplikasiKehamilanSaatIni.value =
                              value.toString();
                          PrefFormulirPemantauan.saveKomplikasiKehamilanSaatIni(
                              value.toString());
                        },
                      )),
                    ),
                    Obx(() =>
                        controller.komplikasiKehamilanSaatIni.value == 'Lainnya'
                            ? CustomFormField(
                                title: '',
                                controller: controller
                                    .komplikasiKehamilanSaatIniController,
                              )
                            : Container()),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan HB',
                      controller: controller.dilakukanPemeriksaanHBController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefFormulirPemantauan.saveDilakukanPemeriksaanHB(
                              int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan Protein Urin',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.ProteinUrin[0],
                                groupValue:
                                    controller.selectRadioProteinUrin.value,
                                onChanged: (value) {
                                  controller.onClickRadioProteinUrin(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.ProteinUrin[1],
                                groupValue:
                                    controller.selectRadioProteinUrin.value,
                                onChanged: (value) {
                                  controller.onClickRadioProteinUrin(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Dilakukan Pemeriksaan Reduksi Gula Darah (mg/dL)',
                      controller: controller
                          .dilakukanPemeriksaanReduksiGulaDarahController,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        if (value != '') {
                          PrefFormulirPemantauan
                              .saveDilakukanPemeriksaanReduksiGulaDarah(
                                  int.parse(value));
                        }
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan HIV',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.HIV[0],
                                groupValue: controller.selectRadioHIV.value,
                                onChanged: (value) {
                                  controller.onClickRadioHIV(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.HIV[1],
                                groupValue: controller.selectRadioHIV.value,
                                onChanged: (value) {
                                  controller.onClickRadioHIV(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan Sifilis',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.Sifilis[0],
                                groupValue: controller.selectRadioSifilis.value,
                                onChanged: (value) {
                                  controller.onClickRadioSifilis(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.Sifilis[1],
                                groupValue: controller.selectRadioSifilis.value,
                                onChanged: (value) {
                                  controller.onClickRadioSifilis(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan HBsAg',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.HBsAg[0],
                                groupValue: controller.selectRadioHBsAg.value,
                                onChanged: (value) {
                                  controller.onClickRadioHBsAg(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.HBsAg[1],
                                groupValue: controller.selectRadioHBsAg.value,
                                onChanged: (value) {
                                  controller.onClickRadioHBsAg(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan Malaria',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.Malaria[0],
                                groupValue: controller.selectRadioMalaria.value,
                                onChanged: (value) {
                                  controller.onClickRadioMalaria(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.Malaria[1],
                                groupValue: controller.selectRadioMalaria.value,
                                onChanged: (value) {
                                  controller.onClickRadioMalaria(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Dilakukan Pemeriksaan TBC',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '+',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.TBC[0],
                                groupValue: controller.selectRadioTBC.value,
                                onChanged: (value) {
                                  controller.onClickRadioTBC(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              '-',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.TBC[1],
                                groupValue: controller.selectRadioTBC.value,
                                onChanged: (value) {
                                  controller.onClickRadioTBC(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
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
                      readOnly: true,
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
                      readOnly: true,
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
                      readOnly: true,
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
                      readOnly: true,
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
                            await controller.add(context);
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
