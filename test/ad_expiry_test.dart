import 'package:ezan_hatirlatici/services/ad_service_mobile.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final t0 = DateTime(2026, 12, 25, 12);
  test('1 saati geçen reklam eskimiş sayılır', () {
    expect(AdServicePlatform.isExpired(null, t0), isFalse);
    expect(AdServicePlatform.isExpired(t0, t0.add(const Duration(minutes: 59))), isFalse);
    expect(AdServicePlatform.isExpired(t0, t0.add(const Duration(minutes: 61))), isTrue);
  });
}
