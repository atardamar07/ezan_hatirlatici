// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Horários de Oração';

  @override
  String get selectCity => 'Selecionar cidade';

  @override
  String get searchCity => 'Pesquisar cidade...';

  @override
  String get useCurrentLocation => 'Usar minha localização atual';

  @override
  String get popularCities => 'Cidades populares';

  @override
  String get noCityFound => 'Nenhuma cidade encontrada';

  @override
  String get cityNotFound => 'Cidade não encontrada';

  @override
  String get locationError => 'Não foi possível obter a localização. Verifique as permissões de localização.';

  @override
  String locationErrorDetails(Object error) {
    return 'Erro ao obter a localização: $error';
  }

  @override
  String get prayerTimesLoadError => 'Não foi possível carregar os horários de oração. Verifique as configurações de localização.';

  @override
  String error(Object error) {
    return 'Erro: $error';
  }

  @override
  String get genericError => 'Erro:';

  @override
  String get locationPermissionError => 'Permissão de localização negada. Ative os serviços de localização.';

  @override
  String get currentLocation => 'Localização atual';

  @override
  String nextPrayer(Object prayer) {
    return 'Próxima oração: $prayer';
  }

  @override
  String get nextPrayerSimple => 'Próxima oração';

  @override
  String get menu => 'Menu';

  @override
  String get home => 'Início';

  @override
  String get more => 'Mais';

  @override
  String get qiblaCompass => 'Bússola da Qibla';

  @override
  String get dhikrCounter => 'Contador de dhikr';

  @override
  String get donate => 'Apoiar';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get settings => 'Configurações';

  @override
  String get calculationMethod => 'Método de cálculo';

  @override
  String get cancel => 'Cancelar';

  @override
  String get selectLocation => 'Selecionar localização';

  @override
  String get fajr => 'Fajr';

  @override
  String get sunrise => 'Nascer do sol';

  @override
  String get dhuhr => 'Dhuhr';

  @override
  String get asr => 'Asr';

  @override
  String get sabah => 'Manhã';

  @override
  String get maghrib => 'Maghrib';

  @override
  String get isha => 'Isha';

  @override
  String timeRemainingHours(Object hours, Object minutes) {
    return 'Faltam $hours h $minutes min';
  }

  @override
  String minutesLeft(Object minutes) {
    return 'Faltam $minutes min';
  }

  @override
  String timeRemainingMinutes(Object minutes, Object seconds) {
    return '⏳ Faltam $minutes min $seconds s';
  }

  @override
  String timeRemainingSeconds(Object seconds) {
    return '⏳ Faltam $seconds s';
  }

  @override
  String get timeEntered => '🕌 Chegou a hora';

  @override
  String get invalidTime => 'Informação de horário inválida';

  @override
  String get qiblaDirection => 'Direção da Qibla';

  @override
  String get qiblaFound => 'Você está de frente para a Qibla';

  @override
  String get turnRight => 'Vire à direita';

  @override
  String get turnLeft => 'Vire à esquerda';

  @override
  String distanceToKaaba(Object distance) {
    return 'Distância até a Kaaba: $distance km';
  }

  @override
  String get youAreFacingQibla => 'Agora você está de frente para a Qibla';

  @override
  String get dhikrSettings => 'Configurações de dhikr';

  @override
  String get selectDhikr => 'Escolher dhikr';

  @override
  String get targetCount => 'Meta';

  @override
  String get vibration => 'Vibração';

  @override
  String get sound => 'Som';

  @override
  String get save => 'Salvar';

  @override
  String get congratulations => 'Parabéns!';

  @override
  String completedDhikr(Object count, Object dhikr) {
    return 'Você completou $dhikr $count vezes!';
  }

  @override
  String get restart => 'Recomeçar';

  @override
  String get continueText => 'Continuar';

  @override
  String get reset => 'Zerar';

  @override
  String get count => 'Contagem';

  @override
  String get tapToCount => 'Toque na tela para aumentar sua contagem de dhikr';

  @override
  String get donationsForWeb => 'As opções de apoio estão no app para celular';

  @override
  String get donateInfo => 'Você pode deixar uma gorjeta opcional pelo app no seu dispositivo Android ou iOS.';

  @override
  String get donationTitle => 'Apoio / Gorjeta';

  @override
  String get thankYou => 'Obrigado!';

  @override
  String get donationSuccess => 'Obrigado pelo seu apoio!';

  @override
  String get noAds => 'Você não verá mais anúncios no app.';

  @override
  String donationFailed(Object error) {
    return 'O pagamento de apoio falhou: $error';
  }

  @override
  String get errorTitle => 'Erro';

  @override
  String get hasDonatedThanks => 'Obrigado pelo seu apoio!';

  @override
  String get supportApp => 'Quer deixar uma gorjeta para o app?';

  @override
  String get adFreeExperience => 'Aproveite o app sem anúncios';

  @override
  String get supportOptionalText => 'As gorjetas são totalmente opcionais e não são necessárias para usar o app.';

  @override
  String get donationInfoText => 'As gorjetas são processadas pelo Google Play Billing e usadas nos custos de desenvolvimento.';

  @override
  String get coffeeDonation => '☕ Gorjeta pequena';

  @override
  String get coffeeDescription => 'Um pequeno apoio único';

  @override
  String get mealDonation => '🍽️ Apoio padrão';

  @override
  String get mealDescription => 'Um apoio único para manter as melhorias';

  @override
  String get generousDonation => '💎 Grande apoio';

  @override
  String get generousDescription => 'Uma gorjeta generosa para ajudar o app a crescer';

  @override
  String get donateButton => 'Enviar apoio';

  @override
  String get locationNotDetected => 'Localização não detectada. Selecione uma cidade manualmente.';

  @override
  String get failedToLoadPrayerTimes => 'Não foi possível carregar os horários de oração. Verifique as configurações de localização.';

  @override
  String get prayerTimeEntered => 'Começou a hora da oração';

  @override
  String get selectCityTitle => 'Selecionar cidade';

  @override
  String get popularCitiesTitle => 'Cidades populares';

  @override
  String get citySearchHint => 'Pesquisar cidade...';

  @override
  String get noCityFoundMessage => 'Nenhuma cidade encontrada';

  @override
  String get searchLanguageInfo => 'A pesquisa usa o idioma do app. Digite os nomes das cidades nesse idioma.';

  @override
  String get useCurrentLocationButton => 'Usar minha localização atual';

  @override
  String get prayerTimesLoadFailed => 'Não foi possível carregar os horários de oração';

  @override
  String get loadingPrayerTimes => 'Carregando horários de oração...';

  @override
  String locationErrorRetry(Object error) {
    return 'Erro de localização: $error';
  }

  @override
  String get invalidTimeInfo => 'Informação de horário inválida';

  @override
  String get resetCounter => 'Zerar';

  @override
  String get continueCounting => 'Continuar';

  @override
  String get tapToIncrement => 'Toque para aumentar a contagem';

  @override
  String get prayerNotificationTitle => '🕌 Hora da oração';

  @override
  String prayerNotificationBody(Object prayer) {
    return 'Chegou a hora de $prayer. Hora de rezar!';
  }

  @override
  String get reminderNotificationTitle => '⏰ Lembrete de oração';

  @override
  String reminderNotificationBody(Object minutes, Object prayer) {
    return '$prayer em $minutes minutos';
  }

  @override
  String get tomorrow => 'Amanhã';

  @override
  String get tomorrowFajr => 'Fajr de amanhã';

  @override
  String get subhanallahMeaning => 'Allah está livre de toda imperfeição.';

  @override
  String get alhamdulillahMeaning => 'Louvado seja Allah.';

  @override
  String get allahuAkbarMeaning => 'Allah é o Maior.';

  @override
  String get laIlaheIllallahMeaning => 'Não há divindade além de Allah.';

  @override
  String get astagfirullahMeaning => 'Peço perdão a Allah.';

  @override
  String get hasbunallahMeaning => 'Allah nos basta.';

  @override
  String savedLocation(Object location) {
    return 'Localização salva: $location';
  }

  @override
  String get detectingLocation => 'Detectando localização...';

  @override
  String locationPermissionActive(Object location) {
    return 'Permissão de localização ativa: $location';
  }

  @override
  String get locationPermissionLimited => 'A permissão de localização está desativada. As notificações podem ser limitadas.';

  @override
  String locationUpdated(Object location) {
    return 'Localização atualizada: $location';
  }

  @override
  String citySelected(Object location) {
    return 'Cidade selecionada: $location';
  }

  @override
  String get locationPermissionGranted => 'Permissão de localização ativa';

  @override
  String get locationPermissionPending => 'Aguardando permissão de localização';

  @override
  String get notificationsReady => 'Notificações prontas';

  @override
  String get notificationsPending => 'Aguardando permissão de notificações';

  @override
  String get quickActionToday => 'Hoje';

  @override
  String get quickActionWeekly => 'Visão semanal';

  @override
  String get quickActionNotifications => 'Notificações';

  @override
  String get locationInfoMissing => 'Informação de localização não encontrada.';

  @override
  String get cityInfoMissing => 'Informação da cidade não encontrada.';

  @override
  String get selectLocationOrCity => 'Selecione primeiro uma localização ou cidade.';

  @override
  String get weeklyTimesUnavailable => 'Não foi possível obter os horários semanais.';

  @override
  String get dataUnavailable => 'Dados indisponíveis';

  @override
  String get weeklyViewTitle => 'Visão semanal';

  @override
  String get methodDiyanetName => 'Presidência de Assuntos Religiosos (Diyanet)';

  @override
  String get methodDiyanetDescription => 'Método oficial da Turquia';

  @override
  String get methodMwlName => 'Liga Mundial Muçulmana';

  @override
  String get methodMwlDescription => 'Método internacional geral';

  @override
  String get methodEgyptianName => 'Autoridade Geral Egípcia';

  @override
  String get methodEgyptianDescription => 'Método do Egito';

  @override
  String get methodKarachiName => 'Karachi';

  @override
  String get methodKarachiDescription => 'Método do Paquistão';

  @override
  String get methodUmmAlQuraName => 'Umm al-Qura';

  @override
  String get methodUmmAlQuraDescription => 'Arábia Saudita';

  @override
  String get methodMoonsightingName => 'Moonsighting Committee Worldwide';

  @override
  String get methodMoonsightingDescription => 'Comum na América do Norte e no Reino Unido';

  @override
  String get methodTehranName => 'Instituto de Geofísica de Teerã';

  @override
  String get methodTehranDescription => 'Método do Irã';

  @override
  String get methodFranceName => 'União das Organizações Islâmicas';

  @override
  String get methodFranceDescription => 'Método da França';

  @override
  String get refresh => 'Atualizar';

  @override
  String get weeklyDataMissing => 'Dados semanais não encontrados.';

  @override
  String get noDataForDay => 'Não há dados para o dia selecionado.';

  @override
  String get calendarTitle => 'Calendário';

  @override
  String get monthlyLabel => 'Mensal';

  @override
  String get weeklyLabel => 'Semanal';

  @override
  String get selectedDayTimes => 'Horários do dia selecionado';

  @override
  String get notificationsTitle => 'Notificações';

  @override
  String get notificationInfoLine1 => 'Os lembretes de oração chegam na hora quando você os ativa.';

  @override
  String get notificationInfoLine2 => 'Gerencie as permissões de notificação nas configurações do dispositivo e ative o som do adhan.';

  @override
  String get notificationStatus => 'Status das notificações';

  @override
  String get notificationPermission => 'Permissão de notificações';

  @override
  String get permissionGranted => 'Permissão concedida';

  @override
  String get permissionDenied => 'Permissão negada';

  @override
  String get exactAlarmPermission => 'Permissão de alarme exato';

  @override
  String get schedulingActive => 'Agendamento ativo';

  @override
  String get exactAlarmDisabled => 'Alarme exato desativado';

  @override
  String get soundNotification => 'Notificação com som';

  @override
  String get soundOn => 'Som do adhan ativado';

  @override
  String get soundOff => 'Som desativado';

  @override
  String get adControl => 'Controle de anúncios';

  @override
  String get sdkInitialized => 'SDK iniciado';

  @override
  String get statusReady => 'Pronto';

  @override
  String get statusWaiting => 'Início pendente';

  @override
  String get bannerAd => 'Banner';

  @override
  String get loaded => 'Carregado';

  @override
  String get notLoaded => 'Não carregado';

  @override
  String get interstitialAd => 'Intersticial';

  @override
  String get showing => 'Exibindo';

  @override
  String get notReady => 'Não está pronto';

  @override
  String get locationStatusOn => 'Localização ativada';

  @override
  String get locationStatusOff => 'Localização desativada';

  @override
  String get internetStatusOn => 'Internet ativa';

  @override
  String get internetStatusOff => 'Sem internet';

  @override
  String get prayerNotificationsTitle => 'Notificações de oração';

  @override
  String get prayerNotificationsSubtitle => 'Gerencie o horário e o status da notificação de cada oração.';

  @override
  String get notificationEnabled => 'Notificação ativada';

  @override
  String get notificationDisabled => 'Notificação desativada';

  @override
  String get notificationOptionsTitle => 'Opções de notificação';

  @override
  String get notificationOptionsSubtitle => 'Horas de silêncio e avisos antecipados';

  @override
  String get quietHoursLabel => 'Horas de silêncio';

  @override
  String quietHoursShort(int hours) {
    return '$hours h';
  }

  @override
  String quietHoursLong(int hours) {
    return '$hours horas';
  }

  @override
  String get preAlert => 'Aviso antecipado';

  @override
  String get preAlertOff => 'Desativado';

  @override
  String preAlertMinutes(int minutes) {
    return '$minutes minutos antes';
  }

  @override
  String get systemTheme => 'Tema do sistema';

  @override
  String get systemThemeSubtitle => 'Segue as configurações do dispositivo';

  @override
  String get lightTheme => 'Tema claro';

  @override
  String get lightThemeSubtitle => 'Visual diurno';

  @override
  String get darkTheme => 'Tema escuro';

  @override
  String get darkThemeSubtitle => 'Visual noturno';

  @override
  String get compassNotAvailable => 'Este dispositivo não tem sensor de bússola.';

  @override
  String get compassCalibrationHint => 'Interferência magnética detectada. Afaste-se de metais e eletrônicos e mova o celular em forma de 8 para calibrar.';

  @override
  String get methodIsnaName => 'Sociedade Islâmica da América do Norte (ISNA)';

  @override
  String get methodIsnaDescription => 'EUA e Canadá';

  @override
  String get adPrivacyOptions => 'Opções de privacidade de anúncios';

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get adFreeTitle => 'Sem anúncios';

  @override
  String get adFreeIntro => 'O app é totalmente gratuito. Você pode nos apoiar assistindo anúncios ou removê-los de vez.';

  @override
  String get watchAdsTitle => 'Assista a 4 anúncios e fique 12 horas sem anúncios';

  @override
  String watchAdsProgress(Object count) {
    return '$count/4 anúncios assistidos';
  }

  @override
  String get watchAdButton => 'Assistir anúncio';

  @override
  String get adNotReady => 'O anúncio ainda não está pronto, tente novamente em instantes.';

  @override
  String adFreeActiveFor(Object hours, Object minutes) {
    return 'Sem anúncios: faltam $hours h $minutes min';
  }

  @override
  String get lifetimeTitle => 'Sem anúncios para sempre';

  @override
  String get lifetimeDescription => 'Pagamento único. Funciona em todos os seus dispositivos com a mesma conta Google.';

  @override
  String get buyButton => 'Comprar';

  @override
  String get lifetimeActive => 'Sua licença vitalícia está ativa. Obrigado pelo seu apoio!';

  @override
  String get qiblaTab => 'Qibla';

  @override
  String get updateRequiredTitle => 'Atualização necessária';

  @override
  String get updateRequiredBody => 'Uma nova versão está disponível. Atualize para continuar usando o app.';

  @override
  String get updateNow => 'Atualizar';

  @override
  String get prayerSound => 'Som do horário de oração';

  @override
  String get reminderSound => 'Som do lembrete';

  @override
  String get appDefaultSound => 'Som padrão do app';

  @override
  String get soundPickFailed => 'Não foi possível usar este som. Escolha outro.';

  @override
  String get prayerTimesAsList => 'Mostrar horários em lista';

  @override
  String get prayerTimesAsListSubtitle => 'Linhas grandes em vez de arcos na tela inicial';
}
