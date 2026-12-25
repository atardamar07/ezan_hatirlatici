import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Vakitler konumun yerel saatiyle gelir. Cihazın saat dilimi değişince kaymasınlar diye
/// "duvar saati" olarak DateTime.utc alanlarında tutulur ve yalnızca bu fonksiyonun verdiği
/// "şimdi" ile karşılaştırılır.
/// [timeZone] (ör. "Europe/London") bölgesinde şu anki duvar saati; bölge bilinmiyorsa cihaz saati.
DateTime wallNow(String? timeZone, {DateTime? instant}) {
  final at = instant ?? DateTime.now();
  if (timeZone != null && timeZone.isNotEmpty) {
    try {
      if (!tz.timeZoneDatabase.isInitialized) tzdata.initializeTimeZones();
      final t = tz.TZDateTime.from(at, tz.getLocation(timeZone));
      return DateTime.utc(t.year, t.month, t.day, t.hour, t.minute, t.second);
    } catch (_) {
      // Bilinmeyen bölge adı: cihaz saatine düş
    }
  }
  final l = at.toLocal();
  return DateTime.utc(l.year, l.month, l.day, l.hour, l.minute, l.second);
}
