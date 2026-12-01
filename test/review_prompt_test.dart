import 'package:ezan_hatirlatici/services/review_prompt.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final first = DateTime(2026, 12, 1, 9);

  bool ask(int opens, Duration since, {bool asked = false}) =>
      shouldAskReview(opens: opens, firstOpen: first, now: first.add(since), asked: asked);

  test('puan penceresi 5. açılışta ve 3 gün sonra, yalnızca bir kez', () {
    expect(ask(4, const Duration(days: 10)), isFalse, reason: 'açılış az');
    expect(ask(20, const Duration(days: 2, hours: 23)), isFalse, reason: 'süre az');
    expect(ask(5, const Duration(days: 3)), isTrue);
    expect(ask(9, const Duration(days: 30), asked: true), isFalse, reason: 'zaten soruldu');
  });
}
