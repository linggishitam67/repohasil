import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/tombol_ink.dart';

class MemuatAkun extends StatelessWidget {
  const MemuatAkun({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final sedangMemuat = auth.menunggu || auth.memulihkan;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: sedangMemuat
                ? Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CircularProgressIndicator(
                        color: WarnaZeroKan.deepForest,
                      ),
                      const SizedBox(height: 16),
                      Text('Memuat akun...', style: TeksZeroKan.bodyMd),
                    ],
                  )
                : Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.wifi_off,
                        size: 48,
                        color: WarnaZeroKan.deepForest,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        auth.pesanError ?? 'Gagal memuat akun.',
                        textAlign: TextAlign.center,
                        style: TeksZeroKan.bodyMd,
                      ),
                      const SizedBox(height: 16),
                      TombolInk(
                        label: 'Coba lagi',
                        warna: WarnaZeroKan.jadePop,
                        warnaTeks: WarnaZeroKan.voidEmerald,
                        onPressed: () {
                          context.read<AuthProvider>().pulihkanSesi();
                        },
                      ),
                      const SizedBox(height: 12),
                      TombolInk(
                        label: 'Keluar',
                        bayangan: false,
                        warna: WarnaZeroKan.putih,
                        warnaTeks: WarnaZeroKan.voidEmerald,
                        onPressed: () {
                          context.read<AuthProvider>().signOut();
                        },
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}
