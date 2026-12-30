import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  /// Ezan kanalı (kimlik, ad, açıklama, raw ses). Sabah ezanı ("es-salâtu hayrun mine'n-nevm")
  /// yalnızca sabah/imsakta çalar; v2 eski tek kanaldı ve sesi zaten sabah ezanıydı.
  static (String, String, String, String) _adhanChannel(bool fajr) => fajr
      ? ('prayer_channel_id_v2', 'Sabah Ezanı', 'Sabah ve imsak vakitlerinde sabah ezanı', 'ezan')
      : ('prayer_channel_id_v3', 'Namaz Bildirimleri', 'Öğle, ikindi, akşam ve yatsı ezanı', 'ezan_vakit');

  // Android 8+ sesi bildirim değil kanal belirler: ön uyarı normal sesle çalsın diye ayrı kanal
  static const _reminderChannelId = 'prayer_reminder_channel_v1';
  static const _reminderChannelName = 'Namaz Hatırlatıcıları';
  static const _reminderChannelDescription =
      'Vakitten önceki hatırlatmalar (normal bildirim sesi)';

  static const _platform = MethodChannel('ezan_hatirlatici/platform');
  static const _customChannelPrefix = 'custom_';

  /// Kullanıcının telefonun bildirim seslerinden seçtikleri; seçilmediyse uygulamanın sesi çalar.
  /// `true`: vakit bildirimi (sabah dahil), `false`: ön hatırlatma
  static final customSounds = <bool, ({String uri, String name})>{};

  static String _soundKey(bool adhan) => adhan ? 'prayerSound' : 'reminderSound';

  // Android 8+ kanalın sesi sonradan değişmez: her ses kendi kanalını alır
  static String _customChannelId(bool adhan) =>
      '$_customChannelPrefix${_soundKey(adhan)}_${customSounds[adhan]!.uri}';

  static AndroidFlutterLocalNotificationsPlugin? get _android => flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();

  static Future<void> _createCustomChannel(bool adhan) async {
    await _android?.createNotificationChannel(AndroidNotificationChannel(
      _customChannelId(adhan),
      adhan ? _adhanChannel(false).$2 : _reminderChannelName,
      description: customSounds[adhan]!.name,
      importance: adhan ? Importance.max : Importance.high,
      sound: UriAndroidNotificationSound(customSounds[adhan]!.uri),
    ));
  }

  static Future<void> _loadCustomSounds() async {
    final prefs = await SharedPreferences.getInstance();
    for (final adhan in [true, false]) {
      final saved = prefs.getStringList(_soundKey(adhan));
      if (saved == null || saved.length != 2) continue;
      customSounds[adhan] = (uri: saved[0], name: saved[1]);
      try {
        await _createCustomChannel(adhan);
      } catch (e) {
        // Ses artık yok ya da okunamıyor (ör. yeni telefona yedekten dönüldü): uygulamanın sesine dön
        debugPrint('Custom sound unavailable: $e');
        await resetSound(adhan: adhan);
      }
    }
  }

  /// Telefonun bildirim sesi listesini açar. Vazgeçilirse false; ses kullanılamazsa hata fırlatır.
  /// Yeni sesin çalması için ardından bildirimler yeniden planlanmalı.
  static Future<bool> pickSound({required bool adhan}) async {
    final previous = customSounds[adhan];
    final picked = await _platform
        .invokeMapMethod<String, String>('pickNotificationSound', {'current': previous?.uri});
    if (picked == null) return false;

    customSounds[adhan] = (uri: picked['uri']!, name: picked['name']!);
    try {
      await _createCustomChannel(adhan);
    } catch (_) {
      previous == null ? customSounds.remove(adhan) : customSounds[adhan] = previous;
      rethrow;
    }
    await (await SharedPreferences.getInstance())
        .setStringList(_soundKey(adhan), [picked['uri']!, picked['name']!]);
    return true;
  }

  static Future<void> resetSound({required bool adhan}) async {
    customSounds.remove(adhan);
    await (await SharedPreferences.getInstance()).remove(_soundKey(adhan));
  }

  /// Artık kullanılmayan ses kanallarını siler. Yalnızca yeni plan kurulduktan sonra çağrılır;
  /// internet yokken eski plan eski kanalla çalmaya devam eder.
  static Future<void> deleteUnusedSoundChannels() async {
    final used = {for (final adhan in customSounds.keys) _customChannelId(adhan)};
    for (final channel in await _android?.getNotificationChannels() ?? const <AndroidNotificationChannel>[]) {
      if (channel.id.startsWith(_customChannelPrefix) && !used.contains(channel.id)) {
        await _android?.deleteNotificationChannel(channel.id);
      }
    }
  }

  static Future<void> initialize() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosSettings =
        DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings =
        InitializationSettings(android: androidSettings, iOS: iosSettings);

    await flutterLocalNotificationsPlugin.initialize(settings);

    // ✅ Timezone ayarlarını yap
    tz.initializeTimeZones();
    try {
      final timeZoneName = (await FlutterTimezone.getLocalTimezone()).identifier;

      tz.setLocalLocation(tz.getLocation(timeZoneName));
      debugPrint('🌍 Local Timezone set to: $timeZoneName');
    } catch (e) {
      debugPrint('⚠️ Failed to set local timezone: $e');
    }

    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    if (androidPlugin != null) {
      for (final fajr in [true, false]) {
        final (id, name, description, sound) = _adhanChannel(fajr);
        await androidPlugin.createNotificationChannel(AndroidNotificationChannel(
          id,
          name,
          description: description,
          importance: Importance.max,
          playSound: true,
          sound: RawResourceAndroidNotificationSound(sound),
          enableVibration: true,
        ));
      }
      await androidPlugin.createNotificationChannel(const AndroidNotificationChannel(
        _reminderChannelId,
        _reminderChannelName,
        description: _reminderChannelDescription,
        importance: Importance.high,
      ));
      await _loadCustomSounds();
      debugPrint('📢 Notification channels created');
    }
  }

  /// Bildirim ve kesin alarm izinlerini ister. Kesin alarm isteği sistem ayarlarını
  /// açtığı için yalnızca ilk açılışta çağrılır (main.dart).
  static Future<void> requestPermissions() async {
    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin == null) return;

    await androidPlugin.requestNotificationsPermission();
    if (await androidPlugin.canScheduleExactNotifications() != true) {
      await androidPlugin.requestExactAlarmsPermission();
    }
  }

  static Future<void> showNotification({
    required String title,
    required String body,
  }) async {
    if (kIsWeb) {
      debugPrint('Web notification: $title - $body');
      return;
    }

    final details = _buildNotificationDetails();

    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 10000,
      title,
      body,
      details,
    );
  }

  static Future<void> scheduleNotification({
    required String title,
    required String body,
    required DateTime scheduledTime,
    bool adhan = true, // false: vakitten önceki hatırlatma, normal bildirim sesi
    bool fajr = false, // true: sabah ezanı (sabah ve imsak)
  }) async {
    if (kIsWeb) {
      debugPrint('Web scheduled notification: $title - $body at $scheduledTime');
      return;
    }

    final tz.TZDateTime tzScheduledTime =
        tz.TZDateTime.from(scheduledTime, tz.local);

    debugPrint('🔔 Scheduling for: $tzScheduledTime (Local: ${tz.local.name})');

    final details = _buildNotificationDetails(adhan: adhan, fajr: fajr);

    // Android 14+ kesin alarm iznini varsayılan olarak vermiyor; izin yoksa
    // exact mod hata fırlatır ve hiç bildirim kurulmaz. O durumda esnek alarma düş.
    final canScheduleExact = await flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.canScheduleExactNotifications() ??
        true;

    await flutterLocalNotificationsPlugin.zonedSchedule(
      scheduledTime.millisecondsSinceEpoch ~/ 10000,
      title,
      body,
      tzScheduledTime,
      details,
      androidScheduleMode: canScheduleExact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }

  static Future<void> cancelAllNotifications() async {
    if (kIsWeb) return;
    await flutterLocalNotificationsPlugin.cancelAll();
  }

  static Future<NotificationStatus> getStatus() async {
    if (kIsWeb) {
      return const NotificationStatus(
        notificationsEnabled: true,
        exactAlarmsEnabled: true,
        soundEnabled: true,
      );
    }

    final androidPlugin = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();

    final notificationsEnabled =
        await androidPlugin?.areNotificationsEnabled() ?? true;
    final exactAlarms =
        await androidPlugin?.canScheduleExactNotifications() ?? true;

    return NotificationStatus(
      notificationsEnabled: notificationsEnabled,
      exactAlarmsEnabled: exactAlarms,
      soundEnabled: notificationsEnabled,
    );
  }

  static NotificationDetails _buildNotificationDetails({bool adhan = true, bool fajr = false}) {
    final custom = customSounds[adhan];
    if (custom != null) {
      return NotificationDetails(
        android: AndroidNotificationDetails(
          _customChannelId(adhan),
          adhan ? _adhanChannel(false).$2 : _reminderChannelName,
          channelDescription: custom.name,
          importance: adhan ? Importance.max : Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
          sound: UriAndroidNotificationSound(custom.uri),
        ),
      );
    }

    if (!adhan) {
      return const NotificationDetails(
        android: AndroidNotificationDetails(
          _reminderChannelId,
          _reminderChannelName,
          channelDescription: _reminderChannelDescription,
          importance: Importance.high,
          priority: Priority.high,
          icon: '@mipmap/ic_launcher',
        ),
        iOS: DarwinNotificationDetails(
          presentAlert: true,
          presentBadge: true,
          presentSound: true,
        ),
      );
    }

    final (id, name, description, sound) = _adhanChannel(fajr);
    final androidDetails = AndroidNotificationDetails(
      id,
      name,
      channelDescription: description,
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      icon: '@mipmap/ic_launcher',
      sound: RawResourceAndroidNotificationSound(sound),
      audioAttributesUsage: AudioAttributesUsage.notification,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: 'ezan.mp3',
    );

    return NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );
  }

  /// Test bildirimi için her dakika tekrarlayan bir bildirim planlar.
  static Future<void> scheduleRepeatingTestNotification({
    required String title,
    required String body,
  }) async {
    if (kIsWeb) {
      debugPrint('Web repeating notification: $title - $body');
      return;
    }

    final details = _buildNotificationDetails();

    await flutterLocalNotificationsPlugin.periodicallyShow(
      9999,
      title,
      body,
      RepeatInterval.everyMinute,
      details,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}

class NotificationStatus {
  final bool notificationsEnabled;
  final bool exactAlarmsEnabled;
  final bool soundEnabled;

  const NotificationStatus({
    required this.notificationsEnabled,
    required this.exactAlarmsEnabled,
    required this.soundEnabled,
  });
}