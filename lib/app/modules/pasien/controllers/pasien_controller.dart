import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/data/models/kabupaten.dart';
import 'package:bidan/app/data/models/kecamatan.dart';
import 'package:bidan/shared/pref_pasien.dart';
import 'package:bidan/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PasienController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;
  RxList allKabupaten = <Kabupaten>[].obs;
  RxList allKecamatan = <Kecamatan>[].obs;
  RxInt idKabupaten = 0.obs;

  final nomorRekamMedisController = TextEditingController();
  final nomorKartuKeluargaControl = TextEditingController();
  final nomorKTPNIKControl = TextEditingController();
  final namaIbuControl = TextEditingController();
  final noHPNoWaControl = TextEditingController();
  final domisiliControl = TextEditingController();
  final provinsiControl = TextEditingController();
  final desaControl = TextEditingController();
  final alamatControl = TextEditingController();
  final bpjsControl = TextEditingController();
  final namaSuamiControl = TextEditingController();
  final noHPWASuamiControl = TextEditingController();

  final kabupaten = ''.obs;
  final kecamatan = ''.obs;
  final gologanDarah = ''.obs;

  final RxList<String> rhesus = ["+", "-"].obs;
  RxString selectRadio = '+'.obs;

  @override
  void onInit() {
    loadData();
    getAllKabupaten();
    getAllKecamatan();
    super.onInit();
  }

  Future<void> loadData() async {
    var nomorRekamMedis = await PrefPasien.readNomorRekamMedis();
    var nomorKartuKeluarga = await PrefPasien.readNomorKartuKeluarga();
    var nomorKTPNIK = await PrefPasien.readNomorKTPNIK();
    var namaIbu = await PrefPasien.readNamaIbu();
    var noHPNoWa = await PrefPasien.readNoHPNoWa();
    var domisili = await PrefPasien.readDomisili();
    var provinsi = await PrefPasien.readProvinsi();
    var kab = await PrefPasien.readKabupaten();
    var kec = await PrefPasien.readKecamatan();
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
    desaControl.text = desa;
    alamatControl.text = alamat;
    bpjsControl.text = bPJS;
    namaSuamiControl.text = namaSuami;
    noHPWASuamiControl.text = noHPWASuami;

    kabupaten.value = kab;
    kecamatan.value = kec;
    gologanDarah.value = golDarah;
    selectRadio.value = rh;
  }

  onClickRadio(value) {
    selectRadio.value = value;
    PrefPasien.saveRhesus(value);
    update();
  }

  add(BuildContext context) async {
    if (nomorRekamMedisController.text.isNotEmpty &&
        nomorKartuKeluargaControl.text.isNotEmpty &&
        nomorKTPNIKControl.text.isNotEmpty &&
        namaIbuControl.text.isNotEmpty &&
        noHPNoWaControl.text.isNotEmpty &&
        domisiliControl.text.isNotEmpty &&
        provinsiControl.text.isNotEmpty &&
        kabupaten.value.isNotEmpty &&
        kecamatan.value.isNotEmpty &&
        desaControl.text.isNotEmpty &&
        alamatControl.text.isNotEmpty &&
        bpjsControl.text.isNotEmpty &&
        namaSuamiControl.text.isNotEmpty &&
        noHPWASuamiControl.text.isNotEmpty &&
        gologanDarah.value.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;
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
          "kabupaten": kabupaten.value,
          "kecamatan": kecamatan.value,
          "desa": desaControl.text,
          "alamat": alamatControl.text,
          "bPJS": bpjsControl.text,
          "namaSuami": namaSuamiControl.text,
          "noHPWASuami": noHPWASuamiControl.text,
          "golonganDarah": gologanDarah.value,
          "rhesus": selectRadio.value,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      isLoading.value = false;

      CustomSnackBar.showToast(context, "Berhasil disimpan");

      clear();
    } else {
      CustomSnackBar.showToast(context, "Inputan belum lengkap");
    }
  }

  Future<void> getAllKabupaten() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query(
      "tbl_kabupaten",
      columns: [
        "id",
        "kecamatan",
        "puskesmas",
      ],
    );

    if (data.isNotEmpty) {
      allKabupaten(Kabupaten.toJsonList(data));
      allKabupaten.refresh();
    } else {
      allKabupaten.clear();
      allKabupaten.refresh();
    }
  }

  Future<void> getAllKecamatan() async {
    Database db = await database.db;

    List<Map<String, dynamic>> data = await db.query('tbl_kecamatan',
        where: 'id_kabupaten=?', whereArgs: [idKabupaten.value]);

    if (data.isNotEmpty) {
      allKecamatan(Kecamatan.toJsonList(data));
      allKecamatan.refresh();
    } else {
      allKecamatan.clear();
      allKecamatan.refresh();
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
    kabupaten.value = '';
    kecamatan.value = '';
    desaControl.text = '';
    alamatControl.text = '';
    bpjsControl.text = '';
    namaSuamiControl.text = '';
    noHPWASuamiControl.text = '';
    gologanDarah.value = '';
    selectRadio.value = '+';
  }
}
