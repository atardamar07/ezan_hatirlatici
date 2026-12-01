import 'package:ezan_hatirlatici/l10n/app_localizations.dart';
import 'package:ezan_hatirlatici/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('kilit ekranı güncelleme ister, buton akışı yeniden başlatır', (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('tr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: UpdateRequiredScreen(onUpdate: () => taps++),
    ));
    await tester.pumpAndSettle();

    expect(find.text('Güncelleme gerekli'), findsOneWidget);
    await tester.tap(find.text('Güncelle'));
    expect(taps, 1);
  });
}
