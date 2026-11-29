import 'package:ezan_hatirlatici/widgets/courtyard.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  SkyPhase at(int h, int m) => skyPhaseAt(
        DateTime(2026, 3, 10, h, m),
        imsak: DateTime(2026, 3, 10, 5, 30),
        gunes: DateTime(2026, 3, 10, 7, 0),
        ikindi: DateTime(2026, 3, 10, 16, 0),
        aksam: DateTime(2026, 3, 10, 18, 40),
        yatsi: DateTime(2026, 3, 10, 20, 15),
      );

  test('kemerin gökyüzü vakte göre değişir; yatsıdan imsaka gece', () {
    expect(at(3, 0), SkyPhase.night);
    expect(at(5, 30), SkyPhase.dawn);
    expect(at(12, 0), SkyPhase.day);
    expect(at(16, 0), SkyPhase.afternoon);
    expect(at(19, 0), SkyPhase.dusk);
    expect(at(20, 15), SkyPhase.night, reason: 'yatsı girince gece');
    expect(at(23, 59), SkyPhase.night);
  });
}
