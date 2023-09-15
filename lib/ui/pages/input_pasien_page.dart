import 'package:bidan/shared/pref_pasien.dart';
import 'package:bidan/shared/theme.dart';
import 'package:bidan/ui/widgets/buttons.dart';
import 'package:bidan/ui/widgets/forms.dart';
import 'package:flutter/material.dart';

class InputPasienPage extends StatefulWidget {
  const InputPasienPage({Key? key}) : super(key: key);

  @override
  State<InputPasienPage> createState() => _InputPasienPageState();
}

enum Rhesus { plus, minus }

class _InputPasienPageState extends State<InputPasienPage> {
  final formKey = GlobalKey<FormState>();
  final nomorRekamMedisController = TextEditingController();
  final nomorKartuKeluargaControl = TextEditingController();
  final nomorKTPNIKControl = TextEditingController();
  final namaIbuControl = TextEditingController();
  final noHPNoWaControl = TextEditingController();
  final domisiliControl = TextEditingController();
  final provinsiControl = TextEditingController();
  final kabupatenControl = TextEditingController();
  final kecamatanControl = TextEditingController();
  final desaControl = TextEditingController();
  final alamatControl = TextEditingController();
  final bpjsControl = TextEditingController();
  final namaSuamiControl = TextEditingController();
  final noHPWASuamiControl = TextEditingController();

  Rhesus? group = Rhesus.plus;
  String gologanDarah = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    var nomorRekamMedis = await PrefPasien.readNomorRekamMedis();
    var nomorKartuKeluarga = await PrefPasien.readNomorKartuKeluarga();
    var nomorKTPNIK = await PrefPasien.readNomorKTPNIK();
    var namaIbu = await PrefPasien.readNamaIbu();
    var noHPNoWa = await PrefPasien.readNoHPNoWa();
    var domisili = await PrefPasien.readDomisili();
    var provinsi = await PrefPasien.readProvinsi();
    var kabupaten = await PrefPasien.readKabupaten();
    var kecamatan = await PrefPasien.readKecamatan();
    var desa = await PrefPasien.readDesa();
    var alamat = await PrefPasien.readAlamat();
    var bPJS = await PrefPasien.readBPJS();
    var namaSuami = await PrefPasien.readNamaSuami();
    var noHPWASuami = await PrefPasien.readNoHPWASuami();
    var golDarah = await PrefPasien.readGolonganDarah();
    var rh = await PrefPasien.readRhesus();

    nomorRekamMedisController.text = nomorRekamMedis;
    nomorKartuKeluargaControl.text = nomorKartuKeluarga;
    nomorKTPNIKControl.text = nomorKTPNIK;
    namaIbuControl.text = namaIbu;
    noHPNoWaControl.text = noHPNoWa;
    domisiliControl.text = domisili;
    provinsiControl.text = provinsi;
    kabupatenControl.text = kabupaten;
    kecamatanControl.text = kecamatan;
    desaControl.text = desa;
    alamatControl.text = alamat;
    bpjsControl.text = bPJS;
    namaSuamiControl.text = namaSuami;
    noHPWASuamiControl.text = noHPWASuami;
    gologanDarah = golDarah;

    if (rh == '+') {
      group = Rhesus.plus;
    } else {
      group = Rhesus.minus;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('INPUT PASIEN'),
        leading: IconButton(
          onPressed: () {
            Navigator.pushNamed(context, '/menu');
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
                        title: 'Nomor Rekam Medis',
                        controller: nomorRekamMedisController,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNomorRekamMedis(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nomor Kartu Keluarga',
                        controller: nomorKartuKeluargaControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNomorKartuKeluarga(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nomor KTP/NIK',
                        controller: nomorKTPNIKControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNomorKTPNIK(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nama Ibu',
                        controller: namaIbuControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNamaIbu(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No HP / No Wa',
                        controller: noHPNoWaControl,
                        inputType: TextInputType.phone,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNoHPNoWa(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Domisili',
                        controller: domisiliControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveDomisili(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Provinsi',
                        controller: provinsiControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveProvinsi(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Kabupaten',
                        controller: kabupatenControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveKabupaten(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Kecamatan',
                        controller: kecamatanControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveKecamatan(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Desa',
                        controller: desaControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveDesa(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Alamat',
                        controller: alamatControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveAlamat(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'BPJS',
                        controller: bpjsControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveBPJS(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nama Suami / Pendamping',
                        controller: namaSuamiControl,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNamaSuami(value);
                          });
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No HP / WA Suami / Pendamping',
                        controller: noHPWASuamiControl,
                        inputType: TextInputType.phone,
                        onChanged: (value) async {
                          setState(() {
                            PrefPasien.saveNoHPWASuami(value);
                          });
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
                          hint: gologanDarah == ''
                              ? Text(
                                  'Pilih..',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                )
                              : Text(
                                  gologanDarah,
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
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
                            setState(() {
                              gologanDarah = value.toString();
                              PrefPasien.saveGolonganDarah(gologanDarah);
                            });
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
                      ListTile(
                        title: Text(
                          '+',
                          style: blackTextStyle.copyWith(
                            fontWeight: regular,
                          ),
                        ),
                        leading: Radio<Rhesus>(
                          value: Rhesus.plus,
                          groupValue: group,
                          onChanged: (value) {
                            setState(() {
                              group = value;
                              PrefPasien.saveRhesus("+");
                            });
                          },
                        ),
                      ),
                      ListTile(
                        title: Text(
                          '-',
                          style: blackTextStyle.copyWith(
                            fontWeight: regular,
                          ),
                        ),
                        leading: Radio<Rhesus>(
                          value: Rhesus.minus,
                          groupValue: group,
                          onChanged: (value) {
                            setState(() {
                              group = value;
                              PrefPasien.saveRhesus("-");
                            });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: 'Continue',
                        onPressed: () {
                          Navigator.pushNamed(context, "/input-kehamilan");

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
