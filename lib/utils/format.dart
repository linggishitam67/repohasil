String formatRupiah(int nilai) {
  if (nilai == 0) return 'Gratis';
  final teks = nilai.toString();
  final hasil = StringBuffer();
  for (int i = 0; i < teks.length; i++) {
    if (i > 0 && (teks.length - i) % 3 == 0) hasil.write('.');
    hasil.write(teks[i]);
  }
  return 'Rp$hasil';
}

String formatWaktu(String teks) {
  final waktu = DateTime.tryParse(teks.replaceFirst(' ', 'T'));
  if (waktu == null) return teks;

  String dua(int nilai) => nilai.toString().padLeft(2, '0');

  return '${dua(waktu.day)}/${dua(waktu.month)}/${waktu.year} '
      '${dua(waktu.hour)}:${dua(waktu.minute)}';
}
