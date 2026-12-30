// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'নামাজের সময়';

  @override
  String get selectCity => 'শহর নির্বাচন করুন';

  @override
  String get searchCity => 'শহর খুঁজুন...';

  @override
  String get useCurrentLocation => 'আমার বর্তমান অবস্থান ব্যবহার করুন';

  @override
  String get popularCities => 'জনপ্রিয় শহর';

  @override
  String get noCityFound => 'কোনো শহর পাওয়া যায়নি';

  @override
  String get cityNotFound => 'শহর পাওয়া যায়নি';

  @override
  String get locationError => 'অবস্থান পাওয়া যায়নি। অনুগ্রহ করে অবস্থানের অনুমতি পরীক্ষা করুন।';

  @override
  String locationErrorDetails(Object error) {
    return 'অবস্থান পেতে সমস্যা: $error';
  }

  @override
  String get prayerTimesLoadError => 'নামাজের সময় লোড করা যায়নি। অনুগ্রহ করে অবস্থান সেটিংস পরীক্ষা করুন।';

  @override
  String error(Object error) {
    return 'ত্রুটি: $error';
  }

  @override
  String get genericError => 'ত্রুটি:';

  @override
  String get locationPermissionError => 'অবস্থানের অনুমতি দেওয়া হয়নি। অনুগ্রহ করে অবস্থান পরিষেবা চালু করুন।';

  @override
  String get currentLocation => 'বর্তমান অবস্থান';

  @override
  String nextPrayer(Object prayer) {
    return 'পরবর্তী নামাজ: $prayer';
  }

  @override
  String get nextPrayerSimple => 'পরবর্তী নামাজ';

  @override
  String get menu => 'মেনু';

  @override
  String get home => 'হোম';

  @override
  String get more => 'আরও';

  @override
  String get qiblaCompass => 'কিবলা কম্পাস';

  @override
  String get dhikrCounter => 'জিকির কাউন্টার';

  @override
  String get donate => 'সহায়তা';

  @override
  String get retry => 'আবার চেষ্টা করুন';

  @override
  String get settings => 'সেটিংস';

  @override
  String get calculationMethod => 'গণনার পদ্ধতি';

  @override
  String get cancel => 'বাতিল';

  @override
  String get selectLocation => 'অবস্থান নির্বাচন করুন';

  @override
  String get fajr => 'ফজর';

  @override
  String get sunrise => 'সূর্যোদয়';

  @override
  String get dhuhr => 'যোহর';

  @override
  String get asr => 'আসর';

  @override
  String get sabah => 'সকাল';

  @override
  String get maghrib => 'মাগরিব';

  @override
  String get isha => 'এশা';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return '$hours ঘ $minutes মি বাকি';
  }

  @override
  String minutesLeft(Object minutes) {
    return '$minutes মি বাকি';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ $minutes মি $seconds সে বাকি';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ $seconds সে বাকি';
  }

  @override
  String get timeEntered => '🕌 সময় হয়েছে';

  @override
  String get invalidTime => 'সময়ের তথ্য সঠিক নয়';

  @override
  String get qiblaDirection => 'কিবলার দিক';

  @override
  String get qiblaFound => 'আপনি কিবলামুখী';

  @override
  String get turnRight => 'ডানে ঘুরুন';

  @override
  String get turnLeft => 'বামে ঘুরুন';

  @override
  String distanceToKaaba(Object distance) {
    return 'কাবার দূরত্ব: $distance কিমি';
  }

  @override
  String get youAreFacingQibla => 'আপনি এখন কিবলামুখী';

  @override
  String get dhikrSettings => 'জিকির সেটিংস';

  @override
  String get selectDhikr => 'জিকির নির্বাচন করুন';

  @override
  String get targetCount => 'লক্ষ্য';

  @override
  String get vibration => 'কম্পন';

  @override
  String get sound => 'শব্দ';

  @override
  String get save => 'সংরক্ষণ';

  @override
  String get congratulations => 'অভিনন্দন!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'আপনি $dhikr $count বার সম্পন্ন করেছেন!';
  }

  @override
  String get restart => 'আবার শুরু';

  @override
  String get continueText => 'চালিয়ে যান';

  @override
  String get reset => 'রিসেট';

  @override
  String get count => 'গণনা';

  @override
  String get tapToCount => 'জিকিরের গণনা বাড়াতে স্ক্রিনে চাপুন';

  @override
  String get donationsForWeb => 'সহায়তার বিকল্প মোবাইল অ্যাপে আছে';

  @override
  String get donateInfo => 'আপনার Android বা iOS ডিভাইসে অ্যাপ থেকে ঐচ্ছিক টিপ দিতে পারেন।';

  @override
  String get donationTitle => 'সহায়তা / টিপ';

  @override
  String get thankYou => 'ধন্যবাদ!';

  @override
  String get donationSuccess => 'আপনার সহায়তার জন্য ধন্যবাদ!';

  @override
  String get noAds => 'অ্যাপে আর বিজ্ঞাপন দেখবেন না।';

  @override
  String donationFailed(Object error) {
    return 'সহায়তার পেমেন্ট ব্যর্থ হয়েছে: $error';
  }

  @override
  String get errorTitle => 'ত্রুটি';

  @override
  String get hasDonatedThanks => 'আপনার সহায়তার জন্য ধন্যবাদ!';

  @override
  String get supportApp => 'অ্যাপের জন্য টিপ দিতে চান?';

  @override
  String get adFreeExperience => 'বিজ্ঞাপন ছাড়া অ্যাপ উপভোগ করুন';

  @override
  String get supportOptionalText => 'টিপ সম্পূর্ণ ঐচ্ছিক, অ্যাপ ব্যবহারের জন্য প্রয়োজন নেই।';

  @override
  String get donationInfoText => 'টিপ Google Play Billing-এর মাধ্যমে প্রক্রিয়া হয় এবং উন্নয়নের খরচে ব্যবহৃত হয়।';

  @override
  String get coffeeDonation => '☕ ছোট টিপ';

  @override
  String get coffeeDescription => 'একবারের ছোট সহায়তা';

  @override
  String get mealDonation => '🍽️ সাধারণ সহায়তা';

  @override
  String get mealDescription => 'উন্নতি চালিয়ে যেতে একবারের সহায়তা';

  @override
  String get generousDonation => '💎 বড় সহায়তা';

  @override
  String get generousDescription => 'অ্যাপকে এগিয়ে নিতে উদার টিপ';

  @override
  String get donateButton => 'সহায়তা পাঠান';

  @override
  String get locationNotDetected => 'অবস্থান শনাক্ত হয়নি। অনুগ্রহ করে নিজে শহর নির্বাচন করুন।';

  @override
  String get failedToLoadPrayerTimes => 'নামাজের সময় লোড করা যায়নি। অনুগ্রহ করে অবস্থান সেটিংস পরীক্ষা করুন।';

  @override
  String get prayerTimeEntered => 'নামাজের সময় শুরু হয়েছে';

  @override
  String get selectCityTitle => 'শহর নির্বাচন করুন';

  @override
  String get popularCitiesTitle => 'জনপ্রিয় শহর';

  @override
  String get citySearchHint => 'শহর খুঁজুন...';

  @override
  String get noCityFoundMessage => 'কোনো শহর পাওয়া যায়নি';

  @override
  String get searchLanguageInfo => 'অনুসন্ধান অ্যাপের ভাষায় হয়। শহরের নাম সেই ভাষায় লিখুন।';

  @override
  String get useCurrentLocationButton => 'আমার বর্তমান অবস্থান ব্যবহার করুন';

  @override
  String get prayerTimesLoadFailed => 'নামাজের সময় লোড করা যায়নি';

  @override
  String get loadingPrayerTimes => 'নামাজের সময় লোড হচ্ছে...';

  @override
  String locationErrorRetry(Object error) {
    return 'অবস্থানের ত্রুটি: $error';
  }

  @override
  String get invalidTimeInfo => 'সময়ের তথ্য সঠিক নয়';

  @override
  String get resetCounter => 'রিসেট';

  @override
  String get continueCounting => 'চালিয়ে যান';

  @override
  String get tapToIncrement => 'গণনা বাড়াতে চাপুন';

  @override
  String get prayerNotificationTitle => '🕌 নামাজের সময়';

  @override
  String prayerNotificationBody(Object prayer) {
    return '$prayer-এর সময় হয়েছে। নামাজের সময়!';
  }

  @override
  String get reminderNotificationTitle => '⏰ নামাজের রিমাইন্ডার';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$minutes মিনিট পর $prayer';
  }

  @override
  String get tomorrow => 'আগামীকাল';

  @override
  String get tomorrowFajr => 'আগামীকালের ফজর';

  @override
  String get subhanallahMeaning => 'আল্লাহ সকল ত্রুটি থেকে পবিত্র।';

  @override
  String get alhamdulillahMeaning => 'সকল প্রশংসা আল্লাহর।';

  @override
  String get allahuAkbarMeaning => 'আল্লাহ সর্বশ্রেষ্ঠ।';

  @override
  String get laIlaheIllallahMeaning => 'আল্লাহ ছাড়া কোনো উপাস্য নেই।';

  @override
  String get astagfirullahMeaning => 'আমি আল্লাহর কাছে ক্ষমা চাই।';

  @override
  String get hasbunallahMeaning => 'আমাদের জন্য আল্লাহই যথেষ্ট।';

  @override
  String savedLocation(Object location) {
    return 'সংরক্ষিত অবস্থান: $location';
  }

  @override
  String get detectingLocation => 'অবস্থান শনাক্ত করা হচ্ছে...';

  @override
  String locationPermissionActive(Object location) {
    return 'অবস্থানের অনুমতি চালু: $location';
  }

  @override
  String get locationPermissionLimited => 'অবস্থানের অনুমতি বন্ধ। বিজ্ঞপ্তি সীমিত হতে পারে।';

  @override
  String locationUpdated(Object location) {
    return 'অবস্থান হালনাগাদ হয়েছে: $location';
  }

  @override
  String citySelected(Object location) {
    return 'নির্বাচিত শহর: $location';
  }

  @override
  String get locationPermissionGranted => 'অবস্থানের অনুমতি চালু';

  @override
  String get locationPermissionPending => 'অবস্থানের অনুমতির অপেক্ষা';

  @override
  String get notificationsReady => 'বিজ্ঞপ্তি প্রস্তুত';

  @override
  String get notificationsPending => 'বিজ্ঞপ্তির অনুমতির অপেক্ষা';

  @override
  String get quickActionToday => 'আজ';

  @override
  String get quickActionWeekly => 'সাপ্তাহিক দৃশ্য';

  @override
  String get quickActionNotifications => 'বিজ্ঞপ্তি';

  @override
  String get locationInfoMissing => 'অবস্থানের তথ্য পাওয়া যায়নি।';

  @override
  String get cityInfoMissing => 'শহরের তথ্য পাওয়া যায়নি।';

  @override
  String get selectLocationOrCity => 'অনুগ্রহ করে আগে অবস্থান বা শহর নির্বাচন করুন।';

  @override
  String get weeklyTimesUnavailable => 'সাপ্তাহিক সময় পাওয়া যায়নি।';

  @override
  String get dataUnavailable => 'তথ্য নেই';

  @override
  String get weeklyViewTitle => 'সাপ্তাহিক দৃশ্য';

  @override
  String get methodDiyanetName => 'ধর্মবিষয়ক প্রেসিডেন্সি (দিয়ানেত)';

  @override
  String get methodDiyanetDescription => 'তুরস্কের সরকারি পদ্ধতি';

  @override
  String get methodMwlName => 'মুসলিম ওয়ার্ল্ড লীগ';

  @override
  String get methodMwlDescription => 'সাধারণ আন্তর্জাতিক পদ্ধতি';

  @override
  String get methodEgyptianName => 'মিশরীয় জেনারেল অথরিটি';

  @override
  String get methodEgyptianDescription => 'মিশরের পদ্ধতি';

  @override
  String get methodKarachiName => 'করাচি';

  @override
  String get methodKarachiDescription => 'পাকিস্তানের পদ্ধতি';

  @override
  String get methodUmmAlQuraName => 'উম্মুল কুরা';

  @override
  String get methodUmmAlQuraDescription => 'সৌদি আরব';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'উত্তর আমেরিকা ও যুক্তরাজ্যে প্রচলিত';

  @override
  String get methodTehranName => 'ভূপদার্থবিদ্যা ইনস্টিটিউট, তেহরান';

  @override
  String get methodTehranDescription => 'ইরানের পদ্ধতি';

  @override
  String get methodFranceName => 'ইসলামী সংগঠনসমূহের ইউনিয়ন';

  @override
  String get methodFranceDescription => 'ফ্রান্সের পদ্ধতি';

  @override
  String get refresh => 'রিফ্রেশ';

  @override
  String get weeklyDataMissing => 'সাপ্তাহিক তথ্য পাওয়া যায়নি।';

  @override
  String get noDataForDay => 'নির্বাচিত দিনের কোনো তথ্য নেই।';

  @override
  String get calendarTitle => 'ক্যালেন্ডার';

  @override
  String get monthlyLabel => 'মাসিক';

  @override
  String get weeklyLabel => 'সাপ্তাহিক';

  @override
  String get selectedDayTimes => 'নির্বাচিত দিনের সময়';

  @override
  String get notificationsTitle => 'বিজ্ঞপ্তি';

  @override
  String get notificationInfoLine1 => 'চালু করলে নামাজের রিমাইন্ডার সময়মতো আসে।';

  @override
  String get notificationInfoLine2 => 'ডিভাইসের সেটিংস থেকে বিজ্ঞপ্তির অনুমতি পরিচালনা করুন এবং আজানের শব্দ চালু করুন।';

  @override
  String get notificationStatus => 'বিজ্ঞপ্তির অবস্থা';

  @override
  String get notificationPermission => 'বিজ্ঞপ্তির অনুমতি';

  @override
  String get permissionGranted => 'অনুমতি দেওয়া হয়েছে';

  @override
  String get permissionDenied => 'অনুমতি দেওয়া হয়নি';

  @override
  String get exactAlarmPermission => 'সঠিক অ্যালার্মের অনুমতি';

  @override
  String get schedulingActive => 'সময়সূচি চালু';

  @override
  String get exactAlarmDisabled => 'সঠিক অ্যালার্ম বন্ধ';

  @override
  String get soundNotification => 'শব্দসহ বিজ্ঞপ্তি';

  @override
  String get soundOn => 'আজানের শব্দ চালু';

  @override
  String get soundOff => 'শব্দ বন্ধ';

  @override
  String get adControl => 'বিজ্ঞাপন নিয়ন্ত্রণ';

  @override
  String get sdkInitialized => 'SDK চালু হয়েছে';

  @override
  String get statusReady => 'প্রস্তুত';

  @override
  String get statusWaiting => 'চালুর অপেক্ষা';

  @override
  String get bannerAd => 'ব্যানার';

  @override
  String get loaded => 'লোড হয়েছে';

  @override
  String get notLoaded => 'লোড হয়নি';

  @override
  String get interstitialAd => 'ইন্টারস্টিশিয়াল';

  @override
  String get showing => 'দেখানো হচ্ছে';

  @override
  String get notReady => 'প্রস্তুত নয়';

  @override
  String get locationStatusOn => 'অবস্থান চালু';

  @override
  String get locationStatusOff => 'অবস্থান বন্ধ';

  @override
  String get internetStatusOn => 'ইন্টারনেট চালু';

  @override
  String get internetStatusOff => 'ইন্টারনেট নেই';

  @override
  String get prayerNotificationsTitle => 'নামাজের বিজ্ঞপ্তি';

  @override
  String get prayerNotificationsSubtitle => 'প্রতিটি নামাজের বিজ্ঞপ্তির সময় ও অবস্থা পরিচালনা করুন।';

  @override
  String get notificationEnabled => 'বিজ্ঞপ্তি চালু';

  @override
  String get notificationDisabled => 'বিজ্ঞপ্তি বন্ধ';

  @override
  String get notificationOptionsTitle => 'বিজ্ঞপ্তির বিকল্প';

  @override
  String get notificationOptionsSubtitle => 'নীরব সময় ও আগাম সতর্কতা';

  @override
  String get quietHoursLabel => 'নীরব সময়';

  @override
  String quietHoursShort(int hours) {
    return '$hours ঘ';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours ঘণ্টা';
  }

  @override
  String get preAlert => 'আগাম সতর্কতা';

  @override
  String get preAlertOff => 'বন্ধ';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes মিনিট আগে';
  }

  @override
  String get systemTheme => 'সিস্টেম থিম';

  @override
  String get systemThemeSubtitle => 'ডিভাইসের সেটিংস অনুসরণ করে';

  @override
  String get lightTheme => 'হালকা থিম';

  @override
  String get lightThemeSubtitle => 'দিনের চেহারা';

  @override
  String get darkTheme => 'গাঢ় থিম';

  @override
  String get darkThemeSubtitle => 'রাতের চেহারা';

  @override
  String get compassNotAvailable => 'এই ডিভাইসে কম্পাস সেন্সর নেই।';

  @override
  String get compassCalibrationHint => 'চৌম্বকীয় বাধা শনাক্ত হয়েছে। ধাতু ও ইলেকট্রনিক্স থেকে দূরে সরে ফোনটি 8-এর আকারে ঘুরিয়ে ক্যালিব্রেট করুন।';

  @override
  String get methodIsnaName => 'ইসলামিক সোসাইটি অব নর্থ আমেরিকা (ISNA)';

  @override
  String get methodIsnaDescription => 'যুক্তরাষ্ট্র ও কানাডা';

  @override
  String get adPrivacyOptions => 'বিজ্ঞাপনের গোপনীয়তার বিকল্প';

  @override
  String get privacyPolicy => 'গোপনীয়তা নীতি';

  @override
  String get adFreeTitle => 'বিজ্ঞাপনমুক্ত';

  @override
  String get adFreeIntro => 'অ্যাপটি সম্পূর্ণ বিনামূল্যে। বিজ্ঞাপন দেখে আমাদের সহায়তা করতে পারেন, অথবা চিরতরে বিজ্ঞাপন সরিয়ে দিতে পারেন।';

  @override
  String get watchAdsTitle => '৪টি বিজ্ঞাপন দেখুন, ১২ ঘণ্টা বিজ্ঞাপনমুক্ত';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 বিজ্ঞাপন দেখা হয়েছে';
  }

  @override
  String get watchAdButton => 'বিজ্ঞাপন দেখুন';

  @override
  String get adNotReady => 'বিজ্ঞাপন এখনও প্রস্তুত নয়, একটু পরে আবার চেষ্টা করুন।';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'বিজ্ঞাপনমুক্ত: $hours ঘ $minutes মি বাকি';
  }

  @override
  String get lifetimeTitle => 'আজীবন বিজ্ঞাপনমুক্ত';

  @override
  String get lifetimeDescription => 'একবার পেমেন্ট। একই Google অ্যাকাউন্টের সব ডিভাইসে কাজ করে।';

  @override
  String get buyButton => 'কিনুন';

  @override
  String get lifetimeActive => 'আপনার আজীবন লাইসেন্স চালু আছে। আপনার সহায়তার জন্য ধন্যবাদ!';

  @override
  String get qiblaTab => 'কিবলা';

  @override
  String get updateRequiredTitle => 'আপডেট প্রয়োজন';

  @override
  String get updateRequiredBody => 'নতুন সংস্করণ এসেছে। অ্যাপ ব্যবহার চালিয়ে যেতে অনুগ্রহ করে আপডেট করুন।';

  @override
  String get updateNow => 'আপডেট করুন';

  @override
  String get prayerSound => 'নামাজের সময়ের শব্দ';

  @override
  String get reminderSound => 'রিমাইন্ডারের শব্দ';

  @override
  String get appDefaultSound => 'অ্যাপের ডিফল্ট শব্দ';

  @override
  String get soundPickFailed => 'এই শব্দটি ব্যবহার করা যায়নি। অনুগ্রহ করে অন্যটি বেছে নিন।';

  @override
  String get prayerTimesAsList => 'নামাজের সময় তালিকা আকারে দেখান';

  @override
  String get prayerTimesAsListSubtitle => 'হোম স্ক্রিনে খিলানের বদলে বড় সারি';
}
