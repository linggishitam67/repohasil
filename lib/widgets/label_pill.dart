import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class LabelPill extends StatelessWidget {
  final String teks;
  final Color latar;
  final Color warnaTeks;
  final bool kotak;

  const LabelPill({
    super.key,
    required this.teks,
    this.latar = WarnaZeroKan.jadePop,
    this.warnaTeks = WarnaZeroKan.voidEmerald,
    this.kotak = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: latar,
        border: Border.all(color: WarnaZeroKan.voidEmerald, width: 1.5),
        borderRadius: BorderRadius.circular(kotak ? 4 : 999),
      ),
      child: Text(
        teks.toUpperCase(),
        style: TeksZeroKan.monoSm.copyWith(color: warnaTeks, fontSize: 11),
      ),
    );
  }
}
