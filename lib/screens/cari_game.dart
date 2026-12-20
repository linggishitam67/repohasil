import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/game_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/chip_genre.dart';
import '../widgets/judul_seksi.dart';
import '../widgets/kartu_game.dart';
import '../widgets/pesan_status.dart';
import 'detail_game.dart';

class CariGame extends StatefulWidget {
  const CariGame({super.key});

  @override
  State<CariGame> createState() => _CariGameState();
}

class _CariGameState extends State<CariGame> {
  late final TextEditingController _kontrol;

  @override
  void initState() {
    super.initState();
    _kontrol = TextEditingController(text: context.read<GameProvider>().kataKunci);
  }

  @override
  void dispose() {
    _kontrol.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameProvider>(
      builder: (context, provider, child) {
        final hasil = provider.gameCari;
        final adaFilter =
            provider.kataKunci.isNotEmpty || provider.genreCari != 'Semua';

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Text('CARI & GENRE', style: TeksZeroKan.displayMobile),
            const SizedBox(height: 12),
            TextField(
              controller: _kontrol,
              style: TeksZeroKan.bodyMd,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search, color: WarnaZeroKan.voidEmerald),
                hintText: 'Cari judul game indie...',
              ),
              onChanged: (teks) {
                context.read<GameProvider>().setKataKunci(teks);
              },
            ),
            if (provider.genreCari != 'Semua') ...[
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerLeft,
                child: ChipGenre(
                  label: provider.genreCari,
                  aktif: true,
                  onTap: () {},
                  onHapus: () {
                    context.read<GameProvider>().setGenreCari('Semua');
                  },
                ),
              ),
            ],
            const SizedBox(height: 24),
            const JudulSeksi(judul: 'Pilih kategori'),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.7,
              children: daftarGenre.map((genre) {
                return _kartuGenre(context, provider, genre);
              }).toList(),
            ),
            const SizedBox(height: 24),
            JudulSeksi(
              judul: adaFilter ? 'Hasil' : 'Semua game',
              keterangan: '${hasil.length} hasil',
            ),
            const SizedBox(height: 12),
            if (provider.loading)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: Center(
                  child: CircularProgressIndicator(
                    color: WarnaZeroKan.deepForest,
                  ),
                ),
              )
            else if (hasil.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: PesanStatus(
                  ikon: Icons.search_off,
                  teks: 'Tidak ada game yang cocok.',
                ),
              )
            else
              ...hasil.map((game) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: KartuGame(
                    game: game,
                    onTap: () => _buka(context, game),
                  ),
                );
              }),
          ],
        );
      },
    );
  }

  void _buka(BuildContext context, Game game) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailGame(game: game)),
    );
  }

  Widget _kartuGenre(BuildContext context, GameProvider provider, String genre) {
    final aktif = provider.genreCari == genre;
    return Material(
      color: aktif ? WarnaZeroKan.jadePop : WarnaZeroKan.mintTipis,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
      ),
      child: InkWell(
        customBorder: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        onTap: () {
          context.read<GameProvider>().setGenreCari(aktif ? 'Semua' : genre);
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(ikonGenre(genre), color: WarnaZeroKan.deepForest),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    genre.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TeksZeroKan.titleMd,
                  ),
                  Text(
                    '${provider.jumlahGenre(genre)} GAME',
                    style: TeksZeroKan.monoSm.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
