import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/notifikasi_provider.dart';
import '../../../theme/warna_zerokan.dart';
import '../../../utils/navigasi_notifikasi.dart';
import '../../../widgets/pesan_status.dart';
import '../widgets/kartu_notifikasi.dart';

class HalamanNotifikasi extends StatefulWidget {
  const HalamanNotifikasi({super.key});

  @override
  State<HalamanNotifikasi> createState() => _HalamanNotifikasiState();
}

class _HalamanNotifikasiState extends State<HalamanNotifikasi> {
  late final int _batasBaru;

  @override
  void initState() {
    super.initState();
    final provider = context.read<NotifikasiProvider>();
    _batasBaru = provider.terakhirDilihat;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      provider.muat(diam: true).then((_) => provider.tandaiDibaca());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NOTIFIKASI'),
        actions: [
          IconButton(
            tooltip: 'Muat ulang',
            onPressed: () {
              context.read<NotifikasiProvider>().muat();
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Consumer<NotifikasiProvider>(
        builder: (context, provider, child) {
          if (provider.loading) {
            return const Center(
              child: CircularProgressIndicator(color: WarnaZeroKan.deepForest),
            );
          }
          if (provider.error) {
            return PesanStatus(
              ikon: Icons.wifi_off,
              teks: 'Gagal memuat notifikasi. Periksa koneksi dan IP.',
              labelTombol: 'Coba lagi',
              onTombol: () {
                context.read<NotifikasiProvider>().muat();
              },
            );
          }
          if (provider.daftar.isEmpty) {
            return const PesanStatus(
              ikon: Icons.notifications_none,
              teks: 'Belum ada notifikasi.',
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: provider.daftar.length,
            separatorBuilder: (context, indeks) => const SizedBox(height: 12),
            itemBuilder: (context, indeks) {
              final item = provider.daftar[indeks];
              return KartuNotifikasi(
                notifikasi: item,
                baru: item.id > _batasBaru,
                onTap: () {
                  final idGame = item.idGame;
                  if (idGame != null && idGame.isNotEmpty) {
                    bukaTujuanNotifikasi({'id_game': idGame});
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}
