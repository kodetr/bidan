class Desa {
  int? id;
  String? desa;
  int? idKecamatan;

  Desa({
    this.id,
    this.desa,
    this.idKecamatan,
  });

  Desa.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    desa = json['desa'];
    idKecamatan = json['id_kecamatan'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['desa'] = desa;
    data['id_kecamatan'] = idKecamatan;
    return data;
  }

  static List<Desa> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Desa.fromJson(e)).toList();
  }
}
