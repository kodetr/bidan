class Kehamilan {
  int? idKehamilan;
  String? hariPertamaHaidTerakhir;
  String? hariPerkiraanLahir;
  String? riwayatKomplikasiKehamilandanPersalinanSebelumnya;
  String? riwayatPenyakit;
  String? riwayatPenyakitKeluarga;
  String? riwayatPerilakuBerisiko;
  int? bbSebelumHamil;
  int? tB;
  int? iMT;
  int? kehamilan;
  int? persalinan;
  int? keguguran;
  int? anakHidup;
  int? idPasien;

  Kehamilan({
    this.idKehamilan,
    this.hariPertamaHaidTerakhir,
    this.hariPerkiraanLahir,
    this.riwayatKomplikasiKehamilandanPersalinanSebelumnya,
    this.riwayatPenyakit,
    this.riwayatPenyakitKeluarga,
    this.riwayatPerilakuBerisiko,
    this.bbSebelumHamil,
    this.tB,
    this.iMT,
    this.kehamilan,
    this.persalinan,
    this.keguguran,
    this.anakHidup,
    this.idPasien,
  });

  Kehamilan.fromJson(Map<String, dynamic> json) {
    idKehamilan = json['idKehamilan'];
    hariPertamaHaidTerakhir = json['hariPertamaHaidTerakhir'];
    hariPerkiraanLahir = json['hariPerkiraanLahir'];
    riwayatKomplikasiKehamilandanPersalinanSebelumnya =
        json['riwayatKomplikasiKehamilandanPersalinanSebelumnya'];
    riwayatPenyakit = json['riwayatPenyakit'];
    riwayatPenyakitKeluarga = json['riwayatPenyakitKeluarga'];
    riwayatPerilakuBerisiko = json['riwayatPerilakuBerisiko'];
    bbSebelumHamil = json['bbSebelumHamil'];
    tB = json['TB'];
    iMT = json['IMT'];
    kehamilan = json['kehamilan'];
    persalinan = json['persalinan'];
    keguguran = json['keguguran'];
    anakHidup = json['anakHidup'];
    idPasien = json['idPasien'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['idKehamilan'] = idKehamilan;
    data['hariPertamaHaidTerakhir'] = hariPertamaHaidTerakhir;
    data['hariPerkiraanLahir'] = hariPerkiraanLahir;
    data['riwayatKomplikasiKehamilandanPersalinanSebelumnya'] =
        riwayatKomplikasiKehamilandanPersalinanSebelumnya;
    data['riwayatPenyakit'] = riwayatPenyakit;
    data['riwayatPenyakitKeluarga'] = riwayatPenyakitKeluarga;
    data['riwayatPerilakuBerisiko'] = riwayatPerilakuBerisiko;
    data['bbSebelumHamil'] = bbSebelumHamil;
    data['TB'] = tB;
    data['IMT'] = iMT;
    data['kehamilan'] = kehamilan;
    data['persalinan'] = persalinan;
    data['keguguran'] = keguguran;
    data['anakHidup'] = anakHidup;
    data['idPasien'] = idPasien;
    return data;
  }

  static List<Kehamilan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kehamilan.fromJson(e)).toList();
  }
}
