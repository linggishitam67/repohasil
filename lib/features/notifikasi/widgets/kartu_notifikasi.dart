import 'package:flutter/material.dart';

import '../../../models/notifikasi.dart';
import '../../../theme/warna_zerokan.dart';
import '../../../utils/format.dart';
import '../../../widgets/label_pill.dart';

class KartuNotifikasi extends StatelessWidget {
  final Notifikasi notifikasi;
  final bool baru;
  final VoidCallback onTap;

  const KartuNotifikasi({
    super.key,
    required this.notifikasi,
    required this.baru,
    required this.onTap,
  });

  IconData get _ikon {
    switch (notifikasi.jenis) {
      case 'game_baru':
        return Icons.new_releases;
      case 'unduhan':
        return Icons.download_done;
      case 'studio':
        return Icons.storefront;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: baru ? WarnaZeroKan.mintTipis : WarnaZeroKan.putih,
        border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: WarnaZeroKan.mintCream,
                    border: Border.all(
                      color: WarnaZeroKan.voidEmerald,
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(_ikon, color: WarnaZeroKan.deepForest),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              notifikasi.judul.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TeksZeroKan.titleMd,
                            ),
                          ),
                          if (baru) ...[
                            const SizedBox(width: 8),
                            const LabelPill(teks: 'Baru', kotak: true),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(notifikasi.isi, style: TeksZeroKan.bodyMd),
                      const SizedBox(height: 6),
                      Text(
                        formatWaktu(notifikasi.waktu),
                        style: TeksZeroKan.monoSm.copyWith(
                          fontSize: 11,
                          color: WarnaZeroKan.deepForest,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
