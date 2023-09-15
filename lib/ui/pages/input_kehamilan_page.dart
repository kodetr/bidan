import 'package:bidan/shared/pref_kehamilan.dart';
import 'package:bidan/shared/theme.dart';
import 'package:bidan/ui/widgets/buttons.dart';
import 'package:bidan/ui/widgets/forms.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class InputKehamilanPage extends StatefulWidget {
  const InputKehamilanPage({Key? key}) : super(key: key);

  @override
  State<InputKehamilanPage> createState() => _InputKehamilanPageState();
}

class _InputKehamilanPageState extends State<InputKehamilanPage> {
  final formKey = GlobalKey<FormState>();

  // String hariPertamaHaidTerakhir = '';
  final hariPertamaHaidTerakhirController = TextEditingController();
  final hariPerkiraanLahirController = TextEditingController();
  String riwayatKomplikasiKehamilandanPersalinanSebelumnya = '';
  String riwayatPenyakit = '';
  String riwayatPenyakitKeluarga = '';
  String riwayatPrilakuBeresiko = '';
  final bbSebelumHamilController = TextEditingController();
  final tBController = TextEditingController();
  final iMTController = TextEditingController();
  final kehamilanController = TextEditingController();
  final keguguranController = TextEditingController();
  final persalinanController = TextEditingController();
  final anakHidupController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    var hariPHaidTerakhir = await PrefKehamilan.readHariPertamaHaidTerakhir();
    var hariPerkiraanLahir = await PrefKehamilan.readHariPerkiraanLahir();
    var rKomplikasiKehamilandanPersalinanSebelumnya = await PrefKehamilan
        .readRiwayatKomplikasiKehamilandanPersalinanSebelumnya();
    var rPenyakit = await PrefKehamilan.readRiwayatPenyakit();
    var rPenyakitKeluarga = await PrefKehamilan.readRiwayatPenyakitKeluarga();
    var rPrilakuBeresiko = await PrefKehamilan.readRiwayatPerilakuBerisiko();
    var bbSebelumHamil = await PrefKehamilan.readBBSebelumHamil();
    var tB = await PrefKehamilan.readTB();
    var iMT = await PrefKehamilan.readIMT();
    var kehamilan = await PrefKehamilan.readKehamilan();
    var keguguran = await PrefKehamilan.readKeguguran();
    var persalinan = await PrefKehamilan.readPersalinan();
    var anakHidup = await PrefKehamilan.readAnakHidup();

    hariPertamaHaidTerakhirController.text = hariPHaidTerakhir;
    hariPerkiraanLahirController.text = hariPerkiraanLahir;
    riwayatKomplikasiKehamilandanPersalinanSebelumnya =
        rKomplikasiKehamilandanPersalinanSebelumnya;
    riwayatPenyakit = rPenyakit;
    riwayatPenyakitKeluarga = rPenyakitKeluarga;
    riwayatPrilakuBeresiko = rPrilakuBeresiko;

