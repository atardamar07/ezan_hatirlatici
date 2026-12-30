// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Waktu Solat';

  @override
  String get selectCity => 'Pilih Bandar';

  @override
  String get searchCity => 'Cari bandar...';

  @override
  String get useCurrentLocation => 'Guna Lokasi Semasa Saya';

  @override
  String get popularCities => 'Bandar Popular';

  @override
  String get noCityFound => 'Tiada bandar ditemui';

  @override
  String get cityNotFound => 'Bandar tidak ditemui';

  @override
  String get locationError => 'Lokasi tidak dapat diperoleh. Sila semak kebenaran lokasi.';

  @override
  String locationErrorDetails(Object error) {
    return 'Ralat mendapatkan lokasi: $error';
  }

  @override
  String get prayerTimesLoadError => 'Gagal memuatkan waktu solat. Sila semak tetapan lokasi.';

  @override
  String error(Object error) {
    return 'Ralat: $error';
  }

  @override
  String get genericError => 'Ralat:';

  @override
  String get locationPermissionError => 'Kebenaran lokasi ditolak. Sila hidupkan perkhidmatan lokasi.';

  @override
  String get currentLocation => 'Lokasi Semasa';

  @override
  String nextPrayer(Object prayer) {
    return 'Solat seterusnya: $prayer';
  }

  @override
  String get nextPrayerSimple => 'Solat seterusnya';

  @override
  String get menu => 'Menu';

  @override
  String get home => 'Utama';

  @override
  String get more => 'Lagi';

  @override
  String get qiblaCompass => 'Kompas Kiblat';

  @override
  String get dhikrCounter => 'Pengira Zikir';

  @override
  String get donate => 'Sokong';

  @override
  String get retry => 'Cuba lagi';

  @override
  String get settings => 'Tetapan';

  @override
  String get calculationMethod => 'Kaedah Pengiraan';

  @override
  String get cancel => 'Batal';

  @override
  String get selectLocation => 'Pilih Lokasi';

  @override
  String get fajr => 'Subuh';

  @override
  String get sunrise => 'Syuruk';

  @override
  String get dhuhr => 'Zohor';

  @override
  String get asr => 'Asar';

  @override
  String get sabah => 'Pagi';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isyak';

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
    return '⏳ $minutes m $seconds s lagi';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ $seconds s lagi';
  }

  @override
  String get timeEntered => '🕌 Waktu telah masuk';

  @override
  String get invalidTime => 'Maklumat waktu tidak sah';

  @override
  String get qiblaDirection => 'Arah Kiblat';

  @override
  String get qiblaFound => 'Anda menghadap kiblat';

  @override
  String get turnRight => 'Pusing ke kanan';

  @override
  String get turnLeft => 'Pusing ke kiri';

  @override
  String distanceToKaaba(Object distance) {
    return 'Jarak ke Kaabah: $distance km';
  }

  @override
  String get youAreFacingQibla => 'Anda sedang menghadap kiblat';

  @override
  String get dhikrSettings => 'Tetapan Zikir';

  @override
  String get selectDhikr => 'Pilih Zikir';

  @override
  String get targetCount => 'Sasaran';

  @override
  String get vibration => 'Getaran';

  @override
  String get sound => 'Bunyi';

  @override
  String get save => 'Simpan';

  @override
  String get congratulations => 'Tahniah!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'Anda telah melengkapkan $dhikr sebanyak $count kali!';
  }

  @override
  String get restart => 'Mula semula';

  @override
  String get continueText => 'Teruskan';

  @override
  String get reset => 'Set semula';

  @override
  String get count => 'Kiraan';

  @override
  String get tapToCount => 'Ketik skrin untuk menambah kiraan zikir';

  @override
  String get donationsForWeb => 'Pilihan sokongan tersedia dalam aplikasi mudah alih';

  @override
  String get donateInfo => 'Anda boleh memberi tip pilihan melalui aplikasi pada peranti Android atau iOS.';

  @override
  String get donationTitle => 'Sokongan / Tip';

  @override
  String get thankYou => 'Terima kasih!';

  @override
  String get donationSuccess => 'Terima kasih atas sokongan anda!';

  @override
  String get noAds => 'Anda tidak akan melihat iklan lagi dalam aplikasi.';

  @override
  String donationFailed(Object error) {
    return 'Bayaran sokongan gagal: $error';
  }

  @override
  String get errorTitle => 'Ralat';

  @override
  String get hasDonatedThanks => 'Terima kasih atas sokongan anda!';

  @override
  String get supportApp => 'Mahu memberi tip untuk aplikasi ini?';

  @override
  String get adFreeExperience => 'Nikmati aplikasi tanpa iklan';

  @override
  String get supportOptionalText => 'Tip adalah pilihan sepenuhnya dan tidak diperlukan untuk menggunakan aplikasi.';

  @override
  String get donationInfoText => 'Tip diproses melalui Google Play Billing dan digunakan untuk kos pembangunan.';

  @override
  String get coffeeDonation => '☕ Tip Kecil';

  @override
  String get coffeeDescription => 'Sokongan kecil sekali sahaja';

  @override
  String get mealDonation => '🍽️ Sokongan Standard';

  @override
  String get mealDescription => 'Sokongan sekali sahaja untuk penambahbaikan berterusan';

  @override
  String get generousDonation => '💎 Sokongan Besar';

  @override
  String get generousDescription => 'Tip yang murah hati untuk membantu aplikasi berkembang';

  @override
  String get donateButton => 'Hantar Sokongan';

  @override
  String get locationNotDetected => 'Lokasi tidak dikesan. Sila pilih bandar secara manual.';

  @override
  String get failedToLoadPrayerTimes => 'Gagal memuatkan waktu solat. Sila semak tetapan lokasi.';

  @override
  String get prayerTimeEntered => 'Waktu solat telah bermula';

  @override
  String get selectCityTitle => 'Pilih Bandar';

  @override
  String get popularCitiesTitle => 'Bandar Popular';

  @override
  String get citySearchHint => 'Cari bandar...';

  @override
  String get noCityFoundMessage => 'Tiada bandar ditemui';

  @override
  String get searchLanguageInfo => 'Carian menggunakan bahasa aplikasi. Taip nama bandar dalam bahasa tersebut.';

  @override
  String get useCurrentLocationButton => 'Guna Lokasi Semasa Saya';

  @override
  String get prayerTimesLoadFailed => 'Waktu solat tidak dapat dimuatkan';

  @override
  String get loadingPrayerTimes => 'Memuatkan waktu solat...';

  @override
  String locationErrorRetry(Object error) {
    return 'Ralat lokasi: $error';
  }

  @override
  String get invalidTimeInfo => 'Maklumat waktu tidak sah';

  @override
  String get resetCounter => 'Set semula';

  @override
  String get continueCounting => 'Teruskan';

  @override
  String get tapToIncrement => 'Ketik untuk menambah kiraan';

  @override
  String get prayerNotificationTitle => '🕌 Waktu Solat';

  @override
  String prayerNotificationBody(Object prayer) {
    return 'Waktu $prayer telah tiba. Masa untuk solat!';
  }

  @override
  String get reminderNotificationTitle => '⏰ Peringatan Solat';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer dalam $minutes minit';
  }

  @override
  String get tomorrow => 'Esok';

  @override
  String get tomorrowFajr => 'Subuh esok';

  @override
  String get subhanallahMeaning => 'Maha Suci Allah daripada segala kekurangan.';

  @override
  String get alhamdulillahMeaning => 'Segala puji bagi Allah.';

  @override
  String get allahuAkbarMeaning => 'Allah Maha Besar.';

  @override
  String get laIlaheIllallahMeaning => 'Tiada Tuhan melainkan Allah.';

  @override
  String get astagfirullahMeaning => 'Aku memohon ampun kepada Allah.';

  @override
  String get hasbunallahMeaning => 'Cukuplah Allah bagi kami.';

  @override
  String savedLocation(Object location) {
    return 'Lokasi disimpan: $location';
  }

  @override
  String get detectingLocation => 'Mengesan lokasi...';

  @override
  String locationPermissionActive(Object location) {
    return 'Kebenaran lokasi aktif: $location';
  }

  @override
  String get locationPermissionLimited => 'Kebenaran lokasi dimatikan. Pemberitahuan mungkin terhad.';

  @override
  String locationUpdated(Object location) {
    return 'Lokasi dikemas kini: $location';
  }

  @override
  String citySelected(Object location) {
    return 'Bandar dipilih: $location';
  }

  @override
  String get locationPermissionGranted => 'Kebenaran lokasi aktif';

  @override
  String get locationPermissionPending => 'Menunggu kebenaran lokasi';

  @override
  String get notificationsReady => 'Pemberitahuan sedia';

  @override
  String get notificationsPending => 'Menunggu kebenaran pemberitahuan';

  @override
  String get quickActionToday => 'Hari ini';

  @override
  String get quickActionWeekly => 'Paparan mingguan';

  @override
  String get quickActionNotifications => 'Pemberitahuan';

  @override
  String get locationInfoMissing => 'Maklumat lokasi tidak ditemui.';

  @override
  String get cityInfoMissing => 'Maklumat bandar tidak ditemui.';

  @override
  String get selectLocationOrCity => 'Sila pilih lokasi atau bandar dahulu.';

  @override
  String get weeklyTimesUnavailable => 'Waktu solat mingguan tidak dapat diperoleh.';

  @override
  String get dataUnavailable => 'Data tidak tersedia';

  @override
  String get weeklyViewTitle => 'Paparan Mingguan';

  @override
  String get methodDiyanetName => 'Jabatan Hal Ehwal Agama Turki (Diyanet)';

  @override
  String get methodDiyanetDescription => 'Kaedah rasmi Turkiye';

  @override
  String get methodMwlName => 'Liga Muslim Sedunia';

  @override
  String get methodMwlDescription => 'Kaedah antarabangsa umum';

  @override
  String get methodEgyptianName => 'Pihak Berkuasa Am Mesir';

  @override
  String get methodEgyptianDescription => 'Kaedah Mesir';

  @override
  String get methodKarachiName => 'Karachi';

  @override
  String get methodKarachiDescription => 'Kaedah Pakistan';

  @override
  String get methodUmmAlQuraName => 'Umm al-Qura';

  @override
  String get methodUmmAlQuraDescription => 'Arab Saudi';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'Biasa di Amerika Utara dan UK';

  @override
  String get methodTehranName => 'Institut Geofizik Tehran';

  @override
  String get methodTehranDescription => 'Kaedah Iran';

  @override
  String get methodFranceName => 'Kesatuan Pertubuhan Islam';

  @override
  String get methodFranceDescription => 'Kaedah Perancis';

  @override
  String get refresh => 'Muat semula';

  @override
  String get weeklyDataMissing => 'Data mingguan tidak ditemui.';

  @override
  String get noDataForDay => 'Tiada data untuk hari yang dipilih.';

  @override
  String get calendarTitle => 'Kalendar';

  @override
  String get monthlyLabel => 'Bulanan';

  @override
  String get weeklyLabel => 'Mingguan';

  @override
  String get selectedDayTimes => 'Waktu hari dipilih';

  @override
  String get notificationsTitle => 'Pemberitahuan';

  @override
  String get notificationInfoLine1 => 'Peringatan solat tiba tepat pada masanya apabila anda menghidupkannya.';

  @override
  String get notificationInfoLine2 => 'Urus kebenaran pemberitahuan dalam tetapan peranti dan hidupkan bunyi azan.';

  @override
  String get notificationStatus => 'Status pemberitahuan';

  @override
  String get notificationPermission => 'Kebenaran pemberitahuan';

  @override
  String get permissionGranted => 'Kebenaran diberi';

  @override
  String get permissionDenied => 'Kebenaran ditolak';

  @override
  String get exactAlarmPermission => 'Kebenaran penggera tepat';

  @override
  String get schedulingActive => 'Penjadualan aktif';

  @override
  String get exactAlarmDisabled => 'Penggera tepat dimatikan';

  @override
  String get soundNotification => 'Pemberitahuan berbunyi';

  @override
  String get soundOn => 'Bunyi azan dihidupkan';

  @override
  String get soundOff => 'Bunyi dimatikan';

  @override
  String get adControl => 'Kawalan iklan';

  @override
  String get sdkInitialized => 'SDK dimulakan';

  @override
  String get statusReady => 'Sedia';

  @override
  String get statusWaiting => 'Menunggu permulaan';

  @override
  String get bannerAd => 'Sepanduk';

  @override
  String get loaded => 'Dimuatkan';

  @override
  String get notLoaded => 'Belum dimuatkan';

  @override
  String get interstitialAd => 'Interstisial';

  @override
  String get showing => 'Dipaparkan';

  @override
  String get notReady => 'Belum sedia';

  @override
  String get locationStatusOn => 'Lokasi dihidupkan';

  @override
  String get locationStatusOff => 'Lokasi dimatikan';

  @override
  String get internetStatusOn => 'Internet aktif';

  @override
  String get internetStatusOff => 'Tiada internet';

  @override
  String get prayerNotificationsTitle => 'Pemberitahuan solat';

  @override
  String get prayerNotificationsSubtitle => 'Urus masa dan status pemberitahuan bagi setiap solat.';

  @override
  String get notificationEnabled => 'Pemberitahuan hidup';

  @override
  String get notificationDisabled => 'Pemberitahuan mati';

  @override
  String get notificationOptionsTitle => 'Pilihan pemberitahuan';

  @override
  String get notificationOptionsSubtitle => 'Waktu senyap dan peringatan awal';

  @override
  String get quietHoursLabel => 'Waktu senyap';

  @override
  String quietHoursShort(int hours) {
    return '$hours j';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours jam';
  }

  @override
  String get preAlert => 'Peringatan awal';

  @override
  String get preAlertOff => 'Mati';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes minit sebelum';
  }

  @override
  String get systemTheme => 'Tema sistem';

  @override
  String get systemThemeSubtitle => 'Mengikut tetapan peranti';

  @override
  String get lightTheme => 'Tema cerah';

  @override
  String get lightThemeSubtitle => 'Paparan siang';

  @override
  String get darkTheme => 'Tema gelap';

  @override
  String get darkThemeSubtitle => 'Paparan malam';

  @override
  String get compassNotAvailable => 'Peranti ini tiada sensor kompas.';

  @override
  String get compassCalibrationHint => 'Gangguan magnet dikesan. Jauhi logam dan peranti elektronik, kemudian gerakkan telefon membentuk angka 8 untuk menentukur.';

  @override
  String get methodIsnaName => 'Islamic Society of North America (ISNA)';

  @override
  String get methodIsnaDescription => 'AS dan Kanada';

  @override
  String get adPrivacyOptions => 'Pilihan privasi iklan';

  @override
  String get privacyPolicy => 'Dasar privasi';

  @override
  String get adFreeTitle => 'Tanpa Iklan';

  @override
  String get adFreeIntro => 'Aplikasi ini percuma sepenuhnya. Anda boleh menyokong kami dengan menonton iklan, atau membuang iklan selama-lamanya.';

  @override
  String get watchAdsTitle => 'Tonton 4 iklan, bebas iklan 12 jam';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 iklan ditonton';
  }

  @override
  String get watchAdButton => 'Tonton iklan';

  @override
  String get adNotReady => 'Iklan belum sedia, sila cuba sebentar lagi.';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'Tanpa iklan: $hours j $minutes m lagi';
  }

  @override
  String get lifetimeTitle => 'Tanpa iklan seumur hidup';

  @override
  String get lifetimeDescription => 'Bayaran sekali. Berfungsi pada semua peranti dengan akaun Google yang sama.';

  @override
  String get buyButton => 'Beli';

  @override
  String get lifetimeActive => 'Lesen seumur hidup anda aktif. Terima kasih atas sokongan anda!';

  @override
  String get qiblaTab => 'Kiblat';

  @override
  String get updateRequiredTitle => 'Kemas kini diperlukan';

  @override
  String get updateRequiredBody => 'Versi baharu tersedia. Sila kemas kini untuk terus menggunakan aplikasi.';

  @override
  String get updateNow => 'Kemas kini';

  @override
  String get prayerSound => 'Bunyi waktu solat';

  @override
  String get reminderSound => 'Bunyi peringatan';

  @override
  String get appDefaultSound => 'Bunyi lalai aplikasi';

  @override
  String get soundPickFailed => 'Bunyi ini tidak dapat digunakan. Sila pilih yang lain.';

  @override
  String get prayerTimesAsList => 'Paparkan waktu solat sebagai senarai';

  @override
  String get prayerTimesAsListSubtitle => 'Baris besar menggantikan lengkungan di skrin utama';
}
