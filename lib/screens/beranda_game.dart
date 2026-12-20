import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/chip_genre.dart';
import '../widgets/cover_game.dart';
import '../widgets/judul_seksi.dart';
import '../widgets/kartu_game.dart';
import '../widgets/label_pill.dart';
import '../widgets/pesan_status.dart';
import '../widgets/tombol_ink.dart';
import 'daftar_studio.dart';
import 'detail_game.dart';

class BerandaGame extends StatelessWidget {
  const BerandaGame({super.key});

  void _buka(BuildContext context, Game game) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailGame(game: game)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, provider, child) {
        if (provider.loading) {
          return const Center(
            child: CircularProgressIndicator(color: WarnaZeroKan.deepForest),
          );
        }
        if (provider.error) {
          return PesanStatus(
            ikon: Icons.wifi_off,
            teks: 'Gagal memuat game. Periksa koneksi dan IP di config/api_config.dart.',
            labelTombol: 'Coba lagi',
            onTombol: () {
              context.read<GameProvider>().ambilData();
            },
          );
        }

        final unggulan = provider.gameUnggulan;
        final daftar = provider.gameBeranda;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            if (unggulan != null) ...[
              _hero(context, unggulan),
              const SizedBox(height: 24),
            ],
            _filterGenre(context, provider),
            const SizedBox(height: 16),
            JudulSeksi(judul: 'Baru di-drop', keterangan: '${daftar.length} game'),
            const SizedBox(height: 12),
            if (daftar.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: PesanStatus(
                  ikon: Icons.search_off,
                  teks: 'Belum ada game di genre ini.',
                ),
              )
            else
              ...daftar.map((game) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: KartuGame(
                    game: game,
                    onTap: () => _buka(context, game),
                  ),
                );
              }),
            const SizedBox(height: 12),
            _promoDeveloper(context),
          ],
        );
      },
    );
  }

  Widget _hero(BuildContext context, Game game) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text('RILISAN PANAS', style: TeksZeroKan.displayMobile),
            ),
            const SizedBox(width: 8),
            const LabelPill(teks: '0% komisi'),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: WarnaZeroKan.mintTipis,
            border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 176,
                decoration: const BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: WarnaZeroKan.voidEmerald,
                      width: 2,
                    ),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: CoverGame(game: game, ukuranIkon: 72),
                    ),
                    Positioned(
                      top: 12,
                      left: 12,
                      child: LabelPill(
                        teks: game.rating > 0
                            ? 'Rating tertinggi'
                            : 'Baru di-drop',
                        kotak: true,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                game.judul.toUpperCase(),
                                style: TeksZeroKan.headlineMd,
                              ),
                              Text(
                                '${game.developer} \u2022 ${game.genre}',
                                style: TeksZeroKan.bodySm,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: WarnaZeroKan.putih,
                            border: Border.all(
                              color: WarnaZeroKan.voidEmerald,
                              width: 2,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(game.teksRating, style: TeksZeroKan.monoSm),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      game.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TeksZeroKan.bodyMd,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(game.teksHarga, style: TeksZeroKan.monoSm),
                        TombolInk(
                          label: 'Lihat game',
                          ikon: Icons.arrow_forward,
                          onPressed: () => _buka(context, game),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _filterGenre(BuildContext context, GameProvider provider) {
    final pilihan = ['Semua', ...daftarGenre];
    return SizedBox(
      height: 40,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: pilihan.map((genre) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChipGenre(
              label: genre,
              aktif: provider.genreBeranda == genre,
              onTap: () {
                context.read<GameProvider>().setGenreBeranda(genre);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _promoDeveloper(BuildContext context) {
    final punyaStudio = context.watch<AuthProvider>().punyaStudio;

    return Material(
      color: WarnaZeroKan.deepForest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
      ),
      child: InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        onTap: () {
          if (punyaStudio) {
            context.read<AuthProvider>().setModeDeveloper(true);
          } else {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FormStudio()),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LabelPill(teks: 'Untuk developer'),
                    const SizedBox(height: 8),
                    Text(
                      punyaStudio ? 'BUKA STUDIO KAMU' : 'PUNYA GAME INDIE?',
                      style: TeksZeroKan.headlineMd.copyWith(
                        color: WarnaZeroKan.mintCream,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      punyaStudio
                          ? 'Kelola game dan profil studiomu.'
                          : 'Daftarkan studio kamu dengan nama dan logo. Setelah itu kamu bisa drop game tanpa komisi.',
                      style: TeksZeroKan.bodyMd.copyWith(
                        color: WarnaZeroKan.mintCream,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              const Icon(
                Icons.arrow_forward,
                color: WarnaZeroKan.mintCream,
                size: 28,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
