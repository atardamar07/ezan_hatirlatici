import 'package:ezan_hatirlatici/widgets/clock_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<List<String>> texts(WidgetTester tester, {required bool h24, String lang = 'en'}) async {
    late List<String> out;
    await tester.pumpWidget(MaterialApp(
      locale: Locale(lang),
      supportedLocales: const [Locale('en'), Locale('ar')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: MediaQuery(
        data: MediaQueryData(alwaysUse24HourFormat: h24),
        child: Builder(builder: (context) {
          out = [for (final t in ['00:05', '9:30', '12:00', '17:05', '']) clockText(context, t)];
          return const SizedBox();
        }),
      ),
    ));
    await tester.pumpAndSettle();
    return out;
  }

  testWidgets('saat telefonun 12/24 ayarına uyar', (tester) async {
    expect(await texts(tester, h24: true), ['00:05', '9:30', '12:00', '17:05', '']);
    expect(await texts(tester, h24: false), ['12:05 AM', '9:30 AM', '12:00 PM', '5:05 PM', '']);
    expect((await texts(tester, h24: false, lang: 'ar'))[3], '5:05 م');
  });
}
