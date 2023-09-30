import 'package:shared_preferences/shared_preferences.dart';

class PrefFormulirPemantauan {
  static saveIDPemantauan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('idPemantauan', input);
  }

  static readIDPemantauan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('idPemantauan') ?? 0;
  }

  static saveIDPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('idPasien', input);
  }

  static readIDPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('idPasien') ?? 0;
  }

  static saveNamaIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaIbu', input);
  }

  static readNamaIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaIbu') ?? '';
  }

  static saveHPHT(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('hPHT', input);
  }

  static readHPHT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('hPHT') ?? '';
  }

  static saveHPL(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('hPL', input);
  }

  static readHPL() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('hPL') ?? '';
  }

  static saveUsiaKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('usiaKehamilan', input);
  }

  static readUsiaKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('usiaKehamilan') ?? '';
  }

  static saveTrimester(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('trimester', input);
  }

  static readTrimester() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('trimester') ?? '';
  }

  static saveKunjungan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('kunjungan', input);
  }

  static readKunjungan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('kunjungan') ?? '';
  }

  static saveTanggalANC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('tanggalANC', input);
  }

  static readTanggalANC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('tanggalANC') ?? '';
  }

  static saveDiperiksaOleh(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('diperiksaOleh', input);
  }

  static readDiperiksaOleh() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('diperiksaOleh') ?? '';
  }

  static saveNamaPemeriksa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaPemeriksa', input);
  }

  static readNamaPemeriksa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaPemeriksa') ?? '';
  }

  static saveBBSekarang(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('bBSekarang', input);
  }

  static readBBSekarang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('bBSekarang') ?? 0;
  }

  static saveStatusGizi(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('statusGizi', input);
  }

  static readStatusGizi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('statusGizi') ?? 0;
  }

  static saveDataPemeriksaanFisik(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dataPemeriksaanFisik', input);
  }

  static readDataPemeriksaanFisik() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dataPemeriksaanFisik') ?? '';
  }

  static saveNadi(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('nadi', input);
  }

  static readNadi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('nadi') ?? 0;
  }

  static saveRespiratoryRate(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('respiratoryRate', input);
  }

  static readRespiratoryRate() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('respiratoryRate') ?? 0;
  }

  static saveSuhuBadan(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('suhuBadan', input);
  }

  static readSuhuBadan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('suhuBadan') ?? 0;
  }

  static saveTekananDarahSis(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('tekananDarahSis', input);
  }

  static readTekananDarahSis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('tekananDarahSis') ?? 0;
  }

  static saveTekananDarahDias(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('tekananDarahDias', input);
  }

  static readTekananDarahDias() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('tekananDarahDias') ?? 0;
  }

  static saveMap(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('map', input);
  }

  static readMap() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('map') ?? 0;
  }

  static saveDataPemeriksaanKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dataPemeriksaanKehamilan', input);
  }

  static readDataPemeriksaanKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dataPemeriksaanKehamilan') ?? '';
  }

  static saveTinggiFundusUteri(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('tinggiFundusUteri', input);
  }

  static readTinggiFundusUteri() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('tinggiFundusUteri') ?? 0;
  }

  static saveJumlahJanin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('jumlahJanin', input);
  }

  static readJumlahJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('jumlahJanin') ?? '';
  }

  static saveKomplikasiKehamilanSaatIni(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('komplikasiKehamilanSaatIni', input);
  }

  static readKomplikasiKehamilanSaatIni() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('komplikasiKehamilanSaatIni') ?? '';
  }

  static saveDilakukanPemeriksaanHB(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('dilakukanPemeriksaanHB', input);
  }

  static readDilakukanPemeriksaanHB() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('dilakukanPemeriksaanHB') ?? 0;
  }

  static saveDilakukanPemeriksaanProteinUrin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPemeriksaanProteinUrin', input);
  }

  static readDilakukanPemeriksaanProteinUrin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPemeriksaanProteinUrin') ?? '';
  }

  static saveDilakukanPemeriksaanReduksiGulaDarah(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('dilakukanPemeriksaanReduksiGulaDarah', input);
  }

  static readDilakukanPemeriksaanReduksiGulaDarah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('dilakukanPemeriksaanReduksiGulaDarah') ?? 0;
  }

  static saveDilakukanPemeriksaanHIV(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPemeriksaanHIV', input);
  }

  static readDilakukanPemeriksaanHIV() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPemeriksaanHIV') ?? '';
  }

  static saveDilakukanPemeriksaanSifilis(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPemeriksaanSifilis', input);
  }

  static readDilakukanPemeriksaanSifilis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPemeriksaanSifilis') ?? '';
  }

  static saveDilakukanPeeriksaanHBsAg(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPeeriksaanHBsAg', input);
  }

  static readDilakukanPeeriksaanHBsAg() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPeeriksaanHBsAg') ?? '';
  }

  static saveDilakukanPemeriksaanMalaria(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPemeriksaanMalaria', input);
  }

  static readDilakukanPemeriksaanMalaria() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPemeriksaanMalaria') ?? '';
  }

  static saveDilakukanPemeriksaanTBC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('dilakukanPemeriksaanTBC', input);
  }

  static readDilakukanPemeriksaanTBC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('dilakukanPemeriksaanTBC') ?? '';
  }

  static saveUSG(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('uSG', input);
  }

  static readUSG() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('uSG') ?? '';
  }

  static saveDiagnosa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('diagnosa', input);
  }

  static readDiagnosa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('diagnosa') ?? '';
  }

  static saveFaktorRisikoPreeklampsia(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('faktorRisikoPreeklampsia', input);
  }

  static readFaktorRisikoPreeklampsia() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('faktorRisikoPreeklampsia') ?? '';
  }

  static saveFaktorRisikoKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('faktorRisikoKehamilan', input);
  }

  static readFaktorRisikoKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('faktorRisikoKehamilan') ?? '';
  }

  static saveKunjunganUlang(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('kunjunganUlang', input);
  }

  static readKunjunganUlang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('kunjunganUlang') ?? '';
  }

  static saveKesimpulan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('kesimpulan', input);
  }

  static readKesimpulan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('kesimpulan') ?? '';
  }

  static clearAll() async {
    saveIDPemantauan(0);
    saveIDPasien(0);
    saveNamaIbu('');
    saveHPHT('');
    saveHPL('');
    saveUsiaKehamilan('');
    saveTrimester('');
    saveKunjungan('');
    saveTanggalANC('');
    saveDiperiksaOleh('');
    saveNamaPemeriksa('');
    saveBBSekarang(0);
    saveStatusGizi(0);
    saveDataPemeriksaanFisik('');
    saveNadi(0);
    saveRespiratoryRate(0);
    saveSuhuBadan(0);
    saveTekananDarahSis(0);
    saveTekananDarahDias(0);
    saveMap(0);
    saveDataPemeriksaanKehamilan('');
    saveTinggiFundusUteri(0);
    saveJumlahJanin('');
    saveKomplikasiKehamilanSaatIni('');
    saveDilakukanPemeriksaanHB(0);
    saveDilakukanPemeriksaanProteinUrin('');
    saveDilakukanPemeriksaanReduksiGulaDarah(0);
    saveDilakukanPemeriksaanHIV('');
    saveDilakukanPemeriksaanSifilis('');
    saveDilakukanPeeriksaanHBsAg('');
    saveDilakukanPemeriksaanMalaria('');
    saveDilakukanPemeriksaanTBC('');
    saveUSG('');
    saveDiagnosa('');
    saveFaktorRisikoPreeklampsia('');
    saveFaktorRisikoKehamilan('');
    saveKunjunganUlang('');
    saveKesimpulan('');
  }
}
