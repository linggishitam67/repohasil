import 'package:flutter/material.dart';

import '../widgets/header_zerokan.dart';
import '../widgets/nav_bawah.dart';
import 'beranda_game.dart';
import 'cari_game.dart';
import 'form_game.dart';
import 'koleksi_game.dart';

class ShellUtama extends StatefulWidget {
  const ShellUtama({super.key});

  @override
  State<ShellUtama> createState() => _ShellUtamaState();
}

class _ShellUtamaState extends State<ShellUtama> {
  int _indeks = 0;

  void _bukaForm() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const FormGame()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const HeaderZeroKan(),
            Expanded(
              child: IndexedStack(
                index: _indeks,
                children: [
                  const BerandaGame(),
                  const CariGame(),
                  const KoleksiGame(),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _bukaForm,
        icon: const Icon(Icons.upload),
        label: const Text('Drop game'),
      ),
      bottomNavigationBar: NavBawah(
        indeks: _indeks,
        item: const [
          (Icons.home, 'Beranda'),
          (Icons.search, 'Cari'),
          (Icons.sports_esports, 'Koleksi'),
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
