import 'studio.dart';

class Akun {
  final int id;
  final String nama;
  final String email;
  final String token;
  final Studio? studio;

  const Akun({
    required this.id,
    required this.nama,
    required this.email,
    required this.token,
    this.studio,
  });

  factory Akun.fromJson(Map<String, dynamic> json, String token) {
    final dataStudio = json['studio'];
    return Akun(
      id: int.tryParse(json['id'].toString()) ?? 0,
      nama: json['nama'].toString(),
      email: json['email'].toString(),
      token: token,
      studio: dataStudio is Map<String, dynamic>
          ? Studio.fromJson(dataStudio)
          : null,
    );
  }

  bool get punyaStudio => studio != null;
}
