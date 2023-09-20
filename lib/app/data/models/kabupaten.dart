class Kabupaten {
  int? id;
  String? kecamatan;
  String? puskesmas;

  Kabupaten({
    this.id,
    this.kecamatan,
    this.puskesmas,
  });

  Kabupaten.fromJson(Map<String, dynamic> json) {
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

  static List<Kabupaten> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kabupaten.fromJson(e)).toList();
  }
}
