import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../providers/library_provider.dart';
import '../utils/format.dart';
import '../widgets/cover_game.dart';
import 'detail_game.dart';

class LibraryGame extends StatelessWidget {
  const LibraryGame({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Library Saya')),
      body: Consumer2<GameProvider, LibraryProvider>(
        builder: (context, gameProvider, library, child) {
          final daftar = gameProvider.semuaGame.where((game) {
            return library.sudahDimiliki(game.id!);
          }).toList();

          if (daftar.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'Library masih kosong. Beli atau unduh game dari Etalase.',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: daftar.length,
            itemBuilder: (context, index) {
              final game = daftar[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailGame(game: game),
                      ),
                    );
                  },
                  leading: Container(
                    width: 48,
                    height: 48,
                    clipBehavior: Clip.antiAlias,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: CoverGame(game: game, ukuranIkon: 24),
                  ),
                  title: Text(game.judul),
                  subtitle: Text('${game.developer} - ${formatRupiah(game.harga)}'),
                  trailing: IconButton(
                    onPressed: () {
                      library.hapus(game.id!);
                    },
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
