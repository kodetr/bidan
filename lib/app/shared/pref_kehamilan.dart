import 'package:shared_preferences/shared_preferences.dart';

class PrefKehamilan {
  static saveHariPertamaHaidTerakhir(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('hariPertamaHaidTerakhir', input);
  }

  static readHariPertamaHaidTerakhir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('hariPertamaHaidTerakhir') ?? '';
  }

  static saveHariPerkiraanLahir(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('hariPerkiraanLahir', input);
  }

  static readHariPerkiraanLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('hariPerkiraanLahir') ?? '';
  }

  static saveRiwayatKomplikasiKehamilandanPersalinanSebelumnya(
      String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('riwayatKomplikasiKehamilandanPersalinanSebelumnya', input);
  }

  static readRiwayatKomplikasiKehamilandanPersalinanSebelumnya() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref
            .getString('riwayatKomplikasiKehamilandanPersalinanSebelumnya') ??
        '';
  }

  static saveRiwayatPenyakit(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('riwayatPenyakit', input);
  }

  static readRiwayatPenyakit() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('riwayatPenyakit') ?? '';
  }

  static saveRiwayatPenyakitKeluarga(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('riwayatPenyakitKeluarga', input);
  }

  static readRiwayatPenyakitKeluarga() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('riwayatPenyakitKeluarga') ?? '';
  }

  static saveRiwayatPerilakuBerisiko(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('riwayatPerilakuBerisiko', input);
  }

  static readRiwayatPerilakuBerisiko() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('riwayatPerilakuBerisiko') ?? '';
  }

  static saveBBSebelumHamil(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('bbSebelumHamil', input);
  }

  static readBBSebelumHamil() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('bbSebelumHamil') ?? 0;
  }

  static saveTB(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('TB', input);
  }

  static readTB() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('TB') ?? 0;
  }

  static saveIMT(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('IMT', input);
  }

  static readIMT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('IMT') ?? 0;
  }

  static saveKehamilan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('Kehamilan', input);
  }

  static readKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('Kehamilan') ?? 0;
  }

  static savePersalinan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('persalinan', input);
  }

  static readPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('persalinan') ?? 0;
  }

  static saveKeguguran(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('keguguran', input);
  }

  static readKeguguran() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('keguguran') ?? 0;
  }

  static saveAnakHidup(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('anakHidup', input);
  }

  static readAnakHidup() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('anakHidup') ?? 0;
  }

// -----------------------------------------------------------------------------
//                                 PARAMETER
// -----------------------------------------------------------------------------
  static saveIdPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('IdPasien', input);
  }

  static readIdPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('IdPasien') ?? 0;
  }
// -----------------------------------------------------------------------------

  static clearAll() async {
    saveHariPertamaHaidTerakhir('');
    saveHariPerkiraanLahir('');
    saveRiwayatKomplikasiKehamilandanPersalinanSebelumnya('');
    saveRiwayatPenyakit('');
    saveRiwayatPenyakitKeluarga('');
    saveRiwayatPerilakuBerisiko('');
    saveBBSebelumHamil(0);
    saveTB(0);
    saveIMT(0);
    saveKehamilan(0);
    savePersalinan(0);
    saveKeguguran(0);
    saveAnakHidup(0);
    saveIdPasien(0);
  }
}
