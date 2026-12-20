import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/library_provider.dart';
import '../theme/warna_zerokan.dart';
import 'cover_game.dart';
import 'label_pill.dart';

class KartuGame extends StatelessWidget {
  final Game game;
  final VoidCallback onTap;

  const KartuGame({super.key, required this.game, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        color: WarnaZeroKan.putih,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 104,
            child: Row(
              children: [
                SizedBox(
                  width: 104,
                  child: DecoratedBox(
                    position: DecorationPosition.foreground,
                    decoration: const BoxDecoration(
                      border: Border(
                        right: BorderSide(
                          color: WarnaZeroKan.voidEmerald,
                          width: 2,
                        ),
                      ),
                    ),
                    child: SizedBox.expand(child: CoverGame(game: game)),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    game.judul.toUpperCase(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TeksZeroKan.titleMd,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(game.teksRating, style: TeksZeroKan.monoSm),
                              ],
                            ),
                            Text(
                              '${game.developer} \u2022 ${game.genre}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TeksZeroKan.bodySm,
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(game.teksHarga, style: TeksZeroKan.monoSm),
                            Selector<LibraryProvider, bool>(
                              selector: (context, library) =>
                                  library.sudahDimiliki(game.id!),
                              builder: (context, dimiliki, child) {
                                if (dimiliki) {
                                  return const LabelPill(
                                    teks: 'Dimiliki',
                                    latar: WarnaZeroKan.deepForest,
                                    warnaTeks: WarnaZeroKan.mintCream,
                                    kotak: true,
                                  );
                                }
                                return const LabelPill(
                                  teks: 'Lihat',
                                  latar: WarnaZeroKan.putih,
                                  kotak: true,
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
