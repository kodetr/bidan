class Persalinan {
  int? idIbu;
  String? namaIbu;
  int? tekananDarahSis;
  int? tekananDarahDias;
  int? suhu;
  int? nadi;
  int? respiratoryRate;
  int? usiaKehamilan;
  int? usiaKehamilanMenurutHPHT;
  int? tinggiFundusUteri;
  int? detakJantung;
  String? presentasi;
  String? keadaanBayi;
  String? keadaanIbu;
  String? pilihPenolongPersalinan;
  String? namaPenolongPersalinan;
  String? tanggalPersalinan;
  String? jamPersalinan;
  String? pemeriksaanPersalinanIbu;
  String? manajemenAktifKala3;
  String? iMD;
  String? komplikasi1;
  String? komplikasi2;
  String? identitasBayi;
  int? bBSaatLahir;
  int? pBSaatLahir;
  String? komplikasiPersalinan;
  String? nifas;
  String? kesimpulan;

  Persalinan({
    this.idIbu,
    this.namaIbu,
    this.tekananDarahSis,
    this.tekananDarahDias,
    this.suhu,
    this.nadi,
    this.respiratoryRate,
    this.usiaKehamilan,
    this.usiaKehamilanMenurutHPHT,
    this.tinggiFundusUteri,
    this.detakJantung,
    this.presentasi,
    this.keadaanBayi,
    this.keadaanIbu,
    this.pilihPenolongPersalinan,
    this.namaPenolongPersalinan,
    this.tanggalPersalinan,
    this.jamPersalinan,
    this.pemeriksaanPersalinanIbu,
    this.manajemenAktifKala3,
    this.iMD,
    this.komplikasi1,
    this.komplikasi2,
    this.identitasBayi,
    this.bBSaatLahir,
    this.pBSaatLahir,
    this.komplikasiPersalinan,
    this.nifas,
    this.kesimpulan,
  });

  Persalinan.fromJson(Map<String, dynamic> json) {
    idIbu = json['idIbu'];
    namaIbu = json['namaIbu'];
    tekananDarahSis = json['tekananDarahSis'];
    tekananDarahDias = json['tekananDarahDias'];
    suhu = json['suhu'];
    nadi = json['nadi'];
    respiratoryRate = json['respiratoryRate'];
    usiaKehamilan = json['usiaKehamilan'];
    usiaKehamilanMenurutHPHT = json['usiaKehamilanMenurutHPHT'];
    tinggiFundusUteri = json['tinggiFundusUteri'];
    detakJantung = json['detakJantung'];
    presentasi = json['presentasi'];
    keadaanBayi = json['keadaanBayi'];
    keadaanIbu = json['keadaanIbu'];
    pilihPenolongPersalinan = json['pilihPenolongPersalinan'];
    namaPenolongPersalinan = json['namaPenolongPersalinan'];
    tanggalPersalinan = json['tanggalPersalinan'];
    jamPersalinan = json['jamPersalinan'];
    pemeriksaanPersalinanIbu = json['pemeriksaanPersalinanIbu'];
    manajemenAktifKala3 = json['manajemenAktifKala3'];
    iMD = json['iMD'];
    komplikasi1 = json['komplikasi1'];
    komplikasi2 = json['komplikasi2'];
    identitasBayi = json['identitasBayi'];
    bBSaatLahir = json['bBSaatLahir'];
    pBSaatLahir = json['pBSaatLahir'];
    komplikasiPersalinan = json['komplikasiPersalinan'];
    nifas = json['nifas'];
    kesimpulan = json['kesimpulan'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['idIbu'] = idIbu;
    data['namaIbu'] = namaIbu;
    data['tekananDarahSis'] = tekananDarahSis;
    data['tekananDarahDias'] = tekananDarahDias;
    data['suhu'] = suhu;
    data['nadi'] = nadi;
    data['respiratoryRate'] = respiratoryRate;
    data['usiaKehamilan'] = usiaKehamilan;
    data['usiaKehamilanMenurutHPHT'] = usiaKehamilanMenurutHPHT;
    data['tinggiFundusUteri'] = tinggiFundusUteri;
    data['detakJantung'] = detakJantung;
    data['presentasi'] = presentasi;
    data['keadaanBayi'] = keadaanBayi;
    data['keadaanIbu'] = keadaanIbu;
    data['pilihPenolongPersalinan'] = pilihPenolongPersalinan;
    data['namaPenolongPersalinan'] = namaPenolongPersalinan;
    data['tanggalPersalinan'] = tanggalPersalinan;
    data['jamPersalinan'] = jamPersalinan;
    data['pemeriksaanPersalinanIbu'] = pemeriksaanPersalinanIbu;
    data['manajemenAktifKala3'] = manajemenAktifKala3;
    data['iMD'] = iMD;
    data['komplikasi1'] = komplikasi1;
    data['komplikasi2'] = komplikasi2;
    data['identitasBayi'] = identitasBayi;
    data['bBSaatLahir'] = bBSaatLahir;
    data['pBSaatLahir'] = pBSaatLahir;
    data['komplikasiPersalinan'] = komplikasiPersalinan;
    data['nifas'] = nifas;
    data['kesimpulan'] = kesimpulan;

    return data;
  }

  static List<Persalinan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Persalinan.fromJson(e)).toList();
  }
}
