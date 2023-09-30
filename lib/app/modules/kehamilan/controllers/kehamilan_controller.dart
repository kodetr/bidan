import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/modules/kehamilan/controllers/kehamilan_list_controller.dart';
import 'package:bidan/app/shared/pref_kehamilan.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class KehamilanController extends GetxController {
  final KehamilanListController kehamilanListC = Get.find();
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;
  RxString riwayatKomplikasiKehamilandanPersalinanSebelumnya = ''.obs;
  RxString riwayatPenyakit = ''.obs;
  RxString riwayatPenyakitKeluarga = ''.obs;
  RxString riwayatPrilakuBeresiko = ''.obs;

  final hariPertamaHaidTerakhirController = TextEditingController();
  final hariPerkiraanLahirController = TextEditingController();
  final riwayatPenyakitController = TextEditingController();
  final riwayatPenyakitKeluargaController = TextEditingController();
  final riwayatPrilakuBeresikoController = TextEditingController();
  final bbSebelumHamilController = TextEditingController();
  final tBController = TextEditingController();
  final iMTController = TextEditingController();
  final kehamilanController = TextEditingController();
  final keguguranController = TextEditingController();
  final persalinanController = TextEditingController();
  final anakHidupController = TextEditingController();

  @override
  void onInit() {
    loadData();
    super.onInit();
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
    riwayatKomplikasiKehamilandanPersalinanSebelumnya.value =
        rKomplikasiKehamilandanPersalinanSebelumnya;

    if (riwayatPenyakit.value == 'Lainnya') {
      riwayatPenyakitController.text = rPenyakit;
    } else {
      riwayatPenyakit.value = rPenyakit;
    }
    if (riwayatPenyakit.value == 'Lainnya') {
      riwayatPenyakitKeluargaController.text = rPenyakitKeluarga;
    } else {
      riwayatPenyakitKeluarga.value = rPenyakitKeluarga;
    }
    if (riwayatPrilakuBeresiko.value == 'Lainnya') {
      riwayatPrilakuBeresikoController.text = rPrilakuBeresiko;
    } else {
      riwayatPrilakuBeresiko.value = rPrilakuBeresiko;
    }

    bbSebelumHamilController.text = bbSebelumHamil.toString();
    tBController.text = tB.toString();
    iMTController.text = iMT.toString();
    kehamilanController.text = kehamilan.toString();
    keguguranController.text = keguguran.toString();
    persalinanController.text = persalinan.toString();
    anakHidupController.text = anakHidup.toString();
  }

  add(BuildContext context) async {
    if (riwayatKomplikasiKehamilandanPersalinanSebelumnya.value.isNotEmpty &&
        riwayatPenyakit.value.isNotEmpty &&
        riwayatPenyakitKeluarga.value.isNotEmpty &&
        riwayatPrilakuBeresiko.value.isNotEmpty &&
        hariPertamaHaidTerakhirController.text.isNotEmpty &&
        hariPerkiraanLahirController.text.isNotEmpty &&
        bbSebelumHamilController.text.isNotEmpty &&
        tBController.text.isNotEmpty &&
        iMTController.text.isNotEmpty &&
        kehamilanController.text.isNotEmpty &&
        keguguranController.text.isNotEmpty &&
        persalinanController.text.isNotEmpty &&
        anakHidupController.text.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;
      await db.insert(
        'tbl_kehamilan',
        {
          "hariPertamaHaidTerakhir": hariPertamaHaidTerakhirController.text,
          "hariPerkiraanLahir": hariPerkiraanLahirController.text,
          "riwayatKomplikasiKehamilandanPersalinanSebelumnya":
              riwayatKomplikasiKehamilandanPersalinanSebelumnya.value,
          "riwayatPenyakit": riwayatPenyakit.value == 'Lainnya'
              ? riwayatPenyakitController.text
              : riwayatPenyakit.value,
          "riwayatPenyakitKeluarga": riwayatPenyakitKeluarga.value == 'Lainnya'
              ? riwayatPenyakitKeluargaController.text
              : riwayatPenyakitKeluarga.value,
          "riwayatPerilakuBerisiko": riwayatPrilakuBeresiko.value == 'Lainnya'
              ? riwayatPrilakuBeresikoController.text
              : riwayatPrilakuBeresiko.value,
          "bbSebelumHamil": bbSebelumHamilController.text,
          "TB": tBController.text,
          "IMT": iMTController.text,
          "kehamilan": kehamilanController.text,
          "persalinan": persalinanController.text,
          "keguguran": keguguranController.text,
          "anakHidup": anakHidupController.text,
          "idPasien": await PrefPasien.readIDPasien(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      isLoading.value = false;

      CustomSnackBar.showToast(context, "Berhasil disimpan");

      await kehamilanListC.getAll();
      Get.back();
      clear();
    } else {
      CustomSnackBar.showToast(context, "Inputan belum lengkap");
    }
  }

  clear() {
    PrefKehamilan.clearAll();
    hariPertamaHaidTerakhirController.text = '';
    hariPerkiraanLahirController.text = '';
    riwayatKomplikasiKehamilandanPersalinanSebelumnya.value = '';
    riwayatPenyakit.value = '';
    riwayatPenyakitController.text = '';
    riwayatPenyakitKeluarga.value = '';
    riwayatPenyakitKeluargaController.text = '';
    riwayatPrilakuBeresiko.value = '';
    riwayatPrilakuBeresikoController.text = '';
    bbSebelumHamilController.text = '0';
    tBController.text = '0';
    iMTController.text = '0';
    kehamilanController.text = '0';
    persalinanController.text = '0';
    keguguranController.text = '0';
    anakHidupController.text = '0';
  }
}
