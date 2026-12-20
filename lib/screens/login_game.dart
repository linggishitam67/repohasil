import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/warna_zerokan.dart';
import '../widgets/label_pill.dart';
import '../widgets/tombol_ink.dart';

class LoginGame extends StatelessWidget {
  const LoginGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: WarnaZeroKan.crimsonRush,
                    border: Border.all(
                      color: WarnaZeroKan.voidEmerald,
                      width: 2,
                    ),
                  ),
                  child: Text(
                    'ZEROKAN',
                    style: TeksZeroKan.displayMobile.copyWith(
                      color: WarnaZeroKan.putih,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const LabelPill(teks: 'Meatgrinder'),
                const SizedBox(height: 24),
                Text('GAME INDIE, LANGSUNG DROP.', style: TeksZeroKan.headlineMd),
                const SizedBox(height: 8),
                Text(
                  'Masuk dengan akun Google untuk ambil game, simpan koleksi, '
                  'dan drop game kamu sendiri tanpa komisi.',
                  style: TeksZeroKan.bodyMd,
                ),
                const SizedBox(height: 32),
                Consumer<AuthProvider>(
                  builder: (context, auth, child) {
                    if (auth.loading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: WarnaZeroKan.deepForest,
                        ),
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TombolInk(
                          label: 'Masuk dengan Google',
                          ikon: Icons.login,
                          penuh: true,
                          warna: WarnaZeroKan.jadePop,
                          warnaTeks: WarnaZeroKan.voidEmerald,
                          onPressed: () {
                            auth.signInWithGoogle();
                          },
                        ),
                        if (auth.pesanError != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Text(
                              auth.pesanError!,
                              style: TeksZeroKan.bodyMd.copyWith(
                                color: WarnaZeroKan.crimsonRush,
                              ),
                            ),
                          ),
                      ],
                    );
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
