import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class ChipGenre extends StatelessWidget {
  final String label;
  final bool aktif;
  final VoidCallback onTap;
  final VoidCallback? onHapus;

  const ChipGenre({
    super.key,
    required this.label,
    required this.aktif,
    required this.onTap,
    this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: aktif ? WarnaZeroKan.jadePop : WarnaZeroKan.putih,
      shape: const StadiumBorder(
        side: BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(label.toUpperCase(), style: TeksZeroKan.monoSm),
              if (onHapus != null) ...[
                const SizedBox(width: 6),
                GestureDetector(
                  onTap: onHapus,
                  child: const Icon(
                    Icons.close,
                    size: 16,
                    color: WarnaZeroKan.voidEmerald,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
