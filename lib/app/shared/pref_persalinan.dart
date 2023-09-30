import 'package:shared_preferences/shared_preferences.dart';

class PrefPersalinan {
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

  static saveSuhu(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('suhu', input);
  }

  static readSuhu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('suhu') ?? 0;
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

  static saveUsiaKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('usiaKehamilan', input);
  }

  static readUsiaKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('usiaKehamilan') ?? '';
  }

  static saveUsiaKehamilanMenurutHPHT(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('usiaKehamilanMenurutHPHT', input);
  }

  static readUsiaKehamilanMenurutHPHT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('usiaKehamilanMenurutHPHT') ?? 0;
  }

  static saveTinggiFundusUteri(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('tinggiFundusUteri', input);
  }

  static readTinggiFundusUteri() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('tinggiFundusUteri') ?? 0;
  }

  static saveDetakJantung(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('detakJantung', input);
  }

  static readDetakJantung() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('detakJantung') ?? 0;
  }

  static savePresentasi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('presentasi', input);
  }

  static readPresentasi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('presentasi') ?? '';
  }

  static saveKeadaanBayi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('keadaanBayi', input);
  }

  static readKeadaanBayi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('keadaanBayi') ?? '';
  }

  static saveKeadaanIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('keadaanIbu', input);
  }

  static readKeadaanIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('keadaanIbu') ?? '';
  }

  static savePilihPenolongPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pilihPenolongPersalinan', input);
  }

  static readPilihPenolongPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pilihPenolongPersalinan') ?? '';
  }

  static saveNamaPenolongPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaPenolongPersalinan', input);
  }

  static readNamaPenolongPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaPenolongPersalinan') ?? '';
  }

  static saveTanggalPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('tanggalPersalinan', input);
  }

  static readTanggalPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('tanggalPersalinan') ?? '';
  }

  static saveJamPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('jamPersalinan', input);
  }

  static readJamPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('jamPersalinan') ?? '';
  }

  static savePemeriksaanPersalinanIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pemeriksaanPersalinanIbu', input);
  }

  static readPemeriksaanPersalinanIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pemeriksaanPersalinanIbu') ?? '';
  }

  static saveManajemenAktifKala3(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('manajemenAktifKala3', input);
  }

  static readManajemenAktifKala3() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('manajemenAktifKala3') ?? '';
  }

  static saveIMD(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('iMD', input);
  }

  static readIMD() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('iMD') ?? '';
  }

  static saveKomplikasi1(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('komplikasi1', input);
  }

  static readKomplikasi1() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('komplikasi1') ?? '';
  }

  static saveKomplikasi2(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('komplikasi2', input);
  }

  static readKomplikasi2() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('komplikasi2') ?? '';
  }

  static saveIdentitasBayi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('identitasBayi', input);
  }

  static readIdentitasBayi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('identitasBayi') ?? '';
  }

  static saveBBSaatLahir(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('bBSaatLahir', input);
  }

  static readBBSaatLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('bBSaatLahir') ?? 0;
  }

  static savePBSaatLahir(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pBSaatLahir', input);
  }

  static readPBSaatLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pBSaatLahir') ?? 0;
  }

  static saveKomplikasiPersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('komplikasiPersalinan', input);
  }

  static readKomplikasiPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('komplikasiPersalinan') ?? '';
  }

  static saveNifas(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nifas', input);
  }

  static readNifas() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nifas') ?? '';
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
