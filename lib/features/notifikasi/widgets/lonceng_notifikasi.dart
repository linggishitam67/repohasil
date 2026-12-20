import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../providers/notifikasi_provider.dart';
import '../../../theme/warna_zerokan.dart';
import '../pages/halaman_notifikasi.dart';

class LoncengNotifikasi extends StatelessWidget {
  const LoncengNotifikasi({super.key});

  @override
  Widget build(BuildContext context) {
    return Selector<NotifikasiProvider, int>(
      selector: (context, provider) => provider.belumDibaca,
      builder: (context, jumlah, child) {
        return IconButton(
          tooltip: 'Notifikasi',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const HalamanNotifikasi(),
              ),
            );
          },
          icon: Badge(
            isLabelVisible: jumlah > 0,
            label: Text('$jumlah'),
            backgroundColor: WarnaZeroKan.deepForest,
            textColor: WarnaZeroKan.mintCream,
            child: const Icon(
              Icons.notifications,
              color: WarnaZeroKan.voidEmerald,
            ),
          ),
        );
      },
    );
  }
}
