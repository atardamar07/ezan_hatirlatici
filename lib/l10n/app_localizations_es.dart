// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Horarios de Oración';

  @override
  String get selectCity => 'Seleccionar ciudad';

  @override
  String get searchCity => 'Buscar ciudad...';

  @override
  String get useCurrentLocation => 'Usar mi ubicación actual';

  @override
  String get popularCities => 'Ciudades populares';

  @override
  String get noCityFound => 'No se encontró ninguna ciudad';

  @override
  String get cityNotFound => 'Ciudad no encontrada';

  @override
  String get locationError => 'No se pudo obtener la ubicación. Revisa los permisos de ubicación.';

  @override
  String locationErrorDetails(Object error) {
    return 'Error al obtener la ubicación: $error';
  }

  @override
  String get prayerTimesLoadError => 'No se pudieron cargar los horarios de oración. Revisa los ajustes de ubicación.';

  @override
  String error(Object error) {
    return 'Error: $error';
  }

  @override
  String get genericError => 'Error:';

  @override
  String get locationPermissionError => 'Permiso de ubicación denegado. Activa los servicios de ubicación.';

  @override
  String get currentLocation => 'Ubicación actual';

  @override
  String nextPrayer(Object prayer) {
    return 'Próxima oración: $prayer';
  }

  @override
  String get nextPrayerSimple => 'Próxima oración';

  @override
  String get menu => 'Menú';

  @override
  String get home => 'Inicio';

  @override
  String get more => 'Más';

  @override
  String get qiblaCompass => 'Brújula de la Qibla';

  @override
  String get dhikrCounter => 'Contador de dhikr';

  @override
  String get donate => 'Apoyar';

  @override
  String get retry => 'Reintentar';

  @override
  String get settings => 'Ajustes';

  @override
  String get calculationMethod => 'Método de cálculo';

  @override
  String get cancel => 'Cancelar';

  @override
  String get selectLocation => 'Seleccionar ubicación';

  @override
  String get fajr => 'Fajr';

  @override
  String get sunrise => 'Amanecer';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get sabah => 'Mañana';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return 'Quedan $hours h $minutes min';
  }

  @override
  String minutesLeft(Object minutes) {
    return 'Quedan $minutes min';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ Quedan $minutes min $seconds s';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ Quedan $seconds s';
  }

  @override
  String get timeEntered => '🕌 Ha llegado la hora';

  @override
  String get invalidTime => 'Información de hora no válida';

  @override
  String get qiblaDirection => 'Dirección de la Qibla';

  @override
  String get qiblaFound => 'Estás mirando hacia la Qibla';

  @override
  String get turnRight => 'Gira a la derecha';

  @override
  String get turnLeft => 'Gira a la izquierda';

  @override
  String distanceToKaaba(Object distance) {
    return 'Distancia a la Kaaba: $distance km';
  }

  @override
  String get youAreFacingQibla => 'Ahora estás mirando hacia la Qibla';

  @override
  String get dhikrSettings => 'Ajustes de dhikr';

  @override
  String get selectDhikr => 'Elegir dhikr';

  @override
  String get targetCount => 'Meta';

  @override
  String get vibration => 'Vibración';

  @override
  String get sound => 'Sonido';

  @override
  String get save => 'Guardar';

  @override
  String get congratulations => '¡Enhorabuena!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return '¡Has completado $dhikr $count veces!';
  }

  @override
  String get restart => 'Reiniciar';

  @override
  String get continueText => 'Continuar';

  @override
  String get reset => 'Restablecer';

  @override
  String get count => 'Cuenta';

  @override
  String get tapToCount => 'Toca la pantalla para aumentar tu cuenta de dhikr';

  @override
  String get donationsForWeb => 'Las opciones de apoyo están en la app móvil';

  @override
  String get donateInfo => 'Puedes dejar una propina opcional desde la app en tu dispositivo Android o iOS.';

  @override
  String get donationTitle => 'Apoyo / Propina';

  @override
  String get thankYou => '¡Gracias!';

  @override
  String get donationSuccess => '¡Gracias por tu apoyo!';

  @override
  String get noAds => 'Ya no verás anuncios en la app.';

  @override
  String donationFailed(Object error) {
    return 'El pago de apoyo falló: $error';
  }

  @override
  String get errorTitle => 'Error';

  @override
  String get hasDonatedThanks => '¡Gracias por tu apoyo!';

  @override
  String get supportApp => '¿Quieres dejar una propina para la app?';

  @override
  String get adFreeExperience => 'Disfruta de la app sin anuncios';

  @override
  String get supportOptionalText => 'Las propinas son totalmente opcionales y no son necesarias para usar la app.';

  @override
  String get donationInfoText => 'Las propinas se procesan con Google Play Billing y se usan para los costes de desarrollo.';

  @override
  String get coffeeDonation => '☕ Propina pequeña';

  @override
  String get coffeeDescription => 'Un pequeño apoyo único';

  @override
  String get mealDonation => '🍽️ Apoyo estándar';

  @override
  String get mealDescription => 'Un apoyo único para seguir mejorando';

  @override
  String get generousDonation => '💎 Gran apoyo';

  @override
  String get generousDescription => 'Una propina generosa para hacer crecer la app';

  @override
  String get donateButton => 'Enviar apoyo';

  @override
  String get locationNotDetected => 'No se detectó la ubicación. Elige una ciudad manualmente.';

  @override
  String get failedToLoadPrayerTimes => 'No se pudieron cargar los horarios de oración. Revisa los ajustes de ubicación.';

  @override
  String get prayerTimeEntered => 'Ha comenzado la hora de la oración';

  @override
  String get selectCityTitle => 'Seleccionar ciudad';

  @override
  String get popularCitiesTitle => 'Ciudades populares';

  @override
  String get citySearchHint => 'Buscar ciudad...';

  @override
  String get noCityFoundMessage => 'No se encontró ninguna ciudad';

  @override
  String get searchLanguageInfo => 'La búsqueda usa el idioma de la app. Escribe los nombres de las ciudades en ese idioma.';

  @override
  String get useCurrentLocationButton => 'Usar mi ubicación actual';

  @override
  String get prayerTimesLoadFailed => 'No se pudieron cargar los horarios de oración';

  @override
  String get loadingPrayerTimes => 'Cargando horarios de oración...';

  @override
  String locationErrorRetry(Object error) {
    return 'Error de ubicación: $error';
  }

  @override
  String get invalidTimeInfo => 'Información de hora no válida';

  @override
  String get resetCounter => 'Restablecer';

  @override
  String get continueCounting => 'Continuar';

  @override
  String get tapToIncrement => 'Toca para aumentar la cuenta';

  @override
  String get prayerNotificationTitle => '🕌 Hora de la oración';

  @override
  String prayerNotificationBody(Object prayer) {
    return 'Ha llegado la hora de $prayer. ¡Es momento de rezar!';
  }

  @override
  String get reminderNotificationTitle => '⏰ Recordatorio de oración';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer en $minutes minutos';
  }

  @override
  String get tomorrow => 'Mañana';

  @override
  String get tomorrowFajr => 'Fajr de mañana';

  @override
  String get subhanallahMeaning => 'Allah está libre de toda imperfección.';

  @override
  String get alhamdulillahMeaning => 'Alabado sea Allah.';

  @override
  String get allahuAkbarMeaning => 'Allah es el más grande.';

  @override
  String get laIlaheIllallahMeaning => 'No hay más dios que Allah.';

  @override
  String get astagfirullahMeaning => 'Pido perdón a Allah.';

  @override
  String get hasbunallahMeaning => 'Allah nos basta.';

  @override
  String savedLocation(Object location) {
    return 'Ubicación guardada: $location';
  }

  @override
  String get detectingLocation => 'Detectando ubicación...';

  @override
  String locationPermissionActive(Object location) {
    return 'Permiso de ubicación activo: $location';
  }

  @override
  String get locationPermissionLimited => 'El permiso de ubicación está desactivado. Las notificaciones pueden ser limitadas.';

  @override
  String locationUpdated(Object location) {
    return 'Ubicación actualizada: $location';
  }

  @override
  String citySelected(Object location) {
    return 'Ciudad seleccionada: $location';
  }

  @override
  String get locationPermissionGranted => 'Permiso de ubicación activo';

  @override
  String get locationPermissionPending => 'Esperando el permiso de ubicación';

  @override
  String get notificationsReady => 'Notificaciones listas';

  @override
  String get notificationsPending => 'Esperando el permiso de notificaciones';

  @override
  String get quickActionToday => 'Hoy';

  @override
  String get quickActionWeekly => 'Vista semanal';

  @override
  String get quickActionNotifications => 'Notificaciones';

  @override
  String get locationInfoMissing => 'No se encontró información de ubicación.';

  @override
  String get cityInfoMissing => 'No se encontró información de la ciudad.';

  @override
  String get selectLocationOrCity => 'Primero elige una ubicación o ciudad.';

  @override
  String get weeklyTimesUnavailable => 'No se pudieron obtener los horarios semanales.';

  @override
  String get dataUnavailable => 'Datos no disponibles';

  @override
  String get weeklyViewTitle => 'Vista semanal';

  @override
  String get methodDiyanetName => 'Presidencia de Asuntos Religiosos (Diyanet)';

  @override
  String get methodDiyanetDescription => 'Método oficial de Turquía';

  @override
  String get methodMwlName => 'Liga Mundial Musulmana';

  @override
  String get methodMwlDescription => 'Método internacional general';

  @override
  String get methodEgyptianName => 'Autoridad General Egipcia';

  @override
  String get methodEgyptianDescription => 'Método de Egipto';

  @override
  String get methodKarachiName => 'Karachi';

  @override
  String get methodKarachiDescription => 'Método de Pakistán';

  @override
  String get methodUmmAlQuraName => 'Umm al-Qura';

  @override
  String get methodUmmAlQuraDescription => 'Arabia Saudí';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'Habitual en Norteamérica y Reino Unido';

  @override
  String get methodTehranName => 'Instituto de Geofísica de Teherán';

  @override
  String get methodTehranDescription => 'Método de Irán';

  @override
  String get methodFranceName => 'Unión de Organizaciones Islámicas';

  @override
  String get methodFranceDescription => 'Método de Francia';

  @override
  String get refresh => 'Actualizar';

  @override
  String get weeklyDataMissing => 'No se encontraron datos semanales.';

  @override
  String get noDataForDay => 'No hay datos para el día seleccionado.';

  @override
  String get calendarTitle => 'Calendario';

  @override
  String get monthlyLabel => 'Mensual';

  @override
  String get weeklyLabel => 'Semanal';

  @override
  String get selectedDayTimes => 'Horarios del día seleccionado';

  @override
  String get notificationsTitle => 'Notificaciones';

  @override
  String get notificationInfoLine1 => 'Los recordatorios de oración llegan a tiempo cuando los activas.';

  @override
  String get notificationInfoLine2 => 'Gestiona los permisos de notificación en los ajustes del dispositivo y activa el sonido del adhan.';

  @override
  String get notificationStatus => 'Estado de las notificaciones';

  @override
  String get notificationPermission => 'Permiso de notificaciones';

  @override
  String get permissionGranted => 'Permiso concedido';

  @override
  String get permissionDenied => 'Permiso denegado';

  @override
  String get exactAlarmPermission => 'Permiso de alarma exacta';

  @override
  String get schedulingActive => 'Programación activa';

  @override
  String get exactAlarmDisabled => 'Alarma exacta desactivada';

  @override
  String get soundNotification => 'Notificación con sonido';

  @override
  String get soundOn => 'Sonido del adhan activado';

  @override
  String get soundOff => 'Sonido desactivado';

  @override
  String get adControl => 'Control de anuncios';

  @override
  String get sdkInitialized => 'SDK iniciado';

  @override
  String get statusReady => 'Listo';

  @override
  String get statusWaiting => 'Inicio pendiente';

  @override
  String get bannerAd => 'Banner';

  @override
  String get loaded => 'Cargado';

  @override
  String get notLoaded => 'No cargado';

  @override
  String get interstitialAd => 'Intersticial';

  @override
  String get showing => 'Mostrándose';

  @override
  String get notReady => 'No está listo';

  @override
  String get locationStatusOn => 'Ubicación activada';

  @override
  String get locationStatusOff => 'Ubicación desactivada';

  @override
  String get internetStatusOn => 'Internet activo';

  @override
  String get internetStatusOff => 'Sin internet';

  @override
  String get prayerNotificationsTitle => 'Notificaciones de oración';

  @override
  String get prayerNotificationsSubtitle => 'Gestiona la hora y el estado de la notificación de cada oración.';

  @override
  String get notificationEnabled => 'Notificación activada';

  @override
  String get notificationDisabled => 'Notificación desactivada';

  @override
  String get notificationOptionsTitle => 'Opciones de notificación';

  @override
  String get notificationOptionsSubtitle => 'Horas de silencio y avisos previos';

  @override
  String get quietHoursLabel => 'Horas de silencio';

  @override
  String quietHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours horas';
  }

  @override
  String get preAlert => 'Aviso previo';

  @override
  String get preAlertOff => 'Desactivado';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes minutos antes';
  }

  @override
  String get systemTheme => 'Tema del sistema';

  @override
  String get systemThemeSubtitle => 'Sigue los ajustes del dispositivo';

  @override
  String get lightTheme => 'Tema claro';

  @override
  String get lightThemeSubtitle => 'Aspecto diurno';

  @override
  String get darkTheme => 'Tema oscuro';

  @override
  String get darkThemeSubtitle => 'Aspecto nocturno';

  @override
  String get compassNotAvailable => 'Este dispositivo no tiene sensor de brújula.';

  @override
  String get compassCalibrationHint => 'Se detectó interferencia magnética. Aléjate de metales y aparatos electrónicos y mueve el teléfono en forma de 8 para calibrarlo.';

  @override
  String get methodIsnaName => 'Sociedad Islámica de Norteamérica (ISNA)';

  @override
  String get methodIsnaDescription => 'EE. UU. y Canadá';

  @override
  String get adPrivacyOptions => 'Opciones de privacidad de anuncios';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get adFreeTitle => 'Sin anuncios';

  @override
  String get adFreeIntro => 'La app es totalmente gratuita. Puedes apoyarnos viendo anuncios o quitarlos para siempre.';

  @override
  String get watchAdsTitle => 'Mira 4 anuncios y disfruta 12 horas sin anuncios';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 anuncios vistos';
  }

  @override
  String get watchAdButton => 'Ver anuncio';

  @override
  String get adNotReady => 'El anuncio aún no está listo, inténtalo de nuevo en un momento.';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'Sin anuncios: quedan $hours h $minutes min';
  }

  @override
  String get lifetimeTitle => 'Sin anuncios para siempre';

  @override
  String get lifetimeDescription => 'Pago único. Funciona en todos tus dispositivos con la misma cuenta de Google.';

  @override
  String get buyButton => 'Comprar';

  @override
  String get lifetimeActive => 'Tu licencia de por vida está activa. ¡Gracias por tu apoyo!';

  @override
  String get qiblaTab => 'Qibla';

  @override
  String get updateRequiredTitle => 'Actualización necesaria';

  @override
  String get updateRequiredBody => 'Hay una nueva versión disponible. Actualiza para seguir usando la app.';

  @override
  String get updateNow => 'Actualizar';

  @override
  String get prayerSound => 'Sonido de la hora de oración';

  @override
  String get reminderSound => 'Sonido del recordatorio';

  @override
  String get appDefaultSound => 'Sonido predeterminado de la app';

  @override
  String get soundPickFailed => 'No se pudo usar este sonido. Elige otro.';

  @override
  String get prayerTimesAsList => 'Mostrar los horarios como lista';

  @override
  String get prayerTimesAsListSubtitle => 'Filas grandes en lugar de arcos en la pantalla de inicio';
}
