import 'package:flutter/material.dart';

import '../features/notifikasi/widgets/lonceng_notifikasi.dart';
import '../widgets/header_zerokan.dart';
import '../widgets/nav_bawah.dart';
import 'akun_pelanggan.dart';
import 'beranda_game.dart';
import 'cari_game.dart';
import 'koleksi_game.dart';

class ShellPelanggan extends StatefulWidget {
  const ShellPelanggan({super.key});

  @override
  State<ShellPelanggan> createState() => _ShellPelangganState();
}

class _ShellPelangganState extends State<ShellPelanggan> {
  int _indeks = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const HeaderZeroKan(aksi: LoncengNotifikasi()),
            Expanded(
              child: IndexedStack(
                index: _indeks,
                children: const [
                  BerandaGame(),
                  CariGame(),
                  KoleksiGame(),
                  AkunPelanggan(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavBawah(
        indeks: _indeks,
        item: const [
          (Icons.home, 'Beranda'),
          (Icons.search, 'Cari'),
          (Icons.sports_esports, 'Koleksi'),
          (Icons.person, 'Akun'),
        ],
        onPilih: (nilai) {
          setState(() {
            _indeks = nilai;
          });
        },
      ),
    );
  }
}
