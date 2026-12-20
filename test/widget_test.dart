import 'package:flutter_test/flutter_test.dart';
import 'package:zerokan/utils/format.dart';

void main() {
  group('formatRupiah', () {
    test('nol ditampilkan Gratis', () {
      expect(formatRupiah(0), 'Gratis');
    });

    test('ribuan dipisah titik', () {
      expect(formatRupiah(15000), 'Rp15.000');
      expect(formatRupiah(1250000), 'Rp1.250.000');
    });
  });

  group('formatWaktu', () {
    test('mengubah waktu MySQL menjadi dd/MM/yyyy HH:mm', () {
      expect(formatWaktu('2026-12-05 09:07:30'), '05/12/2026 09:07');
    });

    test('teks tidak valid dikembalikan apa adanya', () {
      expect(formatWaktu('bukan waktu'), 'bukan waktu');
    });
  });
}
