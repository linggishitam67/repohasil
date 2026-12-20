import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../models/game.dart';
import '../theme/warna_zerokan.dart';

class CoverGame extends StatelessWidget {
  final Game game;
  final double ukuranIkon;

  const CoverGame({super.key, required this.game, this.ukuranIkon = 40});

  @override
  Widget build(BuildContext context) {
    final cadangan = Container(
      color: WarnaZeroKan.mintCream,
      alignment: Alignment.center,
      child: Icon(game.ikon, size: ukuranIkon, color: WarnaZeroKan.deepForest),
    );

    final path = game.gambarUtama;
    if (path == null) return cadangan;

    return Image.network(
      ApiConfig.urlGambar(path),
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (context, error, stackTrace) => cadangan,
      loadingBuilder: (context, child, progres) {
        return progres == null ? child : cadangan;
      },
    );
  }
}
