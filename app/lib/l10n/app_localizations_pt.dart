// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get suggestedForYou => 'Sugestões para você';

  @override
  String get showMore => 'Mostrar mais';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get riderFallbackName => 'Motociclista';

  @override
  String get appearanceSection => 'Aparência';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystemLabel => 'Padrão do sistema';

  @override
  String get languageSystemDescription => 'Seguir o celular';

  @override
  String get emergencyContactsSection => 'Contatos de emergência';

  @override
  String get emergencyContactsDescription =>
      'Usados no seu cartão SafeQR e no botão Emergência do Modo simples. O ThrottleIQ ainda não detecta acidentes nem avisa ninguém.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'O ThrottleIQ ainda não avisa esses contatos automaticamente.';

  @override
  String get emergencyContactsAckTitle => 'Os contatos ainda não são avisados';

  @override
  String get emergencyContactsAckBody =>
      'O ThrottleIQ salvou este contato, mas ainda não consegue enviar SMS ou e-mail para ele depois de um acidente. Até lá, conte seu trajeto a alguém antes de sair.';

  @override
  String get emergencyContactsAckAction => 'Entendi';

  @override
  String get emergencyContactsEmpty =>
      'Nenhum contato ainda — adicione alguém de confiança.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Não foi possível carregar os contatos: $error';
  }

  @override
  String get addAction => 'Adicionar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get addEmergencyContactTitle => 'Adicionar contato de emergência';

  @override
  String get contactNameField => 'Nome';

  @override
  String get contactPhoneField => 'Telefone';

  @override
  String get contactEmailFieldOptional => 'E-mail (opcional)';

  @override
  String get signOutAction => 'Sair';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Viagens';

  @override
  String get navRecordLabel => 'Gravar';

  @override
  String get navPlacesLabel => 'Lugares';

  @override
  String get navProfileLabel => 'Perfil';

  @override
  String get bikePickerSheetTitle => 'Moto de hoje';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viagens',
      one: '1 viagem',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Trocar';

  @override
  String get ridesStatLabel => 'Viagens';

  @override
  String get kilometresStatLabel => 'Quilômetros';

  @override
  String get dayStreakStatLabel => 'Dias seguidos';

  @override
  String get rideNotFoundMessage => 'Viagem não encontrada';

  @override
  String get niceRideGreeting => 'Mandou bem!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Mandou bem, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'duração';

  @override
  String get avgSpeedStatLabel => 'média';

  @override
  String get maxSpeedStatLabel => 'máx.';

  @override
  String get movingStatLabel => 'rodando';

  @override
  String get jamStatLabel => 'no trânsito';

  @override
  String get scoreSmoothLabel => 'Suave';

  @override
  String get scoreSteadyLabel => 'Constante';

  @override
  String get scoreAggressiveLabel => 'Agressiva';

  @override
  String get speedBandIdleLabel => 'Parado';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Rápido';

  @override
  String get speedBandHardLabel => 'Forte';

  @override
  String get speedOutlierTitle => 'Mais rápido que o normal aqui';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Você chegou a $riderKmh km/h em um trecho desta viagem — por ali, os motociclistas costumam andar a uns $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Você chegou a $riderMph mph em um trecho desta viagem — por ali, os motociclistas costumam andar a uns $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Nota de pilotagem';

  @override
  String get outOf100Label => 'de 100';

  @override
  String get hardBrakesStatLabel => 'freadas bruscas';

  @override
  String get rapidAccelStatLabel => 'acel. bruscas';

  @override
  String get highJerkStatLabel => 'trancos';

  @override
  String get routeSectionLabel => 'Rota';

  @override
  String get saveAndDoneAction => 'Salvar e concluir';

  @override
  String get shareAction => 'Compartilhar';

  @override
  String get rideReplayPlay => 'Ver replay da viagem';

  @override
  String get rideReplayPause => 'Pausar replay da viagem';

  @override
  String get exportJsonAction => 'Exportar JSON';

  @override
  String get exportGpxAction => 'Exportar GPX';

  @override
  String get exportCsvAction => 'Exportar CSV';

  @override
  String get exportFailedMessage => 'Falha ao exportar';

  @override
  String get telemetrySectionLabel => 'Telemetria';

  @override
  String get ridingPaceLabel => 'Vel. média rodando';

  @override
  String get movingStoppedLabel => 'Rodando / parado';

  @override
  String get routeGpsDetailsLabel => 'Detalhes do GPS da rota';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pontos do trajeto',
      one: '1 ponto do trajeto',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Início';

  @override
  String get finishPointLabel => 'Fim';

  @override
  String get exploreFullRouteAction => 'Ver rota completa no mapa';

  @override
  String get saveAsRouteAction => 'Salvar como rota';

  @override
  String get mapExpandHintLabel => 'Toque no mapa para ampliar';

  @override
  String get elevationGainLabel => 'Subida acumulada';

  @override
  String get elevationLossLabel => 'Descida acumulada';

  @override
  String get elevationProfileLabel => 'Perfil de altitude';

  @override
  String get speedProfileLabel => 'Perfil de velocidade';

  @override
  String get rideExportShareSubject => 'Viagem exportada do ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Detectar viagens automaticamente';

  @override
  String get autoTrackingTileSubtitle =>
      'Registra a viagem sem você tocar em iniciar. Gasta cerca de 3–5% de bateria por dia quando você não está rodando.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Ative os serviços de localização para o ThrottleIQ detectar viagens.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'A permissão de localização é necessária para detectar viagens. Toque em AJUSTES, abra Localização, escolha \"Sempre\" (Android: \"Permitir o tempo todo\"), depois volte e ative esta opção de novo.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'O ThrottleIQ precisa da localização em segundo plano para detectar viagens. Toque em AJUSTES, abra Localização, escolha \"Sempre\" (Android: \"Permitir o tempo todo\"), depois volte e ative esta opção de novo.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Não foi possível iniciar o rastreamento em segundo plano neste aparelho.';

  @override
  String get bikeConfirmationTitle => 'Com qual moto foi?';

  @override
  String get bikeConfirmationBody =>
      'Detectamos esta viagem automaticamente e a registramos na sua moto ativa. Confirme para manter seus lembretes de manutenção corretos.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Viagem atualizada.';

  @override
  String get notAMotorcycleRideAction => 'Não foi de moto';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Não foi uma viagem de moto?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Isso exclui a viagem e desconta a distância da moto, para manter os lembretes de manutenção corretos. O post compartilhado, se houver, também é removido. Não dá para desfazer.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Registrada na $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Trocar de moto';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Grupo';

  @override
  String get rideModeInviteFriendsAction => 'Convidar amigos';

  @override
  String get rideModeJoinByCodeAction => 'Entrar com código';

  @override
  String get joinRideByCodeTitle => 'Entrar em uma viagem';

  @override
  String get joinRideByCodeSubtitle =>
      'Digite o código de 6 caracteres que o criador da viagem passou para você.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Entrar';

  @override
  String get joinRideCodeInvalidFormat => 'Isso não parece um código válido.';

  @override
  String get joinRideGenericError =>
      'Não foi possível entrar nessa viagem. Confira o código e tente de novo.';

  @override
  String get shareRideCodeButtonTooltip => 'Compartilhar código da viagem';

  @override
  String get shareRideCodeTitle => 'Compartilhe o código desta viagem';

  @override
  String get shareRideCodeSubtitle =>
      'Qualquer pessoa com este código pode entrar enquanto a viagem estiver ativa.';

  @override
  String get shareRideCodeCopyAction => 'Copiar código';

  @override
  String get shareRideCodeShareAction => 'Compartilhar';

  @override
  String get shareRideCodeCopied => 'Código copiado';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Entre na minha viagem \"$rideName\" no ThrottleIQ — use o código $code e venha junto!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Um cartão escaneável com seus dados médicos para os socorristas';

  @override
  String get safeQrIntro =>
      'Qualquer pessoa pode escanear com a câmera do celular — sem precisar de app nem de conta. Preencha o que você gostaria que um socorrista ou agente de trânsito soubesse.';

  @override
  String get safeQrEmptyStateHint =>
      'Adicione seu tipo sanguíneo abaixo para gerar o cartão';

  @override
  String get safeQrMedicalInfoSection => 'Dados médicos';

  @override
  String get safeQrBloodGroupField => 'Tipo sanguíneo';

  @override
  String get safeQrBloodGroupHint => 'ex.: O+';

  @override
  String get safeQrAllergiesField => 'Alergias';

  @override
  String get safeQrConditionsField => 'Condições médicas';

  @override
  String get safeQrMedicationsField => 'Medicamentos em uso';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (seu primeiro contato de emergência) é incluído automaticamente.';
  }

  @override
  String get safeQrNoContactNote =>
      'Adicione um contato de emergência acima para incluí-lo automaticamente neste cartão.';

  @override
  String get safeQrSaveAction => 'Salvar';

  @override
  String get safeQrSavedMessage => 'Dados do SafeQR salvos.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Salvo de forma privada na sua conta, então volta depois de reinstalar o app ou trocar de celular. Só você vê, até alguém escanear o QR.';

  @override
  String get safeQrShareImageAction => 'Salvar ou compartilhar imagem do QR';

  @override
  String get myQrTitle => 'Meu código QR';

  @override
  String get myQrIntro =>
      'Quem escaneia este código passa a seguir você. Funciona com o leitor do ThrottleIQ ou com a câmera de qualquer celular.';

  @override
  String get myQrShareAction => 'Compartilhar';

  @override
  String get myQrSaveAction => 'Salvar imagem';

  @override
  String myQrShareText(String link) {
    return 'Me siga no ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'Código QR salvo nas suas fotos.';

  @override
  String get myQrSaveNoAccess =>
      'O ThrottleIQ não consegue salvar nas suas fotos. Permita o acesso às fotos nos Ajustes.';

  @override
  String get myQrImageFailed =>
      'Não foi possível criar a imagem do seu código QR.';

  @override
  String get scanQrAction => 'Escanear QR';

  @override
  String get scanQrTitle => 'Escanear QR de motociclista';

  @override
  String get scanQrHint =>
      'Aponte a câmera para o código QR do ThrottleIQ de outro motociclista para segui-lo.';

  @override
  String get scanQrTorch => 'Lanterna';

  @override
  String get scanQrCameraDenied =>
      'O acesso à câmera está desativado. Permita nos Ajustes para escanear códigos QR.';

  @override
  String get scanQrCameraError => 'Não foi possível abrir a câmera.';

  @override
  String followLinkFollowed(String name) {
    return 'Agora você segue $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Você já segue $name.';
  }

  @override
  String get followLinkSelf => 'Esse código QR é o seu.';

  @override
  String get followLinkInvalid =>
      'Esse não é um código de motociclista do ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Entre na sua conta para seguir este motociclista.';

  @override
  String get followLinkFailed =>
      'Não foi possível seguir este motociclista. Verifique sua conexão e tente de novo.';

  @override
  String get safeQrShareImageFailed => 'Não foi possível criar a imagem do QR.';

  @override
  String get weatherUnavailableTooltip =>
      'Dados do clima indisponíveis para esta viagem';

  @override
  String get weatherUnavailableLabel => 'Clima indisponível';

  @override
  String get overspeedSettingTitle => 'Limite para aviso de velocidade';

  @override
  String get overspeedSettingSubtitle =>
      'Alerta com vibração e na tela ao passar desta velocidade';

  @override
  String get alertFlashSettingTitle => 'Piscar o mapa nos alertas';

  @override
  String get alertFlashSettingSubtitle =>
      'Colore a tela da viagem em freadas bruscas, excesso de velocidade e fadiga';

  @override
  String get iosAutoTrackingAdvisory =>
      'Para detectar viagens sem interrupção no iOS, deixe o ThrottleIQ em segundo plano em vez de forçar o fechamento na lista de apps.';

  @override
  String get recentDetectionsTitle => 'Histórico de detecção automática';

  @override
  String get recentDetectionsSubtitle =>
      'Veja os trajetos recentes gravados ou descartados pela detecção automática';

  @override
  String get recentDetectionsEmpty => 'Nenhuma detecção automática recente.';

  @override
  String get rejectionTooShort => 'O trajeto foi curto demais';

  @override
  String get rejectionTooSlow =>
      'Velocidade baixa demais para contar como viagem';

  @override
  String get rejectionTooFewFixes => 'Poucos pontos de GPS captados';

  @override
  String get rejectionNoMovement => 'Nenhum movimento de veículo detectado';

  @override
  String get rideAlertHardBraking => 'Pegue leve no freio';

  @override
  String get rideAlertRapidAccel => 'Suave no acelerador';

  @override
  String get rideAlertOverspeed => 'Olha a velocidade';

  @override
  String get rideAlertFatigue => 'Hora de uma pausa';

  @override
  String get liveShareAgainAction => 'Compartilhar o link de novo';

  @override
  String get liveShareStopAction => 'Parar de compartilhar agora';

  @override
  String get liveShareStopDescription =>
      'O link para de funcionar. Sua viagem continua gravando.';

  @override
  String get email => 'E-mail';

  @override
  String get emailRequired => 'Informe o e-mail';

  @override
  String get invalidEmail => 'E-mail inválido';

  @override
  String get password => 'Senha';

  @override
  String get showPassword => 'Mostrar senha';

  @override
  String get passwordTooShort => 'Senha curta demais';

  @override
  String get signIn => 'Entrar';

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuar com o Google';

  @override
  String get noAccountPrompt => 'Não tem uma conta? ';

  @override
  String get signUp => 'Criar conta';

  @override
  String get welcomeBack => 'Que bom ver você de novo';

  @override
  String get signInSubtitle => 'Entre para continuar registrando suas viagens';

  @override
  String get startRide => 'Iniciar viagem';

  @override
  String get autoTracking => 'Detecção automática';

  @override
  String get maintenance => 'Manutenção';

  @override
  String get thatUsernameTakenTry =>
      'Esse nome de usuário já existe — tente outro.';

  @override
  String errorWithDetail(Object e) {
    return 'Erro: $e';
  }

  @override
  String get whatShouldWeCall => 'Como podemos chamar você?';

  @override
  String get addFirstBike => 'Adicione sua primeira moto';

  @override
  String get nameHandleSoCommunity =>
      'Seu nome e seu @usuário, para a comunidade encontrar você.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'O ThrottleIQ acompanha viagens e manutenção de cada moto.';

  @override
  String get continueAction => 'Continuar →';

  @override
  String get addBikeTakeTour => 'Adicionar moto e fazer o tour';

  @override
  String get backArrow => '← Voltar';

  @override
  String get skipNow => 'Pular por enquanto';

  @override
  String get fullName => 'Nome completo *';

  @override
  String get eGRahimHossain => 'ex.: João Silva';

  @override
  String get nameRequired => 'Informe o nome';

  @override
  String get username => 'Nome de usuário *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Letras, números, sublinhado · 3–20 caracteres';

  @override
  String get n320CharactersLetters =>
      '3-20 caracteres: letras, números, sublinhado';

  @override
  String get brand => 'Marca *';

  @override
  String get model => 'Modelo *';

  @override
  String get year => 'Ano';

  @override
  String get engineCc => 'Cilindrada (cc)';

  @override
  String get exitDemo => 'Sair da demo';

  @override
  String get yourInfo => 'Seus dados';

  @override
  String get yourBike => 'Sua moto';

  @override
  String get featureTour => 'Tour pelo app';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get back => 'Voltar';

  @override
  String get joinThrottleiq => 'Faça parte do ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Registre cada viagem, lembre-se de cada quilômetro';

  @override
  String get n6Characters => '6 ou mais caracteres';

  @override
  String get min6Characters => 'Mínimo de 6 caracteres';

  @override
  String get confirmPassword => 'Confirmar senha';

  @override
  String get passwordsDoNotMatch => 'As senhas não são iguais';

  @override
  String get signUpWithGoogle => 'Criar conta com o Google';

  @override
  String get alreadyHaveAccount => 'Já tem uma conta? ';

  @override
  String get rideSmarterTrackDeeper => 'Pilote melhor. Registre tudo.';

  @override
  String get skipTour => 'Pular tour';

  @override
  String get addBike => 'Adicionar moto';

  @override
  String get active => 'ATIVA';

  @override
  String get distance => 'DISTÂNCIA';

  @override
  String get directions => 'Como chegar';

  @override
  String get backTour => 'Voltar ao tour';

  @override
  String get next => 'Avançar →';

  @override
  String get closeGuide => 'Fechar guia';

  @override
  String get throttleiqLiveRide => 'Viagem ao vivo no ThrottleIQ';

  @override
  String get liveSharingStopped => 'Compartilhamento ao vivo encerrado';

  @override
  String get discardThisRide => 'Descartar esta viagem?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance em $duration serão excluídos. Esta viagem não será salva no seu histórico e não poderá ser recuperada.';
  }

  @override
  String get keepRecording => 'Continuar gravando';

  @override
  String get discard => 'Descartar';

  @override
  String get liveSharing => 'Compartilhando ao vivo';

  @override
  String get turnShareLiveLocation =>
      'Ativar e compartilhar localização em tempo real';

  @override
  String get distanceLabel => 'Distância';

  @override
  String get avgSpeed => 'Vel. média';

  @override
  String get confidence => 'Confiança';

  @override
  String get resume => 'Retomar';

  @override
  String get pause => 'Pausar';

  @override
  String get endRide => 'Encerrar viagem';

  @override
  String get discardRide => 'Descartar viagem';

  @override
  String get rideKeptFromLast => 'Viagem guardada da última vez';

  @override
  String get resumeCarryDiscardIt =>
      'Retome para continuar ou descarte para começar do zero.';

  @override
  String get crashDetected => 'ACIDENTE DETECTADO';

  @override
  String get okEmergencyContactsWill =>
      'Você está bem? Se não responder antes de o tempo acabar, a viagem será salva como possível acidente. O ThrottleIQ não entra em contato com ninguém por você.';

  @override
  String get seconds => 'segundos';

  @override
  String get imOk => 'ESTOU BEM';

  @override
  String get brakeCaps => 'FREIO';

  @override
  String get accelCaps => 'ACEL.';

  @override
  String get turnOnLocation => 'Ativar localização';

  @override
  String get openAppSettings => 'Abrir ajustes do app';

  @override
  String get reportProblem => 'Relatar um problema';

  @override
  String get noBikeYet => 'Nenhuma moto ainda';

  @override
  String get addBikeRideThrottleiq =>
      'Adicione a sua moto e o ThrottleIQ já pode começar a acompanhá-la.';

  @override
  String get addABike => 'Adicionar uma moto';

  @override
  String get backgroundLocation => 'Localização em segundo plano';

  @override
  String get backgroundLocationRationale =>
      'Com \"Detectar viagens automaticamente\" ativado, o ThrottleIQ coleta sua localização para detectar e gravar suas viagens, mesmo com o app fechado ou sem uso. Primeiro ele observa o movimento e só liga o GPS quando você está se deslocando em um veículo. A próxima tela pede o acesso à localização \"Permitir o tempo todo\". Você pode desativar isso quando quiser nos Ajustes.';

  @override
  String get notNow => 'Agora não';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get turnOnCaps => 'ATIVAR';

  @override
  String get settingsCaps => 'AJUSTES';

  @override
  String get close => 'Fechar';

  @override
  String get fetchingRoute => 'Buscando rota…';

  @override
  String get routeNotAvailable => 'Rota indisponível';

  @override
  String get zoomIn => 'Aproximar';

  @override
  String get zoomOut => 'Afastar';

  @override
  String get recenterRoute => 'Centralizar rota';

  @override
  String get fullscreenMap => 'Mapa em tela cheia';

  @override
  String get rideRecorded => 'Viagem gravada';

  @override
  String get unknownDate => 'Data desconhecida';

  @override
  String get savedCaps => 'SALVA';

  @override
  String get discardedCaps => 'DESCARTADA';

  @override
  String get briefTripNotClassified => 'Trajeto curto, não contado como viagem';

  @override
  String get activeHours => 'Horário ativo';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Detectando viagens apenas entre $startMinutes e $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Detectando viagens o dia todo.';

  @override
  String get fromLabel => 'Das';

  @override
  String get untilLabel => 'Até';

  @override
  String get startTimeMustBe =>
      'O horário de início deve ser antes do horário de fim.';

  @override
  String get endRideQuestion => 'Encerrar viagem?';

  @override
  String get rideWillBeSaved => 'Sua viagem será salva.';

  @override
  String get shareRideAfterSaving => 'Compartilhar a viagem depois de salvar';

  @override
  String get keepRiding => 'Continuar rodando';

  @override
  String endRideCutIdle(String time) {
    return 'Encerrar às $time, quando a moto parou';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Deixa de fora os últimos $minutes min fora da moto.';
  }

  @override
  String get endRidePressHold => 'Encerrar viagem. Pressione e segure.';

  @override
  String get keepHolding => 'Continue segurando…';

  @override
  String get holdEndRide => 'Segure para encerrar a viagem';

  @override
  String get startRidePressHold => 'Iniciar viagem. Pressione e segure.';

  @override
  String get goCaps => 'VAI';

  @override
  String get holdCaps => 'SEGURE';

  @override
  String get recordingNotificationTextUser =>
      'O ThrottleIQ está gravando sua viagem em segundo plano';

  @override
  String get recordingNotificationTextAuto =>
      'O ThrottleIQ detectou uma viagem e está gravando';

  @override
  String get rideRecordingActive => 'Gravando viagem';

  @override
  String get rideDetected => 'Viagem detectada';

  @override
  String get recordingLocationOff =>
      'A localização está desativada. Ative os serviços de localização para iniciar uma viagem.';

  @override
  String get recordingPermissionDenied =>
      'O ThrottleIQ precisa da permissão de localização para registrar sua viagem. Conceda nos Ajustes.';

  @override
  String get addBikeBeforeRecording =>
      'Adicione uma moto antes de gravar uma viagem.';

  @override
  String get recordingStartFailed =>
      'Não foi possível iniciar a viagem. Tente de novo.';

  @override
  String get aRider => 'Um motociclista';

  @override
  String get followUnnamedRider => 'este motociclista';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Posições em tempo real indisponíveis: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'A permissão de localização está desativada — o grupo não vê você. Você ainda vê o grupo.';

  @override
  String locationUnavailable(Object e) {
    return 'Localização indisponível: $e';
  }

  @override
  String get leaveGroupRide => 'Sair da viagem em grupo?';

  @override
  String get othersStopSeeingPosition =>
      'Os outros deixam de ver sua posição. A gravação da sua viagem continua — encerre pela tela da viagem.';

  @override
  String get stay => 'Ficar';

  @override
  String get leave => 'Sair';

  @override
  String couldntLeave(Object e) {
    return 'Não foi possível sair: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'O acesso ao microfone está desativado — você ainda ouve o grupo.';

  @override
  String couldntStartRecording(Object e) {
    return 'Não foi possível começar a gravar: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Não foi possível enviar o áudio: $e';
  }

  @override
  String get groupRide => 'Viagem em grupo';

  @override
  String get thisGroupRideNo => 'Esta viagem em grupo não existe mais.';

  @override
  String get recordingReleaseSend => 'Gravando — solte para enviar';

  @override
  String playing(Object note) {
    return 'Tocando $note…';
  }

  @override
  String get holdTalk => 'Segure para falar';

  @override
  String get unmuteVoiceNotes => 'Ativar som dos áudios';

  @override
  String get muteVoiceNotes => 'Silenciar áudios';

  @override
  String get nobodyThisRideYet => 'Ainda não há ninguém nesta viagem.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Rodando — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Convidados — $pendingCount pendentes';
  }

  @override
  String get hasntJoinedYet => 'Ainda não entrou';

  @override
  String get groupRideNoPosition => 'ainda sem posição';

  @override
  String get groupRidePositionAgeUnknown => 'hora da posição desconhecida';

  @override
  String groupRideLastSeen(String ago) {
    return 'visto $ago';
  }

  @override
  String get groupRideShowEveryone => 'Ver todos no mapa';

  @override
  String you(Object userName) {
    return '$userName (você)';
  }

  @override
  String get waitingFirstPosition => 'Aguardando a primeira posição…';

  @override
  String get deleteSharedRide => 'Excluir viagem compartilhada?';

  @override
  String get thisRemovesItFrom =>
      'Isso remove a viagem do feed para todos. Seu histórico de viagens no celular não muda.';

  @override
  String get sharedRideDeleteFailed =>
      'Não foi possível excluir a viagem compartilhada. Verifique sua conexão e tente de novo.';

  @override
  String get sharedPostNotRemoved =>
      'A viagem foi excluída, mas o post compartilhado não pôde ser removido. Exclua-o em Minhas viagens compartilhadas quando estiver online.';

  @override
  String get delete => 'Excluir';

  @override
  String get mySharedRides => 'Minhas viagens compartilhadas';

  @override
  String get haventSharedAnyRides =>
      'Você ainda não compartilhou nenhuma viagem';

  @override
  String get pinToProfile => 'Fixar no perfil';

  @override
  String get unpinFromProfile => 'Desafixar do perfil';

  @override
  String get pinnedRidesHeading => 'Fixadas';

  @override
  String get longestRideStat => 'viagem mais longa';

  @override
  String get dayStreakStat => 'dias seguidos';

  @override
  String pinLimitReached(int count) {
    return 'Você pode fixar até $count viagens';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Não foi possível atualizar as viagens fixadas: $error';
  }

  @override
  String get sharedRidesHeading => 'Viagens compartilhadas';

  @override
  String get noSharedRidesYet => 'Nenhuma viagem compartilhada ainda';

  @override
  String get notifications => 'Notificações';

  @override
  String get noNotificationsYet => 'Nenhuma notificação ainda';

  @override
  String couldntJoinRide(Object e) {
    return 'Não foi possível entrar na viagem: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · toque para entrar';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · toque para ver';
  }

  @override
  String get anyoneThrottleiq => 'Qualquer pessoa no ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Inclui quem começar a seguir você depois. Ninguém precisa da sua aprovação para seguir você.';

  @override
  String get routeEndsHiddenNote =>
      'O mapa esconde a área em volta do início e do fim da viagem, mas a área escondida é aproximada, não um limite exato.';

  @override
  String get ridersFollowEachOther =>
      'Motociclistas que você segue e que seguem você';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Você pode adicionar até $maxRidePhotos fotos. Remova uma para adicionar outra.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Só $maxRidePhotos fotos por viagem — ficaram as primeiras $remaining.';
  }

  @override
  String get rideShared => 'Viagem compartilhada';

  @override
  String get savedWellPostIt =>
      'Salvo — vamos publicar quando você voltar a ficar online';

  @override
  String failedShareRide(Object e) {
    return 'Falha ao compartilhar a viagem: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Adicione até $maxRidePhotos fotos da viagem ou da moto';
  }

  @override
  String get shareRide => 'Compartilhar viagem';

  @override
  String get saySomethingAboutThis => 'Conte algo sobre esta viagem';

  @override
  String get sharePreviewLabel => 'Como vai ficar';

  @override
  String get photosOptional => 'Fotos (opcional)';

  @override
  String get whoCanSeeThis => 'Quem pode ver';

  @override
  String get saveAsRoute => 'Salvar como rota';

  @override
  String get routeSavedMyRoutes => 'Rota salva em Minhas rotas!';

  @override
  String failedPostComment(Object e) {
    return 'Falha ao publicar o comentário: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Falha ao votar: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Não foi possível salvar a rota: $e';
  }

  @override
  String get rideDetails => 'Detalhes da viagem';

  @override
  String get rideNotFoundRemoved => 'Viagem não encontrada ou removida';

  @override
  String get reportRide => 'Denunciar viagem';

  @override
  String get noGpsTrackAvailable =>
      'Nenhum trajeto de GPS disponível para esta viagem';

  @override
  String get speedPerformanceDetails => 'Detalhes de velocidade e desempenho';

  @override
  String get maxSpeed => 'Vel. máxima';

  @override
  String get duration => 'Duração';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount pontos do trajeto',
      one: '1 ponto do trajeto',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Início: ';

  @override
  String get finishColon => 'Fim: ';

  @override
  String get ridePhotos => 'Fotos da viagem';

  @override
  String get upvote => 'Votar a favor';

  @override
  String get downvote => 'Votar contra';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments comentários',
      one: '1 comentário',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Nenhum comentário ainda. Seja o primeiro!';

  @override
  String get addComment => 'Adicione um comentário...';

  @override
  String get send => 'Enviar';

  @override
  String get searchRidersForums => 'Buscar motociclistas e fóruns';

  @override
  String get messages => 'Mensagens';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Fóruns';

  @override
  String get peopleTabLabel => 'Pessoas';

  @override
  String get ridingNowSectionTitle => 'RODANDO AGORA';

  @override
  String get searchRidersHint => 'Buscar por nome ou @usuário';

  @override
  String get notFollowingAnyoneYet =>
      'Você ainda não segue ninguém. Busque acima para encontrar motociclistas.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Nada encontrado para \"$query\".\nTente um nome, um @usuário, um e-mail ou o nome de um fórum.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Não foi possível buscar motociclistas: $error';
  }

  @override
  String get noRidersMatchThat => 'Nenhum motociclista corresponde à busca.';

  @override
  String couldntSearchForums(Object error) {
    return 'Não foi possível buscar fóruns: $error';
  }

  @override
  String get noForumsMatchThat => 'Nenhum fórum corresponde à busca.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount seguidores',
      one: '1 seguidor',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount posts',
      one: '1 post',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Quem você segue ainda não publicou nada';

  @override
  String get noRidesYet => 'Nenhuma viagem ainda';

  @override
  String get searchRidersAboveFollow =>
      'Busque motociclistas acima e siga-os para ver as viagens aqui.';

  @override
  String get shareRideFromIts =>
      'Compartilhe uma viagem pela tela de resumo para começar.';

  @override
  String get tryAgain => 'Tentar de novo';

  @override
  String get youreAllCaughtUp => 'Você já viu tudo';

  @override
  String get details => 'Detalhes';

  @override
  String get noCommentsYet => 'Nenhum comentário ainda';

  @override
  String get following => 'Seguindo';

  @override
  String get follow => 'Seguir';

  @override
  String get rideWithFriends => 'Rode com amigos';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends selecionados';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Escolha de $minGroupRideFriends a $maxGroupRideFriends motociclistas. Sua viagem começa a gravar na hora; eles entram pelas notificações.';
  }

  @override
  String get usernameEmail => 'Nome, @usuário ou e-mail';

  @override
  String get startGroupRide => 'Iniciar viagem em grupo';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Iniciar viagem em grupo com $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Busque por nome, @usuário ou e-mail';

  @override
  String get noRidersFound => 'Nenhum motociclista encontrado';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Viagem em grupo de $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Não foi possível iniciar a viagem em grupo: $e';
  }

  @override
  String get signCreateForum => 'Entre na sua conta para criar um fórum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Não foi possível criar o fórum: $e';
  }

  @override
  String get createForum => 'Criar um fórum';

  @override
  String get eGSundayBreakfast => 'ex.: Café na estrada aos domingos';

  @override
  String get descriptionOptional => 'Descrição (opcional)';

  @override
  String get whatsThisForumAbout => 'Sobre o que é este fórum?';

  @override
  String get youllBeAbleModerate =>
      'Você poderá moderar os posts daqui e adicionar outros motociclistas como moderadores.';

  @override
  String get create => 'Criar';

  @override
  String failedPostReply(Object e) {
    return 'Falha ao publicar a resposta: $e';
  }

  @override
  String get post => 'Publicar';

  @override
  String get postNotFound => 'Post não encontrado';

  @override
  String get noRepliesYetBe =>
      'Nenhuma resposta ainda — seja o primeiro a ajudar.';

  @override
  String get writeReply => 'Escreva uma resposta...';

  @override
  String get forum => 'Fórum';

  @override
  String get unfollow => 'Deixar de seguir';

  @override
  String get manageMaintainers => 'Gerenciar moderadores';

  @override
  String get newPost => 'Novo post';

  @override
  String get noPostsYet => 'Nenhum post ainda';

  @override
  String get beFirstAskQuestion =>
      'Seja o primeiro a perguntar ou compartilhar algo.';

  @override
  String get title => 'Título';

  @override
  String get titleRequired => 'Informe o título';

  @override
  String get whatsGoing => 'O que está rolando?';

  @override
  String get saySomethingBeforePosting => 'Escreva algo antes de publicar';

  @override
  String get couldntRecordVoteCheck =>
      'Não foi possível registrar seu voto — verifique sua conexão e tente de novo.';

  @override
  String get deletePostQuestion => 'Excluir post?';

  @override
  String get thisRemovesPostIts =>
      'Isso remove o post e as respostas dele do fórum. Não dá para desfazer.';

  @override
  String couldNotDelete(Object e) {
    return 'Não foi possível excluir: $e';
  }

  @override
  String get deletePost => 'Excluir post';

  @override
  String get reportPost => 'Denunciar post';

  @override
  String fromUser(Object displayName) {
    return 'de $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Não foi possível atualizar os moderadores: $e';
  }

  @override
  String get maintainers => 'Moderadores';

  @override
  String get maintainersCanDeletePosts =>
      'Os moderadores podem excluir posts e respostas neste fórum.';

  @override
  String get noMaintainersYet => 'Nenhum moderador ainda.';

  @override
  String get remove => 'Remover';

  @override
  String get addByRiderUid => 'Adicionar pelo UID do motociclista';

  @override
  String couldNotOpenForum(Object e) {
    return 'Não foi possível abrir o fórum: $e';
  }

  @override
  String get yourBikes => 'Suas motos';

  @override
  String get addBikeGarageSee =>
      'Adicione uma moto à sua garagem para ver o fórum dela aqui.';

  @override
  String get riderForums => 'Fóruns de motociclistas';

  @override
  String get noRiderMadeForums =>
      'Nenhum fórum criado por motociclistas ainda. Crie o primeiro.';

  @override
  String get findForum => 'Encontrar um fórum';

  @override
  String get searchBrandEG => 'Busque uma marca, ex.: Yamaha';

  @override
  String get searchForums => 'Buscar fóruns';

  @override
  String get brands => 'Marcas';

  @override
  String get topics => 'Temas';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount posts',
      one: '1 post',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount seguidores',
      one: '1 seguidor',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Ajustes de notificações';

  @override
  String get newMessage => 'Nova mensagem';

  @override
  String get newMessageTitle => 'Nova mensagem';

  @override
  String get noMessagesYet => 'Nenhuma mensagem ainda';

  @override
  String get startConversation => 'Iniciar uma conversa';

  @override
  String get loading => 'Carregando...';

  @override
  String get sayHi => 'Diga oi!';

  @override
  String get searchRiderByUsername => 'Busque por nome, @usuário ou e-mail...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Nenhum motociclista encontrado para \"$text\"';
  }

  @override
  String get retry => 'Tentar de novo';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider =>
      'Você não pode enviar mensagens a este motociclista';

  @override
  String get deletedRider => 'Motociclista excluído';

  @override
  String get chatPeerDeleted => 'Este motociclista excluiu a conta';

  @override
  String get messageDeleted => 'Mensagem excluída';

  @override
  String get messageHint => 'Mensagem...';

  @override
  String get spamMisleading => 'Spam ou conteúdo enganoso';

  @override
  String get harassmentBullying => 'Assédio ou bullying';

  @override
  String get hateSpeech => 'Discurso de ódio';

  @override
  String get inappropriateContent => 'Conteúdo impróprio';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Denúncia enviada. Vamos analisá-la em breve.';

  @override
  String failedSubmitReport(Object e) {
    return 'Falha ao enviar a denúncia: $e';
  }

  @override
  String get report => 'Denunciar';

  @override
  String get whyReportingThis => 'Por que você está denunciando?';

  @override
  String get reportReviewPromise =>
      'Uma pessoa lê cada denúncia em até 24 horas. Seu nome não é mostrado ao motociclista denunciado.';

  @override
  String get communityRules => 'Regras da comunidade';

  @override
  String get additionalDetailsOptional => 'Mais detalhes (opcional)';

  @override
  String get submitReport => 'Enviar denúncia';

  @override
  String get audiencePublic => 'Público';

  @override
  String get audienceFollowers => 'Seguidores';

  @override
  String get audienceMutual => 'Mútuos';

  @override
  String get selfHarm => 'Autolesão';

  @override
  String get otherReason => 'Outro';

  @override
  String followMyRideLive(String url) {
    return 'Acompanhe minha viagem ao vivo: $url';
  }

  @override
  String get logServiceTitle => 'Registrar serviço';

  @override
  String get serviceType => 'Tipo de serviço';

  @override
  String get whatDidService => 'Que serviço foi feito? *';

  @override
  String get eGRadiatorFlush => 'ex.: Limpeza do radiador';

  @override
  String get nameService => 'Dê um nome ao serviço';

  @override
  String get odometerKm => 'Hodômetro (km) *';

  @override
  String get requiredField => 'Obrigatório';

  @override
  String get invalidNumber => 'Número inválido';

  @override
  String get odometerSyncFailed =>
      'Não foi possível atualizar o hodômetro. Tente de novo.';

  @override
  String get visitSaveFailed =>
      'Não foi possível salvar a revisão. Tente de novo.';

  @override
  String get costOptional => 'Custo (opcional)';

  @override
  String get notesOptional => 'Observações (opcional)';

  @override
  String configuredSpec(Object specNote) {
    return 'Especificação definida: $specNote';
  }

  @override
  String get eGOctane95 => 'ex.: Gasolina aditivada, 12 L, posto da avenida...';

  @override
  String get eGUsedMotul => 'ex.: Usei Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Inserir especificação: $specNote';
  }

  @override
  String get saveServiceLog => 'Salvar serviço';

  @override
  String get yourMotorcycle => 'Sua moto';

  @override
  String get setupMaintenance => 'Configurar manutenção';

  @override
  String get editTrackedChecks => 'Editar itens acompanhados';

  @override
  String get skip => 'Pular';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'O que você quer acompanhar na $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Selecione os componentes que o ThrottleIQ deve monitorar. Vamos calcular o desgaste pelo hodômetro e avisar antes de cada serviço vencer.';

  @override
  String get recommended => 'Recomendado';

  @override
  String get selectAll => 'Selecionar tudo';

  @override
  String get clear => 'Limpar';

  @override
  String trackChecks(Object enabledCount) {
    return 'Acompanhar $enabledCount itens';
  }

  @override
  String get savePreferences => 'Salvar preferências';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory de $categoryItemsCount ativos';
  }

  @override
  String get noActiveBike => 'Nenhuma moto ativa';

  @override
  String get addMotorcycleGarageTrack =>
      'Adicione uma moto à sua garagem para acompanhar a manutenção.';

  @override
  String get syncOdo => 'Atualizar km';

  @override
  String get customize => 'Personalizar';

  @override
  String get log => 'Registrar';

  @override
  String get resetServiceLog => 'Zerar contagem de serviços';

  @override
  String get trackedChecks => 'Itens acompanhados';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount monitorados';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Todos ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Atenção ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Nenhum item acompanhado ainda. Toque em \"Personalizar\" acima para escolher.';

  @override
  String get noChecksMatchingThis => 'Nenhum item corresponde a este filtro.';

  @override
  String get serviceHistory => 'Histórico de serviços';

  @override
  String total(Object totalCost) {
    return 'Total: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Nenhum serviço registrado ainda.';

  @override
  String get whenServiceBikeLog =>
      'Quando fizer um serviço na moto, registre aqui para reiniciar os intervalos.';

  @override
  String get switchBike => 'Trocar de moto';

  @override
  String get switchAction => 'Trocar';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Manutenção imediata recomendada';

  @override
  String get upcomingScheduledMaintenance => 'Próxima manutenção programada';

  @override
  String get allSystemsNominal => 'Tudo em ordem';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Todos os $total itens acompanhados estão em bom estado';
  }

  @override
  String get dueSoonTitle => 'Vence em breve';

  @override
  String get whatWouldLikeMaintain => 'O que você quer manter em dia?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Nem todo mundo quer acompanhar tudo. Escolha o que importa para a $displayName ou toque para editar intervalos e adicionar especificações (marca do óleo, datas/medidas dos pneus):';
  }

  @override
  String get essentials4 => 'Essenciais (4)';

  @override
  String get all8Items => 'Todos os 8 itens';

  @override
  String get savingPreferences => 'Salvando preferências...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Começar a acompanhar ($enabledCount itens)';
  }

  @override
  String get seeAll20Checks => 'Ver todos os 20+ itens e ajustes avançados';

  @override
  String get dueSoon => 'Vence em breve';

  @override
  String intervalEvery(Object imperial) {
    return 'A cada $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Último serviço: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Nenhum serviço anterior registrado';

  @override
  String get edit => 'Editar';

  @override
  String get deleteLog => 'Excluir registro';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Quer mesmo excluir este registro de $displayLabel?';
  }

  @override
  String get trackDashboard => 'Acompanhar no painel';

  @override
  String get calculateWearMonitorInterval =>
      'Calcular desgaste e monitorar intervalo';

  @override
  String get serviceInterval => 'Intervalo de manutenção';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervalo em distância ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Digite um número positivo';

  @override
  String get specificationsExtraInfo => 'Especificações e informações extras';

  @override
  String get optionalText => 'Texto opcional';

  @override
  String get specsOilGradeTyre =>
      'Especificações (tipo de óleo, medidas e datas dos pneus...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Fica visível no seu cartão de manutenção para consulta rápida.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Hodômetro atualizado para $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Atualizar hodômetro';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Alinhe o ThrottleIQ com a $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Rodou sem o app ou sem o celular gravando? Tire uma foto do painel da moto ou digite a leitura atual abaixo.';

  @override
  String get scanningInstrumentCluster => 'Lendo o painel...';

  @override
  String get takePhoto => 'Tirar foto';

  @override
  String get fromPhotos => 'Da galeria';

  @override
  String get currentAppOdometer => 'Hodômetro atual no app:';

  @override
  String get physicalInstrumentClusterReading => 'Leitura no painel da moto *';

  @override
  String get enterValidPositiveNumber => 'Digite um número positivo válido';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit adicionados ($unit rodados sem o app)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit a menos (calibrando a base)';
  }

  @override
  String get confirmSyncOdometer => 'Confirmar e atualizar';

  @override
  String get resetSelectedItems => 'Zerar os itens selecionados?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'Isso registra \"$label\" como feito hoje, com o hodômetro atual da moto, e reinicia o prazo. O histórico anterior é mantido.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'Isso registra $selectedCount itens como feitos hoje, com o hodômetro atual da moto, e reinicia os prazos. O histórico anterior é mantido.';
  }

  @override
  String get reset => 'Zerar';

  @override
  String get n1ItemResetServiced => '1 item registrado como feito hoje.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count itens registrados como feitos hoje.';
  }

  @override
  String get resetServiceLogTitle => 'Zerar contagem de serviços';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Marque o que você acabou de fazer na $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Os itens selecionados são registrados como feitos hoje, com o hodômetro atual, e o prazo recomeça. Nada é excluído.';

  @override
  String get noTrackedChecksYet =>
      'Nenhum item acompanhado ainda. Configure alguns em \"Personalizar\" primeiro.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount de $remindersCount selecionados';
  }

  @override
  String get selectItemsReset => 'Selecione os itens para zerar';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Último serviço há $kmSinceService $unit';
  }

  @override
  String get cropBikePhoto => 'Recortar foto da moto';

  @override
  String get bikeAdded => 'Moto adicionada.';

  @override
  String get setServiceIntervals => 'Definir intervalos de manutenção';

  @override
  String get editBike => 'Editar moto';

  @override
  String get addPhoto => 'Adicionar foto';

  @override
  String get crop => 'Recortar';

  @override
  String get replace => 'Trocar';

  @override
  String odometerReadingKm(String unit) {
    return 'Leitura do hodômetro ($unit)';
  }

  @override
  String get bikeColor => 'Cor da moto';

  @override
  String get saveChanges => 'Salvar alterações';

  @override
  String get bikeNotFound => 'Moto não encontrada';

  @override
  String archived(Object displayName) {
    return '$displayName (arquivada)';
  }

  @override
  String get discussThisBike => 'Conversar sobre esta moto';

  @override
  String get unarchiveBike => 'Desarquivar moto';

  @override
  String get archiveDeleteBike => 'Arquivar ou excluir moto';

  @override
  String get totalDistance => 'Distância total';

  @override
  String get totalRides => 'Total de viagens';

  @override
  String get odometer => 'Hodômetro';

  @override
  String get engine => 'Motor';

  @override
  String get rideHistory => 'Histórico de viagens';

  @override
  String get importGpxAction => 'Importar GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Viagem importada: $distance. Agora ela conta na distância desta moto.';
  }

  @override
  String get gpxImportTooLarge =>
      'Este arquivo é grande demais para importar (máximo de 10 MB ou 100.000 pontos).';

  @override
  String get gpxImportNotGpx => 'Este não é um arquivo GPX.';

  @override
  String get gpxImportNoTrack =>
      'Este arquivo GPX não tem um trajeto com horários para importar.';

  @override
  String get gpxImportOverlapsRide =>
      'Você já tem uma viagem nesse horário, então esta não foi importada.';

  @override
  String get noRidesYetThis => 'Nenhuma viagem com esta moto ainda';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Remover $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'Arquivar esconde esta moto da garagem e das listas de escolha. Depois de 90 dias, a moto e todas as viagens e registros dela são excluídos para sempre. Até lá, você pode desarquivá-la.';

  @override
  String get deleteBikeAllIts => 'Excluir moto e todas as viagens';

  @override
  String get archiveBikeKeepRides => 'Arquivar moto (manter viagens)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Não foi possível arquivar esta moto: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Não foi possível excluir esta moto: $e';
  }

  @override
  String get bikeBackGarage => 'A moto voltou para a sua garagem';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Não foi possível desarquivar esta moto: $e';
  }

  @override
  String get deleteBikeQuestion => 'Excluir a moto e todas as viagens dela?';

  @override
  String get usingDefaultServiceIntervals =>
      'Usando os intervalos de manutenção padrão';

  @override
  String get serviceMaintenance => 'Serviços e manutenção';

  @override
  String nextSummary(Object summary) {
    return 'Próximo: $summary';
  }

  @override
  String get intervals => 'Intervalos';

  @override
  String get viewAll => 'Ver tudo';

  @override
  String get yourBikesTitle => 'Suas motos';

  @override
  String get viewProfile => 'Ver perfil';

  @override
  String get myPlaces => 'Meus lugares';

  @override
  String get noBikesYet => 'Nenhuma moto ainda';

  @override
  String get addFirstBikeGet => 'Adicione sua primeira moto para começar';

  @override
  String get setActive => 'Tornar ativa';

  @override
  String get totalLower => 'total';

  @override
  String get ridesLower => 'viagens';

  @override
  String get lastRide => 'última viagem';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Motos arquivadas ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount viagens · $totalDistanceM';
  }

  @override
  String get unarchive => 'Desarquivar';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Motos hibernando ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Lembretes pausados';

  @override
  String get hibernatedRemindersPausedLong =>
      'Hibernando: os lembretes de manutenção estão pausados. Acorde a moto para ver o que está vencendo; os prazos por tempo continuam de onde pararam.';

  @override
  String get wakeBike => 'Acordar';

  @override
  String get hibernateBike => 'Hibernar';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (hibernando)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Hibernar $bikeName?';
  }

  @override
  String get hibernateBikeBody =>
      'Para uma moto que vai ficar parada um tempo, como durante uma reforma. Nada é excluído: viagens, histórias, registros e fotos ficam. Ela sai da lista da garagem e das listas de escolha, e todos os lembretes de manutenção são pausados. Acorde a moto quando quiser em \"Motos hibernando\", no fim da garagem; os prazos por tempo continuam de onde pararam.';

  @override
  String get bikeHibernatedSnack => 'Moto hibernando. Lembretes pausados.';

  @override
  String get myFollowers => 'Meus seguidores';

  @override
  String get onlyMe => 'Só eu';

  @override
  String get blockedUsers => 'Usuários bloqueados';

  @override
  String get noBlockedUsers => 'Nenhum usuário bloqueado';

  @override
  String get errorLoadingUser => 'Erro ao carregar o usuário';

  @override
  String get unknownUser => 'Usuário desconhecido';

  @override
  String get unblock => 'Desbloquear';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Não foi possível salvar o perfil: $e';
  }

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get displayName => 'Nome de exibição';

  @override
  String get nickname => 'Apelido';

  @override
  String get shownCardsFeed => 'Aparece nos cartões e no feed';

  @override
  String get usernameField => 'Nome de usuário';

  @override
  String get n320LettersNumbers => '3-20 letras, números ou sublinhado';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Quem pode ver meu perfil';

  @override
  String get everyone => 'Todos';

  @override
  String get mutuals => 'Mútuos';

  @override
  String get whoCanSeeBikes => 'Quem pode ver minhas motos';

  @override
  String get garageProfileSeparateFrom =>
      'Sua garagem no seu perfil. É separado de quem pode ver o perfil em si.';

  @override
  String get tellRidersAboutYourself => 'Conte sobre você aos motociclistas';

  @override
  String get goodBioGetsMore => 'Uma boa bio atrai mais seguidores.';

  @override
  String get eGFzS =>
      'ex.: \"Piloto uma FZ-S em Curitiba. Estrada no fim de semana. Café e curvas.\"';

  @override
  String get saveBio => 'Salvar bio';

  @override
  String get privacySafety => 'Privacidade e segurança';

  @override
  String get manageAccountsHaveBlocked =>
      'Gerencie as contas que você bloqueou';

  @override
  String get seeDemoFeatureTour => 'Ver demo e tour pelo app';

  @override
  String get replayInteractiveFeatureGuides =>
      'Reveja os guias interativos e o passo a passo de segurança';

  @override
  String get sendBugReport => 'Enviar relato de erro';

  @override
  String get somethingBrokenLetTeam => 'Algo não funciona? Avise a equipe';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountQuestion => 'Excluir conta?';

  @override
  String get thisActionIrreversibleAll =>
      'Não dá para desfazer. Seu login e tudo o que está guardado neste celular são excluídos agora. Seus dados na nuvem (perfil, viagens e trajetos de GPS, motos, contatos de emergência, posts e mensagens) são excluídos manualmente em até 30 dias após o seu pedido. Para pedir, escreva para hello@blankframe.tech usando o e-mail do seu cadastro.';

  @override
  String get deletePermanently => 'Excluir para sempre';

  @override
  String get deletingAccount => 'Excluindo a conta...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Erro ao excluir a conta: $e';
  }

  @override
  String get syncIssues => 'Problemas de sincronização';

  @override
  String get n1UpdateCouldntBe => '1 atualização não pôde ser enviada';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count atualizações não puderam ser enviadas';
  }

  @override
  String get rideShare => 'Compartilhamento de viagem';

  @override
  String get endingLiveShare => 'Encerramento de link ao vivo';

  @override
  String get maintenanceLog => 'Registro de manutenção';

  @override
  String get cloudUpdate => 'Atualização na nuvem';

  @override
  String get everythingSynced => 'Tudo sincronizado';

  @override
  String get synced => 'Sincronizado';

  @override
  String get couldntSyncYetWell =>
      'Ainda não foi possível sincronizar. Vamos continuar tentando em segundo plano.';

  @override
  String get discardThisUpdate => 'Descartar esta atualização?';

  @override
  String get itWontBeSent => 'Ela não será enviada. Não dá para desfazer.';

  @override
  String get signViewProfile => 'Entre para ver seu perfil';

  @override
  String get userBlocked => 'Usuário bloqueado';

  @override
  String get reportUser => 'Denunciar usuário';

  @override
  String get blockUser => 'Bloquear usuário';

  @override
  String couldntBlockRider(String error) {
    return 'Não foi possível bloquear este motociclista: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Link com senha (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Todas as viagens são compartilhadas em /r/@username, e o link guarda o ponto onde sua última viagem terminou (útil se o celular cair). Só quem tem a sua senha pode abrir. Vem desativado. O botão Compartilhar durante a viagem continua criando um link só daquela viagem.';

  @override
  String get publicLiveLinkPasswordTitle => 'Senha do link';

  @override
  String get publicLiveLinkPasswordBody =>
      'Quem abrir seu link precisa digitar esta senha. Use pelo menos 12 caracteres e passe só para quem você confia. Uma senha nova desativa a antiga. As viagens aparecem ao vivo a partir da próxima.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Use pelo menos 12 caracteres.';

  @override
  String get publicLiveLinkChangePassword => 'Mudar senha';

  @override
  String get publicLiveLinkSave => 'Salvar';

  @override
  String get audienceAnyFollower => 'Qualquer pessoa que siga você';

  @override
  String get tapEditFinishSetting =>
      'Toque em Editar para terminar de configurar seu perfil';

  @override
  String get riderNotFound => 'Motociclista não encontrado';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Rodando com a gente desde $createdAt';
  }

  @override
  String get followersLabel => 'seguidores';

  @override
  String get followingLabel => 'seguindo';

  @override
  String get message => 'Mensagem';

  @override
  String get totalDistanceLower => 'distância total';

  @override
  String get ridesLogged => 'viagens registradas';

  @override
  String get badges => 'Medalhas';

  @override
  String get noBadgesEarnedYet => 'Nenhuma medalha conquistada ainda';

  @override
  String get myGarageLower => 'Minha garagem';

  @override
  String get garage => 'Garagem';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Quem pode ver minhas motos — mude em Editar';

  @override
  String get thisProfilePrivate => 'Este perfil é privado';

  @override
  String get youreOffline => 'Você está offline';

  @override
  String get couldntLoadProfile => 'Não foi possível carregar o perfil';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Zerar $count itens',
      one: 'Zerar 1 item',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides viagens',
      one: '1 viagem',
    );
    return 'Isso exclui para sempre $_temp0, com suas rotas, e o registro de manutenção desta moto, neste celular e na nuvem. Digite \"$expected\" para confirmar.';
  }

  @override
  String get svcTypeOilChange => 'Troca de óleo';

  @override
  String get svcTypeAirFilter => 'Filtro de ar';

  @override
  String get svcTypeChain => 'Lubrif. da corrente';

  @override
  String get svcTypeTire => 'Checagem dos pneus';

  @override
  String get svcTypeRadiatorCoolant => 'Radiador / Arrefecimento';

  @override
  String get svcTypeFrontDiscPads => 'Pastilhas dianteiras';

  @override
  String get svcTypeRearDrumPads => 'Lonas traseiras';

  @override
  String get svcTypeBrakeFluid => 'Fluido de freio';

  @override
  String get svcTypeSparkPlug => 'Vela de ignição';

  @override
  String get svcTypeBattery => 'Bateria';

  @override
  String get svcTypeValveClearance => 'Folga das válvulas';

  @override
  String get svcTypeClutchCable => 'Cabo da embreagem';

  @override
  String get svcTypeSuspension => 'Suspensão';

  @override
  String get svcTypeOilFilter => 'Filtro de óleo';

  @override
  String get svcTypeChainTension => 'Folga e tensão da corrente';

  @override
  String get svcTypeBrakeRotors => 'Discos de freio';

  @override
  String get svcTypeForkSeals => 'Óleo e retentores da bengala';

  @override
  String get svcTypeWheelBearings => 'Rolamentos das rodas';

  @override
  String get svcTypeDriveBelt => 'Correia de transmissão';

  @override
  String get svcTypeThrottleCables => 'Acelerador e cabos';

  @override
  String get svcTypeFuel => 'Combustível';

  @override
  String get svcTypeCustom => 'Personalizado';

  @override
  String get svcDescOilChange => 'Drenar o óleo do motor e colocar óleo novo.';

  @override
  String get svcDescOilFilter =>
      'Trocar o filtro de óleo para evitar acúmulo de sujeira.';

  @override
  String get svcDescAirFilter =>
      'Limpar ou trocar o filtro de ar para manter um bom fluxo.';

  @override
  String get svcDescChain =>
      'Limpar a sujeira da estrada e lubrificar a corrente.';

  @override
  String get svcDescChainTension =>
      'Verificar a folga da corrente e alinhar o eixo traseiro.';

  @override
  String get svcDescTire =>
      'Verificar a pressão, o desgaste e o ressecamento dos pneus.';

  @override
  String get svcDescRadiatorCoolant =>
      'Drenar e repor o fluido de arrefecimento.';

  @override
  String get svcDescFrontDiscPads =>
      'Verificar a espessura das pastilhas de freio dianteiras.';

  @override
  String get svcDescRearDrumPads =>
      'Inspecionar as pastilhas ou lonas do freio traseiro.';

  @override
  String get svcDescBrakeFluid => 'Sangrar e repor o fluido de freio DOT.';

  @override
  String get svcDescSparkPlug =>
      'Verificar a folga do eletrodo ou trocar as velas.';

  @override
  String get svcDescBattery => 'Testar a tensão, as conexões e a carga.';

  @override
  String get svcDescValveClearance =>
      'Medir e ajustar a folga das válvulas de admissão e escape.';

  @override
  String get svcDescClutchCable =>
      'Verificar a folga do manete e lubrificar o cabo da embreagem.';

  @override
  String get svcDescThrottleCables =>
      'Verificar a folga e o retorno do acelerador e lubrificar os cabos.';

  @override
  String get svcDescSuspension =>
      'Verificar o amortecedor traseiro e as buchas do link.';

  @override
  String get svcDescForkSeals =>
      'Verificar vazamento nos retentores da bengala e trocar o óleo.';

  @override
  String get svcDescBrakeRotors =>
      'Medir a espessura dos discos de freio e ver se estão empenados.';

  @override
  String get svcDescWheelBearings =>
      'Verificar folga ou aspereza nos rolamentos dianteiros e traseiros.';

  @override
  String get svcDescDriveBelt =>
      'Verificar a deflexão, os dentes e a tensão da correia.';

  @override
  String get svcDescFuel =>
      'Acompanhar abastecimentos, autonomia e tipo de combustível.';

  @override
  String get svcDescCustom => 'Item de manutenção definido por você.';

  @override
  String get maintCatEngine => 'Motor e fluidos';

  @override
  String get maintCatDrivetrain => 'Transmissão e comandos';

  @override
  String get maintCatBraking => 'Sistema de freios';

  @override
  String get maintCatChassisElectrical => 'Chassi e elétrica';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · venceu há $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · vence em $km km';
  }

  @override
  String get noReviewsYet => 'Nenhuma avaliação ainda';

  @override
  String get pickLocationMapFirst => 'Primeiro escolha o local no mapa.';

  @override
  String get takeAPhoto => 'Tirar uma foto';

  @override
  String get chooseFromGallery => 'Escolher da galeria';

  @override
  String get couldNotOpenCamera =>
      'Não foi possível abrir a câmera ou a galeria.';

  @override
  String get couldntLookThatSpot =>
      'Não foi possível identificar esse ponto — descreva você mesmo.';

  @override
  String get photoDidntUploadSaving =>
      'A foto não foi enviada — salvando o lugar sem ela.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Não foi possível adicionar o lugar: $e';
  }

  @override
  String get addPhotoOptional => 'Adicionar uma foto (opcional)';

  @override
  String get shopfrontPictureMakesThis =>
      'Uma foto da fachada ajuda a reconhecer o lugar';

  @override
  String get couldntLoadThatPhoto => 'Não foi possível carregar essa foto';

  @override
  String get replacePhoto => 'Trocar foto';

  @override
  String get removePhoto => 'Remover foto';

  @override
  String get addPlace => 'Adicionar lugar';

  @override
  String get location => 'Localização';

  @override
  String get category => 'Categoria';

  @override
  String get nameStar => 'Nome *';

  @override
  String get eGRahmanMotors => 'ex.: Moto Peças Silva';

  @override
  String get addressOptional => 'Endereço (opcional)';

  @override
  String get eGBesideOmuk => 'ex.: Ao lado da escola, no Centro';

  @override
  String get writeItWayYoud =>
      'Escreva como você explicaria a um amigo: pontos de referência, não o endereço formal. \"Ao lado da escola\" ou \"logo depois da rotatória\" ajuda bem mais aqui.';

  @override
  String get lookingUp => 'Procurando…';

  @override
  String get usePinsArea => 'Usar a área do marcador';

  @override
  String get phoneOptional => 'Telefone (opcional)';

  @override
  String get hoursOptional => 'Horário (opcional)';

  @override
  String get eG9am9pm => 'ex.: 9h - 21h, ou 24 horas';

  @override
  String get haventAddedAnyPlaces => 'Você ainda não adicionou nenhum lugar';

  @override
  String verified(Object displayName) {
    return '$displayName · Verificado';
  }

  @override
  String get youveAlreadyReviewedThis => 'Você já avaliou este lugar.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Não foi possível enviar a avaliação: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'As fotos não foram enviadas ($e). Sua avaliação foi mantida — toque em Enviar avaliação para tentar de novo.';
  }

  @override
  String get place => 'Lugar';

  @override
  String get placeNotFound => 'Lugar não encontrado';

  @override
  String get addReview => 'Adicione sua avaliação';

  @override
  String get rateThisPlace => 'Avaliar este lugar';

  @override
  String get shareExperience => 'Conte sua experiência...';

  @override
  String get submitReview => 'Enviar avaliação';

  @override
  String get reviews => 'Avaliações';

  @override
  String get noReviewsYetBe => 'Nenhuma avaliação ainda — seja o primeiro!';

  @override
  String get officialPoint => 'Ponto oficial';

  @override
  String get n00Reviews => '★ 0 (0 avaliações)';

  @override
  String get couldntOpenMapsApp =>
      'Não foi possível abrir um app de mapas para traçar a rota';

  @override
  String get couldntOpenDialler => 'Não foi possível abrir o discador';

  @override
  String get call => 'Ligar';

  @override
  String get youLabel => 'Você';

  @override
  String get recordThisRideThrottleiq => 'Gravar esta viagem no ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Seu app de mapas mostra o caminho. Ao mesmo tempo, o ThrottleIQ pode gravar a viagem em segundo plano.';

  @override
  String get recordGo => 'Gravar e ir';

  @override
  String get justDirections => 'Só o caminho';

  @override
  String get dontAskAgain => 'Não perguntar de novo';

  @override
  String get noNewPlacesFound => 'Nenhum lugar novo por perto';

  @override
  String couldNotImportNearby(Object e) {
    return 'Não foi possível importar os lugares próximos: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Importar lugares próximos do OpenStreetMap';

  @override
  String get allFilter => 'Todos';

  @override
  String get browseRoutes => 'Ver rotas →';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get placesCommunityNote =>
      'Este mapa é feito por motociclistas como você. Quanto mais gente perto de você adicionar lugares, melhor ele fica. Conhece uma boa oficina? Adicione.';

  @override
  String get inviteFriendsNote =>
      'Rodar com amigos é melhor. Convide quem anda de moto com você.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Registro meus rolês de moto com o ThrottleIQ. Baixe e venha rodar comigo: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Nenhum lugar por perto ainda';

  @override
  String get addGarageFuelPump =>
      'Adicione uma oficina, um posto, uma loja de peças ou um café de motociclistas para ajudar os outros.';

  @override
  String get addPlaceLower => 'Adicionar lugar';

  @override
  String get placesHubTabPlaces => 'Lugares';

  @override
  String get placesHubTabRoutes => 'Rotas';

  @override
  String get placesHubTabSaved => 'Salvos';

  @override
  String get placesSearchHint => 'Buscar postos, oficinas, cafés…';

  @override
  String get placesClearSearch => 'Limpar busca';

  @override
  String get placesFiltersTooltip => 'Filtros';

  @override
  String get placesMapView => 'Mapa';

  @override
  String get placesFullMap => 'Mapa em tela cheia';

  @override
  String get placesExitFullMap => 'Sair da tela cheia';

  @override
  String get placesListView => 'Lista';

  @override
  String get placesLocateMe => 'Centralizar em mim';

  @override
  String get placesRadiusLabel => 'Raio de busca';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Ordenar por';

  @override
  String get placesSortDistance => 'Mais perto';

  @override
  String get placesSortRating => 'Melhor nota';

  @override
  String get placesVerifiedOnly => 'Só lugares verificados';

  @override
  String get placesVerifiedOnlyHint => 'Conferidos pela equipe do ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'O que oferece';

  @override
  String get placesFiltersReset => 'Redefinir';

  @override
  String get placesNoMatches => 'Nenhum lugar encontrado';

  @override
  String get placesNoMatchesHint =>
      'Tente um raio maior, outra categoria ou menos filtros.';

  @override
  String get placesClearFilters => 'Limpar filtros';

  @override
  String placesWidenRadius(String km) {
    return 'Buscar em $km km';
  }

  @override
  String get placesSearchWider => 'Ampliar busca';

  @override
  String placesSearchingWider(String km) {
    return 'Ampliando a busca: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Nada em um raio de $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Limite de busca ampliada atingido por enquanto. Mostrando só lugares próximos; tente mais tarde.';

  @override
  String get placesWideSearchCoolDown =>
      'Espere alguns segundos antes de ampliar a busca de novo.';

  @override
  String get placesWideSearchPaused =>
      'A busca ampliada fica desativada enquanto o ThrottleIQ estiver acima do limite diário do servidor.';

  @override
  String get placesWideSearchFailed =>
      'Não foi possível ampliar a busca. Verifique sua conexão e tente de novo.';

  @override
  String get placeTagOpen24h => 'Aberto 24 horas';

  @override
  String get placeTagOctane95 => '95 octanas';

  @override
  String get placeTagDigitalPayment => 'Pagamento digital';

  @override
  String get placeTagEfiDiagnostics => 'Diagnóstico de injeção';

  @override
  String get placeTagPunctureRepair => 'Conserto de pneu';

  @override
  String get placeTagPaddockStand => 'Cavalete';

  @override
  String get placeTagGenuineParts => 'Peças originais';

  @override
  String get placeTagBikeParking => 'Vaga para moto';

  @override
  String get placeTagRestrooms => 'Banheiro';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Verificado';

  @override
  String get placeRiderApproved => 'Aprovado por motociclistas';

  @override
  String get placeRiderApprovedHint =>
      'Nota 4,5★ ou mais de pelo menos 5 motociclistas do ThrottleIQ';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motociclistas',
      one: '1 motociclista',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Salvar';

  @override
  String get placeSavedLabel => 'Salvo';

  @override
  String get placeSavedSnack => 'Salvo — veja na aba Salvos, mesmo offline';

  @override
  String get placeUnsavedSnack => 'Removido dos lugares salvos';

  @override
  String get placeSaveFailed =>
      'Não foi possível atualizar seus lugares salvos';

  @override
  String radarWithin(String km) {
    return 'em até $km km';
  }

  @override
  String get placesScanOsmTitle => 'Nada mapeado aqui ainda';

  @override
  String get placesScanOsmBody =>
      'O ThrottleIQ pode trazer postos, oficinas e lojas de peças desta área do OpenStreetMap, o mapa livre da comunidade. Isso só acontece quando você toca, e nenhum lugar é adicionado duas vezes.';

  @override
  String get placesScanOsm => 'Buscar no OpenStreetMap';

  @override
  String get placesScanning => 'Buscando…';

  @override
  String get placesOsmDialogTitle => 'Importar do OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Adiciona os postos, as oficinas e as lojas de peças em até $km km que o OpenStreetMap conhece e o ThrottleIQ ainda não. Lugares que já estão aqui não são duplicados.';
  }

  @override
  String get placesOsmImportAction => 'Importar';

  @override
  String get placesMoreActions => 'Mais';

  @override
  String get placesAddedByMe => 'Lugares que adicionei';

  @override
  String get placesLocationDeniedTitle => 'O ThrottleIQ não vê sua localização';

  @override
  String get placesAllowLocation => 'Permitir localização';

  @override
  String get placesGpsOffTitle => 'O GPS está desligado';

  @override
  String get placesOfflineTitle => 'Você está offline';

  @override
  String get placesOfflineBody =>
      'Os lugares próximos precisam de conexão. Seus lugares salvos funcionam offline.';

  @override
  String get placesOpenSaved => 'Abrir lugares salvos';

  @override
  String get savedPlacesEmptyTitle => 'Nenhum lugar salvo ainda';

  @override
  String get savedPlacesEmptyBody =>
      'Toque no ícone de salvar de qualquer lugar para guardá-lo aqui. Os lugares salvos funcionam mesmo sem sinal.';

  @override
  String get savedPlacesContributedBody =>
      'Veja e gerencie os pontos que você adicionou para outros motociclistas.';

  @override
  String get addPlaceFeaturesLabel => 'O que oferece (opcional)';

  @override
  String get addPlaceFeaturesHint =>
      'O que o próximo motociclista vai gostar de saber?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares',
      one: '1 lugar',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Não foi possível atualizar a visibilidade: $e';
  }

  @override
  String get deleteRouteQuestion => 'Excluir rota?';

  @override
  String get thisRemovesSavedRoute =>
      'Isso remove a rota salva. A viagem que deu origem a ela não muda.';

  @override
  String get deleteRouteTitle => 'Excluir rota';

  @override
  String get routeNotFound => 'Rota não encontrada';

  @override
  String get turns => 'Curvas';

  @override
  String get ridden => 'Percorrida';

  @override
  String get privateLabel => 'Privada';

  @override
  String get anyRiderCanFind =>
      'Qualquer motociclista pode encontrar e percorrer esta rota';

  @override
  String get onlyCanSeeThis => 'Só você pode ver esta rota';

  @override
  String get startNavigation => 'Iniciar navegação';

  @override
  String get turnByTurn => 'Passo a passo';

  @override
  String get derivedFromRecordedTrack =>
      'Baseado no trajeto gravado — as distâncias são ao longo da rota.';

  @override
  String get sharedByAnotherRider => 'Compartilhada por outro motociclista';

  @override
  String sharedBy(Object value) {
    return 'Compartilhada por $value';
  }

  @override
  String get canRideItBut =>
      'Você pode percorrê-la, mas só o dono pode alterá-la ou excluí-la.';

  @override
  String get locationPermissionOffSo =>
      'A permissão de localização está desativada, então não dá para acompanhar as curvas. Ative nos Ajustes para navegar.';

  @override
  String get locationServicesOffTurn =>
      'Os serviços de localização estão desativados. Ative-os para navegar.';

  @override
  String get thisRouteHasNo => 'Esta rota não tem um trajeto para seguir.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Fora da rota — a $distanceM da linha';
  }

  @override
  String get remaining => 'Restante';

  @override
  String get eta => 'Chegada';

  @override
  String get end => 'Encerrar';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '${hours}h ${minutes}min';
  }

  @override
  String navInDistance(Object distance) {
    return 'em $distance';
  }

  @override
  String get navArrivedStillRecording => 'Você chegou — ainda gravando';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Navegação desligada. Sua viagem continua gravando.';

  @override
  String get navStopGuidance => 'Parar navegação';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns curvas';
  }

  @override
  String get navRecordsRideExplainer =>
      'Seguir esta rota grava uma viagem, exatamente como o botão Gravar.';

  @override
  String get navAttachExplainer =>
      'A navegação será adicionada à viagem que você já está gravando.';

  @override
  String get navStartRideAndGuide => 'Iniciar viagem e me guiar';

  @override
  String get navGuideOnThisRide => 'Me guiar nesta viagem';

  @override
  String followedRoutePill(Object name) {
    return 'Seguiu $name';
  }

  @override
  String get routes => 'Rotas';

  @override
  String get myRoutes => 'Minhas rotas';

  @override
  String get discover => 'Descobrir';

  @override
  String get noSavedRoutesYet => 'Nenhuma rota salva ainda';

  @override
  String get noPublicRoutesYet => 'Nenhuma rota pública ainda';

  @override
  String get finishRideThenTap =>
      'Termine uma viagem e toque em \"Salvar como rota\" na tela de compartilhar.';

  @override
  String get publicRoutesOtherRiders =>
      'As rotas públicas que outros motociclistas salvarem aparecem aqui.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · percorrida $timesRidden×';
  }

  @override
  String get thisRideHasNo =>
      'Esta viagem não tem um trajeto para salvar como rota.';

  @override
  String get routeSaved => 'Rota salva';

  @override
  String get loadingTrack => 'Carregando trajeto…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount pontos';
  }

  @override
  String get routeName => 'Nome da rota';

  @override
  String get eGDhakaMawa => 'ex.: São Paulo – Santos de manhã';

  @override
  String get giveRouteName => 'Dê um nome à rota';

  @override
  String get roadSurfaceBestTime => 'Tipo de piso, melhor horário, onde parar…';

  @override
  String get saveRoute => 'Salvar rota';

  @override
  String get topSpeed => 'Vel. máxima';

  @override
  String get bestScore => 'Melhor nota';

  @override
  String get allRides => 'Todas as viagens';

  @override
  String get noRidesYetDot => 'Nenhuma viagem ainda.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Mostrando $shownCount de $sortedCount';
  }

  @override
  String get distanceLower => 'distância';

  @override
  String get topLower => 'máx.';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount freadas bruscas',
      one: '1 freada brusca',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount trancos',
      one: '1 tranco',
    );
    return '$_temp0 · $rapidAccelCount acel. bruscas · $_temp1';
  }

  @override
  String get journey => 'Sua jornada';

  @override
  String get goRideStartJourney => 'Faça uma viagem para começar sua jornada.';

  @override
  String get totalKm => 'km no total';

  @override
  String level(Object level, Object rank) {
    return 'Nível $level · $rank';
  }

  @override
  String get distanceOverTime => 'Distância ao longo do tempo';

  @override
  String get avgSpeedOverTime => 'Vel. média ao longo do tempo';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount de $badgesCount conquistadas';
  }

  @override
  String get avgSpeedLower => 'vel. média';

  @override
  String get topSpeedLower => 'vel. máxima';

  @override
  String get score => 'nota';

  @override
  String get recentRides => 'Viagens recentes';

  @override
  String get rides => 'Suas viagens';

  @override
  String shown(Object showing, Object total) {
    return 'Mostrando $showing de $total';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount de $badgesCount conquistadas';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Você: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Próxima: $def — faltam $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Todos os níveis conquistados. Não falta mais nada aqui.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Conquistada. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Você está em $progress de $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Ainda não há viagens suficientes';

  @override
  String get ridesAnalyticsTab => 'Análises';

  @override
  String get ridesHistoryTab => 'Histórico';

  @override
  String riderLevel(int level) {
    return 'Nível $level';
  }

  @override
  String get chartDistancePerRide => 'Distância por viagem';

  @override
  String get chartWeeklyDistance => 'Distância por semana';

  @override
  String get chartAvgSpeed => 'Velocidade média';

  @override
  String get chartTopSpeed => 'Velocidade máxima';

  @override
  String get chartRideDuration => 'Duração da viagem';

  @override
  String get chartMovingVsStopped => 'Rodando x parado';

  @override
  String get chartJamTime => 'Tempo parado no trânsito';

  @override
  String get chartRidingScore => 'Nota de pilotagem';

  @override
  String get chartHardBraking => 'Freadas bruscas';

  @override
  String get chartRapidAccel => 'Acelerações bruscas';

  @override
  String get chartOverspeed => 'Alertas de velocidade por viagem';

  @override
  String get chartMaxLean => 'Inclinação máxima por viagem';

  @override
  String get chartPeakG => 'Pico de g em curva por viagem';

  @override
  String get chartElevationGain => 'Subida acumulada por viagem';

  @override
  String get chartActivityCalendar => 'Dias rodados';

  @override
  String get chartHourOfDay => 'Viagens por hora do dia';

  @override
  String get chartWeekday => 'Viagens por dia da semana';

  @override
  String get chartDistanceByBike => 'Distância por moto';

  @override
  String get chartLongestRides => 'Viagens mais longas';

  @override
  String get analyticsRange7d => '7D';

  @override
  String get analyticsRange30d => '30D';

  @override
  String get analyticsRange90d => '90D';

  @override
  String get analyticsRange1y => '1A';

  @override
  String get analyticsRangeAll => 'Tudo';

  @override
  String get analyticsMin => 'Mín.';

  @override
  String get analyticsMax => 'Máx.';

  @override
  String get analyticsAvg => 'Média';

  @override
  String get analyticsTotal => 'Total';

  @override
  String get analyticsTrend => 'vs. anterior';

  @override
  String get analyticsNoTrend => 'Sem dados anteriores';

  @override
  String get analyticsInsight => 'Destaque';

  @override
  String get analyticsData => 'Dados';

  @override
  String get analyticsDownloadData => 'Baixar dados';

  @override
  String get analyticsExportFailed => 'Não foi possível exportar os dados';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Data';

  @override
  String get analyticsColWeekOf => 'Semana de';

  @override
  String get analyticsColHour => 'Hora';

  @override
  String get analyticsColDay => 'Dia';

  @override
  String get analyticsColBike => 'Moto';

  @override
  String get analyticsColRides => 'Viagens';

  @override
  String get analyticsColMoving => 'Rodando';

  @override
  String get analyticsColStopped => 'Parado';

  @override
  String get analyticsColLateral => 'Curva';

  @override
  String get analyticsColAccel => 'Aceleração';

  @override
  String get analyticsColBrake => 'Frenagem';

  @override
  String get analyticsColClimb => 'Subida';

  @override
  String get analyticsColDescent => 'Descida';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'viagens';

  @override
  String get analyticsUnitEvents => 'eventos';

  @override
  String get analyticsUnknownBike => 'Moto desconhecida';

  @override
  String get yearInReviewTitle => 'Retrospectiva do ano';

  @override
  String yearInReviewHeading(String year) {
    return 'Meu $year em duas rodas';
  }

  @override
  String get yearInReviewLongestRide => 'Viagem mais longa';

  @override
  String get yearInReviewFavouriteBike => 'Moto favorita';

  @override
  String get yearInReviewShareFailed =>
      'Não foi possível criar a imagem. Tente de novo.';

  @override
  String get yearInReviewLoadFailed =>
      'Não foi possível carregar suas viagens.';

  @override
  String get yearInReviewRideTime => 'Tempo rodando';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Mês com mais km';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs. $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Registre suas viagens de graça com o ThrottleIQ. Escaneie para baixar no Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Meu $year até agora em duas rodas';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs. mesmo período de $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Seu $year em duas rodas está pronto. Toque para ver e compartilhar.';
  }

  @override
  String get yearStoryCoverSub => 'Uma retrospectiva feita pelo ThrottleIQ';

  @override
  String get yearStoryFooter => 'Grátis no Google Play';

  @override
  String get yearStoryDistanceKicker => 'Distância rodada';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× a volta ao mundo';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% da volta ao mundo';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'De Dhaka a Cox\'s Bazar, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'Viagens no ano';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Em $days dias diferentes',
      one: 'Em 1 dia',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Maior sequência: $days dias seguidos';
  }

  @override
  String get yearStoryTimeKicker => 'Horas em cima da moto';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'São $days dias, 24 horas por dia';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Viagem média: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance rodados nesse mês';
  }

  @override
  String get yearStoryWeekdayKicker => 'Dia favorito para rodar';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% das minhas viagens';
  }

  @override
  String get yearStoryClockKicker => 'Meu relógio na estrada';

  @override
  String get yearStoryEarlyBird => 'Madrugador';

  @override
  String get yearStoryDaylight => 'Estradeiro diurno';

  @override
  String get yearStorySunset => 'Caçador de pôr do sol';

  @override
  String get yearStoryNightOwl => 'Coruja';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% das minhas viagens começaram ao amanhecer';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% das minhas viagens foram em plena luz do dia';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% das minhas viagens começaram perto do pôr do sol';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% das minhas viagens começaram depois de escurecer';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Em $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Rota: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× a minha viagem média';
  }

  @override
  String get yearStoryClimbKicker => 'Metros de subida';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× o Monte Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% do Monte Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Maior inclinação';

  @override
  String get yearStoryLeanNote => 'Estimada pelo GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count das minhas $total viagens';
  }

  @override
  String get yearStoryGrowthKicker => 'Subi de nível';

  @override
  String yearStoryGrowthMore(String year) {
    return 'mais quilômetros que em $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'mais quilômetros que no mesmo período de $year';
  }

  @override
  String get yearStoryMute => 'Silenciar música';

  @override
  String get yearStoryUnmute => 'Tocar música';

  @override
  String get yearStoryNext => 'Próxima página';

  @override
  String get yearStoryPrevious => 'Página anterior';

  @override
  String get yearStoryReplay => 'Ver de novo';

  @override
  String get yearStoryChooseYear => 'Escolher ano';

  @override
  String get yearStoryShareSlide => 'Compartilhar';

  @override
  String get yearStoryVideoKicker => 'Só mais uma coisa';

  @override
  String get yearStoryVideoTitle => 'Seu ano inteiro em um vídeo';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds segundos com música, no formato de Reels, Shorts e Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Criar vídeo';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Criando seu vídeo… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Mantenha esta tela aberta.';

  @override
  String get yearStoryVideoShare => 'Compartilhar vídeo';

  @override
  String get yearStoryVideoSave => 'Salvar nas fotos';

  @override
  String get yearStoryVideoSaved => 'Vídeo salvo nas suas fotos.';

  @override
  String get yearStoryVideoFailed =>
      'Não foi possível criar o vídeo. Tente de novo.';

  @override
  String get analyticsTapForDetails => 'Toque em um gráfico para ver detalhes';

  @override
  String get insightNotEnoughData =>
      'Ainda não há viagens suficientes neste período.';

  @override
  String insightTrendUp(String percent) {
    return '$percent% a mais que no período anterior.';
  }

  @override
  String insightTrendDown(String percent) {
    return '$percent% a menos que no período anterior.';
  }

  @override
  String get insightTrendFlat => 'Quase igual ao período anterior.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Seu máximo foi $value em $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Você roda mais por volta das $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'Seu dia com mais viagens: $day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$percent% da sua distância foi com a $bike.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Você rodou $current dias seguidos. Seu recorde é $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Sua maior sequência de dias rodados é $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Sua viagem mais longa foi de $value em $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean de $total viagens sem nenhuma ocorrência.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Você passou $percent% do tempo de viagem parado.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Sua maior inclinação foi de cerca de $value em $date. É uma estimativa do GPS, use só como referência.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viagens',
      one: '1 viagem',
    );
    return 'Você subiu $value no total em $_temp0.';
  }

  @override
  String get cropPhoto => 'Recortar foto';

  @override
  String get free => 'Livre';

  @override
  String get couldNotOpenThat => 'Não foi possível abrir essa foto.';

  @override
  String get couldNotSaveCropped => 'Não foi possível salvar a foto recortada.';

  @override
  String get done => 'Concluído';

  @override
  String get rotate => 'Girar';

  @override
  String get pleaseDescribeProblemBefore =>
      'Descreva o problema antes de enviar.';

  @override
  String get couldNotSendReport =>
      'Não foi possível enviar o relato. Tente de novo.';

  @override
  String get describeWhatHappenedUid =>
      'Descreva o que aconteceu. Seu UID e a versão do app são incluídos automaticamente.';

  @override
  String get eGMessagesWouldnt =>
      'ex.: \"As mensagens não são enviadas — apareceu um erro de permissão.\"';

  @override
  String get sending => 'Enviando…';

  @override
  String get sendReport => 'Enviar relato';

  @override
  String get startCaps => 'INÍCIO';

  @override
  String get finishCaps => 'FIM';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Ponto #$selectedPointIndex de $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount pontos de GPS • Toque na rota para ver cada ponto';
  }

  @override
  String get saveRouteTitle => 'Salvar rota';

  @override
  String get dragMapMovePin => 'Arraste o mapa para mover o marcador';

  @override
  String get noRouteRecorded => 'Nenhuma rota gravada';

  @override
  String get sortRecent => 'Recentes';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lugares importados do OpenStreetMap',
      one: '1 lugar importado do OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Você está offline. Verifique sua conexão com a internet e tente de novo.';

  @override
  String get errTimeout =>
      'Está demorando demais. Verifique sua conexão e tente de novo.';

  @override
  String get errNoPermission => 'Você não tem permissão para ver isto.';

  @override
  String get errNotFound => 'Não encontramos isso — pode ter sido removido.';

  @override
  String get errTooManyRequests =>
      'O banco de dados do ThrottleIQ está sobrecarregado porque há motociclistas demais usando o app agora. Tente de novo mais tarde.';

  @override
  String get overQuotaBar =>
      'O banco de dados do ThrottleIQ está sobrecarregado porque há motociclistas demais usando o app agora. Seus dados estão seguros neste celular e serão enviados automaticamente, em geral dentro de um dia.';

  @override
  String get errNotReady =>
      'Isto ainda não está pronto. Tente de novo em alguns minutos.';

  @override
  String get errLoadGeneric => 'Algo deu errado ao carregar. Tente de novo.';

  @override
  String get errUnknown => 'Ocorreu um erro desconhecido';

  @override
  String get authUserNotFound =>
      'Nenhuma conta encontrada com este e-mail. Crie uma conta primeiro.';

  @override
  String get authWrongPassword => 'Senha incorreta. Tente de novo.';

  @override
  String get authInvalidEmail => 'Endereço de e-mail inválido.';

  @override
  String get authUserDisabled => 'Esta conta foi desativada.';

  @override
  String get authOperationNotAllowed => 'O login com e-mail não está ativado.';

  @override
  String get authTooManyRequests =>
      'Muitas tentativas de login. Tente de novo mais tarde.';

  @override
  String get authInvalidCredential => 'E-mail ou senha inválidos.';

  @override
  String get authEmailInUse => 'Já existe uma conta com este e-mail.';

  @override
  String get authWeakPassword =>
      'Senha fraca demais. Use pelo menos 6 caracteres.';

  @override
  String get authNetworkFailed =>
      'Erro de rede. Verifique sua conexão com a internet.';

  @override
  String get authAccountExistsDifferent =>
      'Já existe uma conta com este e-mail, mas com outra forma de login.';

  @override
  String get errNetworkFailed =>
      'Falha na conexão de rede. Verifique sua internet.';

  @override
  String get errPermissionDenied =>
      'Permissão negada. Verifique os ajustes da sua conta.';

  @override
  String get errGeneric => 'Algo deu errado. Tente de novo.';

  @override
  String get errLocationOff =>
      'A localização está desativada. Ative o GPS nos ajustes do aparelho para usar este recurso.';

  @override
  String get errLocationPermission =>
      'Este recurso precisa da permissão de localização. Conceda em Ajustes → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Não foi possível obter sua localização. Verifique se o GPS está ligado e tente de novo.';

  @override
  String authGeneric(String error) {
    return 'Erro de autenticação: $error';
  }

  @override
  String get placeCatFuel => 'Combustível';

  @override
  String get placeCatGarage => 'Oficina';

  @override
  String get placeCatParts => 'Peças';

  @override
  String get placeCatAiCamera => 'Radar com IA';

  @override
  String get placeCatPolice => 'Polícia / Blitz';

  @override
  String get placeCatRecreation => 'Lazer';

  @override
  String get greetLateNight1 => 'Rolê de madrugada, é?';

  @override
  String get greetLateNight2 => 'A esta hora, a estrada é sua.';

  @override
  String get greetLateNight3 => 'Sem sono? Vai rodar.';

  @override
  String greetLateNight4(String name) {
    return 'Ruas vazias, $name.';
  }

  @override
  String get greetLateNight5 => 'Só você na rua.';

  @override
  String get greetEarlyMorning1 => 'Saia antes do trânsito.';

  @override
  String get greetEarlyMorning2 => 'Motor frio, rua livre.';

  @override
  String get greetEarlyMorning3 => 'Rodar ao amanhecer é outra coisa.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Já de pé, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'O primeiro na rua.';

  @override
  String greetMorning1(String name) {
    return 'Bom dia, $name.';
  }

  @override
  String get greetMorning2 => 'Quando você quiser.';

  @override
  String get greetMorning3 => 'Primeiro o café, depois as curvas.';

  @override
  String get greetMorning4 => 'Tanque cheio, dia novo.';

  @override
  String greetMorning5(String name) {
    return 'Para onde, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Boa tarde, $name.';
  }

  @override
  String get greetAfternoon2 => 'Dia bom para rodar.';

  @override
  String get greetAfternoon3 => 'O sol saiu. A estrada chama.';

  @override
  String greetAfternoon4(String name) {
    return 'Caminho mais longo, $name?';
  }

  @override
  String get greetAfternoon5 => 'Hora perfeita para dar uma escapada.';

  @override
  String greetEvening1(String name) {
    return 'E aí, $name!';
  }

  @override
  String get greetEvening2 => 'Fim de tarde dourado. Vai.';

  @override
  String greetEvening3(String name) {
    return 'Rolê no pôr do sol, $name?';
  }

  @override
  String get greetEvening4 => 'Fim do expediente. Capacete na cabeça.';

  @override
  String get greetEvening5 => 'A melhor luz do dia.';

  @override
  String get greetNight1 => 'Na estrada à noite.';

  @override
  String get greetNight2 => 'Mais uma volta antes de dormir?';

  @override
  String greetNight3(String name) {
    return 'Ruas tranquilas, $name.';
  }

  @override
  String get greetNight4 => 'Ar fresco, pistas vazias.';

  @override
  String greetNight5(String name) {
    return 'Farol aceso, $name.';
  }

  @override
  String get greetingNameFallback => 'motociclista';

  @override
  String get quote0Setup => 'Sua viagem,';

  @override
  String get quote0Payoff => 'mais inteligente.';

  @override
  String get quote1Setup => 'Duas rodas,';

  @override
  String get quote1Payoff => 'um só coração.';

  @override
  String get quote2Setup => 'Cada viagem,';

  @override
  String get quote2Payoff => 'uma história que vale registrar.';

  @override
  String get quote3Setup => 'Confie no acelerador,';

  @override
  String get quote3Payoff => 'respeite a estrada.';

  @override
  String get quote4Setup => 'A estrada à frente';

  @override
  String get quote4Payoff => 'é o único plano de que você precisa.';

  @override
  String get quote5Setup => 'Sinta o vento,';

  @override
  String get quote5Payoff => 'a estrada é sua.';

  @override
  String get quote6Setup => 'Suave é rápido.';

  @override
  String get quote6Payoff => 'Rápido é suave.';

  @override
  String get quote7Setup => 'Algumas estradas';

  @override
  String get quote7Payoff => 'a gente não esquece.';

  @override
  String get quote8Setup => 'Corra atrás do horizonte,';

  @override
  String get quote8Payoff => 'não do corte de giro.';

  @override
  String get quote9Setup => 'É rodando';

  @override
  String get quote9Payoff => 'que a máquina vira sua.';

  @override
  String get quote10Setup => 'Cada troca de marcha';

  @override
  String get quote10Payoff => 'é uma decisão.';

  @override
  String get quote11Setup => 'Vá longe.';

  @override
  String get quote11Payoff => 'Vá com juízo.';

  @override
  String get quote12Setup => 'As melhores viagens';

  @override
  String get quote12Payoff => 'começam sem plano.';

  @override
  String get quote13Setup => 'Duas rodas,';

  @override
  String get quote13Payoff => 'estradas infinitas.';

  @override
  String get quote14Setup => 'Embalo é';

  @override
  String get quote14Payoff => 'um tipo de liberdade.';

  @override
  String get quote15Setup => 'Leia a estrada';

  @override
  String get quote15Payoff => 'antes que ela leia você.';

  @override
  String get noRatingsYet => 'Nenhuma nota ainda';

  @override
  String get statusOverdue => 'Vencido';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Possível acidente';

  @override
  String scoreValue(int score) {
    return 'Nota $score';
  }

  @override
  String get activePill => 'Ativa';

  @override
  String get captionLabel => 'Legenda';

  @override
  String get commentsLabel => 'Comentários';

  @override
  String get ridersLabel => 'Motociclistas';

  @override
  String get rankNewRider => 'Novato';

  @override
  String get rankWeekendRider => 'Piloto de fim de semana';

  @override
  String get rankSteadyCruiser => 'Ritmo constante';

  @override
  String get rankRoadRegular => 'Presença na estrada';

  @override
  String get rankSeasonedRider => 'Experiente';

  @override
  String get rankRoadMaster => 'Mestre da estrada';

  @override
  String get tiersLabel => 'Níveis';

  @override
  String get rankVeteran => 'Veterano';

  @override
  String get badgeFamFirstName => 'Primeira viagem';

  @override
  String get badgeFamFirstAbout =>
      'Onde todo motociclista começa — sua primeira viagem gravada.';

  @override
  String get badgeFamFirstReq => 'Grave sua primeira viagem.';

  @override
  String get badgeRungFirstRide => 'Primeira viagem';

  @override
  String get badgeFamRidesName => 'Viagens';

  @override
  String get badgeFamRidesAbout => 'Quantas viagens você já gravou até hoje.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Grave $n viagens.';
  }

  @override
  String get badgeRungRides10 => '10 viagens';

  @override
  String get badgeRungRides25 => '25 viagens';

  @override
  String get badgeRungRides50 => '50 viagens';

  @override
  String get badgeRungRides100 => '100 viagens';

  @override
  String get badgeRungRides250 => '250 viagens';

  @override
  String get badgeFamDistanceName => 'Distância';

  @override
  String get badgeFamDistanceAbout =>
      'Distância total de todas as viagens que você gravou.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Rode $n km no total.';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1.000 km';

  @override
  String get badgeRungKm2500 => '2.500 km';

  @override
  String get badgeRungKm5000 => '5.000 km';

  @override
  String get badgeFamLongRideName => 'Viagem mais longa';

  @override
  String get badgeFamLongRideAbout =>
      'A distância da sua viagem gravada mais longa.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Rode $n km em uma só viagem.';
  }

  @override
  String get badgeRungLongRide50 => 'Bate e volta';

  @override
  String get badgeRungLongRide100 => 'Centena';

  @override
  String get badgeRungLongRide200 => 'Fôlego longo';

  @override
  String get badgeRungLongRide400 => 'Estradeiro';

  @override
  String get badgeRungLongRide800 => 'Piloto de ferro';

  @override
  String get badgeFamSaddleTimeName => 'Tempo na moto';

  @override
  String get badgeFamSaddleTimeAbout =>
      'A duração da sua viagem gravada mais demorada.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Rode por $n horas sem encerrar a gravação.';
  }

  @override
  String get badgeRungSaddle1h => 'Uma hora';

  @override
  String get badgeRungSaddle2h => 'Duas horas';

  @override
  String get badgeRungSaddle4h => 'Quatro horas';

  @override
  String get badgeRungSaddle8h => 'Oito horas';

  @override
  String get badgeFamNightName => 'Piloto da noite';

  @override
  String get badgeFamNightAbout =>
      'Viagens que começaram depois das 21h ou antes das 4h.';

  @override
  String badgeFamNightReq(String n) {
    return 'Comece $n viagens entre 21h e 4h.';
  }

  @override
  String get badgeRungNight1 => 'Depois de escurecer';

  @override
  String get badgeRungNight5 => 'Coruja';

  @override
  String get badgeRungNight25 => 'À luz da lua';

  @override
  String get badgeRungNight50 => 'Noturno';

  @override
  String get badgeFamEarlyName => 'Madrugador';

  @override
  String get badgeFamEarlyAbout => 'Viagens que começaram entre 4h e 7h.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Comece $n viagens entre 4h e 7h.';
  }

  @override
  String get badgeRungEarly1 => 'Rolê do amanhecer';

  @override
  String get badgeRungEarly5 => 'Madrugador';

  @override
  String get badgeRungEarly25 => 'Patrulha da aurora';

  @override
  String get badgeFamStreakName => 'Sequência';

  @override
  String get badgeFamStreakAbout =>
      'Sua maior sequência de dias seguidos com viagem gravada.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Rode $n dias seguidos.';
  }

  @override
  String get badgeRungStreak3 => '3 dias seguidos';

  @override
  String get badgeRungStreak7 => '7 dias seguidos';

  @override
  String get badgeRungStreak14 => '14 dias seguidos';

  @override
  String get badgeRungStreak30 => '30 dias seguidos';

  @override
  String get badgeFamSmoothName => 'Suavidade';

  @override
  String get badgeFamSmoothAbout =>
      'Sua nota de pilotagem média — menos freadas bruscas, acelerações bruscas e trancos dão nota maior.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Média de $n pontos em pelo menos 5 viagens.';
  }

  @override
  String get badgeRungSmooth80 => 'Mãos firmes';

  @override
  String get badgeRungSmoothOperator => 'Mestre da suavidade';

  @override
  String get badgeRungSmooth95 => 'Seda';

  @override
  String get badgeRungSmooth98 => 'Sem esforço';

  @override
  String get badgeUnitRides => 'viagens';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'dias';

  @override
  String get badgeUnitPts => 'pts';

  @override
  String get badgeTierBronze => 'Bronze';

  @override
  String get badgeTierSilver => 'Prata';

  @override
  String get badgeTierGold => 'Ouro';

  @override
  String get badgeTierPlatinum => 'Platina';

  @override
  String get badgeTierDiamond => 'Diamante';

  @override
  String get turnStart => 'Início';

  @override
  String get turnSlightLeft => 'Curva leve à esquerda';

  @override
  String get turnLeft => 'Vire à esquerda';

  @override
  String get turnSharpLeft => 'Curva fechada à esquerda';

  @override
  String get turnSlightRight => 'Curva leve à direita';

  @override
  String get turnRight => 'Vire à direita';

  @override
  String get turnSharpRight => 'Curva fechada à direita';

  @override
  String get turnUTurn => 'Faça o retorno';

  @override
  String get turnStraight => 'Siga em frente';

  @override
  String get turnArrive => 'Você chegou';

  @override
  String get compassNorth => 'norte';

  @override
  String get compassNorthEast => 'nordeste';

  @override
  String get compassEast => 'leste';

  @override
  String get compassSouthEast => 'sudeste';

  @override
  String get compassSouth => 'sul';

  @override
  String get compassSouthWest => 'sudoeste';

  @override
  String get compassWest => 'oeste';

  @override
  String get compassNorthWest => 'noroeste';

  @override
  String turnHead(String direction) {
    return 'Siga para $direction';
  }

  @override
  String get notifChannelCrash => 'Alertas de acidente';

  @override
  String get notifChannelCrashDesc =>
      'Aparece quando o ThrottleIQ acha que você pode ter sofrido um acidente. Não desative.';

  @override
  String get notifChannelRides => 'Confirmações de viagem';

  @override
  String get notifChannelRidesDesc =>
      'Pergunta com qual moto foi uma viagem detectada automaticamente.';

  @override
  String get notifChannelDigest => 'Resumo semanal';

  @override
  String get notifChannelDigestDesc => 'O resumo das suas viagens da semana.';

  @override
  String get notifCrashTitle => 'Acidente detectado';

  @override
  String notifCrashBody(int seconds) {
    return 'Toque em \"Estou bem\" em até ${seconds}s se estiver tudo certo. O ThrottleIQ não entra em contato com ninguém por você.';
  }

  @override
  String get notifImOk => 'Estou bem';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Viagem detectada — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Registramos na $bike. Toque para confirmar ou trocar.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Gravação interrompida';

  @override
  String get notifRecordingStoppedBody =>
      'Seu celular fechou o ThrottleIQ no meio da viagem. Toque para retomar.';

  @override
  String get notifForgottenRideTitle => 'Ainda na estrada?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Sua moto não se move desde $time. Abra o ThrottleIQ para encerrar a viagem nesse ponto.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Sua viagem está parada há um tempo, então a gravação foi pausada. Abra o ThrottleIQ para finalizar.';

  @override
  String get notifConfirm => 'Confirmar';

  @override
  String get notifDigestTitle => 'Seu dia na estrada';

  @override
  String get notifDigestTap => 'Toque para ver seu dia.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides viagens',
      one: '1 viagem',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count precisam de confirmação da moto',
      one: '1 precisa de confirmação da moto',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Compartilhar estatísticas de uso anônimas';

  @override
  String get shareUsageStatsDesc =>
      'Quais telas são usadas e alguns passos principais, como iniciar uma viagem. Nunca sua localização, viagens, mensagens ou nome — e sem publicidade.';

  @override
  String get safeQrPrintAction => 'Imprimir adesivo';

  @override
  String get safeQrStickerTitle => 'DADOS MÉDICOS DE EMERGÊNCIA';

  @override
  String get safeQrStickerCaption =>
      'Escaneie com a câmera de qualquer celular. Funciona offline.';

  @override
  String get safeQrPrintFailed =>
      'Não foi possível abrir a janela de impressão.';

  @override
  String get feedSortHot => 'Em alta';

  @override
  String get joinRideBadCode => 'Esse código não corresponde a nenhuma viagem.';

  @override
  String get joinRideAlreadyEnded => 'Esta viagem já terminou.';

  @override
  String get joinRideFull => 'Esta viagem está lotada.';

  @override
  String get joinRideRemoved => 'O criador da viagem removeu você.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Você só pode rodar com $max amigos por vez.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Escolha pelo menos 1 motociclista para rodar com você.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Escolha pelo menos $min motociclistas. Falta escolher $short.';
  }

  @override
  String get usernameRuleError =>
      'O nome de usuário deve ter de 3 a 20 caracteres: letras, números ou sublinhado.';

  @override
  String get groupRideTalkButton => 'Falar com o grupo';

  @override
  String get groupRideLiveBannerTitle =>
      'Você está em uma viagem em grupo ao vivo';

  @override
  String get groupRideLiveBannerAction => 'Abrir canal de voz';

  @override
  String get groupRideRideStats => 'Dados da viagem';

  @override
  String get maintSettingsTitle => 'Ajustes de manutenção';

  @override
  String get maintCustomizeChecks => 'Personalizar itens';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Escolha o que acompanhar e com que frequência';

  @override
  String get maintSyncOdometer => 'Atualizar hodômetro';

  @override
  String get maintSyncOdometerSubtitle =>
      'Deixe o app igual à leitura real da moto';

  @override
  String get maintResetLogSubtitle =>
      'Marque vários itens como feitos de uma vez';

  @override
  String get maintDistanceUnits => 'Unidades de distância';

  @override
  String get currencyTitle => 'Moeda';

  @override
  String get currencyHint =>
      'Muda só o símbolo. Os valores não são convertidos.';

  @override
  String get maintRunningCosts => 'Custos de uso';

  @override
  String get maintRunningCostsEmpty =>
      'Defina preço do combustível, consumo e custos de serviço para ver quanto custa cada viagem';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost por $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Preço por litro';

  @override
  String get maintFuelPricePerGallon => 'Preço por galão';

  @override
  String get maintAverageMileage => 'Consumo médio';

  @override
  String get maintServiceCosts => 'Custos de serviço';

  @override
  String get maintServiceCostsHint =>
      'Toque em um item para definir o custo típico. Quando você registrar serviços com custo, a média deles é usada no lugar.';

  @override
  String get maintTypicalCost => 'Custo típico por serviço';

  @override
  String get maintTypicalCostHelper =>
      'Usado para estimar o custo da viagem até você registrar custos reais.';

  @override
  String maintCostFromHistory(String cost) {
    return 'média $cost registrada';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'típico $cost';
  }

  @override
  String get maintCostNotSet => 'Custo não definido';

  @override
  String get rideCostTitle => 'Custo da viagem';

  @override
  String get rideCostHint =>
      'Adicione preço do combustível, consumo e custos de serviço para ver quanto esta viagem custou.';

  @override
  String get rideCostSetUp => 'Configurar';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Estimativa · $distance km a $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Estimativa · $distance mi a $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Combustível $change vs. seu normal (trânsito e velocidade desta viagem)';
  }

  @override
  String get partOrderButton => 'Pedir';

  @override
  String partOrderTitle(String part) {
    return 'Pedir $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Este recurso está em teste. Nenhum pedido real é feito e nada é cobrado.';

  @override
  String get partOrderCod => 'Pagamento na entrega';

  @override
  String get partOrderName => 'Seu nome';

  @override
  String get partOrderPhone => 'Número de telefone';

  @override
  String get partOrderAddress => 'Endereço de entrega';

  @override
  String get partOrderQuantity => 'Quantidade';

  @override
  String get partOrderRequired => 'Obrigatório';

  @override
  String get partOrderPlace => 'Fazer pedido de teste';

  @override
  String get partOrderPlacedTitle => 'Pedido de teste registrado';

  @override
  String get partOrderPlacedBody =>
      'Este recurso está em teste. Nenhum pedido foi feito e nada foi cobrado.';

  @override
  String get noOtherRidersYet =>
      'Nenhum outro motociclista para mostrar ainda.';

  @override
  String get loadMore => 'Carregar mais';

  @override
  String get loadOlderMessages => 'Carregar mensagens antigas';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min rodando';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count que você não gravou',
      one: '1 que você não gravou',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Hoje';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viagens',
      one: '1 viagem',
      zero: 'Nenhuma viagem ainda',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min rodando · $jamMinutes min parado no trânsito';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inclui $count viagens que você não gravou',
      one: 'Inclui 1 viagem que você não gravou',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'As viagens detectadas ficam na sua lista de Viagens';

  @override
  String get autoDetectedBadge => 'Auto-detectada';

  @override
  String get autoDetectedReportHint =>
      'Viagem detectada automaticamente. Toque para relatar um problema com ela.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Freadas bruscas $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Ruas com poeira ou água · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Anda e para $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Adaptado ao seu uso: a cada $km';
  }

  @override
  String get addCustomCheck => 'Adicionar item próprio';

  @override
  String get advanceWarning => 'Aviso antecipado';

  @override
  String get advanceWarningHelper =>
      'Quando começa o \"vence em breve\". Deixe em branco para usar o padrão.';

  @override
  String get allGoodNothingDue => 'Tudo certo, nada vencendo';

  @override
  String allGoodUntil(String date) {
    return 'Tudo certo até ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'aos $km';
  }

  @override
  String get bundleBrakeService => 'Serviço de freios';

  @override
  String get bundleChainCare => 'Cuidados com a corrente';

  @override
  String get bundleGeneralService => 'Revisão geral';

  @override
  String get bundleOilChange => 'Troca de óleo';

  @override
  String get checkNotTracked =>
      'Não acompanhado. Ative em Personalizar itens para receber lembretes.';

  @override
  String comingUpNextDays(int days) {
    return 'Em breve · próximos $days dias';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'por $unit, tudo incluído';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Primeiro $first → último $latest · média $avg';
  }

  @override
  String get countingFromBaseline => 'Contando a partir de: ';

  @override
  String get customCheckName => 'Nome do item';

  @override
  String get customChecksSection => 'Seus próprios itens';

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String get daysUnit => 'dias';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Isso exclui todos os $count itens registrados nesta revisão, aqui e na nuvem.',
      one: 'Isso exclui o item registrado aqui e na nuvem.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Excluir revisão?';

  @override
  String get doneIt => 'Já fiz';

  @override
  String dueInDays(int days) {
    return 'em ~$days dias';
  }

  @override
  String get dueOverdue => 'vencido';

  @override
  String get dueToday => 'vence hoje';

  @override
  String get dueTomorrow => 'amanhã';

  @override
  String get editInterval => 'Editar intervalo';

  @override
  String get editVisitTitle => 'Editar revisão';

  @override
  String everyNDays(int days) {
    return 'a cada $days dias';
  }

  @override
  String get exportFailed =>
      'Não foi possível criar o histórico de manutenção. Tente de novo.';

  @override
  String get exportNothingYet =>
      'Registre um serviço primeiro. Ainda não há nada para exportar.';

  @override
  String get exportServiceRecord => 'Exportar histórico de manutenção';

  @override
  String get exportServiceRecordSubtitle =>
      'Um PDF com todas as revisões e recibos, para o comprador ou o seu mecânico';

  @override
  String freeServiceN(int n) {
    return 'Revisão gratuita #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisões gratuitas na garantia:',
      one: '1 revisão gratuita na garantia:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galeria';

  @override
  String groupAllGood(int count) {
    return 'Tudo certo · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Em breve · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Precisa de atenção · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Verifique estes · $count';
  }

  @override
  String get intervalDaysLabel => 'Ou a cada (dias)';

  @override
  String get intervalNeedKmOrDays =>
      'Informe uma distância, um número de dias ou os dois';

  @override
  String get intervalSection => 'Intervalo';

  @override
  String get intervalSourceTemplate => 'Do plano da sua moto';

  @override
  String get intervalSourceUser => 'Definido por você';

  @override
  String get intervalWhicheverFirst => 'Vale o que vier primeiro.';

  @override
  String get itemHistory => 'Histórico';

  @override
  String lastServiceLine(String details) {
    return 'Último: $details';
  }

  @override
  String get lastServicedLabel => 'Último serviço: ';

  @override
  String limitsByDate(String date) {
    return 'até $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km ou $date, o que vier primeiro';
  }

  @override
  String get logItNow => 'Registrar agora';

  @override
  String get logVisitTitle => 'Registrar revisão';

  @override
  String get maintAdaptSubtitle =>
      'Encurta os intervalos por trânsito de anda e para, freadas bruscas e ruas ruins';

  @override
  String get maintAdaptTitle => 'Adaptar ao meu uso';

  @override
  String maintAlertDueSoon(String item) {
    return '$item: vence em breve';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item: já venceu';
  }

  @override
  String get maintDueToday => 'Vence hoje';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias',
      one: 'Falta 1 dia',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'Faltam $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'Faltam $km ou $days dias, o que vier primeiro';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Venceu há $days dias',
      one: 'Venceu ontem',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'Passou $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Me avise quando algo vencer e antes de os documentos vencerem';

  @override
  String get maintRemindersTitle => 'Lembretes de manutenção';

  @override
  String get maintScheduleNotSet =>
      'Não configurado. Toque para escolher o plano da sua moto';

  @override
  String get maintScheduleTitle => 'Plano e condições de uso';

  @override
  String get maintUnknownStatus =>
      'Ainda não sabemos. Informe quando foi feito pela última vez';

  @override
  String get markFixed => 'Resolvido';

  @override
  String get moneyTitle => 'Custos de uso';

  @override
  String nextDueLine(String item, String when) {
    return 'Próximo: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'A seguir: $item';
  }

  @override
  String get notSure => 'Não sei';

  @override
  String get notifChannelMaintenance => 'Manutenção';

  @override
  String get notifChannelMaintenanceDesc =>
      'Lembretes de manutenção e vencimento de documentos';

  @override
  String get odometerAtThatTime => 'Hodômetro na ocasião';

  @override
  String get oilBrandLabel => 'Óleo usado';

  @override
  String get oilDetails => 'Óleo do motor';

  @override
  String get oilGradeFull => 'Sintético';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Troque a cada $km $unit ou $days dias, mais ou menos';
  }

  @override
  String get oilGradeMineral => 'Mineral';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Próxima troca de óleo definida para $km $unit ou $days dias';
  }

  @override
  String get oilGradeSemi => 'Semissintético';

  @override
  String get oneOffJob => 'Outro serviço (avulso)';

  @override
  String get orJoiner => ' ou ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc: já venceu';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc: vence em $days dias';
  }

  @override
  String get paperworkDrivingLicence => 'Habilitação';

  @override
  String get paperworkEmpty =>
      'Adicione imposto do veículo, seguro e outros documentos para ser lembrado antes de vencerem.';

  @override
  String get paperworkEmptyAbroad =>
      'Adicione imposto do veículo, seguro e outros documentos para ser lembrado antes de vencerem.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Venceu em $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Vence em $date · faltam $days dias';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Vence em $date';
  }

  @override
  String get paperworkFitness => 'Inspeção veicular';

  @override
  String get paperworkInspection => 'Inspeção veicular';

  @override
  String get paperworkInsurance => 'Seguro';

  @override
  String get paperworkPickExpiry => 'Escolher vencimento';

  @override
  String get paperworkRegistration => 'Licenciamento';

  @override
  String get paperworkRoadTax => 'Imposto do veículo';

  @override
  String get paperworkTaxToken => 'Imposto do veículo';

  @override
  String get paperworkTitle => 'Documentos';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Serviços $maint + combustível $fuel';
  }

  @override
  String get pickDateOptional => 'Data (opcional)';

  @override
  String get precheckAllGood => 'Tudo certo';

  @override
  String get precheckChain => 'Corrente';

  @override
  String get precheckChainHint =>
      'Cerca de 2–3 cm de folga, lubrificada, sem pontos presos';

  @override
  String get precheckControls => 'Comandos';

  @override
  String get precheckControlsHint =>
      'Freios, embreagem, acelerador e cabos funcionam com suavidade';

  @override
  String get precheckInstructions =>
      'Dê uma volta em torno da moto e toque no que não estiver certo. Leva uns 30 segundos.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Marcado na checagem rápida · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Última checagem há $days dias',
      one: 'Última checagem ontem',
      zero: 'Checada hoje',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Luzes';

  @override
  String get precheckLightsHint =>
      'Farol, lanterna, luz de freio, setas, buzina';

  @override
  String get precheckNeedsWork => 'Precisa de atenção';

  @override
  String get precheckNever =>
      'Uma volta de 30 segundos em torno da moto, uma vez por semana';

  @override
  String get precheckOil => 'Óleo e fluidos';

  @override
  String get precheckOilHint =>
      'Nível de óleo no visor, sem vazamentos, fluido de freio acima do MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salvar $count problemas',
      one: 'Salvar 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Descanso e cavalete';

  @override
  String get precheckStandsHint =>
      'Descanso lateral e cavalete central voltam sozinhos';

  @override
  String get precheckTires => 'Pneus e rodas';

  @override
  String get precheckTiresHint => 'Pressão, sulcos, sem cortes nem bolhas';

  @override
  String get precheckTitle => 'Checagem rápida';

  @override
  String projectedDue(String date, String when) {
    return 'Previsão: $date ($when)';
  }

  @override
  String get quickPicks => 'Escolhas rápidas';

  @override
  String get receiptLabel => 'Recibo';

  @override
  String get receiptPickFailed => 'Não foi possível adicionar essa foto.';

  @override
  String get remindMeLater => 'Lembrar mais tarde';

  @override
  String get removeCheck => 'Remover item';

  @override
  String get ridingProfileNormal => 'Quase sempre asfalto';

  @override
  String get ridingProfileNormalHelper =>
      'Cidade e estrada, com piso razoável.';

  @override
  String get ridingProfileSevere => 'Poeira, água ou piso ruim';

  @override
  String get ridingProfileSevereHelper =>
      'Poeira de obra, ruas alagadas, estradas de terra ruins. Filtro de ar e corrente vencem antes.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltam $days dias',
      one: 'Falta 1 dia',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'Faltam $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'Faltam $km ou $days dias';
  }

  @override
  String rowOverBy(String km) {
    return 'Passou $km';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Passou $days dias',
      one: 'Passou 1 dia',
      zero: 'Vence hoje',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Salvar revisão · $count itens';
  }

  @override
  String get scheduleApproximate => 'Aproximado';

  @override
  String get scheduleVerified => 'Do manual';

  @override
  String get serviceRecordColCost => 'Custo';

  @override
  String get serviceRecordColDate => 'Data';

  @override
  String get serviceRecordColOdometer => 'Hodômetro';

  @override
  String get serviceRecordColShop => 'Oficina';

  @override
  String get serviceRecordColWork => 'Serviço feito';

  @override
  String get serviceRecordFooter =>
      'Feito com o ThrottleIQ a partir dos registros do próprio dono';

  @override
  String serviceRecordGenerated(String date) {
    return 'Feito em $date';
  }

  @override
  String get serviceRecordTitle => 'Histórico de manutenção';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisões',
      one: '1 revisão',
    );
    return '$_temp0 · $total no total';
  }

  @override
  String get serviceVisit => 'Revisão';

  @override
  String get setLastDone => 'Informar último serviço';

  @override
  String get setLastDoneHelper =>
      'Pode ser aproximado. É só o ponto de partida da contagem.';

  @override
  String setLastDoneTitle(String item) {
    return '$item: quando foi a última vez?';
  }

  @override
  String get setupCardBody =>
      'Escolha o plano da sua moto e diga quando foi a última troca de óleo: aí cada prazo passa a ser real.';

  @override
  String get setupCardTitle => 'Configurar manutenção';

  @override
  String get setupLastOilQuestion =>
      'Quando o óleo foi trocado pela última vez?';

  @override
  String get setupOilLabel => 'Óleo do motor';

  @override
  String get setupOilUnknown => 'Não sei';

  @override
  String get setupOthersSame => 'Todo o resto também foi feito nessa revisão';

  @override
  String get setupResetIntervals =>
      'Usar os intervalos deste plano em todos os itens';

  @override
  String get setupResetIntervalsHelper =>
      'Substitui os intervalos que você editou. Desativado, mantém suas edições.';

  @override
  String get setupRoadsLabel => 'Suas ruas e estradas';

  @override
  String get setupSave => 'Salvar e ver minha manutenção';

  @override
  String get setupScheduleLabel => 'Plano de manutenção';

  @override
  String get setupTelemetryNote =>
      'O trânsito e as freadas são medidos nas suas viagens. Você pode desativar isso nos ajustes.';

  @override
  String get setupTitle => 'Configuração da manutenção';

  @override
  String get shopKindAuthorized => 'Concessionária';

  @override
  String get shopKindLocal => 'Mecânico do bairro';

  @override
  String get shopKindSelf => 'Eu mesmo fiz';

  @override
  String get shopNameHint => 'ex.: Oficina do Zé, concessionária do Centro';

  @override
  String get shopNameLabel => 'Onde';

  @override
  String get showAllItems => 'Mostrar todos os itens';

  @override
  String showMoreVisits(int count) {
    return 'Mostrar mais $count';
  }

  @override
  String get showTrackedOnly => 'Mostrar só os acompanhados';

  @override
  String snoozedFor(int days) {
    return 'OK, volta em $days dias.';
  }

  @override
  String get spendOil => 'Óleo do motor e filtro';

  @override
  String get spendParts => 'Outras peças e serviços';

  @override
  String get spendVisits => 'Revisões (sem detalhar itens)';

  @override
  String get spentLast12Months => 'gastos nos últimos 12 meses';

  @override
  String get statusUnknown => 'Desconhecido';

  @override
  String get today => 'Hoje';

  @override
  String get undo => 'Desfazer';

  @override
  String get upNext => 'A seguir';

  @override
  String get visitDetails => 'Detalhes da revisão';

  @override
  String get visitPickSomething => 'Marque pelo menos uma coisa que foi feita.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens registrados',
      one: '1 item registrado',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Conta total (opcional)';

  @override
  String get visitUpdated => 'Revisão atualizada';

  @override
  String get warnDaysBefore => 'Dias antes';

  @override
  String warnKmBefore(String unit) {
    return '$unit antes';
  }

  @override
  String get whatWasDone => 'O que foi feito';

  @override
  String get odometerPhotoHelper => 'Digite a leitura que aparece na sua foto.';

  @override
  String get forumPulse => 'Novidades';

  @override
  String get forumHubs => 'Grupos';

  @override
  String get pulseFilterAll => 'Tudo';

  @override
  String get pulseFilterMyBikes => 'Minhas motos';

  @override
  String get pulseFilterHelp => 'Ajuda e consertos';

  @override
  String get pulseFilterDiy => 'Faça você mesmo';

  @override
  String get pulseFilterMostVoted => 'Mais votados';

  @override
  String get pulseFilterSaved => 'Salvos';

  @override
  String get pulseEmptyTitle => 'Seu box está quieto';

  @override
  String get pulseEmptyBody =>
      'Siga alguns grupos ou adicione sua moto na Garagem, e as últimas conversas deles aparecem aqui.';

  @override
  String get pulseExploreHubs => 'Explorar grupos';

  @override
  String get pulseNoPostsYet =>
      'Nenhuma conversa nos seus grupos ainda. Comece uma!';

  @override
  String get pulseNoMatches => 'Nenhum post corresponde a este filtro ainda.';

  @override
  String get pulseNoSaved =>
      'Toque no ícone de salvar de qualquer post para guardá-lo aqui.';

  @override
  String get savePost => 'Salvar post';

  @override
  String get unsavePost => 'Remover dos salvos';

  @override
  String get searchForumsHint => 'Buscar fóruns, marcas, motociclistas';

  @override
  String get startDiscussion => 'Começar uma conversa';

  @override
  String get createRiderClub => 'Criar clube';

  @override
  String get yourGarageHubs => 'Sua garagem';

  @override
  String get garageHubEmpty =>
      'Adicione sua moto na Garagem para liberar conversas sobre problemas e acertos só entre donos.';

  @override
  String get openGarage => 'Abrir Garagem';

  @override
  String get askOwners => 'Perguntar aos donos';

  @override
  String get browseModelBoard => 'Ver fórum';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count conversas',
      one: '1 conversa',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Paddocks das marcas';

  @override
  String get openPaddock => 'Abrir paddock';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motociclistas',
      one: '1 motociclista',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Fóruns por tema';

  @override
  String get communityClubs => 'Clubes de motociclistas';

  @override
  String get clubMaintainerBadge => 'Moderador';

  @override
  String get boardWrenchBench => 'A bancada';

  @override
  String get boardWrenchBenchBlurb => 'Manutenção, revisões, consertos em casa';

  @override
  String get boardSparkPlug => 'Canto da vela';

  @override
  String get boardSparkPlugBlurb => 'Elétrica, bateria, remapeamento da ECU';

  @override
  String get boardApexLab => 'Laboratório de curvas';

  @override
  String get boardApexLabBlurb => 'Técnica de pilotagem, track days, curvas';

  @override
  String get boardTwoStroke => 'Fumaça de dois tempos';

  @override
  String get boardTwoStrokeBlurb =>
      '2T clássicas, carburadores, mistura de óleo';

  @override
  String get boardEngineRebuild => 'Retífica de motor';

  @override
  String get boardEngineRebuildBlurb =>
      'Cabeçote, cilindro, virabrequim, usinagem';

  @override
  String get boardOilReviews => 'Papo de óleo';

  @override
  String get boardOilReviewsBlurb =>
      'Óleo de motor, tipos, intervalos de troca';

  @override
  String get boardDirtTrails => 'Terra e trilhas';

  @override
  String get boardDirtTrailsBlurb => 'Motos off-road e trilha';

  @override
  String get boardMileageLab => 'Laboratório de consumo';

  @override
  String get boardMileageLabBlurb => 'Dicas de economia e números reais';

  @override
  String openBrandForumNamed(String brand) {
    return 'Abrir o fórum da marca \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Tipo de post';

  @override
  String get forumPostTypeTroubleshoot => 'Resolver problema';

  @override
  String get forumPostTypeDiyGuide => 'Faça você mesmo';

  @override
  String get forumPostTypeGearReview => 'Avaliação de equipamento';

  @override
  String get forumPostTypeGeneral => 'Geral';

  @override
  String get forumTagSolved => 'Resolvido';

  @override
  String get forumTagHelpNeeded => 'Preciso de ajuda';

  @override
  String get forumTagGuide => 'Guia';

  @override
  String get forumTagGear => 'Equipamento';

  @override
  String get forumAttachMyBike => 'Mostrar minha moto neste post';

  @override
  String get forumNoBikeToAttach =>
      'Adicione uma moto na Garagem para mostrá-la nos seus posts.';

  @override
  String get forumAttachmentRide => 'Resumo da viagem';

  @override
  String get forumAttachmentMaintenance => 'Registro de manutenção';

  @override
  String get forumRemoveAttachment => 'Remover anexo';

  @override
  String attachmentSharedFrom(String name) {
    return 'Compartilhado do registro de $name.';
  }

  @override
  String get forumAcceptedSolution => 'Solução aceita';

  @override
  String get forumAcceptSolution => 'Aceitar como solução';

  @override
  String get forumUnacceptSolution => 'Remover como solução';

  @override
  String get forumMarkSolved => 'Marcar como resolvido';

  @override
  String get forumReopen => 'Reabrir';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Não foi possível atualizar a solução: $e';
  }

  @override
  String get shareToForum => 'Compartilhar no fórum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Viagem em $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Adicionar fotos ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Não foi possível enviar a(s) foto(s): $e';
  }

  @override
  String get chatTyping => 'digitando…';

  @override
  String get signOutFailed => 'Não foi possível sair. Tente de novo.';

  @override
  String get deleteAccountFailed =>
      'Não foi possível excluir sua conta. Tente de novo.';

  @override
  String get deleteAccountOffline =>
      'Sem conexão. Verifique sua internet e tente de novo.';

  @override
  String get updateRequiredTitle => 'Atualização necessária';

  @override
  String get updateRequiredBody =>
      'Esta versão do ThrottleIQ não funciona mais com o servidor. Instale a versão mais recente para continuar usando o app.';

  @override
  String get updateRequiredAction => 'Obter a versão mais recente';

  @override
  String get updateRequiredPlayAction => 'Atualizar no Google Play';

  @override
  String get updateRequiredExportRides => 'Exportar minhas viagens';

  @override
  String get updateRequiredNoRidesToExport =>
      'Não há viagens neste celular para exportar.';

  @override
  String get sideloadBlockedTitle => 'Instale o ThrottleIQ pelo Google Play';

  @override
  String get sideloadBlockedBody =>
      'Esta cópia do ThrottleIQ não foi instalada pelo Google Play (por exemplo, um APK que você baixou ou compilou), então não consegue se conectar ao servidor. Instale pelo Google Play ou explore no modo demo.';

  @override
  String get sideloadBlockedPlayAction => 'Abrir a Play Store';

  @override
  String get sideloadBlockedTesting =>
      'O Google Play não está disponível no seu aparelho? Fale com a gente no WhatsApp (01327045005) para receber ajuda.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Enviar mensagem no WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Testar o modo demo';

  @override
  String get reauthRequiredTitle => 'Confirme que é você';

  @override
  String get reauthRequiredBody =>
      'Para sua segurança, confirme a senha para excluir sua conta.';

  @override
  String get reauthWrongPassword => 'Essa senha está incorreta.';

  @override
  String get reauthFailed =>
      'Não foi possível confirmar sua identidade. A conta não foi excluída.';

  @override
  String get navGarageLabel => 'Garagem';

  @override
  String get archiveAlsoDelete => 'Excluir também (opcional):';

  @override
  String get archiveOptSharedRides => 'Viagens compartilhadas';

  @override
  String get archiveOptSharedRidesHint =>
      'Remove as viagens desta moto do feed da comunidade.';

  @override
  String get archiveOptMiles => 'Distância calculada';

  @override
  String get archiveOptMilesHint =>
      'Zera a distância e o número de viagens desta moto. As viagens ficam no seu histórico.';

  @override
  String get archiveOptServiceLogs => 'Registros de serviço';

  @override
  String get archiveOptServiceLogsHint =>
      'Exclui o histórico de manutenção desta moto.';

  @override
  String get archiveOptPhotos => 'Fotos';

  @override
  String get archiveOptPhotosHint =>
      'Remove a foto da moto e os recibos de serviço.';

  @override
  String get archiveBikeConfirm => 'Arquivar moto';

  @override
  String get bikeArchivedTitle => 'Moto arquivada';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike está arquivada. Em $date, daqui a três meses, a moto e todas as viagens e registros dela serão excluídos para sempre. Até lá, você pode desarquivá-la, baixar uma cópia dos dados ou excluí-la agora.';
  }

  @override
  String get downloadLocalCopy => 'Baixar uma cópia local';

  @override
  String get deleteNowAction => 'Excluir agora';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dias',
      one: '1 dia',
      zero: 'menos de um dia',
    );
    return 'Será excluída em $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Não foi possível exportar: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Não foi possível remover as viagens compartilhadas, então a moto não foi arquivada. Verifique sua conexão e tente de novo.';

  @override
  String get badgeHowToEarn => 'Como conquistar';

  @override
  String badgeEarnedOn(String date) {
    return 'Conquistada em $date';
  }

  @override
  String get badgeEarnedStatus => 'Conquistada';

  @override
  String get badgeLockedStatus => 'Bloqueada';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'Faltam $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Compartilhar';

  @override
  String badgeShareText(String badge) {
    return 'Conquistei a medalha $badge no ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Toque para ver detalhes';

  @override
  String tourStepCounter(int current, int total) {
    return 'Passo $current de $total';
  }

  @override
  String get tourBack => 'Voltar';

  @override
  String get tourNext => 'Avançar';

  @override
  String get tourFinish => 'Bora rodar';

  @override
  String get tourShowMeLive => 'Mostrar a tela';

  @override
  String get tourRecordTitle => 'Preparar, apontar, rodar';

  @override
  String get tourRecordSubtitle =>
      'A aba Gravar é o ponto de partida: escolha a moto, escolha como vai rodar e saia.';

  @override
  String get tourRecordBikeTitle => 'Sua moto ativa';

  @override
  String get tourRecordBikeBody =>
      'O cartão no topo mostra a moto em que esta viagem vai contar. Toque nele para trocar de moto.';

  @override
  String get tourRecordModeTitle => 'Solo ou em grupo';

  @override
  String get tourRecordModeBody =>
      'Rode solo ou inicie uma viagem em grupo e convide amigos ou compartilhe um código.';

  @override
  String get tourRecordStartTitle => 'Segure para iniciar';

  @override
  String get tourRecordStartBody =>
      'Pressione e segure o anel de início, assim um toque sem querer nunca inicia uma viagem.';

  @override
  String get tourCockpitTitle => 'Seu painel ao vivo';

  @override
  String get tourCockpitSubtitle =>
      'Quando você começa, um painel fácil de ler de relance ocupa a tela.';

  @override
  String get tourCockpitLocation => 'Gravar › Iniciar viagem';

  @override
  String get tourCockpitGaugesTitle => 'Velocidade bem à vista';

  @override
  String get tourCockpitGaugesBody =>
      'Velocidade grande em tempo real, distância e velocidade média, legíveis no suporte do guidão. Pause, retome ou encerre quando quiser.';

  @override
  String get tourCockpitShareTitle =>
      'Compartilhe sua localização em tempo real';

  @override
  String get tourCockpitShareBody =>
      'Mande um link ao vivo para a família acompanhar sua viagem. Ele para quando a viagem termina.';

  @override
  String get tourCockpitSafetyTitle => 'Alertas na viagem';

  @override
  String get tourCockpitSafetyBody =>
      'Receba avisos de excesso de velocidade, freada brusca e fadiga. O ThrottleIQ ainda não detecta acidentes nem entra em contato com ninguém por você.';

  @override
  String get tourAutoTitle => 'Detecção automática';

  @override
  String get tourAutoSubtitle =>
      'Esqueceu de iniciar? O ThrottleIQ pode perceber suas viagens e registrá-las para você.';

  @override
  String get tourAutoLocation => 'Garagem › Ajustes';

  @override
  String get tourAutoDetectTitle => 'Ative uma vez só';

  @override
  String get tourAutoDetectBody =>
      'Ative \"Detectar viagens automaticamente\" nos Ajustes e a gravação começa sozinha quando você sai com a moto.';

  @override
  String get tourAutoFilterTitle => 'Ignora trajetos curtos';

  @override
  String get tourAutoFilterBody =>
      'Caminhadas e trajetos muito curtos são ignorados. Um trajeto de ônibus ou carro ainda pode ser gravado: exclua e a distância sai da sua moto.';

  @override
  String get tourAutoHistoryTitle => 'Confira as detecções';

  @override
  String get tourAutoHistoryBody =>
      'As viagens detectadas aparecem na sua lista de Viagens. Abra uma para conferir ou excluir.';

  @override
  String get tourRidesTitle => 'Sua pilotagem em números';

  @override
  String get tourRidesSubtitle =>
      'A aba Viagens transforma cada viagem em tendências, nota e medalhas.';

  @override
  String get tourRidesScoreTitle => 'Nota e nível de motociclista';

  @override
  String get tourRidesScoreBody =>
      'Sua nota mostra o quanto você pilota com suavidade. Seu nível sobe com a distância rodada.';

  @override
  String get tourRidesChartsTitle => 'Gráficos de tendência';

  @override
  String get tourRidesChartsBody =>
      'Abra a aba Análises para ver distância e velocidade ao longo do tempo. Em Histórico, abra Todas as viagens para ordená-las e ver o resumo de cada uma.';

  @override
  String get tourRidesBadgesTitle => 'Medalhas';

  @override
  String get tourRidesBadgesBody =>
      'Toque na sua foto ao lado de Sua jornada para abrir seu perfil. Suas medalhas ficam lá; toque em qualquer uma para ver o que falta para liberá-la.';

  @override
  String get tourGarageTitle => 'Sua garagem';

  @override
  String get tourGarageSubtitle =>
      'Todas as suas motos, cada uma com suas viagens, distância e histórico de serviços.';

  @override
  String get tourGarageActiveTitle => 'Defina a moto ativa';

  @override
  String get tourGarageActiveBody =>
      'Novas viagens e quilômetros vão para a moto ativa. Troque quando quiser.';

  @override
  String get tourGarageDetailTitle => 'A página da sua moto';

  @override
  String get tourGarageDetailBody =>
      'Toque em uma moto para abrir a página de manutenção: itens, combustível e viagens. Edite a foto e os dados no menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Arquive motos antigas';

  @override
  String get tourGarageArchiveBody =>
      'Vendeu uma moto? Arquive. Ela fica em Motos arquivadas por 90 dias, e até lá você pode desarquivá-la.';

  @override
  String get tourMaintenanceTitle => 'Manutenção em dia';

  @override
  String get tourMaintenanceSubtitle =>
      'Lembretes de manutenção com base nos quilômetros que você realmente roda.';

  @override
  String get tourMaintenanceLocation => 'Garagem › Manutenção';

  @override
  String get tourMaintenanceDueTitle => 'Veja logo o que vence';

  @override
  String get tourMaintenanceDueBody =>
      'Óleo, corrente, freios e mais, cada um com uma contagem colorida até o próximo serviço.';

  @override
  String get tourMaintenanceOdoTitle => 'Atualize o hodômetro';

  @override
  String get tourMaintenanceOdoBody =>
      'Digite de vez em quando a leitura real do hodômetro para manter as contagens certas.';

  @override
  String get tourMaintenanceLogTitle => 'Registre um serviço';

  @override
  String get tourMaintenanceLogBody =>
      'Anote o que foi feito e a contagem recomeça.';

  @override
  String get tourPlacesTitle => 'Lugares para motociclistas';

  @override
  String get tourPlacesSubtitle =>
      'Postos, oficinas, peças e pontos de encontro perto de você, no mapa ou em lista.';

  @override
  String get tourPlacesMapTitle => 'Mapa e filtros';

  @override
  String get tourPlacesMapBody =>
      'Filtre por categoria, alterne entre mapa e lista e veja como chegar a qualquer lugar.';

  @override
  String get tourPlacesSavedTitle => 'Lugares salvos';

  @override
  String get tourPlacesSavedBody =>
      'Toque em Salvos, ao lado de Todos, para ver os lugares que você marcou. Funcionam offline.';

  @override
  String get tourPlacesAddTitle => 'Adicione um lugar';

  @override
  String get tourPlacesAddBody =>
      'Conhece um bom mecânico? Adicione e avalie lugares para ajudar outros motociclistas.';

  @override
  String get tourSocialTitle => 'Rodem juntos';

  @override
  String get tourSocialSubtitle =>
      'Compartilhe viagens, encontre motociclistas e fale de moto, tudo em um só lugar.';

  @override
  String get tourSocialFeedTitle => 'Feed de viagens e pessoas';

  @override
  String get tourSocialFeedBody =>
      'Veja viagens compartilhadas, encontre motociclistas para seguir e mande mensagens diretas.';

  @override
  String get tourSocialForumsTitle => 'Fóruns';

  @override
  String get tourSocialForumsBody =>
      'Fóruns por modelo de moto para customização, problemas e encontros.';

  @override
  String get tourSocialGroupTitle => 'Viagens em grupo';

  @override
  String get tourSocialGroupBody =>
      'Rodem juntos em um mapa ao vivo, com canal de voz para falar com o grupo todo.';

  @override
  String get tourProfileTitle => 'Seu perfil de motociclista';

  @override
  String get tourProfileSubtitle =>
      'Sua página pública: números, garagem, seguidores e quem você segue.';

  @override
  String get tourProfileLocation => 'Garagem › Ver perfil';

  @override
  String get tourProfileQrTitle => 'Seguir por QR';

  @override
  String get tourProfileQrBody =>
      'Mostre seu código QR para um parceiro de estrada seguir você com uma leitura, ou escaneie o dele.';

  @override
  String get tourProfilePrivacyTitle => 'Você escolhe quem vê o quê';

  @override
  String get tourProfilePrivacyBody =>
      'Em Editar perfil, decida quem pode ver seu perfil e suas motos.';

  @override
  String get tourProfileSafeQrTitle => 'Cartão médico SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'Nos Ajustes, crie um cartão escaneável com seu tipo sanguíneo e contatos de emergência para os socorristas.';

  @override
  String get tourForumsFindTitle => 'Encontre o fórum da sua moto';

  @override
  String get tourForumsFindBody =>
      'Os posts recentes abrem primeiro. Role um pouco para ver o fórum da sua moto, Marcas e os fóruns por tema, ou busque por moto ou tema.';

  @override
  String get tourForumsAskTitle => 'Pergunte e responda';

  @override
  String get tourForumsAskBody =>
      'Toque em Publicar para perguntar sobre um problema ou compartilhar um guia \"faça você mesmo\" ou uma avaliação de equipamento. A resposta que resolveu é marcada como solução.';

  @override
  String get tourForumsBikeTitle => 'Mostre sua moto';

  @override
  String get tourForumsBikeBody =>
      'Anexe sua moto ou um registro de manutenção ao post, para todos saberem exatamente qual é a sua moto.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Todas as suas motos, cada uma com seu hodômetro e histórico de serviços.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'A manutenção abre na moto ativa. Troque quando quiser.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Toque em uma moto para abrir a página de manutenção: itens e combustível. Edite a foto e os dados no menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Sua página pública: números e garagem.';

  @override
  String get fuelTitle => 'Combustível';

  @override
  String get fuelLogTitle => 'Registro de combustível';

  @override
  String get fuelAddTitle => 'Registrar abastecimento';

  @override
  String get fuelEditTitle => 'Editar abastecimento';

  @override
  String get fuelLitersLabel => 'Litros';

  @override
  String get fuelGallonsLabel => 'Galões';

  @override
  String get fuelKmAgoLabel => 'Abasteceu há quantos km? (opcional)';

  @override
  String get fuelMilesAgoLabel => 'Abasteceu há quantas milhas? (opcional)';

  @override
  String get fuelKmAgoHint =>
      'Esqueceu de registrar? Digite os km rodados desde então e nós descontamos do hodômetro.';

  @override
  String get fuelMilesAgoHint =>
      'Esqueceu de registrar? Digite as milhas rodadas desde então e nós descontamos do hodômetro.';

  @override
  String get unitLitre => 'L';

  @override
  String get unitGallon => 'gal';

  @override
  String get unitKmPerLitre => 'km/L';

  @override
  String get unitMpg => 'mpg';

  @override
  String get unitMi => 'mi';

  @override
  String get unitMph => 'mph';

  @override
  String widgetServiceIn(String item, String when) {
    return '$item em $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: venceu há $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item: vence agora';
  }

  @override
  String get widgetServiceFallback => 'Serviço';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Sem dados ainda';

  @override
  String get widgetNoServiceData => 'Sem dados de serviço ainda';

  @override
  String get widgetNoBike => 'Nenhuma moto ainda';

  @override
  String get widgetNoFuelData => 'Nada registrado ainda';

  @override
  String widgetStreakDays(int count) {
    return '$count d seguidos';
  }

  @override
  String get fuelTotalCostLabel => 'Total pago';

  @override
  String get fuelPricePerLiterLabel => 'Preço por litro';

  @override
  String get fuelPriceHint =>
      'Preencha dois destes: litros, total pago e preço por litro; o terceiro é calculado.';

  @override
  String get fuelPriceHintGallons =>
      'Preencha dois destes: galões, total pago e preço por galão; o terceiro é calculado.';

  @override
  String get fuelFullTankLabel => 'Tanque cheio';

  @override
  String fuelFullTankHint(String unit) {
    return 'Necessário para o $unit. Desative se não encheu o tanque.';
  }

  @override
  String get fuelStationLabel => 'Posto (opcional)';

  @override
  String get fuelSave => 'Salvar abastecimento';

  @override
  String get fuelSaved => 'Abastecimento salvo';

  @override
  String get fuelUpdated => 'Abastecimento atualizado';

  @override
  String get fuelSaveFailed =>
      'Não foi possível salvar o abastecimento. Tente de novo.';

  @override
  String get fuelDeleteTitle => 'Excluir este abastecimento?';

  @override
  String get fuelDeleteBody =>
      'Ele será removido deste celular e do seu backup.';

  @override
  String get fuelDeleted => 'Abastecimento excluído';

  @override
  String get fuelMoneyRequired => 'Digite o total ou o preço por litro';

  @override
  String get fuelMoneyRequiredGallons => 'Digite o total ou o preço por galão';

  @override
  String get fuelOdometerBelowEarlier =>
      'Menor que o hodômetro de um abastecimento anterior';

  @override
  String get visitOdometerBelowEarlier =>
      'Menor que a leitura de uma revisão anterior. Se o hodômetro foi trocado, você ainda pode salvar.';

  @override
  String get fuelOdometerAboveLater =>
      'Maior que o hodômetro de um abastecimento posterior';

  @override
  String get fuelEmptyTitle => 'Nenhum abastecimento registrado ainda';

  @override
  String fuelEmptyBody(String unit) {
    return 'Registre cada abastecimento para ver seu $unit real e o gasto com combustível.';
  }

  @override
  String get fuelPartial => 'Parcial';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit médio';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Último $unit';
  }

  @override
  String get fuelTotalSpent => 'Gasto com combustível';

  @override
  String get fuelTotalLiters => 'Litros';

  @override
  String fuelCostPerKm(String unit) {
    return 'Custo por $unit';
  }

  @override
  String get fuelAvgPrice => 'Preço médio/L';

  @override
  String get fuelAvgPriceGallon => 'Preço médio/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abastecimentos',
      one: '1 abastecimento',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'O $unit aparece depois de dois abastecimentos com tanque cheio.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Nenhum abastecimento ainda. Registre um para acompanhar o $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Média $efficiency $unit · último abastecimento $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Último abastecimento $date';
  }

  @override
  String get archiveOptFuelLogs => 'Registros de combustível';

  @override
  String get archiveOptFuelLogsHint =>
      'Exclui o histórico de abastecimentos desta moto.';

  @override
  String get chartFuelSpend => 'Gasto com combustível por mês';

  @override
  String get chartFuelEfficiency => 'Consumo de combustível';

  @override
  String get chartFuelCostPerKm => 'Custo de combustível por km';

  @override
  String get chartFuelGallons => 'Galões por mês';

  @override
  String get chartFuelLiters => 'Litros por mês';

  @override
  String get fuelChartEmptyHint => 'Registre abastecimentos para ver isto';

  @override
  String get analyticsColMonth => 'Mês';

  @override
  String get analyticsColFillUps => 'Abastecimentos';

  @override
  String get analyticsColDistance => 'Distância';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Seu máximo foi $value em $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trechos de tanque cheio',
      one: '1 trecho de tanque cheio',
    );
    return 'Média de $value em $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Registre dois abastecimentos com tanque cheio para medir isto.';

  @override
  String get oemGuideTitle => 'Mantenha as viagens gravando';

  @override
  String oemGuideIntro(String brand) {
    return 'Celulares $brand fecham apps em segundo plano para poupar bateria, o que pode cortar uma viagem no meio. Mude estes três ajustes uma vez.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Ative o Início automático (também chamado de Inicialização automática ou Início em segundo plano) para o ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Abrir ajustes de início automático';

  @override
  String get oemGuideStepBattery =>
      'Nas informações do app ThrottleIQ, defina Bateria como \"Sem restrições\" ou \"Permitir atividade em segundo plano\".';

  @override
  String get oemGuideStepLock =>
      'Nos apps recentes, bloqueie o ThrottleIQ (toque e segure ou puxe o cartão para baixo) para que limpar a lista não o feche.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Guia passo a passo para celulares $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Viagens cortadas no seu $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Celulares $brand podem fechar o ThrottleIQ no meio da viagem para poupar bateria. Três ajustes evitam isso, e leva um minuto.';
  }

  @override
  String get oemGuideShowMe => 'Mostrar';

  @override
  String get oemGuideStepSleepingApps =>
      'Em Bateria (Assistência do aparelho) → Limites de uso em segundo plano, remova o ThrottleIQ de Apps em suspensão e Apps em suspensão profunda.';

  @override
  String get oemGuideOpenBatterySettings => 'Abrir ajustes de bateria';

  @override
  String get oemGuideSettingsTitle => 'As viagens param sozinhas?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Ajustes de bateria para celulares $brand continuarem gravando';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Alguns celulares fecham apps em segundo plano para poupar bateria, o que pode cortar uma viagem no meio. Se isso continuar acontecendo, mude estes três ajustes uma vez.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Guias passo a passo para outros celulares';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Ajustes de bateria para seu celular continuar gravando';

  @override
  String get yourThrottleIqSection => 'Seu ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Fique só com o que você usa. Desativar algo esconde a função e para o que ela coleta. Nada é excluído, então você pode reativar quando quiser.';

  @override
  String get communityFieldLabel => 'Comunidade';

  @override
  String get communityFullLabel => 'Tudo';

  @override
  String get communityFullDescription => 'Viagens, motociclistas e fóruns';

  @override
  String get communityForumsLabel => 'Só fóruns';

  @override
  String get communityForumsDescription => 'Sem feed nem pessoas';

  @override
  String get communityOffLabel => 'Desativada';

  @override
  String get communityOffDescription => 'Sem comunidade';

  @override
  String get placesModuleTitle => 'Lugares e rotas';

  @override
  String get placesModuleSubtitle => 'Postos, mecânicos, blitz e rotas salvas';

  @override
  String get rideTrackingModuleTitle => 'Registro de viagens';

  @override
  String get rideTrackingModuleSubtitle =>
      'Gravação, análise das viagens e hodômetro automático. Usa sua localização.';

  @override
  String get moduleKeepOnAction => 'Manter ativado';

  @override
  String get moduleTurnOffAction => 'Desativar';

  @override
  String get communityForumsOnlyWarningTitle =>
      'Esconder viagens e motociclistas?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Você não verá as viagens que outros compartilham e não poderá seguir, enviar mensagens nem fazer viagens em grupo com ninguém. Quem roda nas mesmas estradas costuma ser o primeiro a avisar de uma via fechada.';

  @override
  String get communityOffWarningTitle => 'Desativar a comunidade?';

  @override
  String get communityOffWarningBody =>
      'Você também perde os fóruns, onde donos de uma moto igual à sua respondem perguntas e compartilham soluções. O que você já publicou continua no ar.';

  @override
  String get placesOffWarningTitle => 'Desativar Lugares?';

  @override
  String get placesOffWarningBody =>
      'Você não verá os lugares adicionados por motociclistas ou do OpenStreetMap (postos, mecânicos, blitz, radares) nem suas rotas salvas.';

  @override
  String get rideTrackingOffWarningTitle => 'Desativar o registro de viagens?';

  @override
  String get rideTrackingOffWarningBody =>
      'O ThrottleIQ vai parar de usar sua localização. A gravação de viagens, as análises e a detecção de trajetos são desativadas, e os lembretes de manutenção só podem usar as leituras do hodômetro que você digitar. Suas viagens anteriores são mantidas.';

  @override
  String get rideTrackingOffDuringRide =>
      'Termine sua viagem antes de desativar o registro de viagens.';

  @override
  String get modulesUpdatedSnack =>
      'Pronto. Suas abas agora mostram só o que você usa.';

  @override
  String get simpleRidesWeekTitle => 'Últimos 7 dias';

  @override
  String get simpleRidesListTitle => 'Suas viagens';

  @override
  String get simpleRidesFuel => 'Custo de combustível (estimativa)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Quilômetros rodados por dia nos últimos 7 dias: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Combustível: cerca de $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get simpleRidesEmptyTitle => 'Nenhuma viagem ainda';

  @override
  String get simpleRidesEmptyBody =>
      'Inicie uma viagem e ela aparece aqui com distância, tempo e custo de combustível.';

  @override
  String get simpleRidesStartRide => 'INICIAR VIAGEM';

  @override
  String get simpleRidesNoBikeTitle => 'Primeiro adicione sua moto';

  @override
  String get simpleRidesNoBikeBody =>
      'As viagens são salvas na sua moto, então adicione-a para começar.';

  @override
  String get simpleRidesAddBike => 'Adicionar moto';

  @override
  String get simpleRidesDistance => 'Distância';

  @override
  String get simpleRidesTime => 'Tempo';

  @override
  String get simpleRidesTopSpeed => 'Velocidade máxima';

  @override
  String get simpleRidesAvgSpeed => 'Velocidade média';

  @override
  String get simpleRidesNotFound => 'Esta viagem não está neste celular.';

  @override
  String get simpleBikeChecksTitle => 'Manutenção';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Feito';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens estão em dia',
      one: '1 item está em dia',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Nenhum item configurado ainda. Diga quando cada um foi feito pela última vez e a gente lembra você.';

  @override
  String get simpleBikeSetupAction => 'Configurar manutenção';

  @override
  String get simpleBikeFuelTitle => 'Histórico de combustível';

  @override
  String get simpleBikeFuelEmpty => 'Nenhum abastecimento ainda.';

  @override
  String get simpleBikeAddFuel => 'Registrar abastecimento';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Encontrar por perto';

  @override
  String get simpleBikeNearbyAction => 'Encontrar postos e mecânicos por perto';

  @override
  String get simpleBikeNearbyFuel => 'Postos de combustível';

  @override
  String get simpleBikeNearbyGarage => 'Mecânicos';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Nenhum encontrado em um raio de $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'a $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Primeiro adicione sua moto';

  @override
  String get simpleBikeNoBikeBody =>
      'A manutenção, o combustível e os documentos dela aparecem aqui.';

  @override
  String get simpleBikeAddBike => 'Adicionar moto';

  @override
  String get simpleModeTitle => 'Modo simples';

  @override
  String get simpleModeSubtitle =>
      'Só o básico: botões grandes, números claros. Desative quando quiser para ter tudo de volta.';

  @override
  String get simpleModeOnTitle => 'Mudar para o Modo simples?';

  @override
  String get simpleModeOnBody =>
      'Você verá só o básico. Fóruns, chat, feed de viagens, Lugares, rotas e estatísticas detalhadas ficam escondidos, não excluídos. Desative quando quiser nos Ajustes para tê-los de volta.';

  @override
  String get simpleModeOnAction => 'Usar Modo simples';

  @override
  String get simpleModeNavHome => 'Início';

  @override
  String get simpleModeNavBike => 'Moto';

  @override
  String get simpleModeOffSnack => 'O app completo voltou.';

  @override
  String get simpleModeCommunityPeople =>
      'O Modo simples mantém Pessoas: encontre motociclistas e siga-os. Fóruns, chat e o feed de viagens ficam escondidos.';

  @override
  String get simpleModeCommunityHidden =>
      'A comunidade fica escondida no Modo simples.';

  @override
  String get simpleHomeOpenRide => 'Viagem em andamento: abrir';

  @override
  String get simpleHomeNoBike =>
      'Adicione sua moto para ver viagens, combustível e manutenção em um só lugar.';

  @override
  String get simpleHomeNoFuel =>
      'Nenhum abastecimento registrado ainda. Registre o próximo para ver quanto gasta e seu consumo.';

  @override
  String get simpleHomeThisMonth => 'Este mês';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit rodados';
  }

  @override
  String get simpleHomeFuelSpent => 'gastos com combustível';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · bom';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · razoável';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · abaixo do seu normal';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Seu normal: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Consumo: ainda faltam dados. Encha o tanque duas vezes para ver.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · falta mais um tanque cheio para avaliar';
  }

  @override
  String get simpleHomeHelp => 'Emergência';

  @override
  String get simpleHomeHelpTitle => 'Emergência';

  @override
  String get simpleHomeHelpBody =>
      'Ligue para um contato da família ou mande uma mensagem dizendo onde você está. Nada é enviado até você tocar em enviar no seu app de mensagens.';

  @override
  String get simpleHomeSendLocation => 'Enviar minha localização';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Preciso de ajuda. Estou aqui: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Não foi possível obter sua localização. Verifique se a localização está ativada e tente de novo.';

  @override
  String get simpleHomeSmsFailed =>
      'Não foi possível abrir seu app de mensagens.';

  @override
  String get simpleHomeNoContacts =>
      'Você ainda não adicionou um contato da família.';

  @override
  String get simpleHomeAddContact => 'Adicionar um contato da família';

  @override
  String get simpleHomeContactsFailed =>
      'Não foi possível carregar seus contatos da família. Verifique sua internet e tente de novo.';

  @override
  String get manualOdometerHint =>
      'As viagens não são registradas, então atualize isto de vez em quando para manter os lembretes de manutenção corretos.';

  @override
  String get phonePlacementLabel => 'Celular';

  @override
  String get phonePlacementMount => 'No suporte';

  @override
  String get phonePlacementPocket => 'No bolso';

  @override
  String get phonePlacementBag => 'Na mochila';

  @override
  String get phonePlacementHint =>
      'Ajuda o app a diferenciar uma queda de um solavanco.';

  @override
  String impactQuestionTitle(String time) {
    return 'Possível queda às $time';
  }

  @override
  String get impactQuestionBody =>
      'Seu celular registrou uma pancada forte e depois parou de se mover. Você caiu?';

  @override
  String get impactAnswerYes => 'Sim, eu caí';

  @override
  String get impactAnswerPhoneFell => 'Não, meu celular caiu';

  @override
  String get impactAnswerBump => 'Não, foi só um solavanco';

  @override
  String get impactAnswerJump => 'Não, foi um salto ou aterrissagem';

  @override
  String get rideTerrainOffRoad => 'Off-road';

  @override
  String get rideTerrainTooltip =>
      'Modo off-road: aterrissagens de saltos não são marcadas como queda';

  @override
  String get impactAnswerHardStop => 'Não, freei forte';

  @override
  String get impactAnswerUnsure => 'Não sei';

  @override
  String get impactFollowUpTitle =>
      'Que bom que você está bem. Duas perguntas rápidas ajudam o app a aprender:';

  @override
  String get impactSeverityLabel => 'Foi grave?';

  @override
  String get impactSeverityNone => 'Sem ferimentos';

  @override
  String get impactSeverityMinor => 'Ferimentos leves';

  @override
  String get impactSeverityMedical => 'Precisei de atendimento médico';

  @override
  String get impactSurfaceLabel => 'Tipo de piso';

  @override
  String get surfacePaved => 'Asfalto';

  @override
  String get surfaceBroken => 'Via esburacada';

  @override
  String get surfaceDirt => 'Terra';

  @override
  String get surfaceGravel => 'Cascalho';

  @override
  String get surfaceWet => 'Molhado';

  @override
  String get surfaceRailCrossing => 'Passagem de nível';

  @override
  String get surfaceSpeedBump => 'Lombada';

  @override
  String get impactSaveAnswer => 'Salvar';

  @override
  String get impactThanks => 'Obrigado — isso ajuda.';

  @override
  String get reportCrashAction => 'Relatar um acidente ou queda';

  @override
  String get reportCrashTitle => 'Quando aconteceu?';

  @override
  String get reportCrashBody =>
      'Deslize até o momento em que você caiu. Isso ajuda o app a aprender com as quedas que não percebeu.';

  @override
  String get reportCrashSaved => 'Relato enviado. Obrigado.';

  @override
  String get crashResearchTitle => 'Ajude a melhorar a detecção de acidentes';

  @override
  String get crashResearchDesc =>
      'Compartilha suas respostas sobre quedas e as leituras dos sensores em torno delas, sem seu nome nem a localização exata (só uma área de ~1 km). Vem desativado.';

  @override
  String get editRide => 'Editar viagem';

  @override
  String get seeMore => 'Ver mais';

  @override
  String get deleteRide => 'Excluir viagem';

  @override
  String get deleteSharedPostBody =>
      'Isso exclui só o post compartilhado. Os dados da viagem ficam no seu histórico.\n\nPara excluir tudo desta viagem, vá em Viagens → Histórico → a viagem → Excluir.';

  @override
  String get deleteRideConfirmTitle => 'Excluir esta viagem?';

  @override
  String get deleteRideConfirmBody =>
      'Isso exclui para sempre a viagem, a rota e as estatísticas do seu histórico. O post compartilhado, se houver, também é removido. Não dá para desfazer.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Não foi possível salvar as alterações: $e';
  }

  @override
  String get rideActionsTooltip => 'Ações da viagem';

  @override
  String get copCheckpointHere => 'Blitz aqui';

  @override
  String get parkingPinHere => 'Marcar onde parei';

  @override
  String get batterySaver => 'Economia de bateria';

  @override
  String get minimizeRide => 'Minimizar';

  @override
  String get checkpointExpiresInDay => 'Expira em 24 h';

  @override
  String get checkpointPermanent => 'Permanente';

  @override
  String get checkpointSaved => 'Blitz salva';

  @override
  String get checkpointSaveFailed => 'Não foi possível salvar a blitz';

  @override
  String get noGpsFixYet => 'Ainda sem sinal de GPS';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Gravando viagem · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Viagem pausada · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Como chegar à moto';

  @override
  String placeReportedAt(String time) {
    return 'Informado $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'expira em $hours h';
  }

  @override
  String get placeReportExpired => 'expirado';

  @override
  String get placesCacheTitle => 'Lugares offline';

  @override
  String get placesCacheSubtitle =>
      'Postos, oficinas e outros lugares salvos neste celular a partir das suas viagens, para carregar sem internet.';

  @override
  String get placesCacheClear => 'Limpar';

  @override
  String get placesCacheCleared => 'Lugares offline limpos';

  @override
  String get placesCacheClearFailed =>
      'Não foi possível limpar os lugares offline';

  @override
  String get forumShare => 'Compartilhar';

  @override
  String get forumShareToGroupsTitle => 'Compartilhar em grupos';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Todo post aparece em Todos os motociclistas. Você também pode escolher até $max grupos.';
  }

  @override
  String get allRidersGroup => 'Todos os motociclistas';

  @override
  String get allRidersGroupSubtitle => 'Todos os posts de todos os grupos';

  @override
  String get noticeBoard => 'Mural de avisos do ThrottleIQ';

  @override
  String get noticeBoardSubtitle =>
      'Novidades oficiais da equipe do ThrottleIQ';

  @override
  String get pinnedNotice => 'Aviso fixado';

  @override
  String get waitingToUpload => 'Aguardando envio';

  @override
  String get forumShareYourGroups => 'Seus grupos';

  @override
  String forumShareCount(int count, int max) {
    return '$count de $max grupos';
  }

  @override
  String get advancedSettingsTitle => 'Avançado';

  @override
  String get advancedSettingsSubtitle =>
      'Partes do app, dados offline, pesquisa e o retrovisor Indriyo';

  @override
  String get indriyoSection => 'Retrovisor Indriyo';

  @override
  String get indriyoDescription =>
      'Pareie a câmera traseira Indriyo para ver um retrovisor enquanto pilota. Ela não dá alertas.';

  @override
  String get indriyoEnableTitle => 'Usar Indriyo';

  @override
  String get indriyoEnableSubtitle =>
      'Adiciona um botão de retrovisor à tela da viagem';

  @override
  String get indriyoPairingSteps =>
      '1. Ligue a câmera Indriyo.\n2. Conecte-se ao Wi-Fi dela nos ajustes de Wi-Fi do celular.\n3. Toque em Testar conexão.';

  @override
  String get indriyoStreamUrlLabel => 'Endereço de vídeo da câmera';

  @override
  String get indriyoTestConnection => 'Testar conexão';

  @override
  String get indriyoTesting => 'Testando…';

  @override
  String get indriyoConnected => 'Câmera encontrada. A Indriyo está pareada.';

  @override
  String get indriyoNotConnected =>
      'Não foi possível acessar a câmera. Verifique se você está no Wi-Fi dela e se o endereço está certo.';

  @override
  String get indriyoInvalidUrl =>
      'Digite um endereço que comece com http:// ou https://';

  @override
  String get indriyoSimulationTitle => 'Modo demo';

  @override
  String get indriyoSimulationSubtitle =>
      'Mostra trânsito e alertas inventados no lugar da câmera. Só para experimentar o retrovisor.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Custo de combustível por milha';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Você pode adicionar até $max contatos de emergência. Remova um para adicionar outro.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, viagem em grupo ao vivo, $count rodando. Abrir';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Entrar na viagem de $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Ao entrar, você compartilha sua localização em tempo real com $name e com todos nesta viagem enquanto o mapa do grupo estiver aberto. Só entre em viagens de quem você conhece. A sua própria viagem também começa a ser gravada.';
  }

  @override
  String get groupRideShareLocationTitle =>
      'Compartilhar sua localização em tempo real?';

  @override
  String get groupRideShareLocationBody =>
      'Todos nesta viagem, inclusive quem a organizou, verão onde você está enquanto este mapa estiver aberto. Se não compartilhar, você ainda vê o grupo.';

  @override
  String get groupRideNotSharingLocation =>
      'Você não está compartilhando sua localização, então o grupo não vê você. Você ainda vê o grupo.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Seguir $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Só siga motociclistas que você conhece. Se seguirem você de volta, eles poderão ver as viagens e os dados do perfil que você compartilha com seguidores mútuos.';

  @override
  String get followLinkUnavailable =>
      'Não foi possível carregar o perfil deste motociclista, então ninguém foi seguido. Verifique sua conexão ou procure por ele na busca.';

  @override
  String get maintRecordsTitle => 'Histórico, custos e documentos';

  @override
  String get themeSection => 'Tema';

  @override
  String get themeDescription => 'Cores, letras e cantos do app inteiro.';

  @override
  String get themeDarkClassicLabel => 'Escuro clássico';

  @override
  String get themeNeoWhiteLabel => 'Neo claro';

  @override
  String get themeNeoDarkLabel => 'Neo escuro';

  @override
  String get themeRetroWhiteLabel => 'Retrô claro';

  @override
  String get themeWhiteEditorialLabel => 'Editorial claro';

  @override
  String get batchExportTitle => 'Exportar viagens em lote';

  @override
  String get batchExportSubtitle =>
      'Várias viagens em um GPX + um JSON, para planilhas ou IA';

  @override
  String get batchExportAllBikes => 'Todas as motos';

  @override
  String get batchExportAnyDate => 'Qualquer data';

  @override
  String get batchExportMinKm => 'Km mín.';

  @override
  String get batchExportMaxKm => 'Km máx.';

  @override
  String get batchExportAction => 'Exportar';

  @override
  String get batchExportNoRides =>
      'Nenhuma viagem concluída corresponde a estes filtros';

  @override
  String get forumsFeedEmpty =>
      'Nenhum post ainda. Toque em Publicar para começar!';

  @override
  String get boardBrands => 'Marcas';

  @override
  String get forumPostButton => 'Publicar';

  @override
  String get forumPostTypeOthers => 'Outros';

  @override
  String get forumTopicSearchHint => 'Busque temas, ex.: Yamaha ou óleo';

  @override
  String get forumSuggested => 'Sugeridos';

  @override
  String get forumEveryPostInFeed =>
      'Todo post aparece no feed dos Fóruns, com ou sem tema.';

  @override
  String forumTopicsLabel(int max) {
    return 'Temas (até $max)';
  }

  @override
  String get goalsTitle => 'O que você quer do ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Escolha o que precisa. Dá para ativar o resto depois.';

  @override
  String get goalTracking => 'Registrar minhas viagens';

  @override
  String get goalTrackingDesc =>
      'Registro automático de viagens, estatísticas e dicas para pilotar melhor';

  @override
  String get goalMaintenance => 'Manutenção e custos de uso';

  @override
  String get goalMaintenanceDesc =>
      'Lembretes de manutenção, combustível e custo diário';

  @override
  String get goalFamily => 'Compartilhar viagens ao vivo com a família';

  @override
  String get goalFamilyDesc =>
      'Crie uma senha em Ajustes > Avançado para ter um link que mostra onde você está';

  @override
  String get goalConnect => 'Conhecer motociclistas';

  @override
  String get goalConnectDesc => 'Feed de viagens, chat e viagens em grupo';

  @override
  String get goalHelp => 'Ajuda com problemas da moto';

  @override
  String get goalHelpDesc => 'Pergunte e responda nos fóruns';

  @override
  String get goalLocal => 'Avaliar oficinas e postos da região';

  @override
  String get goalLocalDesc => 'Veja e avalie lugares perto de você';

  @override
  String get goalAlwaysIncluded => 'Sempre incluído';

  @override
  String get goalsFootnote =>
      'Nada é excluído. Mude quando quiser em Ajustes → Avançado.';

  @override
  String get goalsContinue => 'Continuar';

  @override
  String get goalsContinueMaintenanceOnly => 'Continuar só com manutenção';

  @override
  String get offerTitle1 => 'Quer mais do ThrottleIQ?';

  @override
  String get offerTitle2 => 'Ainda rodando com o básico?';

  @override
  String get offerBody =>
      'Estas partes estão desativadas. Marque as que quer ativar.';

  @override
  String get offerTurnOn => 'Ativar';

  @override
  String get offerNotNow => 'Agora não';

  @override
  String get offerRemindWeek => 'Lembrar em uma semana';

  @override
  String get offerDontAskAgain => 'Não perguntar de novo';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading ainda está certo?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Inclui $delta de trajetos detectados automaticamente desde a última conferência';
  }

  @override
  String get odometerCheckPromptHint =>
      'Confirme a leitura da sua moto para manter corretas as contagens de manutenção.';

  @override
  String get odometerCheckYesRight => 'Sim, está certo';

  @override
  String get odometerCheckFixIt => 'Corrigir';

  @override
  String get odometerCheckNotNow => 'Agora não';

  @override
  String get odometerConfirmedToast => 'Hodômetro confirmado';

  @override
  String get spendOther => 'Outros (notas e tarefas)';

  @override
  String get serviceRecordOther => 'Outros';

  @override
  String get bikeNotesTitle => 'Notas';

  @override
  String get bikeNotesAll => 'Todas as notas';

  @override
  String get bikeNotesCardEmpty =>
      'Anote algo ou crie uma tarefa para esta moto.';

  @override
  String get bikeNotesEmpty => 'Nada aqui ainda.';

  @override
  String get bikeNotesNote => 'Nota';

  @override
  String get bikeNotesTodo => 'Tarefa';

  @override
  String get bikeNotesTextHint => 'O que você quer lembrar?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Custo em $currency (opcional)';
  }

  @override
  String get bikeNotesPin => 'Fixar na página de manutenção';

  @override
  String get bikeNotesAdd => 'Adicionar';

  @override
  String get bikeNotesSave => 'Salvar';

  @override
  String get bikeNotesDelete => 'Excluir';

  @override
  String get odometerMi => 'Hodômetro (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Atual ($value)';
  }

  @override
  String get snoozeThreeDays => '3 dias';

  @override
  String get snoozeOneWeek => '1 semana';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Depois de $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, volta depois de $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Do manual da $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Estimativa: encurta os intervalos por poeira e trânsito de anda e para, não vem do manual';

  @override
  String get ridesOnThisBike => 'Viagens com esta moto';

  @override
  String get setupHistoryLabel => 'O que mais você sabe?';

  @override
  String get setupHistoryHelper =>
      'Deixe os campos em branco se acabou de ser feito. O que você não souber entra na lista para você verificar.';

  @override
  String get setupHistoryDone => 'Já foi feito';

  @override
  String get setupHistoryNotFitted => 'Minha moto não tem';

  @override
  String get leanGaugesAction => 'Inclinação e força G';

  @override
  String get voiceCoachSubtitle => 'Avisos falados enquanto pilota';

  @override
  String get voiceCoachOverspeed => 'Excesso de velocidade, no limite acima';

  @override
  String get voiceCoachLean => 'Ângulo de inclinação';

  @override
  String get voiceCoachFatigue => 'Cansaço: hora de parar';

  @override
  String get voiceCoachAction => 'Dicas por voz';

  @override
  String get lapTimerAction => 'Cronômetro de volta (linha aqui)';

  @override
  String get leanEstimateLabel => 'INCLIN. (EST.)';

  @override
  String get gForceLabel => 'FORÇA G';

  @override
  String get gForcePeakLabel => 'PICO DE G';

  @override
  String get lapWaiting =>
      'Cronômetro de volta: passe por este ponto de novo para fechar uma volta';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Volta $count · última $last · melhor $best';
  }

  @override
  String get coachOverspeed => 'Excesso de velocidade. Reduza.';

  @override
  String get coachTakeABreak =>
      'Você está rodando há bastante tempo. Faça uma pausa.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg graus de inclinação.';
  }

  @override
  String get leanLeftShort => 'esquerda';

  @override
  String get leanRightShort => 'direita';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Inclinação $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Curvas e força G';

  @override
  String get analysisMaxLean => 'Inclinação máxima (estimativa)';

  @override
  String get analysisLeanLeftRight => 'Inclinação esquerda / direita';

  @override
  String get analysisPeakLateral => 'Pico em curva';

  @override
  String get analysisPeakBrake => 'Pico de frenagem';

  @override
  String get analysisPeakAccel => 'Pico de aceleração';

  @override
  String get analysisSpeedMixTitle =>
      'Faixas de velocidade (tempo · distância)';

  @override
  String get speedBandStopped => 'Parado (abaixo de 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Parado (abaixo de 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Urbano ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Rápido ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Veloz ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Curvas (estimativa)';

  @override
  String get analysisCornersTotal => 'Curvas';

  @override
  String get analysisCornersLeftRight => 'Esquerda / direita';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Curvas por $unit';
  }

  @override
  String get analysisLeaningShare => 'Tempo rodando inclinado';

  @override
  String get analysisLongestTurn => 'Curva mais longa';

  @override
  String get analysisTrailBrake => 'Freada brusca com a moto inclinada';

  @override
  String get analysisSkillsTitle => 'Habilidades de pilotagem (estimativa)';

  @override
  String get skillBraking => 'Frenagem';

  @override
  String get skillThrottle => 'Acelerador';

  @override
  String get skillCornering => 'Equilíbrio';

  @override
  String get skillPace => 'Constância';

  @override
  String get skillSpeed => 'Controle da velocidade';

  @override
  String analysisPer100Title(String unit) {
    return 'Eventos por 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Subidas';

  @override
  String get analysisMaxGrade => 'Subida mais íngreme';

  @override
  String get analysisClimbRate => 'Ritmo de subida';

  @override
  String get analysisJamCostTitle => 'Custo do engarrafamento (estimativa)';

  @override
  String get analysisJamFuel => 'Combustível gasto parado';

  @override
  String get analysisJamMoney => 'Custo';

  @override
  String get chartLeanBalance => 'Equilíbrio da inclinação esq./dir.';

  @override
  String get chartSpeedByHour => 'Velocidade rodando por hora de saída';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Mais rápido quando sai às $fast, mais lento às $slow';
  }

  @override
  String get chartHarshPer100Km => 'Eventos bruscos por 100 km';

  @override
  String get sensorCheckAction => 'Verificar sensores';

  @override
  String sensorCheckScore(int score) {
    return 'Saúde dos sensores $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Sem sinal de GPS. Verifique a permissão de localização e vá para um lugar aberto.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS com precisão de $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Sensor de movimento funcionando';

  @override
  String get sensorCheckImuMissing => 'Sem leituras do sensor de movimento';

  @override
  String get sensorCheckBatteryOk =>
      'Os ajustes de bateria permitem gravar em segundo plano';

  @override
  String get sensorCheckBatteryLimited =>
      'A otimização de bateria pode interromper a gravação em segundo plano';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Relatório em PDF';

  @override
  String get rideReportTitle => 'Relatório de viagem do ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'A localização precisa está desativada. Ative nos Ajustes para gravar uma viagem.';

  @override
  String get autoTrackingChannelName => 'Gravação de viagem';

  @override
  String get autoTrackingChannelDesc =>
      'Aparece enquanto o ThrottleIQ grava uma viagem ou espera por uma.';

  @override
  String get autoTrackingWatchingNotification => 'Detectando viagens';

  @override
  String get indriyoNoSignal => 'SEM SINAL DA CÂMERA';

  @override
  String get indriyoMirrorOnly => 'SÓ RETROVISOR - SEM ALERTAS';

  @override
  String statsShareGetApp(String link) {
    return 'Baixe o ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Remover $name desta viagem?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Essa pessoa deixa de ver onde o grupo está e não pode voltar a esta viagem com o código.';

  @override
  String get groupRideEndForAllTitle =>
      'Encerrar a viagem em grupo para todos?';

  @override
  String get groupRideEndForAllBody =>
      'Você iniciou esta viagem, então sair a encerra para o grupo todo e o código deixa de funcionar. A gravação da sua própria viagem continua.';

  @override
  String notifFollowedYou(String name) {
    return '$name começou a seguir você';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name convidou você para rodar junto';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name entrou na sua viagem';
  }

  @override
  String get feedLiveBadge => 'AO VIVO';

  @override
  String feedRidingCount(int count) {
    return '$count rodando';
  }

  @override
  String get deleteReplyQuestion => 'Excluir resposta?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respostas',
      one: '1 resposta',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Lugar adicionado';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Ligar para $number (emergência)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Preciso de ajuda. Minha última localização conhecida, de $minutes min atrás: $link';
  }

  @override
  String get privacyPolicy => 'Política de privacidade';

  @override
  String get privacyPolicySubtitle => 'O que guardamos, quem vê e como excluir';

  @override
  String get byContinuingYouAgree =>
      'Ao continuar, você concorda com as regras da comunidade e a política de privacidade.';

  @override
  String get forgotPassword => 'Esqueceu a senha?';

  @override
  String passwordResetSent(String email) {
    return 'Se $email tiver uma conta, um link para redefinir a senha está a caminho. Confira a caixa de entrada e o spam.';
  }

  @override
  String get deleteAccountExplain =>
      'Não dá para desfazer. Talvez seja preciso entrar de novo.\n\nExcluídos agora: seu login, tudo o que o ThrottleIQ guardou neste celular e, na nuvem, suas viagens e trajetos de GPS, viagens compartilhadas, motos, registros de manutenção e combustível, rotas salvas, contatos de emergência, cartão médico, quem você segue e quem segue você, notificações e links ao vivo. Seu perfil fica oculto.\n\nNão excluídos agora: posts e respostas nos fóruns, comentários, avaliações, lugares, mensagens, viagens em grupo, fotos enviadas, registros de acidentes, medalhas e os registros do seu perfil e nome de usuário. Esses itens, e o que não puder ser removido agora, são excluídos manualmente em até 30 dias quando você escreve para hello@blankframe.tech usando o e-mail do seu cadastro.';

  @override
  String bugReportSendTo(String email) {
    return 'Envie o relato para $email.';
  }

  @override
  String get timeAgoJustNow => 'agora mesmo';

  @override
  String timeAgoSeconds(String count) {
    return 'há $count s';
  }

  @override
  String timeAgoMinutes(String count) {
    return 'há $count min';
  }

  @override
  String timeAgoHours(String count) {
    return 'há $count h';
  }

  @override
  String timeAgoDays(String count) {
    return 'há $count d';
  }

  @override
  String get thisIsEbike => 'Esta é uma moto elétrica';

  @override
  String get checkHintFuel =>
      'ex.: Gasolina aditivada, Shell V-Power, tanque de 14 L';

  @override
  String get checkHintOilChange => 'ex.: Motul 7100 10W-40 sintético (1,2 L)';

  @override
  String get checkHintOilFilter => 'ex.: K&N KN-204-1, original 16097-0008';

  @override
  String get checkHintTire =>
      'ex.: Dianteiro: 110/70 R17 (DOT 2423), Traseiro: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'ex.: DID 520 X-Ring (114 elos), pasta para corrente Motul';

  @override
  String get checkHintChainTension =>
      'ex.: folga de 25-30 mm no descanso lateral';

  @override
  String get checkHintBrakeFluid =>
      'ex.: fluido hidráulico Motul DOT 5.1 / DOT 4';

  @override
  String get checkHintFrontPads => 'ex.: Brembo sinterizada 07BB38SA';

  @override
  String get checkHintRearPads =>
      'ex.: Pastilhas / lonas traseiras originais Nissin';

  @override
  String get checkHintSparkPlug => 'ex.: NGK CPR8EA-9, folga de 0,8-0,9 mm';

  @override
  String get checkHintBattery => 'ex.: Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant =>
      'ex.: Motul Motocool Expert 50:50 pronto para uso';

  @override
  String get checkHintAirFilter => 'ex.: Filtro de ar lavável BMC / K&N';

  @override
  String get checkHintOther =>
      'ex.: Marca, especificações, códigos de peças, datas de fabricação, observações...';

  @override
  String get placeAddedOnRideMap =>
      'Radar adicionado. Ele aparece no mapa da viagem.';

  @override
  String rideShareText(String link) {
    return 'Veja esta viagem no ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Escaneie para ver esta viagem';
}
