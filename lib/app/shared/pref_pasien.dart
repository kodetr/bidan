import 'package:bidan/app/shared/randomid.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefPasien {
  static saveNomorRekamMedis(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('nomorRekamMedis', input);
  }

  static readNomorRekamMedis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('nomorRekamMedis') ?? RandomId.random();
  }

  static saveNomorKartuKeluarga(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nomorKartuKeluarga', input);
  }

  static readNomorKartuKeluarga() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nomorKartuKeluarga') ?? '';
  }

  static saveNomorKTPNIK(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nomorKTPNIK', input);
  }

  static readNomorKTPNIK() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nomorKTPNIK') ?? '';
  }

  static saveNamaIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaIbu', input);
  }

  static readNamaIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaIbu') ?? '';
  }

  static saveNoHPNoWa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('noHPNoWa', input);
  }

  static readNoHPNoWa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('noHPNoWa') ?? '';
  }

  static saveDomisili(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('domisili', input);
  }

  static readDomisili() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('domisili') ?? '';
  }

  static saveProvinsi(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('provinsi', input);
  }

  static readProvinsi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('provinsi') ?? '';
  }

  static saveKabupaten(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('kabupaten', input);
  }

  static readKabupaten() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('kabupaten') ?? '';
  }

  static saveKecamatan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('kecamatan', input);
  }

  static readKecamatan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('kecamatan') ?? '';
  }

  static saveDesa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('desa', input);
  }

  static readDesa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('desa') ?? '';
  }

  static saveAlamat(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('alamat', input);
  }

  static readAlamat() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('alamat') ?? '';
  }

  static saveBPJS(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('bPJS', input);
  }

  static readBPJS() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('bPJS') ?? '';
  }

  static saveSelectBPJS(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('selectBPJS', input);
  }

  static readSelectBPJS() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('selectBPJS') ?? '';
  }

  static saveNamaSuami(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaSuami', input);
  }

  static readNamaSuami() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaSuami') ?? '';
  }

  static saveNoHPWASuami(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('noHPWASuami', input);
  }

  static readNoHPWASuami() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('noHPWASuami') ?? '';
  }

  static saveGolonganDarah(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('golonganDarah', input);
  }

  static readGolonganDarah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('golonganDarah') ?? '';
  }

  static saveRhesus(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('rhesus', input);
  }

  static readRhesus() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('rhesus') ?? '+';
  }

  static clearAll() async {
    saveNomorRekamMedis(RandomId.random());
    saveNomorKartuKeluarga('');
    saveNomorKTPNIK('');
    saveNamaIbu('');
    saveNoHPNoWa('');
    saveDomisili('');
    saveProvinsi('');
    saveKabupaten('');
    saveKecamatan('');
    saveDesa('');
    saveAlamat('');
    saveBPJS('');
    saveSelectBPJS('');
    saveNamaSuami('');
    saveNoHPWASuami('');
    saveGolonganDarah('');
    saveRhesus('+');
  }

  static saveIDPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('idPasien', input);
  }

  static readIDPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('idPasien') ?? 0;
  }
}
