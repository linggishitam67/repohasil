import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../providers/library_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/cover_game.dart';
import '../widgets/label_pill.dart';
import '../widgets/pesan_status.dart';
import '../widgets/tombol_ink.dart';
import 'detail_game.dart';

class KoleksiGame extends StatelessWidget {
  const KoleksiGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GameProvider, LibraryProvider>(
      builder: (context, gameProvider, library, child) {
        final dimiliki = gameProvider.semuaGame.where((game) {
          return library.sudahDimiliki(game.id!);
        }).toList();

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text('KOLEKSI SAYA', style: TeksZeroKan.displayMobile),
                ),
                const SizedBox(width: 8),
                LabelPill(teks: '${dimiliki.length} dimiliki'),
              ],
            ),
            const SizedBox(height: 16),
            if (dimiliki.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: PesanStatus(
                  ikon: Icons.sports_esports,
                  teks: 'Koleksi masih kosong. Ambil game dari Beranda.',
                ),
              )
            else
              ...dimiliki.map((game) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Container(
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: WarnaZeroKan.voidEmerald,
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              Container(
                                width: 56,
                                height: 56,
                                clipBehavior: Clip.antiAlias,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: WarnaZeroKan.voidEmerald,
                                    width: 2,
                                  ),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: CoverGame(game: game, ukuranIkon: 28),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      game.judul.toUpperCase(),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TeksZeroKan.titleMd,
                                    ),
                                    Text(
                                      '${game.developer} \u2022 ${game.genre}',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TeksZeroKan.bodySm,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: WarnaZeroKan.mintTipis,
                            border: Border(
                              top: BorderSide(
                                color: WarnaZeroKan.voidEmerald,
                                width: 2,
                              ),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TombolInk(
                                  label: 'Lihat detail',
                                  ikon: Icons.visibility,
                                  penuh: true,
                                  kecil: true,
                                  warna: WarnaZeroKan.jadePop,
                                  warnaTeks: WarnaZeroKan.voidEmerald,
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            DetailGame(game: game),
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              TombolInk(
                                label: 'Keluarkan',
                                kecil: true,
                                bayangan: false,
                                warna: WarnaZeroKan.putih,
                                warnaTeks: WarnaZeroKan.voidEmerald,
                                onPressed: () {
                                  library.hapus(game.id!);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
