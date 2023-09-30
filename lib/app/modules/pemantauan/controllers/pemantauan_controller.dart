import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/shared/pref_formulir_pemantauan.dart';
import 'package:bidan/app/shared/pref_pasien.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:intl/intl.dart';

class PemantauanController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;

  final idIbuController = TextEditingController();
  final namaIbuController = TextEditingController();
  final hPHTController = TextEditingController();
  final hPLController = TextEditingController();
  final usiaKehamilanController = TextEditingController();
  final trimesterController = TextEditingController();
  RxString kunjungan = ''.obs;
  final tanggalANCController = TextEditingController();
  RxString diperiksaOleh = ''.obs;
  final namaPemeriksaController = TextEditingController();
  final bBSekarangController = TextEditingController();
  final statusGiziController = TextEditingController();
  RxString dataPemeriksaanFisik = ''.obs;
  final nadiController = TextEditingController();
  final respiratoryRateController = TextEditingController();
  final suhuBadanController = TextEditingController();
  final tekananDarahSisController = TextEditingController();
  final tekananDarahDiasController = TextEditingController();
  final mapController = TextEditingController();
  final dataPemeriksaanKehamilanController = TextEditingController();
  final tinggiFundusUteriController = TextEditingController();
  final jumlahJaninController = TextEditingController();
  RxString komplikasiKehamilanSaatIni = ''.obs;
  final dilakukanPemeriksaanHBController = TextEditingController();
  final dilakukanPemeriksaanProteinUrinController = TextEditingController();
  final dilakukanPemeriksaanReduksiGulaDarahController =
      TextEditingController();

  // final dilakukanPemeriksaanHIVController = TextEditingController();
  // final dilakukanPemeriksaanSifilisController = TextEditingController();
  // final dilakukanPeeriksaanHBsAgController = TextEditingController();
  // final dilakukanPemeriksaanMalariaController = TextEditingController();
  // final dilakukanPemeriksaanTBCController = TextEditingController();

  final uSGController = TextEditingController();
  final diagnosaController = TextEditingController();
  final faktorRisikoPreeklampsiaController = TextEditingController();
  final faktorRisikoKehamilanController = TextEditingController();
  final kunjunganUlangController = TextEditingController();
  final kesimpulanController = TextEditingController();

  final RxList<String> HIV = ["+", "-"].obs;
  final RxList<String> Sifilis = ["+", "-"].obs;
  final RxList<String> HBsAg = ["+", "-"].obs;
  final RxList<String> Malaria = ["+", "-"].obs;
  final RxList<String> TBC = ["+", "-"].obs;
  RxString selectRadioHIV = ''.obs;
  RxString selectRadioSifilis = ''.obs;
  RxString selectRadioHBsAg = ''.obs;
  RxString selectRadioMalaria = ''.obs;
  RxString selectRadioTBC = ''.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    // Pasien pasein = Get.arguments;

    // var idIbu = await PrefFormulirPemantauan.readIDIbu();
    // var namaIbu = await PrefFormulirPemantauan.readNamaIbu();
    var hPHT = await PrefFormulirPemantauan.readHPHT();
    var hPL = await PrefFormulirPemantauan.readHPL();
    var usiaKehamilan = await PrefFormulirPemantauan.readUsiaKehamilan();
    var trimester = await PrefFormulirPemantauan.readTrimester();
    var kun = await PrefFormulirPemantauan.readKunjungan();
    var tanggalANC = await PrefFormulirPemantauan.readTanggalANC();
    var dipOleh = await PrefFormulirPemantauan.readDiperiksaOleh();
    var namaPemeriksa = await PrefFormulirPemantauan.readNamaPemeriksa();
    var bBSekarang = await PrefFormulirPemantauan.readBBSekarang();
    var statusGizi = await PrefFormulirPemantauan.readStatusGizi();
    var dPemeriksaanFisik =
        await PrefFormulirPemantauan.readDataPemeriksaanFisik();
    var nadi = await PrefFormulirPemantauan.readNadi();
    var respiratoryRate = await PrefFormulirPemantauan.readRespiratoryRate();
    var suhuBadan = await PrefFormulirPemantauan.readSuhuBadan();
    var tekananDarahSis = await PrefFormulirPemantauan.readTekananDarahSis();
    var tekananDarahDias = await PrefFormulirPemantauan.readTekananDarahDias();
    var map = await PrefFormulirPemantauan.readMap();
    var dataPemeriksaanKehamilan =
        await PrefFormulirPemantauan.readDataPemeriksaanKehamilan();
    var tinggiFundusUteri =
        await PrefFormulirPemantauan.readTinggiFundusUteri();
    var jumlahJanin = await PrefFormulirPemantauan.readJumlahJanin();
    var kKehamilanSaatIni =
        await PrefFormulirPemantauan.readKomplikasiKehamilanSaatIni();
    var dilakukanPemeriksaanHB =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanHB();
    var dilakukanPemeriksaanProteinUrin =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanProteinUrin();
    var dilakukanPemeriksaanReduksiGulaDarah =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanReduksiGulaDarah();
    var dilakukanPemeriksaanHIV =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanHIV();
    var dilakukanPemeriksaanSifilis =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanSifilis();
    var dilakukanPeeriksaanHBsAg =
        await PrefFormulirPemantauan.readDilakukanPeeriksaanHBsAg();
    var dilakukanPemeriksaanMalaria =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanMalaria();
    var dilakukanPemeriksaanTBC =
        await PrefFormulirPemantauan.readDilakukanPemeriksaanTBC();
    var uSG = await PrefFormulirPemantauan.readUSG();
    var diagnosa = await PrefFormulirPemantauan.readDiagnosa();
    var faktorRisikoPreeklampsia =
        await PrefFormulirPemantauan.readFaktorRisikoPreeklampsia();
    var faktorRisikoKehamilan =
        await PrefFormulirPemantauan.readFaktorRisikoKehamilan();
    var kunjunganUlang = await PrefFormulirPemantauan.readKunjunganUlang();
    var kesimpulan = await PrefFormulirPemantauan.readKesimpulan();

