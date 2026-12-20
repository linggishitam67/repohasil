import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class JudulSeksi extends StatelessWidget {
  final String judul;
  final String? keterangan;

  const JudulSeksi({super.key, required this.judul, this.keterangan});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: Text(judul.toUpperCase(), style: TeksZeroKan.headlineMd),
        ),
        if (keterangan != null)
          Text(
            keterangan!.toUpperCase(),
            style: TeksZeroKan.monoSm.copyWith(color: WarnaZeroKan.deepForest),
          ),
      ],
    );
  }
}
