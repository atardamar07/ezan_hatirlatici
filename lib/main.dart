import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'screens/home_screen.dart';
import 'screens/qibla_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/zikirmatik_screen.dart';
import 'screens/donation_screen.dart';
import 'screens/city_selection_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/line_icons.dart';
import 'screens/notification_status_screen.dart';
import 'screens/calendar_screen.dart';
import 'services/donation_service.dart';
import 'services/notification_service.dart';
import 'services/review_prompt.dart';
import 'screens/multi_city_prayer_times_page.dart';


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // SIL OFL: pakete eklenen yazı tiplerinin lisansı uygulamayla birlikte gösterilmeli
  LicenseRegistry.addLicense(() async* {
    for (final (font, file) in const [
      ('Fraunces', 'fonts/OFL-Fraunces.txt'),
      ('Source Sans 3', 'fonts/OFL-SourceSans3.txt'),
    ]) {
      yield LicenseEntryWithLineBreaks([font], await rootBundle.loadString(file));
    }
  });

  try {
    await NotificationService.initialize();
    
    // İlk açılışta bildirim izni iste
    final prefs = await SharedPreferences.getInstance();
    final hasAskedPermission = prefs.getBool('hasAskedNotificationPermission') ?? false;
    
    if (!hasAskedPermission) {
      debugPrint('📱 First launch - requesting notification permissions...');
      await NotificationService.requestPermissions();
      await prefs.setBool('hasAskedNotificationPermission', true);
    }
  } catch (e, stack) {
    debugPrint('Failed to initialize notification service: $e\n$stack');
    // Continue app launch even if notifications fail
  }
  
  runApp(const MyApp());

  // Açılıştaki izin ve onay pencereleriyle çakışmasın diye biraz sonra
  Future.delayed(const Duration(seconds: 4), maybeAskReview);

  // Satın alma dinleyicisi açılışta kurulmalı: sonradan tamamlanan ödemeler kaçmasın
  DonationService().initialize().catchError((Object e) {
    debugPrint('Donation service init failed: $e');
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with WidgetsBindingObserver {
  ThemeMode _themeMode = ThemeMode.system;

  /// Play yeni sürüm var dedi ve kullanıcı güncellemeyi kapattı: uygulama kilitli
  bool _updateRequired = false;
  bool _checkingUpdate = false;

  @override
  void initState() {
    super.initState();
    _loadThemeMode();
    WidgetsBinding.instance.addObserver(this);
    _checkForUpdate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !_updateRequired) _checkForUpdate();
  }

  /// Zorunlu güncelleme: Play'in tam ekran güncelleme akışı. İnternet yoksa ya da Play
  /// yanıt vermezse uygulama açık kalır; vakitler ve bildirimler internetsiz de çalışıyor.
  Future<void> _checkForUpdate() async {
    if (kIsWeb || !Platform.isAndroid || _checkingUpdate) return;
    _checkingUpdate = true;
    try {
      final info = await InAppUpdate.checkForUpdate();
      final pending = info.updateAvailability == UpdateAvailability.developerTriggeredUpdateInProgress ||
          (info.updateAvailability == UpdateAvailability.updateAvailable && info.immediateUpdateAllowed);
      if (!pending) return;
      final result = await InAppUpdate.performImmediateUpdate();
      if (mounted) setState(() => _updateRequired = result != AppUpdateResult.success);
    } catch (e) {
      debugPrint('Update check failed: $e');
    } finally {
      _checkingUpdate = false;
    }
  }

  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final storedMode = prefs.getString('themeMode');

    setState(() {
      switch (storedMode) {
        case 'light':
          _themeMode = ThemeMode.light;
          break;
        case 'dark':
          _themeMode = ThemeMode.dark;
          break;
        default:
          _themeMode = ThemeMode.system;
      }
    });
  }

  Future<void> _setThemeMode(ThemeMode mode) async {
    setState(() => _themeMode = mode);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('themeMode', mode.name);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        final brightness = _effectiveBrightness(context);
        final overlayStyle = SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness:
          brightness == Brightness.dark ? Brightness.light : Brightness.dark,
          statusBarBrightness: brightness,
        );

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlayStyle,
          child: _updateRequired
              ? UpdateRequiredScreen(onUpdate: _checkForUpdate)
              : child ?? const SizedBox.shrink(),
        );
      },

      // Dil ve Yerelleştirme Ayarları
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Desteklenen tüm locale’ler AppLocalizations üzerinden alınır
      supportedLocales: AppLocalizations.supportedLocales,

      // Kullanıcının cihaz diline göre otomatik seçim
      localeResolutionCallback: (locale, supportedLocales) {
        if (locale == null) return const Locale('en');

        // Tam eşleşme (dil ve ülke)
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale.languageCode &&
              supportedLocale.countryCode == locale.countryCode) {
            return supportedLocale;
          }
        }

        // Sadece dil koduna göre eşleşme
        for (var supportedLocale in supportedLocales) {
          if (supportedLocale.languageCode == locale.languageCode) {
            return supportedLocale;
          }
        }

        // Desteklenmeyen dil → İngilizce
        return const Locale('en');
      },

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,

      initialRoute: '/home',
      routes: {
        '/home': (context) => const MultiCityPrayerTimesPage(),
        '/legacy_home': (context) => HomeScreen(
          onOpenSettings: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => SettingsScreen(
                  currentMode: _themeMode,
                  onThemeModeChanged: _setThemeMode,
                ),
              ),
            );
          },
            ),
        '/qibla': (context) => const QiblaScreen(),
        '/zikirmatik': (context) => const ZikirmatikScreen(),
        '/donate': (context) => const DonationScreen(),
        '/city_selection': (context) => const CitySelectionScreen(),
        '/calendar': (context) => const CalendarScreen(),
        '/notifications': (context) => const NotificationStatusScreen(),
        '/multi_city_prayers': (context) => const MultiCityPrayerTimesPage(),
        '/settings': (context) => SettingsScreen(
          currentMode: _themeMode,
          onThemeModeChanged: _setThemeMode,
        ),
      },
    );
  }

  Brightness _effectiveBrightness(BuildContext context) {
    switch (_themeMode) {
      case ThemeMode.light:
        return Brightness.light;
      case ThemeMode.dark:
        return Brightness.dark;
      case ThemeMode.system:
        return MediaQuery.platformBrightnessOf(context);
    }
  }
}

class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key, required this.onUpdate});

  final VoidCallback onUpdate;

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              LineIcon(LineGlyph.prayers, size: 72, color: theme.colorScheme.primary),
              const SizedBox(height: 24),
              Text(loc.updateRequiredTitle, style: theme.textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: 12),
              Text(loc.updateRequiredBody, style: theme.textTheme.bodyLarge, textAlign: TextAlign.center),
              const SizedBox(height: 32),
              FilledButton(onPressed: onUpdate, child: Text(loc.updateNow)),
            ],
          ),
        ),
      ),
    );
  }
}
