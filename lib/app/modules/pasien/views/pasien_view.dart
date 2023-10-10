import 'package:bidan/app/modules/pasien/controllers/pasien_controller.dart';
import 'package:bidan/app/routes/app_pages.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:bidan/app/shared/theme.dart';
import 'package:bidan/app/widgets/buttons.dart';
import 'package:bidan/app/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasienView extends GetView<PasienController> {
  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return Scaffold(
      appBar: AppBar(
        title: Text(Get.arguments != null ? 'UBAH PASIEN' : 'INPUT PASIEN'),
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
                      title: 'Nomor Rekam Medis',
                      controller: controller.nomorRekamMedisController,
                      inputType: TextInputType.number,
                      readOnly: true,
                      onChanged: (value) async {
                        PrefPasien.saveNomorRekamMedis(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nomor Kartu Keluarga',
                      controller: controller.nomorKartuKeluargaControl,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPasien.saveNomorKartuKeluarga(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nomor KTP / NIK',
                      controller: controller.nomorKTPNIKControl,
                      inputType: TextInputType.number,
                      onChanged: (value) async {
                        PrefPasien.saveNomorKTPNIK(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nama Ibu',
                      controller: controller.namaIbuControl,
                      onChanged: (value) async {
                        PrefPasien.saveNamaIbu(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'No HP / No Wa',
                      controller: controller.noHPNoWaControl,
                      inputType: TextInputType.phone,
                      onChanged: (value) async {
                        PrefPasien.saveNoHPNoWa(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Domisili',
                      controller: controller.domisiliControl,
                      onChanged: (value) async {
                        PrefPasien.saveDomisili(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Provinsi',
                      controller: controller.provinsiControl,
                      onChanged: (value) async {
                        PrefPasien.saveProvinsi(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Kabupaten',
                      controller: controller.kabupatenControl,
                      onChanged: (value) async {
                        PrefPasien.saveKabupaten(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Kecamatan',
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
                        child: FutureBuilder(
                            future: controller.getAllKecamatan(),
                            builder: (context, snapshot) => DropdownButton(
                                  hint: Obx(
                                    () => controller.kecamatan.value.isEmpty
                                        ? Text(
                                            'Pilih..',
                                            style: blackTextStyle.copyWith(
                                              fontWeight: medium,
                                            ),
                                          )
                                        : Text(
                                            controller.kecamatan.value,
                                            style: blackTextStyle.copyWith(
                                              fontWeight: medium,
                                            ),
                                          ),
                                  ),
                                  isDense: true,
                                  isExpanded: true,
                                  items: controller.allKecamatan.map((value) {
                                    return DropdownMenuItem(
                                      value: '${value.id}.${value.kecamatan}',
                                      child: Text(
                                        '${value.id}.${value.kecamatan}',
                                        style: blackTextStyle.copyWith(
                                            fontWeight: medium),
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (value) async {
                                    controller.kecamatan.value =
                                        value.toString();

                                    PrefPasien.saveKecamatan(value.toString());

                                    controller.idKecamatan.value =
                                        value.toString();
                                    await controller.getAllDesa();
                                  },
                                )),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Desa',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),

                    // belum bisa milih
                    InputDecorator(
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15),
                          ),
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: Obx(
                          () => DropdownButton(
                            hint: controller.desa.value.isEmpty
                                ? Text(
                                    'Pilih..',
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  )
                                : Text(
                                    controller.desa.value,
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  ),
                            isDense: true,
                            isExpanded: true,
                            items: controller.allDesa.map((value) {
                              return DropdownMenuItem(
                                value: value.desa,
                                child: Text(
                                  value.desa!,
                                  style: blackTextStyle.copyWith(
                                      fontWeight: medium),
                                ),
                              );
                            }).toList(),
                            onChanged: (value) async {
                              controller.setSelectedDesa(value.toString());
                              PrefPasien.saveDesa(value.toString());
                            },
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Alamat',
                      controller: controller.alamatControl,
                      onChanged: (value) async {
                        PrefPasien.saveAlamat(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),

                    Text(
                      'BPJS',
                      style: blackTextStyle.copyWith(
                        fontWeight: medium,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 120,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              'Ya',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.BPJS[0],
                                groupValue: controller.selectRadioBPJS.value,
                                onChanged: (value) {
                                  controller.onClickRadioBPJS(value);
                                },
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 140,
                          height: 50,
                          child: ListTile(
                            title: Text(
                              'Tidak',
                              style: blackTextStyle.copyWith(
                                fontWeight: regular,
                              ),
                            ),
                            leading: Obx(
                              () => Radio(
                                activeColor: purpleColor,
                                value: controller.BPJS[1],
                                groupValue: controller.selectRadioBPJS.value,
                                onChanged: (value) {
                                  controller.onClickRadioBPJS(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Obx(
                      () => controller.selectRadioBPJS.value == 'Ya'
                          ? CustomFormField(
                              title: 'BPJS',
                              controller: controller.bpjsControl,
                              inputType: TextInputType.number,
                              onChanged: (value) async {
                                PrefPasien.saveBPJS(value);
                              },
                            )
                          : Container(),
                    ),

                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'Nama Suami / Pendamping',
                      controller: controller.namaSuamiControl,
                      onChanged: (value) async {
                        PrefPasien.saveNamaSuami(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    CustomFormField(
                      title: 'No HP / WA Suami / Pendamping',
                      controller: controller.noHPWASuamiControl,
                      inputType: TextInputType.phone,
                      onChanged: (value) async {
                        PrefPasien.saveNoHPWASuami(value);
                      },
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Golongan Darah',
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
                          () => controller.gologanDarah.value == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  controller.gologanDarah.value,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                        ),
                        isDense: true,
                        isExpanded: true,
                        items: [
                          'A',
                          'B',
                          'AB',
                          'O',
                          'Tidak Diketahui',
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
                          controller.gologanDarah.value = value.toString();
                          PrefPasien.saveGolonganDarah(value.toString());
                        },
                      )),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    Text(
                      'Rhesus',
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
                                value: controller.rhesus[0],
                                groupValue: controller.selectRadioRhesus.value,
                                onChanged: (value) {
                                  controller.onClickRadioRhesus(value);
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
                                value: controller.rhesus[1],
                                groupValue: controller.selectRadioRhesus.value,
                                onChanged: (value) {
                                  controller.onClickRadioRhesus(value);
                                },
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Obx(
                      () => CustomFillButton(
                        title: controller.isLoading.isFalse
                            ? Get.arguments != null
                                ? "Ubah"
                                : "Simpan"
                            : "Tunggu...",
                        onPressed: () async {
                          if (controller.isLoading.isFalse) {
                            controller.save(context);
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
