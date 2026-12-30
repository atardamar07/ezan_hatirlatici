// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'नमाज़ के समय';

  @override
  String get selectCity => 'शहर चुनें';

  @override
  String get searchCity => 'शहर खोजें...';

  @override
  String get useCurrentLocation => 'मेरी मौजूदा लोकेशन इस्तेमाल करें';

  @override
  String get popularCities => 'लोकप्रिय शहर';

  @override
  String get noCityFound => 'कोई शहर नहीं मिला';

  @override
  String get cityNotFound => 'शहर नहीं मिला';

  @override
  String get locationError => 'लोकेशन नहीं मिल सकी। कृपया लोकेशन अनुमतियाँ जाँचें।';

  @override
  String locationErrorDetails(Object error) {
    return 'लोकेशन पाने में त्रुटि: $error';
  }

  @override
  String get prayerTimesLoadError => 'नमाज़ के समय लोड नहीं हो सके। कृपया लोकेशन सेटिंग जाँचें।';

  @override
  String error(Object error) {
    return 'त्रुटि: $error';
  }

  @override
  String get genericError => 'त्रुटि:';

  @override
  String get locationPermissionError => 'लोकेशन की अनुमति नहीं मिली। कृपया लोकेशन सेवाएँ चालू करें।';

  @override
  String get currentLocation => 'मौजूदा लोकेशन';

  @override
  String nextPrayer(Object prayer) {
    return 'अगली नमाज़: $prayer';
  }

  @override
  String get nextPrayerSimple => 'अगली नमाज़';

  @override
  String get menu => 'मेन्यू';

  @override
  String get home => 'होम';

  @override
  String get more => 'और';

  @override
  String get qiblaCompass => 'क़िबला कंपास';

  @override
  String get dhikrCounter => 'ज़िक्र काउंटर';

  @override
  String get donate => 'सहयोग';

  @override
  String get retry => 'फिर से कोशिश करें';

  @override
  String get settings => 'सेटिंग';

  @override
  String get calculationMethod => 'गणना का तरीका';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get selectLocation => 'लोकेशन चुनें';

  @override
  String get fajr => 'फ़ज्र';

  @override
  String get sunrise => 'सूर्योदय';

  @override
  String get dhuhr => 'ज़ुहर';

  @override
  String get asr => 'अस्र';

  @override
  String get sabah => 'सुबह';

  @override
  String get maghrib => 'मग़रिब';

  @override
  String get isha => 'इशा';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return '$hours घं $minutes मि बाकी';
  }

  @override
  String minutesLeft(Object minutes) {
    return '$minutes मि बाकी';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ $minutes मि $seconds से बाकी';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ $seconds से बाकी';
  }

  @override
  String get timeEntered => '🕌 समय हो गया है';

  @override
  String get invalidTime => 'समय की जानकारी सही नहीं है';

  @override
  String get qiblaDirection => 'क़िबला की दिशा';

  @override
  String get qiblaFound => 'आप क़िबला की ओर हैं';

  @override
  String get turnRight => 'दाएँ मुड़ें';

  @override
  String get turnLeft => 'बाएँ मुड़ें';

  @override
  String distanceToKaaba(Object distance) {
    return 'काबा की दूरी: $distance किमी';
  }

  @override
  String get youAreFacingQibla => 'आप अभी क़िबला की ओर हैं';

  @override
  String get dhikrSettings => 'ज़िक्र सेटिंग';

  @override
  String get selectDhikr => 'ज़िक्र चुनें';

  @override
  String get targetCount => 'लक्ष्य';

  @override
  String get vibration => 'वाइब्रेशन';

  @override
  String get sound => 'आवाज़';

  @override
  String get save => 'सेव करें';

  @override
  String get congratulations => 'मुबारक हो!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'आपने $dhikr $count बार पूरा कर लिया!';
  }

  @override
  String get restart => 'फिर से शुरू करें';

  @override
  String get continueText => 'जारी रखें';

  @override
  String get reset => 'रीसेट';

  @override
  String get count => 'गिनती';

  @override
  String get tapToCount => 'ज़िक्र की गिनती बढ़ाने के लिए स्क्रीन छुएँ';

  @override
  String get donationsForWeb => 'सहयोग के विकल्प मोबाइल ऐप में उपलब्ध हैं';

  @override
  String get donateInfo => 'आप अपने Android या iOS डिवाइस पर ऐप से वैकल्पिक टिप दे सकते हैं।';

  @override
  String get donationTitle => 'सहयोग / टिप';

  @override
  String get thankYou => 'शुक्रिया!';

  @override
  String get donationSuccess => 'आपके सहयोग के लिए शुक्रिया!';

  @override
  String get noAds => 'अब आपको ऐप में विज्ञापन नहीं दिखेंगे।';

  @override
  String donationFailed(Object error) {
    return 'सहयोग भुगतान असफल रहा: $error';
  }

  @override
  String get errorTitle => 'त्रुटि';

  @override
  String get hasDonatedThanks => 'आपके सहयोग के लिए शुक्रिया!';

  @override
  String get supportApp => 'क्या आप ऐप के लिए टिप देना चाहेंगे?';

  @override
  String get adFreeExperience => 'बिना विज्ञापन के ऐप का आनंद लें';

  @override
  String get supportOptionalText => 'टिप पूरी तरह वैकल्पिक है, ऐप इस्तेमाल करने के लिए ज़रूरी नहीं।';

  @override
  String get donationInfoText => 'टिप Google Play Billing से प्रोसेस होती है और विकास के खर्चों में इस्तेमाल होती है।';

  @override
  String get coffeeDonation => '☕ छोटी टिप';

  @override
  String get coffeeDescription => 'एक बार का छोटा सहयोग';

  @override
  String get mealDonation => '🍽️ सामान्य सहयोग';

  @override
  String get mealDescription => 'सुधार जारी रखने के लिए एक बार का सहयोग';

  @override
  String get generousDonation => '💎 बड़ा सहयोग';

  @override
  String get generousDescription => 'ऐप को आगे बढ़ाने के लिए उदार टिप';

  @override
  String get donateButton => 'सहयोग भेजें';

  @override
  String get locationNotDetected => 'लोकेशन का पता नहीं चला। कृपया शहर खुद चुनें।';

  @override
  String get failedToLoadPrayerTimes => 'नमाज़ के समय लोड नहीं हो सके। कृपया लोकेशन सेटिंग जाँचें।';

  @override
  String get prayerTimeEntered => 'नमाज़ का समय शुरू हो गया है';

  @override
  String get selectCityTitle => 'शहर चुनें';

  @override
  String get popularCitiesTitle => 'लोकप्रिय शहर';

  @override
  String get citySearchHint => 'शहर खोजें...';

  @override
  String get noCityFoundMessage => 'कोई शहर नहीं मिला';

  @override
  String get searchLanguageInfo => 'खोज ऐप की भाषा में होती है। शहरों के नाम उसी भाषा में लिखें।';

  @override
  String get useCurrentLocationButton => 'मेरी मौजूदा लोकेशन इस्तेमाल करें';

  @override
  String get prayerTimesLoadFailed => 'नमाज़ के समय लोड नहीं हो सके';

  @override
  String get loadingPrayerTimes => 'नमाज़ के समय लोड हो रहे हैं...';

  @override
  String locationErrorRetry(Object error) {
    return 'लोकेशन त्रुटि: $error';
  }

  @override
  String get invalidTimeInfo => 'समय की जानकारी सही नहीं है';

  @override
  String get resetCounter => 'रीसेट';

  @override
  String get continueCounting => 'जारी रखें';

  @override
  String get tapToIncrement => 'गिनती बढ़ाने के लिए छुएँ';

  @override
  String get prayerNotificationTitle => '🕌 नमाज़ का समय';

  @override
  String prayerNotificationBody(Object prayer) {
    return '$prayer का समय हो गया है। नमाज़ का वक़्त है!';
  }

  @override
  String get reminderNotificationTitle => '⏰ नमाज़ रिमाइंडर';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer में $minutes मिनट';
  }

  @override
  String get tomorrow => 'कल';

  @override
  String get tomorrowFajr => 'कल की फ़ज्र';

  @override
  String get subhanallahMeaning => 'अल्लाह हर कमी से पाक है।';

  @override
  String get alhamdulillahMeaning => 'सारी तारीफ़ अल्लाह के लिए है।';

  @override
  String get allahuAkbarMeaning => 'अल्लाह सबसे बड़ा है।';

  @override
  String get laIlaheIllallahMeaning => 'अल्लाह के सिवा कोई माबूद नहीं।';

  @override
  String get astagfirullahMeaning => 'मैं अल्लाह से माफ़ी माँगता हूँ।';

  @override
  String get hasbunallahMeaning => 'हमारे लिए अल्लाह काफ़ी है।';

  @override
  String savedLocation(Object location) {
    return 'सेव की गई लोकेशन: $location';
  }

  @override
  String get detectingLocation => 'लोकेशन पता की जा रही है...';

  @override
  String locationPermissionActive(Object location) {
    return 'लोकेशन अनुमति चालू: $location';
  }

  @override
  String get locationPermissionLimited => 'लोकेशन अनुमति बंद है। सूचनाएँ सीमित हो सकती हैं।';

  @override
  String locationUpdated(Object location) {
    return 'लोकेशन अपडेट हुई: $location';
  }

  @override
  String citySelected(Object location) {
    return 'चुना गया शहर: $location';
  }

  @override
  String get locationPermissionGranted => 'लोकेशन अनुमति चालू';

  @override
  String get locationPermissionPending => 'लोकेशन अनुमति का इंतज़ार';

  @override
  String get notificationsReady => 'सूचनाएँ तैयार हैं';

  @override
  String get notificationsPending => 'सूचना अनुमति का इंतज़ार';

  @override
  String get quickActionToday => 'आज';

  @override
  String get quickActionWeekly => 'साप्ताहिक दृश्य';

  @override
  String get quickActionNotifications => 'सूचनाएँ';

  @override
  String get locationInfoMissing => 'लोकेशन की जानकारी नहीं मिली।';

  @override
  String get cityInfoMissing => 'शहर की जानकारी नहीं मिली।';

  @override
  String get selectLocationOrCity => 'कृपया पहले लोकेशन या शहर चुनें।';

  @override
  String get weeklyTimesUnavailable => 'साप्ताहिक समय नहीं मिल सके।';

  @override
  String get dataUnavailable => 'डेटा उपलब्ध नहीं';

  @override
  String get weeklyViewTitle => 'साप्ताहिक दृश्य';

  @override
  String get methodDiyanetName => 'धार्मिक मामलों का प्रेसीडेंसी (दियानत)';

  @override
  String get methodDiyanetDescription => 'तुर्किये का आधिकारिक तरीका';

  @override
  String get methodMwlName => 'मुस्लिम वर्ल्ड लीग';

  @override
  String get methodMwlDescription => 'सामान्य अंतरराष्ट्रीय तरीका';

  @override
  String get methodEgyptianName => 'मिस्र जनरल अथॉरिटी';

  @override
  String get methodEgyptianDescription => 'मिस्र का तरीका';

  @override
  String get methodKarachiName => 'कराची';

  @override
  String get methodKarachiDescription => 'पाकिस्तान का तरीका';

  @override
  String get methodUmmAlQuraName => 'उम्म अल-क़ुरा';

  @override
  String get methodUmmAlQuraDescription => 'सऊदी अरब';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'उत्तरी अमेरिका और ब्रिटेन में आम';

  @override
  String get methodTehranName => 'भूभौतिकी संस्थान, तेहरान';

  @override
  String get methodTehranDescription => 'ईरान का तरीका';

  @override
  String get methodFranceName => 'इस्लामी संगठनों का संघ';

  @override
  String get methodFranceDescription => 'फ़्रांस का तरीका';

  @override
  String get refresh => 'रीफ़्रेश करें';

  @override
  String get weeklyDataMissing => 'साप्ताहिक डेटा नहीं मिला।';

  @override
  String get noDataForDay => 'चुने गए दिन का कोई डेटा नहीं है।';

  @override
  String get calendarTitle => 'कैलेंडर';

  @override
  String get monthlyLabel => 'मासिक';

  @override
  String get weeklyLabel => 'साप्ताहिक';

  @override
  String get selectedDayTimes => 'चुने गए दिन के समय';

  @override
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String get notificationInfoLine1 => 'चालू करने पर नमाज़ रिमाइंडर समय पर आते हैं।';

  @override
  String get notificationInfoLine2 => 'डिवाइस सेटिंग से सूचना अनुमतियाँ संभालें और अज़ान की आवाज़ चालू करें।';

  @override
  String get notificationStatus => 'सूचना की स्थिति';

  @override
  String get notificationPermission => 'सूचना अनुमति';

  @override
  String get permissionGranted => 'अनुमति मिली';

  @override
  String get permissionDenied => 'अनुमति नहीं मिली';

  @override
  String get exactAlarmPermission => 'सटीक अलार्म अनुमति';

  @override
  String get schedulingActive => 'शेड्यूलिंग चालू';

  @override
  String get exactAlarmDisabled => 'सटीक अलार्म बंद';

  @override
  String get soundNotification => 'आवाज़ वाली सूचना';

  @override
  String get soundOn => 'अज़ान की आवाज़ चालू';

  @override
  String get soundOff => 'आवाज़ बंद';

  @override
  String get adControl => 'विज्ञापन नियंत्रण';

  @override
  String get sdkInitialized => 'SDK शुरू हुआ';

  @override
  String get statusReady => 'तैयार';

  @override
  String get statusWaiting => 'शुरू होने का इंतज़ार';

  @override
  String get bannerAd => 'बैनर';

  @override
  String get loaded => 'लोड हुआ';

  @override
  String get notLoaded => 'लोड नहीं हुआ';

  @override
  String get interstitialAd => 'इंटरस्टीशियल';

  @override
  String get showing => 'दिखाया जा रहा है';

  @override
  String get notReady => 'तैयार नहीं';

  @override
  String get locationStatusOn => 'लोकेशन चालू';

  @override
  String get locationStatusOff => 'लोकेशन बंद';

  @override
  String get internetStatusOn => 'इंटरनेट चालू';

  @override
  String get internetStatusOff => 'इंटरनेट नहीं';

  @override
  String get prayerNotificationsTitle => 'नमाज़ सूचनाएँ';

  @override
  String get prayerNotificationsSubtitle => 'हर नमाज़ की सूचना का समय और स्थिति संभालें।';

  @override
  String get notificationEnabled => 'सूचना चालू';

  @override
  String get notificationDisabled => 'सूचना बंद';

  @override
  String get notificationOptionsTitle => 'सूचना विकल्प';

  @override
  String get notificationOptionsSubtitle => 'शांत समय और पहले से अलर्ट';

  @override
  String get quietHoursLabel => 'शांत समय';

  @override
  String quietHoursShort(int hours) {
    return '$hours घं';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours घंटे';
  }

  @override
  String get preAlert => 'पहले से अलर्ट';

  @override
  String get preAlertOff => 'बंद';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String get systemTheme => 'सिस्टम थीम';

  @override
  String get systemThemeSubtitle => 'डिवाइस सेटिंग के अनुसार';

  @override
  String get lightTheme => 'लाइट थीम';

  @override
  String get lightThemeSubtitle => 'दिन का रूप';

  @override
  String get darkTheme => 'डार्क थीम';

  @override
  String get darkThemeSubtitle => 'रात का रूप';

  @override
  String get compassNotAvailable => 'इस डिवाइस में कंपास सेंसर नहीं है।';

  @override
  String get compassCalibrationHint => 'चुंबकीय रुकावट मिली। धातु और इलेक्ट्रॉनिक चीज़ों से दूर जाएँ, फिर कैलिब्रेट करने के लिए फ़ोन को 8 के आकार में घुमाएँ।';

  @override
  String get methodIsnaName => 'इस्लामिक सोसाइटी ऑफ़ नॉर्थ अमेरिका (ISNA)';

  @override
  String get methodIsnaDescription => 'अमेरिका और कनाडा';

  @override
  String get adPrivacyOptions => 'विज्ञापन गोपनीयता विकल्प';

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get adFreeTitle => 'बिना विज्ञापन';

  @override
  String get adFreeIntro => 'ऐप पूरी तरह मुफ़्त है। आप विज्ञापन देखकर हमारा साथ दे सकते हैं या उन्हें हमेशा के लिए हटा सकते हैं।';

  @override
  String get watchAdsTitle => '4 विज्ञापन देखें, 12 घंटे बिना विज्ञापन';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 विज्ञापन देखे गए';
  }

  @override
  String get watchAdButton => 'विज्ञापन देखें';

  @override
  String get adNotReady => 'विज्ञापन अभी तैयार नहीं है, थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'बिना विज्ञापन: $hours घं $minutes मि बाकी';
  }

  @override
  String get lifetimeTitle => 'हमेशा के लिए बिना विज्ञापन';

  @override
  String get lifetimeDescription => 'एक बार भुगतान। एक ही Google खाते वाले आपके सभी डिवाइस पर काम करता है।';

  @override
  String get buyButton => 'ख़रीदें';

  @override
  String get lifetimeActive => 'आपका लाइफ़टाइम लाइसेंस चालू है। आपके सहयोग के लिए शुक्रिया!';

  @override
  String get qiblaTab => 'क़िबला';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredBody => 'नया वर्शन उपलब्ध है। ऐप इस्तेमाल करते रहने के लिए कृपया अपडेट करें।';

  @override
  String get updateNow => 'अपडेट करें';

  @override
  String get prayerSound => 'नमाज़ के समय की ध्वनि';

  @override
  String get reminderSound => 'रिमाइंडर की ध्वनि';

  @override
  String get appDefaultSound => 'ऐप की डिफ़ॉल्ट ध्वनि';

  @override
  String get soundPickFailed => 'इस ध्वनि का उपयोग नहीं हो सका। कृपया दूसरी चुनें।';

  @override
  String get prayerTimesAsList => 'नमाज़ के समय सूची में दिखाएँ';

  @override
  String get prayerTimesAsListSubtitle => 'होम स्क्रीन पर मेहराबों की जगह बड़ी पंक्तियाँ';
}