    bbSebelumHamilController.text = bbSebelumHamil.toString();
    tBController.text = tB.toString();
    iMTController.text = iMT.toString();
    kehamilanController.text = kehamilan;
    keguguranController.text = keguguran;
    persalinanController.text = persalinan;
    anakHidupController.text = anakHidup;

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT KEHAMILAN'),
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/input-kehamilan');
          },
          icon: Icon(
            Icons.arrow_back,
            color: blackColor,
          ),
        ),
      ),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
          ),
          children: [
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
              child: SingleChildScrollView(
                  scrollDirection: Axis.vertical,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFormField(
                        title: 'Hari Pertama Haid Terakhir (HPHT)',
                        controller: hariPertamaHaidTerakhirController,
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

                            setState(() {
                              hariPertamaHaidTerakhirController.text =
                                  formatDate1;

                              String formatDate2 =
                                  DateFormat('yyyy-MM-dd').format(pickerDate);
                              DateTime lmpDate = DateTime.parse(formatDate2);
                              DateTime edd =
                                  lmpDate.add(const Duration(days: 280));
                              String formattedEDD =
                                  "${edd.year}-${edd.month.toString().padLeft(2, '0')}-${edd.day.toString().padLeft(2, '0')}";

                              DateTime date = DateTime.parse(formattedEDD);
                              String formatDate3 =
                                  DateFormat('dd MMMM yyyy').format(date);

                              hariPerkiraanLahirController.text = formatDate3;

                              PrefKehamilan.saveHariPertamaHaidTerakhir(
                                  formatDate1);
                              PrefKehamilan.saveHariPerkiraanLahir(formatDate3);
                            });
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Hari Perkiraan Lahir (HPL)',
                        controller: hariPerkiraanLahirController,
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
                          hint:
                              riwayatKomplikasiKehamilandanPersalinanSebelumnya ==
                                      ''
                                  ? Text(
                                      'Pilih..',
                                      style: blackTextStyle.copyWith(
                                        fontWeight: medium,
                                      ),
                                    )
                                  : Text(
                                      riwayatKomplikasiKehamilandanPersalinanSebelumnya,
                                      style: blackTextStyle.copyWith(
                                        fontWeight: medium,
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
                            'Minggu',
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
                            setState(() {
                              riwayatKomplikasiKehamilandanPersalinanSebelumnya =
                                  value.toString();
                              PrefKehamilan
                                  .saveRiwayatKomplikasiKehamilandanPersalinanSebelumnya(
                                      riwayatKomplikasiKehamilandanPersalinanSebelumnya);
                            });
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
                          hint: riwayatPenyakit == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  riwayatPenyakit,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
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
                            setState(() {
                              riwayatPenyakit = value.toString();
                              PrefKehamilan.saveRiwayatPenyakit(
                                  riwayatPenyakit);
                            });
                          },
                        )),
                      ),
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
                          hint: riwayatPenyakitKeluarga == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  riwayatPenyakitKeluarga,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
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
                            setState(() {
                              riwayatPenyakitKeluarga = value.toString();
                              PrefKehamilan.saveRiwayatPenyakitKeluarga(
                                  riwayatPenyakitKeluarga);
                            });
                          },
                        )),
                      ),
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
                          hint: riwayatPrilakuBeresiko == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  riwayatPrilakuBeresiko,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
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
                            setState(() {
                              riwayatPrilakuBeresiko = value.toString();
                              PrefKehamilan.saveRiwayatPerilakuBerisiko(
                                  riwayatPrilakuBeresiko);
                            });
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'BB Sebelum Hamil (kg)',
                        controller: bbSebelumHamilController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            int bb = int.parse(value);
                            double tb = int.parse(value) / 100;
                            double imt = bb / (tb * tb);
                            iMTController.text = imt.ceilToDouble().toString();

                            PrefKehamilan.saveBBSebelumHamil(int.parse(value));
                            PrefKehamilan.saveIMT(imt.ceilToDouble());
                          } else {
                            iMTController.text = "0";
                            PrefKehamilan.saveIMT(0);
                            PrefKehamilan.saveBBSebelumHamil(0);
                          }
                          setState(() {});
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'TB (cm)',
                        controller: tBController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            int bb = int.parse(bbSebelumHamilController.text);
                            double tb = double.parse(value) / 100;
                            double imt = bb / (tb * tb);
                            iMTController.text = imt.ceilToDouble().toString();

                            PrefKehamilan.saveTB(double.parse(value));
                            PrefKehamilan.saveIMT(imt.ceilToDouble());
                          } else {
                            iMTController.text = "0";
                            PrefKehamilan.saveIMT(0);
                            PrefKehamilan.saveTB(0);
                          }
                          setState(() {});
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'IMT',
                        controller: iMTController,
                        inputType: TextInputType.number,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Kehamilan (G)',
                        inputType: TextInputType.number,
                        controller: kehamilanController,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Persalinan (P)',
                        inputType: TextInputType.number,
                        controller: persalinanController,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Keguguran (A)',
                        inputType: TextInputType.number,
                        controller: keguguranController,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Anak Hidup (H)',
                        inputType: TextInputType.number,
                        controller: anakHidupController,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: 'Continue',
                        onPressed: () {
                          Navigator.pushNamed(
                              context, "/input-formulir-pemantauan");

                          // if (kategori.isEmpty &&
                          //     tanggalControl.text.isEmpty &&
                          //     jumlahControl.text.isEmpty &&
                          //     catatanControl.text.isEmpty) {
                          //   CustomSnackBar.showToast(
                          //       context, 'Inputan masih kosong!');
                          // } else {
                          // save(
                          //     context,
                          //     tanggalControl.text,
                          //     kategori,
                          //     group.toString().split('.').last,
                          //     int.parse(jumlahControl.text),
                          //     catatanControl.text);
                          // Navigator.pop(context);
                          // }
                        },
                      ),
                    ],
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
