
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Pengujian Aplikasi Week 8', () {
    test('Pengujian sederhana aplikasi', () {
      expect(1 + 1, 2);
    });

    test('Pengujian nama aplikasi', () {
      const namaAplikasi = 'Goal Tracker';

      expect(namaAplikasi, 'Goal Tracker');
    });
  });
}
