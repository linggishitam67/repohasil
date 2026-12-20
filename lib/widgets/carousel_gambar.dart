import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../models/game.dart';
import '../theme/warna_zerokan.dart';
import 'cover_game.dart';
import 'label_pill.dart';

class CarouselGambar extends StatefulWidget {
  final Game game;
  final double tinggi;

  const CarouselGambar({super.key, required this.game, this.tinggi = 260});

  @override
  State<CarouselGambar> createState() => _CarouselGambarState();
}

class _CarouselGambarState extends State<CarouselGambar> {
  final PageController _kontrol = PageController();
  int _halaman = 0;

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gambar = widget.game.gambar;

    return Container(
      width: double.infinity,
      height: widget.tinggi,
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
        ),
      ),
      child: gambar.isEmpty
          ? CoverGame(game: widget.game, ukuranIkon: 88)
          : Stack(
              children: [
                PageView.builder(
                  controller: _kontrol,
                  itemCount: gambar.length,
                  onPageChanged: (indeks) {
                    setState(() {
                      _halaman = indeks;
                    });
                  },
                  itemBuilder: (context, indeks) {
                    return Image.network(
                      ApiConfig.urlGambar(gambar[indeks].path),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      errorBuilder: (context, error, stackTrace) {
                        return CoverGame(game: widget.game, ukuranIkon: 88);
                      },
                      loadingBuilder: (context, child, progres) {
                        if (progres == null) return child;
                        return const Center(
                          child: CircularProgressIndicator(
                            color: WarnaZeroKan.deepForest,
                          ),
                        );
                      },
                    );
                  },
                ),
                if (gambar.length > 1)
                  Positioned(
                    top: 12,
                    right: 12,
                    child: LabelPill(
                      teks: '${_halaman + 1}/${gambar.length}',
                      latar: WarnaZeroKan.putih,
                      kotak: true,
                    ),
                  ),
                if (gambar.length > 1)
                  Positioned(
                    bottom: 12,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(gambar.length, (indeks) {
                        final aktif = indeks == _halaman;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: aktif ? 22 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: aktif
                                ? WarnaZeroKan.jadePop
                                : WarnaZeroKan.putih,
                            border: Border.all(
                              color: WarnaZeroKan.voidEmerald,
                              width: 1.5,
                            ),
                            borderRadius: BorderRadius.circular(999),
                          ),
                        );
                      }),
                    ),
                  ),
              ],
            ),
    );
  }
}
