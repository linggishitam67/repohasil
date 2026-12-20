import 'package:flutter/material.dart';

import '../models/game.dart';
import '../services/api_service.dart';

class GameProvider extends ChangeNotifier {
  List<Game> _semuaGame = [];
  bool _loading = true;
  bool _error = false;
  String _genreBeranda = 'Semua';
  String _genreCari = 'Semua';
  String _kataKunci = '';

  List<Game> get semuaGame => _semuaGame;
  bool get loading => _loading;
  bool get error => _error;
  String get genreBeranda => _genreBeranda;
  String get genreCari => _genreCari;
  String get kataKunci => _kataKunci;

  List<Game> get gameBeranda {
    return _semuaGame.where((game) {
      return _genreBeranda == 'Semua' || game.genre == _genreBeranda;
    }).toList();
  }

  List<Game> get gameCari {
    return _semuaGame.where((game) {
      final cocokGenre = _genreCari == 'Semua' || game.genre == _genreCari;
      final cocokNama =
          game.judul.toLowerCase().contains(_kataKunci.toLowerCase());
      return cocokGenre && cocokNama;
    }).toList();
  }

  Game? get gameUnggulan {
    Game? terbaik;
    for (final game in _semuaGame) {
      if (game.rating > 0 && (terbaik == null || game.rating > terbaik.rating)) {
        terbaik = game;
      }
    }
    if (terbaik != null) return terbaik;
    return _semuaGame.isEmpty ? null : _semuaGame.first;
  }

  int jumlahGenre(String genre) {
    return _semuaGame.where((game) => game.genre == genre).length;
  }

  Game? cariGame(String id) {
    for (final game in _semuaGame) {
      if (game.id == id) return game;
    }
    return null;
  }

  Future<void> ambilData({bool diam = false}) async {
    if (!diam) {
      _loading = true;
      _error = false;
      notifyListeners();
    }
    try {
      _semuaGame = await ApiService.ambilGame();
      _error = false;
    } catch (e) {
      if (!diam) _error = true;
    }
    _loading = false;
    notifyListeners();
  }

  void setGenreBeranda(String genre) {
    _genreBeranda = genre;
    notifyListeners();
  }

  void setGenreCari(String genre) {
    _genreCari = genre;
    notifyListeners();
  }

  void setKataKunci(String teks) {
    _kataKunci = teks;
    notifyListeners();
  }

  List<Game> gameStudio(String idStudio) {
    return _semuaGame.where((game) => game.idStudio == idStudio).toList();
  }

  Future<HasilApi> tambahGame({
    required String token,
    required Game game,
    required List<String> pathGambar,
  }) async {
    final hasil = await ApiService.tambahGame(
      token: token,
      game: game,
      pathGambar: pathGambar,
    );
    if (hasil.berhasil) await ambilData(diam: true);
    return hasil;
  }

  Future<HasilApi> ubahGame({
    required String token,
    required Game game,
    required List<String> pathGambarBaru,
    required List<int> idGambarDihapus,
  }) async {
    final hasil = await ApiService.ubahGame(
      token: token,
      game: game,
      pathGambarBaru: pathGambarBaru,
      idGambarDihapus: idGambarDihapus,
    );
    if (hasil.berhasil) await ambilData(diam: true);
    return hasil;
  }

  Future<HasilApi> hapusGame({
    required String token,
    required String id,
  }) async {
    final hasil = await ApiService.hapusGame(token: token, id: id);
    if (hasil.berhasil) await ambilData(diam: true);
    return hasil;
  }
}
