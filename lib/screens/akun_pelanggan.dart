import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/auth_provider.dart';
import '../theme/warna_zerokan.dart';
import '../utils/format.dart';
import '../utils/helper.dart';
import '../widgets/judul_seksi.dart';
import '../widgets/label_pill.dart';
import '../widgets/logo_studio.dart';
import '../widgets/tombol_ink.dart';
import 'daftar_studio.dart';

class AkunPelanggan extends StatefulWidget {
  const AkunPelanggan({super.key});

  @override
  State<AkunPelanggan> createState() => _AkunPelangganState();
}

class _AkunPelangganState extends State<AkunPelanggan> {
  int _donasi = 5000;

  Future<void> _kirimDonasi() async {
    final auth = context.read<AuthProvider>();
    final navigator = Navigator.of(context);
    final nominal = _donasi;

    tampilkanLoading(context);
    final hasil = await auth.kirimDonasi(nominal);
    navigator.pop();

    if (hasil.berhasil) {
      tampilkanPesan('Terima kasih! Donasi ${formatRupiah(nominal)} untuk ZeroKan tercatat.');
    } else {
      tampilkanPesan(hasil.pesan.isEmpty ? 'Donasi gagal dikirim.' : hasil.pesan);
    }
  }

  BoxDecoration _kotak(Color warna) {
    return BoxDecoration(
      color: warna,
      border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
      borderRadius: BorderRadius.circular(8),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final akun = auth.akun;
    final studio = akun?.studio;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Text('AKUN SAYA', style: TeksZeroKan.displayMobile),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: _kotak(WarnaZeroKan.mintTipis),
          child: Row(
            children: [
              LogoStudio(nama: akun?.nama ?? '', ukuran: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      akun?.nama ?? 'Pengguna',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TeksZeroKan.titleMd,
                    ),
                    Text(
                      akun?.email ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TeksZeroKan.bodySm,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const JudulSeksi(judul: 'Jadi developer'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: _kotak(WarnaZeroKan.mintCream),
          child: studio == null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LabelPill(teks: 'Belum terdaftar', latar: WarnaZeroKan.putih),
                    const SizedBox(height: 8),
                    Text('DAFTARKAN STUDIO KAMU', style: TeksZeroKan.headlineMd),
                    const SizedBox(height: 4),
                    Text(
                      'Untuk drop game, kamu perlu profil studio: nama studio dan logo. Akun biasa tetap bisa mengambil game.',
                      style: TeksZeroKan.bodyMd,
                    ),
                    const SizedBox(height: 16),
                    TombolInk(
                      label: 'Daftar studio',
                      ikon: Icons.storefront,
                      penuh: true,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FormStudio(),
                          ),
                        );
                      },
                    ),
                  ],
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        LogoStudio(
                          nama: studio.nama,
                          path: studio.logo,
                          ukuran: 56,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const LabelPill(teks: 'Studio kamu'),
                              const SizedBox(height: 4),
                              Text(
                                studio.nama.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TeksZeroKan.titleMd,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TombolInk(
                      label: 'Buka mode developer',
                      ikon: Icons.swap_horiz,
                      penuh: true,
                      onPressed: () {
                        context.read<AuthProvider>().setModeDeveloper(true);
                      },
                    ),
                  ],
                ),
        ),
        const SizedBox(height: 24),
        const JudulSeksi(judul: 'Dukung ZeroKan'),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: _kotak(WarnaZeroKan.mintTipis),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Donasi ini untuk pengelola ZeroKan, bukan untuk developer game.',
                style: TeksZeroKan.bodyMd,
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TombolInk(
                    label: '',
                    ikon: Icons.remove,
                    kecil: true,
                    bayangan: false,
                    warna: WarnaZeroKan.putih,
                    warnaTeks: WarnaZeroKan.voidEmerald,
                    onPressed: () {
                      setState(() {
                        if (_donasi > 0) {
                          _donasi -= 5000;
                        }
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  Text(
                    _donasi == 0 ? 'Rp0' : formatRupiah(_donasi),
                    style: TeksZeroKan.headlineMd,
                  ),
                  const SizedBox(width: 16),
                  TombolInk(
                    label: '',
                    ikon: Icons.add,
                    kecil: true,
                    bayangan: false,
                    warna: WarnaZeroKan.putih,
                    warnaTeks: WarnaZeroKan.voidEmerald,
                    onPressed: () {
                      setState(() {
                        _donasi += 5000;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TombolInk(
                label: 'Kirim donasi',
                ikon: Icons.favorite_border,
                penuh: true,
                bayangan: false,
                warna: WarnaZeroKan.jadePop,
                warnaTeks: WarnaZeroKan.voidEmerald,
                onPressed: _donasi == 0
                    ? null
                    : () {
                        _kirimDonasi();
                      },
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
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
  }
}
