// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'نماز کے اوقات';

  @override
  String get selectCity => 'شہر منتخب کریں';

  @override
  String get searchCity => 'شہر تلاش کریں...';

  @override
  String get useCurrentLocation => 'میرا موجودہ مقام استعمال کریں';

  @override
  String get popularCities => 'مشہور شہر';

  @override
  String get noCityFound => 'کوئی شہر نہیں ملا';

  @override
  String get cityNotFound => 'شہر نہیں ملا';

  @override
  String get locationError => 'مقام حاصل نہیں ہو سکا۔ براہ کرم مقام کی اجازتیں چیک کریں۔';

  @override
  String locationErrorDetails(Object error) {
    return 'مقام حاصل کرنے میں خرابی: $error';
  }

  @override
  String get prayerTimesLoadError => 'نماز کے اوقات لوڈ نہیں ہو سکے۔ براہ کرم مقام کی ترتیبات چیک کریں۔';

  @override
  String error(Object error) {
    return 'خرابی: $error';
  }

  @override
  String get genericError => 'خرابی:';

  @override
  String get locationPermissionError => 'مقام کی اجازت مسترد ہو گئی۔ براہ کرم مقام کی سروس آن کریں۔';

  @override
  String get currentLocation => 'موجودہ مقام';

  @override
  String nextPrayer(Object prayer) {
    return 'اگلی نماز: $prayer';
  }

  @override
  String get nextPrayerSimple => 'اگلی نماز';

  @override
  String get menu => 'مینو';

  @override
  String get home => 'ہوم';

  @override
  String get more => 'مزید';

  @override
  String get qiblaCompass => 'قبلہ کمپاس';

  @override
  String get dhikrCounter => 'ذکر کاؤنٹر';

  @override
  String get donate => 'تعاون';

  @override
  String get retry => 'دوبارہ کوشش کریں';

  @override
  String get settings => 'ترتیبات';

  @override
  String get calculationMethod => 'حساب کا طریقہ';

  @override
  String get cancel => 'منسوخ';

  @override
  String get selectLocation => 'مقام منتخب کریں';

  @override
  String get fajr => 'فجر';

  @override
  String get sunrise => 'طلوع آفتاب';

  @override
  String get dhuhr => 'ظہر';

  @override
  String get asr => 'عصر';

  @override
  String get sabah => 'صبح';

  @override
  String get maghrib => 'مغرب';

  @override
  String get isha => 'عشاء';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return '$hours گھنٹے $minutes منٹ باقی';
  }

  @override
  String minutesLeft(Object minutes) {
    return '$minutes منٹ باقی';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ $minutes منٹ $seconds سیکنڈ باقی';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ $seconds سیکنڈ باقی';
  }

  @override
  String get timeEntered => '🕌 وقت ہو گیا ہے';

  @override
  String get invalidTime => 'وقت کی معلومات درست نہیں';

  @override
  String get qiblaDirection => 'قبلہ کی سمت';

  @override
  String get qiblaFound => 'آپ قبلہ رخ ہیں';

  @override
  String get turnRight => 'دائیں مڑیں';

  @override
  String get turnLeft => 'بائیں مڑیں';

  @override
  String distanceToKaaba(Object distance) {
    return 'کعبہ تک فاصلہ: $distance کلومیٹر';
  }

  @override
  String get youAreFacingQibla => 'آپ اس وقت قبلہ رخ ہیں';

  @override
  String get dhikrSettings => 'ذکر کی ترتیبات';

  @override
  String get selectDhikr => 'ذکر منتخب کریں';

  @override
  String get targetCount => 'ہدف';

  @override
  String get vibration => 'وائبریشن';

  @override
  String get sound => 'آواز';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get congratulations => 'مبارک ہو!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'آپ نے $dhikr $count بار مکمل کر لیا!';
  }

  @override
  String get restart => 'دوبارہ شروع کریں';

  @override
  String get continueText => 'جاری رکھیں';

  @override
  String get reset => 'ری سیٹ';

  @override
  String get count => 'گنتی';

  @override
  String get tapToCount => 'ذکر کی گنتی بڑھانے کے لیے اسکرین کو چھوئیں';

  @override
  String get donationsForWeb => 'تعاون کے اختیارات موبائل ایپ میں دستیاب ہیں';

  @override
  String get donateInfo => 'آپ اپنے اینڈرائیڈ یا iOS آلے پر ایپ کے ذریعے اختیاری ٹِپ دے سکتے ہیں۔';

  @override
  String get donationTitle => 'تعاون / ٹِپ';

  @override
  String get thankYou => 'شکریہ!';

  @override
  String get donationSuccess => 'آپ کے تعاون کا شکریہ!';

  @override
  String get noAds => 'اب آپ کو ایپ میں اشتہارات نظر نہیں آئیں گے۔';

  @override
  String donationFailed(Object error) {
    return 'تعاون کی ادائیگی ناکام ہو گئی: $error';
  }

  @override
  String get errorTitle => 'خرابی';

  @override
  String get hasDonatedThanks => 'آپ کے تعاون کا شکریہ!';

  @override
  String get supportApp => 'کیا آپ ایپ کے لیے ٹِپ دینا چاہیں گے؟';

  @override
  String get adFreeExperience => 'بغیر اشتہارات کے ایپ سے لطف اٹھائیں';

  @override
  String get supportOptionalText => 'ٹِپ مکمل طور پر اختیاری ہے اور ایپ استعمال کرنے کے لیے ضروری نہیں۔';

  @override
  String get donationInfoText => 'ٹِپ Google Play Billing کے ذریعے وصول ہوتی ہے اور ترقیاتی اخراجات میں استعمال ہوتی ہے۔';

  @override
  String get coffeeDonation => '☕ چھوٹی ٹِپ';

  @override
  String get coffeeDescription => 'ایک بار کا چھوٹا سا تعاون';

  @override
  String get mealDonation => '🍽️ معیاری تعاون';

  @override
  String get mealDescription => 'بہتری جاری رکھنے کے لیے ایک بار کا تعاون';

  @override
  String get generousDonation => '💎 بڑا تعاون';

  @override
  String get generousDescription => 'ایپ کو آگے بڑھانے کے لیے فراخ دل ٹِپ';

  @override
  String get donateButton => 'تعاون بھیجیں';

  @override
  String get locationNotDetected => 'مقام کا پتا نہیں چلا۔ براہ کرم شہر خود منتخب کریں۔';

  @override
  String get failedToLoadPrayerTimes => 'نماز کے اوقات لوڈ نہیں ہو سکے۔ براہ کرم مقام کی ترتیبات چیک کریں۔';

  @override
  String get prayerTimeEntered => 'نماز کا وقت شروع ہو گیا ہے';

  @override
  String get selectCityTitle => 'شہر منتخب کریں';

  @override
  String get popularCitiesTitle => 'مشہور شہر';

  @override
  String get citySearchHint => 'شہر تلاش کریں...';

  @override
  String get noCityFoundMessage => 'کوئی شہر نہیں ملا';

  @override
  String get searchLanguageInfo => 'تلاش ایپ کی زبان میں ہوتی ہے۔ شہروں کے نام اسی زبان میں لکھیں۔';

  @override
  String get useCurrentLocationButton => 'میرا موجودہ مقام استعمال کریں';

  @override
  String get prayerTimesLoadFailed => 'نماز کے اوقات لوڈ نہیں ہو سکے';

  @override
  String get loadingPrayerTimes => 'نماز کے اوقات لوڈ ہو رہے ہیں...';

  @override
  String locationErrorRetry(Object error) {
    return 'مقام کی خرابی: $error';
  }

  @override
  String get invalidTimeInfo => 'وقت کی معلومات درست نہیں';

  @override
  String get resetCounter => 'ری سیٹ';

  @override
  String get continueCounting => 'جاری رکھیں';

  @override
  String get tapToIncrement => 'گنتی بڑھانے کے لیے چھوئیں';

  @override
  String get prayerNotificationTitle => '🕌 نماز کا وقت';

  @override
  String prayerNotificationBody(Object prayer) {
    return '$prayer کا وقت ہو گیا ہے۔ نماز کا وقت ہے!';
  }

  @override
  String get reminderNotificationTitle => '⏰ نماز کی یاد دہانی';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer میں $minutes منٹ باقی';
  }

  @override
  String get tomorrow => 'کل';

  @override
  String get tomorrowFajr => 'کل کی فجر';

  @override
  String get subhanallahMeaning => 'اللہ ہر عیب سے پاک ہے۔';

  @override
  String get alhamdulillahMeaning => 'تمام تعریفیں اللہ کے لیے ہیں۔';

  @override
  String get allahuAkbarMeaning => 'اللہ سب سے بڑا ہے۔';

  @override
  String get laIlaheIllallahMeaning => 'اللہ کے سوا کوئی معبود نہیں۔';

  @override
  String get astagfirullahMeaning => 'میں اللہ سے معافی مانگتا ہوں۔';

  @override
  String get hasbunallahMeaning => 'ہمارے لیے اللہ کافی ہے۔';

  @override
  String savedLocation(Object location) {
    return 'محفوظ مقام: $location';
  }

  @override
  String get detectingLocation => 'مقام معلوم کیا جا رہا ہے...';

  @override
  String locationPermissionActive(Object location) {
    return 'مقام کی اجازت فعال: $location';
  }

  @override
  String get locationPermissionLimited => 'مقام کی اجازت بند ہے۔ اطلاعات محدود ہو سکتی ہیں۔';

  @override
  String locationUpdated(Object location) {
    return 'مقام اپ ڈیٹ ہو گیا: $location';
  }

  @override
  String citySelected(Object location) {
    return 'منتخب شہر: $location';
  }

  @override
  String get locationPermissionGranted => 'مقام کی اجازت فعال';

  @override
  String get locationPermissionPending => 'مقام کی اجازت کا انتظار';

  @override
  String get notificationsReady => 'اطلاعات تیار ہیں';

  @override
  String get notificationsPending => 'اطلاع کی اجازت کا انتظار';

  @override
  String get quickActionToday => 'آج';

  @override
  String get quickActionWeekly => 'ہفتہ وار منظر';

  @override
  String get quickActionNotifications => 'اطلاعات';

  @override
  String get locationInfoMissing => 'مقام کی معلومات نہیں ملیں۔';

  @override
  String get cityInfoMissing => 'شہر کی معلومات نہیں ملیں۔';

  @override
  String get selectLocationOrCity => 'براہ کرم پہلے مقام یا شہر منتخب کریں۔';

  @override
  String get weeklyTimesUnavailable => 'ہفتہ وار اوقات حاصل نہیں ہو سکے۔';

  @override
  String get dataUnavailable => 'ڈیٹا دستیاب نہیں';

  @override
  String get weeklyViewTitle => 'ہفتہ وار منظر';

  @override
  String get methodDiyanetName => 'دیانت، ترکی کا مذہبی امور کا ادارہ';

  @override
  String get methodDiyanetDescription => 'ترکی کا سرکاری طریقہ';

  @override
  String get methodMwlName => 'رابطہ عالم اسلامی';

  @override
  String get methodMwlDescription => 'عام بین الاقوامی طریقہ';

  @override
  String get methodEgyptianName => 'مصری جنرل اتھارٹی';

  @override
  String get methodEgyptianDescription => 'مصری طریقہ';

  @override
  String get methodKarachiName => 'کراچی';

  @override
  String get methodKarachiDescription => 'پاکستانی طریقہ';

  @override
  String get methodUmmAlQuraName => 'ام القریٰ';

  @override
  String get methodUmmAlQuraDescription => 'سعودی عرب';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'شمالی امریکہ اور برطانیہ میں عام';

  @override
  String get methodTehranName => 'انسٹی ٹیوٹ آف جیو فزکس، تہران';

  @override
  String get methodTehranDescription => 'ایرانی طریقہ';

  @override
  String get methodFranceName => 'اسلامی تنظیموں کی یونین';

  @override
  String get methodFranceDescription => 'فرانسیسی طریقہ';

  @override
  String get refresh => 'تازہ کریں';

  @override
  String get weeklyDataMissing => 'ہفتہ وار ڈیٹا نہیں ملا۔';

  @override
  String get noDataForDay => 'منتخب دن کا کوئی ڈیٹا نہیں۔';

  @override
  String get calendarTitle => 'کیلنڈر';

  @override
  String get monthlyLabel => 'ماہانہ';

  @override
  String get weeklyLabel => 'ہفتہ وار';

  @override
  String get selectedDayTimes => 'منتخب دن کے اوقات';

  @override
  String get notificationsTitle => 'اطلاعات';

  @override
  String get notificationInfoLine1 => 'آن کرنے پر نماز کی یاد دہانیاں وقت پر آتی ہیں۔';

  @override
  String get notificationInfoLine2 => 'آلے کی ترتیبات سے اطلاع کی اجازتیں منظم کریں اور اذان کی آواز آن کریں۔';

  @override
  String get notificationStatus => 'اطلاعات کی حالت';

  @override
  String get notificationPermission => 'اطلاع کی اجازت';

  @override
  String get permissionGranted => 'اجازت دی گئی';

  @override
  String get permissionDenied => 'اجازت مسترد';

  @override
  String get exactAlarmPermission => 'درست الارم کی اجازت';

  @override
  String get schedulingActive => 'شیڈولنگ فعال';

  @override
  String get exactAlarmDisabled => 'درست الارم بند';

  @override
  String get soundNotification => 'آواز والی اطلاع';

  @override
  String get soundOn => 'اذان کی آواز آن';

  @override
  String get soundOff => 'آواز بند';

  @override
  String get adControl => 'اشتہارات کا کنٹرول';

  @override
  String get sdkInitialized => 'SDK شروع ہو گیا';

  @override
  String get statusReady => 'تیار';

  @override
  String get statusWaiting => 'شروع ہونے کا انتظار';

  @override
  String get bannerAd => 'بینر';

  @override
  String get loaded => 'لوڈ ہو گیا';

  @override
  String get notLoaded => 'لوڈ نہیں ہوا';

  @override
  String get interstitialAd => 'انٹرسٹیشل';

  @override
  String get showing => 'دکھایا جا رہا ہے';

  @override
  String get notReady => 'تیار نہیں';

  @override
  String get locationStatusOn => 'مقام آن';

  @override
  String get locationStatusOff => 'مقام بند';

  @override
  String get internetStatusOn => 'انٹرنیٹ فعال';

  @override
  String get internetStatusOff => 'انٹرنیٹ نہیں';

  @override
  String get prayerNotificationsTitle => 'نماز کی اطلاعات';

  @override
  String get prayerNotificationsSubtitle => 'ہر نماز کی اطلاع کا وقت اور حالت منظم کریں۔';

  @override
  String get notificationEnabled => 'اطلاع آن';

  @override
  String get notificationDisabled => 'اطلاع بند';

  @override
  String get notificationOptionsTitle => 'اطلاع کے اختیارات';

  @override
  String get notificationOptionsSubtitle => 'خاموش اوقات اور پیشگی یاد دہانی';

  @override
  String get quietHoursLabel => 'خاموش اوقات';

  @override
  String quietHoursShort(int hours) {
    return '$hours گھنٹے';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours گھنٹے';
  }

  @override
  String get preAlert => 'پیشگی یاد دہانی';

  @override
  String get preAlertOff => 'بند';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes منٹ پہلے';
  }

  @override
  String get systemTheme => 'سسٹم تھیم';

  @override
  String get systemThemeSubtitle => 'آلے کی ترتیبات کے مطابق';

  @override
  String get lightTheme => 'روشن تھیم';

  @override
  String get lightThemeSubtitle => 'دن کا انداز';

  @override
  String get darkTheme => 'تاریک تھیم';

  @override
  String get darkThemeSubtitle => 'رات کا انداز';

  @override
  String get compassNotAvailable => 'اس آلے میں کمپاس سینسر نہیں ہے۔';

  @override
  String get compassCalibrationHint => 'مقناطیسی مداخلت کا پتا چلا۔ دھات اور الیکٹرانکس سے دور ہو کر فون کو 8 کی شکل میں گھمائیں تاکہ کیلیبریٹ ہو جائے۔';

  @override
  String get methodIsnaName => 'اسلامک سوسائٹی آف نارتھ امریکہ (ISNA)';

  @override
  String get methodIsnaDescription => 'امریکہ اور کینیڈا';

  @override
  String get adPrivacyOptions => 'اشتہار کی رازداری کے اختیارات';

  @override
  String get privacyPolicy => 'رازداری کی پالیسی';

  @override
  String get adFreeTitle => 'بغیر اشتہارات';

  @override
  String get adFreeIntro => 'ایپ مکمل طور پر مفت ہے۔ آپ اشتہارات دیکھ کر ہمارا ساتھ دے سکتے ہیں یا انہیں ہمیشہ کے لیے ہٹا سکتے ہیں۔';

  @override
  String get watchAdsTitle => '4 اشتہارات دیکھیں، 12 گھنٹے بغیر اشتہارات';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 اشتہارات دیکھے گئے';
  }

  @override
  String get watchAdButton => 'اشتہار دیکھیں';

  @override
  String get adNotReady => 'اشتہار ابھی تیار نہیں، تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'بغیر اشتہارات: $hours گھنٹے $minutes منٹ باقی';
  }

  @override
  String get lifetimeTitle => 'ہمیشہ کے لیے بغیر اشتہارات';

  @override
  String get lifetimeDescription => 'ایک بار ادائیگی۔ ایک ہی Google اکاؤنٹ والے آپ کے تمام آلات پر کام کرتی ہے۔';

  @override
  String get buyButton => 'خریدیں';

  @override
  String get lifetimeActive => 'آپ کا تاحیات لائسنس فعال ہے۔ آپ کے تعاون کا شکریہ!';

  @override
  String get qiblaTab => 'قبلہ';

  @override
  String get updateRequiredTitle => 'اپ ڈیٹ ضروری ہے';

  @override
  String get updateRequiredBody => 'نیا ورژن دستیاب ہے۔ ایپ استعمال جاری رکھنے کے لیے براہ کرم اپ ڈیٹ کریں۔';

  @override
  String get updateNow => 'اپ ڈیٹ کریں';

  @override
  String get prayerSound => 'نماز کے وقت کی آواز';

  @override
  String get reminderSound => 'یاد دہانی کی آواز';

  @override
  String get appDefaultSound => 'ایپ کی طے شدہ آواز';

  @override
  String get soundPickFailed => 'یہ آواز استعمال نہیں ہو سکی۔ براہ کرم کوئی اور منتخب کریں۔';

  @override
  String get prayerTimesAsList => 'نماز کے اوقات فہرست میں دکھائیں';

  @override
  String get prayerTimesAsListSubtitle => 'ہوم اسکرین پر محرابوں کی جگہ بڑی قطاریں';
}
