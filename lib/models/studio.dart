class Studio {
  final int id;
  final String nama;
  final String deskripsi;
  final String? logo;

  const Studio({
    required this.id,
    required this.nama,
    required this.deskripsi,
    this.logo,
  });

  factory Studio.fromJson(Map<String, dynamic> json) {
    return Studio(
      id: int.tryParse(json['id'].toString()) ?? 0,
      nama: json['nama'].toString(),
      deskripsi: (json['deskripsi'] ?? '').toString(),
      logo: json['logo']?.toString(),
    );
  }
}