//      Belum Dikerjakan
//     -----------------------------------
    // idIbuController.text = SH.nomorRekamMedis.toString();
    // namaIbuController.text = pasein.namaIbu.toString();

    hPHTController.text = hPHT;
    hPLController.text = hPL;
    usiaKehamilanController.text = usiaKehamilan;
    trimesterController.text = trimester;
    kunjungan.value = kun;
    tanggalANCController.text = tanggalANC;
    diperiksaOleh.value = dipOleh;
    namaPemeriksaController.text = namaPemeriksa;
    bBSekarangController.text = bBSekarang.toString();
    statusGiziController.text = statusGizi.toString();
    dataPemeriksaanFisik.value = dPemeriksaanFisik;
    nadiController.text = nadi.toString();
    respiratoryRateController.text = respiratoryRate.toString();
    suhuBadanController.text = suhuBadan.toString();
    tekananDarahSisController.text = tekananDarahSis.toString();
    tekananDarahDiasController.text = tekananDarahDias.toString();
    mapController.text = map.toString();
    dataPemeriksaanKehamilanController.text = dataPemeriksaanKehamilan;
    tinggiFundusUteriController.text = tinggiFundusUteri.toString();
    jumlahJaninController.text = jumlahJanin.toString();
    komplikasiKehamilanSaatIni.value = kKehamilanSaatIni;
    dilakukanPemeriksaanHBController.text = dilakukanPemeriksaanHB.toString();
    dilakukanPemeriksaanProteinUrinController.text =
        dilakukanPemeriksaanProteinUrin;
    dilakukanPemeriksaanReduksiGulaDarahController.text =
        dilakukanPemeriksaanReduksiGulaDarah.toString();

    // dilakukanPemeriksaanHIVController.text = dilakukanPemeriksaanHIV;
    selectRadioHIV.value = dilakukanPemeriksaanHIV;
    selectRadioSifilis.value = dilakukanPemeriksaanSifilis;
    selectRadioHBsAg.value = dilakukanPeeriksaanHBsAg;
    selectRadioMalaria.value = dilakukanPemeriksaanMalaria;
    selectRadioTBC.value = dilakukanPemeriksaanTBC;
    // dilakukanPemeriksaanSifilisController.text = dilakukanPemeriksaanSifilis;
    // dilakukanPeeriksaanHBsAgController.text = dilakukanPeeriksaanHBsAg;
    // dilakukanPemeriksaanMalariaController.text = dilakukanPemeriksaanMalaria;
    // dilakukanPemeriksaanTBCController.text = dilakukanPemeriksaanTBC;

    uSGController.text = uSG;
    diagnosaController.text = diagnosa;
    faktorRisikoPreeklampsiaController.text = faktorRisikoPreeklampsia;
    faktorRisikoKehamilanController.text = faktorRisikoKehamilan;
    kunjunganUlangController.text = kunjunganUlang;
    kesimpulanController.text = kesimpulan;

    await getDataPasiendanKehamilan();
    await usiaKehamilandanTrimester();
  }

  add(BuildContext context) async {
    if (kunjungan.value.isNotEmpty &&
        tanggalANCController.text.isNotEmpty &&
        diperiksaOleh.value.isNotEmpty &&
        namaPemeriksaController.text.isNotEmpty &&
        bBSekarangController.text.isNotEmpty &&
        statusGiziController.text.isNotEmpty &&
        dataPemeriksaanFisik.value.isNotEmpty &&
        nadiController.text.isNotEmpty &&
        respiratoryRateController.text.isNotEmpty &&
        suhuBadanController.text.isNotEmpty &&
        tekananDarahSisController.text.isNotEmpty &&
        tekananDarahDiasController.text.isNotEmpty &&
        mapController.text.isNotEmpty &&
        dataPemeriksaanKehamilanController.text.isNotEmpty &&
        tinggiFundusUteriController.text.isNotEmpty &&
        jumlahJaninController.text.isNotEmpty &&
        komplikasiKehamilanSaatIni.isNotEmpty &&
        dilakukanPemeriksaanHBController.text.isNotEmpty &&
        dilakukanPemeriksaanProteinUrinController.text.isNotEmpty &&
        dilakukanPemeriksaanReduksiGulaDarahController.text.isNotEmpty &&
        selectRadioHIV.value.isNotEmpty &&
        selectRadioSifilis.value.isNotEmpty &&
        selectRadioHBsAg.value.isNotEmpty &&
        selectRadioMalaria.value.isNotEmpty &&
        selectRadioTBC.value.isNotEmpty &&
        uSGController.text.isNotEmpty &&
        diagnosaController.text.isNotEmpty &&
        faktorRisikoPreeklampsiaController.text.isNotEmpty &&
        faktorRisikoKehamilanController.text.isNotEmpty &&
        kunjunganUlangController.text.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;
      await db.insert(
        'tbl_form_pemantauan',
        {
          "idIbu": idIbuController.text,
          "namaIbu": namaIbuController.text,
          "hPHT": hPHTController.text,
          "hPL": hPLController.text,
          "usiaKehamilan": usiaKehamilanController.text,
          "trimester": trimesterController.text,
          "kunjungan": kunjungan.value,
          "tanggalANC": tanggalANCController.text,
          "diperiksaOleh": diperiksaOleh.value,
          "namaPemeriksa": namaPemeriksaController.text,
          "bBSekarang": bBSekarangController.text,
          "statusGizi": statusGiziController.text,
          "dataPemeriksaanFisik": dataPemeriksaanFisik.value,
          "nadi": nadiController.text,
          "respiratoryRate": respiratoryRateController.text,
          "suhuBadan": suhuBadanController.text,
          "tekananDarahSis": tekananDarahSisController.text,
          "tekananDarahDias": tekananDarahDiasController.text,
          "map": mapController.text,
          "dataPemeriksaanKehamilan": dataPemeriksaanKehamilanController.text,
          "tinggiFundusUteri": tinggiFundusUteriController.text,
          "jumlahJanin": jumlahJaninController.text,
          "komplikasiKehamilanSaatIni": komplikasiKehamilanSaatIni.value,
          "dilakukanPemeriksaanHB": dilakukanPemeriksaanHBController.text,
          "dilakukanPemeriksaanProteinUrin":
              dilakukanPemeriksaanProteinUrinController.text,
          "dilakukanPemeriksaanReduksiGulaDarah":
              dilakukanPemeriksaanReduksiGulaDarahController.text,
          "dilakukanPemeriksaanHIV": selectRadioHIV.value,
          "dilakukanPemeriksaanSifilis": selectRadioSifilis.value,
          "dilakukanPeeriksaanHBsAg": selectRadioHBsAg.value,
          "dilakukanPemeriksaanMalaria": selectRadioMalaria.value,
          "dilakukanPemeriksaanTBC": selectRadioTBC,
          "uSG": uSGController.text,
          "diagnosa": diagnosaController.text,
          "faktorRisikoPreeklampsia": faktorRisikoPreeklampsiaController.text,
          "faktorRisikoKehamilan": faktorRisikoKehamilanController.text,
          "kunjunganUlang": kunjunganUlangController.text,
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

  Future<void> getDataPasiendanKehamilan() async {
    Database db = await database.db;

    List<Map<String, dynamic>> resultPasien = await db.query(
      'tbl_pasien',
      where: 'nomorRekamMedis=?',
      whereArgs: [await PrefPasien.readIDPasien()],
    );

    List<Map<String, dynamic>> resultKehamilan = await db.query(
      'tbl_kehamilan',
      where: 'idPasien=?',
      whereArgs: [await PrefPasien.readIDPasien()],
    );

    for (var element in resultPasien) {
      idIbuController.text = element['nomorRekamMedis'].toString();
      namaIbuController.text = element['namaIbu'];
    }

    for (var element in resultKehamilan) {
      hPHTController.text = element['hariPertamaHaidTerakhir'];
      hPLController.text = element['hariPerkiraanLahir'];
    }
  }

  Future<void> usiaKehamilandanTrimester() async {
    if (hPHTController.text.isNotEmpty) {
      try {
        DateFormat inputFormat = DateFormat("dd MMMM yyyy");
        DateFormat outputFormat = DateFormat("yyyy-MM-dd");
        DateTime dateTimeHPHT = inputFormat.parse(hPHTController.text);
        String tanggalOutputHPHT = outputFormat.format(dateTimeHPHT);
        DateTime hphtDate = DateTime.parse(tanggalOutputHPHT);
        // Menghitung selisih hari antara HPHT dan HPL
        Duration selisih = DateTime.now().difference(hphtDate);
        // Menghitung usia kehamilan dalam minggu dan hari
        int minggu = selisih.inDays ~/ 7;
        // int hari = selisih.inDays % 7;
        usiaKehamilanController.text = minggu.toString();
        // print("Usia kehamilan: $minggu minggu $hari hari");

        if (minggu >= 0 && minggu <= 12) {
          trimesterController.text = 'Trimester 1';
        } else if (minggu >= 13 && minggu <= 27) {
          trimesterController.text = 'Trimester 2';
        } else if (minggu >= 28 && minggu <= 42) {
          trimesterController.text = 'Trimester 3';
        }
      } catch (e) {
        print("Format tanggal tidak valid.");
      }
    }
  }

  onClickRadioHIV(value) {
    selectRadioHIV.value = value;
    PrefFormulirPemantauan.saveDilakukanPemeriksaanHIV(value);
    update();
  }

  onClickRadioSifilis(value) {
    selectRadioSifilis.value = value;
    PrefFormulirPemantauan.saveDilakukanPemeriksaanSifilis(value);
    update();
  }

  onClickRadioHBsAg(value) {
    selectRadioHBsAg.value = value;
    PrefFormulirPemantauan.saveDilakukanPeeriksaanHBsAg(value);
    update();
  }

  onClickRadioMalaria(value) {
    selectRadioMalaria.value = value;
    PrefFormulirPemantauan.saveDilakukanPemeriksaanMalaria(value);
    update();
  }

  onClickRadioTBC(value) {
    selectRadioTBC.value = value;
    PrefFormulirPemantauan.saveDilakukanPemeriksaanTBC(value);
    update();
  }

  clear() {
    PrefFormulirPemantauan.clearAll();
    idIbuController.text = '';
    namaIbuController.text = '';
    hPHTController.text = '';
    hPLController.text = '';
    usiaKehamilanController.text = '';
    trimesterController.text = '';
    kunjungan.value = '';
    tanggalANCController.text = '';
    diperiksaOleh.value = '';
    namaPemeriksaController.text = '';
    bBSekarangController.text = '';
    statusGiziController.text = '';
    dataPemeriksaanFisik.value = '';
    nadiController.text = '';
    respiratoryRateController.text = '';
    suhuBadanController.text = '';
    tekananDarahSisController.text = '';
    tekananDarahDiasController.text = '';
    mapController.text = '';
    dataPemeriksaanKehamilanController.text = '';
    tinggiFundusUteriController.text = '';
    jumlahJaninController.text = '';
    komplikasiKehamilanSaatIni.value = '';
    dilakukanPemeriksaanHBController.text = '';
    dilakukanPemeriksaanProteinUrinController.text = '';
    dilakukanPemeriksaanReduksiGulaDarahController.text = '';

    selectRadioHIV.value = '';
    selectRadioSifilis.value = '';
    selectRadioHBsAg.value = '';
    selectRadioMalaria.value = '';
    selectRadioTBC.value = '';

    uSGController.text = '';
    diagnosaController.text = '';
    faktorRisikoPreeklampsiaController.text = '';
    faktorRisikoKehamilanController.text = '';
    kunjunganUlangController.text = '';
  }
}
