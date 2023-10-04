import 'package:shared_preferences/shared_preferences.dart';

class PrefFormulirPemantauan {
  static saveIDPemantauan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidPemantauan', input);
  }

  static readIDPemantauan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidPemantauan') ?? 0;
  }

  static saveIDPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidPasien', input);
  }

  static readIDPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidPasien') ?? 0;
  }

  static saveNamaIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaIbu', input);
  }

  static readNamaIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaIbu') ?? '';
  }

  static saveHPHT(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('phPHT', input);
  }

  static readHPHT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('phPHT') ?? '';
  }

  static saveHPL(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('phPL', input);
  }

  static readHPL() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('phPL') ?? '';
  }

  static saveUsiaKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pusiaKehamilan', input);
  }

  static readUsiaKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pusiaKehamilan') ?? '';
  }

  static saveTrimester(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptrimester', input);
  }

  static readTrimester() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptrimester') ?? '';
  }

  static saveKunjungan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkunjungan', input);
  }

  static readKunjungan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkunjungan') ?? '';
  }

  static saveTanggalANC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptanggalANC', input);
  }

  static readTanggalANC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptanggalANC') ?? '';
  }

  static saveDiperiksaOleh(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdiperiksaOleh', input);
  }

  static readDiperiksaOleh() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdiperiksaOleh') ?? '';
  }

  static saveNamaPemeriksa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaPemeriksa', input);
  }

  static readNamaPemeriksa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaPemeriksa') ?? '';
  }

  static saveBBSekarang(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pbBSekarang', input);
  }

  static readBBSekarang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pbBSekarang') ?? 0;
  }

  static saveStatusGizi(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('pstatusGizi', input);
  }

  static readStatusGizi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('pstatusGizi') ?? 0;
  }

  static saveDataPemeriksaanFisik(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdataPemeriksaanFisik', input);
  }

  static readDataPemeriksaanFisik() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdataPemeriksaanFisik') ?? '';
  }

  static saveNadi(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pnadi', input);
  }

  static readNadi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pnadi') ?? 0;
  }

  static saveRespiratoryRate(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('prespiratoryRate', input);
  }

  static readRespiratoryRate() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('prespiratoryRate') ?? 0;
  }

  static saveSuhuBadan(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('psuhuBadan', input);
  }

  static readSuhuBadan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('psuhuBadan') ?? 0;
  }

  static saveTekananDarahSis(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptekananDarahSis', input);
  }

  static readTekananDarahSis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptekananDarahSis') ?? 0;
  }

  static saveTekananDarahDias(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptekananDarahDias', input);
  }

  static readTekananDarahDias() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptekananDarahDias') ?? 0;
  }

  static saveMap(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('pmap', input);
  }

  static readMap() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('pmap') ?? 0;
  }

  static saveDataPemeriksaanKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdataPemeriksaanKehamilan', input);
  }

  static readDataPemeriksaanKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdataPemeriksaanKehamilan') ?? '';
  }

  static saveTinggiFundusUteri(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptinggiFundusUteri', input);
  }

  static readTinggiFundusUteri() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptinggiFundusUteri') ?? 0;
  }

  static saveJumlahJanin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pjumlahJanin', input);
  }

  static readJumlahJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pjumlahJanin') ?? '';
  }

  static saveKomplikasiKehamilanSaatIni(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkomplikasiKehamilanSaatIni', input);
  }

  static readKomplikasiKehamilanSaatIni() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkomplikasiKehamilanSaatIni') ?? '';
  }

  static saveDilakukanPemeriksaanHB(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pdilakukanPemeriksaanHB', input);
  }

  static readDilakukanPemeriksaanHB() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pdilakukanPemeriksaanHB') ?? 0;
  }

  static saveDilakukanPemeriksaanProteinUrin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanProteinUrin', input);
  }

  static readDilakukanPemeriksaanProteinUrin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanProteinUrin') ?? '';
  }

  static saveDilakukanPemeriksaanReduksiGulaDarah(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pdilakukanPemeriksaanReduksiGulaDarah', input);
  }

  static readDilakukanPemeriksaanReduksiGulaDarah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pdilakukanPemeriksaanReduksiGulaDarah') ?? 0;
  }

  static saveDilakukanPemeriksaanHIV(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanHIV', input);
  }

  static readDilakukanPemeriksaanHIV() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanHIV') ?? '';
  }

  static saveDilakukanPemeriksaanSifilis(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanSifilis', input);
  }

  static readDilakukanPemeriksaanSifilis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanSifilis') ?? '';
  }

  static saveDilakukanPeeriksaanHBsAg(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPeeriksaanHBsAg', input);
  }

  static readDilakukanPeeriksaanHBsAg() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPeeriksaanHBsAg') ?? '';
  }

  static saveDilakukanPemeriksaanMalaria(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanMalaria', input);
  }

  static readDilakukanPemeriksaanMalaria() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanMalaria') ?? '';
  }

  static saveDilakukanPemeriksaanTBC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanTBC', input);
  }

  static readDilakukanPemeriksaanTBC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanTBC') ?? '';
  }

  static saveUSG(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('puSG', input);
  }

  static readUSG() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('puSG') ?? '';
  }

  static saveDiagnosa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdiagnosa', input);
  }

  static readDiagnosa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdiagnosa') ?? '';
  }

  static saveFaktorRisikoPreeklampsia(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pfaktorRisikoPreeklampsia', input);
  }

  static readFaktorRisikoPreeklampsia() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pfaktorRisikoPreeklampsia') ?? '';
  }

  static saveFaktorRisikoKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pfaktorRisikoKehamilan', input);
  }

  static readFaktorRisikoKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pfaktorRisikoKehamilan') ?? '';
  }

  static saveKunjunganUlang(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkunjunganUlang', input);
  }

  static readKunjunganUlang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkunjunganUlang') ?? '';
  }

  static saveKesimpulan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkesimpulan', input);
  }

  static readKesimpulan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkesimpulan') ?? '';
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
