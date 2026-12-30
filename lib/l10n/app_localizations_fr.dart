// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Heures de Prière';

  @override
  String get selectCity => 'Choisir une ville';

  @override
  String get searchCity => 'Rechercher une ville...';

  @override
  String get useCurrentLocation => 'Utiliser ma position actuelle';

  @override
  String get popularCities => 'Villes populaires';

  @override
  String get noCityFound => 'Aucune ville trouvée';

  @override
  String get cityNotFound => 'Ville introuvable';

  @override
  String get locationError => 'Impossible d\'obtenir la position. Vérifiez les autorisations de localisation.';

  @override
  String locationErrorDetails(Object error) {
    return 'Erreur de localisation : $error';
  }

  @override
  String get prayerTimesLoadError => 'Impossible de charger les heures de prière. Vérifiez les paramètres de localisation.';

  @override
  String error(Object error) {
    return 'Erreur : $error';
  }

  @override
  String get genericError => 'Erreur :';

  @override
  String get locationPermissionError => 'Autorisation de localisation refusée. Activez les services de localisation.';

  @override
  String get currentLocation => 'Position actuelle';

  @override
  String nextPrayer(Object prayer) {
    return 'Prochaine prière : $prayer';
  }

  @override
  String get nextPrayerSimple => 'Prochaine prière';

  @override
  String get menu => 'Menu';

  @override
  String get home => 'Accueil';

  @override
  String get more => 'Plus';

  @override
  String get qiblaCompass => 'Boussole de la Qibla';

  @override
  String get dhikrCounter => 'Compteur de dhikr';

  @override
  String get donate => 'Soutenir';

  @override
  String get retry => 'Réessayer';

  @override
  String get settings => 'Paramètres';

  @override
  String get calculationMethod => 'Méthode de calcul';

  @override
  String get cancel => 'Annuler';

  @override
  String get selectLocation => 'Choisir un lieu';

  @override
  String get fajr => 'Fajr';

  @override
  String get sunrise => 'Lever du soleil';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get sabah => 'Matin';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return 'Encore $hours h $minutes min';
  }

  @override
  String minutesLeft(Object minutes) {
    return 'Encore $minutes min';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ Encore $minutes min $seconds s';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ Encore $seconds s';
  }

  @override
  String get timeEntered => '🕌 L\'heure est arrivée';

  @override
  String get invalidTime => 'Information horaire invalide';

  @override
  String get qiblaDirection => 'Direction de la Qibla';

  @override
  String get qiblaFound => 'Vous faites face à la Qibla';

  @override
  String get turnRight => 'Tournez à droite';

  @override
  String get turnLeft => 'Tournez à gauche';

  @override
  String distanceToKaaba(Object distance) {
    return 'Distance jusqu\'à la Kaaba : $distance km';
  }

  @override
  String get youAreFacingQibla => 'Vous faites actuellement face à la Qibla';

  @override
  String get dhikrSettings => 'Paramètres du dhikr';

  @override
  String get selectDhikr => 'Choisir un dhikr';

  @override
  String get targetCount => 'Objectif';

  @override
  String get vibration => 'Vibration';

  @override
  String get sound => 'Son';

  @override
  String get save => 'Enregistrer';

  @override
  String get congratulations => 'Félicitations !';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'Vous avez terminé $dhikr $count fois !';
  }

  @override
  String get restart => 'Recommencer';

  @override
  String get continueText => 'Continuer';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get count => 'Compte';

  @override
  String get tapToCount => 'Touchez l\'écran pour augmenter votre compte de dhikr';

  @override
  String get donationsForWeb => 'Les options de soutien sont dans l\'application mobile';

  @override
  String get donateInfo => 'Vous pouvez laisser un pourboire facultatif depuis l\'application sur votre appareil Android ou iOS.';

  @override
  String get donationTitle => 'Soutien / Pourboire';

  @override
  String get thankYou => 'Merci !';

  @override
  String get donationSuccess => 'Merci pour votre soutien !';

  @override
  String get noAds => 'Vous ne verrez plus de publicités dans l\'application.';

  @override
  String donationFailed(Object error) {
    return 'Le paiement de soutien a échoué : $error';
  }

  @override
  String get errorTitle => 'Erreur';

  @override
  String get hasDonatedThanks => 'Merci pour votre soutien !';

  @override
  String get supportApp => 'Voulez-vous laisser un pourboire pour l\'application ?';

  @override
  String get adFreeExperience => 'Profitez de l\'application sans publicité';

  @override
  String get supportOptionalText => 'Les pourboires sont entièrement facultatifs et ne sont pas nécessaires pour utiliser l\'application.';

  @override
  String get donationInfoText => 'Les pourboires sont traités via Google Play Billing et servent aux frais de développement.';

  @override
  String get coffeeDonation => '☕ Petit pourboire';

  @override
  String get coffeeDescription => 'Un petit soutien ponctuel';

  @override
  String get mealDonation => '🍽️ Soutien standard';

  @override
  String get mealDescription => 'Un soutien ponctuel pour continuer les améliorations';

  @override
  String get generousDonation => '💎 Grand soutien';

  @override
  String get generousDescription => 'Un pourboire généreux pour faire grandir l\'application';

  @override
  String get donateButton => 'Envoyer le soutien';

  @override
  String get locationNotDetected => 'Position non détectée. Choisissez une ville manuellement.';

  @override
  String get failedToLoadPrayerTimes => 'Impossible de charger les heures de prière. Vérifiez les paramètres de localisation.';

  @override
  String get prayerTimeEntered => 'L\'heure de la prière a commencé';

  @override
  String get selectCityTitle => 'Choisir une ville';

  @override
  String get popularCitiesTitle => 'Villes populaires';

  @override
  String get citySearchHint => 'Rechercher une ville...';

  @override
  String get noCityFoundMessage => 'Aucune ville trouvée';

  @override
  String get searchLanguageInfo => 'La recherche utilise la langue de l\'application. Saisissez les noms de villes dans cette langue.';

  @override
  String get useCurrentLocationButton => 'Utiliser ma position actuelle';

  @override
  String get prayerTimesLoadFailed => 'Impossible de charger les heures de prière';

  @override
  String get loadingPrayerTimes => 'Chargement des heures de prière...';

  @override
  String locationErrorRetry(Object error) {
    return 'Erreur de localisation : $error';
  }

  @override
  String get invalidTimeInfo => 'Information horaire invalide';

  @override
  String get resetCounter => 'Réinitialiser';

  @override
  String get continueCounting => 'Continuer';

  @override
  String get tapToIncrement => 'Touchez pour augmenter le compte';

  @override
  String get prayerNotificationTitle => '🕌 Heure de la prière';

  @override
  String prayerNotificationBody(Object prayer) {
    return 'L\'heure de $prayer est arrivée. C\'est l\'heure de prier !';
  }

  @override
  String get reminderNotificationTitle => '⏰ Rappel de prière';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer dans $minutes minutes';
  }

  @override
  String get tomorrow => 'Demain';

  @override
  String get tomorrowFajr => 'Fajr de demain';

  @override
  String get subhanallahMeaning => 'Allah est exempt de toute imperfection.';

  @override
  String get alhamdulillahMeaning => 'Louange à Allah.';

  @override
  String get allahuAkbarMeaning => 'Allah est le plus Grand.';

  @override
  String get laIlaheIllallahMeaning => 'Il n\'y a de divinité qu\'Allah.';

  @override
  String get astagfirullahMeaning => 'Je demande pardon à Allah.';

  @override
  String get hasbunallahMeaning => 'Allah nous suffit.';

  @override
  String savedLocation(Object location) {
    return 'Lieu enregistré : $location';
  }

  @override
  String get detectingLocation => 'Détection de la position...';

  @override
  String locationPermissionActive(Object location) {
    return 'Autorisation de localisation active : $location';
  }

  @override
  String get locationPermissionLimited => 'L\'autorisation de localisation est désactivée. Les notifications peuvent être limitées.';

  @override
  String locationUpdated(Object location) {
    return 'Position mise à jour : $location';
  }

  @override
  String citySelected(Object location) {
    return 'Ville choisie : $location';
  }

  @override
  String get locationPermissionGranted => 'Autorisation de localisation active';

  @override
  String get locationPermissionPending => 'En attente de l\'autorisation de localisation';

  @override
  String get notificationsReady => 'Notifications prêtes';

  @override
  String get notificationsPending => 'En attente de l\'autorisation des notifications';

  @override
  String get quickActionToday => 'Aujourd\'hui';

  @override
  String get quickActionWeekly => 'Vue hebdomadaire';

  @override
  String get quickActionNotifications => 'Notifications';

  @override
  String get locationInfoMissing => 'Informations de localisation introuvables.';

  @override
  String get cityInfoMissing => 'Informations sur la ville introuvables.';

  @override
  String get selectLocationOrCity => 'Choisissez d\'abord un lieu ou une ville.';

  @override
  String get weeklyTimesUnavailable => 'Impossible de récupérer les heures de la semaine.';

  @override
  String get dataUnavailable => 'Données indisponibles';

  @override
  String get weeklyViewTitle => 'Vue hebdomadaire';

  @override
  String get methodDiyanetName => 'Présidence des Affaires religieuses (Diyanet)';

  @override
  String get methodDiyanetDescription => 'Méthode officielle de la Turquie';

  @override
  String get methodMwlName => 'Ligue islamique mondiale';

  @override
  String get methodMwlDescription => 'Méthode internationale générale';

  @override
  String get methodEgyptianName => 'Autorité générale égyptienne';

  @override
  String get methodEgyptianDescription => 'Méthode égyptienne';

  @override
  String get methodKarachiName => 'Karachi';

  @override
  String get methodKarachiDescription => 'Méthode du Pakistan';

  @override
  String get methodUmmAlQuraName => 'Umm al-Qura';

  @override
  String get methodUmmAlQuraDescription => 'Arabie saoudite';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'Courante en Amérique du Nord et au Royaume-Uni';

  @override
  String get methodTehranName => 'Institut de géophysique de Téhéran';

  @override
  String get methodTehranDescription => 'Méthode iranienne';

  @override
  String get methodFranceName => 'Union des organisations islamiques';

  @override
  String get methodFranceDescription => 'Méthode française';

  @override
  String get refresh => 'Actualiser';

  @override
  String get weeklyDataMissing => 'Données hebdomadaires introuvables.';

  @override
  String get noDataForDay => 'Aucune donnée pour le jour choisi.';

  @override
  String get calendarTitle => 'Calendrier';

  @override
  String get monthlyLabel => 'Mensuel';

  @override
  String get weeklyLabel => 'Hebdomadaire';

  @override
  String get selectedDayTimes => 'Heures du jour choisi';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationInfoLine1 => 'Les rappels de prière arrivent à l\'heure lorsque vous les activez.';

  @override
  String get notificationInfoLine2 => 'Gérez les autorisations de notification dans les paramètres de l\'appareil et activez le son de l\'adhan.';

  @override
  String get notificationStatus => 'État des notifications';

  @override
  String get notificationPermission => 'Autorisation des notifications';

  @override
  String get permissionGranted => 'Autorisation accordée';

  @override
  String get permissionDenied => 'Autorisation refusée';

  @override
  String get exactAlarmPermission => 'Autorisation d\'alarme exacte';

  @override
  String get schedulingActive => 'Planification active';

  @override
  String get exactAlarmDisabled => 'Alarme exacte désactivée';

  @override
  String get soundNotification => 'Notification sonore';

  @override
  String get soundOn => 'Son de l\'adhan activé';

  @override
  String get soundOff => 'Son désactivé';

  @override
  String get adControl => 'Contrôle des publicités';

  @override
  String get sdkInitialized => 'SDK initialisé';

  @override
  String get statusReady => 'Prêt';

  @override
  String get statusWaiting => 'Initialisation en attente';

  @override
  String get bannerAd => 'Bannière';

  @override
  String get loaded => 'Chargée';

  @override
  String get notLoaded => 'Non chargée';

  @override
  String get interstitialAd => 'Interstitiel';

  @override
  String get showing => 'Affichée';

  @override
  String get notReady => 'Pas prête';

  @override
  String get locationStatusOn => 'Localisation activée';

  @override
  String get locationStatusOff => 'Localisation désactivée';

  @override
  String get internetStatusOn => 'Internet actif';

  @override
  String get internetStatusOff => 'Pas d\'internet';

  @override
  String get prayerNotificationsTitle => 'Notifications de prière';

  @override
  String get prayerNotificationsSubtitle => 'Gérez l\'heure et l\'état de la notification de chaque prière.';

  @override
  String get notificationEnabled => 'Notification activée';

  @override
  String get notificationDisabled => 'Notification désactivée';

  @override
  String get notificationOptionsTitle => 'Options de notification';

  @override
  String get notificationOptionsSubtitle => 'Heures silencieuses et alertes anticipées';

  @override
  String get quietHoursLabel => 'Heures silencieuses';

  @override
  String quietHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours heures';
  }

  @override
  String get preAlert => 'Alerte anticipée';

  @override
  String get preAlertOff => 'Désactivée';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes minutes avant';
  }

  @override
  String get systemTheme => 'Thème du système';

  @override
  String get systemThemeSubtitle => 'Suit les paramètres de l\'appareil';

  @override
  String get lightTheme => 'Thème clair';

  @override
  String get lightThemeSubtitle => 'Aspect de jour';

  @override
  String get darkTheme => 'Thème sombre';

  @override
  String get darkThemeSubtitle => 'Aspect de nuit';

  @override
  String get compassNotAvailable => 'Cet appareil n\'a pas de capteur de boussole.';

  @override
  String get compassCalibrationHint => 'Interférence magnétique détectée. Éloignez-vous des objets métalliques et électroniques, puis faites un 8 avec le téléphone pour le calibrer.';

  @override
  String get methodIsnaName => 'Société islamique d\'Amérique du Nord (ISNA)';

  @override
  String get methodIsnaDescription => 'États-Unis et Canada';

  @override
  String get adPrivacyOptions => 'Options de confidentialité des publicités';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get adFreeTitle => 'Sans publicité';

  @override
  String get adFreeIntro => 'L\'application est entièrement gratuite. Vous pouvez nous soutenir en regardant des publicités ou les supprimer définitivement.';

  @override
  String get watchAdsTitle => 'Regardez 4 publicités, profitez de 12 heures sans publicité';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 publicités regardées';
  }

  @override
  String get watchAdButton => 'Regarder la publicité';

  @override
  String get adNotReady => 'La publicité n\'est pas encore prête, réessayez dans un instant.';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'Sans publicité : encore $hours h $minutes min';
  }

  @override
  String get lifetimeTitle => 'Sans publicité à vie';

  @override
  String get lifetimeDescription => 'Paiement unique. Fonctionne sur tous vos appareils avec le même compte Google.';

  @override
  String get buyButton => 'Acheter';

  @override
  String get lifetimeActive => 'Votre licence à vie est active. Merci pour votre soutien !';

  @override
  String get qiblaTab => 'Qibla';

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateRequiredBody => 'Une nouvelle version est disponible. Mettez à jour pour continuer à utiliser l\'application.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get prayerSound => 'Son de l\'heure de prière';

  @override
  String get reminderSound => 'Son du rappel';

  @override
  String get appDefaultSound => 'Son par défaut de l\'application';

  @override
  String get soundPickFailed => 'Ce son n\'a pas pu être utilisé. Choisissez-en un autre.';

  @override
  String get prayerTimesAsList => 'Afficher les horaires en liste';

  @override
  String get prayerTimesAsListSubtitle => 'Grandes lignes au lieu des arcs sur l\'écran d\'accueil';
}
