import 'dart:typed_data';

class Pasien {
  int? nomorRekamMedis;
  String? nomorKartuKeluarga;
  String? nomorKTPNIK;
  String? namaIbu;
  String? noHPNoWa;
  String? domisili;
  String? provinsi;
  String? kabupaten;
  String? kecamatan;
  String? desa;
  String? alamat;
  String? bPJS;
  String? namaSuami;
  String? noHPWASuami;
  String? golonganDarah;
  String? rhesus;
  Uint8List? image;

  Pasien({
    this.nomorRekamMedis,
    this.nomorKartuKeluarga,
    this.nomorKTPNIK,
    this.namaIbu,
    this.noHPNoWa,
    this.domisili,
    this.provinsi,
    this.kabupaten,
    this.kecamatan,
    this.desa,
    this.alamat,
    this.bPJS,
    this.namaSuami,
    this.noHPWASuami,
    this.golonganDarah,
    this.rhesus,
    this.image,
  });

  Pasien.fromJson(Map<String, dynamic> json) {
    nomorRekamMedis = json['nomorRekamMedis'];
    nomorKartuKeluarga = json['nomorKartuKeluarga'];
    nomorKTPNIK = json['nomorKTPNIK'];
    namaIbu = json['namaIbu'];
    noHPNoWa = json['noHPNoWa'];
    domisili = json['domisili'];
    provinsi = json['provinsi'];
    kabupaten = json['kabupaten'];
    kecamatan = json['kecamatan'];
    desa = json['desa'];
    alamat = json['alamat'];
    bPJS = json['bPJS'];
    namaSuami = json['namaSuami'];
    noHPWASuami = json['noHPWASuami'];
    golonganDarah = json['golonganDarah'];
    rhesus = json['rhesus'];
    image = json['image'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['nomorRekamMedis'] = nomorRekamMedis;
    data['nomorKartuKeluarga'] = nomorKartuKeluarga;
    data['nomorKTPNIK'] = nomorKTPNIK;
    data['namaIbu'] = namaIbu;
    data['noHPNoWa'] = noHPNoWa;
    data['domisili'] = domisili;
    data['provinsi'] = provinsi;
    data['kabupaten'] = kabupaten;
    data['kecamatan'] = kecamatan;
    data['desa'] = desa;
    data['alamat'] = alamat;
    data['bPJS'] = bPJS;
    data['namaSuami'] = namaSuami;
    data['noHPWASuami'] = noHPWASuami;
    data['golonganDarah'] = golonganDarah;
    data['rhesus'] = rhesus;
    data['image'] = image;
    return data;
  }

  static List<Pasien> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Pasien.fromJson(e)).toList();
  }
}
