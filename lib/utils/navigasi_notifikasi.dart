import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/notifikasi/pages/halaman_notifikasi.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../screens/detail_game.dart';
import 'helper.dart';

Future<void> bukaTujuanNotifikasi(Map<String, String> data) async {
  final navigator = navigatorKey.currentState;
  final konteks = navigatorKey.currentContext;
  if (navigator == null || konteks == null) return;

  final auth = konteks.read<AuthProvider>();
  if (auth.akun == null) return;

  final gameProvider = konteks.read<GameProvider>();
  final idGame = data['id_game'];

  if (idGame != null && idGame.isNotEmpty) {
    var game = gameProvider.cariGame(idGame);
    if (game == null) {
      await gameProvider.ambilData(diam: true);
      game = gameProvider.cariGame(idGame);
    }

    final ditemukan = game;
    if (ditemukan != null) {
      navigator.push(
        MaterialPageRoute(builder: (context) => DetailGame(game: ditemukan)),
      );
      return;
    }
  }

  navigator.push(
    MaterialPageRoute(builder: (context) => const HalamanNotifikasi()),
  );
}
