import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class HeaderZeroKan extends StatelessWidget {
  final String label;
  final Widget? aksi;

  const HeaderZeroKan({super.key, this.label = 'MEATGRINDER', this.aksi});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: const BoxDecoration(
        color: WarnaZeroKan.putih,
        border: Border(
          bottom: BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: WarnaZeroKan.crimsonRush,
              border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
            ),
            child: Text(
              'ZEROKAN',
              style: TeksZeroKan.headlineMd.copyWith(
                color: WarnaZeroKan.putih,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TeksZeroKan.monoSm.copyWith(
                color: WarnaZeroKan.deepForest,
                letterSpacing: 1,
              ),
            ),
          ),
          ?aksi,
        ],
      ),
    );
  }
}
