import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/judul_seksi.dart';
import '../widgets/label_pill.dart';
import '../widgets/logo_studio.dart';
import '../widgets/pesan_status.dart';
import '../widgets/tombol_ink.dart';
import 'daftar_studio.dart';

class ProfilStudio extends StatelessWidget {
  const ProfilStudio({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<AuthProvider, GameProvider>(
      builder: (context, auth, provider, child) {
        final akun = auth.akun;
        final studio = akun?.studio;
        if (studio == null) {
          return const PesanStatus(
            ikon: Icons.storefront,
            teks: 'Studio belum terdaftar.',
          );
        }

        final jumlahGame = provider.gameStudio(studio.id.toString()).length;

        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LogoStudio(nama: studio.nama, path: studio.logo, ukuran: 96),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const LabelPill(teks: 'Profil studio'),
                      const SizedBox(height: 8),
                      Text(
                        studio.nama.toUpperCase(),
                        style: TeksZeroKan.headlineMd,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              studio.deskripsi.isEmpty
                  ? 'Belum ada deskripsi studio.'
                  : studio.deskripsi,
              style: TeksZeroKan.bodyMd,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: WarnaZeroKan.mintTipis,
                border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'GAME DI-DROP',
                    style: TeksZeroKan.monoSm.copyWith(
                      color: WarnaZeroKan.deepForest,
                    ),
                  ),
                  Text('$jumlahGame', style: TeksZeroKan.titleMd),
                ],
              ),
            ),
            const SizedBox(height: 16),
            TombolInk(
              label: 'Ubah profil studio',
              ikon: Icons.edit,
              penuh: true,
              bayangan: false,
              warna: WarnaZeroKan.jadePop,
              warnaTeks: WarnaZeroKan.voidEmerald,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FormStudio()),
                );
              },
            ),
            const SizedBox(height: 24),
            const JudulSeksi(judul: 'Pemilik akun'),
            const SizedBox(height: 8),
            Text(akun?.nama ?? '', style: TeksZeroKan.titleMd),
            Text(akun?.email ?? '', style: TeksZeroKan.bodySm),
            const SizedBox(height: 16),
            TombolInk(
              label: 'Kembali ke mode pelanggan',
              ikon: Icons.swap_horiz,
              penuh: true,
              bayangan: false,
              warna: WarnaZeroKan.putih,
              warnaTeks: WarnaZeroKan.voidEmerald,
              onPressed: () {
                context.read<AuthProvider>().setModeDeveloper(false);
              },
            ),
            const SizedBox(height: 12),
            TombolInk(
              label: 'Keluar',
              ikon: Icons.logout,
              penuh: true,
              bayangan: false,
              warna: WarnaZeroKan.putih,
              warnaTeks: WarnaZeroKan.voidEmerald,
              onPressed: () {
                context.read<AuthProvider>().signOut();
              },
            ),
          ],
        );
      },
    );
  }
}
