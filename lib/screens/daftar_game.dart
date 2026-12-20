import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/game.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../providers/library_provider.dart';
import '../utils/format.dart';
import '../widgets/cover_game.dart';
import 'detail_game.dart';
import 'form_game.dart';
import 'library_game.dart';

final List<String> _filterGenre = ['Semua', ...daftarGenre];

class DaftarGame extends StatelessWidget {
  const DaftarGame({super.key});

  @override
  Widget build(BuildContext context) {
    final warna = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('ZeroKan'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<GameProvider>().ambilData();
            },
            icon: const Icon(Icons.refresh),
          ),
          Selector<LibraryProvider, int>(
            selector: (context, library) => library.jumlah,
            builder: (context, jumlah, child) {
              return IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LibraryGame(),
                    ),
                  );
                },
                icon: Badge(
                  isLabelVisible: jumlah > 0,
                  label: Text('$jumlah'),
                  child: const Icon(Icons.video_library),
                ),
              );
            },
          ),
          Consumer<AuthProvider>(
            builder: (context, auth, child) {
              final user = auth.user;
              final nama = user?.displayName ?? 'Pengguna';
              return PopupMenuButton<String>(
                icon: CircleAvatar(
                  radius: 14,
                  child: Text(nama.isNotEmpty ? nama[0].toUpperCase() : '?'),
                ),
                onSelected: (nilai) {
                  if (nilai == 'keluar') {
                    context.read<AuthProvider>().signOut();
                  }
                },
                itemBuilder: (context) {
                  return [
                    PopupMenuItem<String>(
                      enabled: false,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nama,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(user?.email ?? ''),
                        ],
                      ),
                    ),
                    const PopupMenuItem<String>(
                      value: 'keluar',
                      child: Row(
                        children: [
                          Icon(Icons.logout),
                          SizedBox(width: 8),
                          Text('Keluar'),
                        ],
                      ),
                    ),
                  ];
                },
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: warna.primaryContainer,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.volunteer_activism, color: warna.onPrimaryContainer),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Upload gratis. 0% bagi hasil. Harga game ditentukan developer.',
                    style: TextStyle(color: warna.onPrimaryContainer),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'Cari game indie...',
                border: OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: (teks) {
                context.read<GameProvider>().setKataKunci(teks);
              },
            ),
          ),
          Selector<GameProvider, String>(
            selector: (context, provider) => provider.genreCari,
            builder: (context, genreCari, child) {
              return SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: _filterGenre.map((genre) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: ChoiceChip(
                        label: Text(genre),
                        selected: genreCari == genre,
                        onSelected: (dipilih) {
                          context.read<GameProvider>().setGenreCari(genre);
                        },
                      ),
                    );
                  }).toList(),
                ),
              );
            },
          ),
          Expanded(
            child: Consumer<GameProvider>(
              builder: (context, provider, child) {
                return _isiDaftar(context, provider);
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FormGame()),
          );
        },
        icon: const Icon(Icons.upload),
        label: const Text('Upload Game'),
      ),
    );
  }

  Widget _isiDaftar(BuildContext context, GameProvider provider) {
    if (provider.loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off, size: 48),
              const SizedBox(height: 8),
              const Text(
                'Gagal memuat data. Periksa koneksi dan IP di config/api_config.dart.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  context.read<GameProvider>().ambilData();
                },
                child: const Text('Coba Lagi'),
              ),
            ],
          ),
        ),
      );
    }
    final hasil = provider.gameCari;
    if (hasil.isEmpty) {
      return const Center(child: Text('Game tidak ditemukan'));
    }
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
      itemCount: hasil.length,
      itemBuilder: (context, index) {
        return _kartuGame(context, hasil[index]);
      },
    );
  }

  Widget _kartuGame(BuildContext context, Game game) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailGame(game: game)),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: CoverGame(game: game, ukuranIkon: 32),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      game.judul,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(game.developer),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        const SizedBox(width: 2),
                        Text(game.teksRating),
                        const SizedBox(width: 10),
                        Text(game.genre),
                      ],
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatRupiah(game.harga),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Selector<LibraryProvider, bool>(
                    selector: (context, library) =>
                        library.sudahDimiliki(game.id!),
                    builder: (context, dimiliki, child) {
                      if (!dimiliki) return const SizedBox.shrink();
                      return const Padding(
                        padding: EdgeInsets.only(top: 4),
                        child: Icon(
                          Icons.check_circle,
                          size: 18,
                          color: Colors.green,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
