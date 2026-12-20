import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/library_provider.dart';
import '../services/api_service.dart';
import '../theme/warna_zerokan.dart';
import '../utils/format.dart';
import '../utils/helper.dart';
import '../widgets/carousel_gambar.dart';
import '../widgets/judul_seksi.dart';
import '../widgets/label_pill.dart';
import '../widgets/logo_studio.dart';
import '../widgets/tombol_ink.dart';
import 'form_game.dart';

class DetailGame extends StatefulWidget {
  final Game game;

  const DetailGame({super.key, required this.game});

  @override
  State<DetailGame> createState() => _DetailGameState();
}

class _DetailGameState extends State<DetailGame> {
  void _konfirmasiHapus() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          content: const Text('Yakin hapus game ini?'),
          actions: [
            TombolInk(
              label: 'Hapus',
              kecil: true,
              onPressed: () {
                Navigator.pop(dialogContext);
                _hapus();
              },
            ),
            TombolInk(
              label: 'Batal',
              kecil: true,
              bayangan: false,
              warna: WarnaZeroKan.putih,
              warnaTeks: WarnaZeroKan.voidEmerald,
              onPressed: () {
                Navigator.pop(dialogContext);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _hapus() async {
    final token = context.read<AuthProvider>().token;
    if (token == null) return;

    final navigator = Navigator.of(context);
    final provider = context.read<GameProvider>();

    tampilkanLoading(context);
    final hasil = await provider.hapusGame(token: token, id: widget.game.id!);
    navigator.pop();

    if (hasil.berhasil) {
      tampilkanPesan('Game berhasil dihapus!');
      navigator.pop();
    } else {
      tampilkanPesan(hasil.pesan.isEmpty ? 'Game gagal dihapus!' : hasil.pesan);
    }
  }

  @override
  Widget build(BuildContext context) {
    final game =
        context.watch<GameProvider>().cariGame(widget.game.id!) ?? widget.game;
    final studioSaya = context.watch<AuthProvider>().akun?.studio;
    final pemilik =
        studioSaya != null && game.idStudio == studioSaya.id.toString();

    return Scaffold(
      appBar: AppBar(
        title: const Text('DETAIL GAME'),
        actions: pemilik
            ? [
                IconButton(
                  tooltip: 'Ubah game',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormGame(game: game),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit),
                ),
                IconButton(
                  tooltip: 'Hapus game',
                  onPressed: () {
                    _konfirmasiHapus();
                  },
                  icon: const Icon(Icons.delete),
                ),
              ]
            : null,
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          CarouselGambar(game: game),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(game.judul.toUpperCase(), style: TeksZeroKan.displayMobile),
                const SizedBox(height: 12),
                Row(
                  children: [
                    LogoStudio(
                      nama: game.namaStudio,
                      path: game.logoStudio,
                      ukuran: 40,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'STUDIO',
                            style: TeksZeroKan.monoSm.copyWith(
                              fontSize: 10,
                              color: WarnaZeroKan.deepForest,
                            ),
                          ),
                          Text(
                            game.namaStudio,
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
                _metrik(game),
                const SizedBox(height: 16),
                Consumer<LibraryProvider>(
                  builder: (context, library, child) {
                    final dimiliki = library.sudahDimiliki(game.id!);
                    final label = dimiliki
                        ? 'Sudah di koleksi'
                        : (game.harga == 0
                              ? 'Unduh gratis'
                              : 'Beli ${formatRupiah(game.harga)}');
                    return TombolInk(
                      label: label,
                      ikon: dimiliki ? Icons.check : Icons.download,
                      penuh: true,
                      onPressed: dimiliki
                          ? null
                          : () {
                              library.tambah(game.id!);
                              tampilkanPesan('${game.judul} masuk ke koleksi');
                              final token = context.read<AuthProvider>().token;
                              if (token != null) {
                                ApiService.catatUnduhan(
                                  token: token,
                                  idGame: game.id!,
                                );
                              }
                            },
                    );
                  },
                ),
                const SizedBox(height: 24),
                const JudulSeksi(judul: 'Tentang game'),
                const SizedBox(height: 8),
                Text(game.deskripsi, style: TeksZeroKan.bodyMd),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    LabelPill(teks: game.genre),
                    const LabelPill(
                      teks: '0% komisi',
                      latar: WarnaZeroKan.mintCream,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _metrik(Game game) {
    Widget sel(String label, String nilai, {bool garisKiri = false}) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          decoration: BoxDecoration(
            border: garisKiri
                ? const Border(
                    left: BorderSide(
                      color: WarnaZeroKan.voidEmerald,
                      width: 2,
                    ),
                  )
                : null,
          ),
          child: Column(
            children: [
              Text(
                label.toUpperCase(),
                style: TeksZeroKan.monoSm.copyWith(
                  fontSize: 10,
                  color: WarnaZeroKan.deepForest,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                nilai,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TeksZeroKan.titleMd,
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: WarnaZeroKan.mintTipis,
        border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          sel('Rating', game.teksRating),
          sel('Harga', game.teksHarga, garisKiri: true),
          sel('Genre', game.genre, garisKiri: true),
        ],
      ),
    );
  }
}
