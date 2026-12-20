import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';
import 'tombol_ink.dart';

class PesanStatus extends StatelessWidget {
  final IconData ikon;
  final String teks;
  final String? labelTombol;
  final VoidCallback? onTombol;

  const PesanStatus({
    super.key,
    required this.ikon,
    required this.teks,
    this.labelTombol,
    this.onTombol,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(ikon, size: 48, color: WarnaZeroKan.deepForest),
            const SizedBox(height: 12),
            Text(teks, textAlign: TextAlign.center, style: TeksZeroKan.bodyMd),
            if (labelTombol != null && onTombol != null) ...[
              const SizedBox(height: 16),
              TombolInk(
                label: labelTombol!,
                onPressed: onTombol,
                warna: WarnaZeroKan.jadePop,
                warnaTeks: WarnaZeroKan.voidEmerald,
                bayangan: false,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
