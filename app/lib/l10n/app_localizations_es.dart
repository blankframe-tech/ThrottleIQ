// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get suggestedForYou => 'Sugerencias para ti';

  @override
  String get showMore => 'Ver más';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get riderFallbackName => 'Motociclista';

  @override
  String get appearanceSection => 'Apariencia';

  @override
  String get languageSection => 'Idioma';

  @override
  String get languageSystemLabel => 'Idioma del sistema';

  @override
  String get languageSystemDescription => 'Igual que tu teléfono';

  @override
  String get emergencyContactsSection => 'Contactos de emergencia';

  @override
  String get emergencyContactsDescription =>
      'Se usan en tu tarjeta SafeQR y en el botón Emergencia del Modo simple. ThrottleIQ todavía no detecta accidentes ni avisa a nadie.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ todavía no avisa a estos contactos automáticamente.';

  @override
  String get emergencyContactsAckTitle => 'Aún no se avisa a tus contactos';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ guardó este contacto, pero todavía no puede enviarle un SMS ni un correo después de un accidente. Hasta que pueda, cuéntale tu ruta a alguien antes de salir.';

  @override
  String get emergencyContactsAckAction => 'Entendido';

  @override
  String get emergencyContactsEmpty =>
      'Aún no hay contactos. Agrega a alguien de confianza.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'No se pudieron cargar los contactos: $error';
  }

  @override
  String get addAction => 'Agregar';

  @override
  String get cancelAction => 'Cancelar';

  @override
  String get addEmergencyContactTitle => 'Agregar contacto de emergencia';

  @override
  String get contactNameField => 'Nombre';

  @override
  String get contactPhoneField => 'Teléfono';

  @override
  String get contactEmailFieldOptional => 'Correo (opcional)';

  @override
  String get signOutAction => 'Cerrar sesión';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Viajes';

  @override
  String get navRecordLabel => 'Grabar';

  @override
  String get navPlacesLabel => 'Lugares';

  @override
  String get navProfileLabel => 'Perfil';

  @override
  String get bikePickerSheetTitle => 'Hoy ruedas con';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes',
      one: '1 viaje',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Cambiar';

  @override
  String get ridesStatLabel => 'Viajes';

  @override
  String get kilometresStatLabel => 'Kilómetros';

  @override
  String get dayStreakStatLabel => 'Días de racha';

  @override
  String get rideNotFoundMessage => 'Viaje no encontrado';

  @override
  String get niceRideGreeting => '¡Qué buen viaje!';

  @override
  String niceRideGreetingNamed(String name) {
    return '¡Qué buen viaje, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'duración';

  @override
  String get avgSpeedStatLabel => 'prom.';

  @override
  String get maxSpeedStatLabel => 'máx.';

  @override
  String get movingStatLabel => 'en marcha';

  @override
  String get jamStatLabel => 'en atasco';

  @override
  String get scoreSmoothLabel => 'Muy suave';

  @override
  String get scoreSteadyLabel => 'Estable';

  @override
  String get scoreAggressiveLabel => 'Agresivo';

  @override
  String get speedBandIdleLabel => 'Parado';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Ágil';

  @override
  String get speedBandHardLabel => 'Fuerte';

  @override
  String get speedOutlierTitle => 'Más rápido de lo habitual aquí';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Llegaste a $riderKmh km/h en una parte de este viaje. Aquí los motociclistas suelen ir a unos $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Llegaste a $riderMph mph en una parte de este viaje. Aquí los motociclistas suelen ir a unos $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Puntuación de conducción';

  @override
  String get outOf100Label => 'de 100';

  @override
  String get hardBrakesStatLabel => 'fren. bruscas';

  @override
  String get rapidAccelStatLabel => 'acel. bruscas';

  @override
  String get highJerkStatLabel => 'tirones';

  @override
  String get routeSectionLabel => 'Ruta';

  @override
  String get saveAndDoneAction => 'Guardar y listo';

  @override
  String get shareAction => 'Compartir';

  @override
  String get rideReplayPlay => 'Reproducir el viaje';

  @override
  String get rideReplayPause => 'Pausar la repetición';

  @override
  String get exportJsonAction => 'Exportar JSON';

  @override
  String get exportGpxAction => 'Exportar GPX';

  @override
  String get exportCsvAction => 'Exportar CSV';

  @override
  String get exportFailedMessage => 'No se pudo exportar';

  @override
  String get telemetrySectionLabel => 'Telemetría';

  @override
  String get ridingPaceLabel => 'Vel. prom. en marcha';

  @override
  String get movingStoppedLabel => 'En marcha / parado';

  @override
  String get routeGpsDetailsLabel => 'Detalles GPS de la ruta';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos de track',
      one: '1 punto de track',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Salida';

  @override
  String get finishPointLabel => 'Llegada';

  @override
  String get exploreFullRouteAction => 'Ver la ruta completa en el mapa';

  @override
  String get saveAsRouteAction => 'Guardar como ruta';

  @override
  String get mapExpandHintLabel => 'Toca el mapa para ampliar';

  @override
  String get elevationGainLabel => 'Desnivel positivo';

  @override
  String get elevationLossLabel => 'Desnivel negativo';

  @override
  String get elevationProfileLabel => 'Perfil de altitud';

  @override
  String get speedProfileLabel => 'Perfil de velocidad';

  @override
  String get rideExportShareSubject => 'Viaje exportado de ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Detectar viajes automáticamente';

  @override
  String get autoTrackingTileSubtitle =>
      'Registra un viaje sin que toques iniciar. Gasta alrededor de un 3–5% de batería al día cuando no estás rodando.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Activa la ubicación para que ThrottleIQ pueda detectar viajes.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Se necesita el permiso de ubicación para detectar viajes. Toca AJUSTES, abre Ubicación, elige \"Siempre\" (Android: \"Permitir todo el tiempo\"), y luego vuelve y activa esto otra vez.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ necesita la ubicación en segundo plano para detectar viajes. Toca AJUSTES, abre Ubicación, elige \"Siempre\" (Android: \"Permitir todo el tiempo\"), y luego vuelve y activa esto otra vez.';

  @override
  String get autoTrackingStartFailedMessage =>
      'No se pudo iniciar el seguimiento en segundo plano en este dispositivo.';

  @override
  String get bikeConfirmationTitle => '¿Qué moto era?';

  @override
  String get bikeConfirmationBody =>
      'Detectamos este viaje automáticamente y lo registramos en tu moto activa. Confírmalo para que tus recordatorios de mantenimiento sigan siendo precisos.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Viaje actualizado.';

  @override
  String get notAMotorcycleRideAction => 'No fue un viaje en moto';

  @override
  String get notAMotorcycleRideConfirmTitle => '¿No fue un viaje en moto?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Esto elimina el viaje y resta su distancia de la moto, para que los recordatorios de mantenimiento sigan siendo precisos. Si tiene una publicación compartida, también se elimina. No se puede deshacer.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Registrado en $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Cambiar de moto';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Grupo';

  @override
  String get rideModeInviteFriendsAction => 'Invitar amigos';

  @override
  String get rideModeJoinByCodeAction => 'Unirse con un código';

  @override
  String get joinRideByCodeTitle => 'Unirse a una salida';

  @override
  String get joinRideByCodeSubtitle =>
      'Escribe el código de 6 caracteres que te pasó quien creó la salida.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Unirme';

  @override
  String get joinRideCodeInvalidFormat => 'Ese código no parece válido.';

  @override
  String get joinRideGenericError =>
      'No se pudo entrar a esa salida. Revisa el código e inténtalo de nuevo.';

  @override
  String get shareRideCodeButtonTooltip => 'Compartir código de la salida';

  @override
  String get shareRideCodeTitle => 'Comparte el código de esta salida';

  @override
  String get shareRideCodeSubtitle =>
      'Cualquiera con este código puede unirse mientras la salida esté activa.';

  @override
  String get shareRideCodeCopyAction => 'Copiar código';

  @override
  String get shareRideCodeShareAction => 'Compartir';

  @override
  String get shareRideCodeCopied => 'Código copiado al portapapeles';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Únete a mi salida \"$rideName\" en ThrottleIQ. ¡Entra con el código $code!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Una tarjeta escaneable con tus datos médicos para los servicios de emergencia';

  @override
  String get safeQrIntro =>
      'Cualquiera puede escanearla con la cámara del teléfono, sin app ni cuenta. Anota lo que quieras que sepan los servicios de emergencia o la policía de tránsito.';

  @override
  String get safeQrEmptyStateHint =>
      'Agrega abajo tu grupo sanguíneo para generar tu tarjeta';

  @override
  String get safeQrMedicalInfoSection => 'Datos médicos';

  @override
  String get safeQrBloodGroupField => 'Grupo sanguíneo';

  @override
  String get safeQrBloodGroupHint => 'p. ej. O+';

  @override
  String get safeQrAllergiesField => 'Alergias';

  @override
  String get safeQrConditionsField => 'Enfermedades';

  @override
  String get safeQrMedicationsField => 'Medicación actual';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (tu primer contacto de emergencia) se incluye automáticamente.';
  }

  @override
  String get safeQrNoContactNote =>
      'Agrega arriba un contacto de emergencia para incluirlo automáticamente en esta tarjeta.';

  @override
  String get safeQrSaveAction => 'Guardar';

  @override
  String get safeQrSavedMessage => 'Datos de SafeQR guardados.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Se guarda de forma privada en tu cuenta, así que vuelve si reinstalas la app o cambias de teléfono. Solo tú puedes verlo hasta que alguien escanee el QR.';

  @override
  String get safeQrShareImageAction => 'Guardar o compartir imagen QR';

  @override
  String get myQrTitle => 'Mi código QR';

  @override
  String get myQrIntro =>
      'Los motociclistas que escanean este código empiezan a seguirte. Funciona con el escáner de ThrottleIQ o con la cámara de cualquier teléfono.';

  @override
  String get myQrShareAction => 'Compartir';

  @override
  String get myQrSaveAction => 'Guardar imagen';

  @override
  String myQrShareText(String link) {
    return 'Sígueme en ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'Código QR guardado en tus fotos.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ no puede guardar en tus fotos. Permite el acceso a las fotos en Ajustes.';

  @override
  String get myQrImageFailed => 'No se pudo crear la imagen de tu código QR.';

  @override
  String get scanQrAction => 'Escanear QR';

  @override
  String get scanQrTitle => 'Escanea el QR de un motociclista';

  @override
  String get scanQrHint =>
      'Apunta la cámara al código QR de ThrottleIQ de otro motociclista para seguirlo.';

  @override
  String get scanQrTorch => 'Linterna';

  @override
  String get scanQrCameraDenied =>
      'El acceso a la cámara está desactivado. Permítelo en Ajustes para escanear códigos QR.';

  @override
  String get scanQrCameraError => 'No se pudo iniciar la cámara.';

  @override
  String followLinkFollowed(String name) {
    return 'Ahora sigues a $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Ya sigues a $name.';
  }

  @override
  String get followLinkSelf => 'Ese es tu propio código QR.';

  @override
  String get followLinkInvalid =>
      'Ese no es un código de motociclista de ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Inicia sesión para terminar de seguir a este motociclista.';

  @override
  String get followLinkFailed =>
      'No se pudo seguir a este motociclista. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get safeQrShareImageFailed => 'No se pudo crear la imagen QR.';

  @override
  String get weatherUnavailableTooltip =>
      'No hay datos del clima para este viaje';

  @override
  String get weatherUnavailableLabel => 'Clima no disponible';

  @override
  String get overspeedSettingTitle => 'Límite para el aviso de velocidad';

  @override
  String get overspeedSettingSubtitle =>
      'Vibración y aviso visual al superar esta velocidad';

  @override
  String get alertFlashSettingTitle => 'Destello en el mapa con las alertas';

  @override
  String get alertFlashSettingSubtitle =>
      'Tiñe la pantalla del viaje con frenadas bruscas, exceso de velocidad y fatiga';

  @override
  String get iosAutoTrackingAdvisory =>
      'Para que la detección de viajes no se interrumpa en iOS, deja ThrottleIQ en segundo plano en lugar de cerrarla desde el selector de apps.';

  @override
  String get recentDetectionsTitle => 'Historial de detecciones';

  @override
  String get recentDetectionsSubtitle =>
      'Revisa los trayectos recientes que la detección automática grabó o descartó';

  @override
  String get recentDetectionsEmpty =>
      'Aún no hay detecciones automáticas recientes.';

  @override
  String get rejectionTooShort => 'El trayecto fue demasiado corto';

  @override
  String get rejectionTooSlow =>
      'La velocidad fue demasiado baja para contarlo como viaje';

  @override
  String get rejectionTooFewFixes => 'No se captaron suficientes puntos GPS';

  @override
  String get rejectionNoMovement => 'No se detectó movimiento de un vehículo';

  @override
  String get rideAlertHardBraking => 'Suave con el freno';

  @override
  String get rideAlertRapidAccel => 'Suave con el gas';

  @override
  String get rideAlertOverspeed => 'Ojo con la velocidad';

  @override
  String get rideAlertFatigue => 'Hora de un descanso';

  @override
  String get liveShareAgainAction => 'Compartir el enlace otra vez';

  @override
  String get liveShareStopAction => 'Dejar de compartir';

  @override
  String get liveShareStopDescription =>
      'El enlace deja de funcionar. Tu viaje se sigue grabando.';

  @override
  String get email => 'Correo';

  @override
  String get emailRequired => 'Escribe tu correo';

  @override
  String get invalidEmail => 'Correo no válido';

  @override
  String get password => 'Contraseña';

  @override
  String get showPassword => 'Mostrar contraseña';

  @override
  String get passwordTooShort => 'Contraseña demasiado corta';

  @override
  String get signIn => 'Iniciar sesión';

  @override
  String get orDivider => 'o';

  @override
  String get continueWithGoogle => 'Continuar con Google';

  @override
  String get noAccountPrompt => '¿No tienes cuenta? ';

  @override
  String get signUp => 'Regístrate';

  @override
  String get welcomeBack => 'Qué bueno verte de nuevo';

  @override
  String get signInSubtitle =>
      'Inicia sesión para seguir registrando tus viajes';

  @override
  String get startRide => 'Iniciar viaje';

  @override
  String get autoTracking => 'Detección automática';

  @override
  String get maintenance => 'Mantenimiento';

  @override
  String get thatUsernameTakenTry =>
      'Ese nombre de usuario ya está en uso. Prueba otro.';

  @override
  String errorWithDetail(Object e) {
    return 'Error: $e';
  }

  @override
  String get whatShouldWeCall => '¿Cómo te llamamos?';

  @override
  String get addFirstBike => 'Agrega tu primera moto';

  @override
  String get nameHandleSoCommunity =>
      'Tu nombre y tu @usuario para que la comunidad te encuentre.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ lleva los viajes y el mantenimiento de cada moto.';

  @override
  String get continueAction => 'Continuar →';

  @override
  String get addBikeTakeTour => 'Agregar moto y ver el tour';

  @override
  String get backArrow => '← Atrás';

  @override
  String get skipNow => 'Omitir por ahora';

  @override
  String get fullName => 'Nombre completo *';

  @override
  String get eGRahimHossain => 'p. ej. Rahim Hossain';

  @override
  String get nameRequired => 'Escribe tu nombre';

  @override
  String get username => 'Usuario *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Letras, números, guion bajo · 3–20 caract.';

  @override
  String get n320CharactersLetters =>
      '3-20 caracteres: letras, números, guion bajo';

  @override
  String get brand => 'Marca *';

  @override
  String get model => 'Modelo *';

  @override
  String get year => 'Año';

  @override
  String get engineCc => 'Cilindrada (cc)';

  @override
  String get exitDemo => 'Salir de la demo';

  @override
  String get yourInfo => 'Tus datos';

  @override
  String get yourBike => 'Tu moto';

  @override
  String get featureTour => 'Tour de funciones';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get back => 'Atrás';

  @override
  String get joinThrottleiq => 'Únete a ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Registra cada viaje, recuerda cada kilómetro';

  @override
  String get n6Characters => '6 caracteres o más';

  @override
  String get min6Characters => 'Mínimo 6 caracteres';

  @override
  String get confirmPassword => 'Confirmar contraseña';

  @override
  String get passwordsDoNotMatch => 'Las contraseñas no coinciden';

  @override
  String get signUpWithGoogle => 'Registrarse con Google';

  @override
  String get alreadyHaveAccount => '¿Ya tienes cuenta? ';

  @override
  String get rideSmarterTrackDeeper => 'Rueda mejor. Conoce cada detalle.';

  @override
  String get skipTour => 'Omitir tour';

  @override
  String get addBike => 'Agregar moto';

  @override
  String get active => 'ACTIVA';

  @override
  String get distance => 'DISTANCIA';

  @override
  String get directions => 'Cómo llegar';

  @override
  String get backTour => 'Volver al tour';

  @override
  String get next => 'Siguiente →';

  @override
  String get closeGuide => 'Cerrar guía';

  @override
  String get throttleiqLiveRide => 'Viaje en vivo en ThrottleIQ';

  @override
  String get liveSharingStopped => 'Dejaste de compartir en vivo';

  @override
  String get discardThisRide => '¿Descartar este viaje?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return 'Se eliminarán $distance en $duration. Este viaje no se guardará en tu historial y no se podrá recuperar.';
  }

  @override
  String get keepRecording => 'Seguir grabando';

  @override
  String get discard => 'Descartar';

  @override
  String get liveSharing => 'Compartiendo en vivo';

  @override
  String get turnShareLiveLocation =>
      'Activar y compartir ubicación en tiempo real';

  @override
  String get distanceLabel => 'Distancia';

  @override
  String get avgSpeed => 'Vel. promedio';

  @override
  String get confidence => 'Confianza';

  @override
  String get resume => 'Reanudar';

  @override
  String get pause => 'Pausar';

  @override
  String get endRide => 'Terminar';

  @override
  String get discardRide => 'Descartar viaje';

  @override
  String get rideKeptFromLast => 'Viaje guardado de la última vez';

  @override
  String get resumeCarryDiscardIt =>
      'Reanúdalo para seguir o descártalo para empezar de cero.';

  @override
  String get crashDetected => 'ACCIDENTE DETECTADO';

  @override
  String get okEmergencyContactsWill =>
      '¿Estás bien? Si no respondes antes de que acabe el tiempo, el viaje se guarda como posible accidente. ThrottleIQ no contacta a nadie por ti.';

  @override
  String get seconds => 'segundos';

  @override
  String get imOk => 'ESTOY BIEN';

  @override
  String get brakeCaps => 'FRENO';

  @override
  String get accelCaps => 'ACEL.';

  @override
  String get turnOnLocation => 'Activar ubicación';

  @override
  String get openAppSettings => 'Abrir ajustes de la app';

  @override
  String get reportProblem => 'Informar de un problema';

  @override
  String get noBikeYet => 'Aún no hay moto';

  @override
  String get addBikeRideThrottleiq =>
      'Agrega la moto que usas y ThrottleIQ podrá empezar a llevar su registro.';

  @override
  String get addABike => 'Agregar una moto';

  @override
  String get backgroundLocation => 'Ubicación en segundo plano';

  @override
  String get backgroundLocationRationale =>
      'Con \"Detectar viajes automáticamente\" activado, ThrottleIQ recopila tu ubicación para detectar y grabar tus viajes, incluso cuando la app está cerrada o no se está usando. Primero detecta movimiento y solo enciende el GPS cuando ya te mueves en un vehículo. La siguiente pantalla pide el acceso a la ubicación \"Permitir todo el tiempo\". Puedes desactivarlo cuando quieras en Ajustes.';

  @override
  String get notNow => 'Ahora no';

  @override
  String get continueLabel => 'Continuar';

  @override
  String get turnOnCaps => 'ACTIVAR';

  @override
  String get settingsCaps => 'AJUSTES';

  @override
  String get close => 'Cerrar';

  @override
  String get fetchingRoute => 'Cargando ruta…';

  @override
  String get routeNotAvailable => 'Ruta no disponible';

  @override
  String get zoomIn => 'Acercar';

  @override
  String get zoomOut => 'Alejar';

  @override
  String get recenterRoute => 'Centrar ruta';

  @override
  String get fullscreenMap => 'Mapa a pantalla completa';

  @override
  String get rideRecorded => 'Viaje grabado';

  @override
  String get unknownDate => 'Fecha desconocida';

  @override
  String get savedCaps => 'GUARDADO';

  @override
  String get discardedCaps => 'DESCARTADO';

  @override
  String get briefTripNotClassified => 'Trayecto breve, no cuenta como viaje';

  @override
  String get activeHours => 'Horario activo';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Solo detecta viajes entre las $startMinutes y las $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Detecta viajes durante todo el día.';

  @override
  String get fromLabel => 'Desde';

  @override
  String get untilLabel => 'Hasta';

  @override
  String get startTimeMustBe =>
      'La hora de inicio debe ser anterior a la de fin.';

  @override
  String get endRideQuestion => '¿Terminar viaje?';

  @override
  String get rideWillBeSaved => 'Tu viaje se guardará.';

  @override
  String get shareRideAfterSaving => 'Compartir el viaje al guardar';

  @override
  String get keepRiding => 'Seguir rodando';

  @override
  String endRideCutIdle(String time) {
    return 'Terminar a las $time, cuando la moto se detuvo';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'No incluye los últimos $minutes min fuera de la moto.';
  }

  @override
  String get endRidePressHold => 'Terminar viaje. Mantén presionado.';

  @override
  String get keepHolding => 'Sigue presionando…';

  @override
  String get holdEndRide => 'Mantén para terminar';

  @override
  String get startRidePressHold => 'Iniciar viaje. Mantén presionado.';

  @override
  String get goCaps => '¡YA!';

  @override
  String get holdCaps => 'MANTÉN';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ está grabando tu viaje en segundo plano';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ detectó un viaje y lo está grabando';

  @override
  String get rideRecordingActive => 'Grabando viaje';

  @override
  String get rideDetected => 'Viaje detectado';

  @override
  String get recordingLocationOff =>
      'La ubicación está desactivada. Actívala para iniciar un viaje.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ necesita el permiso de ubicación para registrar tu viaje. Concédelo en Ajustes.';

  @override
  String get addBikeBeforeRecording =>
      'Agrega una moto antes de grabar un viaje.';

  @override
  String get recordingStartFailed =>
      'No se pudo iniciar el viaje. Inténtalo de nuevo.';

  @override
  String get aRider => 'Un motociclista';

  @override
  String get followUnnamedRider => 'este motociclista';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Posiciones en tiempo real no disponibles: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'El permiso de ubicación está desactivado: el grupo no puede verte. Tú sí puedes verlos.';

  @override
  String locationUnavailable(Object e) {
    return 'Ubicación no disponible: $e';
  }

  @override
  String get leaveGroupRide => '¿Dejar la salida en grupo?';

  @override
  String get othersStopSeeingPosition =>
      'Los demás dejan de ver tu posición. Tu propio viaje se sigue grabando; termínalo desde la pantalla del viaje.';

  @override
  String get stay => 'Quedarme';

  @override
  String get leave => 'Salir';

  @override
  String couldntLeave(Object e) {
    return 'No se pudo salir: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'El acceso al micrófono está desactivado. Aún puedes oír al grupo.';

  @override
  String couldntStartRecording(Object e) {
    return 'No se pudo empezar a grabar: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'No se pudo enviar la nota de voz: $e';
  }

  @override
  String get groupRide => 'Salida en grupo';

  @override
  String get thisGroupRideNo => 'Esta salida en grupo ya no existe.';

  @override
  String get recordingReleaseSend => 'Grabando, suelta para enviar';

  @override
  String playing(Object note) {
    return 'Reproduciendo $note…';
  }

  @override
  String get holdTalk => 'Mantén para hablar';

  @override
  String get unmuteVoiceNotes => 'Activar notas de voz';

  @override
  String get muteVoiceNotes => 'Silenciar notas de voz';

  @override
  String get nobodyThisRideYet => 'Aún no hay nadie en esta salida.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Rodando: $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Invitados: $pendingCount pendientes';
  }

  @override
  String get hasntJoinedYet => 'Aún no se ha unido';

  @override
  String get groupRideNoPosition => 'aún sin posición';

  @override
  String get groupRidePositionAgeUnknown => 'posición sin hora';

  @override
  String groupRideLastSeen(String ago) {
    return 'visto $ago';
  }

  @override
  String get groupRideShowEveryone => 'Ver a todos en el mapa';

  @override
  String you(Object userName) {
    return '$userName (tú)';
  }

  @override
  String get waitingFirstPosition => 'Esperando la primera posición…';

  @override
  String get deleteSharedRide => '¿Eliminar viaje compartido?';

  @override
  String get thisRemovesItFrom =>
      'Se quita del feed para todos. Tu historial de viajes en el teléfono no cambia.';

  @override
  String get sharedRideDeleteFailed =>
      'No se pudo eliminar el viaje compartido. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get sharedPostNotRemoved =>
      'Viaje eliminado, pero no se pudo quitar su publicación. Elimínala desde Mis viajes compartidos cuando tengas conexión.';

  @override
  String get delete => 'Eliminar';

  @override
  String get mySharedRides => 'Mis viajes compartidos';

  @override
  String get haventSharedAnyRides => 'Aún no has compartido ningún viaje';

  @override
  String get pinToProfile => 'Fijar en el perfil';

  @override
  String get unpinFromProfile => 'Quitar del perfil';

  @override
  String get pinnedRidesHeading => 'Fijados';

  @override
  String get longestRideStat => 'viaje más largo';

  @override
  String get dayStreakStat => 'días de racha';

  @override
  String pinLimitReached(int count) {
    return 'Puedes fijar hasta $count viajes';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'No se pudieron actualizar los viajes fijados: $error';
  }

  @override
  String get sharedRidesHeading => 'Viajes compartidos';

  @override
  String get noSharedRidesYet => 'Aún no hay viajes compartidos';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get noNotificationsYet => 'Aún no hay notificaciones';

  @override
  String couldntJoinRide(Object e) {
    return 'No se pudo entrar a la salida: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · toca para unirte';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · toca para ver';
  }

  @override
  String get anyoneThrottleiq => 'Cualquiera en ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Incluye a quienes te sigan más adelante. Para seguirte no hace falta tu aprobación.';

  @override
  String get routeEndsHiddenNote =>
      'El mapa oculta la zona donde empieza y termina tu viaje, pero la zona oculta es aproximada, no un límite exacto.';

  @override
  String get ridersFollowEachOther =>
      'Motociclistas a los que sigues y te siguen';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Puedes agregar hasta $maxRidePhotos fotos. Quita una para agregar otra.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Solo $maxRidePhotos fotos por viaje. Se conservaron las primeras $remaining.';
  }

  @override
  String get rideShared => 'Viaje compartido';

  @override
  String get savedWellPostIt =>
      'Guardado. Lo publicaremos cuando vuelvas a tener conexión';

  @override
  String failedShareRide(Object e) {
    return 'No se pudo compartir el viaje: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Agrega hasta $maxRidePhotos fotos del viaje o de la moto';
  }

  @override
  String get shareRide => 'Compartir viaje';

  @override
  String get saySomethingAboutThis => 'Cuenta algo de este viaje';

  @override
  String get sharePreviewLabel => 'Así se verá';

  @override
  String get photosOptional => 'Fotos (opcional)';

  @override
  String get whoCanSeeThis => 'Quién puede verlo';

  @override
  String get saveAsRoute => 'Guardar como ruta';

  @override
  String get routeSavedMyRoutes => '¡Ruta guardada en Mis rutas!';

  @override
  String failedPostComment(Object e) {
    return 'No se pudo publicar el comentario: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'No se pudo votar: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'No se pudo guardar la ruta: $e';
  }

  @override
  String get rideDetails => 'Detalles del viaje';

  @override
  String get rideNotFoundRemoved => 'Viaje no encontrado o eliminado';

  @override
  String get reportRide => 'Denunciar viaje';

  @override
  String get noGpsTrackAvailable => 'No hay track GPS para este viaje';

  @override
  String get speedPerformanceDetails => 'Velocidad y rendimiento';

  @override
  String get maxSpeed => 'Vel. máxima';

  @override
  String get duration => 'Duración';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount puntos de track',
      one: '1 punto de track',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Salida: ';

  @override
  String get finishColon => 'Llegada: ';

  @override
  String get ridePhotos => 'Fotos del viaje';

  @override
  String get upvote => 'Voto positivo';

  @override
  String get downvote => 'Voto negativo';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments comentarios',
      one: '1 comentario',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Aún no hay comentarios. ¡Deja el primero!';

  @override
  String get addComment => 'Agrega un comentario...';

  @override
  String get send => 'Enviar';

  @override
  String get searchRidersForums => 'Buscar motociclistas y foros';

  @override
  String get messages => 'Mensajes';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Foros';

  @override
  String get peopleTabLabel => 'Personas';

  @override
  String get ridingNowSectionTitle => 'RODANDO AHORA';

  @override
  String get searchRidersHint => 'Buscar por nombre o @usuario';

  @override
  String get notFollowingAnyoneYet =>
      'Aún no sigues a nadie. Busca arriba para encontrar motociclistas.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'No hay resultados para \"$query\".\nPrueba con un nombre, un @usuario, un correo o el nombre de un foro.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'No se pudo buscar motociclistas: $error';
  }

  @override
  String get noRidersMatchThat => 'Ningún motociclista coincide.';

  @override
  String couldntSearchForums(Object error) {
    return 'No se pudo buscar foros: $error';
  }

  @override
  String get noForumsMatchThat => 'Ningún foro coincide.';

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
      other: '$postCount publicaciones',
      one: '1 publicación',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Aún no hay nada de la gente que sigues';

  @override
  String get noRidesYet => 'Aún no hay viajes';

  @override
  String get searchRidersAboveFollow =>
      'Busca motociclistas arriba y síguelos para llenar esto.';

  @override
  String get shareRideFromIts =>
      'Comparte un viaje desde su resumen para empezar.';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get youreAllCaughtUp => 'Ya viste todo';

  @override
  String get details => 'Detalles';

  @override
  String get noCommentsYet => 'Aún no hay comentarios';

  @override
  String get following => 'Siguiendo';

  @override
  String get follow => 'Seguir';

  @override
  String get rideWithFriends => 'Rodar con amigos';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends seleccionados';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Elige de $minGroupRideFriends a $maxGroupRideFriends motociclistas. Tu viaje empieza a grabarse enseguida; ellos se unen desde sus notificaciones.';
  }

  @override
  String get usernameEmail => 'Nombre, @usuario o correo';

  @override
  String get startGroupRide => 'Iniciar salida en grupo';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Iniciar salida en grupo con $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Buscar por nombre, @usuario o correo';

  @override
  String get noRidersFound => 'No se encontraron motociclistas';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Salida en grupo de $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'No se pudo iniciar la salida en grupo: $e';
  }

  @override
  String get signCreateForum => 'Inicia sesión para crear un foro.';

  @override
  String couldNotCreateForum(Object e) {
    return 'No se pudo crear el foro: $e';
  }

  @override
  String get createForum => 'Crear un foro';

  @override
  String get eGSundayBreakfast => 'p. ej. Salidas de domingo a desayunar';

  @override
  String get descriptionOptional => 'Descripción (opcional)';

  @override
  String get whatsThisForumAbout => '¿De qué trata este foro?';

  @override
  String get youllBeAbleModerate =>
      'Podrás moderar las publicaciones y agregar a otros motociclistas como moderadores.';

  @override
  String get create => 'Crear';

  @override
  String failedPostReply(Object e) {
    return 'No se pudo publicar la respuesta: $e';
  }

  @override
  String get post => 'Publicar';

  @override
  String get postNotFound => 'Publicación no encontrada';

  @override
  String get noRepliesYetBe =>
      'Aún no hay respuestas. Echa una mano y responde primero.';

  @override
  String get writeReply => 'Escribe una respuesta...';

  @override
  String get forum => 'Foro';

  @override
  String get unfollow => 'Dejar de seguir';

  @override
  String get manageMaintainers => 'Gestionar moderadores';

  @override
  String get newPost => 'Nueva publicación';

  @override
  String get noPostsYet => 'Aún no hay publicaciones';

  @override
  String get beFirstAskQuestion => 'Haz la primera pregunta o comparte algo.';

  @override
  String get title => 'Título';

  @override
  String get titleRequired => 'Escribe un título';

  @override
  String get whatsGoing => '¿Qué cuentas?';

  @override
  String get saySomethingBeforePosting => 'Escribe algo antes de publicar';

  @override
  String get couldntRecordVoteCheck =>
      'No se pudo registrar tu voto. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get deletePostQuestion => '¿Eliminar publicación?';

  @override
  String get thisRemovesPostIts =>
      'Esto elimina la publicación y sus respuestas del foro. No se puede deshacer.';

  @override
  String couldNotDelete(Object e) {
    return 'No se pudo eliminar: $e';
  }

  @override
  String get deletePost => 'Eliminar publicación';

  @override
  String get reportPost => 'Denunciar publicación';

  @override
  String fromUser(Object displayName) {
    return 'de $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'No se pudieron actualizar los moderadores: $e';
  }

  @override
  String get maintainers => 'Moderadores';

  @override
  String get maintainersCanDeletePosts =>
      'Los moderadores pueden eliminar publicaciones y respuestas en este foro.';

  @override
  String get noMaintainersYet => 'Aún no hay moderadores.';

  @override
  String get remove => 'Quitar';

  @override
  String get addByRiderUid => 'Agregar por UID del motociclista';

  @override
  String couldNotOpenForum(Object e) {
    return 'No se pudo abrir el foro: $e';
  }

  @override
  String get yourBikes => 'Tus motos';

  @override
  String get addBikeGarageSee =>
      'Agrega una moto a tu garaje para ver su foro aquí.';

  @override
  String get riderForums => 'Foros de motociclistas';

  @override
  String get noRiderMadeForums =>
      'Aún no hay foros creados por motociclistas. Crea el primero.';

  @override
  String get findForum => 'Buscar un foro';

  @override
  String get searchBrandEG => 'Busca una marca, p. ej. Yamaha';

  @override
  String get searchForums => 'Buscar foros';

  @override
  String get brands => 'Marcas';

  @override
  String get topics => 'Temas';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount publicaciones',
      one: '1 publicación',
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
  String get notificationSettings => 'Ajustes de notificaciones';

  @override
  String get newMessage => 'Nuevo mensaje';

  @override
  String get newMessageTitle => 'Nuevo mensaje';

  @override
  String get noMessagesYet => 'Aún no hay mensajes';

  @override
  String get startConversation => 'Iniciar una conversación';

  @override
  String get loading => 'Cargando...';

  @override
  String get sayHi => '¡Saluda!';

  @override
  String get searchRiderByUsername => 'Buscar por nombre, @usuario o correo...';

  @override
  String noRidersFoundFor(Object text) {
    return 'No se encontraron motociclistas para \"$text\"';
  }

  @override
  String get retry => 'Reintentar';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider => 'No puedes escribirle a este motociclista';

  @override
  String get deletedRider => 'Cuenta eliminada';

  @override
  String get chatPeerDeleted => 'Este motociclista eliminó su cuenta';

  @override
  String get messageDeleted => 'Mensaje eliminado';

  @override
  String get messageHint => 'Mensaje...';

  @override
  String get spamMisleading => 'Spam o contenido engañoso';

  @override
  String get harassmentBullying => 'Acoso o intimidación';

  @override
  String get hateSpeech => 'Discurso de odio';

  @override
  String get inappropriateContent => 'Contenido inapropiado';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Denuncia enviada. La revisaremos pronto.';

  @override
  String failedSubmitReport(Object e) {
    return 'No se pudo enviar la denuncia: $e';
  }

  @override
  String get report => 'Denunciar';

  @override
  String get whyReportingThis => '¿Por qué denuncias esto?';

  @override
  String get reportReviewPromise =>
      'Una persona lee cada denuncia en un plazo de 24 horas. Tu nombre no se muestra al motociclista que denuncias.';

  @override
  String get communityRules => 'Normas de la comunidad';

  @override
  String get additionalDetailsOptional => 'Más detalles (opcional)';

  @override
  String get submitReport => 'Enviar denuncia';

  @override
  String get audiencePublic => 'Público';

  @override
  String get audienceFollowers => 'Seguidores';

  @override
  String get audienceMutual => 'Mutuos';

  @override
  String get selfHarm => 'Autolesiones';

  @override
  String get otherReason => 'Otro';

  @override
  String followMyRideLive(String url) {
    return 'Sigue mi viaje en vivo: $url';
  }

  @override
  String get logServiceTitle => 'Registrar servicio';

  @override
  String get serviceType => 'Tipo de servicio';

  @override
  String get whatDidService => '¿Qué le hiciste? *';

  @override
  String get eGRadiatorFlush => 'p. ej. Limpieza del radiador';

  @override
  String get nameService => 'Ponle nombre al servicio';

  @override
  String get odometerKm => 'Odómetro (km) *';

  @override
  String get requiredField => 'Obligatorio';

  @override
  String get invalidNumber => 'Número no válido';

  @override
  String get odometerSyncFailed =>
      'No se pudo sincronizar el odómetro. Inténtalo de nuevo.';

  @override
  String get visitSaveFailed =>
      'No se pudo guardar la visita. Inténtalo de nuevo.';

  @override
  String get costOptional => 'Importe (opcional)';

  @override
  String get notesOptional => 'Notas (opcional)';

  @override
  String configuredSpec(Object specNote) {
    return 'Especificación guardada: $specNote';
  }

  @override
  String get eGOctane95 =>
      'p. ej. Gasolina 95, carga de 12 L, la gasolinera del barrio...';

  @override
  String get eGUsedMotul => 'p. ej. Usé Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Insertar especificación: $specNote';
  }

  @override
  String get saveServiceLog => 'Guardar servicio';

  @override
  String get yourMotorcycle => 'Tu moto';

  @override
  String get setupMaintenance => 'Configurar mantenimiento';

  @override
  String get editTrackedChecks => 'Editar revisiones activas';

  @override
  String get skip => 'Omitir';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '¿Qué quieres controlar en $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Elige los componentes que quieres que ThrottleIQ vigile. Calcularemos el desgaste según tu odómetro y te avisaremos antes de que toque cada servicio.';

  @override
  String get recommended => 'Recomendado';

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get clear => 'Limpiar';

  @override
  String trackChecks(Object enabledCount) {
    return 'Controlar $enabledCount revisiones';
  }

  @override
  String get savePreferences => 'Guardar preferencias';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory de $categoryItemsCount activas';
  }

  @override
  String get noActiveBike => 'No hay moto activa';

  @override
  String get addMotorcycleGarageTrack =>
      'Agrega una moto a tu garaje para llevar su mantenimiento.';

  @override
  String get syncOdo => 'Sinc. odómetro';

  @override
  String get customize => 'Personalizar';

  @override
  String get log => 'Registrar';

  @override
  String get resetServiceLog => 'Reiniciar servicios';

  @override
  String get trackedChecks => 'Revisiones activas';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount en control';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Todas ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Atención ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Aún no controlas ninguna revisión. Toca \"Personalizar\" arriba para elegirlas.';

  @override
  String get noChecksMatchingThis =>
      'Ninguna revisión coincide con este filtro.';

  @override
  String get serviceHistory => 'Historial de servicio';

  @override
  String total(Object totalCost) {
    return 'Total: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Aún no hay servicios registrados.';

  @override
  String get whenServiceBikeLog =>
      'Cuando le hagas servicio a tu moto, regístralo aquí para reiniciar los intervalos.';

  @override
  String get switchBike => 'Cambiar de moto';

  @override
  String get switchAction => 'Cambiar';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Se recomienda atender el mantenimiento de inmediato';

  @override
  String get upcomingScheduledMaintenance => 'Próximo mantenimiento programado';

  @override
  String get allSystemsNominal => 'Todo en orden';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Los $total componentes en control están en buen estado';
  }

  @override
  String get dueSoonTitle => 'Toca pronto';

  @override
  String get whatWouldLikeMaintain => '¿Qué quieres mantener al día?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'No todos quieren controlarlo todo. Elige lo que te importa de $displayName, o toca para editar intervalos y agregar especificaciones (marca de aceite, fechas y medidas de neumáticos):';
  }

  @override
  String get essentials4 => 'Básicos (4)';

  @override
  String get all8Items => 'Los 8 elementos';

  @override
  String get savingPreferences => 'Guardando preferencias...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Empezar a controlar ($enabledCount elementos)';
  }

  @override
  String get seeAll20Checks => 'Ver más de 20 revisiones y ajustes avanzados';

  @override
  String get dueSoon => 'Toca pronto';

  @override
  String intervalEvery(Object imperial) {
    return 'Cada $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Última vez: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded =>
      'No hay servicios anteriores registrados';

  @override
  String get edit => 'Editar';

  @override
  String get deleteLog => 'Eliminar registro';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return '¿Seguro que quieres eliminar este registro de $displayLabel?';
  }

  @override
  String get trackDashboard => 'Mostrar en el panel';

  @override
  String get calculateWearMonitorInterval =>
      'Calcular el desgaste y vigilar el intervalo';

  @override
  String get serviceInterval => 'Intervalo de servicio';

  @override
  String intervalDistanceKm(String unit) {
    return 'Distancia del intervalo ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Escribe un número positivo';

  @override
  String get specificationsExtraInfo => 'Especificaciones y más datos';

  @override
  String get optionalText => 'Texto opcional';

  @override
  String get specsOilGradeTyre =>
      'Especificaciones (grado de aceite, medidas y fechas de neumáticos...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Visible en tu tarjeta de mantenimiento para consultarlo rápido.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return '¡Odómetro sincronizado a $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Sincronizar odómetro';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Pon ThrottleIQ al día con $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      '¿Rodaste sin grabar con el teléfono? Toma una foto del tablero de tu moto o escribe abajo la lectura actual.';

  @override
  String get scanningInstrumentCluster => 'Leyendo el tablero...';

  @override
  String get takePhoto => 'Tomar foto';

  @override
  String get fromPhotos => 'Desde Fotos';

  @override
  String get currentAppOdometer => 'Odómetro actual en la app:';

  @override
  String get physicalInstrumentClusterReading => 'Lectura real del tablero *';

  @override
  String get enterValidPositiveNumber => 'Escribe un número positivo válido';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit agregados (incluye lo rodado sin grabar)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit menos (ajuste del punto de partida)';
  }

  @override
  String get confirmSyncOdometer => 'Confirmar y sincronizar';

  @override
  String get resetSelectedItems => '¿Reiniciar lo seleccionado?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'Esto registra \"$label\" como hecho hoy con el odómetro actual de la moto y reinicia su próxima fecha. El historial anterior se conserva.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'Esto registra $selectedCount elementos como hechos hoy con el odómetro actual de la moto y reinicia sus próximas fechas. El historial anterior se conserva.';
  }

  @override
  String get reset => 'Reiniciar';

  @override
  String get n1ItemResetServiced => '1 elemento marcado como hecho hoy.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count elementos marcados como hechos hoy.';
  }

  @override
  String get resetServiceLogTitle => 'Reiniciar servicios';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Marca lo que le acabas de hacer a $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Los elementos seleccionados se registran como hechos hoy con el odómetro actual y se reinicia su próxima fecha. No se elimina nada.';

  @override
  String get noTrackedChecksYet =>
      'Aún no hay revisiones activas. Primero configura algunas en \"Personalizar\".';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount de $remindersCount seleccionados';
  }

  @override
  String get selectItemsReset => 'Elige qué reiniciar';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Última vez hace $kmSinceService $unit';
  }

  @override
  String get cropBikePhoto => 'Recortar foto de la moto';

  @override
  String get bikeAdded => 'Moto agregada.';

  @override
  String get setServiceIntervals => 'Definir intervalos de servicio';

  @override
  String get editBike => 'Editar moto';

  @override
  String get addPhoto => 'Agregar foto';

  @override
  String get crop => 'Recortar';

  @override
  String get replace => 'Reemplazar';

  @override
  String odometerReadingKm(String unit) {
    return 'Lectura del odómetro ($unit)';
  }

  @override
  String get bikeColor => 'Color de la moto';

  @override
  String get saveChanges => 'Guardar cambios';

  @override
  String get bikeNotFound => 'Moto no encontrada';

  @override
  String archived(Object displayName) {
    return '$displayName (archivada)';
  }

  @override
  String get discussThisBike => 'Hablar de esta moto';

  @override
  String get unarchiveBike => 'Desarchivar moto';

  @override
  String get archiveDeleteBike => 'Archivar o eliminar moto';

  @override
  String get totalDistance => 'Distancia total';

  @override
  String get totalRides => 'Viajes totales';

  @override
  String get odometer => 'Odómetro';

  @override
  String get engine => 'Motor';

  @override
  String get rideHistory => 'Historial de viajes';

  @override
  String get importGpxAction => 'Importar GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Viaje importado: $distance. Ahora suma a la distancia de esta moto.';
  }

  @override
  String get gpxImportTooLarge =>
      'Este archivo es demasiado grande para importarlo (máximo 10 MB o 100 000 puntos).';

  @override
  String get gpxImportNotGpx => 'Este archivo no es GPX.';

  @override
  String get gpxImportNoTrack =>
      'Este archivo GPX no tiene un track con horas para importar.';

  @override
  String get gpxImportOverlapsRide =>
      'Ya tienes un viaje a esta hora, así que este no se importó.';

  @override
  String get noRidesYetThis => 'Aún no hay viajes con esta moto';

  @override
  String removeBikeQuestion(Object displayName) {
    return '¿Quitar $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'Al archivarla, esta moto deja de aparecer en tu garaje y en los selectores de moto. A los 90 días, la moto y todos sus viajes y registros se eliminan para siempre. Hasta entonces puedes desarchivarla.';

  @override
  String get deleteBikeAllIts => 'Eliminar la moto y todos sus viajes';

  @override
  String get archiveBikeKeepRides => 'Archivar la moto (conservar viajes)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'No se pudo archivar esta moto: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'No se pudo eliminar esta moto: $e';
  }

  @override
  String get bikeBackGarage => 'La moto está de vuelta en tu garaje';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'No se pudo desarchivar esta moto: $e';
  }

  @override
  String get deleteBikeQuestion => '¿Eliminar la moto y todos sus viajes?';

  @override
  String get usingDefaultServiceIntervals =>
      'Con los intervalos de servicio predeterminados';

  @override
  String get serviceMaintenance => 'Servicio y mantenimiento';

  @override
  String nextSummary(Object summary) {
    return 'Siguiente: $summary';
  }

  @override
  String get intervals => 'Intervalos';

  @override
  String get viewAll => 'Ver todo';

  @override
  String get yourBikesTitle => 'Tus motos';

  @override
  String get viewProfile => 'Ver perfil';

  @override
  String get myPlaces => 'Mis lugares';

  @override
  String get noBikesYet => 'Aún no hay motos';

  @override
  String get addFirstBikeGet => 'Agrega tu primera moto para empezar';

  @override
  String get setActive => 'Activar';

  @override
  String get totalLower => 'total';

  @override
  String get ridesLower => 'viajes';

  @override
  String get lastRide => 'último viaje';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Motos archivadas ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount viajes · $totalDistanceM';
  }

  @override
  String get unarchive => 'Desarchivar';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Motos hibernadas ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Recordatorios en pausa';

  @override
  String get hibernatedRemindersPausedLong =>
      'Hibernando: los recordatorios de mantenimiento están en pausa. Despierta la moto para ver qué toca; las revisiones por tiempo siguen donde se pausaron.';

  @override
  String get wakeBike => 'Despertar';

  @override
  String get hibernateBike => 'Hibernar';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (hibernando)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '¿Hibernar $bikeName?';
  }

  @override
  String get hibernateBikeBody =>
      'Para una moto que va a estar parada un tiempo, por ejemplo durante una restauración. No se elimina nada: los viajes, historias, registros y fotos se quedan. Sale de la lista del garaje y de los selectores de moto, y todos sus recordatorios de mantenimiento se pausan. Despiértala cuando quieras desde \"Motos hibernadas\", al final del garaje; las revisiones por tiempo siguen donde se pausaron.';

  @override
  String get bikeHibernatedSnack => 'Moto hibernada. Recordatorios en pausa.';

  @override
  String get myFollowers => 'Mis seguidores';

  @override
  String get onlyMe => 'Solo yo';

  @override
  String get blockedUsers => 'Usuarios bloqueados';

  @override
  String get noBlockedUsers => 'No hay usuarios bloqueados';

  @override
  String get errorLoadingUser => 'Error al cargar el usuario';

  @override
  String get unknownUser => 'Usuario desconocido';

  @override
  String get unblock => 'Desbloquear';

  @override
  String couldNotSaveProfile(Object e) {
    return 'No se pudo guardar el perfil: $e';
  }

  @override
  String get editProfile => 'Editar perfil';

  @override
  String get displayName => 'Nombre visible';

  @override
  String get nickname => 'Apodo';

  @override
  String get shownCardsFeed => 'Se muestra en tarjetas y feed';

  @override
  String get usernameField => 'Usuario';

  @override
  String get n320LettersNumbers => '3-20 letras, números o guion bajo';

  @override
  String get bio => 'Biografía';

  @override
  String get whoCanSeeProfile => 'Quién puede ver mi perfil';

  @override
  String get everyone => 'Todos';

  @override
  String get mutuals => 'Mutuos';

  @override
  String get whoCanSeeBikes => 'Quién puede ver mis motos';

  @override
  String get garageProfileSeparateFrom =>
      'Tu garaje en tu perfil. Es aparte de quién puede ver el perfil en sí.';

  @override
  String get tellRidersAboutYourself => 'Cuéntales de ti a otros motociclistas';

  @override
  String get goodBioGetsMore => 'Una buena biografía te trae más seguidores.';

  @override
  String get eGFzS =>
      'p. ej. \"Ruedo en una FZ-S por Valencia. Escapadas de fin de semana. Café y curvas.\"';

  @override
  String get saveBio => 'Guardar biografía';

  @override
  String get privacySafety => 'Privacidad y seguridad';

  @override
  String get manageAccountsHaveBlocked =>
      'Gestiona las cuentas que has bloqueado';

  @override
  String get seeDemoFeatureTour => 'Ver demo y tour de funciones';

  @override
  String get replayInteractiveFeatureGuides =>
      'Repite las guías interactivas y el recorrido de seguridad';

  @override
  String get sendBugReport => 'Informar de un error';

  @override
  String get somethingBrokenLetTeam => '¿Algo no funciona? Avisa al equipo';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountQuestion => '¿Eliminar cuenta?';

  @override
  String get thisActionIrreversibleAll =>
      'Esto no se puede deshacer. Tu acceso y todo lo guardado en este teléfono se eliminan ahora. Tus datos en la nube (perfil, viajes y tracks GPS, motos, contactos de emergencia, publicaciones y mensajes) se eliminan a mano en un plazo de 30 días desde tu solicitud. Para solicitarlo, escribe a hello@blankframe.tech desde el correo con el que te registraste.';

  @override
  String get deletePermanently => 'Eliminar para siempre';

  @override
  String get deletingAccount => 'Eliminando cuenta...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Error al eliminar la cuenta: $e';
  }

  @override
  String get syncIssues => 'Problemas de sincronización';

  @override
  String get n1UpdateCouldntBe => 'No se pudo enviar 1 actualización';

  @override
  String updatesCouldntBeSent(Object count) {
    return 'No se pudieron enviar $count actualizaciones';
  }

  @override
  String get rideShare => 'Viaje compartido';

  @override
  String get endingLiveShare => 'Fin de la ubicación compartida';

  @override
  String get maintenanceLog => 'Registro de mantenimiento';

  @override
  String get cloudUpdate => 'Actualización en la nube';

  @override
  String get everythingSynced => 'Todo está sincronizado';

  @override
  String get synced => 'Sincronizado';

  @override
  String get couldntSyncYetWell =>
      'Aún no se pudo sincronizar. Seguiremos intentándolo en segundo plano.';

  @override
  String get discardThisUpdate => '¿Descartar esta actualización?';

  @override
  String get itWontBeSent => 'No se enviará. No se puede deshacer.';

  @override
  String get signViewProfile => 'Inicia sesión para ver tu perfil';

  @override
  String get userBlocked => 'Usuario bloqueado';

  @override
  String get reportUser => 'Denunciar usuario';

  @override
  String get blockUser => 'Bloquear usuario';

  @override
  String couldntBlockRider(String error) {
    return 'No se pudo bloquear a este motociclista: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Enlace con contraseña (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Cada viaje se comparte en /r/@username y el enlace conserva el punto donde terminó tu último viaje (útil si se te cae el teléfono). Solo pueden abrirlo quienes tengan tu contraseña. Desactivado de forma predeterminada. El botón Compartir durante un viaje sigue creando un enlace para ese único viaje.';

  @override
  String get publicLiveLinkPasswordTitle => 'Contraseña del enlace';

  @override
  String get publicLiveLinkPasswordBody =>
      'Quien abra tu enlace debe escribirla. Usa al menos 12 caracteres y compártela solo con personas de confianza. Una contraseña nueva anula la anterior. Los viajes se verán en vivo a partir del próximo.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Usa al menos 12 caracteres.';

  @override
  String get publicLiveLinkChangePassword => 'Cambiar contraseña';

  @override
  String get publicLiveLinkSave => 'Guardar';

  @override
  String get audienceAnyFollower => 'Cualquiera que te siga';

  @override
  String get tapEditFinishSetting =>
      'Toca Editar para terminar de configurar tu perfil';

  @override
  String get riderNotFound => 'Motociclista no encontrado';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Rueda con nosotros desde $createdAt';
  }

  @override
  String get followersLabel => 'seguidores';

  @override
  String get followingLabel => 'siguiendo';

  @override
  String get message => 'Mensaje';

  @override
  String get totalDistanceLower => 'distancia total';

  @override
  String get ridesLogged => 'viajes registrados';

  @override
  String get badges => 'Insignias';

  @override
  String get noBadgesEarnedYet => 'Aún no hay insignias';

  @override
  String get myGarageLower => 'Mi garaje';

  @override
  String get garage => 'Garaje';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Quién puede ver mis motos: cámbialo en Editar';

  @override
  String get thisProfilePrivate => 'Este perfil es privado';

  @override
  String get youreOffline => 'Sin conexión';

  @override
  String get couldntLoadProfile => 'No se pudo cargar el perfil';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reiniciar $count elementos',
      one: 'Reiniciar 1 elemento',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides viajes',
      one: '1 viaje',
    );
    return 'Esto elimina para siempre $_temp0, sus rutas y el registro de mantenimiento de esta moto, en este teléfono y en la nube. Escribe \"$expected\" para confirmar.';
  }

  @override
  String get svcTypeOilChange => 'Cambio de aceite';

  @override
  String get svcTypeAirFilter => 'Filtro de aire';

  @override
  String get svcTypeChain => 'Engrase de cadena';

  @override
  String get svcTypeTire => 'Neumáticos';

  @override
  String get svcTypeRadiatorCoolant => 'Radiador / refrigerante';

  @override
  String get svcTypeFrontDiscPads => 'Pastillas delanteras';

  @override
  String get svcTypeRearDrumPads => 'Zapatas traseras';

  @override
  String get svcTypeBrakeFluid => 'Líquido de frenos';

  @override
  String get svcTypeSparkPlug => 'Bujía';

  @override
  String get svcTypeBattery => 'Batería';

  @override
  String get svcTypeValveClearance => 'Holgura de válvulas';

  @override
  String get svcTypeClutchCable => 'Cable de embrague';

  @override
  String get svcTypeSuspension => 'Suspensión';

  @override
  String get svcTypeOilFilter => 'Filtro de aceite';

  @override
  String get svcTypeChainTension => 'Tensión de cadena';

  @override
  String get svcTypeBrakeRotors => 'Discos de freno';

  @override
  String get svcTypeForkSeals => 'Aceite y retenes de horquilla';

  @override
  String get svcTypeWheelBearings => 'Rodamientos de rueda';

  @override
  String get svcTypeDriveBelt => 'Correa de transmisión';

  @override
  String get svcTypeThrottleCables => 'Acelerador y cables';

  @override
  String get svcTypeFuel => 'Gasolina';

  @override
  String get svcTypeCustom => 'Personalizado';

  @override
  String get svcDescOilChange =>
      'Vaciar el aceite del motor y poner aceite nuevo.';

  @override
  String get svcDescOilFilter =>
      'Cambiar el filtro de aceite para evitar que se acumule suciedad.';

  @override
  String get svcDescAirFilter =>
      'Limpiar o cambiar el filtro para que el motor respire bien.';

  @override
  String get svcDescChain => 'Limpiar la suciedad y engrasar la cadena.';

  @override
  String get svcDescChainTension =>
      'Revisar la holgura de la cadena y alinear el eje trasero.';

  @override
  String get svcDescTire =>
      'Revisar presión, dibujo y grietas por envejecimiento.';

  @override
  String get svcDescRadiatorCoolant =>
      'Vaciar y rellenar el refrigerante del radiador.';

  @override
  String get svcDescFrontDiscPads =>
      'Revisar el grosor del material de las pastillas delanteras.';

  @override
  String get svcDescRearDrumPads =>
      'Revisar las pastillas traseras o las zapatas del tambor.';

  @override
  String get svcDescBrakeFluid => 'Purgar y reponer el líquido de frenos DOT.';

  @override
  String get svcDescSparkPlug =>
      'Revisar la separación del electrodo o cambiar las bujías.';

  @override
  String get svcDescBattery =>
      'Comprobar voltaje, conexiones y nivel de carga.';

  @override
  String get svcDescValveClearance =>
      'Medir y ajustar la holgura de válvulas de admisión y escape.';

  @override
  String get svcDescClutchCable =>
      'Revisar el juego de la palanca y lubricar el cable del embrague.';

  @override
  String get svcDescThrottleCables =>
      'Revisar el juego y el retorno del acelerador y lubricar los cables.';

  @override
  String get svcDescSuspension =>
      'Revisar el amortiguador trasero y los casquillos de las bieletas.';

  @override
  String get svcDescForkSeals =>
      'Revisar si los retenes de la horquilla pierden aceite y cambiar el aceite.';

  @override
  String get svcDescBrakeRotors =>
      'Medir el grosor de los discos y comprobar que no estén deformados.';

  @override
  String get svcDescWheelBearings =>
      'Revisar juego y aspereza en los rodamientos delanteros y traseros.';

  @override
  String get svcDescDriveBelt =>
      'Revisar flexión, estado de los dientes y tensión de la correa.';

  @override
  String get svcDescFuel =>
      'Controlar cargas de gasolina, autonomía y tipo de gasolina.';

  @override
  String get svcDescCustom => 'Revisión definida por ti.';

  @override
  String get maintCatEngine => 'Motor y líquidos';

  @override
  String get maintCatDrivetrain => 'Transmisión y mandos';

  @override
  String get maintCatBraking => 'Frenos';

  @override
  String get maintCatChassisElectrical => 'Chasis y electricidad';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km de atraso';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · toca en $km km';
  }

  @override
  String get noReviewsYet => 'Aún no hay reseñas';

  @override
  String get pickLocationMapFirst => 'Primero elige la ubicación en el mapa.';

  @override
  String get takeAPhoto => 'Tomar una foto';

  @override
  String get chooseFromGallery => 'Elegir de la galería';

  @override
  String get couldNotOpenCamera => 'No se pudo abrir la cámara o la galería.';

  @override
  String get couldntLookThatSpot =>
      'No se pudo identificar ese punto. Descríbelo tú.';

  @override
  String get photoDidntUploadSaving =>
      'La foto no se subió. El lugar se guarda sin ella.';

  @override
  String couldNotAddPlace(Object e) {
    return 'No se pudo agregar el lugar: $e';
  }

  @override
  String get addPhotoOptional => 'Agregar una foto (opcional)';

  @override
  String get shopfrontPictureMakesThis =>
      'Una foto de la fachada ayuda a reconocer el lugar';

  @override
  String get couldntLoadThatPhoto => 'No se pudo cargar esa foto';

  @override
  String get replacePhoto => 'Reemplazar foto';

  @override
  String get removePhoto => 'Quitar foto';

  @override
  String get addPlace => 'Agregar lugar';

  @override
  String get location => 'Ubicación';

  @override
  String get category => 'Categoría';

  @override
  String get nameStar => 'Nombre *';

  @override
  String get eGRahmanMotors => 'p. ej. Rahman Motors';

  @override
  String get addressOptional => 'Dirección (opcional)';

  @override
  String get eGBesideOmuk => 'p. ej. Al lado de la escuela Omuk, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Escríbelo como se lo dirías a un amigo: puntos de referencia, no una dirección formal. \"Al lado de la escuela Omuk\" o \"justo después de la rotonda de Mirpur 10\" ayuda mucho más aquí.';

  @override
  String get lookingUp => 'Buscando…';

  @override
  String get usePinsArea => 'Usar la zona del pin';

  @override
  String get phoneOptional => 'Teléfono (opcional)';

  @override
  String get hoursOptional => 'Horario (opcional)';

  @override
  String get eG9am9pm => 'p. ej. 9:00 - 21:00 o 24/7';

  @override
  String get haventAddedAnyPlaces => 'Aún no has agregado ningún lugar';

  @override
  String verified(Object displayName) {
    return '$displayName · Verificado';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'Ya escribiste una reseña de este lugar.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'No se pudo enviar la reseña: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Las fotos no se subieron ($e). Tu reseña se conserva: toca Enviar reseña para intentarlo de nuevo.';
  }

  @override
  String get place => 'Lugar';

  @override
  String get placeNotFound => 'Lugar no encontrado';

  @override
  String get addReview => 'Agrega tu reseña';

  @override
  String get rateThisPlace => 'Valorar este lugar';

  @override
  String get shareExperience => 'Cuenta tu experiencia...';

  @override
  String get submitReview => 'Enviar reseña';

  @override
  String get reviews => 'Reseñas';

  @override
  String get noReviewsYetBe => 'Aún no hay reseñas. ¡Escribe la primera!';

  @override
  String get officialPoint => 'Punto oficial';

  @override
  String get n00Reviews => '★ 0 (0 reseñas)';

  @override
  String get couldntOpenMapsApp =>
      'No se pudo abrir una app de mapas para indicarte la ruta';

  @override
  String get couldntOpenDialler => 'No se pudo abrir el teléfono para llamar';

  @override
  String get call => 'Llamar';

  @override
  String get youLabel => 'Tú';

  @override
  String get recordThisRideThrottleiq => '¿Grabar este viaje en ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Tu app de mapas te da las indicaciones. ThrottleIQ puede registrar el viaje en segundo plano al mismo tiempo.';

  @override
  String get recordGo => 'Grabar y arrancar';

  @override
  String get justDirections => 'Solo indicaciones';

  @override
  String get dontAskAgain => 'No volver a preguntar';

  @override
  String get noNewPlacesFound => 'No hay lugares nuevos cerca';

  @override
  String couldNotImportNearby(Object e) {
    return 'No se pudieron importar los lugares cercanos: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Importar lugares cercanos de OpenStreetMap';

  @override
  String get allFilter => 'Todos';

  @override
  String get browseRoutes => 'Ver rutas →';

  @override
  String get openSettings => 'Abrir Ajustes';

  @override
  String get placesCommunityNote =>
      'Este mapa lo hacen motociclistas como tú. Cuantos más lugares agreguen cerca de ti, mejor será. ¿Conoces un buen taller? Agrégalo.';

  @override
  String get inviteFriendsNote =>
      'Rodar con amigos es mejor. Invita a la gente con la que sales en moto.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Registro mis salidas en moto con ThrottleIQ. Descárgala y rueda conmigo: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Aún no hay lugares cerca';

  @override
  String get addGarageFuelPump =>
      'Agrega un taller, una gasolinera, una tienda de repuestos o un café motero para ayudar a otros motociclistas.';

  @override
  String get addPlaceLower => 'Agregar lugar';

  @override
  String get placesHubTabPlaces => 'Lugares';

  @override
  String get placesHubTabRoutes => 'Rutas';

  @override
  String get placesHubTabSaved => 'Guardados';

  @override
  String get placesSearchHint => 'Busca gasolineras, talleres, cafés…';

  @override
  String get placesClearSearch => 'Borrar búsqueda';

  @override
  String get placesFiltersTooltip => 'Filtros';

  @override
  String get placesMapView => 'Mapa';

  @override
  String get placesFullMap => 'Mapa a pantalla completa';

  @override
  String get placesExitFullMap => 'Salir de pantalla completa';

  @override
  String get placesListView => 'Lista';

  @override
  String get placesLocateMe => 'Centrar en mí';

  @override
  String get placesRadiusLabel => 'Radio de búsqueda';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Ordenar por';

  @override
  String get placesSortDistance => 'Más cerca';

  @override
  String get placesSortRating => 'Mejor valorados';

  @override
  String get placesVerifiedOnly => 'Solo lugares verificados';

  @override
  String get placesVerifiedOnlyHint =>
      'Comprobados por el equipo de ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'Servicios';

  @override
  String get placesFiltersReset => 'Restablecer';

  @override
  String get placesNoMatches => 'Ningún lugar coincide';

  @override
  String get placesNoMatchesHint =>
      'Prueba con un radio mayor, otra categoría o menos filtros.';

  @override
  String get placesClearFilters => 'Borrar filtros';

  @override
  String placesWidenRadius(String km) {
    return 'Buscar en $km km';
  }

  @override
  String get placesSearchWider => 'Buscar más lejos';

  @override
  String placesSearchingWider(String km) {
    return 'Buscando más lejos: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'No hay nada a menos de $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Por ahora se alcanzó el límite de búsqueda ampliada. Solo se muestran lugares cercanos; inténtalo más tarde.';

  @override
  String get placesWideSearchCoolDown =>
      'Espera unos segundos antes de volver a buscar más lejos.';

  @override
  String get placesWideSearchPaused =>
      'La búsqueda ampliada está desactivada mientras ThrottleIQ siga por encima de su límite diario de servidor.';

  @override
  String get placesWideSearchFailed =>
      'No se pudo buscar más lejos. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get placeTagOpen24h => 'Abierto 24/7';

  @override
  String get placeTagOctane95 => 'Gasolina 95';

  @override
  String get placeTagDigitalPayment => 'Pago digital';

  @override
  String get placeTagEfiDiagnostics => 'Diagnóstico EFI';

  @override
  String get placeTagPunctureRepair => 'Arregla pinchazos';

  @override
  String get placeTagPaddockStand => 'Caballete';

  @override
  String get placeTagGenuineParts => 'Repuestos originales';

  @override
  String get placeTagBikeParking => 'Estacionamiento';

  @override
  String get placeTagRestrooms => 'Baños';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Verificado';

  @override
  String get placeRiderApproved => 'Aprobado por motociclistas';

  @override
  String get placeRiderApprovedHint =>
      'Valorado con 4.5★ o más por al menos 5 motociclistas de ThrottleIQ';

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
  String get placeSave => 'Guardar';

  @override
  String get placeSavedLabel => 'Guardado';

  @override
  String get placeSavedSnack =>
      'Guardado. Encuéntralo en la pestaña Guardados, incluso sin conexión';

  @override
  String get placeUnsavedSnack => 'Quitado de los lugares guardados';

  @override
  String get placeSaveFailed =>
      'No se pudieron actualizar tus lugares guardados';

  @override
  String radarWithin(String km) {
    return 'en $km km a la redonda';
  }

  @override
  String get placesScanOsmTitle => 'Aún no hay nada en el mapa aquí';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ puede traer gasolineras, talleres y tiendas de repuestos de esta zona desde OpenStreetMap, el mapa libre de la comunidad. Solo lo hace cuando tocas el botón y nunca agrega un lugar dos veces.';

  @override
  String get placesScanOsm => 'Buscar en OpenStreetMap';

  @override
  String get placesScanning => 'Buscando…';

  @override
  String get placesOsmDialogTitle => '¿Importar de OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Agrega las gasolineras, talleres y tiendas de repuestos en un radio de $km km que OpenStreetMap conoce y ThrottleIQ todavía no. Los lugares que ya están aquí no se duplican.';
  }

  @override
  String get placesOsmImportAction => 'Importar';

  @override
  String get placesMoreActions => 'Más';

  @override
  String get placesAddedByMe => 'Lugares que agregué';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ no puede ver tu ubicación';

  @override
  String get placesAllowLocation => 'Permitir ubicación';

  @override
  String get placesGpsOffTitle => 'El GPS está desactivado';

  @override
  String get placesOfflineTitle => 'Sin conexión';

  @override
  String get placesOfflineBody =>
      'Los lugares cercanos necesitan conexión. Tus lugares guardados siguen funcionando sin ella.';

  @override
  String get placesOpenSaved => 'Abrir lugares guardados';

  @override
  String get savedPlacesEmptyTitle => 'Aún no hay lugares guardados';

  @override
  String get savedPlacesEmptyBody =>
      'Toca el marcador de cualquier lugar para guardarlo aquí. Los lugares guardados funcionan incluso sin señal.';

  @override
  String get savedPlacesContributedBody =>
      'Mira y gestiona los sitios que agregaste para otros motociclistas.';

  @override
  String get addPlaceFeaturesLabel => 'Servicios (opcional)';

  @override
  String get addPlaceFeaturesHint =>
      '¿Qué le vendrá bien saber al siguiente motociclista?';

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
    return 'No se pudo actualizar la visibilidad: $e';
  }

  @override
  String get deleteRouteQuestion => '¿Eliminar ruta?';

  @override
  String get thisRemovesSavedRoute =>
      'Esto elimina la ruta guardada. El viaje del que salió no se toca.';

  @override
  String get deleteRouteTitle => 'Eliminar ruta';

  @override
  String get routeNotFound => 'Ruta no encontrada';

  @override
  String get turns => 'Giros';

  @override
  String get ridden => 'Recorrida';

  @override
  String get privateLabel => 'Privada';

  @override
  String get anyRiderCanFind =>
      'Cualquier motociclista puede encontrar y recorrer esta ruta';

  @override
  String get onlyCanSeeThis => 'Solo tú puedes ver esta ruta';

  @override
  String get startNavigation => 'Iniciar navegación';

  @override
  String get turnByTurn => 'Giro a giro';

  @override
  String get derivedFromRecordedTrack =>
      'Sacado del track grabado. Las distancias son a lo largo de la ruta.';

  @override
  String get sharedByAnotherRider => 'Compartida por otro motociclista';

  @override
  String sharedBy(Object value) {
    return 'Compartida por $value';
  }

  @override
  String get canRideItBut =>
      'Puedes recorrerla, pero solo quien la creó puede cambiarla o eliminarla.';

  @override
  String get locationPermissionOffSo =>
      'El permiso de ubicación está desactivado, así que no se pueden seguir los giros. Actívalo en Ajustes para navegar.';

  @override
  String get locationServicesOffTurn =>
      'La ubicación está desactivada. Actívala para navegar.';

  @override
  String get thisRouteHasNo => 'Esta ruta no tiene un track que seguir.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Fuera de ruta, a $distanceM de la línea';
  }

  @override
  String get remaining => 'Falta';

  @override
  String get eta => 'Llegada';

  @override
  String get end => 'Terminar';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String navInDistance(Object distance) {
    return 'a $distance';
  }

  @override
  String get navArrivedStillRecording => 'Llegaste. Se sigue grabando';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Guía desactivada. Tu viaje se sigue grabando.';

  @override
  String get navStopGuidance => 'Detener la guía';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns giros';
  }

  @override
  String get navRecordsRideExplainer =>
      'Al seguir esta ruta se graba un viaje, igual que con el botón Grabar.';

  @override
  String get navAttachExplainer =>
      'La guía se agregará al viaje que ya estás grabando.';

  @override
  String get navStartRideAndGuide => 'Iniciar viaje y guiarme';

  @override
  String get navGuideOnThisRide => 'Guiarme en este viaje';

  @override
  String followedRoutePill(Object name) {
    return 'Siguió $name';
  }

  @override
  String get routes => 'Rutas';

  @override
  String get myRoutes => 'Mis rutas';

  @override
  String get discover => 'Descubrir';

  @override
  String get noSavedRoutesYet => 'Aún no hay rutas guardadas';

  @override
  String get noPublicRoutesYet => 'Aún no hay rutas públicas';

  @override
  String get finishRideThenTap =>
      'Termina un viaje y toca \"Guardar como ruta\" en la pantalla de compartir.';

  @override
  String get publicRoutesOtherRiders =>
      'Aquí aparecerán las rutas públicas que guarden otros motociclistas.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · recorrida $timesRidden×';
  }

  @override
  String get thisRideHasNo =>
      'Este viaje no tiene un track para guardar como ruta.';

  @override
  String get routeSaved => 'Ruta guardada';

  @override
  String get loadingTrack => 'Cargando track…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount puntos';
  }

  @override
  String get routeName => 'Nombre de la ruta';

  @override
  String get eGDhakaMawa => 'p. ej. Valencia – Cuenca por la mañana';

  @override
  String get giveRouteName => 'Ponle un nombre a la ruta';

  @override
  String get roadSurfaceBestTime =>
      'Estado del asfalto, mejor hora para rodar, dónde parar…';

  @override
  String get saveRoute => 'Guardar ruta';

  @override
  String get topSpeed => 'Velocidad máxima';

  @override
  String get bestScore => 'Mejor puntuación';

  @override
  String get allRides => 'Todos los viajes';

  @override
  String get noRidesYetDot => 'Aún no hay viajes.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Mostrando $shownCount de $sortedCount';
  }

  @override
  String get distanceLower => 'distancia';

  @override
  String get topLower => 'máx.';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount frenadas bruscas',
      one: '1 frenada brusca',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount tirones',
      one: '1 tirón',
    );
    return '$_temp0 · $rapidAccelCount acel. bruscas · $_temp1';
  }

  @override
  String get journey => 'Tu recorrido';

  @override
  String get goRideStartJourney => 'Sal a rodar para empezar tu recorrido.';

  @override
  String get totalKm => 'km totales';

  @override
  String level(Object level, Object rank) {
    return 'Nivel $level · $rank';
  }

  @override
  String get distanceOverTime => 'Distancia en el tiempo';

  @override
  String get avgSpeedOverTime => 'Velocidad promedio en el tiempo';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount de $badgesCount conseguidas';
  }

  @override
  String get avgSpeedLower => 'vel. promedio';

  @override
  String get topSpeedLower => 'vel. máxima';

  @override
  String get score => 'puntos';

  @override
  String get recentRides => 'Viajes recientes';

  @override
  String get rides => 'Tus viajes';

  @override
  String shown(Object showing, Object total) {
    return '$showing de $total visibles';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount de $badgesCount conseguidas';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Tú: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Siguiente: $def, faltan $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Todas las categorías conseguidas. Aquí ya no queda nada por ganar.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Conseguida. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Llevas $progress de $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Aún no hay suficientes viajes';

  @override
  String get ridesAnalyticsTab => 'Análisis';

  @override
  String get ridesHistoryTab => 'Historial';

  @override
  String riderLevel(int level) {
    return 'Nivel $level';
  }

  @override
  String get chartDistancePerRide => 'Distancia por viaje';

  @override
  String get chartWeeklyDistance => 'Distancia por semana';

  @override
  String get chartAvgSpeed => 'Velocidad promedio';

  @override
  String get chartTopSpeed => 'Velocidad máxima';

  @override
  String get chartRideDuration => 'Duración del viaje';

  @override
  String get chartMovingVsStopped => 'En marcha y parado';

  @override
  String get chartJamTime => 'Tiempo parado en atascos';

  @override
  String get chartRidingScore => 'Puntuación de conducción';

  @override
  String get chartHardBraking => 'Frenadas bruscas';

  @override
  String get chartRapidAccel => 'Aceleraciones bruscas';

  @override
  String get chartOverspeed => 'Avisos de velocidad por viaje';

  @override
  String get chartMaxLean => 'Inclinación máxima por viaje';

  @override
  String get chartPeakG => 'G máxima en curva por viaje';

  @override
  String get chartElevationGain => 'Desnivel positivo por viaje';

  @override
  String get chartActivityCalendar => 'Días rodando';

  @override
  String get chartHourOfDay => 'Viajes por hora del día';

  @override
  String get chartWeekday => 'Viajes por día de la semana';

  @override
  String get chartDistanceByBike => 'Distancia por moto';

  @override
  String get chartLongestRides => 'Viajes más largos';

  @override
  String get analyticsRange7d => '7 D';

  @override
  String get analyticsRange30d => '30 D';

  @override
  String get analyticsRange90d => '90 D';

  @override
  String get analyticsRange1y => '1 A';

  @override
  String get analyticsRangeAll => 'Todo';

  @override
  String get analyticsMin => 'Mín.';

  @override
  String get analyticsMax => 'Máx.';

  @override
  String get analyticsAvg => 'Promedio';

  @override
  String get analyticsTotal => 'Total';

  @override
  String get analyticsTrend => 'vs. anterior';

  @override
  String get analyticsNoTrend => 'Sin datos anteriores';

  @override
  String get analyticsInsight => 'Dato clave';

  @override
  String get analyticsData => 'Datos';

  @override
  String get analyticsDownloadData => 'Descargar datos';

  @override
  String get analyticsExportFailed => 'No se pudieron exportar los datos';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Fecha';

  @override
  String get analyticsColWeekOf => 'Semana del';

  @override
  String get analyticsColHour => 'Hora';

  @override
  String get analyticsColDay => 'Día';

  @override
  String get analyticsColBike => 'Moto';

  @override
  String get analyticsColRides => 'Viajes';

  @override
  String get analyticsColMoving => 'En marcha';

  @override
  String get analyticsColStopped => 'Parado';

  @override
  String get analyticsColLateral => 'En curva';

  @override
  String get analyticsColAccel => 'Aceleración';

  @override
  String get analyticsColBrake => 'Frenada';

  @override
  String get analyticsColClimb => 'Subida';

  @override
  String get analyticsColDescent => 'Bajada';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'viajes';

  @override
  String get analyticsUnitEvents => 'eventos';

  @override
  String get analyticsUnknownBike => 'Moto desconocida';

  @override
  String get yearInReviewTitle => 'Resumen del año';

  @override
  String yearInReviewHeading(String year) {
    return 'Mi $year sobre dos ruedas';
  }

  @override
  String get yearInReviewLongestRide => 'Viaje más largo';

  @override
  String get yearInReviewFavouriteBike => 'Moto favorita';

  @override
  String get yearInReviewShareFailed =>
      'No se pudo crear la imagen. Inténtalo de nuevo.';

  @override
  String get yearInReviewLoadFailed => 'No se pudieron cargar tus viajes.';

  @override
  String get yearInReviewRideTime => 'Tiempo rodando';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Mes con más km';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs. $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Registra tus viajes gratis con ThrottleIQ. Escanea para verla en Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Lo que va de mi $year sobre dos ruedas';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs. estas fechas de $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Tu $year sobre dos ruedas está listo. Toca para verlo y compartirlo.';
  }

  @override
  String get yearStoryCoverSub => 'Un resumen de viajes de ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratis en Google Play';

  @override
  String get yearStoryDistanceKicker => 'Distancia recorrida';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× la vuelta al mundo';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% de la vuelta al mundo';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return '$times× de Dhaka a Cox\'s Bazar';
  }

  @override
  String get yearStoryRidesKicker => 'Viajes este año';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'En $days días distintos',
      one: 'En 1 día',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Racha más larga: $days días seguidos';
  }

  @override
  String get yearStoryTimeKicker => 'Horas sobre la moto';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'Son $days días, las 24 horas';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Viaje promedio: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance recorridos ese mes';
  }

  @override
  String get yearStoryWeekdayKicker => 'Día favorito para rodar';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% de mis viajes';
  }

  @override
  String get yearStoryClockKicker => 'Mi reloj de ruta';

  @override
  String get yearStoryEarlyBird => 'Ave madrugadora';

  @override
  String get yearStoryDaylight => 'A plena luz';

  @override
  String get yearStorySunset => 'Cazaatardeceres';

  @override
  String get yearStoryNightOwl => 'Ave nocturna';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% de mis viajes empezaron al amanecer';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% de mis viajes fueron a plena luz del día';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% de mis viajes empezaron cerca del atardecer';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% de mis viajes empezaron ya de noche';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'El $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Ruta: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× mi viaje promedio';
  }

  @override
  String get yearStoryClimbKicker => 'Metros de subida';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× el Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% del Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Inclinación máxima';

  @override
  String get yearStoryLeanNote => 'Estimada con GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count de mis $total viajes';
  }

  @override
  String get yearStoryGrowthKicker => 'Un nivel más';

  @override
  String yearStoryGrowthMore(String year) {
    return 'más kilómetros que en $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'más kilómetros que a estas alturas de $year';
  }

  @override
  String get yearStoryMute => 'Silenciar música';

  @override
  String get yearStoryUnmute => 'Activar música';

  @override
  String get yearStoryNext => 'Página siguiente';

  @override
  String get yearStoryPrevious => 'Página anterior';

  @override
  String get yearStoryReplay => 'Repetir';

  @override
  String get yearStoryChooseYear => 'Elegir año';

  @override
  String get yearStoryShareSlide => 'Compartir esto';

  @override
  String get yearStoryVideoKicker => 'Una cosa más';

  @override
  String get yearStoryVideoTitle => 'Todo tu año en un solo video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds segundos con música, en formato para Reels, Shorts y Estados.';
  }

  @override
  String get yearStoryVideoCreate => 'Crear video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Creando tu video… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Deja esta pantalla abierta.';

  @override
  String get yearStoryVideoShare => 'Compartir video';

  @override
  String get yearStoryVideoSave => 'Guardar en Fotos';

  @override
  String get yearStoryVideoSaved => 'Video guardado en tus fotos.';

  @override
  String get yearStoryVideoFailed =>
      'No se pudo crear el video. Inténtalo de nuevo.';

  @override
  String get analyticsTapForDetails => 'Toca un gráfico para ver detalles';

  @override
  String get insightNotEnoughData =>
      'Aún no hay suficientes viajes en este periodo.';

  @override
  String insightTrendUp(String percent) {
    return 'Subió un $percent% frente al periodo anterior.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'Bajó un $percent% frente al periodo anterior.';
  }

  @override
  String get insightTrendFlat => 'Más o menos igual que el periodo anterior.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Tu máximo fue $value el $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Sueles salir a rodar sobre las $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'El $day es el día que más ruedas.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike suma el $percent% de tu distancia.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Llevas $current días seguidos rodando. Tu récord es de $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Tu racha más larga rodando es de $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Tu viaje más largo fue de $value el $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return 'En $clean de $total viajes no hubo eventos.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Pasaste parado el $percent% de tu tiempo de viaje.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Tu mayor inclinación fue de unos $value el $date. Se estima con GPS, así que tómala como referencia.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes',
      one: '1 viaje',
    );
    return 'Subiste $value en total en $_temp0.';
  }

  @override
  String get cropPhoto => 'Recortar foto';

  @override
  String get free => 'Libre';

  @override
  String get couldNotOpenThat => 'No se pudo abrir esa foto.';

  @override
  String get couldNotSaveCropped => 'No se pudo guardar la foto recortada.';

  @override
  String get done => 'Listo';

  @override
  String get rotate => 'Girar';

  @override
  String get pleaseDescribeProblemBefore =>
      'Describe el problema antes de enviar.';

  @override
  String get couldNotSendReport =>
      'No se pudo enviar el informe. Inténtalo de nuevo.';

  @override
  String get describeWhatHappenedUid =>
      'Describe lo que pasó. Tu UID y la versión de la app se incluyen automáticamente.';

  @override
  String get eGMessagesWouldnt =>
      'p. ej. \"No se enviaban los mensajes y me salió un error de permisos.\"';

  @override
  String get sending => 'Enviando…';

  @override
  String get sendReport => 'Enviar informe';

  @override
  String get startCaps => 'SALIDA';

  @override
  String get finishCaps => 'LLEGADA';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Punto $selectedPointIndex de $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount puntos GPS • Toca la ruta para ver cada punto';
  }

  @override
  String get saveRouteTitle => 'Guardar ruta';

  @override
  String get dragMapMovePin => 'Arrastra el mapa para mover el pin';

  @override
  String get noRouteRecorded => 'No hay ruta grabada';

  @override
  String get sortRecent => 'Recientes';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se importaron $count lugares de OpenStreetMap',
      one: 'Se importó 1 lugar de OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'No tienes conexión. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get errTimeout =>
      'Está tardando demasiado. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get errNoPermission => 'No tienes permiso para ver esto.';

  @override
  String get errNotFound => 'No se encontró. Puede que se haya eliminado.';

  @override
  String get errTooManyRequests =>
      'La base de datos de ThrottleIQ está saturada porque demasiados motociclistas la están usando ahora mismo. Inténtalo más tarde.';

  @override
  String get overQuotaBar =>
      'La base de datos de ThrottleIQ está saturada porque demasiados motociclistas la están usando ahora mismo. Tus datos están a salvo en este teléfono y se subirán automáticamente, normalmente en menos de un día.';

  @override
  String get errNotReady =>
      'Esto aún no está listo. Inténtalo de nuevo en unos minutos.';

  @override
  String get errLoadGeneric => 'Algo falló al cargar esto. Inténtalo de nuevo.';

  @override
  String get errUnknown => 'Se produjo un error desconocido';

  @override
  String get authUserNotFound =>
      'No hay ninguna cuenta con este correo. Regístrate primero.';

  @override
  String get authWrongPassword => 'Contraseña incorrecta. Inténtalo de nuevo.';

  @override
  String get authInvalidEmail => 'Dirección de correo no válida.';

  @override
  String get authUserDisabled => 'Esta cuenta ha sido desactivada.';

  @override
  String get authOperationNotAllowed =>
      'El inicio de sesión con correo no está habilitado.';

  @override
  String get authTooManyRequests =>
      'Demasiados intentos de inicio de sesión. Inténtalo más tarde.';

  @override
  String get authInvalidCredential => 'Correo o contraseña no válidos.';

  @override
  String get authEmailInUse => 'Ya existe una cuenta con este correo.';

  @override
  String get authWeakPassword =>
      'La contraseña es demasiado débil. Usa al menos 6 caracteres.';

  @override
  String get authNetworkFailed =>
      'Error de red. Revisa tu conexión a internet.';

  @override
  String get authAccountExistsDifferent =>
      'Existe una cuenta con este correo, pero con otro método de inicio de sesión.';

  @override
  String get errNetworkFailed =>
      'Falló la conexión de red. Revisa tu internet.';

  @override
  String get errPermissionDenied =>
      'Permiso denegado. Revisa los ajustes de tu cuenta.';

  @override
  String get errGeneric => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get errLocationOff =>
      'La ubicación está desactivada. Activa el GPS en los ajustes del dispositivo para usar esta función.';

  @override
  String get errLocationPermission =>
      'Esta función necesita el permiso de ubicación. Concédelo en Ajustes → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'No se pudo obtener tu ubicación. Comprueba que el GPS esté activado e inténtalo de nuevo.';

  @override
  String authGeneric(String error) {
    return 'Error de autenticación: $error';
  }

  @override
  String get placeCatFuel => 'Gasolina';

  @override
  String get placeCatGarage => 'Taller';

  @override
  String get placeCatParts => 'Repuestos';

  @override
  String get placeCatAiCamera => 'Cámara IA';

  @override
  String get placeCatPolice => 'Policía';

  @override
  String get placeCatRecreation => 'Ocio';

  @override
  String get greetLateNight1 => 'Rodando de madrugada, ¿eh?';

  @override
  String get greetLateNight2 => 'A esta hora la ruta es tuya.';

  @override
  String get greetLateNight3 => '¿No puedes dormir? Sal a rodar.';

  @override
  String greetLateNight4(String name) {
    return 'Calles vacías, $name.';
  }

  @override
  String get greetLateNight5 => 'Ahí fuera no hay nadie más que tú.';

  @override
  String get greetEarlyMorning1 => 'Gánale al tráfico.';

  @override
  String get greetEarlyMorning2 => 'Arranque en frío, ruta despejada.';

  @override
  String get greetEarlyMorning3 => 'Rodar al amanecer es otra cosa.';

  @override
  String greetEarlyMorning4(String name) {
    return '¿Madrugando, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Nadie ha salido antes que tú.';

  @override
  String greetMorning1(String name) {
    return 'Buenos días, $name.';
  }

  @override
  String get greetMorning2 => 'Cuando quieras, salimos.';

  @override
  String get greetMorning3 => 'Primero café, luego curvas.';

  @override
  String get greetMorning4 => 'Tanque lleno, día nuevo.';

  @override
  String greetMorning5(String name) {
    return '¿A dónde vamos, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Buenas tardes, $name.';
  }

  @override
  String get greetAfternoon2 => 'Buen día para rodar.';

  @override
  String get greetAfternoon3 => 'Hay sol. Y hay ruta.';

  @override
  String greetAfternoon4(String name) {
    return '¿A casa por el camino largo, $name?';
  }

  @override
  String get greetAfternoon5 => 'El momento perfecto para escaparse.';

  @override
  String greetEvening1(String name) {
    return '¿Qué tal la tarde, $name?';
  }

  @override
  String get greetEvening2 => 'Hora dorada. Dale.';

  @override
  String greetEvening3(String name) {
    return '¿Una vuelta al atardecer, $name?';
  }

  @override
  String get greetEvening4 => 'Se acabó el trabajo. Ponte el casco.';

  @override
  String get greetEvening5 => 'La mejor luz del día.';

  @override
  String get greetNight1 => 'Rodando de noche.';

  @override
  String get greetNight2 => '¿Una última vuelta antes de dormir?';

  @override
  String greetNight3(String name) {
    return 'Calles tranquilas, $name.';
  }

  @override
  String get greetNight4 => 'Aire fresco, carriles vacíos.';

  @override
  String greetNight5(String name) {
    return 'Luces encendidas, $name.';
  }

  @override
  String get greetingNameFallback => 'motociclista';

  @override
  String get quote0Setup => 'Tu viaje,';

  @override
  String get quote0Payoff => 'más inteligente.';

  @override
  String get quote1Setup => 'Dos ruedas,';

  @override
  String get quote1Payoff => 'un solo latido.';

  @override
  String get quote2Setup => 'Cada viaje,';

  @override
  String get quote2Payoff => 'una historia que merece guardarse.';

  @override
  String get quote3Setup => 'Confía en el gas,';

  @override
  String get quote3Payoff => 'respeta la carretera.';

  @override
  String get quote4Setup => 'La ruta por delante';

  @override
  String get quote4Payoff => 'es el único plan que necesitas.';

  @override
  String get quote5Setup => 'Rueda con el viento,';

  @override
  String get quote5Payoff => 'haz tuya la carretera.';

  @override
  String get quote6Setup => 'Suave es rápido.';

  @override
  String get quote6Payoff => 'Rápido es suave.';

  @override
  String get quote7Setup => 'Hay rutas';

  @override
  String get quote7Payoff => 'que no se olvidan.';

  @override
  String get quote8Setup => 'Persigue el horizonte,';

  @override
  String get quote8Payoff => 'no la zona roja.';

  @override
  String get quote9Setup => 'Los kilómetros hacen';

  @override
  String get quote9Payoff => 'que la moto sea tuya.';

  @override
  String get quote10Setup => 'Cada cambio de marcha';

  @override
  String get quote10Payoff => 'es una decisión.';

  @override
  String get quote11Setup => 'Rueda lejos.';

  @override
  String get quote11Payoff => 'Rueda con cabeza.';

  @override
  String get quote12Setup => 'Los mejores viajes';

  @override
  String get quote12Payoff => 'empiezan sin plan.';

  @override
  String get quote13Setup => 'Dos ruedas,';

  @override
  String get quote13Payoff => 'rutas infinitas.';

  @override
  String get quote14Setup => 'La inercia es';

  @override
  String get quote14Payoff => 'una forma de libertad.';

  @override
  String get quote15Setup => 'Lee la carretera';

  @override
  String get quote15Payoff => 'antes de que ella te lea a ti.';

  @override
  String get noRatingsYet => 'Aún sin valoraciones';

  @override
  String get statusOverdue => 'Atrasado';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Posible accidente';

  @override
  String scoreValue(int score) {
    return 'Puntuación $score';
  }

  @override
  String get activePill => 'Activa';

  @override
  String get captionLabel => 'Texto';

  @override
  String get commentsLabel => 'Comentarios';

  @override
  String get ridersLabel => 'Motociclistas';

  @override
  String get rankNewRider => 'En rodaje';

  @override
  String get rankWeekendRider => 'De fin de semana';

  @override
  String get rankSteadyCruiser => 'Ritmo constante';

  @override
  String get rankRoadRegular => 'Habitual de la ruta';

  @override
  String get rankSeasonedRider => 'Con muchos km';

  @override
  String get rankRoadMaster => 'As de la carretera';

  @override
  String get tiersLabel => 'Categorías';

  @override
  String get rankVeteran => 'Veterano';

  @override
  String get badgeFamFirstName => 'Primer viaje';

  @override
  String get badgeFamFirstAbout =>
      'Donde empieza todo motociclista: tu primer viaje grabado.';

  @override
  String get badgeFamFirstReq => 'Graba tu primer viaje.';

  @override
  String get badgeRungFirstRide => 'Primer viaje';

  @override
  String get badgeFamRidesName => 'Viajes';

  @override
  String get badgeFamRidesAbout => 'Cuántos viajes has grabado en total.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Graba $n viajes.';
  }

  @override
  String get badgeRungRides10 => '10 viajes';

  @override
  String get badgeRungRides25 => '25 viajes';

  @override
  String get badgeRungRides50 => '50 viajes';

  @override
  String get badgeRungRides100 => '100 viajes';

  @override
  String get badgeRungRides250 => '250 viajes';

  @override
  String get badgeFamDistanceName => 'Distancia';

  @override
  String get badgeFamDistanceAbout =>
      'Distancia total recorrida en todos los viajes que has grabado.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Recorre $n km en total.';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1000 km';

  @override
  String get badgeRungKm2500 => '2500 km';

  @override
  String get badgeRungKm5000 => '5000 km';

  @override
  String get badgeFamLongRideName => 'Viaje más largo';

  @override
  String get badgeFamLongRideAbout =>
      'La distancia de tu viaje grabado más largo.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Recorre $n km en un solo viaje.';
  }

  @override
  String get badgeRungLongRide50 => 'Escapada de un día';

  @override
  String get badgeRungLongRide100 => 'Los cien';

  @override
  String get badgeRungLongRide200 => 'Larga distancia';

  @override
  String get badgeRungLongRide400 => 'Gran turismo';

  @override
  String get badgeRungLongRide800 => 'Motociclista de hierro';

  @override
  String get badgeFamSaddleTimeName => 'Tiempo en moto';

  @override
  String get badgeFamSaddleTimeAbout =>
      'La duración de tu viaje grabado más largo.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Rueda $n horas sin terminar la grabación.';
  }

  @override
  String get badgeRungSaddle1h => 'Una hora';

  @override
  String get badgeRungSaddle2h => 'Dos horas';

  @override
  String get badgeRungSaddle4h => 'Cuatro horas';

  @override
  String get badgeRungSaddle8h => 'Ocho horas';

  @override
  String get badgeFamNightName => 'Rodar de noche';

  @override
  String get badgeFamNightAbout =>
      'Viajes que empiezan después de las 9 p. m. o antes de las 4 a. m.';

  @override
  String badgeFamNightReq(String n) {
    return 'Inicia $n viajes entre las 9 p. m. y las 4 a. m.';
  }

  @override
  String get badgeRungNight1 => 'Ya de noche';

  @override
  String get badgeRungNight5 => 'Ave nocturna';

  @override
  String get badgeRungNight25 => 'Luz de luna';

  @override
  String get badgeRungNight50 => 'Criatura nocturna';

  @override
  String get badgeFamEarlyName => 'Ave madrugadora';

  @override
  String get badgeFamEarlyAbout =>
      'Viajes que empiezan entre las 4 a. m. y las 7 a. m.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Inicia $n viajes entre las 4 a. m. y las 7 a. m.';
  }

  @override
  String get badgeRungEarly1 => 'Salida al amanecer';

  @override
  String get badgeRungEarly5 => 'Ave madrugadora';

  @override
  String get badgeRungEarly25 => 'Patrulla del alba';

  @override
  String get badgeFamStreakName => 'Racha';

  @override
  String get badgeFamStreakAbout =>
      'Tu mayor número de días seguidos con un viaje grabado.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Rueda $n días seguidos.';
  }

  @override
  String get badgeRungStreak3 => 'Racha de 3 días';

  @override
  String get badgeRungStreak7 => 'Racha de 7 días';

  @override
  String get badgeRungStreak14 => 'Racha de 14 días';

  @override
  String get badgeRungStreak30 => 'Racha de 30 días';

  @override
  String get badgeFamSmoothName => 'Suavidad';

  @override
  String get badgeFamSmoothAbout =>
      'Tu puntuación de conducción promedio. Con menos frenadas bruscas, aceleraciones bruscas y tirones, más puntos.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Promedia $n puntos en al menos 5 viajes.';
  }

  @override
  String get badgeRungSmooth80 => 'Pulso firme';

  @override
  String get badgeRungSmoothOperator => 'Muy suave';

  @override
  String get badgeRungSmooth95 => 'Seda';

  @override
  String get badgeRungSmooth98 => 'Sin esfuerzo';

  @override
  String get badgeUnitRides => 'viajes';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'días';

  @override
  String get badgeUnitPts => 'pts';

  @override
  String get badgeTierBronze => 'Bronce';

  @override
  String get badgeTierSilver => 'Plata';

  @override
  String get badgeTierGold => 'Oro';

  @override
  String get badgeTierPlatinum => 'Platino';

  @override
  String get badgeTierDiamond => 'Diamante';

  @override
  String get turnStart => 'Salida';

  @override
  String get turnSlightLeft => 'Leve izquierda';

  @override
  String get turnLeft => 'Gira a la izquierda';

  @override
  String get turnSharpLeft => 'Izquierda cerrada';

  @override
  String get turnSlightRight => 'Leve derecha';

  @override
  String get turnRight => 'Gira a la derecha';

  @override
  String get turnSharpRight => 'Derecha cerrada';

  @override
  String get turnUTurn => 'Da la vuelta en U';

  @override
  String get turnStraight => 'Sigue recto';

  @override
  String get turnArrive => 'Has llegado';

  @override
  String get compassNorth => 'norte';

  @override
  String get compassNorthEast => 'noreste';

  @override
  String get compassEast => 'este';

  @override
  String get compassSouthEast => 'sureste';

  @override
  String get compassSouth => 'sur';

  @override
  String get compassSouthWest => 'suroeste';

  @override
  String get compassWest => 'oeste';

  @override
  String get compassNorthWest => 'noroeste';

  @override
  String turnHead(String direction) {
    return 'Ve hacia el $direction';
  }

  @override
  String get notifChannelCrash => 'Alertas de accidente';

  @override
  String get notifChannelCrashDesc =>
      'Aparecen cuando ThrottleIQ cree que puedes haber tenido un accidente. No las desactives.';

  @override
  String get notifChannelRides => 'Confirmación de viajes';

  @override
  String get notifChannelRidesDesc =>
      'Pregunta en qué moto fue un viaje detectado automáticamente.';

  @override
  String get notifChannelDigest => 'Resumen semanal';

  @override
  String get notifChannelDigestDesc => 'El resumen de tu semana en moto.';

  @override
  String get notifCrashTitle => 'Accidente detectado';

  @override
  String notifCrashBody(int seconds) {
    return 'Si estás bien, toca \"Estoy bien\" en menos de $seconds s. ThrottleIQ no contacta a nadie por ti.';
  }

  @override
  String get notifImOk => 'Estoy bien';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Viaje detectado: $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Lo registramos en $bike. Toca para confirmar o cambiar.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Grabación detenida';

  @override
  String get notifRecordingStoppedBody =>
      'Tu teléfono detuvo ThrottleIQ a mitad del viaje. Toca para reanudarlo.';

  @override
  String get notifForgottenRideTitle => '¿Sigues rodando?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Tu moto no se ha movido desde las $time. Abre ThrottleIQ para terminar el viaje ahí.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Tu viaje lleva un rato sin moverse, así que la grabación se pausó. Abre ThrottleIQ para terminar.';

  @override
  String get notifConfirm => 'Confirmar';

  @override
  String get notifDigestTitle => 'Hoy en la ruta';

  @override
  String get notifDigestTap => 'Toca para ver tu día.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides viajes',
      one: '1 viaje',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sin moto confirmada',
      one: '1 sin moto confirmada',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Compartir estadísticas de uso anónimas';

  @override
  String get shareUsageStatsDesc =>
      'Qué pantallas se usan y algunos pasos clave, como iniciar un viaje. Nunca tu ubicación, tus viajes, tus mensajes ni tu nombre, y sin publicidad.';

  @override
  String get safeQrPrintAction => 'Imprimir adhesivo';

  @override
  String get safeQrStickerTitle => 'DATOS MÉDICOS DE EMERGENCIA';

  @override
  String get safeQrStickerCaption =>
      'Escanea con la cámara de cualquier teléfono. Funciona sin conexión.';

  @override
  String get safeQrPrintFailed => 'No se pudo abrir la ventana de impresión.';

  @override
  String get feedSortHot => 'Popular';

  @override
  String get joinRideBadCode => 'Ese código no corresponde a ninguna salida.';

  @override
  String get joinRideAlreadyEnded => 'Esta salida ya terminó.';

  @override
  String get joinRideFull => 'Esta salida está completa.';

  @override
  String get joinRideRemoved => 'Quien creó esta salida te quitó de ella.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Solo puedes rodar con $max amigos a la vez.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Elige al menos 1 motociclista para rodar.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Elige al menos $min motociclistas, te faltan $short.';
  }

  @override
  String get usernameRuleError =>
      'El nombre de usuario debe tener 3-20 caracteres: letras, números o guion bajo.';

  @override
  String get groupRideTalkButton => 'Hablar';

  @override
  String get groupRideLiveBannerTitle => 'Estás en una salida en grupo en vivo';

  @override
  String get groupRideLiveBannerAction => 'Hablar con el grupo';

  @override
  String get groupRideRideStats => 'Datos del viaje';

  @override
  String get maintSettingsTitle => 'Ajustes de mantenimiento';

  @override
  String get maintCustomizeChecks => 'Personalizar revisiones';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Elige qué controlar y cada cuánto';

  @override
  String get maintSyncOdometer => 'Sincronizar odómetro';

  @override
  String get maintSyncOdometerSubtitle =>
      'Iguala la app con la lectura real de tu moto';

  @override
  String get maintResetLogSubtitle =>
      'Marca varios elementos como hechos a la vez';

  @override
  String get maintDistanceUnits => 'Unidades de distancia';

  @override
  String get currencyTitle => 'Moneda';

  @override
  String get currencyHint =>
      'Solo cambia el símbolo. Los importes no se convierten.';

  @override
  String get maintRunningCosts => 'Gastos de uso';

  @override
  String get maintRunningCostsEmpty =>
      'Indica precio de la gasolina, rendimiento y gastos de servicio para ver cuánto cuesta cada viaje';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost por $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Precio por litro';

  @override
  String get maintFuelPricePerGallon => 'Precio por galón';

  @override
  String get maintAverageMileage => 'Rendimiento promedio';

  @override
  String get maintServiceCosts => 'Gastos de servicio';

  @override
  String get maintServiceCostsHint =>
      'Toca un elemento para indicar su importe típico. Cuando registres servicios con importe, se usará su promedio.';

  @override
  String get maintTypicalCost => 'Importe típico por servicio';

  @override
  String get maintTypicalCostHelper =>
      'Se usa para estimar el gasto del viaje hasta que registres importes reales.';

  @override
  String maintCostFromHistory(String cost) {
    return 'prom. $cost registrado';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'típico $cost';
  }

  @override
  String get maintCostNotSet => 'Sin importe';

  @override
  String get rideCostTitle => 'Gasto del viaje';

  @override
  String get rideCostHint =>
      'Agrega precio de la gasolina, rendimiento y gastos de servicio para ver cuánto te costó este viaje.';

  @override
  String get rideCostSetUp => 'Configurar';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Estimación · $distance km a $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Estimación · $distance mi a $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Gasolina $change frente a lo habitual (por el tráfico y la velocidad de este viaje)';
  }

  @override
  String get partOrderButton => 'Pedir';

  @override
  String partOrderTitle(String part) {
    return 'Pedir $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Esta función está en pruebas. No se hace ningún pedido real ni se cobra nada.';

  @override
  String get partOrderCod => 'Pago contra entrega';

  @override
  String get partOrderName => 'Tu nombre';

  @override
  String get partOrderPhone => 'Número de teléfono';

  @override
  String get partOrderAddress => 'Dirección de entrega';

  @override
  String get partOrderQuantity => 'Cantidad';

  @override
  String get partOrderRequired => 'Obligatorio';

  @override
  String get partOrderPlace => 'Hacer pedido de prueba';

  @override
  String get partOrderPlacedTitle => 'Pedido de prueba registrado';

  @override
  String get partOrderPlacedBody =>
      'Esta función está en pruebas. No se hizo ningún pedido ni se cobró nada.';

  @override
  String get noOtherRidersYet => 'Aún no hay otros motociclistas que mostrar.';

  @override
  String get loadMore => 'Cargar más';

  @override
  String get loadOlderMessages => 'Cargar mensajes anteriores';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min de viaje';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count que no grabaste',
      one: '1 que no grabaste',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Hoy';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count viajes',
      one: '1 viaje',
      zero: 'Aún no hay viajes',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min de viaje · $jamMinutes min parado en el tráfico';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Incluye $count viajes que no grabaste',
      one: 'Incluye 1 viaje que no grabaste',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'Los viajes detectados están en tu lista de Viajes';

  @override
  String get autoDetectedBadge => 'Autodetectado';

  @override
  String get autoDetectedReportHint =>
      'Viaje detectado automáticamente. Toca para informar de un problema.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Frenadas bruscas $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Polvo o caminos mojados · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Tráfico lento $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Adaptado a tu forma de rodar: cada $km';
  }

  @override
  String get addCustomCheck => 'Agregar tu propia revisión';

  @override
  String get advanceWarning => 'Aviso anticipado';

  @override
  String get advanceWarningHelper =>
      'Cuándo empieza a salir \"toca pronto\". Déjalo en blanco para usar el valor predeterminado.';

  @override
  String get allGoodNothingDue => 'Todo bien, no toca nada';

  @override
  String allGoodUntil(String date) {
    return 'Todo bien hasta ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'a los $km';
  }

  @override
  String get bundleBrakeService => 'Servicio de frenos';

  @override
  String get bundleChainCare => 'Cuidado de cadena';

  @override
  String get bundleGeneralService => 'Servicio general';

  @override
  String get bundleOilChange => 'Cambio de aceite';

  @override
  String get checkNotTracked =>
      'Sin control. Actívala en Personalizar revisiones para recibir recordatorios.';

  @override
  String comingUpNextDays(int days) {
    return 'Lo que viene · próximos $days días';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'por $unit, todo incluido';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Primero $first → último $latest · promedio $avg';
  }

  @override
  String get countingFromBaseline => 'Contando desde: ';

  @override
  String get customCheckName => 'Nombre de la revisión';

  @override
  String get customChecksSection => 'Tus propias revisiones';

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String get daysUnit => 'días';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Esto elimina los $count elementos registrados en esta visita, aquí y en la nube.',
      one: 'Esto elimina el elemento registrado, aquí y en la nube.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => '¿Eliminar visita?';

  @override
  String get doneIt => 'Ya lo hice';

  @override
  String dueInDays(int days) {
    return 'en ~$days días';
  }

  @override
  String get dueOverdue => 'atrasado';

  @override
  String get dueToday => 'toca hoy';

  @override
  String get dueTomorrow => 'mañana';

  @override
  String get editInterval => 'Editar intervalo';

  @override
  String get editVisitTitle => 'Editar visita';

  @override
  String everyNDays(int days) {
    return 'cada $days días';
  }

  @override
  String get exportFailed =>
      'No se pudo crear el historial de servicio. Inténtalo de nuevo.';

  @override
  String get exportNothingYet =>
      'Primero registra un servicio. Aún no hay nada que exportar.';

  @override
  String get exportServiceRecord => 'Exportar historial de servicio';

  @override
  String get exportServiceRecordSubtitle =>
      'Un PDF con cada visita y recibo, para quien te la compre o para tu mecánico';

  @override
  String freeServiceN(int n) {
    return 'Servicio gratis n.º $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servicios gratis en garantía:',
      one: '1 servicio gratis en garantía:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galería';

  @override
  String groupAllGood(int count) {
    return 'Todo bien · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Lo que viene · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Requiere atención · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Por comprobar · $count';
  }

  @override
  String get intervalDaysLabel => 'O cada (días)';

  @override
  String get intervalNeedKmOrDays =>
      'Escribe una distancia, un número de días o ambos';

  @override
  String get intervalSection => 'Intervalo';

  @override
  String get intervalSourceTemplate => 'Del plan de tu moto';

  @override
  String get intervalSourceUser => 'Definido por ti';

  @override
  String get intervalWhicheverFirst => 'Toca con lo que llegue primero.';

  @override
  String get itemHistory => 'Historial';

  @override
  String lastServiceLine(String details) {
    return 'Último: $details';
  }

  @override
  String get lastServicedLabel => 'Última vez: ';

  @override
  String limitsByDate(String date) {
    return 'antes del $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km o $date, lo que llegue primero';
  }

  @override
  String get logItNow => 'Registrar ahora';

  @override
  String get logVisitTitle => 'Registrar visita';

  @override
  String get maintAdaptSubtitle =>
      'Acorta los intervalos por tráfico lento, frenadas bruscas y malos caminos';

  @override
  String get maintAdaptTitle => 'Adaptar a mi forma de rodar';

  @override
  String maintAlertDueSoon(String item) {
    return 'Toca pronto: $item';
  }

  @override
  String maintAlertOverdue(String item) {
    return 'Mantenimiento atrasado: $item';
  }

  @override
  String get maintDueToday => 'Toca hoy';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltan $days días',
      one: 'Falta 1 día',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'Faltan $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'Faltan $km o $days días, lo que llegue primero';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tocaba hace $days días',
      one: 'Tocaba ayer',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km de atraso';
  }

  @override
  String get maintRemindersSubtitle =>
      'Avísame cuando toque algo y antes de que venzan los papeles';

  @override
  String get maintRemindersTitle => 'Recordatorios de mantenimiento';

  @override
  String get maintScheduleNotSet =>
      'Sin configurar. Toca para elegir el plan de tu moto';

  @override
  String get maintScheduleTitle => 'Plan y condiciones de uso';

  @override
  String get maintUnknownStatus =>
      'Aún no se sabe. Indica cuándo se hizo por última vez';

  @override
  String get markFixed => 'Arreglado';

  @override
  String get moneyTitle => 'Gastos de uso';

  @override
  String nextDueLine(String item, String when) {
    return 'Siguiente: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Lo siguiente: $item';
  }

  @override
  String get notSure => 'No lo sé';

  @override
  String get notifChannelMaintenance => 'Mantenimiento';

  @override
  String get notifChannelMaintenanceDesc =>
      'Recordatorios de mantenimiento y vencimiento de papeles';

  @override
  String get odometerAtThatTime => 'Odómetro en ese momento';

  @override
  String get oilBrandLabel => 'Aceite usado';

  @override
  String get oilDetails => 'Aceite de motor';

  @override
  String get oilGradeFull => '100% sintético';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Cámbialo más o menos cada $km $unit o $days días';
  }

  @override
  String get oilGradeMineral => 'Mineral';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Próximo cambio de aceite en $km $unit o $days días';
  }

  @override
  String get oilGradeSemi => 'Semisintético';

  @override
  String get oneOffJob => 'Otra cosa (una sola vez)';

  @override
  String get orJoiner => ' o ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc: ya venció';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc: vence en $days días';
  }

  @override
  String get paperworkDrivingLicence => 'Licencia de conducir';

  @override
  String get paperworkEmpty =>
      'Agrega el impuesto de circulación, el seguro y otros papeles para recibir un aviso antes de que venzan.';

  @override
  String get paperworkEmptyAbroad =>
      'Agrega el impuesto de circulación, el seguro y otros papeles para recibir un aviso antes de que venzan.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Venció el $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Vence el $date · quedan $days días';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Vence el $date';
  }

  @override
  String get paperworkFitness => 'Inspección técnica';

  @override
  String get paperworkInspection => 'Inspección técnica';

  @override
  String get paperworkInsurance => 'Seguro';

  @override
  String get paperworkPickExpiry => 'Elegir vencimiento';

  @override
  String get paperworkRegistration => 'Registro de la moto';

  @override
  String get paperworkRoadTax => 'Impuesto de circulación';

  @override
  String get paperworkTaxToken => 'Impuesto de circulación';

  @override
  String get paperworkTitle => 'Papeles';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Servicio $maint + gasolina $fuel';
  }

  @override
  String get pickDateOptional => 'Fecha (opcional)';

  @override
  String get precheckAllGood => 'Todo bien';

  @override
  String get precheckChain => 'Cadena';

  @override
  String get precheckChainHint =>
      'Unos 2–3 cm de holgura, engrasada, sin puntos duros';

  @override
  String get precheckControls => 'Mandos';

  @override
  String get precheckControlsHint =>
      'Frenos, embrague, acelerador y cables funcionan con suavidad';

  @override
  String get precheckInstructions =>
      'Da una vuelta alrededor de la moto y toca lo que no esté bien. Unos 30 segundos.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Marcado en el chequeo rápido · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Último chequeo: hace $days días',
      one: 'Último chequeo: ayer',
      zero: 'Hecho hoy',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Luces';

  @override
  String get precheckLightsHint =>
      'Faro, luz trasera, luz de freno, intermitentes, claxon';

  @override
  String get precheckNeedsWork => 'Requiere atención';

  @override
  String get precheckNever =>
      'Una vuelta de 30 segundos a la moto, una vez por semana';

  @override
  String get precheckOil => 'Aceite y líquidos';

  @override
  String get precheckOilHint =>
      'Nivel de aceite en la mirilla, sin fugas, líquido de frenos sobre MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Guardar $count problemas',
      one: 'Guardar 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Caballetes';

  @override
  String get precheckStandsHint => 'El lateral y el central se recogen bien';

  @override
  String get precheckTires => 'Neumáticos y ruedas';

  @override
  String get precheckTiresHint => 'Presión, dibujo, sin cortes ni bultos';

  @override
  String get precheckTitle => 'Chequeo rápido';

  @override
  String projectedDue(String date, String when) {
    return 'Previsto: $date ($when)';
  }

  @override
  String get quickPicks => 'Selección rápida';

  @override
  String get receiptLabel => 'Recibo';

  @override
  String get receiptPickFailed => 'No se pudo agregar esa foto.';

  @override
  String get remindMeLater => 'Recordármelo luego';

  @override
  String get removeCheck => 'Quitar revisión';

  @override
  String get ridingProfileNormal => 'Casi todo asfalto';

  @override
  String get ridingProfileNormalHelper =>
      'Ciudad y carretera en vías en buen estado.';

  @override
  String get ridingProfileSevere => 'Polvo, agua o caminos rotos';

  @override
  String get ridingProfileSevereHelper =>
      'Polvo de obras, calles inundadas, caminos rurales en mal estado. El filtro de aire y la cadena tocan antes.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Faltan $days días',
      one: 'Falta 1 día',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'Faltan $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'Faltan $km o $days días';
  }

  @override
  String rowOverBy(String km) {
    return '$km de atraso';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días de atraso',
      one: '1 día de atraso',
      zero: 'Toca hoy',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Guardar visita · $count elementos';
  }

  @override
  String get scheduleApproximate => 'Aproximado';

  @override
  String get scheduleVerified => 'Del manual';

  @override
  String get serviceRecordColCost => 'Importe';

  @override
  String get serviceRecordColDate => 'Fecha';

  @override
  String get serviceRecordColOdometer => 'Odómetro';

  @override
  String get serviceRecordColShop => 'Taller';

  @override
  String get serviceRecordColWork => 'Trabajo hecho';

  @override
  String get serviceRecordFooter =>
      'Hecho con ThrottleIQ a partir de los registros del propietario';

  @override
  String serviceRecordGenerated(String date) {
    return 'Creado el $date';
  }

  @override
  String get serviceRecordTitle => 'Historial de servicio';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visitas',
      one: '1 visita',
    );
    return '$_temp0 · $total en total';
  }

  @override
  String get serviceVisit => 'Visita de servicio';

  @override
  String get setLastDone => 'Indicar última vez';

  @override
  String get setLastDoneHelper =>
      'Basta una fecha aproximada. Solo marca dónde empieza la cuenta.';

  @override
  String setLastDoneTitle(String item) {
    return 'Última vez: $item. ¿Cuándo fue?';
  }

  @override
  String get setupCardBody =>
      'Elige el plan de tu moto e indica cuándo se cambió el aceite por última vez, y todas las fechas pasan a ser reales.';

  @override
  String get setupCardTitle => 'Configurar mantenimiento';

  @override
  String get setupLastOilQuestion =>
      '¿Cuándo se cambió el aceite por última vez?';

  @override
  String get setupOilLabel => 'Aceite de motor';

  @override
  String get setupOilUnknown => 'No lo sé';

  @override
  String get setupOthersSame => 'Todo lo demás también se hizo en ese servicio';

  @override
  String get setupResetIntervals =>
      'Usar los intervalos de este plan en todas las revisiones';

  @override
  String get setupResetIntervalsHelper =>
      'Reemplaza los intervalos que editaste. Si lo desactivas, se conservan tus cambios.';

  @override
  String get setupRoadsLabel => 'Tus caminos';

  @override
  String get setupSave => 'Guardar y ver mi mantenimiento';

  @override
  String get setupScheduleLabel => 'Plan de mantenimiento';

  @override
  String get setupTelemetryNote =>
      'El tráfico y las frenadas se miden en tus viajes. Puedes desactivarlo en los ajustes.';

  @override
  String get setupTitle => 'Configuración de mantenimiento';

  @override
  String get shopKindAuthorized => 'Taller oficial';

  @override
  String get shopKindLocal => 'Mecánico de barrio';

  @override
  String get shopKindSelf => 'Lo hice yo';

  @override
  String get shopNameHint => 'p. ej. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Dónde';

  @override
  String get showAllItems => 'Mostrar todo';

  @override
  String showMoreVisits(int count) {
    return 'Mostrar $count más';
  }

  @override
  String get showTrackedOnly => 'Solo lo que controlo';

  @override
  String snoozedFor(int days) {
    return 'Listo, volverá en $days días.';
  }

  @override
  String get spendOil => 'Aceite de motor y filtro';

  @override
  String get spendParts => 'Otros repuestos y trabajos';

  @override
  String get spendVisits => 'Servicio (sin desglosar)';

  @override
  String get spentLast12Months => 'gastados en los últimos 12 meses';

  @override
  String get statusUnknown => 'Sin datos';

  @override
  String get today => 'Hoy';

  @override
  String get undo => 'Deshacer';

  @override
  String get upNext => 'Lo siguiente';

  @override
  String get visitDetails => 'Detalles de visita';

  @override
  String get visitPickSomething => 'Marca al menos una cosa que se hizo.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementos registrados',
      one: '1 elemento registrado',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Importe total (opcional)';

  @override
  String get visitUpdated => 'Visita actualizada';

  @override
  String get warnDaysBefore => 'Días antes';

  @override
  String warnKmBefore(String unit) {
    return '$unit antes';
  }

  @override
  String get whatWasDone => 'Qué se hizo';

  @override
  String get odometerPhotoHelper => 'Escribe la lectura que se ve en tu foto.';

  @override
  String get forumPulse => 'Pulso';

  @override
  String get forumHubs => 'Grupos';

  @override
  String get pulseFilterAll => 'Todo';

  @override
  String get pulseFilterMyBikes => 'Mis motos';

  @override
  String get pulseFilterHelp => 'Ayuda y arreglos';

  @override
  String get pulseFilterDiy => 'Guías DIY';

  @override
  String get pulseFilterMostVoted => 'Más votado';

  @override
  String get pulseFilterSaved => 'Guardado';

  @override
  String get pulseEmptyTitle => 'Tu muro de boxes está en silencio';

  @override
  String get pulseEmptyBody =>
      'Sigue algunos grupos o agrega tu moto en Garaje, y aquí verás sus últimas conversaciones.';

  @override
  String get pulseExploreHubs => 'Explorar grupos';

  @override
  String get pulseNoPostsYet =>
      'Aún no hay conversaciones en tus grupos. ¡Empieza una!';

  @override
  String get pulseNoMatches => 'Aún no hay publicaciones con este filtro.';

  @override
  String get pulseNoSaved =>
      'Toca el marcador de cualquier publicación para guardarla aquí.';

  @override
  String get savePost => 'Guardar publicación';

  @override
  String get unsavePost => 'Quitar de guardados';

  @override
  String get searchForumsHint => 'Busca foros, marcas, motociclistas';

  @override
  String get startDiscussion => 'Iniciar una conversación';

  @override
  String get createRiderClub => 'Crear club';

  @override
  String get yourGarageHubs => 'Tu garaje';

  @override
  String get garageHubEmpty =>
      'Agrega tu moto en Garaje para acceder a conversaciones de averías y puesta a punto solo para dueños.';

  @override
  String get openGarage => 'Abrir Garaje';

  @override
  String get askOwners => 'Preguntar a dueños';

  @override
  String get browseModelBoard => 'Ver tablón';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hilos',
      one: '1 hilo',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Paddocks de marcas';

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
  String get topicBoards => 'Tablones por tema';

  @override
  String get communityClubs => 'Clubes de motociclistas';

  @override
  String get clubMaintainerBadge => 'Moderador';

  @override
  String get boardWrenchBench => 'El banco de trabajo';

  @override
  String get boardWrenchBenchBlurb => 'Mantenimiento, servicio y arreglos DIY';

  @override
  String get boardSparkPlug => 'El rincón de la bujía';

  @override
  String get boardSparkPlugBlurb => 'Electricidad, batería, ajuste de ECU';

  @override
  String get boardApexLab => 'Laboratorio de curvas';

  @override
  String get boardApexLabBlurb => 'Técnica, rodar en circuito, curvas';

  @override
  String get boardTwoStroke => 'Humo de dos tiempos';

  @override
  String get boardTwoStrokeBlurb => 'Clásicas 2T, carburadores, mezcla';

  @override
  String get boardEngineRebuild => 'Reconstruir motor';

  @override
  String get boardEngineRebuildBlurb =>
      'Culata, cilindro, cigüeñal, rectificado';

  @override
  String get boardOilReviews => 'Opiniones de aceites';

  @override
  String get boardOilReviewsBlurb =>
      'Aceite de motor, grados, intervalos de cambio';

  @override
  String get boardDirtTrails => 'Tierra y senderos';

  @override
  String get boardDirtTrailsBlurb => 'Motos off-road y rutas por senderos';

  @override
  String get boardMileageLab => 'Laboratorio de km/L';

  @override
  String get boardMileageLabBlurb =>
      'Trucos para gastar menos gasolina y cifras reales';

  @override
  String openBrandForumNamed(String brand) {
    return 'Abrir el foro de la marca \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Tipo de publicación';

  @override
  String get forumPostTypeTroubleshoot => 'Avería';

  @override
  String get forumPostTypeDiyGuide => 'Guía DIY';

  @override
  String get forumPostTypeGearReview => 'Reseña de equipo';

  @override
  String get forumPostTypeGeneral => 'General';

  @override
  String get forumTagSolved => 'Resuelto';

  @override
  String get forumTagHelpNeeded => 'Pide ayuda';

  @override
  String get forumTagGuide => 'Guía';

  @override
  String get forumTagGear => 'Equipo';

  @override
  String get forumAttachMyBike => 'Mostrar mi moto en esta publicación';

  @override
  String get forumNoBikeToAttach =>
      'Agrega una moto en Garaje para mostrarla en tus publicaciones.';

  @override
  String get forumAttachmentRide => 'Resumen del viaje';

  @override
  String get forumAttachmentMaintenance => 'Registro de mantenimiento';

  @override
  String get forumRemoveAttachment => 'Quitar adjunto';

  @override
  String attachmentSharedFrom(String name) {
    return 'Compartido del registro de $name.';
  }

  @override
  String get forumAcceptedSolution => 'Solución aceptada';

  @override
  String get forumAcceptSolution => 'Aceptar como solución';

  @override
  String get forumUnacceptSolution => 'Quitar como solución';

  @override
  String get forumMarkSolved => 'Marcar resuelto';

  @override
  String get forumReopen => 'Reabrir';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'No se pudo actualizar la solución: $e';
  }

  @override
  String get shareToForum => 'Compartir en el foro';

  @override
  String rideAttachmentTitle(String date) {
    return 'Viaje del $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Agregar fotos ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count publicaciones',
      one: '1 publicación',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'No se pudieron subir las fotos: $e';
  }

  @override
  String get chatTyping => 'escribiendo…';

  @override
  String get signOutFailed => 'No se pudo cerrar sesión. Inténtalo de nuevo.';

  @override
  String get deleteAccountFailed =>
      'No se pudo eliminar tu cuenta. Inténtalo de nuevo.';

  @override
  String get deleteAccountOffline =>
      'Sin conexión. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get updateRequiredTitle => 'Actualización necesaria';

  @override
  String get updateRequiredBody =>
      'Esta versión de ThrottleIQ ya no funciona con el servidor. Instala la última versión para seguir usando la app.';

  @override
  String get updateRequiredAction => 'Obtener la última versión';

  @override
  String get updateRequiredPlayAction => 'Actualizar en Google Play';

  @override
  String get updateRequiredExportRides => 'Exportar mis viajes';

  @override
  String get updateRequiredNoRidesToExport =>
      'No hay viajes en este teléfono para exportar.';

  @override
  String get sideloadBlockedTitle => 'Instala ThrottleIQ desde Google Play';

  @override
  String get sideloadBlockedBody =>
      'Esta copia de ThrottleIQ no se instaló desde Google Play (por ejemplo, es un APK que descargaste o compilaste), así que no puede conectarse al servidor. Instálala desde Google Play o échale un vistazo en modo demo.';

  @override
  String get sideloadBlockedPlayAction => 'Abrir Play Store';

  @override
  String get sideloadBlockedTesting =>
      '¿Google Play no está disponible en tu dispositivo? Escríbenos por WhatsApp (01327045005) y te ayudamos.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Escribir por WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Probar modo demo';

  @override
  String get reauthRequiredTitle => 'Confirma tu identidad';

  @override
  String get reauthRequiredBody =>
      'Por tu seguridad, confirma tu contraseña para eliminar tu cuenta.';

  @override
  String get reauthWrongPassword => 'Esa contraseña es incorrecta.';

  @override
  String get reauthFailed =>
      'No se pudo confirmar tu identidad. La cuenta no se eliminó.';

  @override
  String get navGarageLabel => 'Garaje';

  @override
  String get archiveAlsoDelete => 'Eliminar también (opcional):';

  @override
  String get archiveOptSharedRides => 'Viajes compartidos';

  @override
  String get archiveOptSharedRidesHint =>
      'Quita los viajes de esta moto del feed de la comunidad.';

  @override
  String get archiveOptMiles => 'Kilómetros calculados';

  @override
  String get archiveOptMilesHint =>
      'Pone a cero la distancia y el contador de viajes de esta moto. Los viajes siguen en tu historial.';

  @override
  String get archiveOptServiceLogs => 'Registros de servicio';

  @override
  String get archiveOptServiceLogsHint =>
      'Elimina el historial de mantenimiento de esta moto.';

  @override
  String get archiveOptPhotos => 'Fotos';

  @override
  String get archiveOptPhotosHint =>
      'Quita la foto de la moto y los recibos de servicio.';

  @override
  String get archiveBikeConfirm => 'Archivar moto';

  @override
  String get bikeArchivedTitle => 'Moto archivada';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike está archivada. El $date, dentro de tres meses, la moto y todos sus viajes y registros se eliminarán para siempre. Hasta entonces puedes desarchivarla, descargar una copia de sus datos o eliminarla ya.';
  }

  @override
  String get downloadLocalCopy => 'Descargar una copia local';

  @override
  String get deleteNowAction => 'Eliminar ahora';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
      zero: 'menos de un día',
    );
    return 'Se elimina en $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'No se pudo exportar: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'No se pudieron quitar los viajes compartidos, así que la moto no se archivó. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get badgeHowToEarn => 'Cómo conseguirla';

  @override
  String badgeEarnedOn(String date) {
    return 'Conseguida el $date';
  }

  @override
  String get badgeEarnedStatus => 'Conseguida';

  @override
  String get badgeLockedStatus => 'Bloqueada';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'Faltan $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Compartir';

  @override
  String badgeShareText(String badge) {
    return 'Conseguí la insignia $badge en ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Toca para ver detalles';

  @override
  String tourStepCounter(int current, int total) {
    return 'Paso $current de $total';
  }

  @override
  String get tourBack => 'Atrás';

  @override
  String get tourNext => 'Siguiente';

  @override
  String get tourFinish => 'Empezar a rodar';

  @override
  String get tourShowMeLive => 'Ver la pantalla';

  @override
  String get tourRecordTitle => 'Preparados, listos, a rodar';

  @override
  String get tourRecordSubtitle =>
      'La pestaña Grabar es tu punto de partida: elige moto, elige cómo ruedas y sal.';

  @override
  String get tourRecordBikeTitle => 'Tu moto activa';

  @override
  String get tourRecordBikeBody =>
      'El viaje cuenta para la moto de la tarjeta de arriba. Tócala para cambiar de moto.';

  @override
  String get tourRecordModeTitle => 'Solo o en grupo';

  @override
  String get tourRecordModeBody =>
      'Rueda por tu cuenta, o inicia una salida en grupo e invita amigos o comparte un código.';

  @override
  String get tourRecordStartTitle => 'Mantén para iniciar';

  @override
  String get tourRecordStartBody =>
      'Mantén presionado el anillo de inicio; así un toque sin querer nunca inicia un viaje.';

  @override
  String get tourCockpitTitle => 'Tu panel en vivo';

  @override
  String get tourCockpitSubtitle =>
      'Al empezar, un panel que se lee de un vistazo ocupa toda la pantalla.';

  @override
  String get tourCockpitLocation => 'Grabar › Iniciar viaje';

  @override
  String get tourCockpitGaugesTitle => 'La velocidad, de un vistazo';

  @override
  String get tourCockpitGaugesBody =>
      'Velocidad en grande, distancia y velocidad promedio, legibles desde un soporte en el manillar. Pausa, reanuda o termina cuando quieras.';

  @override
  String get tourCockpitShareTitle => 'Comparte tu ubicación en tiempo real';

  @override
  String get tourCockpitShareBody =>
      'Envía a tu familia un enlace en vivo para que siga tu viaje. Se detiene cuando termina el viaje.';

  @override
  String get tourCockpitSafetyTitle => 'Alertas en ruta';

  @override
  String get tourCockpitSafetyBody =>
      'Recibe avisos por exceso de velocidad, frenadas bruscas y fatiga. ThrottleIQ todavía no detecta accidentes ni contacta a nadie por ti.';

  @override
  String get tourAutoTitle => 'Detección automática';

  @override
  String get tourAutoSubtitle =>
      '¿Olvidaste iniciar? ThrottleIQ puede detectar tus viajes y registrarlos por ti.';

  @override
  String get tourAutoLocation => 'Garaje › Ajustes';

  @override
  String get tourAutoDetectTitle => 'Actívala una vez';

  @override
  String get tourAutoDetectBody =>
      'Activa \"Detectar viajes automáticamente\" en Ajustes y la grabación empieza sola cuando sales a rodar.';

  @override
  String get tourAutoFilterTitle => 'Omite trayectos cortos';

  @override
  String get tourAutoFilterBody =>
      'Las caminatas y los trayectos muy cortos se omiten. Un viaje en autobús o en auto aún puede quedar grabado: elimínalo y su distancia se resta de tu moto.';

  @override
  String get tourAutoHistoryTitle => 'Revisa lo detectado';

  @override
  String get tourAutoHistoryBody =>
      'Los viajes detectados aparecen en tu lista de Viajes. Abre uno para revisarlo o eliminarlo.';

  @override
  String get tourRidesTitle => 'Tu forma de rodar, en números';

  @override
  String get tourRidesSubtitle =>
      'La pestaña Viajes convierte cada salida en tendencias, puntuación e insignias.';

  @override
  String get tourRidesScoreTitle => 'Puntuación y rango';

  @override
  String get tourRidesScoreBody =>
      'Tu puntuación muestra con qué suavidad conduces. Tu rango crece con la distancia que recorres.';

  @override
  String get tourRidesChartsTitle => 'Gráficos de tendencias';

  @override
  String get tourRidesChartsBody =>
      'Abre la pestaña Análisis para ver distancia y velocidad a lo largo del tiempo. En Historial, abre Todos los viajes para ordenarlos y ver el resumen de cualquiera.';

  @override
  String get tourRidesBadgesTitle => 'Insignias';

  @override
  String get tourRidesBadgesBody =>
      'Toca tu foto junto a Tu recorrido para abrir tu perfil. Ahí están tus insignias; toca cualquiera para ver qué hace falta para desbloquearla.';

  @override
  String get tourGarageTitle => 'Tu garaje';

  @override
  String get tourGarageSubtitle =>
      'Todas tus motos, cada una con sus viajes, su distancia y su historial de servicio.';

  @override
  String get tourGarageActiveTitle => 'Elige la moto activa';

  @override
  String get tourGarageActiveBody =>
      'Los viajes y kilómetros nuevos van a la moto activa. Cámbiala cuando quieras.';

  @override
  String get tourGarageDetailTitle => 'La página de tu moto';

  @override
  String get tourGarageDetailBody =>
      'Toca una moto para abrir su página de mantenimiento: revisiones, gasolina y viajes. Edita su foto y sus datos desde el menú ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Archiva motos antiguas';

  @override
  String get tourGarageArchiveBody =>
      '¿Vendiste una moto? Archívala. Se queda en Motos archivadas durante 90 días, y hasta entonces puedes desarchivarla.';

  @override
  String get tourMaintenanceTitle => 'Mantenimiento al día';

  @override
  String get tourMaintenanceSubtitle =>
      'Recordatorios de mantenimiento según los kilómetros que de verdad ruedas.';

  @override
  String get tourMaintenanceLocation => 'Garaje › Mantenimiento';

  @override
  String get tourMaintenanceDueTitle => 'Lo que toca, de un vistazo';

  @override
  String get tourMaintenanceDueBody =>
      'Aceite, cadena, frenos y más, cada uno con una cuenta atrás de colores hasta su próximo servicio.';

  @override
  String get tourMaintenanceOdoTitle => 'Sincroniza el odómetro';

  @override
  String get tourMaintenanceOdoBody =>
      'Escribe de vez en cuando la lectura real del odómetro para que todas las cuentas atrás sean precisas.';

  @override
  String get tourMaintenanceLogTitle => 'Registra un servicio';

  @override
  String get tourMaintenanceLogBody =>
      'Anota lo que se hizo y la cuenta atrás vuelve a empezar.';

  @override
  String get tourPlacesTitle => 'Lugares para motociclistas';

  @override
  String get tourPlacesSubtitle =>
      'Gasolina, talleres, repuestos y puntos de encuentro cerca de ti, en mapa o en lista.';

  @override
  String get tourPlacesMapTitle => 'Mapa y filtros';

  @override
  String get tourPlacesMapBody =>
      'Filtra por categoría, cambia entre mapa y lista, y mira cómo llegar a cualquier lugar.';

  @override
  String get tourPlacesSavedTitle => 'Lugares guardados';

  @override
  String get tourPlacesSavedBody =>
      'Toca Guardados, junto a Todos, para ver los lugares que marcaste. Funcionan sin conexión.';

  @override
  String get tourPlacesAddTitle => 'Agrega un lugar';

  @override
  String get tourPlacesAddBody =>
      '¿Conoces a un buen mecánico? Agrégalo y valora lugares para ayudar a otros motociclistas.';

  @override
  String get tourSocialTitle => 'Rueda en compañía';

  @override
  String get tourSocialSubtitle =>
      'Comparte viajes, encuentra motociclistas y habla de motos, todo en un solo sitio.';

  @override
  String get tourSocialFeedTitle => 'Feed de viajes y personas';

  @override
  String get tourSocialFeedBody =>
      'Mira viajes compartidos, encuentra a quién seguir y envía mensajes directos.';

  @override
  String get tourSocialForumsTitle => 'Foros';

  @override
  String get tourSocialForumsBody =>
      'Foros por modelo para hablar de modificaciones, problemas y encuentros.';

  @override
  String get tourSocialGroupTitle => 'Salidas en grupo';

  @override
  String get tourSocialGroupBody =>
      'Rueda con tu grupo en un mapa en vivo y pulsa para hablar con todos.';

  @override
  String get tourProfileTitle => 'Tu perfil de motociclista';

  @override
  String get tourProfileSubtitle =>
      'Tu página pública: estadísticas, garaje, seguidores y a quién sigues.';

  @override
  String get tourProfileLocation => 'Garaje › Ver perfil';

  @override
  String get tourProfileQrTitle => 'Seguir por QR';

  @override
  String get tourProfileQrBody =>
      'Muestra tu código QR para que alguien con quien ruedas te siga con un escaneo, o escanea el suyo.';

  @override
  String get tourProfilePrivacyTitle => 'Tú decides quién ve qué';

  @override
  String get tourProfilePrivacyBody =>
      'En Editar perfil, decide quién puede ver tu perfil y tus motos.';

  @override
  String get tourProfileSafeQrTitle => 'Tarjeta médica SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'En Ajustes, prepara una tarjeta escaneable con tu grupo sanguíneo y tus contactos de emergencia para quienes te atiendan primero.';

  @override
  String get tourForumsFindTitle => 'Encuentra el foro de tu moto';

  @override
  String get tourForumsFindBody =>
      'Primero salen las publicaciones recientes. Baja un poco para ver el foro de tu moto, Marcas y los tablones por tema, o busca por moto o tema.';

  @override
  String get tourForumsAskTitle => 'Pregunta y responde';

  @override
  String get tourForumsAskBody =>
      'Toca Publicar para preguntar por un problema o compartir una guía DIY o una reseña de equipo. La respuesta que lo arregló se marca como solución.';

  @override
  String get tourForumsBikeTitle => 'Muestra tu moto';

  @override
  String get tourForumsBikeBody =>
      'Adjunta tu moto o un registro de mantenimiento a una publicación, para que los demás sepan exactamente qué moto llevas.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Todas tus motos, cada una con su odómetro y su historial de servicio.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Mantenimiento se abre con la moto activa. Cámbiala cuando quieras.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Toca una moto para abrir su página de mantenimiento: revisiones y gasolina. Edita su foto y sus datos desde el menú ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Tu página pública: estadísticas y garaje.';

  @override
  String get fuelTitle => 'Gasolina';

  @override
  String get fuelLogTitle => 'Registro de gasolina';

  @override
  String get fuelAddTitle => 'Registrar carga';

  @override
  String get fuelEditTitle => 'Editar carga';

  @override
  String get fuelLitersLabel => 'Litros';

  @override
  String get fuelGallonsLabel => 'Galones';

  @override
  String get fuelKmAgoLabel => '¿Hace cuántos km cargaste? (opcional)';

  @override
  String get fuelMilesAgoLabel => '¿Hace cuántas millas cargaste? (opcional)';

  @override
  String get fuelKmAgoHint =>
      '¿Se te olvidó registrarla? Escribe los km rodados desde entonces y el odómetro se retrasa esa distancia.';

  @override
  String get fuelMilesAgoHint =>
      '¿Se te olvidó registrarla? Escribe las millas rodadas desde entonces y el odómetro se retrasa esa distancia.';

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
    return '$item en $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: $when de atraso';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item: toca ya';
  }

  @override
  String get widgetServiceFallback => 'Servicio';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Aún no hay datos';

  @override
  String get widgetNoServiceData => 'Aún no hay datos de servicio';

  @override
  String get widgetNoBike => 'Aún no hay moto';

  @override
  String get widgetNoFuelData => 'Aún no hay cargas';

  @override
  String widgetStreakDays(int count) {
    return 'Racha: $count d';
  }

  @override
  String get fuelTotalCostLabel => 'Total pagado';

  @override
  String get fuelPricePerLiterLabel => 'Precio por litro';

  @override
  String get fuelPriceHint =>
      'Escribe dos de estos: litros, total pagado y precio por litro. El tercero se calcula.';

  @override
  String get fuelPriceHintGallons =>
      'Escribe dos de estos: galones, total pagado y precio por galón. El tercero se calcula.';

  @override
  String get fuelFullTankLabel => 'Tanque lleno';

  @override
  String fuelFullTankHint(String unit) {
    return 'Hace falta para calcular $unit. Desactívalo si fue una carga parcial.';
  }

  @override
  String get fuelStationLabel => 'Gasolinera (opcional)';

  @override
  String get fuelSave => 'Guardar carga';

  @override
  String get fuelSaved => 'Carga guardada';

  @override
  String get fuelUpdated => 'Carga actualizada';

  @override
  String get fuelSaveFailed =>
      'No se pudo guardar la carga. Inténtalo de nuevo.';

  @override
  String get fuelDeleteTitle => '¿Eliminar esta carga?';

  @override
  String get fuelDeleteBody =>
      'Se eliminará de este teléfono y de tu copia de seguridad.';

  @override
  String get fuelDeleted => 'Carga eliminada';

  @override
  String get fuelMoneyRequired => 'Escribe el total o el precio por litro';

  @override
  String get fuelMoneyRequiredGallons =>
      'Escribe el total o el precio por galón';

  @override
  String get fuelOdometerBelowEarlier =>
      'Menor que el odómetro de una carga anterior';

  @override
  String get visitOdometerBelowEarlier =>
      'Menor que la lectura de una visita anterior. Si se cambió el odómetro, puedes guardar igualmente.';

  @override
  String get fuelOdometerAboveLater =>
      'Mayor que el odómetro de una carga posterior';

  @override
  String get fuelEmptyTitle => 'Aún no hay cargas registradas';

  @override
  String fuelEmptyBody(String unit) {
    return 'Registra cada carga para ver tus $unit reales y tu gasto en gasolina.';
  }

  @override
  String get fuelPartial => 'Parcial';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit promedio';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Últimos $unit';
  }

  @override
  String get fuelTotalSpent => 'Gasto en gasolina';

  @override
  String get fuelTotalLiters => 'Litros';

  @override
  String fuelCostPerKm(String unit) {
    return 'Gasto por $unit';
  }

  @override
  String get fuelAvgPrice => 'Precio prom./L';

  @override
  String get fuelAvgPriceGallon => 'Precio prom./gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cargas',
      one: '1 carga',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'Los $unit aparecen después de dos cargas con tanque lleno.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Aún no hay cargas. Registra una para seguir tus $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Prom. $efficiency $unit · última carga $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Última carga $date';
  }

  @override
  String get archiveOptFuelLogs => 'Registros de gasolina';

  @override
  String get archiveOptFuelLogsHint =>
      'Elimina el historial de cargas de esta moto.';

  @override
  String get chartFuelSpend => 'Gasto en gasolina por mes';

  @override
  String get chartFuelEfficiency => 'Rendimiento de gasolina';

  @override
  String get chartFuelCostPerKm => 'Gasto de gasolina por km';

  @override
  String get chartFuelGallons => 'Galones por mes';

  @override
  String get chartFuelLiters => 'Litros por mes';

  @override
  String get fuelChartEmptyHint => 'Registra cargas de gasolina para ver esto';

  @override
  String get analyticsColMonth => 'Mes';

  @override
  String get analyticsColFillUps => 'Cargas';

  @override
  String get analyticsColDistance => 'Distancia';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Tu máximo fue $value en $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tramos de tanque lleno',
      one: '1 tramo de tanque lleno',
    );
    return 'Promedio de $value en $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Registra dos cargas con tanque lleno para medir esto.';

  @override
  String get oemGuideTitle => 'Que no se corte la grabación';

  @override
  String oemGuideIntro(String brand) {
    return 'Los teléfonos $brand cierran apps en segundo plano para ahorrar batería, y eso puede cortar un viaje. Cambia estos tres ajustes una sola vez.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Activa el Inicio automático (también llamado Autoinicio o Inicio en segundo plano) para ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Abrir ajustes de Inicio automático';

  @override
  String get oemGuideStepBattery =>
      'En la información de la app ThrottleIQ, pon Batería en \"Sin restricciones\" o \"Permitir actividad en segundo plano\".';

  @override
  String get oemGuideStepLock =>
      'En las apps recientes, bloquea ThrottleIQ (mantén presionada su tarjeta o deslízala hacia abajo) para que no se cierre al borrarlas.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Guía paso a paso para teléfonos $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '¿Se cortan los viajes en tu $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Los teléfonos $brand pueden cerrar ThrottleIQ a mitad del viaje para ahorrar batería. Tres ajustes lo evitan, y se tarda un minuto.';
  }

  @override
  String get oemGuideShowMe => 'Ver cómo';

  @override
  String get oemGuideStepSleepingApps =>
      'En Batería (Cuidado del dispositivo) → Límites de uso en segundo plano, quita ThrottleIQ de Aplicaciones en suspensión y de Aplicaciones en suspensión profunda.';

  @override
  String get oemGuideOpenBatterySettings => 'Abrir ajustes de batería';

  @override
  String get oemGuideSettingsTitle => '¿Se cortan los viajes?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Ajustes de batería para que los teléfonos $brand sigan grabando';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Algunos teléfonos cierran apps en segundo plano para ahorrar batería, y eso puede cortar un viaje. Si te sigue pasando, cambia estos tres ajustes una sola vez.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Guías paso a paso para otros teléfonos';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Ajustes de batería para que tu teléfono siga grabando';

  @override
  String get yourThrottleIqSection => 'Tu ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Quédate solo con lo que usas. Al desactivar algo, se oculta y deja de recopilar datos. No se elimina nada, así que puedes volver a activarlo cuando quieras.';

  @override
  String get communityFieldLabel => 'Comunidad';

  @override
  String get communityFullLabel => 'Todo';

  @override
  String get communityFullDescription => 'Viajes, motociclistas y foros';

  @override
  String get communityForumsLabel => 'Solo foros';

  @override
  String get communityForumsDescription => 'Sin feed ni personas';

  @override
  String get communityOffLabel => 'Nada';

  @override
  String get communityOffDescription => 'Sin comunidad';

  @override
  String get placesModuleTitle => 'Lugares y rutas';

  @override
  String get placesModuleSubtitle =>
      'Gasolina, mecánicos, controles policiales y rutas guardadas';

  @override
  String get rideTrackingModuleTitle => 'Registro de viajes';

  @override
  String get rideTrackingModuleSubtitle =>
      'Grabación, análisis de viajes y odómetro automático. Usa tu ubicación.';

  @override
  String get moduleKeepOnAction => 'Dejar activado';

  @override
  String get moduleTurnOffAction => 'Desactivar';

  @override
  String get communityForumsOnlyWarningTitle =>
      '¿Ocultar viajes y motociclistas?';

  @override
  String get communityForumsOnlyWarningBody =>
      'No verás los viajes que otros comparten, y no podrás seguir a nadie, enviar mensajes ni hacer salidas en grupo. Quienes ruedan por los mismos caminos suelen ser los primeros en avisar de una vía cortada.';

  @override
  String get communityOffWarningTitle => '¿Desactivar la comunidad?';

  @override
  String get communityOffWarningBody =>
      'También te quedarás sin los foros, donde dueños de tu misma moto responden preguntas y comparten arreglos. Lo que ya publicaste se queda publicado.';

  @override
  String get placesOffWarningTitle => '¿Desactivar Lugares?';

  @override
  String get placesOffWarningBody =>
      'No verás los lugares agregados por motociclistas o de OpenStreetMap (gasolineras, mecánicos, controles policiales, cámaras de velocidad) ni tus rutas guardadas.';

  @override
  String get rideTrackingOffWarningTitle =>
      '¿Desactivar el registro de viajes?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ dejará de usar tu ubicación. Se desactivan la grabación de viajes, los análisis y la detección de viajes, y los recordatorios de mantenimiento solo podrán usar las lecturas del odómetro que escribas. Tus viajes anteriores se conservan.';

  @override
  String get rideTrackingOffDuringRide =>
      'Termina tu viaje antes de desactivar el registro de viajes.';

  @override
  String get modulesUpdatedSnack =>
      'Listo. Tus pestañas ahora muestran solo lo que usas.';

  @override
  String get simpleRidesWeekTitle => 'Últimos 7 días';

  @override
  String get simpleRidesListTitle => 'Tus viajes';

  @override
  String get simpleRidesFuel => 'Gasto en gasolina (estimado)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Kilómetros recorridos cada día, últimos 7 días: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Gasolina: unos $amount';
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
  String get simpleRidesEmptyTitle => 'Aún no hay viajes';

  @override
  String get simpleRidesEmptyBody =>
      'Inicia un viaje y aparecerá aquí con su distancia, su tiempo y su gasto en gasolina.';

  @override
  String get simpleRidesStartRide => 'INICIAR VIAJE';

  @override
  String get simpleRidesNoBikeTitle => 'Primero agrega tu moto';

  @override
  String get simpleRidesNoBikeBody =>
      'Los viajes se guardan en tu moto, así que agrégala para empezar.';

  @override
  String get simpleRidesAddBike => 'Agregar moto';

  @override
  String get simpleRidesDistance => 'Distancia';

  @override
  String get simpleRidesTime => 'Tiempo';

  @override
  String get simpleRidesTopSpeed => 'Velocidad máxima';

  @override
  String get simpleRidesAvgSpeed => 'Velocidad promedio';

  @override
  String get simpleRidesNotFound => 'Este viaje no está en este teléfono.';

  @override
  String get simpleBikeChecksTitle => 'Mantenimiento';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Hecho';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count revisiones están bien',
      one: '1 revisión está bien',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Aún no hay revisiones configuradas. Dinos cuándo se hizo cada una por última vez y te las recordaremos.';

  @override
  String get simpleBikeSetupAction => 'Configurar mantenimiento';

  @override
  String get simpleBikeFuelTitle => 'Historial de gasolina';

  @override
  String get simpleBikeFuelEmpty => 'Aún no hay cargas.';

  @override
  String get simpleBikeAddFuel => 'Agregar gasolina';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Buscar cerca';

  @override
  String get simpleBikeNearbyAction =>
      'Buscar gasolina y mecánicos cerca de mí';

  @override
  String get simpleBikeNearbyFuel => 'Gasolineras';

  @override
  String get simpleBikeNearbyGarage => 'Mecánicos';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'No se encontró nada a menos de $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'a $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Primero agrega tu moto';

  @override
  String get simpleBikeNoBikeBody =>
      'Aquí aparecen sus revisiones, su gasolina y sus papeles.';

  @override
  String get simpleBikeAddBike => 'Agregar moto';

  @override
  String get simpleModeTitle => 'Modo simple';

  @override
  String get simpleModeSubtitle =>
      'Solo lo básico: botones grandes y números claros. Desactívalo cuando quieras para recuperar todo.';

  @override
  String get simpleModeOnTitle => '¿Cambiar al Modo simple?';

  @override
  String get simpleModeOnBody =>
      'Verás solo lo básico. Los foros, el chat, el feed de viajes, Lugares, las rutas y las estadísticas detalladas se ocultan, no se eliminan. Desactívalo cuando quieras en Ajustes para recuperarlos.';

  @override
  String get simpleModeOnAction => 'Cambiar a simple';

  @override
  String get simpleModeNavHome => 'Inicio';

  @override
  String get simpleModeNavBike => 'Moto';

  @override
  String get simpleModeOffSnack => 'La app completa está de vuelta.';

  @override
  String get simpleModeCommunityPeople =>
      'El Modo simple conserva Personas: encuentra motociclistas y síguelos. Los foros, el chat y el feed de viajes están ocultos.';

  @override
  String get simpleModeCommunityHidden =>
      'La comunidad está oculta en el Modo simple.';

  @override
  String get simpleHomeOpenRide => 'Viaje en curso: ábrelo';

  @override
  String get simpleHomeNoBike =>
      'Agrega tu moto para ver tus viajes, gasolina y servicio en un solo lugar.';

  @override
  String get simpleHomeNoFuel =>
      'Aún no hay gasolina registrada. Agrega tu próxima carga para ver lo que gastas y tu rendimiento.';

  @override
  String get simpleHomeThisMonth => 'Este mes';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit recorridos';
  }

  @override
  String get simpleHomeFuelSpent => 'gastados en gasolina';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Rendimiento $kmpl $unit · bueno';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Rendimiento $kmpl $unit · normal';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Rendimiento $kmpl $unit · más bajo de lo habitual';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Lo habitual: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Rendimiento: aún faltan datos. Llena el tanque dos veces para verlo.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Rendimiento $kmpl $unit · un tanque lleno más para valorarlo';
  }

  @override
  String get simpleHomeHelp => 'Emergencia';

  @override
  String get simpleHomeHelpTitle => 'Emergencia';

  @override
  String get simpleHomeHelpBody =>
      'Llama a un familiar o mándale un mensaje con tu ubicación. No se envía nada hasta que presiones enviar en tu app de mensajes.';

  @override
  String get simpleHomeSendLocation => 'Enviar mi ubicación';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Necesito ayuda. Estoy aquí: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'No se pudo obtener tu ubicación. Comprueba que la ubicación esté activada e inténtalo de nuevo.';

  @override
  String get simpleHomeSmsFailed => 'No se pudo abrir tu app de mensajes.';

  @override
  String get simpleHomeNoContacts =>
      'Aún no has agregado un contacto familiar.';

  @override
  String get simpleHomeAddContact => 'Agregar un contacto familiar';

  @override
  String get simpleHomeContactsFailed =>
      'No se pudieron cargar tus contactos familiares. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get manualOdometerHint =>
      'Los viajes no se registran, así que actualízalo de vez en cuando para que los recordatorios de mantenimiento sean precisos.';

  @override
  String get phonePlacementLabel => 'Teléfono';

  @override
  String get phonePlacementMount => 'En soporte';

  @override
  String get phonePlacementPocket => 'En el bolsillo';

  @override
  String get phonePlacementBag => 'En la mochila';

  @override
  String get phonePlacementHint =>
      'Ayuda a la app a distinguir una caída de un bache.';

  @override
  String impactQuestionTitle(String time) {
    return 'Posible caída a las $time';
  }

  @override
  String get impactQuestionBody =>
      'Tu teléfono notó un golpe fuerte y luego dejó de moverse. ¿Te caíste?';

  @override
  String get impactAnswerYes => 'Sí, me caí';

  @override
  String get impactAnswerPhoneFell => 'No, se cayó el teléfono';

  @override
  String get impactAnswerBump => 'No, solo fue un bache';

  @override
  String get impactAnswerJump => 'No, un salto o aterrizaje';

  @override
  String get rideTerrainOffRoad => 'Off-road';

  @override
  String get rideTerrainTooltip =>
      'Modo off-road: los aterrizajes de los saltos no se marcan como caídas';

  @override
  String get impactAnswerHardStop => 'No, frené fuerte';

  @override
  String get impactAnswerUnsure => 'No lo sé';

  @override
  String get impactFollowUpTitle =>
      'Menos mal que estás bien. Dos preguntas rápidas ayudan a la app a aprender:';

  @override
  String get impactSeverityLabel => '¿Qué tan grave fue?';

  @override
  String get impactSeverityNone => 'Sin lesiones';

  @override
  String get impactSeverityMinor => 'Lesión leve';

  @override
  String get impactSeverityMedical => 'Necesité atención médica';

  @override
  String get impactSurfaceLabel => 'Tipo de suelo';

  @override
  String get surfacePaved => 'Asfalto';

  @override
  String get surfaceBroken => 'Vía en mal estado';

  @override
  String get surfaceDirt => 'Tierra';

  @override
  String get surfaceGravel => 'Grava';

  @override
  String get surfaceWet => 'Mojado';

  @override
  String get surfaceRailCrossing => 'Cruce de tren';

  @override
  String get surfaceSpeedBump => 'Tope o badén';

  @override
  String get impactSaveAnswer => 'Guardar';

  @override
  String get impactThanks => 'Gracias, eso ayuda.';

  @override
  String get reportCrashAction => 'Informar de un accidente o caída';

  @override
  String get reportCrashTitle => '¿Cuándo ocurrió?';

  @override
  String get reportCrashBody =>
      'Desliza hasta el momento en que te caíste. Ayuda a la app a aprender de las caídas que no detectó.';

  @override
  String get reportCrashSaved => 'Registrado. Gracias.';

  @override
  String get crashResearchTitle => 'Ayuda a mejorar la detección de accidentes';

  @override
  String get crashResearchDesc =>
      'Comparte tus respuestas sobre caídas y las lecturas de los sensores en torno a ellas, sin tu nombre ni tu ubicación exacta (solo una zona de ~1 km). Desactivado de forma predeterminada.';

  @override
  String get editRide => 'Editar viaje';

  @override
  String get seeMore => 'Ver más';

  @override
  String get deleteRide => 'Eliminar viaje';

  @override
  String get deleteSharedPostBody =>
      'Esto elimina solo la publicación compartida. Los datos de tu viaje siguen en tu historial.\n\nPara eliminar todo lo de este viaje, ve a Viajes → Historial → ese viaje → Eliminar.';

  @override
  String get deleteRideConfirmTitle => '¿Eliminar este viaje?';

  @override
  String get deleteRideConfirmBody =>
      'Esto elimina para siempre el viaje, su ruta y sus estadísticas de tu historial. Si tiene una publicación compartida, también se elimina. No se puede deshacer.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'No se pudieron guardar los cambios: $e';
  }

  @override
  String get rideActionsTooltip => 'Acciones del viaje';

  @override
  String get copCheckpointHere => 'Control policial aquí';

  @override
  String get parkingPinHere => 'Pin de estacionamiento';

  @override
  String get batterySaver => 'Ahorro de batería';

  @override
  String get minimizeRide => 'Minimizar';

  @override
  String get checkpointExpiresInDay => 'Caduca en 24 h';

  @override
  String get checkpointPermanent => 'Permanente';

  @override
  String get checkpointSaved => 'Control guardado';

  @override
  String get checkpointSaveFailed => 'No se pudo guardar el control';

  @override
  String get noGpsFixYet => 'Aún no hay señal GPS';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Grabando viaje · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Viaje en pausa · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Cómo llegar a la moto';

  @override
  String placeReportedAt(String time) {
    return 'Avisado $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'caduca en $hours h';
  }

  @override
  String get placeReportExpired => 'caducado';

  @override
  String get placesCacheTitle => 'Lugares sin conexión';

  @override
  String get placesCacheSubtitle =>
      'Gasolineras, talleres y otros lugares guardados en este teléfono durante tus viajes, para que carguen sin datos.';

  @override
  String get placesCacheClear => 'Borrar';

  @override
  String get placesCacheCleared => 'Lugares guardados borrados';

  @override
  String get placesCacheClearFailed =>
      'No se pudieron borrar los lugares guardados';

  @override
  String get forumShare => 'Compartir';

  @override
  String get forumShareToGroupsTitle => 'Compartir en grupos';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Cada publicación aparece en Todos los motociclistas. También puedes elegir hasta $max grupos.';
  }

  @override
  String get allRidersGroup => 'Todos los motociclistas';

  @override
  String get allRidersGroupSubtitle =>
      'Todas las publicaciones de todos los grupos';

  @override
  String get noticeBoard => 'Tablón de anuncios de ThrottleIQ';

  @override
  String get noticeBoardSubtitle =>
      'Novedades oficiales del equipo de ThrottleIQ';

  @override
  String get pinnedNotice => 'Anuncio fijado';

  @override
  String get waitingToUpload => 'Pendiente de subir';

  @override
  String get forumShareYourGroups => 'Tus grupos';

  @override
  String forumShareCount(int count, int max) {
    return '$count de $max grupos';
  }

  @override
  String get advancedSettingsTitle => 'Avanzado';

  @override
  String get advancedSettingsSubtitle =>
      'Partes de la app, datos sin conexión, investigación y el retrovisor Indriyo';

  @override
  String get indriyoSection => 'Retrovisor Indriyo';

  @override
  String get indriyoDescription =>
      'Vincula la cámara trasera Indriyo para tener un retrovisor mientras ruedas. No da alertas.';

  @override
  String get indriyoEnableTitle => 'Usar Indriyo';

  @override
  String get indriyoEnableSubtitle =>
      'Agrega un botón de retrovisor a la pantalla del viaje';

  @override
  String get indriyoPairingSteps =>
      '1. Enciende la cámara Indriyo.\n2. Conéctate a su Wi-Fi en los ajustes de Wi-Fi de tu teléfono.\n3. Toca Probar conexión.';

  @override
  String get indriyoStreamUrlLabel => 'Dirección de video de la cámara';

  @override
  String get indriyoTestConnection => 'Probar conexión';

  @override
  String get indriyoTesting => 'Probando…';

  @override
  String get indriyoConnected => 'Cámara encontrada. Indriyo está vinculada.';

  @override
  String get indriyoNotConnected =>
      'No se pudo conectar con la cámara. Comprueba que estés en su Wi-Fi y que la dirección sea correcta.';

  @override
  String get indriyoInvalidUrl =>
      'Escribe una dirección que empiece por http:// o https://';

  @override
  String get indriyoSimulationTitle => 'Modo demo';

  @override
  String get indriyoSimulationSubtitle =>
      'Muestra tráfico y alertas inventados en lugar de la cámara. Solo sirve para probar el retrovisor.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Gasto de gasolina por milla';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Puedes agregar hasta $max contactos de emergencia. Quita uno para agregar otro.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, salida en grupo en vivo, $count rodando. Abrir';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '¿Unirte a la salida de $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Al unirte, compartes tu ubicación en tiempo real con $name y con todos los demás de esta salida mientras el mapa del grupo esté abierto. Únete solo con motociclistas que conozcas. También empieza a grabarse tu propio viaje.';
  }

  @override
  String get groupRideShareLocationTitle =>
      '¿Compartir tu ubicación en tiempo real?';

  @override
  String get groupRideShareLocationBody =>
      'Todos en esta salida, incluido quien la organiza, verán dónde estás mientras este mapa esté abierto. Si no la compartes, aún puedes ver al grupo.';

  @override
  String get groupRideNotSharingLocation =>
      'No estás compartiendo tu ubicación, así que el grupo no puede verte. Tú sí puedes verlos.';

  @override
  String followLinkConfirmTitle(String name) {
    return '¿Seguir a $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Sigue solo a motociclistas que conozcas. Si te siguen también, podrán ver los viajes y datos del perfil que compartes con seguidores mutuos.';

  @override
  String get followLinkUnavailable =>
      'No se pudo cargar el perfil de este motociclista, así que no se siguió a nadie. Revisa tu conexión o encuéntralo con la búsqueda.';

  @override
  String get maintRecordsTitle => 'Historial, gastos y papeles';

  @override
  String get themeSection => 'Tema';

  @override
  String get themeDescription =>
      'Colores, tipografía y esquinas de toda la app.';

  @override
  String get themeDarkClassicLabel => 'Clásico oscuro';

  @override
  String get themeNeoWhiteLabel => 'Neo claro';

  @override
  String get themeNeoDarkLabel => 'Neo oscuro';

  @override
  String get themeRetroWhiteLabel => 'Retro claro';

  @override
  String get themeWhiteEditorialLabel => 'Editorial claro';

  @override
  String get batchExportTitle => 'Exportar viajes en lote';

  @override
  String get batchExportSubtitle =>
      'Muchos viajes en un GPX y un JSON, para hojas de cálculo o IA';

  @override
  String get batchExportAllBikes => 'Todas las motos';

  @override
  String get batchExportAnyDate => 'Cualquier fecha';

  @override
  String get batchExportMinKm => 'Km mín.';

  @override
  String get batchExportMaxKm => 'Km máx.';

  @override
  String get batchExportAction => 'Exportar';

  @override
  String get batchExportNoRides =>
      'Ningún viaje terminado coincide con estos filtros';

  @override
  String get forumsFeedEmpty =>
      'Aún no hay publicaciones. ¡Toca Publicar para empezar!';

  @override
  String get boardBrands => 'Marcas';

  @override
  String get forumPostButton => 'Publicar';

  @override
  String get forumPostTypeOthers => 'Otros';

  @override
  String get forumTopicSearchHint => 'Busca temas, p. ej. Yamaha o aceite';

  @override
  String get forumSuggested => 'Sugerencias';

  @override
  String get forumEveryPostInFeed =>
      'Todas las publicaciones salen en el feed de Foros, con o sin tema.';

  @override
  String forumTopicsLabel(int max) {
    return 'Temas (hasta $max)';
  }

  @override
  String get goalsTitle => '¿Qué quieres de ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Elige lo que necesitas. Puedes activar el resto más adelante.';

  @override
  String get goalTracking => 'Registrar mis viajes';

  @override
  String get goalTrackingDesc =>
      'Registro automático, estadísticas y consejos para conducir mejor';

  @override
  String get goalMaintenance => 'Mantenimiento y gastos de uso';

  @override
  String get goalMaintenanceDesc =>
      'Recordatorios de mantenimiento, gasolina y gasto diario';

  @override
  String get goalFamily => 'Compartir viajes en vivo con la familia';

  @override
  String get goalFamilyDesc =>
      'Pon una contraseña en Ajustes > Avanzado para tener un enlace que muestra dónde estás';

  @override
  String get goalConnect => 'Conectar con motociclistas';

  @override
  String get goalConnectDesc => 'Feed de viajes, chat y salidas en grupo';

  @override
  String get goalHelp => 'Recibir ayuda con problemas de la moto';

  @override
  String get goalHelpDesc => 'Pregunta y responde en los foros';

  @override
  String get goalLocal => 'Valorar talleres y gasolineras';

  @override
  String get goalLocalDesc => 'Mira y valora lugares cerca de ti';

  @override
  String get goalAlwaysIncluded => 'Siempre incluido';

  @override
  String get goalsFootnote =>
      'No se elimina nada. Cámbialo cuando quieras en Ajustes → Avanzado.';

  @override
  String get goalsContinue => 'Continuar';

  @override
  String get goalsContinueMaintenanceOnly => 'Continuar solo con mantenimiento';

  @override
  String get offerTitle1 => '¿Quieres más de ThrottleIQ?';

  @override
  String get offerTitle2 => '¿Sigues viajando ligero?';

  @override
  String get offerBody =>
      'Estas partes están desactivadas. Marca lo que quieras activar.';

  @override
  String get offerTurnOn => 'Activar';

  @override
  String get offerNotNow => 'Ahora no';

  @override
  String get offerRemindWeek => 'Recordármelo en una semana';

  @override
  String get offerDontAskAgain => 'No volver a preguntar';

  @override
  String odometerCheckQuestion(String reading) {
    return '¿$reading sigue siendo correcto?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Incluye $delta de viajes detectados automáticamente desde la última comprobación';
  }

  @override
  String get odometerCheckPromptHint =>
      'Confirma la lectura de tu moto para que las cuentas atrás de mantenimiento sean precisas.';

  @override
  String get odometerCheckYesRight => 'Sí, correcto';

  @override
  String get odometerCheckFixIt => 'Corregir';

  @override
  String get odometerCheckNotNow => 'Ahora no';

  @override
  String get odometerConfirmedToast => 'Odómetro confirmado';

  @override
  String get spendOther => 'Otros (notas y pendientes)';

  @override
  String get serviceRecordOther => 'Otros';

  @override
  String get bikeNotesTitle => 'Notas';

  @override
  String get bikeNotesAll => 'Todas las notas';

  @override
  String get bikeNotesCardEmpty =>
      'Apunta una nota o un pendiente para esta moto.';

  @override
  String get bikeNotesEmpty => 'Aún no hay nada.';

  @override
  String get bikeNotesNote => 'Nota';

  @override
  String get bikeNotesTodo => 'Pendiente';

  @override
  String get bikeNotesTextHint => '¿Qué quieres recordar?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Importe en $currency (opcional)';
  }

  @override
  String get bikeNotesPin => 'Fijar en la página de mantenimiento';

  @override
  String get bikeNotesAdd => 'Agregar';

  @override
  String get bikeNotesSave => 'Guardar';

  @override
  String get bikeNotesDelete => 'Eliminar';

  @override
  String get odometerMi => 'Odómetro (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Actual ($value)';
  }

  @override
  String get snoozeThreeDays => '3 días';

  @override
  String get snoozeOneWeek => '1 semana';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Después de $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'Listo, volverá después de $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Del manual de $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Estimación: acorta los intervalos por polvo o tráfico lento; no viene del manual';

  @override
  String get ridesOnThisBike => 'Viajes con esta moto';

  @override
  String get setupHistoryLabel => '¿Qué más sabes?';

  @override
  String get setupHistoryHelper =>
      'Deja los campos en blanco si se acaba de hacer. Lo que no sepas queda en la lista para que lo compruebes.';

  @override
  String get setupHistoryDone => 'Ya se hizo';

  @override
  String get setupHistoryNotFitted => 'Mi moto no lo lleva';

  @override
  String get leanGaugesAction => 'Inclinación y G';

  @override
  String get voiceCoachSubtitle => 'Avisos por voz mientras conduces';

  @override
  String get voiceCoachOverspeed =>
      'Exceso de velocidad, según el límite de arriba';

  @override
  String get voiceCoachLean => 'Ángulo de inclinación';

  @override
  String get voiceCoachFatigue => 'Fatiga: hora de descansar';

  @override
  String get voiceCoachAction => 'Consejos por voz';

  @override
  String get lapTimerAction => 'Cronómetro (línea aquí)';

  @override
  String get leanEstimateLabel => 'INCL. (EST.)';

  @override
  String get gForceLabel => 'FUERZA G';

  @override
  String get gForcePeakLabel => 'G MÁX.';

  @override
  String get lapWaiting =>
      'Cronómetro: vuelve a pasar por este punto para completar una vuelta';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Vuelta $count · última $last · mejor $best';
  }

  @override
  String get coachOverspeed => 'Exceso de velocidad. Ve más despacio.';

  @override
  String get coachTakeABreak =>
      'Llevas un buen rato rodando. Tómate un descanso.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg grados de inclinación.';
  }

  @override
  String get leanLeftShort => 'izq.';

  @override
  String get leanRightShort => 'der.';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Inclinación $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Curvas y fuerza G';

  @override
  String get analysisMaxLean => 'Inclinación máx. (estimada)';

  @override
  String get analysisLeanLeftRight => 'Inclinación izq. / der.';

  @override
  String get analysisPeakLateral => 'Máx. en curva';

  @override
  String get analysisPeakBrake => 'Máx. en frenada';

  @override
  String get analysisPeakAccel => 'Máx. en aceleración';

  @override
  String get analysisSpeedMixTitle =>
      'Reparto de velocidad (tiempo · distancia)';

  @override
  String get speedBandStopped => 'Parado (menos de 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Parado (menos de 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Urbano ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Ágil ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Rápido ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Curvas (estimación)';

  @override
  String get analysisCornersTotal => 'Curvas';

  @override
  String get analysisCornersLeftRight => 'Izquierda / derecha';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Curvas por $unit';
  }

  @override
  String get analysisLeaningShare => 'Tiempo en marcha inclinado';

  @override
  String get analysisLongestTurn => 'Curva más larga';

  @override
  String get analysisTrailBrake => 'Frenadas bruscas en plena inclinación';

  @override
  String get analysisSkillsTitle => 'Técnica de conducción (estimación)';

  @override
  String get skillBraking => 'Frenada';

  @override
  String get skillThrottle => 'Acelerador';

  @override
  String get skillCornering => 'Equilibrio';

  @override
  String get skillPace => 'Regularidad';

  @override
  String get skillSpeed => 'Control de velocidad';

  @override
  String analysisPer100Title(String unit) {
    return 'Eventos por 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Subidas';

  @override
  String get analysisMaxGrade => 'Subida más empinada';

  @override
  String get analysisClimbRate => 'Ritmo de ascenso';

  @override
  String get analysisJamCostTitle => 'Gasto por atascos (estimado)';

  @override
  String get analysisJamFuel => 'Gasolina gastada con la moto parada';

  @override
  String get analysisJamMoney => 'Gasto';

  @override
  String get chartLeanBalance => 'Equilibrio de inclinación izq./der.';

  @override
  String get chartSpeedByHour => 'Vel. en marcha por hora de salida';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Más rápido si sales a las $fast, más lento a las $slow';
  }

  @override
  String get chartHarshPer100Km => 'Eventos bruscos por 100 km';

  @override
  String get sensorCheckAction => 'Comprobar sensores';

  @override
  String sensorCheckScore(int score) {
    return 'Estado de los sensores $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Sin señal GPS. Revisa el permiso de ubicación y sal al aire libre.';

  @override
  String sensorCheckGps(int meters) {
    return 'Precisión del GPS: $meters m';
  }

  @override
  String get sensorCheckImuOk => 'El sensor de movimiento funciona';

  @override
  String get sensorCheckImuMissing => 'Sin lecturas del sensor de movimiento';

  @override
  String get sensorCheckBatteryOk =>
      'Los ajustes de batería permiten grabar en segundo plano';

  @override
  String get sensorCheckBatteryLimited =>
      'La optimización de batería puede detener la grabación en segundo plano';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Informe PDF';

  @override
  String get rideReportTitle => 'Informe de viaje de ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'La ubicación precisa está desactivada. Actívala en Ajustes para grabar un viaje.';

  @override
  String get autoTrackingChannelName => 'Grabación de viajes';

  @override
  String get autoTrackingChannelDesc =>
      'Se muestra mientras ThrottleIQ graba un viaje o está pendiente de detectar uno.';

  @override
  String get autoTrackingWatchingNotification => 'Pendiente de tus viajes';

  @override
  String get indriyoNoSignal => 'SIN SEÑAL DE CÁMARA';

  @override
  String get indriyoMirrorOnly => 'SOLO RETROVISOR - SIN ALERTAS';

  @override
  String statsShareGetApp(String link) {
    return 'Consigue ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '¿Quitar a $name de esta salida?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Deja de ver dónde está el grupo y no puede volver a entrar en esta salida con el código.';

  @override
  String get groupRideEndForAllTitle =>
      '¿Terminar la salida en grupo para todos?';

  @override
  String get groupRideEndForAllBody =>
      'Tú iniciaste esta salida, así que si sales termina para todo el grupo y el código deja de funcionar. Tu propio viaje se sigue grabando.';

  @override
  String notifFollowedYou(String name) {
    return '$name empezó a seguirte';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name te invitó a rodar en grupo';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name se unió a tu salida';
  }

  @override
  String get feedLiveBadge => 'EN VIVO';

  @override
  String feedRidingCount(int count) {
    return '$count rodando';
  }

  @override
  String get deleteReplyQuestion => '¿Eliminar respuesta?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count respuestas',
      one: '1 respuesta',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Lugar agregado';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Llamar al $number (emergencias)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Necesito ayuda. Mi última ubicación conocida, de hace $minutes min: $link';
  }

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get privacyPolicySubtitle =>
      'Qué guardamos, quién lo ve y cómo eliminarlo';

  @override
  String get byContinuingYouAgree =>
      'Al continuar, aceptas las normas de la comunidad y la política de privacidad.';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String passwordResetSent(String email) {
    return 'Si $email tiene una cuenta, va en camino un enlace para restablecer la contraseña. Revisa tu bandeja de entrada y la carpeta de spam.';
  }

  @override
  String get deleteAccountExplain =>
      'Esto no se puede deshacer. Es posible que debas iniciar sesión de nuevo.\n\nSe elimina ahora: tu acceso, todo lo que hay en este teléfono y, en la nube, tus viajes y tracks GPS, viajes compartidos, motos, registros de mantenimiento y gasolina, rutas guardadas, contactos de emergencia, tarjeta médica, a quién sigues y quién te sigue, notificaciones y enlaces en vivo. Tu perfil se oculta.\n\nNo se elimina ahora: publicaciones y respuestas del foro, comentarios, reseñas, lugares, mensajes, salidas en grupo, fotos subidas, registros de accidentes, insignias y los registros de tu perfil y nombre de usuario. Todo esto, y lo que no se haya podido eliminar en este momento, se elimina a mano en un plazo de 30 días si escribes a hello@blankframe.tech desde el correo con el que te registraste.';

  @override
  String bugReportSendTo(String email) {
    return 'Envía el informe a $email.';
  }

  @override
  String get timeAgoJustNow => 'ahora mismo';

  @override
  String timeAgoSeconds(String count) {
    return 'hace $count s';
  }

  @override
  String timeAgoMinutes(String count) {
    return 'hace $count min';
  }

  @override
  String timeAgoHours(String count) {
    return 'hace $count h';
  }

  @override
  String timeAgoDays(String count) {
    return 'hace $count d';
  }

  @override
  String get thisIsEbike => 'Es una moto eléctrica';

  @override
  String get checkHintFuel =>
      'p. ej. Gasolina 95, Shell V-Power, tanque de 14 L';

  @override
  String get checkHintOilChange => 'p. ej. Motul 7100 10W-40 sintético (1.2 L)';

  @override
  String get checkHintOilFilter => 'p. ej. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'p. ej. Delantero: 110/70 R17 (DOT 2423), trasero: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'p. ej. DID 520 X-Ring (114 eslabones), pasta de cadena Motul';

  @override
  String get checkHintChainTension =>
      'p. ej. 25-30 mm de holgura sobre el caballete lateral';

  @override
  String get checkHintBrakeFluid =>
      'p. ej. Líquido hidráulico Motul DOT 5.1 / DOT 4';

  @override
  String get checkHintFrontPads => 'p. ej. Brembo sinterizadas 07BB38SA';

  @override
  String get checkHintRearPads =>
      'p. ej. Pastillas / zapatas traseras Nissin OEM';

  @override
  String get checkHintSparkPlug => 'p. ej. NGK CPR8EA-9, separación 0.8-0.9 mm';

  @override
  String get checkHintBattery => 'p. ej. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant =>
      'p. ej. Motul Motocool Expert premezclado 50:50';

  @override
  String get checkHintAirFilter => 'p. ej. Filtro de aire lavable BMC / K&N';

  @override
  String get checkHintOther =>
      'p. ej. Marca, especificaciones, referencias, fechas de fabricación, notas...';

  @override
  String get placeAddedOnRideMap =>
      'Cámara de velocidad agregada. Se ve en el mapa del viaje.';

  @override
  String rideShareText(String link) {
    return 'Mira este viaje en ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Escanea para ver este viaje';
}
