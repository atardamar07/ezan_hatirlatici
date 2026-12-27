import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Vakitler konumun yerel saatiyle gelir. Cihazın saat dilimi değişince kaymasınlar diye
/// "duvar saati" olarak DateTime.utc alanlarında tutulur ve yalnızca bu fonksiyonun verdiği
/// "şimdi" ile karşılaştırılır.
/// [timeZone] (ör. "Europe/London") bölgesinde şu anki duvar saati; bölge bilinmiyorsa cihaz saati.
DateTime wallNow(String? timeZone, {DateTime? instant}) {
  final at = instant ?? DateTime.now();
  final zone = _location(timeZone);
  final l = zone == null ? at.toLocal() : tz.TZDateTime.from(at, zone);
  return DateTime.utc(l.year, l.month, l.day, l.hour, l.minute, l.second);
}

/// [wallNow]'un tersi: [timeZone] bölgesinde saatin [wall] olduğu an; bölge bilinmiyorsa cihaz saati.
DateTime wallToInstant(DateTime wall, String? timeZone) {
  final zone = _location(timeZone);
  if (zone == null) return DateTime(wall.year, wall.month, wall.day, wall.hour, wall.minute);
  return DateTime.fromMillisecondsSinceEpoch(
      tz.TZDateTime(zone, wall.year, wall.month, wall.day, wall.hour, wall.minute)
          .millisecondsSinceEpoch);
}

tz.Location? _location(String? timeZone) {
  if (timeZone == null || timeZone.isEmpty) return null;
  try {
    if (!tz.timeZoneDatabase.isInitialized) tzdata.initializeTimeZones();
    return tz.getLocation(timeZone);
  } catch (_) {
    return null; // Bilinmeyen bölge adı: cihaz saatine düş
  }
}
