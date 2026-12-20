import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class NavBawah extends StatelessWidget {
  final int indeks;
  final ValueChanged<int> onPilih;
  final List<(IconData, String)> item;

  const NavBawah({
    super.key,
    required this.indeks,
    required this.onPilih,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: WarnaZeroKan.putih,
      child: SafeArea(
        top: false,
        child: Container(
          height: 72,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: WarnaZeroKan.voidEmerald, width: 2),
            ),
          ),
          child: Row(
            children: [
              for (int i = 0; i < item.length; i++)
                Expanded(
                  child: InkWell(
                    onTap: () => onPilih(i),
                    child: Center(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: i == indeks
                            ? BoxDecoration(
                                color: WarnaZeroKan.jadePop,
                                border: Border.all(
                                  color: WarnaZeroKan.voidEmerald,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(4),
                              )
                            : null,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item[i].$1,
                              size: 22,
                              color: WarnaZeroKan.voidEmerald,
                            ),
                            Text(
                              item[i].$2.toUpperCase(),
                              style: TeksZeroKan.monoSm.copyWith(fontSize: 10),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
