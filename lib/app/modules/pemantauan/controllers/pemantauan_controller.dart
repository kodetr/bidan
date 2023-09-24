import 'package:bidan/app/data/db/db_manager.dart';
import 'package:bidan/app/shared/pref_formulir_pemantauan.dart';
import 'package:bidan/app/shared/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class PemantauanController extends GetxController {
  DatabaseManager database = DatabaseManager.instance;

  RxBool isLoading = false.obs;

  final idIbuController = TextEditingController();
  final namaIbuController = TextEditingController();
  final hPHTController = TextEditingController();
  final hPLController = TextEditingController();
  final usiaKehamilanController = TextEditingController();
  final trimesterController = TextEditingController();
  final kunjunganController = TextEditingController();
  final tanggalANCController = TextEditingController();
  final diperiksaOlehController = TextEditingController();
  final namaPemeriksaController = TextEditingController();
  final bBSekarangController = TextEditingController();
  final statusGiziController = TextEditingController();
  final dataPemeriksaanFisikController = TextEditingController();
  final nadiController = TextEditingController();
  final respiratoryRateController = TextEditingController();
  final suhuBadanController = TextEditingController();
  final tekananDarahSisController = TextEditingController();
  final tekananDarahDiasController = TextEditingController();
  final mapController = TextEditingController();
  final dataPemeriksaanKehamilanController = TextEditingController();
  final tinggiFundusUteriController = TextEditingController();
  final jumlahJaninController = TextEditingController();
  final komplikasiKehamilanSaatIniController = TextEditingController();
  final dilakukanPemeriksaanHBController = TextEditingController();
  final dilakukanPemeriksaanProteinUrinController = TextEditingController();
  final dilakukanPemeriksaanReduksiGulaDarahController =
      TextEditingController();
  final dilakukanPemeriksaanHIVController = TextEditingController();
  final dilakukanPemeriksaanSifilisController = TextEditingController();
  final dilakukanPeeriksaanHBsAgController = TextEditingController();
  final dilakukanPemeriksaanMalariaController = TextEditingController();
  final dilakukanPemeriksaanTBCController = TextEditingController();
  final uSGController = TextEditingController();
  final diagnosaController = TextEditingController();
  final faktorRisikoPreeklampsiaController = TextEditingController();
  final faktorRisikoKehamilanController = TextEditingController();
  final kunjunganUlangController = TextEditingController();
  final kesimpulanController = TextEditingController();

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    var idIbu = await PrefFormulirPemantauan.readIDIbu();
    var namaIbu = await PrefFormulirPemantauan.readNamaIbu();
    var hPHT = await PrefFormulirPemantauan.readHPHT();
    var hPL = await PrefFormulirPemantauan.readHPL();
    var usiaKehamilan = await PrefFormulirPemantauan.readUsiaKehamilan();
    var trimester = await PrefFormulirPemantauan.readTrimester();
    var kunjungan = await PrefFormulirPemantauan.readKunjungan();
    var tanggalANC = await PrefFormulirPemantauan.readTanggalANC();
    var diperiksaOleh = await PrefFormulirPemantauan.readDiperiksaOleh();
    var namaPemeriksa = await PrefFormulirPemantauan.readNamaPemeriksa();
    var bBSekarang = await PrefFormulirPemantauan.readBBSekarang();
    var statusGizi = await PrefFormulirPemantauan.readStatusGizi();
    var dataPemeriksaanFisik =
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
    var komplikasiKehamilanSaatIni =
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

    idIbuController.text = idIbu.toString();
    namaIbuController.text = namaIbu;
    hPHTController.text = hPHT;
    hPLController.text = hPL;
    usiaKehamilanController.text = usiaKehamilan;
    trimesterController.text = trimester;
    kunjunganController.text = kunjungan;
    tanggalANCController.text = tanggalANC;
    diperiksaOlehController.text = diperiksaOleh;
    namaPemeriksaController.text = namaPemeriksa;
    bBSekarangController.text = bBSekarang.toString();
    statusGiziController.text = statusGizi.toString();
    dataPemeriksaanFisikController.text = dataPemeriksaanFisik;
    nadiController.text = nadi.toString();
    respiratoryRateController.text = respiratoryRate.toString();
    suhuBadanController.text = suhuBadan.toString();
    tekananDarahSisController.text = tekananDarahSis.toString();
    tekananDarahDiasController.text = tekananDarahDias.toString();
    mapController.text = map.toString();
    dataPemeriksaanKehamilanController.text = dataPemeriksaanKehamilan;
    tinggiFundusUteriController.text = tinggiFundusUteri.toString();
    jumlahJaninController.text = jumlahJanin.toString();
    komplikasiKehamilanSaatIniController.text = komplikasiKehamilanSaatIni;
    dilakukanPemeriksaanHBController.text = dilakukanPemeriksaanHB.toString();
    dilakukanPemeriksaanProteinUrinController.text =
        dilakukanPemeriksaanProteinUrin;
    dilakukanPemeriksaanReduksiGulaDarahController.text =
        dilakukanPemeriksaanReduksiGulaDarah.toString();
    dilakukanPemeriksaanHIVController.text = dilakukanPemeriksaanHIV;
    dilakukanPemeriksaanSifilisController.text = dilakukanPemeriksaanSifilis;
    dilakukanPeeriksaanHBsAgController.text = dilakukanPeeriksaanHBsAg;
    dilakukanPemeriksaanMalariaController.text = dilakukanPemeriksaanMalaria;
    dilakukanPemeriksaanTBCController.text = dilakukanPemeriksaanTBC;
    uSGController.text = uSG;
    diagnosaController.text = diagnosa;
    faktorRisikoPreeklampsiaController.text = faktorRisikoPreeklampsia;
    faktorRisikoKehamilanController.text = faktorRisikoKehamilan;
    kunjunganUlangController.text = kunjunganUlang;
    kesimpulanController.text = kesimpulan;
  }

  add(BuildContext context) async {
    if (kunjunganController.text.isNotEmpty &&
        tanggalANCController.text.isNotEmpty &&
        diperiksaOlehController.text.isNotEmpty &&
        namaPemeriksaController.text.isNotEmpty &&
        bBSekarangController.text.isNotEmpty &&
        statusGiziController.text.isNotEmpty &&
        dataPemeriksaanFisikController.text.isNotEmpty &&
        nadiController.text.isNotEmpty &&
        respiratoryRateController.text.isNotEmpty &&
        suhuBadanController.text.isNotEmpty &&
        tekananDarahSisController.text.isNotEmpty &&
        tekananDarahDiasController.text.isNotEmpty &&
        mapController.text.isNotEmpty &&
        dataPemeriksaanKehamilanController.text.isNotEmpty &&
        tinggiFundusUteriController.text.isNotEmpty &&
        jumlahJaninController.text.isNotEmpty &&
        komplikasiKehamilanSaatIniController.text.isNotEmpty &&
        dilakukanPemeriksaanHBController.text.isNotEmpty &&
        dilakukanPemeriksaanProteinUrinController.text.isNotEmpty &&
        dilakukanPemeriksaanReduksiGulaDarahController.text.isNotEmpty &&
        dilakukanPemeriksaanHIVController.text.isNotEmpty &&
        dilakukanPemeriksaanSifilisController.text.isNotEmpty &&
        dilakukanPeeriksaanHBsAgController.text.isNotEmpty &&
        dilakukanPemeriksaanMalariaController.text.isNotEmpty &&
        dilakukanPemeriksaanTBCController.text.isNotEmpty &&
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
          "kunjungan": kunjunganController.text,
          "tanggalANC": tanggalANCController.text,
          "diperiksaOleh": diperiksaOlehController.text,
          "namaPemeriksa": namaPemeriksaController.text,
          "bBSekarang": bBSekarangController.text,
          "statusGizi": statusGiziController.text,
          "dataPemeriksaanFisik": dataPemeriksaanFisikController.text,
          "nadi": nadiController.text,
          "respiratoryRate": respiratoryRateController.text,
          "suhuBadan": suhuBadanController.text,
          "tekananDarahSis": tekananDarahSisController.text,
          "tekananDarahDias": tekananDarahDiasController.text,
          "map": mapController.text,
          "dataPemeriksaanKehamilan": dataPemeriksaanKehamilanController.text,
          "tinggiFundusUteri": tinggiFundusUteriController.text,
          "jumlahJanin": jumlahJaninController.text,
          "komplikasiKehamilanSaatIni":
              komplikasiKehamilanSaatIniController.text,
          "dilakukanPemeriksaanHB": dilakukanPemeriksaanHBController.text,
          "dilakukanPemeriksaanProteinUrin":
              dilakukanPemeriksaanProteinUrinController.text,
          "dilakukanPemeriksaanReduksiGulaDarah":
              dilakukanPemeriksaanReduksiGulaDarahController.text,
          "dilakukanPemeriksaanHIV": dilakukanPemeriksaanHIVController.text,
          "dilakukanPemeriksaanSifilis":
              dilakukanPemeriksaanSifilisController.text,
          "dilakukanPeeriksaanHBsAg": dilakukanPeeriksaanHBsAgController.text,
          "dilakukanPemeriksaanMalaria":
              dilakukanPemeriksaanMalariaController.text,
          "dilakukanPemeriksaanTBC": dilakukanPemeriksaanTBCController.text,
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

  clear() {
    PrefFormulirPemantauan.clearAll();
    idIbuController.text = '';
    namaIbuController.text = '';
    hPHTController.text = '';
    hPLController.text = '';
    usiaKehamilanController.text = '';
    trimesterController.text = '';
    kunjunganController.text = '';
    tanggalANCController.text = '';
    diperiksaOlehController.text = '';
    namaPemeriksaController.text = '';
    bBSekarangController.text = '';
    statusGiziController.text = '';
    dataPemeriksaanFisikController.text = '';
    nadiController.text = '';
    respiratoryRateController.text = '';
    suhuBadanController.text = '';
    tekananDarahSisController.text = '';
    tekananDarahDiasController.text = '';
    mapController.text = '';
    dataPemeriksaanKehamilanController.text = '';
    tinggiFundusUteriController.text = '';
    jumlahJaninController.text = '';
    komplikasiKehamilanSaatIniController.text = '';
    dilakukanPemeriksaanHBController.text = '';
    dilakukanPemeriksaanProteinUrinController.text = '';
    dilakukanPemeriksaanReduksiGulaDarahController.text = '';
    dilakukanPemeriksaanHIVController.text = '';
    dilakukanPemeriksaanSifilisController.text = '';
    dilakukanPeeriksaanHBsAgController.text = '';
    dilakukanPemeriksaanMalariaController.text = '';
    dilakukanPemeriksaanTBCController.text = '';
    uSGController.text = '';
    diagnosaController.text = '';
    faktorRisikoPreeklampsiaController.text = '';
    faktorRisikoKehamilanController.text = '';
    kunjunganUlangController.text = '';
  }
}
