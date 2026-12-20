import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

import '../config/api_config.dart';
import '../models/game.dart';

class HasilApi {
  final bool berhasil;
  final String pesan;
  final Map<String, dynamic> data;

  const HasilApi(this.berhasil, this.pesan, this.data);

  bool get gagalTerhubung => data.isEmpty;
}

class ApiService {
  static final Logger _logger = Logger();
  static const Duration _batasWaktu = Duration(seconds: 30);

  static Future<List<Game>> ambilGame() async {
    try {
      final respon = await http
          .get(ApiConfig.read)
          .timeout(const Duration(seconds: 10));
      if (respon.statusCode == 200) {
        final List data = jsonDecode(respon.body);
        return data
            .map((item) => Game.fromJson(item as Map<String, dynamic>))
            .toList();
      }
      throw Exception('Status ${respon.statusCode}');
    } catch (e) {
      _logger.e('Kesalahan terjadi: $e');
      rethrow;
    }
  }

  static Future<HasilApi> loginGoogle(String idToken) {
    return _kirim(ApiConfig.login, {'id_token': idToken});
  }

  static Future<HasilApi> ambilAkun(String token) {
    return _kirim(ApiConfig.me, {'token': token});
  }

  static Future<HasilApi> simpanStudio({
    required String token,
    required String nama,
    required String deskripsi,
    String? pathLogo,
  }) {
    return _kirim(
      ApiConfig.studioSimpan,
      {'token': token, 'nama_studio': nama, 'deskripsi': deskripsi},
      berkas: pathLogo == null ? const [] : [pathLogo],
      kolomBerkas: 'logo',
    );
  }

  static Future<HasilApi> tambahGame({
    required String token,
    required Game game,
    required List<String> pathGambar,
  }) {
    return _kirim(
      ApiConfig.create,
      {'token': token, ..._dataGame(game)},
      berkas: pathGambar,
    );
  }

  static Future<HasilApi> ubahGame({
    required String token,
    required Game game,
    required List<String> pathGambarBaru,
    required List<int> idGambarDihapus,
  }) {
    return _kirim(
      ApiConfig.edit,
      {
        'token': token,
        'id_game': game.id!,
        'hapus_gambar': idGambarDihapus.join(','),
        ..._dataGame(game),
      },
      berkas: pathGambarBaru,
    );
  }

  static Future<HasilApi> hapusGame({
    required String token,
    required String id,
  }) {
    return _kirim(ApiConfig.delete, {'token': token, 'id_game': id});
  }

  static Future<HasilApi> kirimDonasi({
    required String token,
    required int nominal,
  }) {
    return _kirim(ApiConfig.donasi, {
      'token': token,
      'nominal': nominal.toString(),
    });
  }

  static Future<HasilApi> catatUnduhan({
    required String token,
    required String idGame,
  }) {
    return _kirim(ApiConfig.unduh, {'token': token, 'id_game': idGame});
  }

  static Future<HasilApi> simpanTokenFcm({
    required String token,
    required String fcmToken,
  }) {
    return _kirim(ApiConfig.fcmToken, {'token': token, 'fcm_token': fcmToken});
  }

  static Future<HasilApi> hapusTokenFcm({
    required String token,
    required String fcmToken,
  }) {
    return _kirim(ApiConfig.fcmTokenHapus, {
      'token': token,
      'fcm_token': fcmToken,
    });
  }

  static Future<HasilApi> ambilNotifikasi({required String token}) {
    return _kirim(ApiConfig.notifikasi, {'token': token});
  }

  static Map<String, String> _dataGame(Game game) {
    return {
      'judul_game': game.judul,
      'genre': game.genre,
      'harga_game': game.harga.toString(),
      'deskripsi': game.deskripsi,
    };
  }

  static Future<HasilApi> _kirim(
    Uri url,
    Map<String, String> body, {
    List<String> berkas = const [],
    String kolomBerkas = 'gambar[]',
  }) async {
    try {
      final permintaan = http.MultipartRequest('POST', url)
        ..fields.addAll(body);
      for (final path in berkas) {
        permintaan.files.add(
          await http.MultipartFile.fromPath(kolomBerkas, path),
        );
      }
      final respon = await http.Response.fromStream(
        await permintaan.send().timeout(_batasWaktu),
      );
      final data = jsonDecode(respon.body);
      if (data is! Map<String, dynamic>) {
        return const HasilApi(false, 'Respon server tidak dikenali', {});
      }
      return HasilApi(
        data['success'] == true,
        (data['message'] ?? '').toString(),
        data,
      );
    } catch (e) {
      _logger.e('Kesalahan terjadi: $e');
      return const HasilApi(false, 'Tidak dapat terhubung ke server', {});
    }
  }
}
