import 'package:flutter/material.dart';

import '../utils/format.dart';

class GambarGame {
  final int id;
  final String path;

  const GambarGame({required this.id, required this.path});

  factory GambarGame.fromJson(Map<String, dynamic> json) {
    return GambarGame(
      id: int.tryParse(json['id'].toString()) ?? 0,
      path: json['path'].toString(),
    );
  }
}

class Game {
  final String? id;
  final String? idStudio;
  final String namaStudio;
  final String? logoStudio;
  final String judul;
  final String genre;
  final int harga;
  final String deskripsi;
  final double rating;
  final List<GambarGame> gambar;

  const Game({
    this.id,
    this.idStudio,
    this.namaStudio = '',
    this.logoStudio,
    required this.judul,
    required this.genre,
    required this.harga,
    required this.deskripsi,
    required this.rating,
    this.gambar = const [],
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    final daftarGambar = json['gambar'];
    return Game(
      id: json['id_game'].toString(),
      idStudio: json['id_studio'].toString(),
      namaStudio: json['nama_studio'].toString(),
      logoStudio: json['logo_path']?.toString(),
      judul: json['judul_game'].toString(),
      genre: json['genre'].toString(),
      harga: int.tryParse(json['harga_game'].toString()) ?? 0,
      deskripsi: json['deskripsi'].toString(),
      rating: double.tryParse(json['rating'].toString()) ?? 0.0,
      gambar: daftarGambar is List
          ? daftarGambar
                .map((item) => GambarGame.fromJson(item as Map<String, dynamic>))
                .toList()
          : const [],
    );
  }

  String get developer => namaStudio;

  String? get gambarUtama => gambar.isEmpty ? null : gambar.first.path;

  IconData get ikon => ikonGenre(genre);

  String get teksRating => rating > 0 ? '$rating\u2605' : 'BARU';

  String get teksHarga => harga == 0 ? 'GRATIS' : formatRupiah(harga);
}

const List<String> daftarGenre = [
  'Aksi',
  'Ritme',
  'Arcade',
  'Platformer',
  'Puzzle',
  'RPG',
  'Horor',
];

IconData ikonGenre(String genre) {
  switch (genre) {
    case 'Aksi':
      return Icons.flash_on;
    case 'Ritme':
      return Icons.music_note;
    case 'Arcade':
      return Icons.speed;
    case 'Platformer':
      return Icons.directions_run;
    case 'Puzzle':
      return Icons.extension;
    case 'RPG':
      return Icons.castle;
    case 'Horor':
      return Icons.nightlight_round;
    default:
      return Icons.sports_esports;
  }
}
