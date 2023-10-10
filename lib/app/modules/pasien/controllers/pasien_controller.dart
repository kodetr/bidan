import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/kecamatan.dart';
import 'package:bidan/app/data/models/desa.dart';
import 'package:bidan/app/data/models/pasien.dart';
import 'package:bidan/app/modules/pasien/controllers/pasien_list_controller.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:bidan/app/shared/randomid.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PasienController extends GetxController {
  final PasienListController pasienListC = Get.find();

  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;

  RxList allKecamatan = <Kecamatan>[].obs;
  RxList allDesa = <Desa>[].obs;
  RxString idKecamatan = ''.obs;

  final nomorRekamMedisController = TextEditingController();
  final nomorKartuKeluargaControl = TextEditingController();
  final nomorKTPNIKControl = TextEditingController();
  final namaIbuControl = TextEditingController();
  final noHPNoWaControl = TextEditingController();
  final domisiliControl = TextEditingController();
  final provinsiControl = TextEditingController();
  final kabupatenControl = TextEditingController();
  final alamatControl = TextEditingController();
  final bpjsControl = TextEditingController();
  final namaSuamiControl = TextEditingController();
  final noHPWASuamiControl = TextEditingController();

  final kecamatan = ''.obs;
  final desa = ''.obs;
  final gologanDarah = ''.obs;

  final RxList<String> rhesus = ["+", "-"].obs;
  final RxList<String> BPJS = ["Ya", "Tidak"].obs;
  RxString selectRadioRhesus = '+'.obs;
  RxString selectRadioBPJS = ''.obs;

  @override
  void onInit() {
    loadData();
    getAllKecamatan();
    getAllDesa();

    super.onInit();
  }

  Future<void> loadData() async {
//  var nomorRekamMedis = await PrefPasien.readNomorRekamMedis();
    var nomorKartuKeluarga = await PrefPasien.readNomorKartuKeluarga();
    var nomorKTPNIK = await PrefPasien.readNomorKTPNIK();
    var namaIbu = await PrefPasien.readNamaIbu();
    var noHPNoWa = await PrefPasien.readNoHPNoWa();
    var domisili = await PrefPasien.readDomisili();
    var provinsi = await PrefPasien.readProvinsi();
    var kab = await PrefPasien.readKabupaten();
    var kec = await PrefPasien.readKecamatan();
    var des = await PrefPasien.readDesa();
    var alamat = await PrefPasien.readAlamat();
    var bPJS = await PrefPasien.readBPJS();
    var sPJS = await PrefPasien.readSelectBPJS();
    var namaSuami = await PrefPasien.readNamaSuami();
    var noHPWASuami = await PrefPasien.readNoHPWASuami();
    var golDarah = await PrefPasien.readGolonganDarah();
    var rh = await PrefPasien.readRhesus();

    nomorRekamMedisController.text = RandomId.random().toString();
    nomorKartuKeluargaControl.text = nomorKartuKeluarga;
    nomorKTPNIKControl.text = nomorKTPNIK;
    namaIbuControl.text = namaIbu;
    noHPNoWaControl.text = noHPNoWa;
    domisiliControl.text = domisili;
    provinsiControl.text = provinsi;
    kabupatenControl.text = kab;
    alamatControl.text = alamat;
    bpjsControl.text = bPJS;
    namaSuamiControl.text = namaSuami;
    noHPWASuamiControl.text = noHPWASuami;

    desa.value = des;
    kecamatan.value = kec;
    gologanDarah.value = golDarah;
    selectRadioRhesus.value = rh;
    selectRadioBPJS.value = sPJS;

    if (Get.arguments != null) {
      Pasien pasien = Get.arguments;
      nomorRekamMedisController.text = pasien.nomorRekamMedis.toString();
      nomorKartuKeluargaControl.text = pasien.nomorKartuKeluarga.toString();
      nomorKTPNIKControl.text = pasien.nomorKTPNIK.toString();
      namaIbuControl.text = pasien.namaIbu.toString();
      noHPNoWaControl.text = pasien.noHPNoWa.toString();
      domisiliControl.text = pasien.domisili.toString();
      provinsiControl.text = pasien.provinsi.toString();
      kabupatenControl.text = pasien.kabupaten.toString();
      alamatControl.text = pasien.alamat.toString();
      bpjsControl.text = pasien.bPJS.toString();
      namaSuamiControl.text = pasien.namaSuami.toString();
      noHPWASuamiControl.text = pasien.noHPWASuami.toString();

      desa.value = pasien.desa.toString();
      kecamatan.value = pasien.kecamatan.toString();
      gologanDarah.value = pasien.golonganDarah.toString();
      selectRadioRhesus.value = pasien.rhesus.toString();
      selectRadioBPJS.value = pasien.bPJS.toString().isEmpty ? 'Tidak' : 'Ya';
    }
  }

  onClickRadioRhesus(value) {
    selectRadioRhesus.value = value;
    PrefPasien.saveRhesus(value);
    update();
  }

  onClickRadioBPJS(value) {
    selectRadioBPJS.value = value;
    PrefPasien.saveSelectBPJS(value);
    update();
  }

  void setSelectedDesa(String value) {
    desa.value = value;
  }

  save(BuildContext context) async {
    if (nomorRekamMedisController.text.isNotEmpty &&
        nomorKartuKeluargaControl.text.isNotEmpty &&
        nomorKTPNIKControl.text.isNotEmpty &&
        namaIbuControl.text.isNotEmpty &&
        noHPNoWaControl.text.isNotEmpty &&
        domisiliControl.text.isNotEmpty &&
        provinsiControl.text.isNotEmpty &&
        desa.value.isNotEmpty &&
        kecamatan.value.isNotEmpty &&
        kabupatenControl.text.isNotEmpty &&
        alamatControl.text.isNotEmpty &&
        selectRadioBPJS.value.isNotEmpty &&
        namaSuamiControl.text.isNotEmpty &&
        noHPWASuamiControl.text.isNotEmpty &&
        gologanDarah.value.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;

      if (Get.arguments != null) {
        await db.update(
          'tbl_pasien',
          {
            "nomorRekamMedis": nomorRekamMedisController.text,
            "nomorKartuKeluarga": nomorKartuKeluargaControl.text,
            "nomorKTPNIK": nomorKTPNIKControl.text,
            "namaIbu": namaIbuControl.text,
            "noHPNoWa": noHPNoWaControl.text,
            "domisili": domisiliControl.text,
            "provinsi": provinsiControl.text,
            "desa": desa.value,
            "kecamatan": kecamatan.value,
            "kabupaten": kabupatenControl.text,
            "alamat": alamatControl.text,
            "bPJS": selectRadioBPJS.value == 'Ya' ? bpjsControl.text : '',
            "namaSuami": namaSuamiControl.text,
            "noHPWASuami": noHPWASuamiControl.text,
            "golonganDarah": gologanDarah.value,
            "rhesus": selectRadioRhesus.value,
          },
          where: 'nomorRekamMedis = ?',
          whereArgs: [nomorRekamMedisController.text],
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        CustomSnackBar.showToast(context, "Berhasil diubah");
      } else {
        await db.insert(
          'tbl_pasien',
          {
            "nomorRekamMedis": nomorRekamMedisController.text,
            "nomorKartuKeluarga": nomorKartuKeluargaControl.text,
            "nomorKTPNIK": nomorKTPNIKControl.text,
            "namaIbu": namaIbuControl.text,
            "noHPNoWa": noHPNoWaControl.text,
            "domisili": domisiliControl.text,
            "provinsi": provinsiControl.text,
            "desa": desa.value,
            "kecamatan": kecamatan.value,
            "kabupaten": kabupatenControl.text,
            "alamat": alamatControl.text,
            "bPJS": selectRadioBPJS.value == 'Ya' ? bpjsControl.text : '',
            "namaSuami": namaSuamiControl.text,
            "noHPWASuami": noHPWASuamiControl.text,
            "golonganDarah": gologanDarah.value,
            "rhesus": selectRadioRhesus.value,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        CustomSnackBar.showToast(context, "Berhasil disimpan");
      }

      isLoading.value = false;
      clear();

      await pasienListC.searchItems('');
      Get.back();
    } else {
      CustomSnackBar.showToast(context, "Inputan belum lengkap");
    }
  }

  // updateData(BuildContext context) async {
  //   if (nomorRekamMedisController.text.isNotEmpty &&
  //       nomorKartuKeluargaControl.text.isNotEmpty &&
  //       nomorKTPNIKControl.text.isNotEmpty &&
  //       namaIbuControl.text.isNotEmpty &&
  //       noHPNoWaControl.text.isNotEmpty &&
  //       domisiliControl.text.isNotEmpty &&
  //       provinsiControl.text.isNotEmpty &&
  //       desa.value.isNotEmpty &&
  //       kecamatan.value.isNotEmpty &&
  //       kabupatenControl.text.isNotEmpty &&
  //       alamatControl.text.isNotEmpty &&
  //       selectRadioBPJS.value.isNotEmpty &&
  //       namaSuamiControl.text.isNotEmpty &&
  //       noHPWASuamiControl.text.isNotEmpty &&
  //       gologanDarah.value.isNotEmpty) {
  //     isLoading.value = true;
  //     Database db = await database.db;
  //     await db.update(
  //       'tbl_pasien',
  //       {
  //         "nomorRekamMedis": nomorRekamMedisController.text,
  //         "nomorKartuKeluarga": nomorKartuKeluargaControl.text,
  //         "nomorKTPNIK": nomorKTPNIKControl.text,
  //         "namaIbu": namaIbuControl.text,
  //         "noHPNoWa": noHPNoWaControl.text,
  //         "domisili": domisiliControl.text,
  //         "provinsi": provinsiControl.text,
  //         "desa": desa.value,
  //         "kecamatan": kecamatan.value,
  //         "kabupaten": kabupatenControl.text,
  //         "alamat": alamatControl.text,
  //         "bPJS": selectRadioBPJS.value == 'Ya' ? bpjsControl.text : '',
  //         "namaSuami": namaSuamiControl.text,
  //         "noHPWASuami": noHPWASuamiControl.text,
  //         "golonganDarah": gologanDarah.value,
  //         "rhesus": selectRadioRhesus.value,
  //       },
  //       where: 'nomorRekamMedis = ?',
  //       whereArgs: [nomorRekamMedisController.text],
  //       conflictAlgorithm: ConflictAlgorithm.replace,
  //     );
  //     isLoading.value = false;

  //     CustomSnackBar.showToast(context, "Berhasil diubah");

  //     clear();

  //     await pasienListC.searchItems('');
  //     Get.back();
  //   } else {
  //     CustomSnackBar.showToast(context, "Inputan belum lengkap");
  //   }
  // }

  Future<void> getAllKecamatan() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query(
      "tbl_kecamatan",
      columns: [
        "id",
        "kecamatan",
        "puskesmas",
      ],
    );

    if (data.isNotEmpty) {
      allKecamatan(Kecamatan.toJsonList(data));
      allKecamatan.refresh();
    } else {
      allKecamatan.clear();
      allKecamatan.refresh();
    }
  }

  Future<void> getAllDesa() async {
    Database db = await database.db;
    String kec = idKecamatan.value;
    if (kec.isNotEmpty) {
      String id = kec.substring(0, 1);

      List<Map<String, dynamic>> data =
          await db.query('tbl_desa', where: 'id_kecamatan=?', whereArgs: [id]);

      if (data.isNotEmpty) {
        allDesa(Desa.toJsonList(data));
        allDesa.refresh();
      } else {
        allDesa.clear();
        allDesa.refresh();
      }
    }
  }

  clear() {
    PrefPasien.clearAll();
    nomorRekamMedisController.text = '';
    nomorKartuKeluargaControl.text = '';
    nomorKTPNIKControl.text = '';
    namaIbuControl.text = '';
    noHPNoWaControl.text = '';
    domisiliControl.text = '';
    provinsiControl.text = '';
    desa.value = '';
    kecamatan.value = '';
    kabupatenControl.text = '';
    alamatControl.text = '';
    bpjsControl.text = '';
    namaSuamiControl.text = '';
    noHPWASuamiControl.text = '';
    gologanDarah.value = '';
    selectRadioRhesus.value = '+';
    selectRadioBPJS.value = '';
  }
}
