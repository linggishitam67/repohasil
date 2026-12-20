import 'dart:io';

import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../theme/warna_zerokan.dart';

class LogoStudio extends StatelessWidget {
  final String nama;
  final String? path;
  final String? pathLokal;
  final double ukuran;

  const LogoStudio({
    super.key,
    required this.nama,
    this.path,
    this.pathLokal,
    this.ukuran = 48,
  });

  @override
  Widget build(BuildContext context) {
    final inisial = Center(
      child: Text(
        nama.isEmpty ? '?' : nama[0].toUpperCase(),
        style: TeksZeroKan.headlineMd.copyWith(fontSize: ukuran * 0.45),
      ),
    );

    Widget isi = inisial;
    if (pathLokal != null) {
      isi = Image.file(File(pathLokal!), fit: BoxFit.cover);
    } else if (path != null) {
      isi = Image.network(
        ApiConfig.urlGambar(path!),
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => inisial,
        loadingBuilder: (context, child, progres) {
          return progres == null ? child : inisial;
        },
      );
    }

    return Container(
      width: ukuran,
      height: ukuran,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: WarnaZeroKan.mintCream,
        border: Border.all(color: WarnaZeroKan.voidEmerald, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: isi,
    );
  }
}
