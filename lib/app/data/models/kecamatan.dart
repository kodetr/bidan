class Kecamatan {
  int? id;
  String? kecamatan;
  String? puskesmas;

  Kecamatan({
    this.id,
    this.kecamatan,
    this.puskesmas,
  });

  Kecamatan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kecamatan = json['kecamatan'];
    puskesmas = json['puskesmas'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['kecamatan'] = kecamatan;
    data['puskesmas'] = puskesmas;
    return data;
  }

  static List<Kecamatan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kecamatan.fromJson(e)).toList();
  }
}
