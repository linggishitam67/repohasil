import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../config/api_config.dart';
import '../models/game.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../theme/warna_zerokan.dart';
import '../utils/format.dart';
import '../utils/helper.dart';
import '../widgets/chip_genre.dart';
import '../widgets/label_pill.dart';
import '../widgets/tombol_ink.dart';

class FormGame extends StatefulWidget {
  final Game? game;

  const FormGame({super.key, this.game});

  @override
  State<FormGame> createState() => _FormGameState();
}

class _FormGameState extends State<FormGame> {
  static const int _maksGambar = 6;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _judul;
  late final TextEditingController _deskripsi;
  late String _genre;
  late int _harga;
  final List<GambarGame> _gambarLama = [];
  final List<int> _idDihapus = [];
  final List<String> _gambarBaru = [];

  bool get _modeUbah => widget.game != null;
  int get _jumlahGambar => _gambarLama.length + _gambarBaru.length;

  @override
  void initState() {
    super.initState();
    final game = widget.game;
    _judul = TextEditingController(text: game?.judul ?? '');
    _deskripsi = TextEditingController(text: game?.deskripsi ?? '');
    _genre = game?.genre ?? daftarGenre.first;
    _harga = game?.harga ?? 0;
    if (game != null) _gambarLama.addAll(game.gambar);
  }

  @override
  void dispose() {
    _judul.dispose();
    _deskripsi.dispose();
    super.dispose();
  }

  Future<void> _tambahGambar() async {
    final sisa = _maksGambar - _jumlahGambar;
    if (sisa <= 0) return;

    final berkas = await ImagePicker().pickMultiImage(
      maxWidth: 1600,
      imageQuality: 85,
    );
    if (berkas.isEmpty) return;

    setState(() {
      _gambarBaru.addAll(berkas.take(sisa).map((item) => item.path));
    });
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    final token = context.read<AuthProvider>().token;
    if (token == null) return;

    final navigator = Navigator.of(context);
    final provider = context.read<GameProvider>();
    final game = Game(
      id: widget.game?.id,
      judul: _judul.text.trim(),
      genre: _genre,
      harga: _harga,
      deskripsi: _deskripsi.text.trim().isEmpty
          ? 'Belum ada deskripsi.'
          : _deskripsi.text.trim(),
      rating: widget.game?.rating ?? 0.0,
    );

    tampilkanLoading(context);
    final hasil = _modeUbah
        ? await provider.ubahGame(
            token: token,
            game: game,
            pathGambarBaru: _gambarBaru,
            idGambarDihapus: _idDihapus,
          )
        : await provider.tambahGame(
            token: token,
            game: game,
            pathGambar: _gambarBaru,
          );
    navigator.pop();

    if (hasil.berhasil) {
      tampilkanPesan(_modeUbah ? 'Game berhasil diubah!' : 'Game berhasil di-drop!');
      navigator.pop();
    } else {
      tampilkanPesan(hasil.pesan.isEmpty ? 'Game gagal disimpan!' : hasil.pesan);
    }
  }

  Widget _kotakGambar({required Widget gambar, required VoidCallback onHapus}) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: SizedBox(
        width: 96,
        height: 96,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  color: WarnaZeroKan.mintCream,
                  border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: gambar,
              ),
            ),
            Positioned(
              top: 4,
              right: 4,
              child: InkWell(
                onTap: onHapus,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: WarnaZeroKan.putih,
                    border: Border.all(
                      color: WarnaZeroKan.voidEmerald,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(
                    Icons.close,
                    size: 16,
                    color: WarnaZeroKan.voidEmerald,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _barisGambar() {
    return SizedBox(
      height: 96,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          if (_jumlahGambar < _maksGambar)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Material(
                color: WarnaZeroKan.mintTipis,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                  side: const BorderSide(
                    color: WarnaZeroKan.voidEmerald,
                    width: 2,
                  ),
                ),
                child: InkWell(
                  customBorder: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  onTap: () {
                    _tambahGambar();
                  },
                  child: SizedBox(
                    width: 96,
                    height: 96,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add_photo_alternate,
                          color: WarnaZeroKan.deepForest,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'TAMBAH',
                          style: TeksZeroKan.monoSm.copyWith(fontSize: 10),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ..._gambarLama.map((item) {
            return _kotakGambar(
              gambar: Image.network(
                ApiConfig.urlGambar(item.path),
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.broken_image);
                },
              ),
              onHapus: () {
                setState(() {
                  _gambarLama.remove(item);
                  _idDihapus.add(item.id);
                });
              },
            );
          }),
          ..._gambarBaru.map((path) {
            return _kotakGambar(
              gambar: Image.file(File(path), fit: BoxFit.cover),
              onHapus: () {
                setState(() {
                  _gambarBaru.remove(path);
                });
              },
            );
          }),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final namaStudio = context.read<AuthProvider>().akun?.studio?.nama ?? '';

    return Scaffold(
      appBar: AppBar(title: Text(_modeUbah ? 'UBAH GAME' : 'DROP GAME')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: WarnaZeroKan.mintCream,
                  border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.storefront, color: WarnaZeroKan.deepForest),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Atas nama studio $namaStudio. Biaya upload Rp0 dan tanpa komisi.',
                        style: TeksZeroKan.bodyMd,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _judul,
                style: TeksZeroKan.bodyMd,
                decoration: const InputDecoration(labelText: 'Judul game'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Judul game tidak boleh kosong!';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsi,
                maxLines: 3,
                style: TeksZeroKan.bodyMd,
                decoration: const InputDecoration(
                  labelText: 'Deskripsi singkat',
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text('GAMBAR', style: TeksZeroKan.labelLg),
                  const SizedBox(width: 8),
                  LabelPill(teks: '$_jumlahGambar/$_maksGambar'),
                ],
              ),
              const SizedBox(height: 8),
              _barisGambar(),
              const SizedBox(height: 4),
              Text(
                'Gambar pertama jadi sampul. JPG, PNG, atau WebP.',
                style: TeksZeroKan.bodySm,
              ),
              const SizedBox(height: 20),
              Text('GENRE', style: TeksZeroKan.labelLg),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: daftarGenre.map((genre) {
                  return ChipGenre(
                    label: genre,
                    aktif: _genre == genre,
                    onTap: () {
                      setState(() {
                        _genre = genre;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text('HARGA', style: TeksZeroKan.labelLg),
                  const SizedBox(width: 8),
                  const LabelPill(teks: 'Kamu yang tentukan'),
                ],
              ),
              const SizedBox(height: 8),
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
                        if (_harga > 0) {
                          _harga -= 5000;
                        }
                      });
                    },
                  ),
                  const SizedBox(width: 16),
                  Text(
                    _harga == 0 ? 'GRATIS' : formatRupiah(_harga),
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
                        _harga += 5000;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 24),
              TombolInk(
                label: _modeUbah ? 'Simpan perubahan' : 'Drop game',
                ikon: _modeUbah ? Icons.save : Icons.upload_file,
                penuh: true,
                onPressed: () {
                  _simpan();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
