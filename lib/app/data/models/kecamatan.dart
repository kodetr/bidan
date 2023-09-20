class Kecamatan {
  int? id;
  String? desa;
  int? idKabupaten;

  Kecamatan({
    this.id,
    this.desa,
    this.idKabupaten,
  });

  Kecamatan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    desa = json['desa'];
    idKabupaten = json['id_kabupaten'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['desa'] = desa;
    data['id_kabupaten'] = idKabupaten;
    return data;
  }

  static List<Kecamatan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kecamatan.fromJson(e)).toList();
  }
}
