import 'package:ezan_hatirlatici/services/wall_clock.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final instant = DateTime.utc(2026, 12, 19, 13, 21);

  test('şimdi konumun saat dilimindeki duvar saatidir, cihazınki değil', () {
    expect(wallNow('Europe/London', instant: instant), DateTime.utc(2026, 12, 19, 13, 21));
    expect(wallNow('Asia/Jakarta', instant: instant), DateTime.utc(2026, 12, 19, 20, 21));
    expect(wallNow('America/Los_Angeles', instant: instant), DateTime.utc(2026, 12, 19, 5, 21));
  });

  test('bölge bilinmiyorsa cihaz saatine düşer', () {
    final l = instant.toLocal();
    final expected = DateTime.utc(l.year, l.month, l.day, l.hour, l.minute);
    expect(wallNow(null, instant: instant), expected);
    expect(wallNow('Mars/Olympus', instant: instant), expected);
  });

  test('Londra vakitleri, Los Angeles saatli telefonda da doğru sıradaki vakti verir', () {
    // Londra ikindi 13:41, akşam 16:00 (duvar saati); Londra'da saat 13:21
    final ikindi = DateTime.utc(2026, 12, 19, 13, 41);
    final now = wallNow('Europe/London', instant: instant);
    expect(ikindi.isAfter(now), isTrue);
    expect(ikindi.difference(now), const Duration(minutes: 20));
  });
}
