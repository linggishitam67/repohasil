import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/kartu_game.dart';
import '../widgets/label_pill.dart';
import '../widgets/pesan_status.dart';
import '../widgets/tombol_ink.dart';
import 'detail_game.dart';
import 'form_game.dart';

class GameSaya extends StatelessWidget {
  const GameSaya({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GameProvider, AuthProvider>(
      builder: (context, provider, auth, child) {
        final studio = auth.akun?.studio;
        if (studio == null) {
          return const PesanStatus(
            ikon: Icons.storefront,
            teks: 'Studio belum terdaftar.',
          );
        }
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

        final daftar = provider.gameStudio(studio.id.toString());

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Text('GAME SAYA', style: TeksZeroKan.displayMobile),
                ),
                const SizedBox(width: 8),
                LabelPill(teks: '${daftar.length} game'),
              ],
            ),
            const SizedBox(height: 16),
            TombolInk(
              label: 'Drop game baru',
              ikon: Icons.upload_file,
              penuh: true,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FormGame()),
                );
              },
            ),
            const SizedBox(height: 16),
            if (daftar.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 24),
                child: PesanStatus(
                  ikon: Icons.sports_esports,
                  teks: 'Belum ada game dari studio kamu. Drop game pertamamu.',
                ),
              )
            else
              ...daftar.map((game) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: KartuGame(
                    game: game,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailGame(game: game),
                        ),
                      );
                    },
                  ),
                );
              }),
          ],
        );
      },
    );
  }
}
