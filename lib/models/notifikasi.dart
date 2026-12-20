class Notifikasi {
  final int id;
  final String jenis;
  final String judul;
  final String isi;
  final String? idGame;
  final String waktu;

  const Notifikasi({
    required this.id,
    required this.jenis,
    required this.judul,
    required this.isi,
    required this.waktu,
    this.idGame,
  });

  factory Notifikasi.fromJson(Map<String, dynamic> json) {
    final idGame = json['id_game'];
    return Notifikasi(
      id: int.tryParse(json['id_notifikasi'].toString()) ?? 0,
      jenis: json['jenis'].toString(),
      judul: json['judul'].toString(),
      isi: json['isi'].toString(),
      idGame: idGame == null ? null : idGame.toString(),
      waktu: json['created_at'].toString(),
    );
  }
}
