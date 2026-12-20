import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../features/notifikasi/widgets/lonceng_notifikasi.dart';
import '../providers/auth_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/header_zerokan.dart';
import '../widgets/nav_bawah.dart';
import '../widgets/tombol_ink.dart';
import 'game_saya.dart';
import 'profil_studio.dart';

class ShellDeveloper extends StatefulWidget {
  const ShellDeveloper({super.key});

  @override
  State<ShellDeveloper> createState() => _ShellDeveloperState();
}

class _ShellDeveloperState extends State<ShellDeveloper> {
  int _indeks = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            HeaderZeroKan(
              label: 'MODE STUDIO',
              aksi: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const LoncengNotifikasi(),
                  TombolInk(
                    label: 'Pelanggan',
                    ikon: Icons.swap_horiz,
                    kecil: true,
                    bayangan: false,
                    warna: WarnaZeroKan.jadePop,
                    warnaTeks: WarnaZeroKan.voidEmerald,
                    onPressed: () {
                      context.read<AuthProvider>().setModeDeveloper(false);
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: _indeks,
                children: const [GameSaya(), ProfilStudio()],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavBawah(
        indeks: _indeks,
        item: const [
          (Icons.sports_esports, 'Game saya'),
          (Icons.storefront, 'Studio'),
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
