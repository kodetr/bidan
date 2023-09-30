import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/shared/pref_persalinan.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

// share pref persalinan harus diubah karenakan sama key sama form pemantauan
class PersalinanController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;

  final idPasienController = TextEditingController();
  final namaIbuController = TextEditingController();
  final tekananDarahSisController = TextEditingController();
  final tekananDarahDiasController = TextEditingController();
  final suhuController = TextEditingController();
  final nadiController = TextEditingController();
  final respiratoryRateController = TextEditingController();
  final usiaKehamilanController = TextEditingController();
  final usiaKehamilanMenurutHPHTController = TextEditingController();
  final tinggiFundusUteriController = TextEditingController();
  final detakJantungController = TextEditingController();
  final presentasiController = TextEditingController();
  final keadaanBayiController = TextEditingController();
  final keadaanIbuController = TextEditingController();
  final pilihPenolongPersalinanController = TextEditingController();
  final namaPenolongPersalinanController = TextEditingController();
  final tanggalPersalinanController = TextEditingController();
  final jamPersalinanController = TextEditingController();
  final pemeriksaanPersalinanIbuController = TextEditingController();
  final manajemenAktifKala3Controller = TextEditingController();
  final iMDController = TextEditingController();
  final komplikasi1Controller = TextEditingController();
  final komplikasi2Controller = TextEditingController();
  final identitasBayiController = TextEditingController();
  final bBSaatLahirController = TextEditingController();
  final pBSaatLahirController = TextEditingController();
  final komplikasiPersalinanController = TextEditingController();
  final nifasController = TextEditingController();
  final kesimpulanController = TextEditingController();

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    var idPasien = await PrefPersalinan.readIDPasien();
    var namaIbu = await PrefPersalinan.readNamaIbu();
    var tekananDarahSis = await PrefPersalinan.readTekananDarahSis();
    var tekananDarahDias = await PrefPersalinan.readTekananDarahDias();
    var suhu = await PrefPersalinan.readSuhu();
    var nadi = await PrefPersalinan.readNadi();
    var respiratoryRate = await PrefPersalinan.readRespiratoryRate();
    var usiaKehamilan = await PrefPersalinan.readUsiaKehamilan();
    var usiaKehamilanMenurutHPHT =
        await PrefPersalinan.readUsiaKehamilanMenurutHPHT();
    var tinggiFundusUteri = await PrefPersalinan.readTinggiFundusUteri();
    var detakJantung = await PrefPersalinan.readDetakJantung();
    var presentasi = await PrefPersalinan.readPresentasi();
    var keadaanBayi = await PrefPersalinan.readKeadaanBayi();
    var keadaanIbu = await PrefPersalinan.readKeadaanIbu();
    var pilihPenolongPersalinan =
        await PrefPersalinan.readPilihPenolongPersalinan();
    var namaPenolongPersalinan =
        await PrefPersalinan.readNamaPenolongPersalinan();
    var tanggalPersalinan = await PrefPersalinan.readTanggalPersalinan();
    var jamPersalinan = await PrefPersalinan.readJamPersalinan();
    var pemeriksaanPersalinanIbu =
        await PrefPersalinan.readPemeriksaanPersalinanIbu();
    var manajemenAktifKala3 = await PrefPersalinan.readManajemenAktifKala3();
    var iMD = await PrefPersalinan.readIMD();
    var komplikasi1 = await PrefPersalinan.readKomplikasi1();
    var komplikasi2 = await PrefPersalinan.readKomplikasi2();
    var identitasBayi = await PrefPersalinan.readIdentitasBayi();
    var bBSaatLahir = await PrefPersalinan.readBBSaatLahir();
    var pBSaatLahir = await PrefPersalinan.readPBSaatLahir();
    var komplikasiPersalinan = await PrefPersalinan.readKomplikasiPersalinan();
    var nifas = await PrefPersalinan.readNifas();
    var kesimpulan = await PrefPersalinan.readKesimpulan();

    idPasienController.text = idPasien.toString();
    namaIbuController.text = namaIbu;
    tekananDarahSisController.text = tekananDarahSis.toString();
    tekananDarahDiasController.text = tekananDarahDias.toString();
    suhuController.text = suhu.toString();
    nadiController.text = nadi.toString();
    respiratoryRateController.text = respiratoryRate.toString();
    usiaKehamilanController.text = usiaKehamilan;
    usiaKehamilanMenurutHPHTController.text =
        usiaKehamilanMenurutHPHT.toString();
    tinggiFundusUteriController.text = tinggiFundusUteri.toString();
    detakJantungController.text = detakJantung.toString();
    presentasiController.text = presentasi;
    keadaanBayiController.text = keadaanBayi;
    keadaanIbuController.text = keadaanIbu;
    pilihPenolongPersalinanController.text = pilihPenolongPersalinan;
    namaPenolongPersalinanController.text = namaPenolongPersalinan;
    tanggalPersalinanController.text = tanggalPersalinan;
    jamPersalinanController.text = jamPersalinan;
    pemeriksaanPersalinanIbuController.text = pemeriksaanPersalinanIbu;
    manajemenAktifKala3Controller.text = manajemenAktifKala3;
    iMDController.text = iMD;
    komplikasi1Controller.text = komplikasi1;
    komplikasi2Controller.text = komplikasi2;
    identitasBayiController.text = identitasBayi;
    bBSaatLahirController.text = bBSaatLahir.toString();
    pBSaatLahirController.text = pBSaatLahir.toString();
    komplikasiPersalinanController.text = komplikasiPersalinan;
    nifasController.text = nifas;
    kesimpulanController.text = kesimpulan;
  }

  add(BuildContext context) async {
    if (tekananDarahDiasController.text.isNotEmpty &&
        suhuController.text.isNotEmpty &&
        nadiController.text.isNotEmpty &&
        respiratoryRateController.text.isNotEmpty &&
        usiaKehamilanController.text.isNotEmpty &&
        usiaKehamilanMenurutHPHTController.text.isNotEmpty &&
        tinggiFundusUteriController.text.isNotEmpty &&
        detakJantungController.text.isNotEmpty &&
        presentasiController.text.isNotEmpty &&
        keadaanBayiController.text.isNotEmpty &&
        keadaanIbuController.text.isNotEmpty &&
        pilihPenolongPersalinanController.text.isNotEmpty &&
        namaPenolongPersalinanController.text.isNotEmpty &&
        tanggalPersalinanController.text.isNotEmpty &&
        jamPersalinanController.text.isNotEmpty &&
        pemeriksaanPersalinanIbuController.text.isNotEmpty &&
        manajemenAktifKala3Controller.text.isNotEmpty &&
        iMDController.text.isNotEmpty &&
        komplikasi1Controller.text.isNotEmpty &&
        komplikasi2Controller.text.isNotEmpty &&
        identitasBayiController.text.isNotEmpty &&
        bBSaatLahirController.text.isNotEmpty &&
        pBSaatLahirController.text.isNotEmpty &&
        nifasController.text.isNotEmpty &&
        komplikasiPersalinanController.text.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;
      await db.insert(
        'tbl_persalinan',
        {
          "idPasien": idPasienController.text,
          "namaIbu": namaIbuController.text,
          "tekananDarahSis": tekananDarahSisController.text,
          "tekananDarahDias": tekananDarahDiasController.text,
          "suhu": suhuController.text,
          "nadi": nadiController.text,
          "respiratoryRate": respiratoryRateController.text,
          "usiaKehamilan": usiaKehamilanController.text,
          "usiaKehamilanMenurutHPHT": usiaKehamilanMenurutHPHTController.text,
          "tinggiFundusUteri": tinggiFundusUteriController.text,
          "detakJantung": detakJantungController.text,
          "presentasi": presentasiController.text,
          "keadaanBayi": keadaanBayiController.text,
          "keadaanIbu": keadaanIbuController.text,
          "pilihPenolongPersalinan": pilihPenolongPersalinanController.text,
          "namaPenolongPersalinan": namaPenolongPersalinanController.text,
          "tanggalPersalinan": tanggalPersalinanController.text,
          "jamPersalinan": jamPersalinanController.text,
          "pemeriksaanPersalinanIbu": pemeriksaanPersalinanIbuController.text,
          "manajemenAktifKala3": manajemenAktifKala3Controller.text,
          "iMD": iMDController.text,
          "komplikasi1": komplikasi1Controller.text,
          "komplikasi2": komplikasi2Controller.text,
          "identitasBayi": identitasBayiController.text,
          "bBSaatLahir": bBSaatLahirController.text,
          "pBSaatLahir": pBSaatLahirController.text,
          "komplikasiPersalinan": komplikasiPersalinanController.text,
          "nifas": nifasController.text,
          "kesimpulan": kesimpulanController.text,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
      isLoading.value = false;

      CustomSnackBar.showToast(context, "Berhasil disimpan");

      clear();

      // await pasienListC.getAll();
      Get.back();
    } else {
      CustomSnackBar.showToast(context, "Inputan belum lengkap");
    }
  }

  clear() {
    PrefPersalinan.clearAll();
    idPasienController.text = '';
    namaIbuController.text = '';
    tekananDarahSisController.text = '';
    tekananDarahDiasController.text = '';
    suhuController.text = '';
    nadiController.text = '';
    respiratoryRateController.text = '';
    usiaKehamilanController.text = '';
    usiaKehamilanMenurutHPHTController.text = '';
    tinggiFundusUteriController.text = '';
    detakJantungController.text = '';
    presentasiController.text = '';
    keadaanBayiController.text = '';
    keadaanIbuController.text = '';
    pilihPenolongPersalinanController.text = '';
    namaPenolongPersalinanController.text = '';
    tanggalPersalinanController.text = '';
    jamPersalinanController.text = '';
    pemeriksaanPersalinanIbuController.text = '';
    manajemenAktifKala3Controller.text = '';
    iMDController.text = '';
    komplikasi1Controller.text = '';
    komplikasi2Controller.text = '';
    identitasBayiController.text = '';
    bBSaatLahirController.text = '';
    pBSaatLahirController.text = '';
    komplikasiPersalinanController.text = '';
    nifasController.text = '';
    kesimpulanController.text = '';
  }
}
