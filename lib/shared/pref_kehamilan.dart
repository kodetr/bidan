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

  static saveKehamilan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('Kehamilan', input);
  }

  static readKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('Kehamilan') ?? '';
  }

  static savePersalinan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('persalinan', input);
  }

  static readPersalinan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('persalinan') ?? '';
  }

  static saveKeguguran(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('keguguran', input);
  }

  static readKeguguran() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('keguguran') ?? '';
  }

  static saveAnakHidup(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('anakHidup', input);
  }

  static readAnakHidup() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('anakHidup') ?? '';
  }
}
