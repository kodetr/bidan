import 'dart:convert';

class Pasien {
  final String? id, tanggal, tipeTransaksi, kategori, catatan;
  final int? jumlah;

  Pasien({
    this.id,
    this.tanggal,
    this.tipeTransaksi,
    this.kategori,
    this.jumlah,
    this.catatan,
  });

  factory Pasien.fromJson(Map<String, dynamic> jsonData) {
    return Pasien(
      id: jsonData['id'],
      tanggal: jsonData['tanggal'],
      tipeTransaksi: jsonData['tipeTransaksi'],
      kategori: jsonData['kategori'],
      jumlah: jsonData['jumlah'],
      catatan: jsonData['catatan'],
    );
  }

  static Map<String, dynamic> toMap(Pasien cat) => {
        'id': cat.id,
        'tanggal': cat.tanggal,
        'tipeTransaksi': cat.tipeTransaksi,
        'kategori': cat.kategori,
        'jumlah': cat.jumlah,
        'catatan': cat.catatan,
      };

  static String encode(List<Pasien> cats) => json.encode(
      cats.map<Map<String, dynamic>>((cat) => Pasien.toMap(cat)).toList());

  static List<Pasien> decode(String cats) =>
      (json.decode(cats) as List<dynamic>)
          .map<Pasien>((item) => Pasien.fromJson(item))
          .toList();
}
