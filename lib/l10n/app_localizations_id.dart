// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Jadwal Sholat';

  @override
  String get selectCity => 'Pilih Kota';

  @override
  String get searchCity => 'Cari kota...';

  @override
  String get useCurrentLocation => 'Gunakan Lokasi Saya';

  @override
  String get popularCities => 'Kota Populer';

  @override
  String get noCityFound => 'Kota tidak ditemukan';

  @override
  String get cityNotFound => 'Kota tidak ditemukan';

  @override
  String get locationError => 'Lokasi tidak dapat diambil. Periksa izin lokasi.';

  @override
  String locationErrorDetails(Object error) {
    return 'Gagal mengambil lokasi: $error';
  }

  @override
  String get prayerTimesLoadError => 'Gagal memuat jadwal sholat. Periksa pengaturan lokasi.';

  @override
  String error(Object error) {
    return 'Kesalahan: $error';
  }

  @override
  String get genericError => 'Kesalahan:';

  @override
  String get locationPermissionError => 'Izin lokasi ditolak. Aktifkan layanan lokasi.';

  @override
  String get currentLocation => 'Lokasi Saat Ini';

  @override
  String nextPrayer(Object prayer) {
    return 'Sholat berikutnya: $prayer';
  }

  @override
  String get nextPrayerSimple => 'Sholat berikutnya';

  @override
  String get menu => 'Menu';

  @override
  String get home => 'Beranda';

  @override
  String get more => 'Lainnya';

  @override
  String get qiblaCompass => 'Kompas Kiblat';

  @override
  String get dhikrCounter => 'Penghitung Dzikir';

  @override
  String get donate => 'Dukung';

  @override
  String get retry => 'Coba lagi';

  @override
  String get settings => 'Pengaturan';

  @override
  String get calculationMethod => 'Metode Perhitungan';

  @override
  String get cancel => 'Batal';

  @override
  String get selectLocation => 'Pilih Lokasi';

  @override
  String get fajr => 'Subuh';

  @override
  String get sunrise => 'Terbit';

  @override
  String get dhuhr => 'Dzuhur';

  @override
  String get asr => 'Ashar';

  @override
  String get sabah => 'Pagi';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isya';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return '$hours j $minutes m lagi';
  }

  @override
  String minutesLeft(Object minutes) {
    return '$minutes m lagi';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ $minutes m $seconds d lagi';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ $seconds d lagi';
  }

  @override
  String get timeEntered => '🕌 Waktu sholat telah tiba';

  @override
  String get invalidTime => 'Informasi waktu tidak valid';

  @override
  String get qiblaDirection => 'Arah Kiblat';

  @override
  String get qiblaFound => 'Anda menghadap kiblat';

  @override
  String get turnRight => 'Putar ke kanan';

  @override
  String get turnLeft => 'Putar ke kiri';

  @override
  String distanceToKaaba(Object distance) {
    return 'Jarak ke Ka\'bah: $distance km';
  }

  @override
  String get youAreFacingQibla => 'Anda sedang menghadap kiblat';

  @override
  String get dhikrSettings => 'Pengaturan Dzikir';

  @override
  String get selectDhikr => 'Pilih Dzikir';

  @override
  String get targetCount => 'Target';

  @override
  String get vibration => 'Getar';

  @override
  String get sound => 'Suara';

  @override
  String get save => 'Simpan';

  @override
  String get congratulations => 'Selamat!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'Anda telah menyelesaikan $dhikr sebanyak $count kali!';
  }

  @override
  String get restart => 'Mulai ulang';

  @override
  String get continueText => 'Lanjutkan';

  @override
  String get reset => 'Atur ulang';

  @override
  String get count => 'Hitungan';

  @override
  String get tapToCount => 'Ketuk layar untuk menambah hitungan dzikir';

  @override
  String get donationsForWeb => 'Opsi dukungan tersedia di aplikasi seluler';

  @override
  String get donateInfo => 'Anda bisa memberi tip opsional melalui aplikasi di perangkat Android atau iOS.';

  @override
  String get donationTitle => 'Dukungan / Tip';

  @override
  String get thankYou => 'Terima kasih!';

  @override
  String get donationSuccess => 'Terima kasih atas dukungan Anda!';

  @override
  String get noAds => 'Anda tidak akan melihat iklan lagi di aplikasi.';

  @override
  String donationFailed(Object error) {
    return 'Pembayaran dukungan gagal: $error';
  }

  @override
  String get errorTitle => 'Kesalahan';

  @override
  String get hasDonatedThanks => 'Terima kasih atas dukungan Anda!';

  @override
  String get supportApp => 'Ingin memberi tip untuk aplikasi ini?';

  @override
  String get adFreeExperience => 'Nikmati aplikasi tanpa iklan';

  @override
  String get supportOptionalText => 'Tip sepenuhnya opsional dan tidak diperlukan untuk menggunakan aplikasi.';

  @override
  String get donationInfoText => 'Tip diproses melalui Google Play Billing dan digunakan untuk biaya pengembangan.';

  @override
  String get coffeeDonation => '☕ Tip Kecil';

  @override
  String get coffeeDescription => 'Dukungan kecil satu kali';

  @override
  String get mealDonation => '🍽️ Dukungan Standar';

  @override
  String get mealDescription => 'Dukungan satu kali agar pengembangan terus berjalan';

  @override
  String get generousDonation => '💎 Dukungan Besar';

  @override
  String get generousDescription => 'Tip besar untuk membantu aplikasi berkembang';

  @override
  String get donateButton => 'Kirim Dukungan';

  @override
  String get locationNotDetected => 'Lokasi tidak terdeteksi. Pilih kota secara manual.';

  @override
  String get failedToLoadPrayerTimes => 'Gagal memuat jadwal sholat. Periksa pengaturan lokasi.';

  @override
  String get prayerTimeEntered => 'Waktu sholat telah masuk';

  @override
  String get selectCityTitle => 'Pilih Kota';

  @override
  String get popularCitiesTitle => 'Kota Populer';

  @override
  String get citySearchHint => 'Cari kota...';

  @override
  String get noCityFoundMessage => 'Kota tidak ditemukan';

  @override
  String get searchLanguageInfo => 'Pencarian menggunakan bahasa aplikasi. Ketik nama kota dalam bahasa tersebut.';

  @override
  String get useCurrentLocationButton => 'Gunakan Lokasi Saya';

  @override
  String get prayerTimesLoadFailed => 'Jadwal sholat tidak dapat dimuat';

  @override
  String get loadingPrayerTimes => 'Memuat jadwal sholat...';

  @override
  String locationErrorRetry(Object error) {
    return 'Kesalahan lokasi: $error';
  }

  @override
  String get invalidTimeInfo => 'Informasi waktu tidak valid';

  @override
  String get resetCounter => 'Atur ulang';

  @override
  String get continueCounting => 'Lanjutkan';

  @override
  String get tapToIncrement => 'Ketuk untuk menambah hitungan';

  @override
  String get prayerNotificationTitle => '🕌 Waktu Sholat';

  @override
  String prayerNotificationBody(Object prayer) {
    return 'Waktu $prayer telah tiba. Saatnya sholat!';
  }

  @override
  String get reminderNotificationTitle => '⏰ Pengingat Sholat';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer dalam $minutes menit';
  }

  @override
  String get tomorrow => 'Besok';

  @override
  String get tomorrowFajr => 'Subuh besok';

  @override
  String get subhanallahMeaning => 'Maha Suci Allah dari segala kekurangan.';

  @override
  String get alhamdulillahMeaning => 'Segala puji bagi Allah.';

  @override
  String get allahuAkbarMeaning => 'Allah Maha Besar.';

  @override
  String get laIlaheIllallahMeaning => 'Tiada Tuhan selain Allah.';

  @override
  String get astagfirullahMeaning => 'Aku memohon ampun kepada Allah.';

  @override
  String get hasbunallahMeaning => 'Cukuplah Allah bagi kami.';

  @override
  String savedLocation(Object location) {
    return 'Lokasi tersimpan: $location';
  }

  @override
  String get detectingLocation => 'Mendeteksi lokasi...';

  @override
  String locationPermissionActive(Object location) {
    return 'Izin lokasi aktif: $location';
  }

  @override
  String get locationPermissionLimited => 'Izin lokasi nonaktif. Notifikasi mungkin terbatas.';

  @override
  String locationUpdated(Object location) {
    return 'Lokasi diperbarui: $location';
  }

  @override
  String citySelected(Object location) {
    return 'Kota dipilih: $location';
  }

  @override
  String get locationPermissionGranted => 'Izin lokasi aktif';

  @override
  String get locationPermissionPending => 'Menunggu izin lokasi';

  @override
  String get notificationsReady => 'Notifikasi siap';

  @override
  String get notificationsPending => 'Menunggu izin notifikasi';

  @override
  String get quickActionToday => 'Hari ini';

  @override
  String get quickActionWeekly => 'Tampilan mingguan';

  @override
  String get quickActionNotifications => 'Notifikasi';

  @override
  String get locationInfoMissing => 'Informasi lokasi tidak ditemukan.';

  @override
  String get cityInfoMissing => 'Informasi kota tidak ditemukan.';

  @override
  String get selectLocationOrCity => 'Pilih lokasi atau kota terlebih dahulu.';

  @override
  String get weeklyTimesUnavailable => 'Jadwal sholat mingguan tidak dapat diambil.';

  @override
  String get dataUnavailable => 'Data tidak tersedia';

  @override
  String get weeklyViewTitle => 'Tampilan Mingguan';

  @override
  String get methodDiyanetName => 'Kepresidenan Urusan Agama (Diyanet)';

  @override
  String get methodDiyanetDescription => 'Metode resmi Turki';

  @override
  String get methodMwlName => 'Liga Muslim Dunia';

  @override
  String get methodMwlDescription => 'Metode internasional umum';

  @override
  String get methodEgyptianName => 'Otoritas Umum Mesir';

  @override
  String get methodEgyptianDescription => 'Metode Mesir';

  @override
  String get methodKarachiName => 'Karachi';

  @override
  String get methodKarachiDescription => 'Metode Pakistan';

  @override
  String get methodUmmAlQuraName => 'Umm al-Qura';

  @override
  String get methodUmmAlQuraDescription => 'Arab Saudi';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'Umum di Amerika Utara dan Inggris';

  @override
  String get methodTehranName => 'Institut Geofisika Teheran';

  @override
  String get methodTehranDescription => 'Metode Iran';

  @override
  String get methodFranceName => 'Persatuan Organisasi Islam';

  @override
  String get methodFranceDescription => 'Metode Prancis';

  @override
  String get refresh => 'Segarkan';

  @override
  String get weeklyDataMissing => 'Data mingguan tidak ditemukan.';

  @override
  String get noDataForDay => 'Tidak ada data untuk hari yang dipilih.';

  @override
  String get calendarTitle => 'Kalender';

  @override
  String get monthlyLabel => 'Bulanan';

  @override
  String get weeklyLabel => 'Mingguan';

  @override
  String get selectedDayTimes => 'Jadwal hari terpilih';

  @override
  String get notificationsTitle => 'Notifikasi';

  @override
  String get notificationInfoLine1 => 'Pengingat sholat datang tepat waktu jika Anda mengaktifkannya.';

  @override
  String get notificationInfoLine2 => 'Kelola izin notifikasi di pengaturan perangkat dan aktifkan suara adzan.';

  @override
  String get notificationStatus => 'Status notifikasi';

  @override
  String get notificationPermission => 'Izin notifikasi';

  @override
  String get permissionGranted => 'Izin diberikan';

  @override
  String get permissionDenied => 'Izin ditolak';

  @override
  String get exactAlarmPermission => 'Izin alarm tepat';

  @override
  String get schedulingActive => 'Penjadwalan aktif';

  @override
  String get exactAlarmDisabled => 'Alarm tepat nonaktif';

  @override
  String get soundNotification => 'Notifikasi suara';

  @override
  String get soundOn => 'Suara adzan aktif';

  @override
  String get soundOff => 'Suara mati';

  @override
  String get adControl => 'Kontrol iklan';

  @override
  String get sdkInitialized => 'SDK dimulai';

  @override
  String get statusReady => 'Siap';

  @override
  String get statusWaiting => 'Menunggu inisialisasi';

  @override
  String get bannerAd => 'Banner';

  @override
  String get loaded => 'Dimuat';

  @override
  String get notLoaded => 'Belum dimuat';

  @override
  String get interstitialAd => 'Interstisial';

  @override
  String get showing => 'Ditampilkan';

  @override
  String get notReady => 'Belum siap';

  @override
  String get locationStatusOn => 'Lokasi aktif';

  @override
  String get locationStatusOff => 'Lokasi nonaktif';

  @override
  String get internetStatusOn => 'Internet aktif';

  @override
  String get internetStatusOff => 'Tidak ada internet';

  @override
  String get prayerNotificationsTitle => 'Notifikasi sholat';

  @override
  String get prayerNotificationsSubtitle => 'Atur waktu dan status notifikasi untuk setiap sholat.';

  @override
  String get notificationEnabled => 'Notifikasi aktif';

  @override
  String get notificationDisabled => 'Notifikasi nonaktif';

  @override
  String get notificationOptionsTitle => 'Opsi notifikasi';

  @override
  String get notificationOptionsSubtitle => 'Jam tenang dan pengingat awal';

  @override
  String get quietHoursLabel => 'Jam tenang';

  @override
  String quietHoursShort(int hours) {
    return '$hours j';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours jam';
  }

  @override
  String get preAlert => 'Pengingat awal';

  @override
  String get preAlertOff => 'Mati';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes menit sebelumnya';
  }

  @override
  String get systemTheme => 'Tema sistem';

  @override
  String get systemThemeSubtitle => 'Mengikuti pengaturan perangkat';

  @override
  String get lightTheme => 'Tema terang';

  @override
  String get lightThemeSubtitle => 'Tampilan siang';

  @override
  String get darkTheme => 'Tema gelap';

  @override
  String get darkThemeSubtitle => 'Tampilan malam';

  @override
  String get compassNotAvailable => 'Perangkat ini tidak memiliki sensor kompas.';

  @override
  String get compassCalibrationHint => 'Terdeteksi gangguan magnetik. Jauhkan dari logam dan elektronik, lalu gerakkan ponsel membentuk angka 8 untuk kalibrasi.';

  @override
  String get methodIsnaName => 'Islamic Society of North America (ISNA)';

  @override
  String get methodIsnaDescription => 'AS dan Kanada';

  @override
  String get adPrivacyOptions => 'Opsi privasi iklan';

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get adFreeTitle => 'Tanpa Iklan';

  @override
  String get adFreeIntro => 'Aplikasi ini sepenuhnya gratis. Anda bisa mendukung kami dengan menonton iklan, atau menghapus iklan selamanya.';

  @override
  String get watchAdsTitle => 'Tonton 4 iklan, bebas iklan 12 jam';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 iklan ditonton';
  }

  @override
  String get watchAdButton => 'Tonton iklan';

  @override
  String get adNotReady => 'Iklan belum siap, coba lagi sebentar lagi.';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'Tanpa iklan: $hours j $minutes m lagi';
  }

  @override
  String get lifetimeTitle => 'Tanpa iklan selamanya';

  @override
  String get lifetimeDescription => 'Bayar sekali. Berlaku di semua perangkat dengan akun Google yang sama.';

  @override
  String get buyButton => 'Beli';

  @override
  String get lifetimeActive => 'Lisensi seumur hidup Anda aktif. Terima kasih atas dukungan Anda!';

  @override
  String get qiblaTab => 'Kiblat';

  @override
  String get updateRequiredTitle => 'Perlu pembaruan';

  @override
  String get updateRequiredBody => 'Versi baru tersedia. Perbarui untuk terus menggunakan aplikasi.';

  @override
  String get updateNow => 'Perbarui';

  @override
  String get prayerSound => 'Suara waktu salat';

  @override
  String get reminderSound => 'Suara pengingat';

  @override
  String get appDefaultSound => 'Suara bawaan aplikasi';

  @override
  String get soundPickFailed => 'Suara ini tidak dapat digunakan. Silakan pilih yang lain.';

  @override
  String get prayerTimesAsList => 'Tampilkan waktu salat sebagai daftar';

  @override
  String get prayerTimesAsListSubtitle => 'Baris besar sebagai ganti lengkungan di layar utama';
}
