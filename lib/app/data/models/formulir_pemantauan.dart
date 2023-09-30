class FormulirPemantauan {
  int? idPemantauan;
  int? idPasien;
  String? namaIbu;
  String? hPHT;
  String? hPL;
  String? usiaKehamilan;
  String? trimester;
  String? kunjungan;
  String? tanggalANC;
  String? diperiksaOleh;
  String? namaPemeriksa;
  int? bBSekarang;
  int? statusGizi;
  String? dataPemeriksaanFisik;
  int? nadi;
  int? respiratoryRate;
  int? suhuBadan;
  int? tekananDarahSis;
  int? tekananDarahDias;
  int? map;
  String? dataPemeriksaanKehamilan;
  int? tinggiFundusUteri;
  String? jumlahJanin;
  String? komplikasiKehamilanSaatIni;
  int? dilakukanPemeriksaanHB;
  String? dilakukanPemeriksaanProteinUrin;
  int? dilakukanPemeriksaanReduksiGulaDarah;
  String? dilakukanPemeriksaanHIV;
  String? dilakukanPemeriksaanSifilis;
  String? dilakukanPeeriksaanHBsAg;
  String? dilakukanPemeriksaanMalaria;
  String? dilakukanPemeriksaanTBC;
  String? uSG;
  String? diagnosa;
  String? faktorRisikoPreeklampsia;
  String? faktorRisikoKehamilan;
  String? kunjunganUlang;
  String? kesimpulan;

  FormulirPemantauan({
    this.idPemantauan,
    this.idPasien,
    this.namaIbu,
    this.hPHT,
    this.hPL,
    this.usiaKehamilan,
    this.trimester,
    this.kunjungan,
    this.tanggalANC,
    this.diperiksaOleh,
    this.namaPemeriksa,
    this.bBSekarang,
    this.statusGizi,
    this.dataPemeriksaanFisik,
    this.nadi,
    this.respiratoryRate,
    this.suhuBadan,
    this.tekananDarahSis,
    this.tekananDarahDias,
    this.map,
    this.dataPemeriksaanKehamilan,
    this.tinggiFundusUteri,
    this.jumlahJanin,
    this.komplikasiKehamilanSaatIni,
    this.dilakukanPemeriksaanHB,
    this.dilakukanPemeriksaanProteinUrin,
    this.dilakukanPemeriksaanReduksiGulaDarah,
    this.dilakukanPemeriksaanHIV,
    this.dilakukanPemeriksaanSifilis,
    this.dilakukanPeeriksaanHBsAg,
    this.dilakukanPemeriksaanMalaria,
    this.dilakukanPemeriksaanTBC,
    this.uSG,
    this.diagnosa,
    this.faktorRisikoPreeklampsia,
    this.faktorRisikoKehamilan,
    this.kunjunganUlang,
    this.kesimpulan,
  });

  FormulirPemantauan.fromJson(Map<String, dynamic> json) {
    idPasien = json['idPasien'];
    idPemantauan = json['idPemantauan'];
    namaIbu = json['namaIbu'];
    hPHT = json['hPHT'];
    hPL = json['hPL'];
    usiaKehamilan = json['usiaKehamilan'];
    trimester = json['trimester'];
    kunjungan = json['kunjungan'];
    tanggalANC = json['tanggalANC'];
    diperiksaOleh = json['diperiksaOleh'];
    namaPemeriksa = json['namaPemeriksa'];
    bBSekarang = json['bBSekarang'];
    statusGizi = json['statusGizi'];
    dataPemeriksaanFisik = json['dataPemeriksaanFisik'];
    nadi = json['nadi'];
    respiratoryRate = json['respiratoryRate'];
    suhuBadan = json['suhuBadan'];
    tekananDarahSis = json['tekananDarahSis'];
    tekananDarahDias = json['tekananDarahDias'];
    map = json['map'];
    dataPemeriksaanKehamilan = json['dataPemeriksaanKehamilan'];
    tinggiFundusUteri = json['tinggiFundusUteri'];
    jumlahJanin = json['jumlahJanin'];
    komplikasiKehamilanSaatIni = json['komplikasiKehamilanSaatIni'];
    dilakukanPemeriksaanHB = json['dilakukanPemeriksaanHB'];
    dilakukanPemeriksaanProteinUrin = json['dilakukanPemeriksaanProteinUrin'];
    dilakukanPemeriksaanReduksiGulaDarah =
        json['dilakukanPemeriksaanReduksiGulaDarah'];
    dilakukanPemeriksaanHIV = json['dilakukanPemeriksaanHIV'];
    dilakukanPemeriksaanSifilis = json['dilakukanPemeriksaanSifilis'];
    dilakukanPeeriksaanHBsAg = json['dilakukanPeeriksaanHBsAg'];
    dilakukanPemeriksaanMalaria = json['dilakukanPemeriksaanMalaria'];
    dilakukanPemeriksaanTBC = json['dilakukanPemeriksaanTBC'];
    uSG = json['uSG'];
    diagnosa = json['diagnosa'];
    faktorRisikoPreeklampsia = json['faktorRisikoPreeklampsia'];
    faktorRisikoKehamilan = json['faktorRisikoKehamilan'];
    kunjunganUlang = json['kunjunganUlang'];
    kesimpulan = json['kesimpulan'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['idPemantauan'] = idPemantauan;
    data['idPasien'] = idPasien;
    data['namaIbu'] = namaIbu;
    data['hPHT'] = hPHT;
    data['hPL'] = hPL;
    data['usiaKehamilan'] = usiaKehamilan;
    data['trimester'] = trimester;
    data['kunjungan'] = kunjungan;
    data['tanggalANC'] = tanggalANC;
    data['diperiksaOleh'] = diperiksaOleh;
    data['namaPemeriksa'] = namaPemeriksa;
    data['bBSekarang'] = bBSekarang;
    data['statusGizi'] = statusGizi;
    data['dataPemeriksaanFisik'] = dataPemeriksaanFisik;
    data['nadi'] = nadi;
    data['respiratoryRate'] = respiratoryRate;
    data['suhuBadan'] = suhuBadan;
    data['tekananDarahSis'] = tekananDarahSis;
    data['tekananDarahDias'] = tekananDarahDias;
    data['map'] = map;
    data['dataPemeriksaanKehamilan'] = dataPemeriksaanKehamilan;
    data['tinggiFundusUteri'] = tinggiFundusUteri;
    data['jumlahJanin'] = jumlahJanin;
    data['komplikasiKehamilanSaatIni'] = komplikasiKehamilanSaatIni;
    data['dilakukanPemeriksaanHB'] = dilakukanPemeriksaanHB;
    data['dilakukanPemeriksaanProteinUrin'] = dilakukanPemeriksaanProteinUrin;
    data['dilakukanPemeriksaanReduksiGulaDarah'] =
        dilakukanPemeriksaanReduksiGulaDarah;
    data['dilakukanPemeriksaanHIV'] = dilakukanPemeriksaanHIV;
    data['dilakukanPemeriksaanSifilis'] = dilakukanPemeriksaanSifilis;
    data['dilakukanPeeriksaanHBsAg'] = dilakukanPeeriksaanHBsAg;
    data['dilakukanPemeriksaanMalaria'] = dilakukanPemeriksaanMalaria;
    data['dilakukanPemeriksaanTBC'] = dilakukanPemeriksaanTBC;
    data['uSG'] = uSG;
    data['diagnosa'] = diagnosa;
    data['faktorRisikoPreeklampsia'] = faktorRisikoPreeklampsia;
    data['faktorRisikoKehamilan'] = faktorRisikoKehamilan;
    data['kunjunganUlang'] = kunjunganUlang;
    data['kesimpulan'] = kesimpulan;

    return data;
  }

  static List<FormulirPemantauan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => FormulirPemantauan.fromJson(e)).toList();
  }
}
