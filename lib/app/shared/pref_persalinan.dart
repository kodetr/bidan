import 'package:shared_preferences/shared_preferences.dart';

class PrefPersalinan {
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

  static saveSuhu(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('psuhu', input);
  }

  static readSuhu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('psuhu') ?? 0;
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

  static saveUsiaKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pusiaKehamilan', input);
  }

  static readUsiaKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pusiaKehamilan') ?? '';
  }

  static saveUsiaKehamilanMenurutHPHT(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pusiaKehamilanMenurutHPHT', input);
  }

  static readUsiaKehamilanMenurutHPHT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pusiaKehamilanMenurutHPHT') ?? 0;
  }

  static saveTinggiFundusUteri(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptinggiFundusUteri', input);
  }

  static readTinggiFundusUteri() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptinggiFundusUteri') ?? 0;
  }

  static saveDetakJantung(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pdetakJantung', input);
  }

  static readDetakJantung() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pdetakJantung') ?? 0;
  }

  static savePresentasi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ppresentasi', input);
  }

  static readPresentasi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ppresentasi') ?? '';
  }

  static saveKeadaanBayi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkeadaanBayi', input);
  }

  static readKeadaanBayi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkeadaanBayi') ?? '';
  }

  static saveKeadaanIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkeadaanIbu', input);
  }

  static readKeadaanIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkeadaanIbu') ?? '';
  }

  static savePilihPenolongPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ppilihPenolongPersalinan', input);
  }

  static readPilihPenolongPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ppilihPenolongPersalinan') ?? '';
  }

  static saveNamaPenolongPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaPenolongPersalinan', input);
  }

  static readNamaPenolongPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaPenolongPersalinan') ?? '';
  }

  static saveTanggalPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptanggalPersalinan', input);
  }

  static readTanggalPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptanggalPersalinan') ?? '';
  }

  static saveJamPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pjamPersalinan', input);
  }

  static readJamPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pjamPersalinan') ?? '';
  }

  static savePemeriksaanPersalinanIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ppemeriksaanPersalinanIbu', input);
  }

  static readPemeriksaanPersalinanIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ppemeriksaanPersalinanIbu') ?? '';
  }

  static saveManajemenAktifKala3(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pmanajemenAktifKala3', input);
  }

  static readManajemenAktifKala3() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pmanajemenAktifKala3') ?? '';
  }

  static saveIMD(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('piMD', input);
  }

  static readIMD() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('piMD') ?? '';
  }

  static saveKomplikasi1(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkomplikasi1', input);
  }

  static readKomplikasi1() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkomplikasi1') ?? '';
  }

  static saveKomplikasi2(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkomplikasi2', input);
  }

  static readKomplikasi2() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkomplikasi2') ?? '';
  }

  static saveIdentitasBayi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pidentitasBayi', input);
  }

  static readIdentitasBayi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pidentitasBayi') ?? '';
  }

  static saveBBSaatLahir(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pbBSaatLahir', input);
  }

  static readBBSaatLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pbBSaatLahir') ?? 0;
  }

  static savePBSaatLahir(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ppBSaatLahir', input);
  }

  static readPBSaatLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ppBSaatLahir') ?? 0;
  }

  static saveKomplikasiPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkomplikasiPersalinan', input);
  }

  static readKomplikasiPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkomplikasiPersalinan') ?? '';
  }

  static saveNifas(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnifas', input);
  }

  static readNifas() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnifas') ?? '';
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
    saveIDPasien(0);
    saveNamaIbu('');
    saveTekananDarahSis(0);
    saveTekananDarahDias(0);
    saveSuhu(0);
    saveNadi(0);
    saveRespiratoryRate(0);
    saveUsiaKehamilan('');
    saveUsiaKehamilanMenurutHPHT(0);
    saveTinggiFundusUteri(0);
    saveDetakJantung(0);
    savePresentasi('');
    saveKeadaanBayi('');
    saveKeadaanIbu('');
    savePilihPenolongPersalinan('');
    saveNamaPenolongPersalinan('');
    saveTanggalPersalinan('');
    saveJamPersalinan('');
    savePemeriksaanPersalinanIbu('');
    saveManajemenAktifKala3('');
    saveIMD('');
    saveKomplikasi1('');
    saveKomplikasi2('');
    saveIdentitasBayi('');
    saveBBSaatLahir(0);
    savePBSaatLahir(0);
    saveKomplikasiPersalinan('');
    saveNifas('');
    saveKesimpulan('');
  }
}
