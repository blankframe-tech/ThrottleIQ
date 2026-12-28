// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get suggestedForYou => 'Suggeriti per te';

  @override
  String get showMore => 'Mostra altri';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get riderFallbackName => 'Motociclista';

  @override
  String get appearanceSection => 'Aspetto';

  @override
  String get languageSection => 'Lingua';

  @override
  String get languageSystemLabel => 'Lingua di sistema';

  @override
  String get languageSystemDescription => 'Segue quella del telefono';

  @override
  String get emergencyContactsSection => 'Contatti di emergenza';

  @override
  String get emergencyContactsDescription =>
      'Usati nella tua scheda SafeQR e nel pulsante Emergenza della modalità semplice. ThrottleIQ per ora non rileva gli incidenti e non avvisa nessuno.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ per ora non avvisa questi contatti in automatico.';

  @override
  String get emergencyContactsAckTitle =>
      'I contatti non vengono ancora avvisati';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ ha salvato questo contatto, ma per ora non può mandargli un SMS o un\'email dopo un incidente. Fino ad allora, di\' a qualcuno che strada fai prima di partire.';

  @override
  String get emergencyContactsAckAction => 'Ho capito';

  @override
  String get emergencyContactsEmpty =>
      'Ancora nessun contatto — aggiungi una persona di cui ti fidi.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Impossibile caricare i contatti: $error';
  }

  @override
  String get addAction => 'Aggiungi';

  @override
  String get cancelAction => 'Annulla';

  @override
  String get addEmergencyContactTitle => 'Aggiungi contatto di emergenza';

  @override
  String get contactNameField => 'Nome';

  @override
  String get contactPhoneField => 'Telefono';

  @override
  String get contactEmailFieldOptional => 'Email (facoltativa)';

  @override
  String get signOutAction => 'Esci';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Giri';

  @override
  String get navRecordLabel => 'Registra';

  @override
  String get navPlacesLabel => 'Luoghi';

  @override
  String get navProfileLabel => 'Profilo';

  @override
  String get bikePickerSheetTitle => 'Oggi guidi';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giri',
      one: '1 giro',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Cambia';

  @override
  String get ridesStatLabel => 'Giri';

  @override
  String get kilometresStatLabel => 'Chilometri';

  @override
  String get dayStreakStatLabel => 'Giorni di fila';

  @override
  String get rideNotFoundMessage => 'Giro non trovato';

  @override
  String get niceRideGreeting => 'Bel giro!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Bel giro, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'durata';

  @override
  String get avgSpeedStatLabel => 'media';

  @override
  String get maxSpeedStatLabel => 'max';

  @override
  String get movingStatLabel => 'in marcia';

  @override
  String get jamStatLabel => 'nel traffico';

  @override
  String get scoreSmoothLabel => 'Guida fluida';

  @override
  String get scoreSteadyLabel => 'Regolare';

  @override
  String get scoreAggressiveLabel => 'Aggressiva';

  @override
  String get speedBandIdleLabel => 'Fermo';

  @override
  String get speedBandNormalLabel => 'Normale';

  @override
  String get speedBandBriskLabel => 'Allegra';

  @override
  String get speedBandHardLabel => 'Forte';

  @override
  String get speedOutlierTitle => 'Più veloce del solito qui';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Hai toccato i $riderKmh km/h in un tratto di questo giro — qui di solito si va a circa $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Hai toccato i $riderMph mph in un tratto di questo giro — qui di solito si va a circa $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Punteggio di guida';

  @override
  String get outOf100Label => 'su 100';

  @override
  String get hardBrakesStatLabel => 'frenate brusche';

  @override
  String get rapidAccelStatLabel => 'accel. brusche';

  @override
  String get highJerkStatLabel => 'strappi';

  @override
  String get routeSectionLabel => 'Percorso';

  @override
  String get saveAndDoneAction => 'Salva e chiudi';

  @override
  String get shareAction => 'Condividi';

  @override
  String get rideReplayPlay => 'Avvia il replay del giro';

  @override
  String get rideReplayPause => 'Metti in pausa il replay';

  @override
  String get exportJsonAction => 'Esporta JSON';

  @override
  String get exportGpxAction => 'Esporta GPX';

  @override
  String get exportCsvAction => 'Esporta CSV';

  @override
  String get exportFailedMessage => 'Esportazione fallita';

  @override
  String get telemetrySectionLabel => 'Telemetria';

  @override
  String get ridingPaceLabel => 'Velocità media in marcia';

  @override
  String get movingStoppedLabel => 'In marcia / fermo';

  @override
  String get routeGpsDetailsLabel => 'Dettagli GPS del percorso';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punti traccia',
      one: '1 punto traccia',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Partenza';

  @override
  String get finishPointLabel => 'Arrivo';

  @override
  String get exploreFullRouteAction => 'Esplora il percorso sulla mappa';

  @override
  String get saveAsRouteAction => 'Salva come percorso';

  @override
  String get mapExpandHintLabel => 'Tocca per ingrandire';

  @override
  String get elevationGainLabel => 'Dislivello in salita';

  @override
  String get elevationLossLabel => 'Dislivello in discesa';

  @override
  String get elevationProfileLabel => 'Profilo altimetrico';

  @override
  String get speedProfileLabel => 'Profilo velocità';

  @override
  String get rideExportShareSubject => 'Esportazione giro ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Rileva i giri in automatico';

  @override
  String get autoTrackingTileSubtitle =>
      'Registra un giro senza che tu debba avviarlo. Consuma circa il 3–5% di batteria al giorno quando non guidi.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Attiva la localizzazione per permettere a ThrottleIQ di rilevare i giri.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Per rilevare i giri serve il permesso di posizione. Tocca IMPOSTAZIONI, apri Posizione, scegli \"Sempre\" (Android: \"Consenti sempre\"), poi torna qui e riattiva questa opzione.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'Per rilevare i giri ThrottleIQ ha bisogno della posizione in background. Tocca IMPOSTAZIONI, apri Posizione, scegli \"Sempre\" (Android: \"Consenti sempre\"), poi torna qui e riattiva questa opzione.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Impossibile avviare la registrazione in background su questo dispositivo.';

  @override
  String get bikeConfirmationTitle => 'Con quale moto eri?';

  @override
  String get bikeConfirmationBody =>
      'Abbiamo rilevato questo giro in automatico e lo abbiamo assegnato alla moto attiva. Conferma, così i promemoria dei tagliandi restano precisi.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Giro aggiornato.';

  @override
  String get notAMotorcycleRideAction => 'Non era un giro in moto';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Non era un giro in moto?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Il giro viene eliminato e i suoi km vengono tolti dalla moto, così i promemoria dei tagliandi restano precisi. Viene rimosso anche il post condiviso, se c\'è. Non si può annullare.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Assegnato a $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Cambia moto';

  @override
  String get rideModeSoloLabel => 'Da solo';

  @override
  String get rideModeGroupLabel => 'Gruppo';

  @override
  String get rideModeInviteFriendsAction => 'Invita amici';

  @override
  String get rideModeJoinByCodeAction => 'Entra con un codice';

  @override
  String get joinRideByCodeTitle => 'Unisciti a un giro';

  @override
  String get joinRideByCodeSubtitle =>
      'Inserisci il codice di 6 caratteri che ti ha mandato chi ha creato il giro.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Unisciti';

  @override
  String get joinRideCodeInvalidFormat => 'Questo codice non sembra valido.';

  @override
  String get joinRideGenericError =>
      'Impossibile unirsi al giro. Controlla il codice e riprova.';

  @override
  String get shareRideCodeButtonTooltip => 'Condividi codice giro';

  @override
  String get shareRideCodeTitle => 'Condividi il codice di questo giro';

  @override
  String get shareRideCodeSubtitle =>
      'Chi ha questo codice può unirsi finché il giro è attivo.';

  @override
  String get shareRideCodeCopyAction => 'Copia codice';

  @override
  String get shareRideCodeShareAction => 'Condividi';

  @override
  String get shareRideCodeCopied => 'Codice copiato negli appunti';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Unisciti al mio giro ThrottleIQ \"$rideName\" — usa il codice $code e sali in sella!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Scheda con le info mediche da scansionare per i soccorritori';

  @override
  String get safeQrIntro =>
      'Chiunque può scansionarlo con la fotocamera del telefono — senza app né account. Scrivi quello che vorresti far sapere a un soccorritore o alla polizia stradale.';

  @override
  String get safeQrEmptyStateHint =>
      'Aggiungi qui sotto il tuo gruppo sanguigno per creare la scheda';

  @override
  String get safeQrMedicalInfoSection => 'Info mediche';

  @override
  String get safeQrBloodGroupField => 'Gruppo sanguigno';

  @override
  String get safeQrBloodGroupHint => 'es. 0+';

  @override
  String get safeQrAllergiesField => 'Allergie';

  @override
  String get safeQrConditionsField => 'Patologie';

  @override
  String get safeQrMedicationsField => 'Farmaci in uso';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (il tuo primo contatto di emergenza) viene incluso in automatico.';
  }

  @override
  String get safeQrNoContactNote =>
      'Aggiungi qui sopra un contatto di emergenza per includerlo in automatico in questa scheda.';

  @override
  String get safeQrSaveAction => 'Salva';

  @override
  String get safeQrSavedMessage => 'Info SafeQR salvate.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Salvate in privato nel tuo account, così le ritrovi dopo una reinstallazione o su un telefono nuovo. Le vedi solo tu finché qualcuno non scansiona il QR.';

  @override
  String get safeQrShareImageAction => 'Salva o condividi l\'immagine QR';

  @override
  String get myQrTitle => 'Il mio codice QR';

  @override
  String get myQrIntro =>
      'Chi scansiona questo codice inizia a seguirti. Funziona con lo scanner di ThrottleIQ o con la fotocamera di qualsiasi telefono.';

  @override
  String get myQrShareAction => 'Condividi';

  @override
  String get myQrSaveAction => 'Salva immagine';

  @override
  String myQrShareText(String link) {
    return 'Seguimi su ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'Codice QR salvato nelle foto.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ non può salvare nelle tue foto. Consenti l\'accesso alle foto nelle Impostazioni.';

  @override
  String get myQrImageFailed =>
      'Impossibile creare l\'immagine del tuo codice QR.';

  @override
  String get scanQrAction => 'Scansiona QR';

  @override
  String get scanQrTitle => 'QR di un motociclista';

  @override
  String get scanQrHint =>
      'Inquadra il codice QR ThrottleIQ di un altro motociclista per seguirlo.';

  @override
  String get scanQrTorch => 'Torcia';

  @override
  String get scanQrCameraDenied =>
      'L\'accesso alla fotocamera è disattivato. Consentilo nelle Impostazioni per scansionare i codici QR.';

  @override
  String get scanQrCameraError => 'Impossibile avviare la fotocamera.';

  @override
  String followLinkFollowed(String name) {
    return 'Ora segui $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Segui già $name.';
  }

  @override
  String get followLinkSelf => 'Questo è il tuo codice QR.';

  @override
  String get followLinkInvalid =>
      'Questo non è un codice motociclista di ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Accedi per completare e seguire questo motociclista.';

  @override
  String get followLinkFailed =>
      'Impossibile seguire questo motociclista. Controlla la connessione e riprova.';

  @override
  String get safeQrShareImageFailed => 'Impossibile creare l\'immagine QR.';

  @override
  String get weatherUnavailableTooltip =>
      'Dati meteo non disponibili per questo giro';

  @override
  String get weatherUnavailableLabel => 'Meteo non disponibile';

  @override
  String get overspeedSettingTitle => 'Limite per l\'avviso di velocità';

  @override
  String get overspeedSettingSubtitle =>
      'Vibrazione e avviso visivo quando superi questa velocità';

  @override
  String get alertFlashSettingTitle => 'Lampeggio mappa per gli avvisi';

  @override
  String get alertFlashSettingSubtitle =>
      'Colora la schermata del giro in caso di frenate brusche, velocità oltre il limite e stanchezza';

  @override
  String get iosAutoTrackingAdvisory =>
      'Per non interrompere il rilevamento dei giri su iOS, lascia ThrottleIQ in background e non forzarne la chiusura dal selettore delle app.';

  @override
  String get recentDetectionsTitle => 'Cronologia rilevamenti automatici';

  @override
  String get recentDetectionsSubtitle =>
      'Rivedi gli spostamenti recenti registrati o scartati dal rilevamento automatico';

  @override
  String get recentDetectionsEmpty =>
      'Ancora nessun rilevamento automatico recente.';

  @override
  String get rejectionTooShort => 'Distanza troppo breve';

  @override
  String get rejectionTooSlow =>
      'Velocità troppo bassa per considerarlo un giro';

  @override
  String get rejectionTooFewFixes => 'Punti GPS acquisiti insufficienti';

  @override
  String get rejectionNoMovement => 'Nessun movimento del veicolo rilevato';

  @override
  String get rideAlertHardBraking => 'Più dolce sui freni';

  @override
  String get rideAlertRapidAccel => 'Più dolce col gas';

  @override
  String get rideAlertOverspeed => 'Occhio alla velocità';

  @override
  String get rideAlertFatigue => 'È ora di una pausa';

  @override
  String get liveShareAgainAction => 'Ricondividi il link';

  @override
  String get liveShareStopAction => 'Interrompi la condivisione';

  @override
  String get liveShareStopDescription =>
      'Il link smette di funzionare. La registrazione del giro continua.';

  @override
  String get email => 'Email';

  @override
  String get emailRequired => 'Email obbligatoria';

  @override
  String get invalidEmail => 'Email non valida';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Mostra password';

  @override
  String get passwordTooShort => 'Password troppo corta';

  @override
  String get signIn => 'Accedi';

  @override
  String get orDivider => 'oppure';

  @override
  String get continueWithGoogle => 'Continua con Google';

  @override
  String get noAccountPrompt => 'Non hai un account? ';

  @override
  String get signUp => 'Registrati';

  @override
  String get welcomeBack => 'Ciao di nuovo';

  @override
  String get signInSubtitle => 'Accedi per continuare a registrare i tuoi giri';

  @override
  String get startRide => 'Inizia un giro';

  @override
  String get autoTracking => 'Rilevamento automatico';

  @override
  String get maintenance => 'Manutenzione';

  @override
  String get thatUsernameTakenTry =>
      'Questo nome utente è già preso — provane un altro.';

  @override
  String errorWithDetail(Object e) {
    return 'Errore: $e';
  }

  @override
  String get whatShouldWeCall => 'Come ti chiamiamo?';

  @override
  String get addFirstBike => 'Aggiungi la tua prima moto';

  @override
  String get nameHandleSoCommunity =>
      'Il tuo nome e il tuo @handle, così la community può trovarti.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ tiene giri e manutenzione separati per ogni moto.';

  @override
  String get continueAction => 'Continua →';

  @override
  String get addBikeTakeTour => 'Aggiungi la moto e fai il tour';

  @override
  String get backArrow => '← Indietro';

  @override
  String get skipNow => 'Salta per ora';

  @override
  String get fullName => 'Nome e cognome *';

  @override
  String get eGRahimHossain => 'es. Rahim Hossain';

  @override
  String get nameRequired => 'Il nome è obbligatorio';

  @override
  String get username => 'Nome utente *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Lettere, numeri, underscore · 3–20 caratteri';

  @override
  String get n320CharactersLetters =>
      '3-20 caratteri: lettere, numeri, underscore';

  @override
  String get brand => 'Marca *';

  @override
  String get model => 'Modello *';

  @override
  String get year => 'Anno';

  @override
  String get engineCc => 'Cilindrata (cc)';

  @override
  String get exitDemo => 'Esci dalla demo';

  @override
  String get yourInfo => 'I tuoi dati';

  @override
  String get yourBike => 'La tua moto';

  @override
  String get featureTour => 'Tour funzioni';

  @override
  String get createAccount => 'Crea account';

  @override
  String get back => 'Indietro';

  @override
  String get joinThrottleiq => 'Entra in ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Registra ogni giro, ricorda ogni chilometro';

  @override
  String get n6Characters => 'Almeno 6 caratteri';

  @override
  String get min6Characters => 'Minimo 6 caratteri';

  @override
  String get confirmPassword => 'Conferma password';

  @override
  String get passwordsDoNotMatch => 'Le password non coincidono';

  @override
  String get signUpWithGoogle => 'Registrati con Google';

  @override
  String get alreadyHaveAccount => 'Hai già un account? ';

  @override
  String get rideSmarterTrackDeeper => 'Guida meglio. Scopri di più.';

  @override
  String get skipTour => 'Salta il tour';

  @override
  String get addBike => 'Aggiungi moto';

  @override
  String get active => 'ATTIVA';

  @override
  String get distance => 'DISTANZA';

  @override
  String get directions => 'Indicazioni';

  @override
  String get backTour => 'Torna al tour';

  @override
  String get next => 'Avanti →';

  @override
  String get closeGuide => 'Chiudi guida';

  @override
  String get throttleiqLiveRide => 'Giro ThrottleIQ in diretta';

  @override
  String get liveSharingStopped => 'Diretta interrotta';

  @override
  String get discardThisRide => 'Scartare questo giro?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance in $duration verranno eliminati. Questo giro non sarà salvato nella cronologia e non si potrà recuperare.';
  }

  @override
  String get keepRecording => 'Continua a registrare';

  @override
  String get discard => 'Scarta';

  @override
  String get liveSharing => 'Diretta attiva';

  @override
  String get turnShareLiveLocation =>
      'Attiva e condividi la posizione in diretta';

  @override
  String get distanceLabel => 'Distanza';

  @override
  String get avgSpeed => 'Vel. media';

  @override
  String get confidence => 'Affidabilità';

  @override
  String get resume => 'Riprendi';

  @override
  String get pause => 'Pausa';

  @override
  String get endRide => 'Termina giro';

  @override
  String get discardRide => 'Scarta giro';

  @override
  String get rideKeptFromLast => 'Giro conservato dall\'ultima volta';

  @override
  String get resumeCarryDiscardIt =>
      'Riprendi per continuare, oppure scartalo per ricominciare da zero.';

  @override
  String get crashDetected => 'POSSIBILE INCIDENTE';

  @override
  String get okEmergencyContactsWill =>
      'Stai bene? Se non rispondi prima che scada il tempo, il giro viene salvato come possibile incidente. ThrottleIQ non contatta nessuno al posto tuo.';

  @override
  String get seconds => 'secondi';

  @override
  String get imOk => 'STO BENE';

  @override
  String get brakeCaps => 'FRENATA';

  @override
  String get accelCaps => 'ACCEL.';

  @override
  String get turnOnLocation => 'Attiva la posizione';

  @override
  String get openAppSettings => 'Apri impostazioni app';

  @override
  String get reportProblem => 'Segnala un problema';

  @override
  String get noBikeYet => 'Ancora nessuna moto';

  @override
  String get addBikeRideThrottleiq =>
      'Aggiungi la moto che guidi e ThrottleIQ potrà iniziare a seguirla.';

  @override
  String get addABike => 'Aggiungi una moto';

  @override
  String get backgroundLocation => 'Posizione in background';

  @override
  String get backgroundLocationRationale =>
      'Con \"Rileva i giri in automatico\" attivo, ThrottleIQ raccoglie la tua posizione per rilevare e registrare i tuoi giri, anche quando l\'app è chiusa o non in uso. Prima controlla se c\'è movimento e accende il GPS solo quando ti sposti su un veicolo. La schermata successiva chiede l\'accesso alla posizione \"Consenti sempre\". Puoi disattivarlo in qualsiasi momento nelle Impostazioni.';

  @override
  String get notNow => 'Non ora';

  @override
  String get continueLabel => 'Continua';

  @override
  String get turnOnCaps => 'ATTIVA';

  @override
  String get settingsCaps => 'IMPOSTAZIONI';

  @override
  String get close => 'Chiudi';

  @override
  String get fetchingRoute => 'Recupero del percorso…';

  @override
  String get routeNotAvailable => 'Percorso non disponibile';

  @override
  String get zoomIn => 'Ingrandisci';

  @override
  String get zoomOut => 'Riduci';

  @override
  String get recenterRoute => 'Ricentra percorso';

  @override
  String get fullscreenMap => 'Mappa a schermo intero';

  @override
  String get rideRecorded => 'Giro registrato';

  @override
  String get unknownDate => 'Data sconosciuta';

  @override
  String get savedCaps => 'SALVATO';

  @override
  String get discardedCaps => 'SCARTATO';

  @override
  String get briefTripNotClassified =>
      'Breve spostamento non classificato come giro';

  @override
  String get activeHours => 'Fascia oraria';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Rileva i giri solo tra le $startMinutes e le $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Rileva i giri tutto il giorno.';

  @override
  String get fromLabel => 'Dalle';

  @override
  String get untilLabel => 'Alle';

  @override
  String get startTimeMustBe =>
      'L\'ora di inizio deve essere prima dell\'ora di fine.';

  @override
  String get endRideQuestion => 'Terminare il giro?';

  @override
  String get rideWillBeSaved => 'Il tuo giro verrà salvato.';

  @override
  String get shareRideAfterSaving => 'Condividi il giro dopo il salvataggio';

  @override
  String get keepRiding => 'Continua il giro';

  @override
  String endRideCutIdle(String time) {
    return 'Termina alle $time, quando la moto si è fermata';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Esclude gli ultimi $minutes min a moto ferma.';
  }

  @override
  String get endRidePressHold => 'Termina giro. Tieni premuto.';

  @override
  String get keepHolding => 'Continua a premere…';

  @override
  String get holdEndRide => 'Tieni per terminare';

  @override
  String get startRidePressHold => 'Inizia giro. Tieni premuto.';

  @override
  String get goCaps => 'VIA';

  @override
  String get holdCaps => 'TIENI';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ sta registrando il tuo giro in background';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ha rilevato un giro e lo sta registrando';

  @override
  String get rideRecordingActive => 'Registrazione giro attiva';

  @override
  String get rideDetected => 'Giro rilevato';

  @override
  String get recordingLocationOff =>
      'La posizione è disattivata. Attiva la localizzazione per iniziare un giro.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ ha bisogno del permesso di posizione per registrare il giro. Concedilo nelle Impostazioni.';

  @override
  String get addBikeBeforeRecording =>
      'Aggiungi una moto prima di registrare un giro.';

  @override
  String get recordingStartFailed => 'Impossibile iniziare il giro. Riprova.';

  @override
  String get aRider => 'Un motociclista';

  @override
  String get followUnnamedRider => 'questo motociclista';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Posizioni in diretta non disponibili: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Il permesso di posizione è disattivato — il gruppo non può vederti. Tu puoi ancora vedere gli altri.';

  @override
  String locationUnavailable(Object e) {
    return 'Posizione non disponibile: $e';
  }

  @override
  String get leaveGroupRide => 'Lasciare il gruppo?';

  @override
  String get othersStopSeeingPosition =>
      'Gli altri non vedranno più la tua posizione. La registrazione del tuo giro continua — terminala dalla schermata del giro.';

  @override
  String get stay => 'Resta';

  @override
  String get leave => 'Lascia';

  @override
  String couldntLeave(Object e) {
    return 'Impossibile lasciare il giro: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'L\'accesso al microfono è disattivato — puoi comunque ascoltare il gruppo.';

  @override
  String couldntStartRecording(Object e) {
    return 'Impossibile avviare la registrazione: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Impossibile inviare il messaggio vocale: $e';
  }

  @override
  String get groupRide => 'Giro di gruppo';

  @override
  String get thisGroupRideNo => 'Questo giro di gruppo non esiste più.';

  @override
  String get recordingReleaseSend => 'Registrazione — rilascia per inviare';

  @override
  String playing(Object note) {
    return 'Riproduzione di $note…';
  }

  @override
  String get holdTalk => 'Tieni per parlare';

  @override
  String get unmuteVoiceNotes => 'Riattiva i vocali';

  @override
  String get muteVoiceNotes => 'Silenzia i vocali';

  @override
  String get nobodyThisRideYet => 'Non c\'è ancora nessuno in questo giro.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'In sella — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Invitati — $pendingCount in attesa';
  }

  @override
  String get hasntJoinedYet => 'Non è ancora nel giro';

  @override
  String get groupRideNoPosition => 'ancora nessuna posizione';

  @override
  String get groupRidePositionAgeUnknown => 'ora della posizione sconosciuta';

  @override
  String groupRideLastSeen(String ago) {
    return 'visto $ago';
  }

  @override
  String get groupRideShowEveryone => 'Mostra tutti sulla mappa';

  @override
  String you(Object userName) {
    return '$userName (tu)';
  }

  @override
  String get waitingFirstPosition => 'In attesa della prima posizione…';

  @override
  String get deleteSharedRide => 'Eliminare il giro condiviso?';

  @override
  String get thisRemovesItFrom =>
      'Verrà rimosso dal feed per tutti. La cronologia dei giri sul tuo telefono non cambia.';

  @override
  String get sharedRideDeleteFailed =>
      'Impossibile eliminare il giro condiviso. Controlla la connessione e riprova.';

  @override
  String get sharedPostNotRemoved =>
      'Giro eliminato, ma non è stato possibile rimuovere il post condiviso. Eliminalo da I miei giri condivisi quando sei online.';

  @override
  String get delete => 'Elimina';

  @override
  String get mySharedRides => 'I miei giri condivisi';

  @override
  String get haventSharedAnyRides => 'Non hai ancora condiviso nessun giro';

  @override
  String get pinToProfile => 'Fissa sul profilo';

  @override
  String get unpinFromProfile => 'Togli dal profilo';

  @override
  String get pinnedRidesHeading => 'In evidenza';

  @override
  String get longestRideStat => 'giro più lungo';

  @override
  String get dayStreakStat => 'giorni di fila';

  @override
  String pinLimitReached(int count) {
    return 'Puoi fissare al massimo $count giri';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Impossibile aggiornare i giri in evidenza: $error';
  }

  @override
  String get sharedRidesHeading => 'Giri condivisi';

  @override
  String get noSharedRidesYet => 'Ancora nessun giro condiviso';

  @override
  String get notifications => 'Notifiche';

  @override
  String get noNotificationsYet => 'Ancora nessuna notifica';

  @override
  String couldntJoinRide(Object e) {
    return 'Impossibile unirsi al giro: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · tocca per unirti';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · tocca per vedere';
  }

  @override
  String get anyoneThrottleiq => 'Chiunque su ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Include chi inizierà a seguirti in futuro. Per seguirti non serve la tua approvazione.';

  @override
  String get routeEndsHiddenNote =>
      'La mappa nasconde la zona in cui il giro inizia e finisce, ma l\'area nascosta è approssimativa, non un confine esatto.';

  @override
  String get ridersFollowEachOther => 'Motociclisti che segui e che ti seguono';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Puoi aggiungere fino a $maxRidePhotos foto. Togline una per aggiungerne un\'altra.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Massimo $maxRidePhotos foto per giro — tenute le prime $remaining.';
  }

  @override
  String get rideShared => 'Giro condiviso';

  @override
  String get savedWellPostIt =>
      'Salvato — lo pubblicheremo quando torni online';

  @override
  String failedShareRide(Object e) {
    return 'Impossibile condividere il giro: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Aggiungi fino a $maxRidePhotos foto del giro o della moto';
  }

  @override
  String get shareRide => 'Condividi giro';

  @override
  String get saySomethingAboutThis => 'Racconta qualcosa di questo giro';

  @override
  String get sharePreviewLabel => 'Come apparirà';

  @override
  String get photosOptional => 'Foto (facoltative)';

  @override
  String get whoCanSeeThis => 'Chi può vederlo';

  @override
  String get saveAsRoute => 'Salva come percorso';

  @override
  String get routeSavedMyRoutes => 'Percorso salvato in I miei percorsi!';

  @override
  String failedPostComment(Object e) {
    return 'Impossibile pubblicare il commento: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Voto non riuscito: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Impossibile salvare il percorso: $e';
  }

  @override
  String get rideDetails => 'Dettagli giro';

  @override
  String get rideNotFoundRemoved => 'Giro non trovato o rimosso';

  @override
  String get reportRide => 'Segnala giro';

  @override
  String get noGpsTrackAvailable =>
      'Nessuna traccia GPS disponibile per questo giro';

  @override
  String get speedPerformanceDetails => 'Dettagli velocità e prestazioni';

  @override
  String get maxSpeed => 'Velocità max';

  @override
  String get duration => 'Durata';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount punti traccia',
      one: '1 punto traccia',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Partenza: ';

  @override
  String get finishColon => 'Arrivo: ';

  @override
  String get ridePhotos => 'Foto del giro';

  @override
  String get upvote => 'Voto positivo';

  @override
  String get downvote => 'Voto negativo';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments commenti',
      one: '1 commento',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Ancora nessun commento. Scrivi tu il primo!';

  @override
  String get addComment => 'Aggiungi un commento...';

  @override
  String get send => 'Invia';

  @override
  String get searchRidersForums => 'Cerca motociclisti e forum';

  @override
  String get messages => 'Messaggi';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Forum';

  @override
  String get peopleTabLabel => 'Persone';

  @override
  String get ridingNowSectionTitle => 'IN SELLA ORA';

  @override
  String get searchRidersHint => 'Cerca motociclisti per nome o @username';

  @override
  String get notFollowingAnyoneYet =>
      'Non segui ancora nessuno. Cerca qui sopra per trovare altri motociclisti.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Nessun risultato per \"$query\".\nProva con un nome, un @username, un\'email o il nome di un forum.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Impossibile cercare motociclisti: $error';
  }

  @override
  String get noRidersMatchThat => 'Nessun motociclista corrisponde.';

  @override
  String couldntSearchForums(Object error) {
    return 'Impossibile cercare nei forum: $error';
  }

  @override
  String get noForumsMatchThat => 'Nessun forum corrisponde.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount follower',
      one: '1 follower',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount post',
      one: '1 post',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Ancora niente da chi segui';

  @override
  String get noRidesYet => 'Ancora nessun giro';

  @override
  String get searchRidersAboveFollow =>
      'Cerca motociclisti qui sopra e seguili per riempire questa pagina.';

  @override
  String get shareRideFromIts =>
      'Condividi un giro dalla sua schermata di riepilogo per dare il via.';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get youreAllCaughtUp => 'Hai visto tutto';

  @override
  String get details => 'Dettagli';

  @override
  String get noCommentsYet => 'Ancora nessun commento';

  @override
  String get following => 'Seguiti';

  @override
  String get follow => 'Segui';

  @override
  String get rideWithFriends => 'Giro con gli amici';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends selezionati';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Scegli $minGroupRideFriends–$maxGroupRideFriends motociclisti. La registrazione del tuo giro parte subito; loro si uniscono dalle notifiche.';
  }

  @override
  String get usernameEmail => 'Nome, @username o email';

  @override
  String get startGroupRide => 'Avvia giro di gruppo';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Avvia giro di gruppo con $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Cerca per nome, @username o email';

  @override
  String get noRidersFound => 'Nessun motociclista trovato';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Giro di gruppo di $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Impossibile avviare il giro di gruppo: $e';
  }

  @override
  String get signCreateForum => 'Accedi per creare un forum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Impossibile creare il forum: $e';
  }

  @override
  String get createForum => 'Crea un forum';

  @override
  String get eGSundayBreakfast => 'es. Giri della domenica mattina';

  @override
  String get descriptionOptional => 'Descrizione (facoltativa)';

  @override
  String get whatsThisForumAbout => 'Di cosa parla questo forum?';

  @override
  String get youllBeAbleModerate =>
      'Potrai moderare i post qui e aggiungere altri motociclisti come moderatori.';

  @override
  String get create => 'Crea';

  @override
  String failedPostReply(Object e) {
    return 'Impossibile pubblicare la risposta: $e';
  }

  @override
  String get post => 'Pubblica';

  @override
  String get postNotFound => 'Post non trovato';

  @override
  String get noRepliesYetBe =>
      'Ancora nessuna risposta — inizia tu a dare una mano.';

  @override
  String get writeReply => 'Scrivi una risposta...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Non seguire più';

  @override
  String get manageMaintainers => 'Gestisci moderatori';

  @override
  String get newPost => 'Nuovo post';

  @override
  String get noPostsYet => 'Ancora nessun post';

  @override
  String get beFirstAskQuestion =>
      'Fai tu la prima domanda o condividi qualcosa.';

  @override
  String get title => 'Titolo';

  @override
  String get titleRequired => 'Il titolo è obbligatorio';

  @override
  String get whatsGoing => 'Che succede?';

  @override
  String get saySomethingBeforePosting => 'Scrivi qualcosa prima di pubblicare';

  @override
  String get couldntRecordVoteCheck =>
      'Impossibile registrare il voto — controlla la connessione e riprova.';

  @override
  String get deletePostQuestion => 'Eliminare il post?';

  @override
  String get thisRemovesPostIts =>
      'Il post e le sue risposte verranno rimossi dal forum. Non si può annullare.';

  @override
  String couldNotDelete(Object e) {
    return 'Impossibile eliminare: $e';
  }

  @override
  String get deletePost => 'Elimina post';

  @override
  String get reportPost => 'Segnala post';

  @override
  String fromUser(Object displayName) {
    return 'da $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Impossibile aggiornare i moderatori: $e';
  }

  @override
  String get maintainers => 'Moderatori';

  @override
  String get maintainersCanDeletePosts =>
      'I moderatori possono eliminare post e risposte in questo forum.';

  @override
  String get noMaintainersYet => 'Ancora nessun moderatore.';

  @override
  String get remove => 'Rimuovi';

  @override
  String get addByRiderUid => 'Aggiungi con UID';

  @override
  String couldNotOpenForum(Object e) {
    return 'Impossibile aprire il forum: $e';
  }

  @override
  String get yourBikes => 'Le tue moto';

  @override
  String get addBikeGarageSee =>
      'Aggiungi una moto al garage per vedere qui il suo forum.';

  @override
  String get riderForums => 'Forum dei motociclisti';

  @override
  String get noRiderMadeForums =>
      'Ancora nessun forum creato dai motociclisti. Crea tu il primo.';

  @override
  String get findForum => 'Trova un forum';

  @override
  String get searchBrandEG => 'Cerca una marca, es. Yamaha';

  @override
  String get searchForums => 'Cerca nei forum';

  @override
  String get brands => 'Marche';

  @override
  String get topics => 'Argomenti';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount post',
      one: '1 post',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount follower',
      one: '1 follower',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Impostazioni notifiche';

  @override
  String get newMessage => 'Nuovo messaggio';

  @override
  String get newMessageTitle => 'Nuovo messaggio';

  @override
  String get noMessagesYet => 'Ancora nessun messaggio';

  @override
  String get startConversation => 'Inizia una conversazione';

  @override
  String get loading => 'Caricamento...';

  @override
  String get sayHi => 'Fai un saluto!';

  @override
  String get searchRiderByUsername =>
      'Cerca un motociclista per nome, @username o email...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Nessun motociclista trovato per \"$text\"';
  }

  @override
  String get retry => 'Riprova';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider => 'Non puoi scrivere a questo motociclista';

  @override
  String get deletedRider => 'Motociclista eliminato';

  @override
  String get chatPeerDeleted =>
      'Questo motociclista ha eliminato il suo account';

  @override
  String get messageDeleted => 'Messaggio eliminato';

  @override
  String get messageHint => 'Messaggio...';

  @override
  String get spamMisleading => 'Spam o contenuto ingannevole';

  @override
  String get harassmentBullying => 'Molestie o bullismo';

  @override
  String get hateSpeech => 'Incitamento all\'odio';

  @override
  String get inappropriateContent => 'Contenuto inappropriato';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Segnalazione inviata. La esamineremo a breve.';

  @override
  String failedSubmitReport(Object e) {
    return 'Impossibile inviare la segnalazione: $e';
  }

  @override
  String get report => 'Segnala';

  @override
  String get whyReportingThis => 'Perché vuoi fare questa segnalazione?';

  @override
  String get reportReviewPromise =>
      'Ogni segnalazione viene letta da una persona entro 24 ore. Il tuo nome non viene mostrato al motociclista che segnali.';

  @override
  String get communityRules => 'Regole della community';

  @override
  String get additionalDetailsOptional => 'Altri dettagli (facoltativi)';

  @override
  String get submitReport => 'Invia segnalazione';

  @override
  String get audiencePublic => 'Pubblico';

  @override
  String get audienceFollowers => 'Follower';

  @override
  String get audienceMutual => 'Reciproci';

  @override
  String get selfHarm => 'Autolesionismo';

  @override
  String get otherReason => 'Altro';

  @override
  String followMyRideLive(String url) {
    return 'Segui il mio giro in diretta: $url';
  }

  @override
  String get logServiceTitle => 'Segna intervento';

  @override
  String get serviceType => 'Tipo di intervento';

  @override
  String get whatDidService => 'Che intervento hai fatto? *';

  @override
  String get eGRadiatorFlush => 'es. Lavaggio radiatore';

  @override
  String get nameService => 'Dai un nome all\'intervento';

  @override
  String get odometerKm => 'Contachilometri (km) *';

  @override
  String get requiredField => 'Obbligatorio';

  @override
  String get invalidNumber => 'Numero non valido';

  @override
  String get odometerSyncFailed =>
      'Impossibile sincronizzare il contachilometri. Riprova.';

  @override
  String get visitSaveFailed => 'Impossibile salvare il tagliando. Riprova.';

  @override
  String get costOptional => 'Costo (facoltativo)';

  @override
  String get notesOptional => 'Note (facoltative)';

  @override
  String configuredSpec(Object specNote) {
    return 'Specifica impostata: $specNote';
  }

  @override
  String get eGOctane95 =>
      'es. 95 ottani, rifornimento da 12L, benzinaio sotto casa...';

  @override
  String get eGUsedMotul => 'es. Usato Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Inserisci specifica: $specNote';
  }

  @override
  String get saveServiceLog => 'Salva intervento';

  @override
  String get yourMotorcycle => 'La tua moto';

  @override
  String get setupMaintenance => 'Imposta manutenzione';

  @override
  String get editTrackedChecks => 'Modifica controlli seguiti';

  @override
  String get skip => 'Salta';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Cosa vuoi tenere d\'occhio su $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Scegli i componenti che ThrottleIQ deve seguire. Calcoleremo l\'usura in base al contachilometri e ti avviseremo prima delle scadenze.';

  @override
  String get recommended => 'Consigliati';

  @override
  String get selectAll => 'Seleziona tutto';

  @override
  String get clear => 'Deseleziona';

  @override
  String trackChecks(Object enabledCount) {
    return 'Segui $enabledCount controlli';
  }

  @override
  String get savePreferences => 'Salva preferenze';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory di $categoryItemsCount attivi';
  }

  @override
  String get noActiveBike => 'Nessuna moto attiva';

  @override
  String get addMotorcycleGarageTrack =>
      'Aggiungi una moto al garage per seguire la manutenzione.';

  @override
  String get syncOdo => 'Sincr. km';

  @override
  String get customize => 'Personalizza';

  @override
  String get log => 'Segna';

  @override
  String get resetServiceLog => 'Azzera registro tagliandi';

  @override
  String get trackedChecks => 'Controlli seguiti';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount seguiti';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Tutti ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Da vedere ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Ancora nessun controllo seguito. Tocca \"Personalizza\" qui sopra per sceglierli.';

  @override
  String get noChecksMatchingThis =>
      'Nessun controllo corrisponde a questo filtro.';

  @override
  String get serviceHistory => 'Storico tagliandi';

  @override
  String total(Object totalCost) {
    return 'Totale: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Ancora nessun tagliando segnato.';

  @override
  String get whenServiceBikeLog =>
      'Quando fai il tagliando alla moto, segnalo qui per azzerare gli intervalli.';

  @override
  String get switchBike => 'Cambia moto';

  @override
  String get switchAction => 'Cambia';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Manutenzione immediata consigliata';

  @override
  String get upcomingScheduledMaintenance =>
      'Manutenzione programmata in arrivo';

  @override
  String get allSystemsNominal => 'Tutto in ordine';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Tutti i $total componenti seguiti sono in buono stato';
  }

  @override
  String get dueSoonTitle => 'A breve';

  @override
  String get whatWouldLikeMaintain => 'Cosa vuoi tenere in ordine?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Non tutti vogliono seguire ogni cosa. Scegli le voci che ti interessano per $displayName, oppure tocca per modificare gli intervalli e aggiungere specifiche (marca dell\'olio, date/misure delle gomme):';
  }

  @override
  String get essentials4 => 'Essenziali (4)';

  @override
  String get all8Items => 'Tutte le 8 voci';

  @override
  String get savingPreferences => 'Salvataggio preferenze...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Inizia a seguire ($enabledCount voci)';
  }

  @override
  String get seeAll20Checks =>
      'Vedi tutti i 20+ controlli e la configurazione avanzata';

  @override
  String get dueSoon => 'A breve';

  @override
  String intervalEvery(Object imperial) {
    return 'Ogni $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Ultima volta: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded =>
      'Nessun intervento precedente registrato';

  @override
  String get edit => 'Modifica';

  @override
  String get deleteLog => 'Elimina voce';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Vuoi davvero eliminare questa voce ($displayLabel)?';
  }

  @override
  String get trackDashboard => 'Segui nella dashboard';

  @override
  String get calculateWearMonitorInterval =>
      'Calcola l\'usura e segue l\'intervallo';

  @override
  String get serviceInterval => 'Intervallo';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervallo in distanza ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Inserisci un numero positivo';

  @override
  String get specificationsExtraInfo => 'Specifiche e altre info';

  @override
  String get optionalText => 'Testo facoltativo';

  @override
  String get specsOilGradeTyre =>
      'Specifiche (tipo di olio, misure e date gomme...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Visibile sulla scheda manutenzione per averle sott\'occhio.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Contachilometri sincronizzato a $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Sincronizza km';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Allinea ThrottleIQ con $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Hai guidato offline o senza registrare col telefono? Fotografa il cruscotto o il tachimetro della moto, oppure inserisci qui sotto i km attuali.';

  @override
  String get scanningInstrumentCluster => 'Scansione del cruscotto...';

  @override
  String get takePhoto => 'Scatta foto';

  @override
  String get fromPhotos => 'Dalle foto';

  @override
  String get currentAppOdometer => 'Km attuali nell\'app:';

  @override
  String get physicalInstrumentClusterReading => 'Km letti sul cruscotto *';

  @override
  String get enterValidPositiveNumber => 'Inserisci un numero positivo valido';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit aggiunti (giri offline conteggiati)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit in meno (ricalibrazione della base)';
  }

  @override
  String get confirmSyncOdometer => 'Conferma e sincronizza';

  @override
  String get resetSelectedItems => 'Azzerare le voci selezionate?';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" viene segnato come fatto oggi ai km attuali della moto, e la sua scadenza riparte da zero. Lo storico resta.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount voci vengono segnate come fatte oggi ai km attuali della moto, e le loro scadenze ripartono da zero. Lo storico resta.';
  }

  @override
  String get reset => 'Azzera';

  @override
  String get n1ItemResetServiced =>
      '1 voce azzerata e segnata come fatta oggi.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count voci azzerate e segnate come fatte oggi.';
  }

  @override
  String get resetServiceLogTitle => 'Azzera registro tagliandi';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Spunta gli interventi appena fatti su $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Le voci selezionate vengono segnate come fatte oggi ai km attuali, e la loro scadenza riparte da zero. Non viene eliminato nulla.';

  @override
  String get noTrackedChecksYet =>
      'Ancora nessun controllo seguito. Prima impostane qualcuno in \"Personalizza\".';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount di $remindersCount selezionati';
  }

  @override
  String get selectItemsReset => 'Seleziona le voci da azzerare';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Fatto l\'ultima volta $kmSinceService $unit fa';
  }

  @override
  String get cropBikePhoto => 'Ritaglia foto della moto';

  @override
  String get bikeAdded => 'Moto aggiunta.';

  @override
  String get setServiceIntervals => 'Imposta gli intervalli';

  @override
  String get editBike => 'Modifica moto';

  @override
  String get addPhoto => 'Aggiungi foto';

  @override
  String get crop => 'Ritaglia';

  @override
  String get replace => 'Sostituisci';

  @override
  String odometerReadingKm(String unit) {
    return 'Lettura contachilometri ($unit)';
  }

  @override
  String get bikeColor => 'Colore moto';

  @override
  String get saveChanges => 'Salva modifiche';

  @override
  String get bikeNotFound => 'Moto non trovata';

  @override
  String archived(Object displayName) {
    return '$displayName (archiviata)';
  }

  @override
  String get discussThisBike => 'Parla di questa moto';

  @override
  String get unarchiveBike => 'Ripristina moto';

  @override
  String get archiveDeleteBike => 'Archivia o elimina moto';

  @override
  String get totalDistance => 'Distanza totale';

  @override
  String get totalRides => 'Giri totali';

  @override
  String get odometer => 'Contachilometri';

  @override
  String get engine => 'Motore';

  @override
  String get rideHistory => 'Cronologia giri';

  @override
  String get importGpxAction => 'Importa GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Giro importato: $distance. Ora conta nella distanza di questa moto.';
  }

  @override
  String get gpxImportTooLarge =>
      'Questo file è troppo grande da importare (massimo 10 MB o 100.000 punti).';

  @override
  String get gpxImportNotGpx => 'Questo non è un file GPX.';

  @override
  String get gpxImportNoTrack =>
      'Questo file GPX non contiene una traccia con orari da importare.';

  @override
  String get gpxImportOverlapsRide =>
      'Hai già un giro in questo orario, quindi questo non è stato importato.';

  @override
  String get noRidesYetThis => 'Ancora nessun giro per questa moto';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Rimuovere $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'L\'archiviazione nasconde questa moto dal garage e dalla scelta della moto. Dopo 90 giorni la moto, tutti i suoi giri e i suoi registri vengono eliminati definitivamente. Fino ad allora puoi ripristinarla.';

  @override
  String get deleteBikeAllIts => 'Elimina la moto e tutti i suoi giri';

  @override
  String get archiveBikeKeepRides => 'Archivia la moto (conserva i giri)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Impossibile archiviare questa moto: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Impossibile eliminare questa moto: $e';
  }

  @override
  String get bikeBackGarage => 'La moto è di nuovo nel tuo garage';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Impossibile ripristinare questa moto: $e';
  }

  @override
  String get deleteBikeQuestion => 'Eliminare la moto e tutti i suoi giri?';

  @override
  String get usingDefaultServiceIntervals =>
      'Intervalli di manutenzione predefiniti';

  @override
  String get serviceMaintenance => 'Tagliandi e manutenzione';

  @override
  String nextSummary(Object summary) {
    return 'Prossimo: $summary';
  }

  @override
  String get intervals => 'Intervalli';

  @override
  String get viewAll => 'Vedi tutto';

  @override
  String get yourBikesTitle => 'Le tue moto';

  @override
  String get viewProfile => 'Vedi profilo';

  @override
  String get myPlaces => 'I miei luoghi';

  @override
  String get noBikesYet => 'Ancora nessuna moto';

  @override
  String get addFirstBikeGet => 'Aggiungi la tua prima moto per iniziare';

  @override
  String get setActive => 'Rendi attiva';

  @override
  String get totalLower => 'totale';

  @override
  String get ridesLower => 'giri';

  @override
  String get lastRide => 'ultimo giro';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Moto archiviate ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount giri · $totalDistanceM';
  }

  @override
  String get unarchive => 'Ripristina';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Moto in rimessaggio ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Promemoria in pausa';

  @override
  String get hibernatedRemindersPausedLong =>
      'In rimessaggio: i promemoria dei tagliandi sono in pausa. Riattiva la moto per vedere cosa è in scadenza; i controlli a tempo riprendono da dove si erano fermati.';

  @override
  String get wakeBike => 'Riattiva';

  @override
  String get hibernateBike => 'Rimessaggio';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (in rimessaggio)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Mettere $bikeName in rimessaggio?';
  }

  @override
  String get hibernateBikeBody =>
      'Per una moto che resta ferma per un po\', ad esempio durante un restauro. Non viene eliminato nulla: giri, storie, registri e foto restano. La moto esce dall\'elenco del garage e dalla scelta della moto, e tutti i suoi promemoria dei tagliandi vanno in pausa. Riattivala quando vuoi da \"Moto in rimessaggio\" in fondo al garage; i controlli a tempo riprendono da dove si erano fermati.';

  @override
  String get bikeHibernatedSnack => 'Moto in rimessaggio. Promemoria in pausa.';

  @override
  String get myFollowers => 'I miei follower';

  @override
  String get onlyMe => 'Solo io';

  @override
  String get blockedUsers => 'Utenti bloccati';

  @override
  String get noBlockedUsers => 'Nessun utente bloccato';

  @override
  String get errorLoadingUser => 'Errore nel caricamento dell\'utente';

  @override
  String get unknownUser => 'Utente sconosciuto';

  @override
  String get unblock => 'Sblocca';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Impossibile salvare il profilo: $e';
  }

  @override
  String get editProfile => 'Modifica profilo';

  @override
  String get displayName => 'Nome visualizzato';

  @override
  String get nickname => 'Soprannome';

  @override
  String get shownCardsFeed => 'Mostrato su schede e feed';

  @override
  String get usernameField => 'Nome utente';

  @override
  String get n320LettersNumbers => '3-20 lettere, numeri o underscore';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Chi può vedere il mio profilo';

  @override
  String get everyone => 'Tutti';

  @override
  String get mutuals => 'Reciproci';

  @override
  String get whoCanSeeBikes => 'Chi può vedere le mie moto';

  @override
  String get garageProfileSeparateFrom =>
      'Il garage sul tuo profilo. È separato da chi può vedere il profilo stesso.';

  @override
  String get tellRidersAboutYourself =>
      'Racconta qualcosa di te agli altri motociclisti';

  @override
  String get goodBioGetsMore => 'Una buona bio ti porta più follower.';

  @override
  String get eGFzS =>
      'es. \"In sella a una FZ-S da Bologna. Turismo nel weekend. Caffè e curve.\"';

  @override
  String get saveBio => 'Salva bio';

  @override
  String get privacySafety => 'Privacy e sicurezza';

  @override
  String get manageAccountsHaveBlocked =>
      'Gestisci gli account che hai bloccato';

  @override
  String get seeDemoFeatureTour => 'Vedi demo e tour delle funzioni';

  @override
  String get replayInteractiveFeatureGuides =>
      'Rivedi le guide interattive alle funzioni e alla sicurezza';

  @override
  String get sendBugReport => 'Invia segnalazione bug';

  @override
  String get somethingBrokenLetTeam => 'Qualcosa non va? Dillo al team';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountQuestion => 'Eliminare l\'account?';

  @override
  String get thisActionIrreversibleAll =>
      'Non si può annullare. Il tuo accesso e tutto ciò che è salvato su questo telefono vengono eliminati subito. I tuoi dati nel cloud (profilo, giri e tracce GPS, moto, contatti di emergenza, post e messaggi) vengono eliminati a mano entro 30 giorni dalla tua richiesta. Per richiederlo, scrivi a hello@blankframe.tech dall\'indirizzo con cui ti sei registrato.';

  @override
  String get deletePermanently => 'Elimina definitivamente';

  @override
  String get deletingAccount => 'Eliminazione account...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Errore nell\'eliminazione dell\'account: $e';
  }

  @override
  String get syncIssues => 'Errori di sincronizzazione';

  @override
  String get n1UpdateCouldntBe => '1 aggiornamento non è stato inviato';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count aggiornamenti non sono stati inviati';
  }

  @override
  String get rideShare => 'Condivisione giro';

  @override
  String get endingLiveShare => 'Chiusura di una condivisione in diretta';

  @override
  String get maintenanceLog => 'Registro manutenzione';

  @override
  String get cloudUpdate => 'Aggiornamento cloud';

  @override
  String get everythingSynced => 'È tutto sincronizzato';

  @override
  String get synced => 'Sincronizzato';

  @override
  String get couldntSyncYetWell =>
      'Sincronizzazione non ancora riuscita. Continueremo a provare in background.';

  @override
  String get discardThisUpdate => 'Scartare questo aggiornamento?';

  @override
  String get itWontBeSent => 'Non verrà inviato. Non si può annullare.';

  @override
  String get signViewProfile => 'Accedi per vedere il tuo profilo';

  @override
  String get userBlocked => 'Utente bloccato';

  @override
  String get reportUser => 'Segnala utente';

  @override
  String get blockUser => 'Blocca utente';

  @override
  String couldntBlockRider(String error) {
    return 'Impossibile bloccare questo motociclista: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Link con password (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Ogni giro viene condiviso su /r/@username, e il link conserva il punto in cui è finito l\'ultimo giro (utile se ti cade il telefono). Può aprirlo solo chi ha la tua password. Disattivato di default. Il pulsante Condividi durante un giro crea comunque un link valido solo per quel giro.';

  @override
  String get publicLiveLinkPasswordTitle => 'Password del link';

  @override
  String get publicLiveLinkPasswordBody =>
      'Chi apre il tuo link deve inserirla. Usa almeno 12 caratteri e dalla solo a persone di cui ti fidi. Una nuova password disattiva quella vecchia. I giri si vedranno in diretta a partire dal prossimo.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Usa almeno 12 caratteri.';

  @override
  String get publicLiveLinkChangePassword => 'Cambia password';

  @override
  String get publicLiveLinkSave => 'Salva';

  @override
  String get audienceAnyFollower => 'Chiunque ti segua';

  @override
  String get tapEditFinishSetting =>
      'Tocca Modifica per completare il tuo profilo';

  @override
  String get riderNotFound => 'Motociclista non trovato';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'In sella con noi dal $createdAt';
  }

  @override
  String get followersLabel => 'follower';

  @override
  String get followingLabel => 'seguiti';

  @override
  String get message => 'Messaggio';

  @override
  String get totalDistanceLower => 'distanza totale';

  @override
  String get ridesLogged => 'giri registrati';

  @override
  String get badges => 'Badge';

  @override
  String get noBadgesEarnedYet => 'Ancora nessun badge ottenuto';

  @override
  String get myGarageLower => 'Il mio garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Chi può vedere le mie moto — cambialo in Modifica';

  @override
  String get thisProfilePrivate => 'Questo profilo è privato';

  @override
  String get youreOffline => 'Sei offline';

  @override
  String get couldntLoadProfile => 'Impossibile caricare il profilo';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Azzera $count voci',
      one: 'Azzera 1 voce',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides giri',
      one: '1 giro',
    );
    return 'Verranno eliminati definitivamente $_temp0, i relativi percorsi e il registro manutenzione di questa moto, sia su questo telefono sia nel cloud. Scrivi \"$expected\" per confermare.';
  }

  @override
  String get svcTypeOilChange => 'Cambio olio';

  @override
  String get svcTypeAirFilter => 'Filtro aria';

  @override
  String get svcTypeChain => 'Grasso catena';

  @override
  String get svcTypeTire => 'Controllo gomme';

  @override
  String get svcTypeRadiatorCoolant => 'Radiatore / liquido';

  @override
  String get svcTypeFrontDiscPads => 'Pastiglie anteriori';

  @override
  String get svcTypeRearDrumPads => 'Ganasce posteriori';

  @override
  String get svcTypeBrakeFluid => 'Liquido freni';

  @override
  String get svcTypeSparkPlug => 'Candela';

  @override
  String get svcTypeBattery => 'Batteria';

  @override
  String get svcTypeValveClearance => 'Gioco valvole';

  @override
  String get svcTypeClutchCable => 'Cavo frizione';

  @override
  String get svcTypeSuspension => 'Sospensioni';

  @override
  String get svcTypeOilFilter => 'Filtro olio';

  @override
  String get svcTypeChainTension => 'Tensione catena';

  @override
  String get svcTypeBrakeRotors => 'Dischi freno';

  @override
  String get svcTypeForkSeals => 'Olio e paraoli forcella';

  @override
  String get svcTypeWheelBearings => 'Cuscinetti ruote';

  @override
  String get svcTypeDriveBelt => 'Cinghia trasm.';

  @override
  String get svcTypeThrottleCables => 'Gas e cavi';

  @override
  String get svcTypeFuel => 'Benzina';

  @override
  String get svcTypeCustom => 'Personalizzato';

  @override
  String get svcDescOilChange =>
      'Scarica l\'olio motore e metti lubrificante nuovo.';

  @override
  String get svcDescOilFilter =>
      'Sostituisci il filtro olio per evitare accumuli di impurità.';

  @override
  String get svcDescAirFilter =>
      'Pulisci o sostituisci il filtro di aspirazione per un flusso d\'aria ottimale.';

  @override
  String get svcDescChain =>
      'Pulisci lo sporco della strada e ingrassa la catena.';

  @override
  String get svcDescChainTension =>
      'Controlla il gioco della catena e allinea la ruota posteriore.';

  @override
  String get svcDescTire =>
      'Controlla pressione, usura del battistrada e screpolature delle gomme.';

  @override
  String get svcDescRadiatorCoolant =>
      'Svuota e riempi il circuito del liquido di raffreddamento.';

  @override
  String get svcDescFrontDiscPads =>
      'Controlla lo spessore del materiale d\'attrito delle pastiglie anteriori.';

  @override
  String get svcDescRearDrumPads =>
      'Controlla le pastiglie posteriori o le ganasce del tamburo.';

  @override
  String get svcDescBrakeFluid => 'Spurga e rabbocca il liquido freni DOT.';

  @override
  String get svcDescSparkPlug =>
      'Controlla la distanza degli elettrodi o sostituisci le candele.';

  @override
  String get svcDescBattery =>
      'Controlla tensione ai morsetti, collegamenti e stato di carica.';

  @override
  String get svcDescValveClearance =>
      'Misura e regola il gioco delle valvole di aspirazione / scarico.';

  @override
  String get svcDescClutchCable =>
      'Controlla il gioco della leva e lubrifica il cavo frizione.';

  @override
  String get svcDescThrottleCables =>
      'Controlla il gioco e il ritorno del gas e lubrifica i cavi.';

  @override
  String get svcDescSuspension =>
      'Controlla lo smorzamento del mono e le boccole del leveraggio.';

  @override
  String get svcDescForkSeals =>
      'Controlla se i paraoli della forcella trasudano e cambia l\'olio forcella.';

  @override
  String get svcDescBrakeRotors =>
      'Misura lo spessore dei dischi e controlla che non siano deformati.';

  @override
  String get svcDescWheelBearings =>
      'Controlla gioco e ruvidità dei cuscinetti delle ruote anteriore e posteriore.';

  @override
  String get svcDescDriveBelt =>
      'Controlla flessione, stato dei denti e tensione della cinghia.';

  @override
  String get svcDescFuel => 'Segui rifornimenti, autonomia e tipo di benzina.';

  @override
  String get svcDescCustom => 'Controllo di manutenzione definito da te.';

  @override
  String get maintCatEngine => 'Motore e liquidi';

  @override
  String get maintCatDrivetrain => 'Trasmissione e comandi';

  @override
  String get maintCatBraking => 'Impianto frenante';

  @override
  String get maintCatChassisElectrical => 'Ciclistica ed elettrico';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · in ritardo di $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · tra $km km';
  }

  @override
  String get noReviewsYet => 'Nessuna recensione';

  @override
  String get pickLocationMapFirst => 'Prima scegli la posizione sulla mappa.';

  @override
  String get takeAPhoto => 'Scatta una foto';

  @override
  String get chooseFromGallery => 'Scegli dalla galleria';

  @override
  String get couldNotOpenCamera =>
      'Impossibile aprire la fotocamera o la galleria.';

  @override
  String get couldntLookThatSpot =>
      'Impossibile trovare quel punto — descrivilo a parole tue.';

  @override
  String get photoDidntUploadSaving =>
      'Foto non caricata — il luogo viene salvato senza.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Impossibile aggiungere il luogo: $e';
  }

  @override
  String get addPhotoOptional => 'Aggiungi una foto (facoltativa)';

  @override
  String get shopfrontPictureMakesThis =>
      'Una foto dell\'insegna rende il posto facile da riconoscere';

  @override
  String get couldntLoadThatPhoto => 'Impossibile caricare quella foto';

  @override
  String get replacePhoto => 'Sostituisci foto';

  @override
  String get removePhoto => 'Rimuovi foto';

  @override
  String get addPlace => 'Aggiungi luogo';

  @override
  String get location => 'Posizione';

  @override
  String get category => 'Categoria';

  @override
  String get nameStar => 'Nome *';

  @override
  String get eGRahmanMotors => 'es. Rahman Motors';

  @override
  String get addressOptional => 'Indirizzo (facoltativo)';

  @override
  String get eGBesideOmuk => 'es. Accanto alla Omuk School, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Scrivilo come lo diresti a un amico — punti di riferimento, non un indirizzo formale. \"Accanto alla Omuk School\" o \"subito dopo la rotonda di Mirpur 10\" qui aiuta molto di più.';

  @override
  String get lookingUp => 'Ricerca…';

  @override
  String get usePinsArea => 'Usa la zona del segnaposto';

  @override
  String get phoneOptional => 'Telefono (facoltativo)';

  @override
  String get hoursOptional => 'Orari (facoltativi)';

  @override
  String get eG9am9pm => 'es. 9:00 - 21:00, o 24/7';

  @override
  String get haventAddedAnyPlaces => 'Non hai ancora aggiunto nessun luogo';

  @override
  String verified(Object displayName) {
    return '$displayName · Verificato';
  }

  @override
  String get youveAlreadyReviewedThis => 'Hai già recensito questo luogo.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Impossibile inviare la recensione: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Foto non caricate ($e). La recensione è conservata — tocca Invia per riprovare.';
  }

  @override
  String get place => 'Luogo';

  @override
  String get placeNotFound => 'Luogo non trovato';

  @override
  String get addReview => 'Aggiungi la tua recensione';

  @override
  String get rateThisPlace => 'Valuta questo luogo';

  @override
  String get shareExperience => 'Racconta la tua esperienza...';

  @override
  String get submitReview => 'Invia recensione';

  @override
  String get reviews => 'Recensioni';

  @override
  String get noReviewsYetBe =>
      'Ancora nessuna recensione — scrivi tu la prima!';

  @override
  String get officialPoint => 'Punto ufficiale';

  @override
  String get n00Reviews => '★ 0 (0 recensioni)';

  @override
  String get couldntOpenMapsApp =>
      'Impossibile aprire un\'app di mappe per le indicazioni';

  @override
  String get couldntOpenDialler =>
      'Impossibile aprire il telefono per chiamare';

  @override
  String get call => 'Chiama';

  @override
  String get youLabel => 'Tu';

  @override
  String get recordThisRideThrottleiq =>
      'Registrare questo giro con ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Le indicazioni te le dà la tua app di mappe. Intanto ThrottleIQ può registrare il tragitto in background.';

  @override
  String get recordGo => 'Registra e vai';

  @override
  String get justDirections => 'Solo indicazioni';

  @override
  String get dontAskAgain => 'Non chiedere più';

  @override
  String get noNewPlacesFound => 'Nessun nuovo luogo trovato nelle vicinanze';

  @override
  String couldNotImportNearby(Object e) {
    return 'Impossibile importare i luoghi vicini: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Importa i luoghi vicini da OpenStreetMap';

  @override
  String get allFilter => 'Tutti';

  @override
  String get browseRoutes => 'Sfoglia i percorsi →';

  @override
  String get openSettings => 'Apri impostazioni';

  @override
  String get placesCommunityNote =>
      'Questa mappa la fanno motociclisti come te. Più luoghi aggiunge chi gira nella tua zona, più diventa utile. Conosci una buona officina? Aggiungila.';

  @override
  String get inviteFriendsNote =>
      'In moto con gli amici è più bello. Invita le persone con cui giri.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Registro i miei giri in moto con ThrottleIQ. Scaricala e vieni a girare con me: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Ancora nessun luogo nelle vicinanze';

  @override
  String get addGarageFuelPump =>
      'Aggiungi un\'officina, un distributore, un negozio di ricambi o un bar per motociclisti per aiutare gli altri.';

  @override
  String get addPlaceLower => 'Aggiungi luogo';

  @override
  String get placesHubTabPlaces => 'Luoghi';

  @override
  String get placesHubTabRoutes => 'Percorsi';

  @override
  String get placesHubTabSaved => 'Salvati';

  @override
  String get placesSearchHint =>
      'Cerca distributori, officine, bar per motociclisti…';

  @override
  String get placesClearSearch => 'Cancella ricerca';

  @override
  String get placesFiltersTooltip => 'Filtri';

  @override
  String get placesMapView => 'Mappa';

  @override
  String get placesFullMap => 'Mappa a schermo intero';

  @override
  String get placesExitFullMap => 'Esci da schermo intero';

  @override
  String get placesListView => 'Elenco';

  @override
  String get placesLocateMe => 'Centra su di me';

  @override
  String get placesRadiusLabel => 'Raggio di ricerca';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Ordina per';

  @override
  String get placesSortDistance => 'Più vicini';

  @override
  String get placesSortRating => 'Voto più alto';

  @override
  String get placesVerifiedOnly => 'Solo luoghi verificati';

  @override
  String get placesVerifiedOnlyHint => 'Controllati dal team di ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'Servizi';

  @override
  String get placesFiltersReset => 'Azzera';

  @override
  String get placesNoMatches => 'Nessun luogo trovato';

  @override
  String get placesNoMatchesHint =>
      'Prova con un raggio più ampio, un\'altra categoria o meno filtri.';

  @override
  String get placesClearFilters => 'Togli filtri';

  @override
  String placesWidenRadius(String km) {
    return 'Cerca entro $km km';
  }

  @override
  String get placesSearchWider => 'Cerca più lontano';

  @override
  String placesSearchingWider(String km) {
    return 'Ricerca più ampia: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Niente entro $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Per ora hai raggiunto il limite della ricerca ampia. Vedi solo i luoghi vicini; riprova più tardi.';

  @override
  String get placesWideSearchCoolDown =>
      'Aspetta qualche secondo prima di cercare di nuovo più lontano.';

  @override
  String get placesWideSearchPaused =>
      'La ricerca ampia è disattivata finché ThrottleIQ è oltre il suo limite giornaliero sul server.';

  @override
  String get placesWideSearchFailed =>
      'Impossibile cercare più lontano. Controlla la connessione e riprova.';

  @override
  String get placeTagOpen24h => 'Aperto 24/7';

  @override
  String get placeTagOctane95 => '95 ottani';

  @override
  String get placeTagDigitalPayment => 'Pagamento digitale';

  @override
  String get placeTagEfiDiagnostics => 'Diagnosi EFI';

  @override
  String get placeTagPunctureRepair => 'Riparazione gomme';

  @override
  String get placeTagPaddockStand => 'Cavalletto da box';

  @override
  String get placeTagGenuineParts => 'Ricambi originali';

  @override
  String get placeTagBikeParking => 'Parcheggio moto';

  @override
  String get placeTagRestrooms => 'Bagni';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Verificato';

  @override
  String get placeRiderApproved => 'Ok dei motociclisti';

  @override
  String get placeRiderApprovedHint =>
      'Valutato 4.5★ o più da almeno 5 motociclisti di ThrottleIQ';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motociclisti',
      one: '1 motociclista',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Salva';

  @override
  String get placeSavedLabel => 'Salvato';

  @override
  String get placeSavedSnack =>
      'Salvato — lo trovi nella scheda Salvati, anche offline';

  @override
  String get placeUnsavedSnack => 'Rimosso dai luoghi salvati';

  @override
  String get placeSaveFailed => 'Impossibile aggiornare i luoghi salvati';

  @override
  String radarWithin(String km) {
    return 'entro $km km';
  }

  @override
  String get placesScanOsmTitle => 'Qui non c\'è ancora nulla sulla mappa';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ può prendere distributori, officine e negozi di ricambi di questa zona da OpenStreetMap, la mappa libera della community. Parte solo quando tocchi e non aggiunge mai un luogo due volte.';

  @override
  String get placesScanOsm => 'Cerca su OpenStreetMap';

  @override
  String get placesScanning => 'Ricerca in corso…';

  @override
  String get placesOsmDialogTitle => 'Importare da OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Aggiunge i distributori, le officine e i negozi di ricambi entro $km km che OpenStreetMap conosce e ThrottleIQ non ancora. I luoghi già presenti non vengono duplicati.';
  }

  @override
  String get placesOsmImportAction => 'Importa';

  @override
  String get placesMoreActions => 'Altro';

  @override
  String get placesAddedByMe => 'Luoghi aggiunti da me';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ non può vedere la tua posizione';

  @override
  String get placesAllowLocation => 'Consenti posizione';

  @override
  String get placesGpsOffTitle => 'Il GPS è spento';

  @override
  String get placesOfflineTitle => 'Sei offline';

  @override
  String get placesOfflineBody =>
      'Per i luoghi vicini serve una connessione. I luoghi salvati funzionano anche offline.';

  @override
  String get placesOpenSaved => 'Apri luoghi salvati';

  @override
  String get savedPlacesEmptyTitle => 'Ancora nessun luogo salvato';

  @override
  String get savedPlacesEmptyBody =>
      'Tocca il segnalibro su un luogo per tenerlo qui. I luoghi salvati funzionano anche senza campo.';

  @override
  String get savedPlacesContributedBody =>
      'Vedi e gestisci i posti che hai aggiunto per gli altri motociclisti.';

  @override
  String get addPlaceFeaturesLabel => 'Servizi (facoltativi)';

  @override
  String get addPlaceFeaturesHint =>
      'Cosa farà piacere sapere al prossimo motociclista?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count luoghi',
      one: '1 luogo',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Impossibile aggiornare la visibilità: $e';
  }

  @override
  String get deleteRouteQuestion => 'Eliminare il percorso?';

  @override
  String get thisRemovesSavedRoute =>
      'Il percorso salvato verrà rimosso. Il giro da cui proviene non cambia.';

  @override
  String get deleteRouteTitle => 'Elimina percorso';

  @override
  String get routeNotFound => 'Percorso non trovato';

  @override
  String get turns => 'Svolte';

  @override
  String get ridden => 'Fatto';

  @override
  String get privateLabel => 'Privato';

  @override
  String get anyRiderCanFind =>
      'Qualsiasi motociclista può trovare e fare questo percorso';

  @override
  String get onlyCanSeeThis => 'Solo tu puoi vedere questo percorso';

  @override
  String get startNavigation => 'Avvia navigazione';

  @override
  String get turnByTurn => 'Svolta per svolta';

  @override
  String get derivedFromRecordedTrack =>
      'Ricavate dalla traccia registrata — le distanze sono lungo il percorso.';

  @override
  String get sharedByAnotherRider => 'Condiviso da un altro motociclista';

  @override
  String sharedBy(Object value) {
    return 'Condiviso da $value';
  }

  @override
  String get canRideItBut =>
      'Puoi farlo, ma solo il proprietario può modificarlo o eliminarlo.';

  @override
  String get locationPermissionOffSo =>
      'Il permesso di posizione è disattivato, quindi non è possibile seguire le svolte. Attivalo nelle Impostazioni per navigare.';

  @override
  String get locationServicesOffTurn =>
      'La localizzazione è disattivata. Attivala per navigare.';

  @override
  String get thisRouteHasNo => 'Questo percorso non ha una traccia da seguire.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Fuori percorso — a $distanceM dalla linea';
  }

  @override
  String get remaining => 'Rimanente';

  @override
  String get eta => 'Arrivo';

  @override
  String get end => 'Termina';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String navInDistance(Object distance) {
    return 'tra $distance';
  }

  @override
  String get navArrivedStillRecording =>
      'Destinazione raggiunta — registrazione ancora attiva';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Indicazioni disattivate. Il giro è ancora in registrazione.';

  @override
  String get navStopGuidance => 'Ferma indicazioni';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns svolte';
  }

  @override
  String get navRecordsRideExplainer =>
      'Seguire questo percorso registra un giro, proprio come il pulsante Registra.';

  @override
  String get navAttachExplainer =>
      'Le indicazioni verranno aggiunte al giro che stai già registrando.';

  @override
  String get navStartRideAndGuide => 'Inizia giro con indicazioni';

  @override
  String get navGuideOnThisRide => 'Indicazioni in questo giro';

  @override
  String followedRoutePill(Object name) {
    return 'Seguito $name';
  }

  @override
  String get routes => 'Percorsi';

  @override
  String get myRoutes => 'I miei percorsi';

  @override
  String get discover => 'Scopri';

  @override
  String get noSavedRoutesYet => 'Ancora nessun percorso salvato';

  @override
  String get noPublicRoutesYet => 'Ancora nessun percorso pubblico';

  @override
  String get finishRideThenTap =>
      'Finisci un giro, poi tocca \"Salva come percorso\" nella schermata di condivisione.';

  @override
  String get publicRoutesOtherRiders =>
      'Qui appariranno i percorsi pubblici salvati da altri motociclisti.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · fatto $timesRidden×';
  }

  @override
  String get thisRideHasNo =>
      'Questo giro non ha una traccia da salvare come percorso.';

  @override
  String get routeSaved => 'Percorso salvato';

  @override
  String get loadingTrack => 'Caricamento traccia…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount punti';
  }

  @override
  String get routeName => 'Nome percorso';

  @override
  String get eGDhakaMawa => 'es. Bologna – Passo della Futa di mattina';

  @override
  String get giveRouteName => 'Dai un nome al percorso';

  @override
  String get roadSurfaceBestTime =>
      'Fondo stradale, quando conviene andarci, dove fermarsi…';

  @override
  String get saveRoute => 'Salva percorso';

  @override
  String get topSpeed => 'Velocità max';

  @override
  String get bestScore => 'Punteggio migliore';

  @override
  String get allRides => 'Tutti i giri';

  @override
  String get noRidesYetDot => 'Ancora nessun giro.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$shownCount di $sortedCount';
  }

  @override
  String get distanceLower => 'distanza';

  @override
  String get topLower => 'max';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount frenate brusche',
      one: '1 frenata brusca',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount strappi',
      one: '1 strappo',
    );
    return '$_temp0 · $rapidAccelCount accel. brusche · $_temp1';
  }

  @override
  String get journey => 'Il tuo viaggio';

  @override
  String get goRideStartJourney => 'Fai un giro per iniziare il tuo viaggio.';

  @override
  String get totalKm => 'km totali';

  @override
  String level(Object level, Object rank) {
    return 'Livello $level · $rank';
  }

  @override
  String get distanceOverTime => 'Distanza nel tempo';

  @override
  String get avgSpeedOverTime => 'Velocità media nel tempo';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount di $badgesCount ottenuti';
  }

  @override
  String get avgSpeedLower => 'vel. media';

  @override
  String get topSpeedLower => 'vel. max';

  @override
  String get score => 'punteggio';

  @override
  String get recentRides => 'Giri recenti';

  @override
  String get rides => 'I tuoi giri';

  @override
  String shown(Object showing, Object total) {
    return '$showing di $total mostrati';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount di $badgesCount ottenuti';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Tu: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Prossimo: $def — mancano $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Tutti i livelli ottenuti. Qui non c\'è altro da inseguire.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Ottenuto. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Sei a $progress di $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Ancora troppo pochi giri';

  @override
  String get ridesAnalyticsTab => 'Analisi';

  @override
  String get ridesHistoryTab => 'Cronologia';

  @override
  String riderLevel(int level) {
    return 'Livello $level';
  }

  @override
  String get chartDistancePerRide => 'Distanza per giro';

  @override
  String get chartWeeklyDistance => 'Distanza per settimana';

  @override
  String get chartAvgSpeed => 'Velocità media';

  @override
  String get chartTopSpeed => 'Velocità max';

  @override
  String get chartRideDuration => 'Durata dei giri';

  @override
  String get chartMovingVsStopped => 'In marcia e fermo';

  @override
  String get chartJamTime => 'Tempo nel traffico';

  @override
  String get chartRidingScore => 'Punteggio di guida';

  @override
  String get chartHardBraking => 'Frenate brusche';

  @override
  String get chartRapidAccel => 'Accelerazioni brusche';

  @override
  String get chartOverspeed => 'Avvisi di velocità per giro';

  @override
  String get chartMaxLean => 'Piega massima per giro';

  @override
  String get chartPeakG => 'Picco di g in curva per giro';

  @override
  String get chartElevationGain => 'Dislivello in salita per giro';

  @override
  String get chartActivityCalendar => 'Giorni in sella';

  @override
  String get chartHourOfDay => 'Giri per ora del giorno';

  @override
  String get chartWeekday => 'Giorni della settimana';

  @override
  String get chartDistanceByBike => 'Distanza per moto';

  @override
  String get chartLongestRides => 'Giri più lunghi';

  @override
  String get analyticsRange7d => '7G';

  @override
  String get analyticsRange30d => '30G';

  @override
  String get analyticsRange90d => '90G';

  @override
  String get analyticsRange1y => '1A';

  @override
  String get analyticsRangeAll => 'Tutto';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Max';

  @override
  String get analyticsAvg => 'Media';

  @override
  String get analyticsTotal => 'Totale';

  @override
  String get analyticsTrend => 'vs precedente';

  @override
  String get analyticsNoTrend => 'Nessun dato precedente';

  @override
  String get analyticsInsight => 'In sintesi';

  @override
  String get analyticsData => 'Dati';

  @override
  String get analyticsDownloadData => 'Scarica dati';

  @override
  String get analyticsExportFailed => 'Impossibile esportare i dati';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Data';

  @override
  String get analyticsColWeekOf => 'Settimana del';

  @override
  String get analyticsColHour => 'Ora';

  @override
  String get analyticsColDay => 'Giorno';

  @override
  String get analyticsColBike => 'Moto';

  @override
  String get analyticsColRides => 'Giri';

  @override
  String get analyticsColMoving => 'In marcia';

  @override
  String get analyticsColStopped => 'Fermo';

  @override
  String get analyticsColLateral => 'In curva';

  @override
  String get analyticsColAccel => 'Accelerazione';

  @override
  String get analyticsColBrake => 'Frenata';

  @override
  String get analyticsColClimb => 'Salita';

  @override
  String get analyticsColDescent => 'Discesa';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'giri';

  @override
  String get analyticsUnitEvents => 'eventi';

  @override
  String get analyticsUnknownBike => 'Moto sconosciuta';

  @override
  String get yearInReviewTitle => 'Il tuo anno';

  @override
  String yearInReviewHeading(String year) {
    return 'Il mio $year su due ruote';
  }

  @override
  String get yearInReviewLongestRide => 'Giro più lungo';

  @override
  String get yearInReviewFavouriteBike => 'Moto preferita';

  @override
  String get yearInReviewShareFailed =>
      'Impossibile creare l\'immagine. Riprova.';

  @override
  String get yearInReviewLoadFailed => 'Impossibile caricare i tuoi giri.';

  @override
  String get yearInReviewRideTime => 'Tempo in sella';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Mese più intenso';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Registra i tuoi giri gratis con ThrottleIQ. Scansiona per trovarla su Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Il mio $year finora su due ruote';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs stesso periodo del $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Il tuo $year su due ruote è pronto. Tocca per vederlo e condividerlo.';
  }

  @override
  String get yearStoryCoverSub => 'I tuoi giri in breve, da ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratis su Google Play';

  @override
  String get yearStoryDistanceKicker => 'Distanza percorsa';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× il giro della Terra';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% del giro della Terra';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'Da Dhaka a Cox\'s Bazar, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'Giri quest\'anno';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'In $days giorni diversi',
      one: 'In 1 giorno',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Serie più lunga: $days giorni di fila';
  }

  @override
  String get yearStoryTimeKicker => 'Ore in sella';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'Sono $days giorni, 24 ore su 24';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Giro medio: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance percorsi in quel mese';
  }

  @override
  String get yearStoryWeekdayKicker => 'Giorno preferito per guidare';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% dei miei giri';
  }

  @override
  String get yearStoryClockKicker => 'A che ora guido';

  @override
  String get yearStoryEarlyBird => 'Mattiniero';

  @override
  String get yearStoryDaylight => 'In sella col sole';

  @override
  String get yearStorySunset => 'Cacciatore di tramonti';

  @override
  String get yearStoryNightOwl => 'Nottambulo';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% dei miei giri è iniziato all\'alba';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% dei miei giri è stato in pieno giorno';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% dei miei giri è iniziato verso il tramonto';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% dei miei giri è iniziato col buio';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Il $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Percorso: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× il mio giro medio';
  }

  @override
  String get yearStoryClimbKicker => 'Metri di salita';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× l\'Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% dell\'Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Piega più profonda';

  @override
  String get yearStoryLeanNote => 'Stimata dal GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count dei miei $total giri';
  }

  @override
  String get yearStoryGrowthKicker => 'Salto di livello';

  @override
  String yearStoryGrowthMore(String year) {
    return 'chilometri in più rispetto al $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'chilometri in più rispetto allo stesso periodo del $year';
  }

  @override
  String get yearStoryMute => 'Disattiva musica';

  @override
  String get yearStoryUnmute => 'Attiva musica';

  @override
  String get yearStoryNext => 'Pagina successiva';

  @override
  String get yearStoryPrevious => 'Pagina precedente';

  @override
  String get yearStoryReplay => 'Rivedi';

  @override
  String get yearStoryChooseYear => 'Scegli l\'anno';

  @override
  String get yearStoryShareSlide => 'Condividi';

  @override
  String get yearStoryVideoKicker => 'Ancora una cosa';

  @override
  String get yearStoryVideoTitle => 'Tutto il tuo anno in un video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds secondi con musica, in formato per Reels, Shorts e Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Crea video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Creazione del video… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Tieni aperta questa schermata.';

  @override
  String get yearStoryVideoShare => 'Condividi video';

  @override
  String get yearStoryVideoSave => 'Salva nelle foto';

  @override
  String get yearStoryVideoSaved => 'Video salvato nelle foto.';

  @override
  String get yearStoryVideoFailed => 'Impossibile creare il video. Riprova.';

  @override
  String get analyticsTapForDetails => 'Tocca un grafico per i dettagli';

  @override
  String get insightNotEnoughData =>
      'Ancora troppo pochi giri in questo periodo.';

  @override
  String insightTrendUp(String percent) {
    return 'In aumento del $percent% sul periodo precedente.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'In calo del $percent% sul periodo precedente.';
  }

  @override
  String get insightTrendFlat => 'Più o meno come nel periodo precedente.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Il tuo massimo è stato $value, il $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Guidi più spesso intorno alle $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'Il giorno in cui guidi di più: $day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike copre il $percent% della tua distanza.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Hai guidato per $current giorni di fila. Il tuo record è $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'La tua serie più lunga di giorni in sella è $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Il tuo giro più lungo è stato di $value, il $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean giri su $total non ne hanno avuti.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Hai passato da fermo il $percent% del tempo dei tuoi giri.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'La tua piega più profonda è stata di circa $value, il $date. È stimata dal GPS, quindi prendila come indicazione.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giri',
      one: '1 giro',
    );
    return 'Hai fatto $value di salita in totale in $_temp0.';
  }

  @override
  String get cropPhoto => 'Ritaglia foto';

  @override
  String get free => 'Libero';

  @override
  String get couldNotOpenThat => 'Impossibile aprire quella foto.';

  @override
  String get couldNotSaveCropped => 'Impossibile salvare la foto ritagliata.';

  @override
  String get done => 'Fatto';

  @override
  String get rotate => 'Ruota';

  @override
  String get pleaseDescribeProblemBefore =>
      'Descrivi il problema prima di inviare.';

  @override
  String get couldNotSendReport =>
      'Impossibile inviare la segnalazione. Riprova.';

  @override
  String get describeWhatHappenedUid =>
      'Descrivi cosa è successo. Il tuo UID e la versione dell\'app vengono inclusi in automatico.';

  @override
  String get eGMessagesWouldnt =>
      'es. \"I messaggi non partivano — ho ricevuto un errore sui permessi.\"';

  @override
  String get sending => 'Invio…';

  @override
  String get sendReport => 'Invia segnalazione';

  @override
  String get startCaps => 'PARTENZA';

  @override
  String get finishCaps => 'ARRIVO';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Punto n. $selectedPointIndex di $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount punti GPS • Tocca il percorso per esaminare i punti';
  }

  @override
  String get saveRouteTitle => 'Salva percorso';

  @override
  String get dragMapMovePin => 'Muovi la mappa per spostare il segnaposto';

  @override
  String get noRouteRecorded => 'Nessun percorso registrato';

  @override
  String get sortRecent => 'Recenti';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Importati $count luoghi da OpenStreetMap',
      one: 'Importato 1 luogo da OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Sei offline. Controlla la connessione a internet e riprova.';

  @override
  String get errTimeout =>
      'Ci sta mettendo troppo. Controlla la connessione e riprova.';

  @override
  String get errNoPermission =>
      'Non hai il permesso di vedere questo contenuto.';

  @override
  String get errNotFound =>
      'Elemento non trovato — potrebbe essere stato rimosso.';

  @override
  String get errTooManyRequests =>
      'Il database di ThrottleIQ è sovraccarico perché troppi motociclisti lo stanno usando in questo momento. Riprova più tardi.';

  @override
  String get overQuotaBar =>
      'Il database di ThrottleIQ è sovraccarico perché troppi motociclisti lo stanno usando in questo momento. I tuoi dati sono al sicuro su questo telefono e verranno caricati in automatico, di solito entro un giorno.';

  @override
  String get errNotReady => 'Non è ancora pronto. Riprova tra qualche minuto.';

  @override
  String get errLoadGeneric =>
      'Qualcosa è andato storto durante il caricamento. Riprova.';

  @override
  String get errUnknown => 'Si è verificato un errore sconosciuto';

  @override
  String get authUserNotFound =>
      'Nessun account trovato con questa email. Prima registrati.';

  @override
  String get authWrongPassword => 'Password errata. Riprova.';

  @override
  String get authInvalidEmail => 'Indirizzo email non valido.';

  @override
  String get authUserDisabled => 'Questo account è stato disattivato.';

  @override
  String get authOperationNotAllowed => 'L\'accesso con email non è attivo.';

  @override
  String get authTooManyRequests =>
      'Troppi tentativi di accesso. Riprova più tardi.';

  @override
  String get authInvalidCredential => 'Email o password non valida.';

  @override
  String get authEmailInUse => 'Esiste già un account con questa email.';

  @override
  String get authWeakPassword =>
      'La password è troppo debole. Usa almeno 6 caratteri.';

  @override
  String get authNetworkFailed =>
      'Errore di rete. Controlla la connessione a internet.';

  @override
  String get authAccountExistsDifferent =>
      'Esiste un account con questa email ma con un altro metodo di accesso.';

  @override
  String get errNetworkFailed =>
      'Connessione di rete non riuscita. Controlla internet.';

  @override
  String get errPermissionDenied =>
      'Permesso negato. Controlla le impostazioni del tuo account.';

  @override
  String get errGeneric => 'Qualcosa è andato storto. Riprova.';

  @override
  String get errLocationOff =>
      'La posizione è disattivata. Attiva il GPS nelle impostazioni del dispositivo per usare questa funzione.';

  @override
  String get errLocationPermission =>
      'Per questa funzione serve il permesso di posizione. Concedilo in Impostazioni → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Impossibile ottenere la tua posizione. Controlla che il GPS sia acceso e riprova.';

  @override
  String authGeneric(String error) {
    return 'Errore di autenticazione: $error';
  }

  @override
  String get placeCatFuel => 'Benzina';

  @override
  String get placeCatGarage => 'Officina';

  @override
  String get placeCatParts => 'Ricambi';

  @override
  String get placeCatAiCamera => 'Telecamera IA';

  @override
  String get placeCatPolice => 'Polizia';

  @override
  String get placeCatRecreation => 'Svago';

  @override
  String get greetLateNight1 => 'Giro notturno, eh?';

  @override
  String get greetLateNight2 => 'A quest\'ora le strade sono tue.';

  @override
  String get greetLateNight3 => 'Non dormi? Fatti un giro.';

  @override
  String greetLateNight4(String name) {
    return 'Strade vuote, $name.';
  }

  @override
  String get greetLateNight5 => 'Là fuori ci sei solo tu.';

  @override
  String get greetEarlyMorning1 => 'Anticipa il traffico.';

  @override
  String get greetEarlyMorning2 => 'Motore freddo, strade libere.';

  @override
  String get greetEarlyMorning3 => 'I km all\'alba hanno un altro sapore.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Già in piedi, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'In strada prima di tutti.';

  @override
  String greetMorning1(String name) {
    return 'Buongiorno, $name.';
  }

  @override
  String get greetMorning2 => 'Quando vuoi, si parte.';

  @override
  String get greetMorning3 => 'Prima il caffè, poi le curve.';

  @override
  String get greetMorning4 => 'Pieno fatto, giornata nuova.';

  @override
  String greetMorning5(String name) {
    return 'Dove si va, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Buon pomeriggio, $name.';
  }

  @override
  String get greetAfternoon2 => 'Giornata giusta per un giro.';

  @override
  String get greetAfternoon3 => 'C\'è il sole. E le strade chiamano.';

  @override
  String greetAfternoon4(String name) {
    return 'Si allunga verso casa, $name?';
  }

  @override
  String get greetAfternoon5 => 'Il momento perfetto per scappare.';

  @override
  String greetEvening1(String name) {
    return 'Buonasera, $name.';
  }

  @override
  String get greetEvening2 => 'Luce dorata. Vai.';

  @override
  String greetEvening3(String name) {
    return 'Giro al tramonto, $name?';
  }

  @override
  String get greetEvening4 => 'Finito il lavoro. Casco in testa.';

  @override
  String get greetEvening5 => 'La luce più bella del giorno.';

  @override
  String get greetNight1 => 'In sella di notte.';

  @override
  String get greetNight2 => 'Un ultimo giro prima di dormire?';

  @override
  String greetNight3(String name) {
    return 'Strade tranquille, $name.';
  }

  @override
  String get greetNight4 => 'Aria fresca, corsie vuote.';

  @override
  String greetNight5(String name) {
    return 'Fari accesi, $name.';
  }

  @override
  String get greetingNameFallback => 'motociclista';

  @override
  String get quote0Setup => 'Il tuo giro,';

  @override
  String get quote0Payoff => 'più intelligente.';

  @override
  String get quote1Setup => 'Due ruote,';

  @override
  String get quote1Payoff => 'un solo battito.';

  @override
  String get quote2Setup => 'Ogni giro,';

  @override
  String get quote2Payoff => 'una storia da segnare.';

  @override
  String get quote3Setup => 'Fidati del gas,';

  @override
  String get quote3Payoff => 'rispetta la strada.';

  @override
  String get quote4Setup => 'La strada davanti';

  @override
  String get quote4Payoff => 'è l\'unico piano che ti serve.';

  @override
  String get quote5Setup => 'Cavalca il vento,';

  @override
  String get quote5Payoff => 'la strada è tua.';

  @override
  String get quote6Setup => 'Fluido è veloce.';

  @override
  String get quote6Payoff => 'Veloce è fluido.';

  @override
  String get quote7Setup => 'Certe strade';

  @override
  String get quote7Payoff => 'non si dimenticano.';

  @override
  String get quote8Setup => 'Insegui l\'orizzonte,';

  @override
  String get quote8Payoff => 'non il limitatore.';

  @override
  String get quote9Setup => 'Sono i chilometri';

  @override
  String get quote9Payoff => 'a rendere tua la moto.';

  @override
  String get quote10Setup => 'Ogni cambiata';

  @override
  String get quote10Payoff => 'è una decisione.';

  @override
  String get quote11Setup => 'Vai lontano.';

  @override
  String get quote11Payoff => 'Guida con la testa.';

  @override
  String get quote12Setup => 'I giri migliori';

  @override
  String get quote12Payoff => 'iniziano senza un piano.';

  @override
  String get quote13Setup => 'Due ruote,';

  @override
  String get quote13Payoff => 'strade infinite.';

  @override
  String get quote14Setup => 'Lo slancio è';

  @override
  String get quote14Payoff => 'una forma di libertà.';

  @override
  String get quote15Setup => 'Leggi la strada';

  @override
  String get quote15Payoff => 'prima che lei legga te.';

  @override
  String get noRatingsYet => 'Ancora nessuna valutazione';

  @override
  String get statusOverdue => 'In ritardo';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Sospetto incidente';

  @override
  String scoreValue(int score) {
    return 'Punteggio $score';
  }

  @override
  String get activePill => 'Attiva';

  @override
  String get captionLabel => 'Didascalia';

  @override
  String get commentsLabel => 'Commenti';

  @override
  String get ridersLabel => 'Motociclisti';

  @override
  String get rankNewRider => 'Nuovo in sella';

  @override
  String get rankWeekendRider => 'In sella nel weekend';

  @override
  String get rankSteadyCruiser => 'Passo costante';

  @override
  String get rankRoadRegular => 'Habitué della strada';

  @override
  String get rankSeasonedRider => 'Motociclista esperto';

  @override
  String get rankRoadMaster => 'Maestro della strada';

  @override
  String get tiersLabel => 'Livelli';

  @override
  String get rankVeteran => 'Veterano';

  @override
  String get badgeFamFirstName => 'Primo giro';

  @override
  String get badgeFamFirstAbout =>
      'Da dove partono tutti — il tuo primo giro registrato.';

  @override
  String get badgeFamFirstReq => 'Registra il tuo primo giro.';

  @override
  String get badgeRungFirstRide => 'Primo giro';

  @override
  String get badgeFamRidesName => 'Giri';

  @override
  String get badgeFamRidesAbout => 'Quanti giri hai registrato in tutto.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Registra $n giri.';
  }

  @override
  String get badgeRungRides10 => '10 giri';

  @override
  String get badgeRungRides25 => '25 giri';

  @override
  String get badgeRungRides50 => '50 giri';

  @override
  String get badgeRungRides100 => '100 giri';

  @override
  String get badgeRungRides250 => '250 giri';

  @override
  String get badgeFamDistanceName => 'Distanza';

  @override
  String get badgeFamDistanceAbout =>
      'Distanza totale di tutti i giri che hai registrato.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Percorri $n km in totale.';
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
  String get badgeFamLongRideName => 'Giro più lungo';

  @override
  String get badgeFamLongRideAbout =>
      'La distanza del tuo singolo giro registrato più lungo.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Fai $n km in un solo giro.';
  }

  @override
  String get badgeRungLongRide50 => 'Gita fuori porta';

  @override
  String get badgeRungLongRide100 => 'Cento tondi';

  @override
  String get badgeRungLongRide200 => 'Macinachilometri';

  @override
  String get badgeRungLongRide400 => 'Mototurista';

  @override
  String get badgeRungLongRide800 => 'Cavaliere d\'acciaio';

  @override
  String get badgeFamSaddleTimeName => 'Tempo in sella';

  @override
  String get badgeFamSaddleTimeAbout =>
      'La durata del tuo singolo giro registrato più lungo.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Guida per $n ore senza terminare la registrazione.';
  }

  @override
  String get badgeRungSaddle1h => 'Un\'ora';

  @override
  String get badgeRungSaddle2h => 'Due ore';

  @override
  String get badgeRungSaddle4h => 'Quattro ore';

  @override
  String get badgeRungSaddle8h => 'Otto ore';

  @override
  String get badgeFamNightName => 'In sella di notte';

  @override
  String get badgeFamNightAbout => 'Giri iniziati dopo le 21 o prima delle 4.';

  @override
  String badgeFamNightReq(String n) {
    return 'Inizia $n giri tra le 21 e le 4.';
  }

  @override
  String get badgeRungNight1 => 'Col buio';

  @override
  String get badgeRungNight5 => 'Nottambulo';

  @override
  String get badgeRungNight25 => 'Al chiaro di luna';

  @override
  String get badgeRungNight50 => 'Notturno';

  @override
  String get badgeFamEarlyName => 'Mattiniero';

  @override
  String get badgeFamEarlyAbout => 'Giri iniziati tra le 4 e le 7.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Inizia $n giri tra le 4 e le 7.';
  }

  @override
  String get badgeRungEarly1 => 'Giro all\'alba';

  @override
  String get badgeRungEarly5 => 'Mattiniero';

  @override
  String get badgeRungEarly25 => 'Pattuglia dell\'alba';

  @override
  String get badgeFamStreakName => 'Serie';

  @override
  String get badgeFamStreakAbout =>
      'La tua serie più lunga di giorni consecutivi con un giro registrato.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Guida per $n giorni di fila.';
  }

  @override
  String get badgeRungStreak3 => '3 giorni di fila';

  @override
  String get badgeRungStreak7 => '7 giorni di fila';

  @override
  String get badgeRungStreak14 => '14 giorni di fila';

  @override
  String get badgeRungStreak30 => '30 giorni di fila';

  @override
  String get badgeFamSmoothName => 'Fluidità';

  @override
  String get badgeFamSmoothAbout =>
      'Il tuo punteggio di guida medio — meno frenate brusche, accelerazioni brusche e strappi danno un punteggio più alto.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Media di $n punti su almeno 5 giri.';
  }

  @override
  String get badgeRungSmooth80 => 'Mano ferma';

  @override
  String get badgeRungSmoothOperator => 'Guida fluida';

  @override
  String get badgeRungSmooth95 => 'Seta';

  @override
  String get badgeRungSmooth98 => 'Senza sforzo';

  @override
  String get badgeUnitRides => 'giri';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'giorni';

  @override
  String get badgeUnitPts => 'pt';

  @override
  String get badgeTierBronze => 'Bronzo';

  @override
  String get badgeTierSilver => 'Argento';

  @override
  String get badgeTierGold => 'Oro';

  @override
  String get badgeTierPlatinum => 'Platino';

  @override
  String get badgeTierDiamond => 'Diamante';

  @override
  String get turnStart => 'Partenza';

  @override
  String get turnSlightLeft => 'Leggera sinistra';

  @override
  String get turnLeft => 'Svolta a sinistra';

  @override
  String get turnSharpLeft => 'Sinistra stretta';

  @override
  String get turnSlightRight => 'Leggera destra';

  @override
  String get turnRight => 'Svolta a destra';

  @override
  String get turnSharpRight => 'Destra stretta';

  @override
  String get turnUTurn => 'Fai inversione a U';

  @override
  String get turnStraight => 'Prosegui dritto';

  @override
  String get turnArrive => 'Destinazione raggiunta';

  @override
  String get compassNorth => 'nord';

  @override
  String get compassNorthEast => 'nord-est';

  @override
  String get compassEast => 'est';

  @override
  String get compassSouthEast => 'sud-est';

  @override
  String get compassSouth => 'sud';

  @override
  String get compassSouthWest => 'sud-ovest';

  @override
  String get compassWest => 'ovest';

  @override
  String get compassNorthWest => 'nord-ovest';

  @override
  String turnHead(String direction) {
    return 'Vai verso $direction';
  }

  @override
  String get notifChannelCrash => 'Avvisi di incidente';

  @override
  String get notifChannelCrashDesc =>
      'Mostrati quando ThrottleIQ pensa che tu possa aver avuto un incidente. Non disattivare.';

  @override
  String get notifChannelRides => 'Conferme dei giri';

  @override
  String get notifChannelRidesDesc =>
      'Chiede con quale moto era un giro rilevato in automatico.';

  @override
  String get notifChannelDigest => 'Riepilogo settimanale';

  @override
  String get notifChannelDigestDesc =>
      'Il riepilogo settimanale dei tuoi giri.';

  @override
  String get notifCrashTitle => 'Possibile incidente';

  @override
  String notifCrashBody(int seconds) {
    return 'Tocca \"Sto bene\" entro ${seconds}s se è tutto a posto. ThrottleIQ non contatta nessuno al posto tuo.';
  }

  @override
  String get notifImOk => 'Sto bene';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Giro rilevato — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Lo abbiamo assegnato a $bike. Tocca per confermare o cambiare.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Registrazione interrotta';

  @override
  String get notifRecordingStoppedBody =>
      'Il telefono ha interrotto ThrottleIQ durante il giro. Tocca per riprenderlo.';

  @override
  String get notifForgottenRideTitle => 'Sei ancora in sella?';

  @override
  String notifForgottenRideBody(String time) {
    return 'La moto è ferma dalle $time. Apri ThrottleIQ per terminare il giro a quell\'ora.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Il giro è fermo da un po\', quindi la registrazione è in pausa. Apri ThrottleIQ per concluderlo.';

  @override
  String get notifConfirm => 'Conferma';

  @override
  String get notifDigestTitle => 'Oggi in strada';

  @override
  String get notifDigestTap => 'Tocca per la tua giornata.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides giri',
      one: '1 giro',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count con moto da confermare',
      one: '1 con moto da confermare',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Condividi statistiche d\'uso anonime';

  @override
  String get shareUsageStatsDesc =>
      'Quali schermate vengono usate e alcuni passaggi chiave, come l\'inizio di un giro. Mai la tua posizione, i giri, i messaggi o il nome — e nessuna pubblicità.';

  @override
  String get safeQrPrintAction => 'Stampa adesivo';

  @override
  String get safeQrStickerTitle => 'INFO MEDICHE DI EMERGENZA';

  @override
  String get safeQrStickerCaption =>
      'Scansiona con la fotocamera di qualsiasi telefono. Funziona offline.';

  @override
  String get safeQrPrintFailed => 'Impossibile aprire la finestra di stampa.';

  @override
  String get feedSortHot => 'Popolari';

  @override
  String get joinRideBadCode => 'Questo codice non corrisponde a nessun giro.';

  @override
  String get joinRideAlreadyEnded => 'Questo giro è già terminato.';

  @override
  String get joinRideFull => 'Questo giro è al completo.';

  @override
  String get joinRideRemoved => 'Chi ha creato il giro ti ha rimosso.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Puoi guidare con un massimo di $max amici alla volta.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Scegli almeno 1 motociclista con cui guidare.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Scegli almeno $min motociclisti — ne mancano $short.';
  }

  @override
  String get usernameRuleError =>
      'Il nome utente deve avere 3-20 caratteri: lettere, numeri o underscore.';

  @override
  String get groupRideTalkButton => 'Parla al gruppo';

  @override
  String get groupRideLiveBannerTitle => 'Sei in un giro di gruppo in diretta';

  @override
  String get groupRideLiveBannerAction => 'Apri il push-to-talk';

  @override
  String get groupRideRideStats => 'Dati del giro';

  @override
  String get maintSettingsTitle => 'Impostazioni manutenzione';

  @override
  String get maintCustomizeChecks => 'Personalizza controlli';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Scegli cosa seguire e ogni quanto';

  @override
  String get maintSyncOdometer => 'Sincronizza km';

  @override
  String get maintSyncOdometerSubtitle =>
      'Allinea l\'app ai km reali della moto';

  @override
  String get maintResetLogSubtitle => 'Segna più voci come fatte in una volta';

  @override
  String get maintDistanceUnits => 'Unità di distanza';

  @override
  String get currencyTitle => 'Valuta';

  @override
  String get currencyHint =>
      'Cambia solo il simbolo. Gli importi non vengono convertiti.';

  @override
  String get maintRunningCosts => 'Costi di gestione';

  @override
  String get maintRunningCostsEmpty =>
      'Imposta prezzo della benzina, consumo e costi dei tagliandi per vedere quanto costa ogni giro';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost per $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Prezzo al litro';

  @override
  String get maintFuelPricePerGallon => 'Prezzo al gallone';

  @override
  String get maintAverageMileage => 'Consumo medio';

  @override
  String get maintServiceCosts => 'Costi dei tagliandi';

  @override
  String get maintServiceCostsHint =>
      'Tocca una voce per impostare il costo tipico. Quando segni tagliandi con un costo, viene usata la loro media.';

  @override
  String get maintTypicalCost => 'Costo tipico per intervento';

  @override
  String get maintTypicalCostHelper =>
      'Usato per stimare il costo del giro finché non segni i costi reali.';

  @override
  String maintCostFromHistory(String cost) {
    return 'media registrata $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'tipico $cost';
  }

  @override
  String get maintCostNotSet => 'Costo non impostato';

  @override
  String get rideCostTitle => 'Costo del giro';

  @override
  String get rideCostHint =>
      'Aggiungi prezzo della benzina, consumo e costi dei tagliandi per vedere quanto ti è costato questo giro.';

  @override
  String get rideCostSetUp => 'Imposta';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Stima · $distance km a $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Stima · $distance mi a $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Benzina $change rispetto al tuo solito (traffico e velocità di questo giro)';
  }

  @override
  String get partOrderButton => 'Ordina';

  @override
  String partOrderTitle(String part) {
    return 'Ordina $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Questa funzione è in prova. Non viene fatto nessun ordine reale e non viene addebitato nulla.';

  @override
  String get partOrderCod => 'Pagamento alla consegna';

  @override
  String get partOrderName => 'Il tuo nome';

  @override
  String get partOrderPhone => 'Numero di telefono';

  @override
  String get partOrderAddress => 'Indirizzo di consegna';

  @override
  String get partOrderQuantity => 'Quantità';

  @override
  String get partOrderRequired => 'Obbligatorio';

  @override
  String get partOrderPlace => 'Invia ordine demo';

  @override
  String get partOrderPlacedTitle => 'Ordine demo registrato';

  @override
  String get partOrderPlacedBody =>
      'Questa funzione è in prova. Non è stato fatto nessun ordine e non è stato addebitato nulla.';

  @override
  String get noOtherRidersYet =>
      'Ancora nessun altro motociclista da mostrare.';

  @override
  String get loadMore => 'Carica altri';

  @override
  String get loadOlderMessages => 'Carica messaggi precedenti';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min in sella';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non registrati da te',
      one: '1 non registrato da te',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Oggi';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giri',
      one: '1 giro',
      zero: 'Ancora nessun giro',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min in sella · $jamMinutes min fermo nel traffico';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Include $count giri che non hai registrato tu',
      one: 'Include 1 giro che non hai registrato tu',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'I giri rilevati sono nell\'elenco Giri';

  @override
  String get autoDetectedBadge => 'Auto-rilevato';

  @override
  String get autoDetectedReportHint =>
      'Giro rilevato in automatico. Tocca per segnalare un problema.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Frenate brusche $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Strade polverose o bagnate · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Traffico a singhiozzo $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Adattato alla tua guida: ogni $km';
  }

  @override
  String get addCustomCheck => 'Aggiungi un tuo controllo';

  @override
  String get advanceWarning => 'Preavviso';

  @override
  String get advanceWarningHelper =>
      'Quando inizia \"A breve\". Lascia vuoto per il valore predefinito.';

  @override
  String get allGoodNothingDue => 'Tutto ok, nessuna scadenza';

  @override
  String allGoodUntil(String date) {
    return 'Tutto ok fino al ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'a $km';
  }

  @override
  String get bundleBrakeService => 'Manutenzione freni';

  @override
  String get bundleChainCare => 'Cura della catena';

  @override
  String get bundleGeneralService => 'Tagliando generale';

  @override
  String get bundleOilChange => 'Cambio olio';

  @override
  String get checkNotTracked =>
      'Non seguito. Attivalo in Personalizza controlli per ricevere i promemoria.';

  @override
  String comingUpNextDays(int days) {
    return 'In arrivo · prossimi $days giorni';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'per $unit, tutto incluso';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Primo $first → ultimo $latest · media $avg';
  }

  @override
  String get countingFromBaseline => 'Si conta da: ';

  @override
  String get customCheckName => 'Nome del controllo';

  @override
  String get customChecksSection => 'I tuoi controlli';

  @override
  String daysShort(int days) {
    return '$days gg';
  }

  @override
  String get daysUnit => 'giorni';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tutte le $count voci segnate in questo tagliando verranno eliminate, qui e nel cloud.',
      one: 'La voce segnata verrà eliminata qui e nel cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Eliminare il tagliando?';

  @override
  String get doneIt => 'Fatto';

  @override
  String dueInDays(int days) {
    return 'tra ~$days giorni';
  }

  @override
  String get dueOverdue => 'in ritardo';

  @override
  String get dueToday => 'scade oggi';

  @override
  String get dueTomorrow => 'domani';

  @override
  String get editInterval => 'Modifica intervallo';

  @override
  String get editVisitTitle => 'Modifica tagliando';

  @override
  String everyNDays(int days) {
    return 'ogni $days giorni';
  }

  @override
  String get exportFailed =>
      'Impossibile creare il libretto tagliandi. Riprova.';

  @override
  String get exportNothingYet =>
      'Prima segna un tagliando. Non c\'è ancora nulla da esportare.';

  @override
  String get exportServiceRecord => 'Esporta libretto tagliandi';

  @override
  String get exportServiceRecordSubtitle =>
      'Un PDF con tutti i tagliandi e le ricevute, per chi compra o per il tuo meccanico';

  @override
  String freeServiceN(int n) {
    return 'Tagliando gratuito n. $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagliandi gratuiti in garanzia:',
      one: '1 tagliando gratuito in garanzia:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galleria';

  @override
  String groupAllGood(int count) {
    return 'Tutto ok · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'In arrivo · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Da sistemare · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Da controllare · $count';
  }

  @override
  String get intervalDaysLabel => 'Oppure ogni (giorni)';

  @override
  String get intervalNeedKmOrDays =>
      'Inserisci una distanza, un numero di giorni o entrambi';

  @override
  String get intervalSection => 'Intervallo';

  @override
  String get intervalSourceTemplate => 'Dal piano della tua moto';

  @override
  String get intervalSourceUser => 'Impostato da te';

  @override
  String get intervalWhicheverFirst =>
      'Scade al primo dei due che si raggiunge.';

  @override
  String get itemHistory => 'Storico';

  @override
  String lastServiceLine(String details) {
    return 'Ultimo: $details';
  }

  @override
  String get lastServicedLabel => 'Ultima volta: ';

  @override
  String limitsByDate(String date) {
    return 'entro il $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km o $date, quello che arriva prima';
  }

  @override
  String get logItNow => 'Segnalo ora';

  @override
  String get logVisitTitle => 'Segna un tagliando';

  @override
  String get maintAdaptSubtitle =>
      'Accorcia gli intervalli per traffico a singhiozzo, frenate brusche e strade dissestate';

  @override
  String get maintAdaptTitle => 'Adatta alla mia guida';

  @override
  String maintAlertDueSoon(String item) {
    return '$item: in scadenza a breve';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item: in ritardo';
  }

  @override
  String get maintDueToday => 'Scade oggi';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni rimasti',
      one: '1 giorno rimasto',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km rimasti';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km o $days giorni rimasti, quello che arriva prima';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Scadeva $days giorni fa',
      one: 'Scadeva ieri',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'In ritardo di $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Avvisami quando qualcosa è in scadenza e prima che scadano i documenti';

  @override
  String get maintRemindersTitle => 'Promemoria manutenzione';

  @override
  String get maintScheduleNotSet =>
      'Non impostato. Tocca per scegliere il piano della tua moto';

  @override
  String get maintScheduleTitle => 'Piano e condizioni di guida';

  @override
  String get maintUnknownStatus =>
      'Non ancora noto. Imposta l\'ultima volta che è stato fatto';

  @override
  String get markFixed => 'Sistemato';

  @override
  String get moneyTitle => 'Costi di gestione';

  @override
  String nextDueLine(String item, String when) {
    return 'Prossimo: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Prossimo: $item';
  }

  @override
  String get notSure => 'Non lo so';

  @override
  String get notifChannelMaintenance => 'Manutenzione';

  @override
  String get notifChannelMaintenanceDesc =>
      'Promemoria dei tagliandi e scadenze dei documenti';

  @override
  String get odometerAtThatTime => 'Km in quel momento';

  @override
  String get oilBrandLabel => 'Olio usato';

  @override
  String get oilDetails => 'Olio motore';

  @override
  String get oilGradeFull => 'Sintetico';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Cambio ogni $km $unit o $days giorni circa';
  }

  @override
  String get oilGradeMineral => 'Minerale';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Prossimo cambio olio tra $km $unit o $days giorni';
  }

  @override
  String get oilGradeSemi => 'Semisintetico';

  @override
  String get oneOffJob => 'Altro (una tantum)';

  @override
  String get orJoiner => ' o ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc: scadenza superata';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc: scade tra $days giorni';
  }

  @override
  String get paperworkDrivingLicence => 'Patente';

  @override
  String get paperworkEmpty =>
      'Aggiungi bollo, assicurazione e altri documenti per ricevere un promemoria prima che scadano.';

  @override
  String get paperworkEmptyAbroad =>
      'Aggiungi bollo, assicurazione e altri documenti per ricevere un promemoria prima che scadano.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Scadenza superata il $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Scade il $date · $days giorni rimasti';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Scade il $date';
  }

  @override
  String get paperworkFitness => 'Revisione';

  @override
  String get paperworkInspection => 'Revisione';

  @override
  String get paperworkInsurance => 'Assicurazione';

  @override
  String get paperworkPickExpiry => 'Scegli la scadenza';

  @override
  String get paperworkRegistration => 'Libretto';

  @override
  String get paperworkRoadTax => 'Bollo';

  @override
  String get paperworkTaxToken => 'Bollo';

  @override
  String get paperworkTitle => 'Documenti';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Tagliandi $maint + benzina $fuel';
  }

  @override
  String get pickDateOptional => 'Data (facoltativa)';

  @override
  String get precheckAllGood => 'Tutto ok';

  @override
  String get precheckChain => 'Catena';

  @override
  String get precheckChainHint =>
      'Circa 2–3 cm di gioco, ingrassata, senza punti duri';

  @override
  String get precheckControls => 'Comandi';

  @override
  String get precheckControlsHint =>
      'Freni, frizione, gas e cavi scorrono bene';

  @override
  String get precheckInstructions =>
      'Fai un giro intorno alla moto e tocca ciò che non va. Circa 30 secondi.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Segnalato nel controllo rapido · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Ultimo controllo $days giorni fa',
      one: 'Ultimo controllo ieri',
      zero: 'Controllata oggi',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Luci';

  @override
  String get precheckLightsHint =>
      'Faro, luce posteriore, stop, frecce, clacson';

  @override
  String get precheckNeedsWork => 'Da sistemare';

  @override
  String get precheckNever =>
      'Un giro intorno alla moto di 30 secondi, una volta a settimana';

  @override
  String get precheckOil => 'Olio e liquidi';

  @override
  String get precheckOilHint =>
      'Livello olio visibile nell\'oblò, nessuna perdita, liquido freni sopra MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Salva $count problemi',
      one: 'Salva 1 problema',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Cavalletti';

  @override
  String get precheckStandsHint =>
      'Cavalletto laterale e centrale rientrano a scatto';

  @override
  String get precheckTires => 'Gomme e ruote';

  @override
  String get precheckTiresHint =>
      'Pressione, battistrada, niente tagli o rigonfiamenti';

  @override
  String get precheckTitle => 'Controllo rapido';

  @override
  String projectedDue(String date, String when) {
    return 'Previsto: $date ($when)';
  }

  @override
  String get quickPicks => 'Scelte rapide';

  @override
  String get receiptLabel => 'Ricevuta';

  @override
  String get receiptPickFailed => 'Impossibile aggiungere quella foto.';

  @override
  String get remindMeLater => 'Ricordamelo dopo';

  @override
  String get removeCheck => 'Rimuovi controllo';

  @override
  String get ridingProfileNormal => 'Soprattutto asfalto';

  @override
  String get ridingProfileNormalHelper =>
      'Città e strade extraurbane in buone condizioni.';

  @override
  String get ridingProfileSevere => 'Strade polverose, bagnate o rovinate';

  @override
  String get ridingProfileSevereHelper =>
      'Polvere di cantiere, strade allagate, stradine di campagna dissestate. Filtro aria e catena scadono prima.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni rimasti',
      one: '1 giorno rimasto',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km rimasti';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km o $days giorni rimasti';
  }

  @override
  String rowOverBy(String km) {
    return '$km di ritardo';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni di ritardo',
      one: '1 giorno di ritardo',
      zero: 'Scade oggi',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Salva tagliando · $count voci';
  }

  @override
  String get scheduleApproximate => 'Indicativo';

  @override
  String get scheduleVerified => 'Dal manuale';

  @override
  String get serviceRecordColCost => 'Costo';

  @override
  String get serviceRecordColDate => 'Data';

  @override
  String get serviceRecordColOdometer => 'Km';

  @override
  String get serviceRecordColShop => 'Officina';

  @override
  String get serviceRecordColWork => 'Lavori fatti';

  @override
  String get serviceRecordFooter =>
      'Creato con ThrottleIQ dai dati registrati dal proprietario';

  @override
  String serviceRecordGenerated(String date) {
    return 'Creato il $date';
  }

  @override
  String get serviceRecordTitle => 'Libretto tagliandi';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tagliandi',
      one: '1 tagliando',
    );
    return '$_temp0 · $total in totale';
  }

  @override
  String get serviceVisit => 'Tagliando';

  @override
  String get setLastDone => 'Ultima volta?';

  @override
  String get setLastDoneHelper =>
      'Va bene anche a occhio. Serve solo come punto di partenza del conto alla rovescia.';

  @override
  String setLastDoneTitle(String item) {
    return '$item: quando è stato fatto l\'ultima volta?';
  }

  @override
  String get setupCardBody =>
      'Scegli il piano della tua moto e indica l\'ultimo cambio olio: tutte le scadenze diventano reali.';

  @override
  String get setupCardTitle => 'Imposta la manutenzione';

  @override
  String get setupLastOilQuestion =>
      'Quando è stato fatto l\'ultimo cambio olio?';

  @override
  String get setupOilLabel => 'Olio motore';

  @override
  String get setupOilUnknown => 'Non lo so';

  @override
  String get setupOthersSame =>
      'Anche tutto il resto è stato fatto in quel tagliando';

  @override
  String get setupResetIntervals =>
      'Usa gli intervalli di questo piano per ogni controllo';

  @override
  String get setupResetIntervalsHelper =>
      'Sostituisce gli intervalli che hai modificato. Se è disattivato, le tue modifiche restano.';

  @override
  String get setupRoadsLabel => 'Le tue strade';

  @override
  String get setupSave => 'Salva e mostra la manutenzione';

  @override
  String get setupScheduleLabel => 'Piano tagliandi';

  @override
  String get setupTelemetryNote =>
      'Traffico e frenate vengono misurati dai tuoi giri. Puoi disattivarlo nelle impostazioni.';

  @override
  String get setupTitle => 'Imposta manutenzione';

  @override
  String get shopKindAuthorized => 'Centro assistenza';

  @override
  String get shopKindLocal => 'Meccanico di zona';

  @override
  String get shopKindSelf => 'Fatto da me';

  @override
  String get shopNameHint => 'es. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Dove';

  @override
  String get showAllItems => 'Mostra tutte le voci';

  @override
  String showMoreVisits(int count) {
    return 'Mostra altri $count';
  }

  @override
  String get showTrackedOnly => 'Mostra solo i seguiti';

  @override
  String snoozedFor(int days) {
    return 'OK, torna tra $days giorni.';
  }

  @override
  String get spendOil => 'Olio motore e filtro';

  @override
  String get spendParts => 'Altri ricambi e lavori';

  @override
  String get spendVisits => 'Tagliandi (senza dettaglio)';

  @override
  String get spentLast12Months => 'spesi negli ultimi 12 mesi';

  @override
  String get statusUnknown => 'Sconosciuto';

  @override
  String get today => 'Oggi';

  @override
  String get undo => 'Annulla';

  @override
  String get upNext => 'Prossimo';

  @override
  String get visitDetails => 'Dettagli tagliando';

  @override
  String get visitPickSomething => 'Spunta almeno una cosa che è stata fatta.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count voci segnate',
      one: '1 voce segnata',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Conto totale (facoltativo)';

  @override
  String get visitUpdated => 'Tagliando aggiornato';

  @override
  String get warnDaysBefore => 'Giorni prima';

  @override
  String warnKmBefore(String unit) {
    return '$unit prima';
  }

  @override
  String get whatWasDone => 'Cosa è stato fatto';

  @override
  String get odometerPhotoHelper => 'Scrivi i km che si leggono nella foto.';

  @override
  String get forumPulse => 'Attività';

  @override
  String get forumHubs => 'Sezioni';

  @override
  String get pulseFilterAll => 'Tutti';

  @override
  String get pulseFilterMyBikes => 'Le mie moto';

  @override
  String get pulseFilterHelp => 'Aiuto e soluzioni';

  @override
  String get pulseFilterDiy => 'Guide fai da te';

  @override
  String get pulseFilterMostVoted => 'Più votati';

  @override
  String get pulseFilterSaved => 'Salvati';

  @override
  String get pulseEmptyTitle => 'Al muretto box tutto tace';

  @override
  String get pulseEmptyBody =>
      'Segui qualche sezione o aggiungi la tua moto in Garage: le loro ultime discussioni arrivano qui.';

  @override
  String get pulseExploreHubs => 'Esplora le sezioni';

  @override
  String get pulseNoPostsYet =>
      'Ancora nessuna discussione nelle tue sezioni. Iniziane una!';

  @override
  String get pulseNoMatches =>
      'Ancora nessun post corrisponde a questo filtro.';

  @override
  String get pulseNoSaved => 'Tocca il segnalibro su un post per salvarlo qui.';

  @override
  String get savePost => 'Salva post';

  @override
  String get unsavePost => 'Rimuovi dai salvati';

  @override
  String get searchForumsHint => 'Cerca forum, marche, motociclisti';

  @override
  String get startDiscussion => 'Inizia una discussione';

  @override
  String get createRiderClub => 'Crea club';

  @override
  String get yourGarageHubs => 'Il tuo garage';

  @override
  String get garageHubEmpty =>
      'Aggiungi la tua moto in Garage per sbloccare le discussioni su guasti e messa a punto riservate ai proprietari.';

  @override
  String get openGarage => 'Apri Garage';

  @override
  String get askOwners => 'Chiedi ai proprietari';

  @override
  String get browseModelBoard => 'Sfoglia bacheca';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discussioni',
      one: '1 discussione',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Paddock delle marche';

  @override
  String get openPaddock => 'Apri paddock';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motociclisti',
      one: '1 motociclista',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Bacheche a tema';

  @override
  String get communityClubs => 'Club di motociclisti';

  @override
  String get clubMaintainerBadge => 'Moderatore';

  @override
  String get boardWrenchBench => 'Banco da lavoro';

  @override
  String get boardWrenchBenchBlurb =>
      'Manutenzione, tagliandi, riparazioni fai da te';

  @override
  String get boardSparkPlug => 'L\'angolo della candela';

  @override
  String get boardSparkPlugBlurb =>
      'Impianto elettrico, batteria, mappature ECU';

  @override
  String get boardApexLab => 'Laboratorio curve';

  @override
  String get boardApexLabBlurb => 'Tecnica di guida, giornate in pista, curve';

  @override
  String get boardTwoStroke => 'Fumo a due tempi';

  @override
  String get boardTwoStrokeBlurb => '2T classiche, carburatori, miscela';

  @override
  String get boardEngineRebuild => 'Rifare il motore';

  @override
  String get boardEngineRebuildBlurb => 'Parte alta, parte bassa, lavorazioni';

  @override
  String get boardOilReviews => 'Opinioni sugli oli';

  @override
  String get boardOilReviewsBlurb =>
      'Olio motore, gradazioni, intervalli di cambio';

  @override
  String get boardDirtTrails => 'Sterrati e sentieri';

  @override
  String get boardDirtTrailsBlurb => 'Moto da fuoristrada e giri sui sentieri';

  @override
  String get boardMileageLab => 'Laboratorio consumi';

  @override
  String get boardMileageLabBlurb => 'Consigli sui consumi e numeri reali';

  @override
  String openBrandForumNamed(String brand) {
    return 'Apri il forum della marca \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Tipo di post';

  @override
  String get forumPostTypeTroubleshoot => 'Problema tecnico';

  @override
  String get forumPostTypeDiyGuide => 'Guida fai da te';

  @override
  String get forumPostTypeGearReview => 'Recensione';

  @override
  String get forumPostTypeGeneral => 'Generale';

  @override
  String get forumTagSolved => 'Risolto';

  @override
  String get forumTagHelpNeeded => 'Serve aiuto';

  @override
  String get forumTagGuide => 'Guida';

  @override
  String get forumTagGear => 'Attrezzatura';

  @override
  String get forumAttachMyBike => 'Mostra la mia moto in questo post';

  @override
  String get forumNoBikeToAttach =>
      'Aggiungi una moto in Garage per mostrarla nei tuoi post.';

  @override
  String get forumAttachmentRide => 'Riepilogo giro';

  @override
  String get forumAttachmentMaintenance => 'Registro manutenzione';

  @override
  String get forumRemoveAttachment => 'Rimuovi allegato';

  @override
  String attachmentSharedFrom(String name) {
    return 'Condiviso dal registro personale di $name.';
  }

  @override
  String get forumAcceptedSolution => 'Soluzione accettata';

  @override
  String get forumAcceptSolution => 'Accetta come soluzione';

  @override
  String get forumUnacceptSolution => 'Togli come soluzione';

  @override
  String get forumMarkSolved => 'Segna come risolto';

  @override
  String get forumReopen => 'Riapri';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Impossibile aggiornare la soluzione: $e';
  }

  @override
  String get shareToForum => 'Condividi nel forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Giro del $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Aggiungi foto ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count post',
      one: '1 post',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Impossibile caricare le foto: $e';
  }

  @override
  String get chatTyping => 'sta scrivendo…';

  @override
  String get signOutFailed => 'Impossibile uscire. Riprova.';

  @override
  String get deleteAccountFailed =>
      'Impossibile eliminare il tuo account. Riprova.';

  @override
  String get deleteAccountOffline =>
      'Nessuna connessione. Controlla internet e riprova.';

  @override
  String get updateRequiredTitle => 'Aggiornamento richiesto';

  @override
  String get updateRequiredBody =>
      'Questa versione di ThrottleIQ non funziona più con il server. Installa l\'ultima versione per continuare a usare l\'app.';

  @override
  String get updateRequiredAction => 'Scarica l\'ultima versione';

  @override
  String get updateRequiredPlayAction => 'Aggiorna su Google Play';

  @override
  String get updateRequiredExportRides => 'Esporta i miei giri';

  @override
  String get updateRequiredNoRidesToExport =>
      'Su questo telefono non ci sono giri da esportare.';

  @override
  String get sideloadBlockedTitle => 'Installa ThrottleIQ da Google Play';

  @override
  String get sideloadBlockedBody =>
      'Questa copia di ThrottleIQ non è stata installata da Google Play (ad esempio è un APK che hai scaricato o compilato tu), quindi non può collegarsi al server. Installala da Google Play, oppure dai un\'occhiata in modalità demo.';

  @override
  String get sideloadBlockedPlayAction => 'Apri il Play Store';

  @override
  String get sideloadBlockedTesting =>
      'Google Play non è disponibile sul tuo dispositivo? Scrivici su WhatsApp (01327045005) per ricevere aiuto.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Scrivi su WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Prova la modalità demo';

  @override
  String get reauthRequiredTitle => 'Conferma che sei tu';

  @override
  String get reauthRequiredBody =>
      'Per la tua sicurezza, conferma la password per eliminare il tuo account.';

  @override
  String get reauthWrongPassword => 'La password non è corretta.';

  @override
  String get reauthFailed =>
      'Impossibile confermare la tua identità. Account non eliminato.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Elimina anche (facoltativo):';

  @override
  String get archiveOptSharedRides => 'Giri condivisi';

  @override
  String get archiveOptSharedRidesHint =>
      'Rimuove i giri di questa moto dal feed della community.';

  @override
  String get archiveOptMiles => 'Km calcolati';

  @override
  String get archiveOptMilesHint =>
      'Azzera i contatori di distanza e giri di questa moto. I giri restano nella cronologia.';

  @override
  String get archiveOptServiceLogs => 'Registri tagliandi';

  @override
  String get archiveOptServiceLogsHint =>
      'Elimina lo storico di manutenzione di questa moto.';

  @override
  String get archiveOptPhotos => 'Foto';

  @override
  String get archiveOptPhotosHint =>
      'Rimuove la foto della moto e le ricevute dei tagliandi.';

  @override
  String get archiveBikeConfirm => 'Archivia moto';

  @override
  String get bikeArchivedTitle => 'Moto archiviata';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike è in archivio. Il $date, tra tre mesi, la moto, tutti i suoi giri e i suoi registri verranno eliminati definitivamente. Fino ad allora puoi ripristinarla, scaricare una copia dei suoi dati o eliminarla subito.';
  }

  @override
  String get downloadLocalCopy => 'Scarica una copia locale';

  @override
  String get deleteNowAction => 'Elimina ora';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days giorni',
      one: '1 giorno',
      zero: 'meno di un giorno',
    );
    return 'Eliminazione tra $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Impossibile esportare: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Impossibile rimuovere i giri condivisi, quindi la moto non è stata archiviata. Controlla la connessione e riprova.';

  @override
  String get badgeHowToEarn => 'Come ottenerlo';

  @override
  String badgeEarnedOn(String date) {
    return 'Ottenuto il $date';
  }

  @override
  String get badgeEarnedStatus => 'Ottenuto';

  @override
  String get badgeLockedStatus => 'Bloccato';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'Mancano $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Condividi';

  @override
  String badgeShareText(String badge) {
    return 'Ho ottenuto il badge $badge su ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Tocca per i dettagli';

  @override
  String tourStepCounter(int current, int total) {
    return 'Passo $current di $total';
  }

  @override
  String get tourBack => 'Indietro';

  @override
  String get tourNext => 'Avanti';

  @override
  String get tourFinish => 'Si parte';

  @override
  String get tourShowMeLive => 'Mostrami la schermata';

  @override
  String get tourRecordTitle => 'Pronti, via, in sella';

  @override
  String get tourRecordSubtitle =>
      'La scheda Registra è la base: scegli la moto, scegli come guidare e vai.';

  @override
  String get tourRecordBikeTitle => 'La tua moto attiva';

  @override
  String get tourRecordBikeBody =>
      'La scheda in alto mostra la moto a cui viene assegnato questo giro. Toccala per cambiare moto.';

  @override
  String get tourRecordModeTitle => 'Da solo o in gruppo';

  @override
  String get tourRecordModeBody =>
      'Guida da solo, oppure avvia un giro di gruppo e invita amici o condividi un codice.';

  @override
  String get tourRecordStartTitle => 'Tieni per iniziare';

  @override
  String get tourRecordStartBody =>
      'Tieni premuto l\'anello di avvio: così un tocco per sbaglio non fa partire un giro.';

  @override
  String get tourCockpitTitle => 'Il tuo cockpit in tempo reale';

  @override
  String get tourCockpitSubtitle =>
      'Quando parti, lo schermo diventa un cockpit che si legge con uno sguardo.';

  @override
  String get tourCockpitLocation => 'Registra › Inizia giro';

  @override
  String get tourCockpitGaugesTitle => 'Velocità a colpo d\'occhio';

  @override
  String get tourCockpitGaugesBody =>
      'Velocità in tempo reale in grande, distanza e velocità media, leggibili dal supporto sul manubrio. Pausa, ripresa e fine quando vuoi.';

  @override
  String get tourCockpitShareTitle => 'Condividi la posizione in diretta';

  @override
  String get tourCockpitShareBody =>
      'Manda alla famiglia un link in diretta per seguire il tuo giro. Si interrompe quando il giro finisce.';

  @override
  String get tourCockpitSafetyTitle => 'Avvisi in sella';

  @override
  String get tourCockpitSafetyBody =>
      'Ricevi avvisi per velocità oltre il limite, frenate brusche e stanchezza. ThrottleIQ per ora non rileva gli incidenti e non contatta nessuno al posto tuo.';

  @override
  String get tourAutoTitle => 'Rilevamento automatico';

  @override
  String get tourAutoSubtitle =>
      'Hai dimenticato di avviare la registrazione? ThrottleIQ può accorgersi dei tuoi giri e registrarli per te.';

  @override
  String get tourAutoLocation => 'Garage › Impostazioni';

  @override
  String get tourAutoDetectTitle => 'Attivalo una volta sola';

  @override
  String get tourAutoDetectBody =>
      'Attiva \"Rileva i giri in automatico\" nelle Impostazioni e la registrazione inizia da sola quando parti.';

  @override
  String get tourAutoFilterTitle => 'Ignora i tragitti brevi';

  @override
  String get tourAutoFilterBody =>
      'Le camminate e i tragitti molto brevi vengono ignorati. Un viaggio in bus o in auto può comunque essere registrato: eliminalo e la sua distanza viene tolta dalla moto.';

  @override
  String get tourAutoHistoryTitle => 'Controlla i rilevamenti';

  @override
  String get tourAutoHistoryBody =>
      'I giri rilevati compaiono nell\'elenco Giri. Aprine uno per controllarlo o eliminarlo.';

  @override
  String get tourRidesTitle => 'La tua guida, in numeri';

  @override
  String get tourRidesSubtitle =>
      'La scheda Giri trasforma ogni uscita in andamenti, un punteggio e badge.';

  @override
  String get tourRidesScoreTitle => 'Punteggio e livello';

  @override
  String get tourRidesScoreBody =>
      'Il punteggio mostra quanto è fluida la tua guida. Il livello cresce con la distanza che percorri.';

  @override
  String get tourRidesChartsTitle => 'Grafici degli andamenti';

  @override
  String get tourRidesChartsBody =>
      'Apri la scheda Analisi per distanza e velocità nel tempo. In Cronologia, apri Tutti i giri per ordinarli e vedere il riepilogo di ogni giro.';

  @override
  String get tourRidesBadgesTitle => 'Badge';

  @override
  String get tourRidesBadgesBody =>
      'Tocca la tua foto accanto a Il tuo viaggio per aprire il profilo. I badge sono lì: toccane uno per vedere cosa serve per sbloccarlo.';

  @override
  String get tourGarageTitle => 'Il tuo garage';

  @override
  String get tourGarageSubtitle =>
      'Tutte le tue moto, ognuna con i suoi giri, la sua distanza e il suo storico tagliandi.';

  @override
  String get tourGarageActiveTitle => 'Imposta la moto attiva';

  @override
  String get tourGarageActiveBody =>
      'I nuovi giri e chilometri vanno alla moto attiva. Cambiala quando vuoi.';

  @override
  String get tourGarageDetailTitle => 'La pagina della tua moto';

  @override
  String get tourGarageDetailBody =>
      'Tocca una moto per aprire la sua pagina di manutenzione: controlli, benzina e giri. Modifica foto e specifiche dal menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Archivia le vecchie moto';

  @override
  String get tourGarageArchiveBody =>
      'Hai venduto una moto? Archiviala. Resta tra le Moto archiviate per 90 giorni, e fino ad allora puoi ripristinarla.';

  @override
  String get tourMaintenanceTitle => 'Manutenzione puntuale';

  @override
  String get tourMaintenanceSubtitle =>
      'Promemoria dei tagliandi basati sui chilometri che fai davvero.';

  @override
  String get tourMaintenanceLocation => 'Garage › Manutenzione';

  @override
  String get tourMaintenanceDueTitle => 'Le scadenze in uno sguardo';

  @override
  String get tourMaintenanceDueBody =>
      'Olio, catena, freni e altro, ognuno con un conto alla rovescia a colori fino al prossimo intervento.';

  @override
  String get tourMaintenanceOdoTitle => 'Sincronizza i km';

  @override
  String get tourMaintenanceOdoBody =>
      'Ogni tanto inserisci i km reali della moto per mantenere precisi tutti i conti alla rovescia.';

  @override
  String get tourMaintenanceLogTitle => 'Segna un tagliando';

  @override
  String get tourMaintenanceLogBody =>
      'Segna cosa è stato fatto e il conto alla rovescia riparte.';

  @override
  String get tourPlacesTitle => 'Luoghi per motociclisti';

  @override
  String get tourPlacesSubtitle =>
      'Distributori, officine, ricambi e ritrovi vicino a te, su mappa o in elenco.';

  @override
  String get tourPlacesMapTitle => 'Mappa e filtri';

  @override
  String get tourPlacesMapBody =>
      'Filtra per categoria, passa dalla mappa all\'elenco e ottieni indicazioni per qualsiasi luogo.';

  @override
  String get tourPlacesSavedTitle => 'Luoghi salvati';

  @override
  String get tourPlacesSavedBody =>
      'Tocca Salvati, accanto a Tutti, per vedere i luoghi con il segnalibro. Funzionano offline.';

  @override
  String get tourPlacesAddTitle => 'Aggiungi un luogo';

  @override
  String get tourPlacesAddBody =>
      'Conosci un bravo meccanico? Aggiungilo, e valuta i luoghi per aiutare gli altri motociclisti.';

  @override
  String get tourSocialTitle => 'In sella insieme';

  @override
  String get tourSocialSubtitle =>
      'Condividi giri, trova motociclisti e parla di moto, tutto in un posto.';

  @override
  String get tourSocialFeedTitle => 'Feed dei giri e persone';

  @override
  String get tourSocialFeedBody =>
      'Guarda i giri condivisi, trova motociclisti da seguire e scrivi loro direttamente.';

  @override
  String get tourSocialForumsTitle => 'Forum';

  @override
  String get tourSocialForumsBody =>
      'Forum per modello di moto: modifiche, problemi e raduni.';

  @override
  String get tourSocialGroupTitle => 'Giri di gruppo';

  @override
  String get tourSocialGroupBody =>
      'Guidate in gruppo su una mappa in diretta, con push-to-talk verso tutti.';

  @override
  String get tourProfileTitle => 'Il tuo profilo';

  @override
  String get tourProfileSubtitle =>
      'La tua pagina pubblica: statistiche, garage, follower e chi segui.';

  @override
  String get tourProfileLocation => 'Garage › Vedi profilo';

  @override
  String get tourProfileQrTitle => 'Segui con il QR';

  @override
  String get tourProfileQrBody =>
      'Mostra il tuo codice QR così un compagno di giro può seguirti con una scansione, oppure scansiona il suo.';

  @override
  String get tourProfilePrivacyTitle => 'Scegli tu chi vede cosa';

  @override
  String get tourProfilePrivacyBody =>
      'In Modifica profilo decidi chi può vedere il tuo profilo e le tue moto.';

  @override
  String get tourProfileSafeQrTitle => 'Scheda medica SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'Nelle Impostazioni crea una scheda scansionabile con gruppo sanguigno e contatti di emergenza per i soccorritori.';

  @override
  String get tourForumsFindTitle => 'Trova il forum della tua moto';

  @override
  String get tourForumsFindBody =>
      'Si aprono prima i post recenti. Scorri un po\' per il forum della tua moto, Marche e le bacheche a tema, oppure cerca per moto o argomento.';

  @override
  String get tourForumsAskTitle => 'Chiedi e rispondi';

  @override
  String get tourForumsAskBody =>
      'Tocca Pubblica per chiedere di un problema o condividere una guida fai da te o una recensione. La risposta che lo ha risolto viene segnata come soluzione.';

  @override
  String get tourForumsBikeTitle => 'Mostra la tua moto';

  @override
  String get tourForumsBikeBody =>
      'Allega a un post la tua moto o un registro manutenzione, così gli altri sanno esattamente cosa guidi.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Tutte le tue moto, ognuna con il suo contachilometri e il suo storico tagliandi.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'La manutenzione si apre sulla moto attiva. Cambiala quando vuoi.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Tocca una moto per aprire la sua pagina di manutenzione: controlli e benzina. Modifica foto e specifiche dal menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'La tua pagina pubblica: statistiche e garage.';

  @override
  String get fuelTitle => 'Benzina';

  @override
  String get fuelLogTitle => 'Registro rifornimenti';

  @override
  String get fuelAddTitle => 'Segna rifornimento';

  @override
  String get fuelEditTitle => 'Modifica rifornimento';

  @override
  String get fuelLitersLabel => 'Litri';

  @override
  String get fuelGallonsLabel => 'Galloni';

  @override
  String get fuelKmAgoLabel => 'Quanti km fa hai rifornito? (facoltativo)';

  @override
  String get fuelMilesAgoLabel =>
      'Quante miglia fa hai rifornito? (facoltativo)';

  @override
  String get fuelKmAgoHint =>
      'Hai dimenticato di segnarlo? Inserisci i km fatti da allora e il contachilometri viene riportato indietro.';

  @override
  String get fuelMilesAgoHint =>
      'Hai dimenticato di segnarlo? Inserisci le miglia fatte da allora e il contachilometri viene riportato indietro.';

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
    return '$item tra $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item in ritardo di $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item: scade ora';
  }

  @override
  String get widgetServiceFallback => 'Tagliando';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Ancora nessun dato';

  @override
  String get widgetNoServiceData => 'Ancora nessun tagliando';

  @override
  String get widgetNoBike => 'Ancora nessuna moto';

  @override
  String get widgetNoFuelData => 'Nessun rifornimento';

  @override
  String widgetStreakDays(int count) {
    return '$count gg di fila';
  }

  @override
  String get fuelTotalCostLabel => 'Totale pagato';

  @override
  String get fuelPricePerLiterLabel => 'Prezzo al litro';

  @override
  String get fuelPriceHint =>
      'Inserisci due valori tra litri, totale pagato e prezzo al litro; il terzo viene calcolato.';

  @override
  String get fuelPriceHintGallons =>
      'Inserisci due valori tra galloni, totale pagato e prezzo al gallone; il terzo viene calcolato.';

  @override
  String get fuelFullTankLabel => 'Fatto il pieno';

  @override
  String fuelFullTankHint(String unit) {
    return 'Serve per i $unit. Disattivalo se hai rifornito solo in parte.';
  }

  @override
  String get fuelStationLabel => 'Distributore (facoltativo)';

  @override
  String get fuelSave => 'Salva rifornimento';

  @override
  String get fuelSaved => 'Rifornimento salvato';

  @override
  String get fuelUpdated => 'Rifornimento aggiornato';

  @override
  String get fuelSaveFailed => 'Impossibile salvare il rifornimento. Riprova.';

  @override
  String get fuelDeleteTitle => 'Eliminare questo rifornimento?';

  @override
  String get fuelDeleteBody =>
      'Verrà rimosso da questo telefono e dal tuo backup.';

  @override
  String get fuelDeleted => 'Rifornimento eliminato';

  @override
  String get fuelMoneyRequired => 'Inserisci il totale o il prezzo al litro';

  @override
  String get fuelMoneyRequiredGallons =>
      'Inserisci il totale o il prezzo al gallone';

  @override
  String get fuelOdometerBelowEarlier =>
      'Meno km di un rifornimento precedente';

  @override
  String get visitOdometerBelowEarlier =>
      'Meno km di un tagliando precedente. Se il contachilometri è stato sostituito, puoi salvare lo stesso.';

  @override
  String get fuelOdometerAboveLater => 'Più km di un rifornimento successivo';

  @override
  String get fuelEmptyTitle => 'Ancora nessun rifornimento segnato';

  @override
  String fuelEmptyBody(String unit) {
    return 'Segna ogni rifornimento per vedere i tuoi $unit reali e la spesa in benzina.';
  }

  @override
  String get fuelPartial => 'Parziale';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit medi';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Ultimi $unit';
  }

  @override
  String get fuelTotalSpent => 'Spesa benzina';

  @override
  String get fuelTotalLiters => 'Litri';

  @override
  String fuelCostPerKm(String unit) {
    return 'Costo per $unit';
  }

  @override
  String get fuelAvgPrice => 'Prezzo medio/L';

  @override
  String get fuelAvgPriceGallon => 'Prezzo medio/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rifornimenti',
      one: '1 rifornimento',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'I $unit appaiono dopo due pieni.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Ancora nessun rifornimento. Segnane uno per seguire i $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Media $efficiency $unit · ultimo rifornimento $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Ultimo rifornimento $date';
  }

  @override
  String get archiveOptFuelLogs => 'Registri rifornimenti';

  @override
  String get archiveOptFuelLogsHint =>
      'Elimina lo storico rifornimenti di questa moto.';

  @override
  String get chartFuelSpend => 'Spesa benzina al mese';

  @override
  String get chartFuelEfficiency => 'Consumo';

  @override
  String get chartFuelCostPerKm => 'Costo benzina per km';

  @override
  String get chartFuelGallons => 'Galloni al mese';

  @override
  String get chartFuelLiters => 'Litri al mese';

  @override
  String get fuelChartEmptyHint => 'Segna i rifornimenti per vederlo';

  @override
  String get analyticsColMonth => 'Mese';

  @override
  String get analyticsColFillUps => 'Rifornimenti';

  @override
  String get analyticsColDistance => 'Distanza';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Il tuo massimo è stato $value ($month).';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tratti da pieno a pieno',
      one: '1 tratto da pieno a pieno',
    );
    return 'Media $value su $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills => 'Segna due pieni per misurarlo.';

  @override
  String get oemGuideTitle => 'Giri senza interruzioni';

  @override
  String oemGuideIntro(String brand) {
    return 'I telefoni $brand chiudono le app in background per risparmiare batteria, e un giro può interrompersi a metà. Cambia queste tre impostazioni una volta sola.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Attiva l\'avvio automatico (detto anche Autostart, Auto-launch o avvio in background) per ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Apri impostazioni avvio automatico';

  @override
  String get oemGuideStepBattery =>
      'Nelle info app di ThrottleIQ, imposta Batteria su \"Nessuna restrizione\" o \"Consenti attività in background\".';

  @override
  String get oemGuideStepLock =>
      'Nelle app recenti, blocca ThrottleIQ (tieni premuta o trascina giù la sua scheda) così non si chiude quando le svuoti.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Guida passo passo per telefoni $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Giri interrotti su $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'I telefoni $brand possono chiudere ThrottleIQ a metà giro per risparmiare batteria. Tre impostazioni lo evitano, e basta un minuto.';
  }

  @override
  String get oemGuideShowMe => 'Mostrami';

  @override
  String get oemGuideStepSleepingApps =>
      'In Batteria (Assistenza dispositivo) → Limiti di utilizzo in background, togli ThrottleIQ dalle App in sospensione e dalle App in sospensione profonda.';

  @override
  String get oemGuideOpenBatterySettings => 'Apri impostazioni batteria';

  @override
  String get oemGuideSettingsTitle => 'I giri si interrompono?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Impostazioni batteria per non interrompere la registrazione sui telefoni $brand';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Alcuni telefoni chiudono le app in background per risparmiare batteria, e un giro può interrompersi a metà. Se continua a succedere, cambia queste tre impostazioni una volta sola.';

  @override
  String get oemGuideMoreHelpGeneric => 'Guide passo passo per altri telefoni';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Impostazioni batteria per non interrompere la registrazione';

  @override
  String get yourThrottleIqSection => 'Il tuo ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Tieni solo quello che usi. Disattivando una cosa la nascondi e interrompi ciò che raccoglie. Non viene eliminato nulla, quindi puoi riattivarla quando vuoi.';

  @override
  String get communityFieldLabel => 'Community';

  @override
  String get communityFullLabel => 'Tutto';

  @override
  String get communityFullDescription => 'Giri, persone e forum';

  @override
  String get communityForumsLabel => 'Solo forum';

  @override
  String get communityForumsDescription => 'Niente feed o persone';

  @override
  String get communityOffLabel => 'Disattivata';

  @override
  String get communityOffDescription => 'Nessuna community';

  @override
  String get placesModuleTitle => 'Luoghi e percorsi';

  @override
  String get placesModuleSubtitle =>
      'Distributori, meccanici, posti di blocco e percorsi salvati';

  @override
  String get rideTrackingModuleTitle => 'Registrazione giri';

  @override
  String get rideTrackingModuleSubtitle =>
      'Registrazione, analisi dei giri e contachilometri automatico. Usa la tua posizione.';

  @override
  String get moduleKeepOnAction => 'Tieni attivo';

  @override
  String get moduleTurnOffAction => 'Disattiva';

  @override
  String get communityForumsOnlyWarningTitle =>
      'Nascondere giri e motociclisti?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Non vedrai i giri condivisi dagli altri e non potrai seguire nessuno, mandare messaggi o fare giri di gruppo. Chi percorre le tue stesse strade è spesso il primo ad avvisare di una strada chiusa.';

  @override
  String get communityOffWarningTitle => 'Disattivare la community?';

  @override
  String get communityOffWarningBody =>
      'Perderai anche i forum, dove chi ha la tua stessa moto risponde alle domande e condivide soluzioni. Quello che hai già pubblicato resta online.';

  @override
  String get placesOffWarningTitle => 'Disattivare Luoghi?';

  @override
  String get placesOffWarningBody =>
      'Non vedrai i luoghi aggiunti dai motociclisti o da OpenStreetMap (distributori, meccanici, posti di blocco, autovelox) né i tuoi percorsi salvati.';

  @override
  String get rideTrackingOffWarningTitle =>
      'Disattivare la registrazione dei giri?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ smetterà di usare la tua posizione. Registrazione dei giri, analisi e rilevamento dei tragitti si disattivano, e i promemoria dei tagliandi potranno usare solo i km che inserisci tu. I giri passati vengono conservati.';

  @override
  String get rideTrackingOffDuringRide =>
      'Termina il giro prima di disattivare la registrazione dei giri.';

  @override
  String get modulesUpdatedSnack =>
      'Fatto. Ora le schede mostrano solo quello che usi.';

  @override
  String get simpleRidesWeekTitle => 'Ultimi 7 giorni';

  @override
  String get simpleRidesListTitle => 'I tuoi giri';

  @override
  String get simpleRidesFuel => 'Costo benzina (stima)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Chilometri percorsi ogni giorno, ultimi 7 giorni: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Benzina circa $amount';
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
  String get simpleRidesEmptyTitle => 'Ancora nessun giro';

  @override
  String get simpleRidesEmptyBody =>
      'Inizia un giro e lo trovi qui con distanza, tempo e costo della benzina.';

  @override
  String get simpleRidesStartRide => 'INIZIA GIRO';

  @override
  String get simpleRidesNoBikeTitle => 'Prima aggiungi la tua moto';

  @override
  String get simpleRidesNoBikeBody =>
      'I giri vengono salvati sulla tua moto, quindi aggiungila per iniziare.';

  @override
  String get simpleRidesAddBike => 'Aggiungi moto';

  @override
  String get simpleRidesDistance => 'Distanza';

  @override
  String get simpleRidesTime => 'Tempo';

  @override
  String get simpleRidesTopSpeed => 'Velocità max';

  @override
  String get simpleRidesAvgSpeed => 'Velocità media';

  @override
  String get simpleRidesNotFound => 'Questo giro non è su questo telefono.';

  @override
  String get simpleBikeChecksTitle => 'Manutenzione';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Fatto';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count controlli a posto',
      one: '1 controllo a posto',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Ancora nessun controllo impostato. Dicci quando sono stati fatti l\'ultima volta e te li ricorderemo.';

  @override
  String get simpleBikeSetupAction => 'Imposta la manutenzione';

  @override
  String get simpleBikeFuelTitle => 'Storico rifornimenti';

  @override
  String get simpleBikeFuelEmpty => 'Ancora nessun rifornimento.';

  @override
  String get simpleBikeAddFuel => 'Segna rifornimento';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Cerca nei dintorni';

  @override
  String get simpleBikeNearbyAction => 'Trova distributori e meccanici vicini';

  @override
  String get simpleBikeNearbyFuel => 'Distributori';

  @override
  String get simpleBikeNearbyGarage => 'Meccanici';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Nessuno trovato entro $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'a $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Prima aggiungi la tua moto';

  @override
  String get simpleBikeNoBikeBody =>
      'I suoi controlli, la benzina e i documenti appaiono qui.';

  @override
  String get simpleBikeAddBike => 'Aggiungi moto';

  @override
  String get simpleModeTitle => 'Modalità semplice';

  @override
  String get simpleModeSubtitle =>
      'Solo l\'essenziale: pulsanti grandi, numeri chiari. Disattivala quando vuoi per riavere tutto.';

  @override
  String get simpleModeOnTitle => 'Passare alla modalità semplice?';

  @override
  String get simpleModeOnBody =>
      'Vedrai solo l\'essenziale. Forum, chat, feed dei giri, Luoghi, percorsi e statistiche dettagliate vengono nascosti, non eliminati. Disattivala quando vuoi nelle Impostazioni per riaverli.';

  @override
  String get simpleModeOnAction => 'Passa a semplice';

  @override
  String get simpleModeNavHome => 'Home';

  @override
  String get simpleModeNavBike => 'Moto';

  @override
  String get simpleModeOffSnack => 'L\'app completa è tornata.';

  @override
  String get simpleModeCommunityPeople =>
      'La modalità semplice mantiene Persone: trova motociclisti e seguili. Forum, chat e feed dei giri sono nascosti.';

  @override
  String get simpleModeCommunityHidden =>
      'La community è nascosta in modalità semplice.';

  @override
  String get simpleHomeOpenRide => 'Giro in corso: aprilo';

  @override
  String get simpleHomeNoBike =>
      'Aggiungi la tua moto per vedere giri, benzina e tagliandi in un posto solo.';

  @override
  String get simpleHomeNoFuel =>
      'Ancora nessun rifornimento. Aggiungi il prossimo per vedere quanto spendi e quanto consumi.';

  @override
  String get simpleHomeThisMonth => 'Questo mese';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit percorsi';
  }

  @override
  String get simpleHomeFuelSpent => 'spesi in benzina';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · buono';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · nella norma';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · meno $unit del solito';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Il tuo solito: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Consumo: dati ancora insufficienti. Fai il pieno due volte per vederlo.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Consumo $kmpl $unit · ancora un pieno per valutarlo';
  }

  @override
  String get simpleHomeHelp => 'Emergenza';

  @override
  String get simpleHomeHelpTitle => 'Emergenza';

  @override
  String get simpleHomeHelpBody =>
      'Chiama un contatto di famiglia o mandagli un messaggio con la tua posizione. Non viene inviato nulla finché non premi invia nella tua app di messaggi.';

  @override
  String get simpleHomeSendLocation => 'Invia la mia posizione';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Ho bisogno di aiuto. Sono qui: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Impossibile ottenere la tua posizione. Controlla che la localizzazione sia attiva, poi riprova.';

  @override
  String get simpleHomeSmsFailed =>
      'Impossibile aprire la tua app di messaggi.';

  @override
  String get simpleHomeNoContacts =>
      'Non hai ancora aggiunto un contatto di famiglia.';

  @override
  String get simpleHomeAddContact => 'Aggiungi un contatto di famiglia';

  @override
  String get simpleHomeContactsFailed =>
      'Impossibile caricare i contatti di famiglia. Controlla internet, poi riprova.';

  @override
  String get manualOdometerHint =>
      'I giri non vengono registrati, quindi aggiorna i km ogni tanto per mantenere precisi i promemoria dei tagliandi.';

  @override
  String get phonePlacementLabel => 'Telefono';

  @override
  String get phonePlacementMount => 'Sul supporto';

  @override
  String get phonePlacementPocket => 'In tasca';

  @override
  String get phonePlacementBag => 'In borsa';

  @override
  String get phonePlacementHint =>
      'Aiuta l\'app a distinguere una caduta da un sobbalzo.';

  @override
  String impactQuestionTitle(String time) {
    return 'Possibile caduta alle $time';
  }

  @override
  String get impactQuestionBody =>
      'Il telefono ha sentito un colpo forte e poi si è fermato. Hai avuto una caduta?';

  @override
  String get impactAnswerYes => 'Sì, una caduta';

  @override
  String get impactAnswerPhoneFell => 'No, è caduto il telefono';

  @override
  String get impactAnswerBump => 'No, solo un sobbalzo';

  @override
  String get impactAnswerJump => 'No, un salto o un atterraggio';

  @override
  String get rideTerrainOffRoad => 'Fuoristrada';

  @override
  String get rideTerrainTooltip =>
      'Modalità fuoristrada: gli atterraggi dai salti non vengono segnalati come cadute';

  @override
  String get impactAnswerHardStop => 'No, ho frenato forte';

  @override
  String get impactAnswerUnsure => 'Non lo so';

  @override
  String get impactFollowUpTitle =>
      'Meno male che stai bene. Due domande veloci aiutano l\'app a imparare:';

  @override
  String get impactSeverityLabel => 'Quanto è stata grave?';

  @override
  String get impactSeverityNone => 'Nessuna ferita';

  @override
  String get impactSeverityMinor => 'Ferite lievi';

  @override
  String get impactSeverityMedical => 'Sono servite cure mediche';

  @override
  String get impactSurfaceLabel => 'Fondo stradale';

  @override
  String get surfacePaved => 'Asfalto';

  @override
  String get surfaceBroken => 'Strada rovinata';

  @override
  String get surfaceDirt => 'Terra';

  @override
  String get surfaceGravel => 'Ghiaia';

  @override
  String get surfaceWet => 'Bagnato';

  @override
  String get surfaceRailCrossing => 'Passaggio a livello';

  @override
  String get surfaceSpeedBump => 'Dosso';

  @override
  String get impactSaveAnswer => 'Salva';

  @override
  String get impactThanks => 'Grazie — ci aiuta.';

  @override
  String get reportCrashAction => 'Segnala incidente o caduta';

  @override
  String get reportCrashTitle => 'Quando è successo?';

  @override
  String get reportCrashBody =>
      'Scorri fino al momento della caduta. Aiuta l\'app a imparare dalle cadute che non ha rilevato.';

  @override
  String get reportCrashSaved => 'Segnalato. Grazie.';

  @override
  String get crashResearchTitle =>
      'Aiuta a migliorare il rilevamento incidenti';

  @override
  String get crashResearchDesc =>
      'Condivide le tue risposte sulle cadute e i dati dei sensori in quei momenti, senza il tuo nome né la posizione esatta (solo un\'area di ~1 km). Disattivato di default.';

  @override
  String get editRide => 'Modifica giro';

  @override
  String get seeMore => 'Vedi altro';

  @override
  String get deleteRide => 'Elimina giro';

  @override
  String get deleteSharedPostBody =>
      'Viene eliminato solo il post condiviso. I dati del giro restano nella tua cronologia.\n\nPer eliminare tutto di questo giro, vai su Giri → Cronologia → quel giro → Elimina.';

  @override
  String get deleteRideConfirmTitle => 'Eliminare questo giro?';

  @override
  String get deleteRideConfirmBody =>
      'Il giro, il suo percorso e le statistiche vengono eliminati definitivamente dalla tua cronologia. Viene rimosso anche il post condiviso, se c\'è. Non si può annullare.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Impossibile salvare le modifiche: $e';
  }

  @override
  String get rideActionsTooltip => 'Azioni del giro';

  @override
  String get copCheckpointHere => 'Posto di blocco qui';

  @override
  String get parkingPinHere => 'Segna parcheggio';

  @override
  String get batterySaver => 'Risparmio batteria';

  @override
  String get minimizeRide => 'Riduci';

  @override
  String get checkpointExpiresInDay => 'Scade tra 24 h';

  @override
  String get checkpointPermanent => 'Permanente';

  @override
  String get checkpointSaved => 'Posto di blocco salvato';

  @override
  String get checkpointSaveFailed => 'Impossibile salvare il posto di blocco';

  @override
  String get noGpsFixYet => 'GPS non ancora agganciato';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Registrazione giro · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Giro in pausa · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Indicazioni per la moto';

  @override
  String placeReportedAt(String time) {
    return 'Segnalato $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'scade tra $hours h';
  }

  @override
  String get placeReportExpired => 'scaduto';

  @override
  String get placesCacheTitle => 'Luoghi offline';

  @override
  String get placesCacheSubtitle =>
      'Distributori, officine e altri luoghi salvati su questo telefono dai tuoi giri, così si caricano senza connessione dati.';

  @override
  String get placesCacheClear => 'Svuota';

  @override
  String get placesCacheCleared => 'Luoghi offline rimossi';

  @override
  String get placesCacheClearFailed => 'Impossibile rimuovere i luoghi offline';

  @override
  String get forumShare => 'Condividi';

  @override
  String get forumShareToGroupsTitle => 'Condividi nei gruppi';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Ogni post appare in Tutti i motociclisti. Puoi scegliere anche fino a $max gruppi.';
  }

  @override
  String get allRidersGroup => 'Tutti i motociclisti';

  @override
  String get allRidersGroupSubtitle => 'Tutti i post di tutti i gruppi';

  @override
  String get noticeBoard => 'Bacheca avvisi ThrottleIQ';

  @override
  String get noticeBoardSubtitle =>
      'Aggiornamenti ufficiali dal team di ThrottleIQ';

  @override
  String get pinnedNotice => 'Avviso in evidenza';

  @override
  String get waitingToUpload => 'In attesa di caricamento';

  @override
  String get forumShareYourGroups => 'I tuoi gruppi';

  @override
  String forumShareCount(int count, int max) {
    return '$count di $max gruppi';
  }

  @override
  String get advancedSettingsTitle => 'Avanzate';

  @override
  String get advancedSettingsSubtitle =>
      'Parti dell\'app, dati offline, ricerca e specchietto Indriyo';

  @override
  String get indriyoSection => 'Specchietto Indriyo';

  @override
  String get indriyoDescription =>
      'Abbina la telecamera posteriore Indriyo per avere uno specchietto sullo schermo mentre guidi. Non dà avvisi.';

  @override
  String get indriyoEnableTitle => 'Usa Indriyo';

  @override
  String get indriyoEnableSubtitle =>
      'Aggiunge un pulsante specchietto alla schermata del giro';

  @override
  String get indriyoPairingSteps =>
      '1. Accendi la telecamera Indriyo.\n2. Collegati al suo Wi-Fi dalle impostazioni Wi-Fi del telefono.\n3. Tocca Prova connessione.';

  @override
  String get indriyoStreamUrlLabel =>
      'Indirizzo dello streaming della telecamera';

  @override
  String get indriyoTestConnection => 'Prova connessione';

  @override
  String get indriyoTesting => 'Prova in corso…';

  @override
  String get indriyoConnected => 'Telecamera trovata. Indriyo è abbinata.';

  @override
  String get indriyoNotConnected =>
      'Impossibile raggiungere la telecamera. Controlla di essere sul suo Wi-Fi e che l\'indirizzo sia giusto.';

  @override
  String get indriyoInvalidUrl =>
      'Inserisci un indirizzo che inizi con http:// o https://';

  @override
  String get indriyoSimulationTitle => 'Modalità demo';

  @override
  String get indriyoSimulationSubtitle =>
      'Mostra traffico e avvisi inventati al posto della telecamera. Solo per provare lo specchietto.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Costo benzina per miglio';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Puoi aggiungere fino a $max contatti di emergenza. Rimuovine uno per aggiungerne un altro.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, giro di gruppo in diretta, $count in sella. Apri';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Unirti al giro di $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Se ti unisci, condividi la tua posizione in diretta con $name e con tutti gli altri in questo giro mentre la mappa del gruppo è aperta. Unisciti solo a motociclisti che conosci. Parte anche la registrazione del tuo giro.';
  }

  @override
  String get groupRideShareLocationTitle =>
      'Condividere la posizione in diretta?';

  @override
  String get groupRideShareLocationBody =>
      'Tutti in questo giro, compreso chi lo organizza, vedranno dove sei mentre questa mappa è aperta. Se non la condividi, puoi comunque vedere il gruppo.';

  @override
  String get groupRideNotSharingLocation =>
      'Non stai condividendo la posizione, quindi il gruppo non può vederti. Tu puoi ancora vedere gli altri.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Seguire $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Segui solo motociclisti che conosci. Se ricambiano, possono vedere i giri e i dettagli del profilo che condividi con i follower reciproci.';

  @override
  String get followLinkUnavailable =>
      'Impossibile caricare il profilo di questo motociclista, quindi non hai iniziato a seguire nessuno. Controlla la connessione o cercalo in Cerca.';

  @override
  String get maintRecordsTitle => 'Storico, costi e documenti';

  @override
  String get themeSection => 'Tema';

  @override
  String get themeDescription => 'Colori, caratteri e angoli per tutta l\'app.';

  @override
  String get themeDarkClassicLabel => 'Scuro classico';

  @override
  String get themeNeoWhiteLabel => 'Neo chiaro';

  @override
  String get themeNeoDarkLabel => 'Neo scuro';

  @override
  String get themeRetroWhiteLabel => 'Retro chiaro';

  @override
  String get themeWhiteEditorialLabel => 'Editoriale bianco';

  @override
  String get batchExportTitle => 'Esporta più giri';

  @override
  String get batchExportSubtitle =>
      'Tanti giri in un GPX + un JSON, per fogli di calcolo o IA';

  @override
  String get batchExportAllBikes => 'Tutte le moto';

  @override
  String get batchExportAnyDate => 'Qualsiasi data';

  @override
  String get batchExportMinKm => 'Km min';

  @override
  String get batchExportMaxKm => 'Km max';

  @override
  String get batchExportAction => 'Esporta';

  @override
  String get batchExportNoRides =>
      'Nessun giro concluso corrisponde a questi filtri';

  @override
  String get forumsFeedEmpty =>
      'Ancora nessun post. Tocca Pubblica per iniziarne uno!';

  @override
  String get boardBrands => 'Marche';

  @override
  String get forumPostButton => 'Pubblica';

  @override
  String get forumPostTypeOthers => 'Altro';

  @override
  String get forumTopicSearchHint => 'Cerca argomenti, es. Yamaha o olio';

  @override
  String get forumSuggested => 'Suggeriti';

  @override
  String get forumEveryPostInFeed =>
      'Ogni post appare nel feed dei Forum, con o senza argomento.';

  @override
  String forumTopicsLabel(int max) {
    return 'Argomenti (max $max)';
  }

  @override
  String get goalsTitle => 'Cosa vuoi da ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Scegli quello che ti serve. Il resto puoi attivarlo più avanti.';

  @override
  String get goalTracking => 'Registrare i miei giri';

  @override
  String get goalTrackingDesc =>
      'Registrazione automatica dei giri, statistiche e consigli per guidare meglio';

  @override
  String get goalMaintenance => 'Manutenzione e costi di gestione';

  @override
  String get goalMaintenanceDesc =>
      'Promemoria dei tagliandi, benzina e costo giornaliero';

  @override
  String get goalFamily => 'Condividere i giri in diretta con la famiglia';

  @override
  String get goalFamilyDesc =>
      'Imposta una password in Impostazioni > Avanzate per avere un link che mostra dove sei';

  @override
  String get goalConnect => 'Conoscere altri motociclisti';

  @override
  String get goalConnectDesc => 'Feed dei giri, chat e giri di gruppo';

  @override
  String get goalHelp => 'Farmi aiutare con i problemi della moto';

  @override
  String get goalHelpDesc => 'Chiedi e rispondi nei forum';

  @override
  String get goalLocal => 'Valutare officine e distributori';

  @override
  String get goalLocalDesc => 'Vedi e valuta i luoghi vicino a te';

  @override
  String get goalAlwaysIncluded => 'Sempre incluso';

  @override
  String get goalsFootnote =>
      'Non viene eliminato nulla. Puoi cambiare quando vuoi in Impostazioni → Avanzate.';

  @override
  String get goalsContinue => 'Continua';

  @override
  String get goalsContinueMaintenanceOnly =>
      'Continua solo con la manutenzione';

  @override
  String get offerTitle1 => 'Vuoi di più da ThrottleIQ?';

  @override
  String get offerTitle2 => 'Ancora in assetto leggero?';

  @override
  String get offerBody =>
      'Queste parti sono disattivate. Spunta quelle che vuoi attivare.';

  @override
  String get offerTurnOn => 'Attiva';

  @override
  String get offerNotNow => 'Non ora';

  @override
  String get offerRemindWeek => 'Ricordamelo tra 7 giorni';

  @override
  String get offerDontAskAgain => 'Non chiedere più';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading è ancora giusto?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Include $delta da tragitti rilevati in automatico dall\'ultimo controllo';
  }

  @override
  String get odometerCheckPromptHint =>
      'Conferma i km della moto, così i conti alla rovescia della manutenzione restano precisi.';

  @override
  String get odometerCheckYesRight => 'Sì, giusto';

  @override
  String get odometerCheckFixIt => 'Correggi';

  @override
  String get odometerCheckNotNow => 'Non ora';

  @override
  String get odometerConfirmedToast => 'Contachilometri confermato';

  @override
  String get spendOther => 'Altro (note e cose da fare)';

  @override
  String get serviceRecordOther => 'Altro';

  @override
  String get bikeNotesTitle => 'Note';

  @override
  String get bikeNotesAll => 'Tutte le note';

  @override
  String get bikeNotesCardEmpty =>
      'Appunta una nota o una cosa da fare per questa moto.';

  @override
  String get bikeNotesEmpty => 'Ancora niente qui.';

  @override
  String get bikeNotesNote => 'Nota';

  @override
  String get bikeNotesTodo => 'Da fare';

  @override
  String get bikeNotesTextHint => 'Cosa vuoi ricordare?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Costo in $currency (facoltativo)';
  }

  @override
  String get bikeNotesPin => 'Fissa nella pagina di manutenzione';

  @override
  String get bikeNotesAdd => 'Aggiungi';

  @override
  String get bikeNotesSave => 'Salva';

  @override
  String get bikeNotesDelete => 'Elimina';

  @override
  String get odometerMi => 'Contachilometri (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Attuale ($value)';
  }

  @override
  String get snoozeThreeDays => '3 giorni';

  @override
  String get snoozeOneWeek => '1 settimana';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Dopo $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, torna dopo $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Dal manuale $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Stima: accorcia gli intervalli per polvere e traffico a singhiozzo, non viene dal manuale';

  @override
  String get ridesOnThisBike => 'Giri con questa moto';

  @override
  String get setupHistoryLabel => 'Cos\'altro sai?';

  @override
  String get setupHistoryHelper =>
      'Lascia vuoti i campi se è appena stato fatto. Quello che non sai viene elencato tra le cose da controllare.';

  @override
  String get setupHistoryDone => 'Già fatto';

  @override
  String get setupHistoryNotFitted => 'Non c\'è sulla mia';

  @override
  String get leanGaugesAction => 'Indicatori piega e G';

  @override
  String get voiceCoachSubtitle => 'Avvisi vocali mentre guidi';

  @override
  String get voiceCoachOverspeed => 'Velocità eccessiva, al limite qui sopra';

  @override
  String get voiceCoachLean => 'Angolo di piega';

  @override
  String get voiceCoachFatigue => 'Stanchezza: è ora di una pausa';

  @override
  String get voiceCoachAction => 'Coach vocale';

  @override
  String get lapTimerAction => 'Cronometro giri (linea qui)';

  @override
  String get leanEstimateLabel => 'PIEGA (STIMA)';

  @override
  String get gForceLabel => 'FORZA G';

  @override
  String get gForcePeakLabel => 'PICCO G';

  @override
  String get lapWaiting =>
      'Cronometro: ripassa da questo punto per completare un giro';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Giro $count · ultimo $last · migliore $best';
  }

  @override
  String get coachOverspeed => 'Velocità oltre il limite. Rallenta.';

  @override
  String get coachTakeABreak => 'Guidi da un po\'. Fai una pausa.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg gradi di piega.';
  }

  @override
  String get leanLeftShort => 'sinistra';

  @override
  String get leanRightShort => 'destra';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Piega $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Curve e forza G';

  @override
  String get analysisMaxLean => 'Piega massima (stima)';

  @override
  String get analysisLeanLeftRight => 'Piega sinistra / destra';

  @override
  String get analysisPeakLateral => 'Picco in curva';

  @override
  String get analysisPeakBrake => 'Picco in frenata';

  @override
  String get analysisPeakAccel => 'Picco in accelerazione';

  @override
  String get analysisSpeedMixTitle => 'Fasce di velocità (tempo · distanza)';

  @override
  String get speedBandStopped => 'Fermo (sotto 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Fermo (sotto 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Urbana ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Allegra ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Veloce ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Curve (stima)';

  @override
  String get analysisCornersTotal => 'Curve';

  @override
  String get analysisCornersLeftRight => 'Sinistra / destra';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Curve per $unit';
  }

  @override
  String get analysisLeaningShare => 'Tempo in marcia passato in piega';

  @override
  String get analysisLongestTurn => 'Curva più lunga';

  @override
  String get analysisTrailBrake => 'Frenate brusche in piega';

  @override
  String get analysisSkillsTitle => 'Abilità di guida (stima)';

  @override
  String get skillBraking => 'Frenata';

  @override
  String get skillThrottle => 'Gas';

  @override
  String get skillCornering => 'Equilibrio';

  @override
  String get skillPace => 'Regolarità';

  @override
  String get skillSpeed => 'Controllo velocità';

  @override
  String analysisPer100Title(String unit) {
    return 'Eventi ogni 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Salita';

  @override
  String get analysisMaxGrade => 'Salita più ripida';

  @override
  String get analysisClimbRate => 'Velocità salita';

  @override
  String get analysisJamCostTitle => 'Costo del traffico (stima)';

  @override
  String get analysisJamFuel => 'Benzina bruciata da fermo';

  @override
  String get analysisJamMoney => 'Costo';

  @override
  String get chartLeanBalance => 'Equilibrio piega sinistra/destra';

  @override
  String get chartSpeedByHour => 'Velocità in marcia per ora di partenza';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Più veloce se parti alle $fast, più lento alle $slow';
  }

  @override
  String get chartHarshPer100Km => 'Manovre brusche ogni 100 km';

  @override
  String get sensorCheckAction => 'Controlla sensori';

  @override
  String sensorCheckScore(int score) {
    return 'Stato sensori $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Nessun segnale GPS. Controlla il permesso di posizione e vai all\'aperto.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS preciso entro $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Sensore di movimento funzionante';

  @override
  String get sensorCheckImuMissing => 'Nessun dato dal sensore di movimento';

  @override
  String get sensorCheckBatteryOk =>
      'Le impostazioni batteria consentono la registrazione in background';

  @override
  String get sensorCheckBatteryLimited =>
      'L\'ottimizzazione della batteria può interrompere la registrazione in background';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Report PDF';

  @override
  String get rideReportTitle => 'Report del giro ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'La posizione precisa è disattivata. Attivala nelle Impostazioni per registrare un giro.';

  @override
  String get autoTrackingChannelName => 'Registrazione giri';

  @override
  String get autoTrackingChannelDesc =>
      'Mostrato mentre ThrottleIQ registra un giro o ne attende uno.';

  @override
  String get autoTrackingWatchingNotification => 'In attesa di giri';

  @override
  String get indriyoNoSignal => 'TELECAMERA SENZA SEGNALE';

  @override
  String get indriyoMirrorOnly => 'SOLO SPECCHIETTO - NESSUN AVVISO';

  @override
  String statsShareGetApp(String link) {
    return 'Scarica ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Rimuovere $name da questo giro?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Non vedrà più dov\'è il gruppo e non potrà rientrare in questo giro con il codice.';

  @override
  String get groupRideEndForAllTitle =>
      'Terminare il giro di gruppo per tutti?';

  @override
  String get groupRideEndForAllBody =>
      'Hai avviato tu questo giro, quindi se lo lasci termina per tutto il gruppo e il codice smette di funzionare. La registrazione del tuo giro continua.';

  @override
  String notifFollowedYou(String name) {
    return '$name ha iniziato a seguirti';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name ti invita a fare un giro insieme';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name partecipa al tuo giro';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count in sella';
  }

  @override
  String get deleteReplyQuestion => 'Eliminare la risposta?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risposte',
      one: '1 risposta',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Luogo aggiunto';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Chiama $number (emergenza)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Ho bisogno di aiuto. La mia ultima posizione nota, di $minutes min fa: $link';
  }

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get privacyPolicySubtitle =>
      'Cosa salviamo, chi lo vede e come eliminarlo';

  @override
  String get byContinuingYouAgree =>
      'Continuando accetti le regole della community e l\'informativa sulla privacy.';

  @override
  String get forgotPassword => 'Password dimenticata?';

  @override
  String passwordResetSent(String email) {
    return 'Se $email ha un account, il link per reimpostare la password è in arrivo. Controlla la posta in arrivo e lo spam.';
  }

  @override
  String get deleteAccountExplain =>
      'Non si può annullare. Potrebbe esserti chiesto di accedere di nuovo.\n\nEliminati subito: il tuo accesso, tutto ciò che è su questo telefono e, nel cloud, i tuoi giri e le tracce GPS, i giri condivisi, le moto, i registri di manutenzione e rifornimenti, i percorsi salvati, i contatti di emergenza, la scheda medica, chi segui e chi ti segue, le notifiche e i link in diretta. Il tuo profilo viene nascosto.\n\nNon eliminati subito: post e risposte nei forum, commenti, recensioni, luoghi, messaggi, giri di gruppo, foto caricate, dati sugli incidenti, badge e i dati del tuo profilo e del nome utente. Questi, e tutto ciò che non è stato possibile rimuovere subito, vengono eliminati a mano entro 30 giorni se scrivi a hello@blankframe.tech dall\'indirizzo con cui ti sei registrato.';

  @override
  String bugReportSendTo(String email) {
    return 'Invia la segnalazione a $email.';
  }

  @override
  String get timeAgoJustNow => 'proprio ora';

  @override
  String timeAgoSeconds(String count) {
    return '$count s fa';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count min fa';
  }

  @override
  String timeAgoHours(String count) {
    return '$count h fa';
  }

  @override
  String timeAgoDays(String count) {
    return '$count g fa';
  }

  @override
  String get thisIsEbike => 'È una moto elettrica';

  @override
  String get checkHintFuel => 'es. 95 ottani, Shell V-Power, serbatoio da 14L';

  @override
  String get checkHintOilChange => 'es. Motul 7100 10W-40 sintetico (1.2L)';

  @override
  String get checkHintOilFilter => 'es. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'es. Anteriore: 110/70 R17 (DOT 2423), posteriore: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'es. DID 520 X-Ring (114 maglie), pasta catena Motul';

  @override
  String get checkHintChainTension =>
      'es. 25-30 mm di gioco sul cavalletto laterale';

  @override
  String get checkHintBrakeFluid =>
      'es. Motul DOT 5.1 / liquido idraulico DOT 4';

  @override
  String get checkHintFrontPads => 'es. Brembo sinterizzate 07BB38SA';

  @override
  String get checkHintRearPads =>
      'es. Pastiglie / ganasce posteriori Nissin OEM';

  @override
  String get checkHintSparkPlug => 'es. NGK CPR8EA-9, distanza 0.8-0.9mm';

  @override
  String get checkHintBattery => 'es. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'es. Motul Motocool Expert premiscelato 50:50';

  @override
  String get checkHintAirFilter => 'es. Filtro aria lavabile BMC / K&N';

  @override
  String get checkHintOther =>
      'es. Marca, specifiche, codici ricambio, date di produzione, note...';

  @override
  String get placeAddedOnRideMap =>
      'Autovelox aggiunto. Appare sulla mappa del giro.';

  @override
  String rideShareText(String link) {
    return 'Guarda questo giro su ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Scansiona per vedere questo giro';
}
