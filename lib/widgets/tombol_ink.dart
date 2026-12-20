import 'package:flutter/material.dart';

import '../theme/warna_zerokan.dart';

class TombolInk extends StatefulWidget {
  final String label;
  final IconData? ikon;
  final VoidCallback? onPressed;
  final Color warna;
  final Color warnaTeks;
  final bool bayangan;
  final bool penuh;
  final bool kecil;

  const TombolInk({
    super.key,
    required this.label,
    required this.onPressed,
    this.ikon,
    this.warna = WarnaZeroKan.crimsonRush,
    this.warnaTeks = WarnaZeroKan.putih,
    this.bayangan = true,
    this.penuh = false,
    this.kecil = false,
  });

  @override
  State<TombolInk> createState() => _TombolInkState();
}

class _TombolInkState extends State<TombolInk> {
  bool _ditekan = false;

  void _atur(bool nilai) {
    if (_ditekan != nilai) {
      setState(() {
        _ditekan = nilai;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final aktif = widget.onPressed != null;
    final latar = aktif ? widget.warna : WarnaZeroKan.mintTebal;
    final warnaTeks = aktif ? widget.warnaTeks : WarnaZeroKan.deepForest;
    final geser = _ditekan && aktif;
    final ukuranIkon = widget.kecil ? 16.0 : 20.0;
    final adaLabel = widget.label.isNotEmpty;

    return Semantics(
      button: true,
      enabled: aktif,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => _atur(true),
        onTapUp: (_) => _atur(false),
        onTapCancel: () => _atur(false),
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 90),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(
            geser ? 2 : 0,
            geser ? 2 : 0,
            0,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: widget.kecil ? 12 : 16,
            vertical: widget.kecil ? 8 : 12,
          ),
          decoration: BoxDecoration(
            color: latar,
            border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
            borderRadius: BorderRadius.circular(4),
            boxShadow: (widget.bayangan && aktif && !geser)
                ? const [
                    BoxShadow(
                      color: WarnaZeroKan.voidEmerald,
                      offset: Offset(2, 2),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: widget.penuh ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.ikon != null)
                Icon(widget.ikon, size: ukuranIkon, color: warnaTeks),
              if (widget.ikon != null && adaLabel) const SizedBox(width: 6),
              if (adaLabel)
                Flexible(
                  child: Text(
                    widget.label.toUpperCase(),
                    overflow: TextOverflow.ellipsis,
                    style: TeksZeroKan.labelLg.copyWith(
                      color: warnaTeks,
                      fontSize: widget.kecil ? 12 : 14,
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
