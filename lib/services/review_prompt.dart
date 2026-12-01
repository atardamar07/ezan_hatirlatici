import 'package:flutter/foundation.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Uygulamayı birkaç gün kullanmış kişiye Google'ın puan penceresi bir kez sorulur
bool shouldAskReview({required int opens, required DateTime firstOpen, required DateTime now, required bool asked}) =>
    !asked && opens >= 5 && now.difference(firstOpen) >= const Duration(days: 3);

/// Her açılışta bir kez çağrılır: sayaçları günceller, koşul sağlanınca pencereyi ister
Future<void> maybeAskReview() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final opens = (prefs.getInt('reviewOpens') ?? 0) + 1;
    final first = DateTime.tryParse(prefs.getString('reviewFirstOpen') ?? '') ?? now;
    await prefs.setInt('reviewOpens', opens);
    await prefs.setString('reviewFirstOpen', first.toIso8601String());

    final asked = prefs.getBool('reviewAsked') ?? false;
    if (!shouldAskReview(opens: opens, firstOpen: first, now: now, asked: asked)) return;

    final review = InAppReview.instance;
    if (!await review.isAvailable()) return;
    // Pencerenin gerçekten çıkıp çıkmadığını Google kendi kotasıyla belirler; bir kez istemek yeter
    await prefs.setBool('reviewAsked', true);
    await review.requestReview();
  } catch (e) {
    debugPrint('Review prompt failed: $e');
  }
}
