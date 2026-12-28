// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get suggestedForYou => 'Vorschläge für dich';

  @override
  String get showMore => 'Mehr anzeigen';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get riderFallbackName => 'Fahrer';

  @override
  String get appearanceSection => 'Darstellung';

  @override
  String get languageSection => 'Sprache';

  @override
  String get languageSystemLabel => 'Systemstandard';

  @override
  String get languageSystemDescription => 'Wie dein Handy';

  @override
  String get emergencyContactsSection => 'Notfallkontakte';

  @override
  String get emergencyContactsDescription =>
      'Für deine SafeQR-Karte und den Notfall-Button im einfachen Modus. ThrottleIQ erkennt noch keine Unfälle und alarmiert auch niemanden.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ alarmiert diese Kontakte noch nicht automatisch.';

  @override
  String get emergencyContactsAckTitle =>
      'Kontakte werden noch nicht alarmiert';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ hat den Kontakt gespeichert, kann ihm nach einem Unfall aber noch keine SMS oder E-Mail schicken. Sag bis dahin jemandem deine Route, bevor du losfährst.';

  @override
  String get emergencyContactsAckAction => 'Verstanden';

  @override
  String get emergencyContactsEmpty =>
      'Noch keine Kontakte – füge jemanden hinzu, dem du vertraust.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Kontakte konnten nicht geladen werden: $error';
  }

  @override
  String get addAction => 'Hinzufügen';

  @override
  String get cancelAction => 'Abbrechen';

  @override
  String get addEmergencyContactTitle => 'Notfallkontakt hinzufügen';

  @override
  String get contactNameField => 'Name';

  @override
  String get contactPhoneField => 'Telefon';

  @override
  String get contactEmailFieldOptional => 'E-Mail (optional)';

  @override
  String get signOutAction => 'Abmelden';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Fahrten';

  @override
  String get navRecordLabel => 'Aufnahme';

  @override
  String get navPlacesLabel => 'Orte';

  @override
  String get navProfileLabel => 'Profil';

  @override
  String get bikePickerSheetTitle => 'Heute unterwegs mit';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrten',
      one: '1 Fahrt',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Wechseln';

  @override
  String get ridesStatLabel => 'Fahrten';

  @override
  String get kilometresStatLabel => 'Kilometer';

  @override
  String get dayStreakStatLabel => 'Tage in Serie';

  @override
  String get rideNotFoundMessage => 'Fahrt nicht gefunden';

  @override
  String get niceRideGreeting => 'Schöne Fahrt!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Schöne Fahrt, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'Dauer';

  @override
  String get avgSpeedStatLabel => 'Schnitt';

  @override
  String get maxSpeedStatLabel => 'max.';

  @override
  String get movingStatLabel => 'in Fahrt';

  @override
  String get jamStatLabel => 'im Stau';

  @override
  String get scoreSmoothLabel => 'Butterweich';

  @override
  String get scoreSteadyLabel => 'Solide';

  @override
  String get scoreAggressiveLabel => 'Aggressiv';

  @override
  String get speedBandIdleLabel => 'Stand';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Zügig';

  @override
  String get speedBandHardLabel => 'Schnell';

  @override
  String get speedOutlierTitle => 'Schneller als hier üblich';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Du warst auf einem Teil dieser Fahrt $riderKmh km/h schnell – andere Fahrer sind hier meist mit etwa $baselineKmh km/h unterwegs.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Du warst auf einem Teil dieser Fahrt $riderMph mph schnell – andere Fahrer sind hier meist mit etwa $baselineMph mph unterwegs.';
  }

  @override
  String get ridingScoreLabel => 'Fahrscore';

  @override
  String get outOf100Label => 'von 100';

  @override
  String get hardBrakesStatLabel => 'harte Bremsungen';

  @override
  String get rapidAccelStatLabel => 'stark beschleunigt';

  @override
  String get highJerkStatLabel => 'starke Rucke';

  @override
  String get routeSectionLabel => 'Route';

  @override
  String get saveAndDoneAction => 'Speichern & fertig';

  @override
  String get shareAction => 'Teilen';

  @override
  String get rideReplayPlay => 'Fahrt abspielen';

  @override
  String get rideReplayPause => 'Wiedergabe pausieren';

  @override
  String get exportJsonAction => 'JSON exportieren';

  @override
  String get exportGpxAction => 'GPX exportieren';

  @override
  String get exportCsvAction => 'CSV exportieren';

  @override
  String get exportFailedMessage => 'Export fehlgeschlagen';

  @override
  String get telemetrySectionLabel => 'Telemetrie';

  @override
  String get ridingPaceLabel => 'Schnitt in Fahrt';

  @override
  String get movingStoppedLabel => 'In Fahrt / Stand';

  @override
  String get routeGpsDetailsLabel => 'GPS-Details zur Route';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Trackpunkte',
      one: '1 Trackpunkt',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Start';

  @override
  String get finishPointLabel => 'Ziel';

  @override
  String get exploreFullRouteAction => 'Ganze Route auf der Karte ansehen';

  @override
  String get saveAsRouteAction => 'Als Route speichern';

  @override
  String get mapExpandHintLabel => 'Tippen zum Vergrößern';

  @override
  String get elevationGainLabel => 'Höhenmeter bergauf';

  @override
  String get elevationLossLabel => 'Höhenmeter bergab';

  @override
  String get elevationProfileLabel => 'Höhenprofil';

  @override
  String get speedProfileLabel => 'Tempoprofil';

  @override
  String get rideExportShareSubject => 'ThrottleIQ-Fahrtexport';

  @override
  String get autoTrackingTileTitle => 'Fahrten automatisch erkennen';

  @override
  String get autoTrackingTileSubtitle =>
      'Zeichnet eine Fahrt auf, ohne dass du auf Start tippst. Braucht etwa 3–5 % Akku am Tag, wenn du nicht fährst.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Schalte die Ortungsdienste ein, damit ThrottleIQ Fahrten erkennen kann.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Zum Erkennen von Fahrten ist die Standortberechtigung nötig. Tippe auf EINSTELLUNGEN, öffne Standort, wähle „Immer“ (Android: „Immer zulassen“), komm zurück und schalte die Funktion wieder ein.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ braucht den Standort im Hintergrund, um Fahrten zu erkennen. Tippe auf EINSTELLUNGEN, öffne Standort, wähle „Immer“ (Android: „Immer zulassen“), komm zurück und schalte die Funktion wieder ein.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Hintergrund-Tracking konnte auf diesem Gerät nicht gestartet werden.';

  @override
  String get bikeConfirmationTitle => 'Welches Bike war das?';

  @override
  String get bikeConfirmationBody =>
      'Wir haben diese Fahrt automatisch erkannt und deinem aktiven Bike zugeordnet. Bestätige das, damit deine Service-Erinnerungen stimmen.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Fahrt aktualisiert.';

  @override
  String get notAMotorcycleRideAction => 'Keine Motorradfahrt';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Keine Motorradfahrt?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Das löscht die Fahrt und zieht ihre Strecke wieder vom Bike ab, damit die Service-Erinnerungen stimmen. Falls es dazu einen geteilten Beitrag gibt, wird er auch entfernt. Das lässt sich nicht rückgängig machen.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Zugeordnet: $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Bike wechseln';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Gruppe';

  @override
  String get rideModeInviteFriendsAction => 'Freunde einladen';

  @override
  String get rideModeJoinByCodeAction => 'Mit Code beitreten';

  @override
  String get joinRideByCodeTitle => 'Einer Fahrt beitreten';

  @override
  String get joinRideByCodeSubtitle =>
      'Gib den 6-stelligen Code ein, den du vom Ersteller der Fahrt bekommen hast.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Beitreten';

  @override
  String get joinRideCodeInvalidFormat =>
      'Das sieht nicht nach einem gültigen Code aus.';

  @override
  String get joinRideGenericError =>
      'Du konntest der Fahrt nicht beitreten. Prüfe den Code und versuch es noch mal.';

  @override
  String get shareRideCodeButtonTooltip => 'Fahrtcode teilen';

  @override
  String get shareRideCodeTitle => 'Code dieser Fahrt teilen';

  @override
  String get shareRideCodeSubtitle =>
      'Mit diesem Code kann jeder beitreten, solange die Fahrt läuft.';

  @override
  String get shareRideCodeCopyAction => 'Code kopieren';

  @override
  String get shareRideCodeShareAction => 'Teilen';

  @override
  String get shareRideCodeCopied => 'Code in die Zwischenablage kopiert';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Fahr mit bei „$rideName“ auf ThrottleIQ – mit dem Code $code bist du dabei!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Scanbare Karte mit medizinischen Infos für Ersthelfer';

  @override
  String get safeQrIntro =>
      'Diesen Code kann jeder mit der Handykamera scannen – ohne App und ohne Konto. Trag ein, was Ersthelfer oder die Verkehrspolizei wissen sollten.';

  @override
  String get safeQrEmptyStateHint =>
      'Trag unten deine Blutgruppe ein, um deine Karte zu erstellen';

  @override
  String get safeQrMedicalInfoSection => 'Medizinische Infos';

  @override
  String get safeQrBloodGroupField => 'Blutgruppe';

  @override
  String get safeQrBloodGroupHint => 'z. B. 0+';

  @override
  String get safeQrAllergiesField => 'Allergien';

  @override
  String get safeQrConditionsField => 'Erkrankungen';

  @override
  String get safeQrMedicationsField => 'Aktuelle Medikamente';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (dein erster Notfallkontakt) steht automatisch mit drauf.';
  }

  @override
  String get safeQrNoContactNote =>
      'Füge oben einen Notfallkontakt hinzu, dann steht er automatisch mit auf der Karte.';

  @override
  String get safeQrSaveAction => 'Speichern';

  @override
  String get safeQrSavedMessage => 'SafeQR-Infos gespeichert.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Privat in deinem Konto gespeichert, also nach einer Neuinstallation oder auf einem neuen Handy wieder da. Nur du siehst die Infos, bis jemand den QR-Code scannt.';

  @override
  String get safeQrShareImageAction => 'QR-Bild speichern oder teilen';

  @override
  String get myQrTitle => 'Mein QR-Code';

  @override
  String get myQrIntro =>
      'Wer diesen Code scannt, folgt dir. Das klappt mit dem Scanner von ThrottleIQ oder jeder Handykamera.';

  @override
  String get myQrShareAction => 'Teilen';

  @override
  String get myQrSaveAction => 'Bild speichern';

  @override
  String myQrShareText(String link) {
    return 'Folge mir auf ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'QR-Code in deinen Fotos gespeichert.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ kann nicht in deinen Fotos speichern. Erlaube den Fotozugriff in den Einstellungen.';

  @override
  String get myQrImageFailed =>
      'Dein QR-Code-Bild konnte nicht erstellt werden.';

  @override
  String get scanQrAction => 'QR scannen';

  @override
  String get scanQrTitle => 'QR eines Fahrers scannen';

  @override
  String get scanQrHint =>
      'Halte die Kamera auf den ThrottleIQ-QR-Code eines anderen Fahrers, um ihm zu folgen.';

  @override
  String get scanQrTorch => 'Taschenlampe';

  @override
  String get scanQrCameraDenied =>
      'Der Kamerazugriff ist aus. Erlaube ihn in den Einstellungen, um QR-Codes zu scannen.';

  @override
  String get scanQrCameraError => 'Die Kamera konnte nicht gestartet werden.';

  @override
  String followLinkFollowed(String name) {
    return 'Du folgst jetzt $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Du folgst $name schon.';
  }

  @override
  String get followLinkSelf => 'Das ist dein eigener QR-Code.';

  @override
  String get followLinkInvalid => 'Das ist kein Fahrer-Code von ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Melde dich an, um diesem Fahrer zu folgen.';

  @override
  String get followLinkFailed =>
      'Du konntest diesem Fahrer nicht folgen. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get safeQrShareImageFailed =>
      'Das QR-Bild konnte nicht erstellt werden.';

  @override
  String get weatherUnavailableTooltip =>
      'Für diese Fahrt gibt es keine Wetterdaten';

  @override
  String get weatherUnavailableLabel => 'Kein Wetter verfügbar';

  @override
  String get overspeedSettingTitle => 'Limit für Tempowarnung';

  @override
  String get overspeedSettingSubtitle =>
      'Vibration und optische Warnung, wenn du schneller fährst';

  @override
  String get alertFlashSettingTitle => 'Karte bei Warnungen aufleuchten lassen';

  @override
  String get alertFlashSettingSubtitle =>
      'Färbt den Fahrbildschirm bei hartem Bremsen, zu hohem Tempo und Müdigkeit';

  @override
  String get iosAutoTrackingAdvisory =>
      'Damit Fahrten unter iOS lückenlos erkannt werden, lass ThrottleIQ im Hintergrund laufen und schließ die App nicht über den App-Umschalter.';

  @override
  String get recentDetectionsTitle => 'Verlauf der Auto-Erkennung';

  @override
  String get recentDetectionsSubtitle =>
      'Sieh dir an, welche Fahrten das Auto-Tracking zuletzt aufgezeichnet oder verworfen hat';

  @override
  String get recentDetectionsEmpty =>
      'Noch keine automatisch erkannten Fahrten.';

  @override
  String get rejectionTooShort => 'Die Strecke war zu kurz';

  @override
  String get rejectionTooSlow => 'Das Tempo war zu niedrig für eine Fahrt';

  @override
  String get rejectionTooFewFixes => 'Zu wenige GPS-Punkte erfasst';

  @override
  String get rejectionNoMovement => 'Keine Fahrzeugbewegung erkannt';

  @override
  String get rideAlertHardBraking => 'Sanfter bremsen';

  @override
  String get rideAlertRapidAccel => 'Sanfter am Gas';

  @override
  String get rideAlertOverspeed => 'Achte auf dein Tempo';

  @override
  String get rideAlertFatigue => 'Zeit für eine Pause';

  @override
  String get liveShareAgainAction => 'Link noch mal teilen';

  @override
  String get liveShareStopAction => 'Teilen jetzt beenden';

  @override
  String get liveShareStopDescription =>
      'Der Link funktioniert dann nicht mehr. Deine Fahrt wird weiter aufgezeichnet.';

  @override
  String get email => 'E-Mail';

  @override
  String get emailRequired => 'E-Mail fehlt';

  @override
  String get invalidEmail => 'Ungültige E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get showPassword => 'Passwort anzeigen';

  @override
  String get passwordTooShort => 'Passwort zu kurz';

  @override
  String get signIn => 'Anmelden';

  @override
  String get orDivider => 'oder';

  @override
  String get continueWithGoogle => 'Weiter mit Google';

  @override
  String get noAccountPrompt => 'Noch kein Konto? ';

  @override
  String get signUp => 'Registrieren';

  @override
  String get welcomeBack => 'Willkommen zurück';

  @override
  String get signInSubtitle =>
      'Melde dich an, um deine Fahrten weiter aufzuzeichnen';

  @override
  String get startRide => 'Fahrt starten';

  @override
  String get autoTracking => 'Auto-Tracking';

  @override
  String get maintenance => 'Wartung';

  @override
  String get thatUsernameTakenTry =>
      'Der Benutzername ist vergeben – probier einen anderen.';

  @override
  String errorWithDetail(Object e) {
    return 'Fehler: $e';
  }

  @override
  String get whatShouldWeCall => 'Wie sollen wir dich nennen?';

  @override
  String get addFirstBike => 'Füge dein erstes Bike hinzu';

  @override
  String get nameHandleSoCommunity =>
      'Dein Name und dein @Benutzername, damit die Community dich findet.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ erfasst Fahrten und Wartung für jedes Bike einzeln.';

  @override
  String get continueAction => 'Weiter →';

  @override
  String get addBikeTakeTour => 'Bike hinzufügen & Tour starten';

  @override
  String get backArrow => '← Zurück';

  @override
  String get skipNow => 'Erst mal überspringen';

  @override
  String get fullName => 'Vollständiger Name *';

  @override
  String get eGRahimHossain => 'z. B. Rahim Hossain';

  @override
  String get nameRequired => 'Name fehlt';

  @override
  String get username => 'Benutzername *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Buchstaben, Ziffern, Unterstrich · 3–20 Zeichen';

  @override
  String get n320CharactersLetters =>
      '3-20 Zeichen: Buchstaben, Ziffern, Unterstrich';

  @override
  String get brand => 'Marke *';

  @override
  String get model => 'Modell *';

  @override
  String get year => 'Baujahr';

  @override
  String get engineCc => 'Hubraum (ccm)';

  @override
  String get exitDemo => 'Demo beenden';

  @override
  String get yourInfo => 'Über dich';

  @override
  String get yourBike => 'Dein Bike';

  @override
  String get featureTour => 'App-Tour';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get back => 'Zurück';

  @override
  String get joinThrottleiq => 'Bei ThrottleIQ mitmachen';

  @override
  String get trackEveryRideRemember =>
      'Jede Fahrt aufzeichnen, keinen Kilometer vergessen';

  @override
  String get n6Characters => 'Mind. 6 Zeichen';

  @override
  String get min6Characters => 'Mindestens 6 Zeichen';

  @override
  String get confirmPassword => 'Passwort bestätigen';

  @override
  String get passwordsDoNotMatch => 'Die Passwörter stimmen nicht überein';

  @override
  String get signUpWithGoogle => 'Mit Google registrieren';

  @override
  String get alreadyHaveAccount => 'Schon ein Konto? ';

  @override
  String get rideSmarterTrackDeeper => 'Schlauer fahren. Mehr wissen.';

  @override
  String get skipTour => 'Tour überspringen';

  @override
  String get addBike => 'Bike hinzufügen';

  @override
  String get active => 'AKTIV';

  @override
  String get distance => 'STRECKE';

  @override
  String get directions => 'Wegbeschreibung';

  @override
  String get backTour => 'Zurück zur Tour';

  @override
  String get next => 'Weiter →';

  @override
  String get closeGuide => 'Anleitung schließen';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ-Live-Fahrt';

  @override
  String get liveSharingStopped => 'Live-Teilen beendet';

  @override
  String get discardThisRide => 'Diese Fahrt verwerfen?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance in $duration werden gelöscht. Diese Fahrt wird nicht in deinem Verlauf gespeichert und lässt sich nicht wiederherstellen.';
  }

  @override
  String get keepRecording => 'Weiter aufzeichnen';

  @override
  String get discard => 'Verwerfen';

  @override
  String get liveSharing => 'Live-Teilen ist an';

  @override
  String get turnShareLiveLocation => 'Einschalten & Live-Standort teilen';

  @override
  String get distanceLabel => 'Strecke';

  @override
  String get avgSpeed => 'Ø Tempo';

  @override
  String get confidence => 'Genauigkeit';

  @override
  String get resume => 'Fortsetzen';

  @override
  String get pause => 'Pause';

  @override
  String get endRide => 'Fahrt beenden';

  @override
  String get discardRide => 'Fahrt verwerfen';

  @override
  String get rideKeptFromLast => 'Fahrt vom letzten Mal noch da';

  @override
  String get resumeCarryDiscardIt =>
      'Setz sie fort oder verwirf sie und fang neu an.';

  @override
  String get crashDetected => 'UNFALL ERKANNT';

  @override
  String get okEmergencyContactsWill =>
      'Alles okay? Wenn du nicht antwortest, bevor der Timer abläuft, wird die Fahrt als möglicher Unfall gespeichert. ThrottleIQ kontaktiert niemanden für dich.';

  @override
  String get seconds => 'Sekunden';

  @override
  String get imOk => 'ALLES OKAY';

  @override
  String get brakeCaps => 'BREMSEN';

  @override
  String get accelCaps => 'GAS';

  @override
  String get turnOnLocation => 'Standort einschalten';

  @override
  String get openAppSettings => 'App-Einstellungen öffnen';

  @override
  String get reportProblem => 'Problem melden';

  @override
  String get noBikeYet => 'Noch kein Bike';

  @override
  String get addBikeRideThrottleiq =>
      'Füge dein Bike hinzu, dann kann ThrottleIQ loslegen.';

  @override
  String get addABike => 'Bike hinzufügen';

  @override
  String get backgroundLocation => 'Standort im Hintergrund';

  @override
  String get backgroundLocationRationale =>
      'Wenn „Fahrten automatisch erkennen“ an ist, erfasst ThrottleIQ deinen Standort, um deine Fahrten zu erkennen und aufzuzeichnen, auch wenn die App geschlossen ist oder nicht verwendet wird. Die App achtet zuerst auf Bewegung und schaltet GPS erst ein, wenn du in einem Fahrzeug unterwegs bist. Auf dem nächsten Bildschirm wirst du nach dem Standortzugriff „Immer zulassen“ gefragt. Du kannst das jederzeit in den Einstellungen ausschalten.';

  @override
  String get notNow => 'Nicht jetzt';

  @override
  String get continueLabel => 'Weiter';

  @override
  String get turnOnCaps => 'EINSCHALTEN';

  @override
  String get settingsCaps => 'EINSTELLUNGEN';

  @override
  String get close => 'Schließen';

  @override
  String get fetchingRoute => 'Route wird geladen…';

  @override
  String get routeNotAvailable => 'Route nicht verfügbar';

  @override
  String get zoomIn => 'Vergrößern';

  @override
  String get zoomOut => 'Verkleinern';

  @override
  String get recenterRoute => 'Route zentrieren';

  @override
  String get fullscreenMap => 'Karte im Vollbild';

  @override
  String get rideRecorded => 'Fahrt aufgezeichnet';

  @override
  String get unknownDate => 'Unbekanntes Datum';

  @override
  String get savedCaps => 'GESPEICHERT';

  @override
  String get discardedCaps => 'VERWORFEN';

  @override
  String get briefTripNotClassified => 'Kurzer Weg, nicht als Fahrt gewertet';

  @override
  String get activeHours => 'Aktive Zeiten';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Achtet nur zwischen $startMinutes und $endMinutes auf Fahrten.';
  }

  @override
  String get watchingRidesAllDay => 'Achtet den ganzen Tag auf Fahrten.';

  @override
  String get fromLabel => 'Von';

  @override
  String get untilLabel => 'Bis';

  @override
  String get startTimeMustBe => 'Die Startzeit muss vor der Endzeit liegen.';

  @override
  String get endRideQuestion => 'Fahrt beenden?';

  @override
  String get rideWillBeSaved => 'Deine Fahrt wird gespeichert.';

  @override
  String get shareRideAfterSaving => 'Fahrt nach dem Speichern teilen';

  @override
  String get keepRiding => 'Weiterfahren';

  @override
  String endRideCutIdle(String time) {
    return 'Um $time beenden, als das Bike stehen blieb';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Lässt die letzten $minutes min ohne Bike weg.';
  }

  @override
  String get endRidePressHold => 'Fahrt beenden. Gedrückt halten.';

  @override
  String get keepHolding => 'Weiter halten…';

  @override
  String get holdEndRide => 'Zum Beenden halten';

  @override
  String get startRidePressHold => 'Fahrt starten. Gedrückt halten.';

  @override
  String get goCaps => 'LOS';

  @override
  String get holdCaps => 'HALTEN';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ zeichnet deine Fahrt im Hintergrund auf';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ hat eine Fahrt erkannt und zeichnet sie auf';

  @override
  String get rideRecordingActive => 'Aufzeichnung läuft';

  @override
  String get rideDetected => 'Fahrt erkannt';

  @override
  String get recordingLocationOff =>
      'Der Standort ist ausgeschaltet. Schalte die Ortungsdienste ein, um eine Fahrt zu starten.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ braucht die Standortberechtigung, um deine Fahrt aufzuzeichnen. Erteile sie in den Einstellungen.';

  @override
  String get addBikeBeforeRecording =>
      'Füge erst ein Bike hinzu, bevor du eine Fahrt aufzeichnest.';

  @override
  String get recordingStartFailed =>
      'Die Fahrt konnte nicht gestartet werden. Bitte versuch es noch mal.';

  @override
  String get aRider => 'Ein Fahrer';

  @override
  String get followUnnamedRider => 'diesem Fahrer';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Live-Positionen nicht verfügbar: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Die Standortberechtigung ist aus – die Gruppe sieht dich nicht. Du siehst die anderen trotzdem.';

  @override
  String locationUnavailable(Object e) {
    return 'Standort nicht verfügbar: $e';
  }

  @override
  String get leaveGroupRide => 'Gruppenfahrt verlassen?';

  @override
  String get othersStopSeeingPosition =>
      'Die anderen sehen deine Position dann nicht mehr. Deine eigene Aufzeichnung läuft weiter – beende sie auf dem Fahrbildschirm.';

  @override
  String get stay => 'Bleiben';

  @override
  String get leave => 'Verlassen';

  @override
  String couldntLeave(Object e) {
    return 'Verlassen fehlgeschlagen: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Der Mikrofonzugriff ist aus – du hörst die Gruppe trotzdem.';

  @override
  String couldntStartRecording(Object e) {
    return 'Aufnahme konnte nicht gestartet werden: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Sprachnachricht konnte nicht gesendet werden: $e';
  }

  @override
  String get groupRide => 'Gruppenfahrt';

  @override
  String get thisGroupRideNo => 'Diese Gruppenfahrt gibt es nicht mehr.';

  @override
  String get recordingReleaseSend => 'Aufnahme – zum Senden loslassen';

  @override
  String playing(Object note) {
    return '$note wird abgespielt…';
  }

  @override
  String get holdTalk => 'Zum Sprechen halten';

  @override
  String get unmuteVoiceNotes => 'Sprachnachrichten einschalten';

  @override
  String get muteVoiceNotes => 'Sprachnachrichten stummschalten';

  @override
  String get nobodyThisRideYet => 'Bei dieser Fahrt ist noch niemand dabei.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Unterwegs – $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Eingeladen – $pendingCount ausstehend';
  }

  @override
  String get hasntJoinedYet => 'Noch nicht dabei';

  @override
  String get groupRideNoPosition => 'noch keine Position';

  @override
  String get groupRidePositionAgeUnknown => 'Alter der Position unbekannt';

  @override
  String groupRideLastSeen(String ago) {
    return 'zuletzt $ago';
  }

  @override
  String get groupRideShowEveryone => 'Alle auf der Karte zeigen';

  @override
  String you(Object userName) {
    return '$userName (du)';
  }

  @override
  String get waitingFirstPosition => 'Warte auf die erste Position…';

  @override
  String get deleteSharedRide => 'Geteilte Fahrt löschen?';

  @override
  String get thisRemovesItFrom =>
      'Sie verschwindet damit für alle aus dem Feed. Dein eigener Fahrtenverlauf bleibt unverändert.';

  @override
  String get sharedRideDeleteFailed =>
      'Die geteilte Fahrt konnte nicht gelöscht werden. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get sharedPostNotRemoved =>
      'Fahrt gelöscht, aber der geteilte Beitrag ließ sich nicht entfernen. Lösch ihn unter „Meine geteilten Fahrten“, wenn du wieder online bist.';

  @override
  String get delete => 'Löschen';

  @override
  String get mySharedRides => 'Meine geteilten Fahrten';

  @override
  String get haventSharedAnyRides => 'Du hast noch keine Fahrten geteilt';

  @override
  String get pinToProfile => 'Im Profil anpinnen';

  @override
  String get unpinFromProfile => 'Vom Profil lösen';

  @override
  String get pinnedRidesHeading => 'Angepinnt';

  @override
  String get longestRideStat => 'längste Fahrt';

  @override
  String get dayStreakStat => 'Tage in Serie';

  @override
  String pinLimitReached(int count) {
    return 'Du kannst bis zu $count Fahrten anpinnen';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Angepinnte Fahrten konnten nicht aktualisiert werden: $error';
  }

  @override
  String get sharedRidesHeading => 'Geteilte Fahrten';

  @override
  String get noSharedRidesYet => 'Noch keine geteilten Fahrten';

  @override
  String get notifications => 'Mitteilungen';

  @override
  String get noNotificationsYet => 'Noch keine Mitteilungen';

  @override
  String couldntJoinRide(Object e) {
    return 'Beitritt zur Fahrt fehlgeschlagen: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · zum Beitreten tippen';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · zum Ansehen tippen';
  }

  @override
  String get anyoneThrottleiq => 'Alle auf ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Auch Leute, die dir später folgen. Folgen geht ohne deine Zustimmung.';

  @override
  String get routeEndsHiddenNote =>
      'Die Karte blendet den Bereich um Start und Ende deiner Fahrt aus. Dieser Bereich ist aber nur ungefähr und keine exakte Grenze.';

  @override
  String get ridersFollowEachOther =>
      'Fahrer, die dir folgen und denen du folgst';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Du kannst bis zu $maxRidePhotos Fotos hinzufügen. Entferne eins, um ein anderes hinzuzufügen.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Nur $maxRidePhotos Fotos pro Fahrt – die ersten $remaining wurden behalten.';
  }

  @override
  String get rideShared => 'Fahrt geteilt';

  @override
  String get savedWellPostIt =>
      'Gespeichert – wir posten sie, sobald du wieder online bist';

  @override
  String failedShareRide(Object e) {
    return 'Fahrt konnte nicht geteilt werden: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Bis zu $maxRidePhotos Fotos von Fahrt oder Bike hinzufügen';
  }

  @override
  String get shareRide => 'Fahrt teilen';

  @override
  String get saySomethingAboutThis => 'Erzähl was zu dieser Fahrt';

  @override
  String get sharePreviewLabel => 'So sieht\'s aus';

  @override
  String get photosOptional => 'Fotos (optional)';

  @override
  String get whoCanSeeThis => 'Wer das sehen kann';

  @override
  String get saveAsRoute => 'Als Route speichern';

  @override
  String get routeSavedMyRoutes => 'Route unter „Meine Routen“ gespeichert!';

  @override
  String failedPostComment(Object e) {
    return 'Kommentar konnte nicht gepostet werden: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Abstimmen fehlgeschlagen: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Route konnte nicht gespeichert werden: $e';
  }

  @override
  String get rideDetails => 'Fahrtdetails';

  @override
  String get rideNotFoundRemoved => 'Fahrt nicht gefunden oder entfernt';

  @override
  String get reportRide => 'Fahrt melden';

  @override
  String get noGpsTrackAvailable => 'Für diese Fahrt gibt es keinen GPS-Track';

  @override
  String get speedPerformanceDetails => 'Details zu Tempo & Leistung';

  @override
  String get maxSpeed => 'Höchsttempo';

  @override
  String get duration => 'Dauer';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount Trackpunkte',
      one: '1 Trackpunkt',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Start: ';

  @override
  String get finishColon => 'Ziel: ';

  @override
  String get ridePhotos => 'Fotos der Fahrt';

  @override
  String get upvote => 'Hochvoten';

  @override
  String get downvote => 'Runtervoten';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments Kommentare',
      one: '1 Kommentar',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Noch keine Kommentare. Schreib den ersten!';

  @override
  String get addComment => 'Kommentar schreiben...';

  @override
  String get send => 'Senden';

  @override
  String get searchRidersForums => 'Fahrer und Foren suchen';

  @override
  String get messages => 'Nachrichten';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Foren';

  @override
  String get peopleTabLabel => 'Leute';

  @override
  String get ridingNowSectionTitle => 'GERADE UNTERWEGS';

  @override
  String get searchRidersHint => 'Fahrer nach Name oder @Benutzername suchen';

  @override
  String get notFollowingAnyoneYet =>
      'Du folgst noch niemandem. Such oben nach Fahrern.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Nichts gefunden für „$query“.\nVersuch es mit Name, @Benutzername, E-Mail oder Forumsname.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Fahrersuche fehlgeschlagen: $error';
  }

  @override
  String get noRidersMatchThat => 'Keine passenden Fahrer.';

  @override
  String couldntSearchForums(Object error) {
    return 'Forensuche fehlgeschlagen: $error';
  }

  @override
  String get noForumsMatchThat => 'Keine passenden Foren.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount Follower',
      one: '1 Follower',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount Beiträge',
      one: '1 Beitrag',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Noch nichts von deinen Fahrern';

  @override
  String get noRidesYet => 'Noch keine Fahrten';

  @override
  String get searchRidersAboveFollow =>
      'Such oben nach Fahrern und folge ihnen, dann füllt sich der Feed.';

  @override
  String get shareRideFromIts =>
      'Teile eine Fahrt aus ihrer Übersicht, um loszulegen.';

  @override
  String get tryAgain => 'Noch mal versuchen';

  @override
  String get youreAllCaughtUp => 'Du bist auf dem neuesten Stand';

  @override
  String get details => 'Details';

  @override
  String get noCommentsYet => 'Noch keine Kommentare';

  @override
  String get following => 'Gefolgt';

  @override
  String get follow => 'Folgen';

  @override
  String get rideWithFriends => 'Mit Freunden fahren';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends ausgewählt';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Wähle $minGroupRideFriends–$maxGroupRideFriends Fahrer. Deine Aufzeichnung startet sofort, die anderen treten über ihre Mitteilungen bei.';
  }

  @override
  String get usernameEmail => 'Name, @Benutzername oder E-Mail';

  @override
  String get startGroupRide => 'Gruppenfahrt starten';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Gruppenfahrt mit $selectedCount starten';
  }

  @override
  String get searchByUsernameEmail =>
      'Nach Name, @Benutzername oder E-Mail suchen';

  @override
  String get noRidersFound => 'Keine Fahrer gefunden';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Gruppenfahrt von $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Gruppenfahrt konnte nicht gestartet werden: $e';
  }

  @override
  String get signCreateForum => 'Melde dich an, um ein Forum zu erstellen.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Forum konnte nicht erstellt werden: $e';
  }

  @override
  String get createForum => 'Forum erstellen';

  @override
  String get eGSundayBreakfast => 'z. B. Frühstückstouren am Sonntag';

  @override
  String get descriptionOptional => 'Beschreibung (optional)';

  @override
  String get whatsThisForumAbout => 'Worum geht\'s in diesem Forum?';

  @override
  String get youllBeAbleModerate =>
      'Du kannst hier Beiträge moderieren und andere Fahrer als Moderatoren hinzufügen.';

  @override
  String get create => 'Erstellen';

  @override
  String failedPostReply(Object e) {
    return 'Antwort konnte nicht gepostet werden: $e';
  }

  @override
  String get post => 'Posten';

  @override
  String get postNotFound => 'Beitrag nicht gefunden';

  @override
  String get noRepliesYetBe => 'Noch keine Antworten – hilf als Erster weiter.';

  @override
  String get writeReply => 'Antwort schreiben...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Entfolgen';

  @override
  String get manageMaintainers => 'Moderatoren verwalten';

  @override
  String get newPost => 'Neuer Beitrag';

  @override
  String get noPostsYet => 'Noch keine Beiträge';

  @override
  String get beFirstAskQuestion => 'Stell die erste Frage oder teile etwas.';

  @override
  String get title => 'Titel';

  @override
  String get titleRequired => 'Titel fehlt';

  @override
  String get whatsGoing => 'Was gibt\'s Neues?';

  @override
  String get saySomethingBeforePosting => 'Schreib etwas, bevor du postest';

  @override
  String get couldntRecordVoteCheck =>
      'Deine Stimme wurde nicht gespeichert – prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get deletePostQuestion => 'Beitrag löschen?';

  @override
  String get thisRemovesPostIts =>
      'Das entfernt den Beitrag samt Antworten aus dem Forum. Das lässt sich nicht rückgängig machen.';

  @override
  String couldNotDelete(Object e) {
    return 'Löschen fehlgeschlagen: $e';
  }

  @override
  String get deletePost => 'Beitrag löschen';

  @override
  String get reportPost => 'Beitrag melden';

  @override
  String fromUser(Object displayName) {
    return 'von $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Moderatoren konnten nicht aktualisiert werden: $e';
  }

  @override
  String get maintainers => 'Moderatoren';

  @override
  String get maintainersCanDeletePosts =>
      'Moderatoren können in diesem Forum Beiträge und Antworten löschen.';

  @override
  String get noMaintainersYet => 'Noch keine Moderatoren.';

  @override
  String get remove => 'Entfernen';

  @override
  String get addByRiderUid => 'Per Fahrer-UID hinzufügen';

  @override
  String couldNotOpenForum(Object e) {
    return 'Forum konnte nicht geöffnet werden: $e';
  }

  @override
  String get yourBikes => 'Deine Bikes';

  @override
  String get addBikeGarageSee =>
      'Füge deiner Garage ein Bike hinzu, dann siehst du hier sein Forum.';

  @override
  String get riderForums => 'Foren von Fahrern';

  @override
  String get noRiderMadeForums =>
      'Noch keine Foren von Fahrern. Erstell das erste.';

  @override
  String get findForum => 'Forum finden';

  @override
  String get searchBrandEG => 'Marke suchen, z. B. Yamaha';

  @override
  String get searchForums => 'Foren durchsuchen';

  @override
  String get brands => 'Marken';

  @override
  String get topics => 'Themen';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount Beiträge',
      one: '1 Beitrag',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount Follower',
      one: '1 Follower',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Mitteilungseinstellungen';

  @override
  String get newMessage => 'Neue Nachricht';

  @override
  String get newMessageTitle => 'Neue Nachricht';

  @override
  String get noMessagesYet => 'Noch keine Nachrichten';

  @override
  String get startConversation => 'Unterhaltung starten';

  @override
  String get loading => 'Wird geladen...';

  @override
  String get sayHi => 'Sag Hallo!';

  @override
  String get searchRiderByUsername =>
      'Fahrer per Name, @Benutzername oder E-Mail suchen...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Keine Fahrer gefunden für „$text“';
  }

  @override
  String get retry => 'Erneut versuchen';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider => 'Du kannst diesem Fahrer nicht schreiben';

  @override
  String get deletedRider => 'Gelöschter Fahrer';

  @override
  String get chatPeerDeleted => 'Dieser Fahrer hat sein Konto gelöscht';

  @override
  String get messageDeleted => 'Nachricht gelöscht';

  @override
  String get messageHint => 'Nachricht...';

  @override
  String get spamMisleading => 'Spam oder irreführend';

  @override
  String get harassmentBullying => 'Belästigung oder Mobbing';

  @override
  String get hateSpeech => 'Hassrede';

  @override
  String get inappropriateContent => 'Unangemessener Inhalt';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Meldung gesendet. Wir prüfen sie in Kürze.';

  @override
  String failedSubmitReport(Object e) {
    return 'Meldung konnte nicht gesendet werden: $e';
  }

  @override
  String get report => 'Melden';

  @override
  String get whyReportingThis => 'Warum meldest du das?';

  @override
  String get reportReviewPromise =>
      'Jede Meldung wird innerhalb von 24 Stunden von einem Menschen gelesen. Der gemeldete Fahrer erfährt deinen Namen nicht.';

  @override
  String get communityRules => 'Community-Regeln';

  @override
  String get additionalDetailsOptional => 'Weitere Details (optional)';

  @override
  String get submitReport => 'Meldung senden';

  @override
  String get audiencePublic => 'Öffentlich';

  @override
  String get audienceFollowers => 'Follower';

  @override
  String get audienceMutual => 'Gegenseitig';

  @override
  String get selfHarm => 'Selbstverletzung';

  @override
  String get otherReason => 'Sonstiges';

  @override
  String followMyRideLive(String url) {
    return 'Verfolge meine Fahrt live: $url';
  }

  @override
  String get logServiceTitle => 'Service eintragen';

  @override
  String get serviceType => 'Art des Service';

  @override
  String get whatDidService => 'Was hast du gemacht? *';

  @override
  String get eGRadiatorFlush => 'z. B. Kühler gespült';

  @override
  String get nameService => 'Benenne den Service';

  @override
  String get odometerKm => 'Km-Stand (km) *';

  @override
  String get requiredField => 'Pflichtfeld';

  @override
  String get invalidNumber => 'Ungültige Zahl';

  @override
  String get odometerSyncFailed =>
      'Der Kilometerstand konnte nicht abgeglichen werden. Bitte versuch es noch mal.';

  @override
  String get visitSaveFailed =>
      'Der Servicetermin konnte nicht gespeichert werden. Bitte versuch es noch mal.';

  @override
  String get costOptional => 'Kosten (optional)';

  @override
  String get notesOptional => 'Notizen (optional)';

  @override
  String configuredSpec(Object specNote) {
    return 'Hinterlegte Angabe: $specNote';
  }

  @override
  String get eGOctane95 =>
      'z. B. Oktan 95, 12 L getankt, Tankstelle um die Ecke...';

  @override
  String get eGUsedMotul => 'z. B. Motul 10W40 verwendet...';

  @override
  String insertSpec(Object specNote) {
    return 'Angabe einfügen: $specNote';
  }

  @override
  String get saveServiceLog => 'Service speichern';

  @override
  String get yourMotorcycle => 'Dein Motorrad';

  @override
  String get setupMaintenance => 'Wartung einrichten';

  @override
  String get editTrackedChecks => 'Wartungspunkte bearbeiten';

  @override
  String get skip => 'Überspringen';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Was willst du bei $bikeName im Blick behalten?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Wähle die Teile, die ThrottleIQ überwachen soll. Wir berechnen den Verschleiß anhand deines Kilometerstands und melden uns, bevor ein Service fällig ist.';

  @override
  String get recommended => 'Empfohlen';

  @override
  String get selectAll => 'Alle auswählen';

  @override
  String get clear => 'Abwählen';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount Punkte überwachen';
  }

  @override
  String get savePreferences => 'Auswahl speichern';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory von $categoryItemsCount aktiv';
  }

  @override
  String get noActiveBike => 'Kein aktives Bike';

  @override
  String get addMotorcycleGarageTrack =>
      'Füge deiner Garage ein Motorrad hinzu, um die Wartung im Blick zu behalten.';

  @override
  String get syncOdo => 'Km-Stand';

  @override
  String get customize => 'Anpassen';

  @override
  String get log => 'Eintragen';

  @override
  String get resetServiceLog => 'Service zurücksetzen';

  @override
  String get trackedChecks => 'Wartungspunkte';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount überwacht';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Alle ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Achtung ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Noch keine Wartungspunkte aktiv. Tippe oben auf „Anpassen“, um welche auszuwählen.';

  @override
  String get noChecksMatchingThis =>
      'Kein Wartungspunkt passt zu diesem Filter.';

  @override
  String get serviceHistory => 'Servicehistorie';

  @override
  String total(Object totalCost) {
    return 'Gesamt: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Noch kein Service eingetragen.';

  @override
  String get whenServiceBikeLog =>
      'Trag hier ein, was du am Bike gemacht hast, dann starten die Intervalle neu.';

  @override
  String get switchBike => 'Bike wechseln';

  @override
  String get switchAction => 'Wechseln';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Sofortige Wartung empfohlen';

  @override
  String get upcomingScheduledMaintenance => 'Anstehende Wartung';

  @override
  String get allSystemsNominal => 'Alles im grünen Bereich';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Alle $total überwachten Teile in gutem Zustand';
  }

  @override
  String get dueSoonTitle => 'Bald fällig';

  @override
  String get whatWouldLikeMaintain => 'Was willst du warten?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Nicht jeder will alles im Blick haben. Wähle, was dir bei $displayName wichtig ist, oder tippe, um Intervalle zu ändern und Angaben zu ergänzen (Ölmarke, Reifendatum und -größe):';
  }

  @override
  String get essentials4 => 'Das Wichtigste (4)';

  @override
  String get all8Items => 'Alle 8 Punkte';

  @override
  String get savingPreferences => 'Auswahl wird gespeichert...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Starten ($enabledCount Punkte)';
  }

  @override
  String get seeAll20Checks => 'Alle 20+ Punkte & erweiterte Einrichtung';

  @override
  String get dueSoon => 'Bald fällig';

  @override
  String intervalEvery(Object imperial) {
    return 'Alle $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Zuletzt gemacht: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Noch kein Service eingetragen';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get deleteLog => 'Eintrag löschen';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Willst du diesen Eintrag ($displayLabel) wirklich löschen?';
  }

  @override
  String get trackDashboard => 'In der Übersicht anzeigen';

  @override
  String get calculateWearMonitorInterval =>
      'Verschleiß berechnen und Intervall überwachen';

  @override
  String get serviceInterval => 'Serviceintervall';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervall ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Gib eine positive Zahl ein';

  @override
  String get specificationsExtraInfo => 'Angaben & Zusatzinfos';

  @override
  String get optionalText => 'Optionaler Text';

  @override
  String get specsOilGradeTyre => 'Angaben (Ölsorte, Reifengröße & -datum...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Steht zum schnellen Nachsehen auf deiner Wartungskarte.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Kilometerstand auf $newKm $unit abgeglichen!';
  }

  @override
  String get syncOdometer => 'Km-Stand abgleichen';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQ mit $displayName abgleichen';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Ohne Handy oder Aufzeichnung gefahren? Fotografiere das Cockpit deines Bikes oder gib unten den aktuellen Stand ein.';

  @override
  String get scanningInstrumentCluster => 'Cockpit wird gescannt...';

  @override
  String get takePhoto => 'Foto aufnehmen';

  @override
  String get fromPhotos => 'Aus Fotos';

  @override
  String get currentAppOdometer => 'Aktueller Km-Stand in der App:';

  @override
  String get physicalInstrumentClusterReading => 'Km-Stand am Tacho *';

  @override
  String get enterValidPositiveNumber => 'Gib eine gültige positive Zahl ein';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit dazu (Fahrten ohne App mitgezählt)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit weniger (Ausgangswert wird angepasst)';
  }

  @override
  String get confirmSyncOdometer => 'Bestätigen & abgleichen';

  @override
  String get resetSelectedItems => 'Ausgewählte Punkte zurücksetzen?';

  @override
  String thisLogsAsServiced(Object label) {
    return '„$label“ wird mit heutigem Datum und aktuellem Kilometerstand als erledigt eingetragen, die Fälligkeit startet neu. Die bisherige Historie bleibt.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount Punkte werden mit heutigem Datum und aktuellem Kilometerstand als erledigt eingetragen, die Fälligkeiten starten neu. Die bisherige Historie bleibt.';
  }

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get n1ItemResetServiced => '1 Punkt auf heute erledigt gesetzt.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count Punkte auf heute erledigt gesetzt.';
  }

  @override
  String get resetServiceLogTitle => 'Service zurücksetzen';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Hake ab, was du an $displayName gerade gemacht hast';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Ausgewählte Punkte werden mit heutigem Datum und aktuellem Kilometerstand als erledigt eingetragen, die Fälligkeit startet neu. Es wird nichts gelöscht.';

  @override
  String get noTrackedChecksYet =>
      'Noch keine Wartungspunkte aktiv. Richte zuerst unter „Anpassen“ welche ein.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount von $remindersCount ausgewählt';
  }

  @override
  String get selectItemsReset => 'Punkte zum Zurücksetzen wählen';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Zuletzt vor $kmSinceService $unit gemacht';
  }

  @override
  String get cropBikePhoto => 'Bike-Foto zuschneiden';

  @override
  String get bikeAdded => 'Bike hinzugefügt.';

  @override
  String get setServiceIntervals => 'Intervalle festlegen';

  @override
  String get editBike => 'Bike bearbeiten';

  @override
  String get addPhoto => 'Foto hinzufügen';

  @override
  String get crop => 'Zuschneiden';

  @override
  String get replace => 'Ersetzen';

  @override
  String odometerReadingKm(String unit) {
    return 'Kilometerstand ($unit)';
  }

  @override
  String get bikeColor => 'Farbe des Bikes';

  @override
  String get saveChanges => 'Änderungen speichern';

  @override
  String get bikeNotFound => 'Bike nicht gefunden';

  @override
  String archived(Object displayName) {
    return '$displayName (archiviert)';
  }

  @override
  String get discussThisBike => 'Über dieses Bike reden';

  @override
  String get unarchiveBike => 'Bike wiederherstellen';

  @override
  String get archiveDeleteBike => 'Bike archivieren oder löschen';

  @override
  String get totalDistance => 'Gesamtstrecke';

  @override
  String get totalRides => 'Fahrten gesamt';

  @override
  String get odometer => 'Km-Stand';

  @override
  String get engine => 'Motor';

  @override
  String get rideHistory => 'Fahrtenverlauf';

  @override
  String get importGpxAction => 'GPX importieren';

  @override
  String gpxImportedMessage(String distance) {
    return 'Fahrt importiert: $distance. Sie zählt jetzt zur Strecke dieses Bikes.';
  }

  @override
  String get gpxImportTooLarge =>
      'Diese Datei ist zu groß für den Import (höchstens 10 MB oder 100.000 Punkte).';

  @override
  String get gpxImportNotGpx => 'Das ist keine GPX-Datei.';

  @override
  String get gpxImportNoTrack =>
      'Diese GPX-Datei enthält keinen Track mit Zeitangaben, der sich importieren lässt.';

  @override
  String get gpxImportOverlapsRide =>
      'Für diesen Zeitraum hast du schon eine Fahrt, deshalb wurde diese nicht importiert.';

  @override
  String get noRidesYetThis => 'Noch keine Fahrten mit diesem Bike';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName entfernen?';
  }

  @override
  String get archivingHidesThisBike =>
      'Ein archiviertes Bike taucht nicht mehr in deiner Garage und der Bike-Auswahl auf. Nach 90 Tagen werden das Bike und alle seine Fahrten und Einträge endgültig gelöscht. Bis dahin kannst du es wiederherstellen.';

  @override
  String get deleteBikeAllIts => 'Bike samt allen Fahrten löschen';

  @override
  String get archiveBikeKeepRides => 'Bike archivieren (Fahrten behalten)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Bike konnte nicht archiviert werden: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Bike konnte nicht gelöscht werden: $e';
  }

  @override
  String get bikeBackGarage => 'Das Bike steht wieder in deiner Garage';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Bike konnte nicht wiederhergestellt werden: $e';
  }

  @override
  String get deleteBikeQuestion => 'Bike samt allen Fahrten löschen?';

  @override
  String get usingDefaultServiceIntervals => 'Standard-Serviceintervalle aktiv';

  @override
  String get serviceMaintenance => 'Service & Wartung';

  @override
  String nextSummary(Object summary) {
    return 'Als Nächstes: $summary';
  }

  @override
  String get intervals => 'Intervalle';

  @override
  String get viewAll => 'Alle ansehen';

  @override
  String get yourBikesTitle => 'Deine Bikes';

  @override
  String get viewProfile => 'Profil ansehen';

  @override
  String get myPlaces => 'Meine Orte';

  @override
  String get noBikesYet => 'Noch keine Bikes';

  @override
  String get addFirstBikeGet => 'Füge dein erstes Bike hinzu, um loszulegen';

  @override
  String get setActive => 'Aktivieren';

  @override
  String get totalLower => 'gesamt';

  @override
  String get ridesLower => 'Fahrten';

  @override
  String get lastRide => 'letzte Fahrt';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Archivierte Bikes ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount Fahrten · $totalDistanceM';
  }

  @override
  String get unarchive => 'Wiederherstellen';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Eingemottete Bikes ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Erinnerungen pausiert';

  @override
  String get hibernatedRemindersPausedLong =>
      'Eingemottet: Service-Erinnerungen sind pausiert. Entmotte das Bike, um zu sehen, was fällig ist. Zeitbasierte Punkte laufen dort weiter, wo sie pausiert wurden.';

  @override
  String get wakeBike => 'Entmotten';

  @override
  String get hibernateBike => 'Einmotten';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (eingemottet)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName einmotten?';
  }

  @override
  String get hibernateBikeBody =>
      'Für ein Bike, das länger steht, zum Beispiel während eines Umbaus. Es wird nichts gelöscht: Fahrten, Storys, Einträge und Fotos bleiben. Es verschwindet aus der Garagenliste und der Bike-Auswahl, und alle Service-Erinnerungen pausieren. Entmotten kannst du es jederzeit unter „Eingemottete Bikes“ ganz unten in der Garage. Zeitbasierte Punkte laufen dort weiter, wo sie pausiert wurden.';

  @override
  String get bikeHibernatedSnack => 'Bike eingemottet. Erinnerungen pausiert.';

  @override
  String get myFollowers => 'Meine Follower';

  @override
  String get onlyMe => 'Nur ich';

  @override
  String get blockedUsers => 'Blockierte Nutzer';

  @override
  String get noBlockedUsers => 'Keine blockierten Nutzer';

  @override
  String get errorLoadingUser => 'Fehler beim Laden des Nutzers';

  @override
  String get unknownUser => 'Unbekannter Nutzer';

  @override
  String get unblock => 'Entblocken';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Profil konnte nicht gespeichert werden: $e';
  }

  @override
  String get editProfile => 'Profil bearbeiten';

  @override
  String get displayName => 'Anzeigename';

  @override
  String get nickname => 'Spitzname';

  @override
  String get shownCardsFeed => 'Sichtbar auf Karten & im Feed';

  @override
  String get usernameField => 'Benutzername';

  @override
  String get n320LettersNumbers => '3-20 Buchstaben, Ziffern oder Unterstriche';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Wer mein Profil sehen kann';

  @override
  String get everyone => 'Alle';

  @override
  String get mutuals => 'Gegenseitig';

  @override
  String get whoCanSeeBikes => 'Wer meine Bikes sehen kann';

  @override
  String get garageProfileSeparateFrom =>
      'Die Garage in deinem Profil. Unabhängig davon, wer das Profil selbst sehen kann.';

  @override
  String get tellRidersAboutYourself => 'Erzähl den Fahrern was über dich';

  @override
  String get goodBioGetsMore => 'Eine gute Bio bringt dir mehr Follower.';

  @override
  String get eGFzS =>
      'z. B. „FZ-S-Fahrer aus München. Wochenendtourer. Kaffee & Kurven.“';

  @override
  String get saveBio => 'Bio speichern';

  @override
  String get privacySafety => 'Datenschutz & Sicherheit';

  @override
  String get manageAccountsHaveBlocked => 'Von dir blockierte Konten verwalten';

  @override
  String get seeDemoFeatureTour => 'Demo & App-Tour ansehen';

  @override
  String get replayInteractiveFeatureGuides =>
      'Interaktive Anleitungen und Sicherheitsrundgang noch mal ansehen';

  @override
  String get sendBugReport => 'Fehler melden';

  @override
  String get somethingBrokenLetTeam => 'Etwas kaputt? Sag dem Team Bescheid';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountQuestion => 'Konto löschen?';

  @override
  String get thisActionIrreversibleAll =>
      'Das lässt sich nicht rückgängig machen. Dein Login und alles, was auf diesem Handy gespeichert ist, werden jetzt gelöscht. Deine Cloud-Daten (Profil, Fahrten und GPS-Tracks, Bikes, Notfallkontakte, Beiträge und Nachrichten) werden innerhalb von 30 Tagen nach deiner Anfrage von Hand gelöscht. Schreib dafür von der Adresse, mit der du dich registriert hast, an hello@blankframe.tech.';

  @override
  String get deletePermanently => 'Endgültig löschen';

  @override
  String get deletingAccount => 'Konto wird gelöscht...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Fehler beim Löschen des Kontos: $e';
  }

  @override
  String get syncIssues => 'Sync-Probleme';

  @override
  String get n1UpdateCouldntBe => '1 Update konnte nicht gesendet werden';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count Updates konnten nicht gesendet werden';
  }

  @override
  String get rideShare => 'Geteilte Fahrt';

  @override
  String get endingLiveShare => 'Live-Teilen beenden';

  @override
  String get maintenanceLog => 'Wartungseintrag';

  @override
  String get cloudUpdate => 'Cloud-Update';

  @override
  String get everythingSynced => 'Alles synchronisiert';

  @override
  String get synced => 'Synchronisiert';

  @override
  String get couldntSyncYetWell =>
      'Sync noch nicht möglich. Wir versuchen es im Hintergrund weiter.';

  @override
  String get discardThisUpdate => 'Dieses Update verwerfen?';

  @override
  String get itWontBeSent =>
      'Es wird nicht gesendet. Das lässt sich nicht rückgängig machen.';

  @override
  String get signViewProfile => 'Melde dich an, um dein Profil zu sehen';

  @override
  String get userBlocked => 'Nutzer blockiert';

  @override
  String get reportUser => 'Nutzer melden';

  @override
  String get blockUser => 'Nutzer blockieren';

  @override
  String couldntBlockRider(String error) {
    return 'Dieser Fahrer konnte nicht blockiert werden: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Passwort-Link (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Jede Fahrt wird unter /r/@username geteilt, und der Link behält die Stelle, an der deine letzte Fahrt endete (praktisch, falls dir das Handy runterfällt). Nur wer dein Passwort hat, kann ihn öffnen. Standardmäßig aus. Der Teilen-Button während einer Fahrt erstellt weiterhin einen Link nur für diese Fahrt.';

  @override
  String get publicLiveLinkPasswordTitle => 'Link-Passwort';

  @override
  String get publicLiveLinkPasswordBody =>
      'Wer deinen Link öffnet, muss dieses Passwort eingeben. Nimm mindestens 12 Zeichen und gib es nur Leuten, denen du vertraust. Mit einem neuen Passwort gilt das alte nicht mehr. Live zu sehen bist du ab deiner nächsten Fahrt.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Nimm mindestens 12 Zeichen.';

  @override
  String get publicLiveLinkChangePassword => 'Passwort ändern';

  @override
  String get publicLiveLinkSave => 'Speichern';

  @override
  String get audienceAnyFollower => 'Alle, die dir folgen';

  @override
  String get tapEditFinishSetting =>
      'Tippe auf „Bearbeiten“, um dein Profil fertig einzurichten';

  @override
  String get riderNotFound => 'Fahrer nicht gefunden';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Fährt mit uns seit $createdAt';
  }

  @override
  String get followersLabel => 'Follower';

  @override
  String get followingLabel => 'gefolgt';

  @override
  String get message => 'Nachricht';

  @override
  String get totalDistanceLower => 'Gesamtstrecke';

  @override
  String get ridesLogged => 'Fahrten';

  @override
  String get badges => 'Abzeichen';

  @override
  String get noBadgesEarnedYet => 'Noch keine Abzeichen';

  @override
  String get myGarageLower => 'Meine Garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Wer meine Bikes sehen kann – änderbar unter „Bearbeiten“';

  @override
  String get thisProfilePrivate => 'Dieses Profil ist privat';

  @override
  String get youreOffline => 'Du bist offline';

  @override
  String get couldntLoadProfile => 'Profil konnte nicht geladen werden';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte zurücksetzen',
      one: '1 Punkt zurücksetzen',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides Fahrten',
      one: '1 Fahrt',
    );
    return 'Das löscht endgültig $_temp0 samt Routen und das Wartungsbuch dieses Bikes, auf diesem Handy und in der Cloud. Gib zur Bestätigung „$expected“ ein.';
  }

  @override
  String get svcTypeOilChange => 'Ölwechsel';

  @override
  String get svcTypeAirFilter => 'Luftfilter';

  @override
  String get svcTypeChain => 'Kette schmieren';

  @override
  String get svcTypeTire => 'Reifencheck';

  @override
  String get svcTypeRadiatorCoolant => 'Kühler / Kühlmittel';

  @override
  String get svcTypeFrontDiscPads => 'Bremsbeläge vorn';

  @override
  String get svcTypeRearDrumPads => 'Bremsbacken hinten';

  @override
  String get svcTypeBrakeFluid => 'Bremsflüssigkeit';

  @override
  String get svcTypeSparkPlug => 'Zündkerze';

  @override
  String get svcTypeBattery => 'Batterie';

  @override
  String get svcTypeValveClearance => 'Ventilspiel';

  @override
  String get svcTypeClutchCable => 'Kupplungszug';

  @override
  String get svcTypeSuspension => 'Fahrwerk';

  @override
  String get svcTypeOilFilter => 'Ölfilter';

  @override
  String get svcTypeChainTension => 'Kettendurchhang & -spannung';

  @override
  String get svcTypeBrakeRotors => 'Bremsscheiben';

  @override
  String get svcTypeForkSeals => 'Gabelöl & Simmerringe';

  @override
  String get svcTypeWheelBearings => 'Radlager';

  @override
  String get svcTypeDriveBelt => 'Antriebsriemen';

  @override
  String get svcTypeThrottleCables => 'Gasgriff & Züge';

  @override
  String get svcTypeFuel => 'Sprit';

  @override
  String get svcTypeCustom => 'Eigener Punkt';

  @override
  String get svcDescOilChange => 'Motoröl ablassen & frisches Öl einfüllen.';

  @override
  String get svcDescOilFilter =>
      'Ölfilter wechseln, damit sich kein Schmutz ansammelt.';

  @override
  String get svcDescAirFilter =>
      'Luftfilter reinigen oder wechseln, damit der Motor frei atmet.';

  @override
  String get svcDescChain => 'Straßendreck entfernen & Kette schmieren.';

  @override
  String get svcDescChainTension =>
      'Kettendurchhang prüfen & Hinterachse ausrichten.';

  @override
  String get svcDescTire => 'Luftdruck, Profil & poröse Stellen prüfen.';

  @override
  String get svcDescRadiatorCoolant =>
      'Kühlsystem spülen und Kühlmittel neu auffüllen.';

  @override
  String get svcDescFrontDiscPads =>
      'Belagstärke der vorderen Bremsbeläge prüfen.';

  @override
  String get svcDescRearDrumPads =>
      'Hintere Bremsbeläge oder Bremsbacken prüfen.';

  @override
  String get svcDescBrakeFluid =>
      'Bremse entlüften & DOT-Bremsflüssigkeit erneuern.';

  @override
  String get svcDescSparkPlug =>
      'Elektrodenabstand prüfen oder Zündkerzen wechseln.';

  @override
  String get svcDescBattery => 'Spannung, Anschlüsse & Ladezustand prüfen.';

  @override
  String get svcDescValveClearance =>
      'Ventilspiel an Einlass & Auslass messen & einstellen.';

  @override
  String get svcDescClutchCable =>
      'Hebelspiel prüfen & Kupplungszug schmieren.';

  @override
  String get svcDescThrottleCables =>
      'Gasgriffspiel & Rückstellung prüfen, Züge schmieren.';

  @override
  String get svcDescSuspension =>
      'Dämpfung des Federbeins & Lager der Umlenkung prüfen.';

  @override
  String get svcDescForkSeals =>
      'Simmerringe der Gabel auf Ölaustritt prüfen & Gabelöl wechseln.';

  @override
  String get svcDescBrakeRotors =>
      'Dicke der Bremsscheiben messen & auf Verzug prüfen.';

  @override
  String get svcDescWheelBearings =>
      'Radlager vorn & hinten auf Spiel und rauen Lauf prüfen.';

  @override
  String get svcDescDriveBelt =>
      'Durchbiegung, Zähne & Spannung des Riemens prüfen.';

  @override
  String get svcDescFuel =>
      'Tankstopps, Reichweite und Spritsorte im Blick behalten.';

  @override
  String get svcDescCustom => 'Selbst angelegter Wartungspunkt.';

  @override
  String get maintCatEngine => 'Motor & Flüssigkeiten';

  @override
  String get maintCatDrivetrain => 'Antrieb & Bedienung';

  @override
  String get maintCatBraking => 'Bremsanlage';

  @override
  String get maintCatChassisElectrical => 'Fahrwerk & Elektrik';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · seit $km km überfällig';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · fällig in $km km';
  }

  @override
  String get noReviewsYet => 'Noch keine Bewertungen';

  @override
  String get pickLocationMapFirst => 'Wähle erst den Ort auf der Karte.';

  @override
  String get takeAPhoto => 'Foto aufnehmen';

  @override
  String get chooseFromGallery => 'Aus Galerie wählen';

  @override
  String get couldNotOpenCamera =>
      'Kamera oder Galerie konnte nicht geöffnet werden.';

  @override
  String get couldntLookThatSpot =>
      'Zu dieser Stelle war nichts zu finden – beschreib sie einfach selbst.';

  @override
  String get photoDidntUploadSaving =>
      'Foto wurde nicht hochgeladen – der Ort wird ohne Foto gespeichert.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Ort konnte nicht hinzugefügt werden: $e';
  }

  @override
  String get addPhotoOptional => 'Foto hinzufügen (optional)';

  @override
  String get shopfrontPictureMakesThis =>
      'Mit einem Foto von außen findet man den Ort leichter';

  @override
  String get couldntLoadThatPhoto => 'Dieses Foto konnte nicht geladen werden';

  @override
  String get replacePhoto => 'Foto ersetzen';

  @override
  String get removePhoto => 'Foto entfernen';

  @override
  String get addPlace => 'Ort hinzufügen';

  @override
  String get location => 'Standort';

  @override
  String get category => 'Kategorie';

  @override
  String get nameStar => 'Name *';

  @override
  String get eGRahmanMotors => 'z. B. Rahman Motors';

  @override
  String get addressOptional => 'Adresse (optional)';

  @override
  String get eGBesideOmuk => 'z. B. neben der Omuk School, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Beschreib es so, wie du es einem Freund erklären würdest – mit markanten Punkten statt einer förmlichen Adresse. „Neben der Omuk School“ oder „kurz hinter dem Kreisel Mirpur 10“ hilft hier viel mehr.';

  @override
  String get lookingUp => 'Wird gesucht…';

  @override
  String get usePinsArea => 'Gebiet des Pins nehmen';

  @override
  String get phoneOptional => 'Telefon (optional)';

  @override
  String get hoursOptional => 'Öffnungszeiten (optional)';

  @override
  String get eG9am9pm => 'z. B. 9-21 Uhr oder 24/7';

  @override
  String get haventAddedAnyPlaces => 'Du hast noch keine Orte hinzugefügt';

  @override
  String verified(Object displayName) {
    return '$displayName · Geprüft';
  }

  @override
  String get youveAlreadyReviewedThis => 'Du hast diesen Ort schon bewertet.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Bewertung konnte nicht gesendet werden: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Fotos wurden nicht hochgeladen ($e). Deine Bewertung bleibt erhalten – tippe auf „Bewertung senden“, um es noch mal zu versuchen.';
  }

  @override
  String get place => 'Ort';

  @override
  String get placeNotFound => 'Ort nicht gefunden';

  @override
  String get addReview => 'Bewertung schreiben';

  @override
  String get rateThisPlace => 'Ort bewerten';

  @override
  String get shareExperience => 'Erzähl von deiner Erfahrung...';

  @override
  String get submitReview => 'Bewertung senden';

  @override
  String get reviews => 'Bewertungen';

  @override
  String get noReviewsYetBe => 'Noch keine Bewertungen – schreib die erste!';

  @override
  String get officialPoint => 'Offizieller Punkt';

  @override
  String get n00Reviews => '★ 0 (0 Bewertungen)';

  @override
  String get couldntOpenMapsApp =>
      'Keine Karten-App für die Wegbeschreibung gefunden';

  @override
  String get couldntOpenDialler => 'Telefon-App konnte nicht geöffnet werden';

  @override
  String get call => 'Anrufen';

  @override
  String get youLabel => 'Du';

  @override
  String get recordThisRideThrottleiq =>
      'Diese Fahrt in ThrottleIQ aufzeichnen?';

  @override
  String get mapsAppGivesDirections =>
      'Den Weg zeigt dir deine Karten-App. ThrottleIQ kann die Fahrt gleichzeitig im Hintergrund aufzeichnen.';

  @override
  String get recordGo => 'Aufzeichnen & los';

  @override
  String get justDirections => 'Nur Wegbeschreibung';

  @override
  String get dontAskAgain => 'Nicht mehr fragen';

  @override
  String get noNewPlacesFound => 'Keine neuen Orte in der Nähe gefunden';

  @override
  String couldNotImportNearby(Object e) {
    return 'Orte in der Nähe konnten nicht importiert werden: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Orte in der Nähe aus OpenStreetMap importieren';

  @override
  String get allFilter => 'Alle';

  @override
  String get browseRoutes => 'Routen ansehen →';

  @override
  String get openSettings => 'Einstellungen öffnen';

  @override
  String get placesCommunityNote =>
      'Diese Karte entsteht durch Fahrer wie dich. Je mehr Leute in deiner Gegend Orte eintragen, desto besser wird sie. Du kennst eine gute Werkstatt? Trag sie ein.';

  @override
  String get inviteFriendsNote =>
      'Mit Freunden fährt es sich besser. Lade die Leute ein, mit denen du fährst.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Ich zeichne meine Touren mit ThrottleIQ auf. Hol es dir und fahr mit: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Noch keine Orte in der Nähe';

  @override
  String get addGarageFuelPump =>
      'Trag eine Werkstatt, Tankstelle, einen Teileladen oder Bikertreff ein und hilf anderen Fahrern.';

  @override
  String get addPlaceLower => 'Ort hinzufügen';

  @override
  String get placesHubTabPlaces => 'Orte';

  @override
  String get placesHubTabRoutes => 'Routen';

  @override
  String get placesHubTabSaved => 'Gespeichert';

  @override
  String get placesSearchHint => 'Tankstellen, Werkstätten, Bikertreffs…';

  @override
  String get placesClearSearch => 'Suche leeren';

  @override
  String get placesFiltersTooltip => 'Filter';

  @override
  String get placesMapView => 'Karte';

  @override
  String get placesFullMap => 'Karte im Vollbild';

  @override
  String get placesExitFullMap => 'Vollbild beenden';

  @override
  String get placesListView => 'Liste';

  @override
  String get placesLocateMe => 'Auf mich zentrieren';

  @override
  String get placesRadiusLabel => 'Suchradius';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Sortieren nach';

  @override
  String get placesSortDistance => 'Am nächsten';

  @override
  String get placesSortRating => 'Top bewertet';

  @override
  String get placesVerifiedOnly => 'Nur geprüfte Orte';

  @override
  String get placesVerifiedOnlyHint => 'Vom ThrottleIQ-Team geprüft';

  @override
  String get placesFeaturesLabel => 'Ausstattung';

  @override
  String get placesFiltersReset => 'Zurücksetzen';

  @override
  String get placesNoMatches => 'Keine passenden Orte';

  @override
  String get placesNoMatchesHint =>
      'Probier einen größeren Radius, eine andere Kategorie oder weniger Filter.';

  @override
  String get placesClearFilters => 'Filter löschen';

  @override
  String placesWidenRadius(String km) {
    return '$km km absuchen';
  }

  @override
  String get placesSearchWider => 'Umkreis erweitern';

  @override
  String placesSearchingWider(String km) {
    return 'Größerer Umkreis: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Nichts im Umkreis von $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Das Limit für die Suche im größeren Umkreis ist vorerst erreicht. Es werden nur Orte in der Nähe angezeigt, versuch es später noch mal.';

  @override
  String get placesWideSearchCoolDown =>
      'Warte ein paar Sekunden, bevor du wieder im größeren Umkreis suchst.';

  @override
  String get placesWideSearchPaused =>
      'Die Suche im größeren Umkreis ist aus, solange ThrottleIQ über seinem täglichen Serverlimit liegt.';

  @override
  String get placesWideSearchFailed =>
      'Suche im größeren Umkreis fehlgeschlagen. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get placeTagOpen24h => '24/7 geöffnet';

  @override
  String get placeTagOctane95 => 'Oktan 95';

  @override
  String get placeTagDigitalPayment => 'Digital bezahlen';

  @override
  String get placeTagEfiDiagnostics => 'EFI-Diagnose';

  @override
  String get placeTagPunctureRepair => 'Reifenreparatur';

  @override
  String get placeTagPaddockStand => 'Montageständer';

  @override
  String get placeTagGenuineParts => 'Originalteile';

  @override
  String get placeTagBikeParking => 'Bike-Parkplatz';

  @override
  String get placeTagRestrooms => 'Toiletten';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Geprüft';

  @override
  String get placeRiderApproved => 'Von Fahrern empfohlen';

  @override
  String get placeRiderApprovedHint =>
      'Von mindestens 5 ThrottleIQ-Fahrern mit 4,5★ oder besser bewertet';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrer',
      one: '1 Fahrer',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Speichern';

  @override
  String get placeSavedLabel => 'Gespeichert';

  @override
  String get placeSavedSnack =>
      'Gespeichert – du findest den Ort im Tab „Gespeichert“, auch offline';

  @override
  String get placeUnsavedSnack => 'Aus gespeicherten Orten entfernt';

  @override
  String get placeSaveFailed =>
      'Gespeicherte Orte konnten nicht aktualisiert werden';

  @override
  String radarWithin(String km) {
    return 'im Umkreis von $km km';
  }

  @override
  String get placesScanOsmTitle => 'Hier ist noch nichts eingetragen';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ kann Tankstellen, Werkstätten und Teileläden für dieses Gebiet aus OpenStreetMap holen, der freien Community-Karte. Das passiert nur, wenn du tippst, und kein Ort wird doppelt angelegt.';

  @override
  String get placesScanOsm => 'OpenStreetMap absuchen';

  @override
  String get placesScanning => 'Wird abgesucht…';

  @override
  String get placesOsmDialogTitle => 'Aus OpenStreetMap importieren?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Fügt Tankstellen, Werkstätten und Teileläden im Umkreis von $km km hinzu, die OpenStreetMap kennt und ThrottleIQ noch nicht. Schon vorhandene Orte werden nicht doppelt angelegt.';
  }

  @override
  String get placesOsmImportAction => 'Importieren';

  @override
  String get placesMoreActions => 'Mehr';

  @override
  String get placesAddedByMe => 'Meine Einträge';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ sieht deinen Standort nicht';

  @override
  String get placesAllowLocation => 'Standort erlauben';

  @override
  String get placesGpsOffTitle => 'GPS ist aus';

  @override
  String get placesOfflineTitle => 'Du bist offline';

  @override
  String get placesOfflineBody =>
      'Für Orte in der Nähe brauchst du eine Verbindung. Deine gespeicherten Orte funktionieren auch offline.';

  @override
  String get placesOpenSaved => 'Gespeicherte Orte öffnen';

  @override
  String get savedPlacesEmptyTitle => 'Noch keine gespeicherten Orte';

  @override
  String get savedPlacesEmptyBody =>
      'Tippe bei einem Ort auf das Lesezeichen, um ihn hier zu behalten. Gespeicherte Orte funktionieren auch ohne Netz.';

  @override
  String get savedPlacesContributedBody =>
      'Sieh dir die Orte an, die du für andere Fahrer eingetragen hast, und verwalte sie.';

  @override
  String get addPlaceFeaturesLabel => 'Ausstattung (optional)';

  @override
  String get addPlaceFeaturesHint => 'Was wird der nächste Fahrer gern wissen?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Orte',
      one: '1 Ort',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Sichtbarkeit konnte nicht geändert werden: $e';
  }

  @override
  String get deleteRouteQuestion => 'Route löschen?';

  @override
  String get thisRemovesSavedRoute =>
      'Das entfernt die gespeicherte Route. Die Fahrt, aus der sie stammt, bleibt unverändert.';

  @override
  String get deleteRouteTitle => 'Route löschen';

  @override
  String get routeNotFound => 'Route nicht gefunden';

  @override
  String get turns => 'Abbiegungen';

  @override
  String get ridden => 'Gefahren';

  @override
  String get privateLabel => 'Privat';

  @override
  String get anyRiderCanFind =>
      'Jeder Fahrer kann diese Route finden und fahren';

  @override
  String get onlyCanSeeThis => 'Nur du siehst diese Route';

  @override
  String get startNavigation => 'Navigation starten';

  @override
  String get turnByTurn => 'Schritt für Schritt';

  @override
  String get derivedFromRecordedTrack =>
      'Aus dem aufgezeichneten Track abgeleitet – Entfernungen gelten entlang der Route.';

  @override
  String get sharedByAnotherRider => 'Von einem anderen Fahrer geteilt';

  @override
  String sharedBy(Object value) {
    return 'Geteilt von $value';
  }

  @override
  String get canRideItBut =>
      'Du kannst sie fahren, aber nur ihr Besitzer kann sie ändern oder löschen.';

  @override
  String get locationPermissionOffSo =>
      'Die Standortberechtigung ist aus, daher lassen sich Abbiegungen nicht verfolgen. Aktiviere sie in den Einstellungen, um zu navigieren.';

  @override
  String get locationServicesOffTurn =>
      'Die Ortungsdienste sind aus. Schalte sie ein, um zu navigieren.';

  @override
  String get thisRouteHasNo =>
      'Diese Route hat keinen Track, dem du folgen kannst.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Abseits der Route – $distanceM von der Linie';
  }

  @override
  String get remaining => 'Verbleibend';

  @override
  String get eta => 'Ankunft';

  @override
  String get end => 'Beenden';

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
    return 'in $distance';
  }

  @override
  String get navArrivedStillRecording =>
      'Du bist da – Aufzeichnung läuft weiter';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Navigation aus. Deine Fahrt wird weiter aufgezeichnet.';

  @override
  String get navStopGuidance => 'Navigation beenden';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns Abbiegungen';
  }

  @override
  String get navRecordsRideExplainer =>
      'Wenn du dieser Route folgst, wird eine Fahrt aufgezeichnet, genau wie über „Aufnahme“.';

  @override
  String get navAttachExplainer =>
      'Die Navigation kommt zu der Fahrt dazu, die du gerade aufzeichnest.';

  @override
  String get navStartRideAndGuide => 'Losfahren & navigieren';

  @override
  String get navGuideOnThisRide => 'Auf dieser Fahrt navigieren';

  @override
  String followedRoutePill(Object name) {
    return 'Route: $name';
  }

  @override
  String get routes => 'Routen';

  @override
  String get myRoutes => 'Meine Routen';

  @override
  String get discover => 'Entdecken';

  @override
  String get noSavedRoutesYet => 'Noch keine gespeicherten Routen';

  @override
  String get noPublicRoutesYet => 'Noch keine öffentlichen Routen';

  @override
  String get finishRideThenTap =>
      'Beende eine Fahrt und tippe dann beim Teilen auf „Als Route speichern“.';

  @override
  String get publicRoutesOtherRiders =>
      'Öffentliche Routen anderer Fahrer erscheinen hier.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× gefahren';
  }

  @override
  String get thisRideHasNo =>
      'Diese Fahrt hat keinen Track, der sich als Route speichern lässt.';

  @override
  String get routeSaved => 'Route gespeichert';

  @override
  String get loadingTrack => 'Track wird geladen…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount Punkte';
  }

  @override
  String get routeName => 'Name der Route';

  @override
  String get eGDhakaMawa => 'z. B. München – Tegernsee am Morgen';

  @override
  String get giveRouteName => 'Gib der Route einen Namen';

  @override
  String get roadSurfaceBestTime =>
      'Straßenbelag, beste Zeit zum Fahren, gute Stopps…';

  @override
  String get saveRoute => 'Route speichern';

  @override
  String get topSpeed => 'Höchsttempo';

  @override
  String get bestScore => 'Bester Score';

  @override
  String get allRides => 'Alle Fahrten';

  @override
  String get noRidesYetDot => 'Noch keine Fahrten.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$shownCount von $sortedCount';
  }

  @override
  String get distanceLower => 'Strecke';

  @override
  String get topLower => 'max.';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount harte Bremsungen',
      one: '1 harte Bremsung',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount Rucke',
      one: '1 Ruck',
    );
    return '$_temp0 · $rapidAccelCount× stark beschleunigt · $_temp1';
  }

  @override
  String get journey => 'Deine Reise';

  @override
  String get goRideStartJourney => 'Fahr eine Runde, dann beginnt deine Reise.';

  @override
  String get totalKm => 'km gesamt';

  @override
  String level(Object level, Object rank) {
    return 'Level $level · $rank';
  }

  @override
  String get distanceOverTime => 'Strecke im Zeitverlauf';

  @override
  String get avgSpeedOverTime => 'Ø Tempo im Zeitverlauf';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount von $badgesCount geholt';
  }

  @override
  String get avgSpeedLower => 'Ø Tempo';

  @override
  String get topSpeedLower => 'Höchsttempo';

  @override
  String get score => 'Score';

  @override
  String get recentRides => 'Letzte Fahrten';

  @override
  String get rides => 'Deine Fahrten';

  @override
  String shown(Object showing, Object total) {
    return '$showing von $total angezeigt';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount von $badgesCount geholt';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Du: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Als Nächstes: $def – noch $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Alle Stufen geholt. Hier gibt\'s nichts mehr zu jagen.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Geholt. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Du stehst bei $progress von $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Noch nicht genug Fahrten';

  @override
  String get ridesAnalyticsTab => 'Analyse';

  @override
  String get ridesHistoryTab => 'Verlauf';

  @override
  String riderLevel(int level) {
    return 'Level $level';
  }

  @override
  String get chartDistancePerRide => 'Strecke pro Fahrt';

  @override
  String get chartWeeklyDistance => 'Strecke pro Woche';

  @override
  String get chartAvgSpeed => 'Durchschnittstempo';

  @override
  String get chartTopSpeed => 'Höchsttempo';

  @override
  String get chartRideDuration => 'Fahrtdauer';

  @override
  String get chartMovingVsStopped => 'In Fahrt vs. Stand';

  @override
  String get chartJamTime => 'Zeit im Stau';

  @override
  String get chartRidingScore => 'Fahrscore';

  @override
  String get chartHardBraking => 'Hartes Bremsen';

  @override
  String get chartRapidAccel => 'Starkes Beschleunigen';

  @override
  String get chartOverspeed => 'Tempowarnungen pro Fahrt';

  @override
  String get chartMaxLean => 'Max. Schräglage pro Fahrt';

  @override
  String get chartPeakG => 'Max. Kurven-g pro Fahrt';

  @override
  String get chartElevationGain => 'Höhenmeter pro Fahrt';

  @override
  String get chartActivityCalendar => 'Fahrtage';

  @override
  String get chartHourOfDay => 'Fahrten nach Uhrzeit';

  @override
  String get chartWeekday => 'Fahrten nach Wochentag';

  @override
  String get chartDistanceByBike => 'Strecke pro Bike';

  @override
  String get chartLongestRides => 'Längste Fahrten';

  @override
  String get analyticsRange7d => '7 T';

  @override
  String get analyticsRange30d => '30 T';

  @override
  String get analyticsRange90d => '90 T';

  @override
  String get analyticsRange1y => '1 J';

  @override
  String get analyticsRangeAll => 'Alle';

  @override
  String get analyticsMin => 'Min.';

  @override
  String get analyticsMax => 'Max.';

  @override
  String get analyticsAvg => 'Schnitt';

  @override
  String get analyticsTotal => 'Gesamt';

  @override
  String get analyticsTrend => 'vs. davor';

  @override
  String get analyticsNoTrend => 'Keine älteren Daten';

  @override
  String get analyticsInsight => 'Erkenntnis';

  @override
  String get analyticsData => 'Daten';

  @override
  String get analyticsDownloadData => 'Daten herunterladen';

  @override
  String get analyticsExportFailed => 'Daten konnten nicht exportiert werden';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Datum';

  @override
  String get analyticsColWeekOf => 'Woche ab';

  @override
  String get analyticsColHour => 'Uhrzeit';

  @override
  String get analyticsColDay => 'Tag';

  @override
  String get analyticsColBike => 'Bike';

  @override
  String get analyticsColRides => 'Fahrten';

  @override
  String get analyticsColMoving => 'In Fahrt';

  @override
  String get analyticsColStopped => 'Stand';

  @override
  String get analyticsColLateral => 'Kurven';

  @override
  String get analyticsColAccel => 'Beschleunigung';

  @override
  String get analyticsColBrake => 'Bremsen';

  @override
  String get analyticsColClimb => 'Bergauf';

  @override
  String get analyticsColDescent => 'Bergab';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'Fahrten';

  @override
  String get analyticsUnitEvents => 'Ereignisse';

  @override
  String get analyticsUnknownBike => 'Unbekanntes Bike';

  @override
  String get yearInReviewTitle => 'Jahresrückblick';

  @override
  String yearInReviewHeading(String year) {
    return 'Mein $year auf zwei Rädern';
  }

  @override
  String get yearInReviewLongestRide => 'Längste Fahrt';

  @override
  String get yearInReviewFavouriteBike => 'Lieblingsbike';

  @override
  String get yearInReviewShareFailed =>
      'Das Bild konnte nicht erstellt werden. Versuch es noch mal.';

  @override
  String get yearInReviewLoadFailed =>
      'Deine Fahrten konnten nicht geladen werden.';

  @override
  String get yearInReviewRideTime => 'Fahrzeit';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Stärkster Monat';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs. $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Zeichne deine Fahrten kostenlos mit ThrottleIQ auf. Scannen und bei Google Play holen.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Mein $year auf zwei Rädern bisher';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs. $year zur selben Zeit';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Dein $year auf zwei Rädern ist fertig. Tippe, um es anzusehen und zu teilen.';
  }

  @override
  String get yearStoryCoverSub => 'Ein Fahrtenrückblick von ThrottleIQ';

  @override
  String get yearStoryFooter => 'Kostenlos bei Google Play';

  @override
  String get yearStoryDistanceKicker => 'Gefahrene Strecke';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× um die Erde';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent % des Wegs um die Erde';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return '$times× von Dhaka nach Cox\'s Bazar';
  }

  @override
  String get yearStoryRidesKicker => 'Fahrten in diesem Jahr';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'An $days verschiedenen Tagen',
      one: 'An 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Längste Serie: $days Tage in Folge';
  }

  @override
  String get yearStoryTimeKicker => 'Stunden im Sattel';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'Das sind $days Tage rund um die Uhr';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Durchschnittliche Fahrt: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance in diesem Monat gefahren';
  }

  @override
  String get yearStoryWeekdayKicker => 'Liebster Tag zum Fahren';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent % meiner Fahrten';
  }

  @override
  String get yearStoryClockKicker => 'Meine Fahrzeiten';

  @override
  String get yearStoryEarlyBird => 'Frühaufsteher';

  @override
  String get yearStoryDaylight => 'Tageslicht-Cruiser';

  @override
  String get yearStorySunset => 'Abendrotjäger';

  @override
  String get yearStoryNightOwl => 'Nachteule';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent % meiner Fahrten begannen im Morgengrauen';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent % meiner Fahrten waren bei hellem Tageslicht';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent % meiner Fahrten begannen um den Sonnenuntergang';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent % meiner Fahrten begannen nach Einbruch der Dunkelheit';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Am $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Route: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× meine Durchschnittsfahrt';
  }

  @override
  String get yearStoryClimbKicker => 'Höhenmeter';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× Mount Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent % des Mount Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Tiefste Schräglage';

  @override
  String get yearStoryLeanNote => 'Per GPS geschätzt';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count von meinen $total Fahrten';
  }

  @override
  String get yearStoryGrowthKicker => 'Zugelegt';

  @override
  String yearStoryGrowthMore(String year) {
    return 'mehr Kilometer als $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'mehr Kilometer als $year zur selben Zeit';
  }

  @override
  String get yearStoryMute => 'Musik aus';

  @override
  String get yearStoryUnmute => 'Musik an';

  @override
  String get yearStoryNext => 'Nächste Seite';

  @override
  String get yearStoryPrevious => 'Vorherige Seite';

  @override
  String get yearStoryReplay => 'Noch mal';

  @override
  String get yearStoryChooseYear => 'Jahr wählen';

  @override
  String get yearStoryShareSlide => 'Das teilen';

  @override
  String get yearStoryVideoKicker => 'Eins noch';

  @override
  String get yearStoryVideoTitle => 'Dein ganzes Jahr in einem Video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds Sekunden mit Musik, im Format für Reels, Shorts und Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Video erstellen';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Dein Video wird erstellt… $percent %';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Lass diesen Bildschirm offen.';

  @override
  String get yearStoryVideoShare => 'Video teilen';

  @override
  String get yearStoryVideoSave => 'In Fotos speichern';

  @override
  String get yearStoryVideoSaved => 'Video in deinen Fotos gespeichert.';

  @override
  String get yearStoryVideoFailed =>
      'Das Video konnte nicht erstellt werden. Versuch es noch mal.';

  @override
  String get analyticsTapForDetails => 'Tippe für Details auf ein Diagramm';

  @override
  String get insightNotEnoughData =>
      'Noch nicht genug Fahrten in diesem Zeitraum.';

  @override
  String insightTrendUp(String percent) {
    return '$percent % mehr als im Zeitraum davor.';
  }

  @override
  String insightTrendDown(String percent) {
    return '$percent % weniger als im Zeitraum davor.';
  }

  @override
  String get insightTrendFlat => 'Etwa so viel wie im Zeitraum davor.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Dein Höchstwert war $value am $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Am häufigsten fährst du gegen $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day ist dein stärkster Fahrtag.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike macht $percent % deiner Strecke aus.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Du bist $current Tage in Folge gefahren. Dein Rekord ist $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Deine längste Serie an Fahrtagen ist $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Deine längste Fahrt war $value am $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean von $total Fahrten waren ganz ohne.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Du hast $percent % deiner Fahrzeit gestanden.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Deine tiefste Schräglage war etwa $value am $date. Per GPS geschätzt, also nur ein Richtwert.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrten',
      one: '1 Fahrt',
    );
    return 'Du bist insgesamt $value bergauf gefahren, verteilt auf $_temp0.';
  }

  @override
  String get cropPhoto => 'Foto zuschneiden';

  @override
  String get free => 'Frei';

  @override
  String get couldNotOpenThat => 'Dieses Foto konnte nicht geöffnet werden.';

  @override
  String get couldNotSaveCropped =>
      'Das zugeschnittene Foto konnte nicht gespeichert werden.';

  @override
  String get done => 'Fertig';

  @override
  String get rotate => 'Drehen';

  @override
  String get pleaseDescribeProblemBefore =>
      'Beschreib bitte das Problem, bevor du sendest.';

  @override
  String get couldNotSendReport =>
      'Die Meldung konnte nicht gesendet werden. Bitte versuch es noch mal.';

  @override
  String get describeWhatHappenedUid =>
      'Beschreib, was passiert ist. Deine UID und die App-Version werden automatisch mitgeschickt.';

  @override
  String get eGMessagesWouldnt =>
      'z. B. „Nachrichten ließen sich nicht senden – es kam ein Fehler wegen Berechtigungen.“';

  @override
  String get sending => 'Wird gesendet…';

  @override
  String get sendReport => 'Meldung senden';

  @override
  String get startCaps => 'START';

  @override
  String get finishCaps => 'ZIEL';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Wegpunkt #$selectedPointIndex von $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS-Punkte • Tippe auf die Route, um Wegpunkte anzusehen';
  }

  @override
  String get saveRouteTitle => 'Route speichern';

  @override
  String get dragMapMovePin => 'Karte ziehen, um den Pin zu setzen';

  @override
  String get noRouteRecorded => 'Keine Route aufgezeichnet';

  @override
  String get sortRecent => 'Neueste';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Orte aus OpenStreetMap importiert',
      one: '1 Ort aus OpenStreetMap importiert',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Du bist offline. Prüfe deine Internetverbindung und versuch es noch mal.';

  @override
  String get errTimeout =>
      'Das dauert zu lange. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get errNoPermission => 'Du hast keine Berechtigung, das anzusehen.';

  @override
  String get errNotFound =>
      'Das wurde nicht gefunden – vielleicht wurde es entfernt.';

  @override
  String get errTooManyRequests =>
      'Die Datenbank von ThrottleIQ ist überlastet, weil gerade zu viele Fahrer sie nutzen. Bitte versuch es später noch mal.';

  @override
  String get overQuotaBar =>
      'Die Datenbank von ThrottleIQ ist überlastet, weil gerade zu viele Fahrer sie nutzen. Deine Daten sind auf diesem Handy sicher und werden automatisch hochgeladen, meist innerhalb eines Tages.';

  @override
  String get errNotReady =>
      'Das ist noch nicht bereit. Bitte versuch es in ein paar Minuten noch mal.';

  @override
  String get errLoadGeneric =>
      'Beim Laden ist etwas schiefgelaufen. Bitte versuch es noch mal.';

  @override
  String get errUnknown => 'Ein unbekannter Fehler ist aufgetreten';

  @override
  String get authUserNotFound =>
      'Zu dieser E-Mail gibt es kein Konto. Bitte registriere dich zuerst.';

  @override
  String get authWrongPassword =>
      'Falsches Passwort. Bitte versuch es noch mal.';

  @override
  String get authInvalidEmail => 'Ungültige E-Mail-Adresse.';

  @override
  String get authUserDisabled => 'Dieses Konto wurde deaktiviert.';

  @override
  String get authOperationNotAllowed =>
      'Die Anmeldung per E-Mail ist nicht aktiviert.';

  @override
  String get authTooManyRequests =>
      'Zu viele Anmeldeversuche. Bitte versuch es später noch mal.';

  @override
  String get authInvalidCredential => 'E-Mail oder Passwort ungültig.';

  @override
  String get authEmailInUse => 'Zu dieser E-Mail gibt es schon ein Konto.';

  @override
  String get authWeakPassword =>
      'Das Passwort ist zu schwach. Nimm mindestens 6 Zeichen.';

  @override
  String get authNetworkFailed =>
      'Netzwerkfehler. Prüfe deine Internetverbindung.';

  @override
  String get authAccountExistsDifferent =>
      'Zu dieser E-Mail gibt es ein Konto mit einer anderen Anmeldemethode.';

  @override
  String get errNetworkFailed =>
      'Netzwerkverbindung fehlgeschlagen. Bitte prüfe dein Internet.';

  @override
  String get errPermissionDenied =>
      'Zugriff verweigert. Bitte prüfe deine Kontoeinstellungen.';

  @override
  String get errGeneric =>
      'Etwas ist schiefgelaufen. Bitte versuch es noch mal.';

  @override
  String get errLocationOff =>
      'Der Standort ist ausgeschaltet. Aktiviere GPS in den Geräteeinstellungen, um diese Funktion zu nutzen.';

  @override
  String get errLocationPermission =>
      'Für diese Funktion ist die Standortberechtigung nötig. Erteile sie unter Einstellungen → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Dein Standort konnte nicht ermittelt werden. Prüfe, ob GPS an ist, und versuch es noch mal.';

  @override
  String authGeneric(String error) {
    return 'Fehler bei der Anmeldung: $error';
  }

  @override
  String get placeCatFuel => 'Tanken';

  @override
  String get placeCatGarage => 'Werkstatt';

  @override
  String get placeCatParts => 'Teile';

  @override
  String get placeCatAiCamera => 'KI-Kamera';

  @override
  String get placeCatPolice => 'Polizei';

  @override
  String get placeCatRecreation => 'Freizeit';

  @override
  String get greetLateNight1 => 'Noch spät unterwegs, was?';

  @override
  String get greetLateNight2 => 'Um diese Zeit gehört die Straße dir.';

  @override
  String get greetLateNight3 => 'Kannst nicht schlafen? Dreh \'ne Runde.';

  @override
  String greetLateNight4(String name) {
    return 'Leere Straßen, $name.';
  }

  @override
  String get greetLateNight5 => 'Niemand da draußen außer dir.';

  @override
  String get greetEarlyMorning1 => 'Vor dem Verkehr los.';

  @override
  String get greetEarlyMorning2 => 'Kaltstart, freie Straßen.';

  @override
  String get greetEarlyMorning3 =>
      'Bei Sonnenaufgang fährt\'s sich am schönsten.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Schon wach, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Als Erster unterwegs.';

  @override
  String greetMorning1(String name) {
    return 'Morgen, $name.';
  }

  @override
  String get greetMorning2 => 'Bereit, wenn du es bist.';

  @override
  String get greetMorning3 => 'Erst Kaffee, dann Kurven.';

  @override
  String get greetMorning4 => 'Voller Tank, neuer Tag.';

  @override
  String greetMorning5(String name) {
    return 'Wohin geht\'s, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Hallo, $name.';
  }

  @override
  String get greetAfternoon2 => 'Guter Tag zum Fahren.';

  @override
  String get greetAfternoon3 => 'Die Sonne lacht. Die Straße auch.';

  @override
  String greetAfternoon4(String name) {
    return 'Den langen Heimweg, $name?';
  }

  @override
  String get greetAfternoon5 => 'Perfekte Zeit zum Abhauen.';

  @override
  String greetEvening1(String name) {
    return 'N\'Abend, $name.';
  }

  @override
  String get greetEvening2 => 'Goldene Stunde. Los.';

  @override
  String greetEvening3(String name) {
    return 'Runde zum Sonnenuntergang, $name?';
  }

  @override
  String get greetEvening4 => 'Feierabend. Helm auf.';

  @override
  String get greetEvening5 => 'Das schönste Licht des Tages.';

  @override
  String get greetNight1 => 'Nachtfahrer.';

  @override
  String get greetNight2 => 'Noch eine Runde vorm Schlafen?';

  @override
  String greetNight3(String name) {
    return 'Ruhige Straßen, $name.';
  }

  @override
  String get greetNight4 => 'Kühle Luft, freie Spuren.';

  @override
  String greetNight5(String name) {
    return 'Licht an, $name.';
  }

  @override
  String get greetingNameFallback => 'Biker';

  @override
  String get quote0Setup => 'Deine Fahrt,';

  @override
  String get quote0Payoff => 'nur schlauer.';

  @override
  String get quote1Setup => 'Zwei Räder,';

  @override
  String get quote1Payoff => 'ein Herzschlag.';

  @override
  String get quote2Setup => 'Jede Fahrt';

  @override
  String get quote2Payoff => 'eine Geschichte wert.';

  @override
  String get quote3Setup => 'Vertrau dem Gas,';

  @override
  String get quote3Payoff => 'respektiere die Straße.';

  @override
  String get quote4Setup => 'Die Straße vor dir';

  @override
  String get quote4Payoff => 'ist der einzige Plan, den du brauchst.';

  @override
  String get quote5Setup => 'Fahr mit dem Wind,';

  @override
  String get quote5Payoff => 'die Straße gehört dir.';

  @override
  String get quote6Setup => 'Sauber ist schnell.';

  @override
  String get quote6Payoff => 'Schnell ist sauber.';

  @override
  String get quote7Setup => 'Manche Straßen';

  @override
  String get quote7Payoff => 'vergisst du nie.';

  @override
  String get quote8Setup => 'Jag den Horizont,';

  @override
  String get quote8Payoff => 'nicht den roten Bereich.';

  @override
  String get quote9Setup => 'Erst Kilometer machen';

  @override
  String get quote9Payoff => 'die Maschine zu deiner.';

  @override
  String get quote10Setup => 'Jeder Gangwechsel';

  @override
  String get quote10Payoff => 'ist eine Entscheidung.';

  @override
  String get quote11Setup => 'Fahr weit.';

  @override
  String get quote11Payoff => 'Fahr schlau.';

  @override
  String get quote12Setup => 'Die besten Touren';

  @override
  String get quote12Payoff => 'beginnen ohne Plan.';

  @override
  String get quote13Setup => 'Zwei Räder,';

  @override
  String get quote13Payoff => 'endlose Straßen.';

  @override
  String get quote14Setup => 'Schwung ist';

  @override
  String get quote14Payoff => 'eine Art Freiheit.';

  @override
  String get quote15Setup => 'Lies die Straße,';

  @override
  String get quote15Payoff => 'bevor sie dich liest.';

  @override
  String get noRatingsYet => 'Noch keine Bewertungen';

  @override
  String get statusOverdue => 'Überfällig';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Unfallverdacht';

  @override
  String scoreValue(int score) {
    return 'Score $score';
  }

  @override
  String get activePill => 'Aktiv';

  @override
  String get captionLabel => 'Bildtext';

  @override
  String get commentsLabel => 'Kommentare';

  @override
  String get ridersLabel => 'Fahrer';

  @override
  String get rankNewRider => 'Neuling';

  @override
  String get rankWeekendRider => 'Wochenendfahrer';

  @override
  String get rankSteadyCruiser => 'Ruhiger Cruiser';

  @override
  String get rankRoadRegular => 'Stammfahrer';

  @override
  String get rankSeasonedRider => 'Alter Hase';

  @override
  String get rankRoadMaster => 'Meister der Straße';

  @override
  String get tiersLabel => 'Stufen';

  @override
  String get rankVeteran => 'Veteran';

  @override
  String get badgeFamFirstName => 'Erste Fahrt';

  @override
  String get badgeFamFirstAbout =>
      'Hier fängt jeder Fahrer an – deine erste aufgezeichnete Fahrt.';

  @override
  String get badgeFamFirstReq => 'Zeichne deine erste Fahrt auf.';

  @override
  String get badgeRungFirstRide => 'Erste Fahrt';

  @override
  String get badgeFamRidesName => 'Fahrten';

  @override
  String get badgeFamRidesAbout =>
      'Wie viele Fahrten du insgesamt aufgezeichnet hast.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Zeichne $n Fahrten auf.';
  }

  @override
  String get badgeRungRides10 => '10 Fahrten';

  @override
  String get badgeRungRides25 => '25 Fahrten';

  @override
  String get badgeRungRides50 => '50 Fahrten';

  @override
  String get badgeRungRides100 => '100 Fahrten';

  @override
  String get badgeRungRides250 => '250 Fahrten';

  @override
  String get badgeFamDistanceName => 'Strecke';

  @override
  String get badgeFamDistanceAbout =>
      'Gesamtstrecke aller Fahrten, die du aufgezeichnet hast.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Fahr insgesamt $n km.';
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
  String get badgeFamLongRideName => 'Längste Fahrt';

  @override
  String get badgeFamLongRideAbout =>
      'Die Strecke deiner längsten aufgezeichneten Fahrt.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Fahr $n km am Stück.';
  }

  @override
  String get badgeRungLongRide50 => 'Tagesausflügler';

  @override
  String get badgeRungLongRide100 => 'Hunderter';

  @override
  String get badgeRungLongRide200 => 'Langstreckler';

  @override
  String get badgeRungLongRide400 => 'Tourer';

  @override
  String get badgeRungLongRide800 => 'Eiserner Fahrer';

  @override
  String get badgeFamSaddleTimeName => 'Zeit im Sattel';

  @override
  String get badgeFamSaddleTimeAbout =>
      'Die Dauer deiner längsten aufgezeichneten Fahrt.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Fahr $n Stunden, ohne die Aufzeichnung zu beenden.';
  }

  @override
  String get badgeRungSaddle1h => 'Eine Stunde';

  @override
  String get badgeRungSaddle2h => 'Zwei Stunden';

  @override
  String get badgeRungSaddle4h => 'Vier Stunden';

  @override
  String get badgeRungSaddle8h => 'Acht Stunden';

  @override
  String get badgeFamNightName => 'Nachtfahrer';

  @override
  String get badgeFamNightAbout =>
      'Fahrten, die nach 21 Uhr oder vor 4 Uhr losgingen.';

  @override
  String badgeFamNightReq(String n) {
    return 'Starte $n Fahrten zwischen 21 und 4 Uhr.';
  }

  @override
  String get badgeRungNight1 => 'Im Dunkeln';

  @override
  String get badgeRungNight5 => 'Nachteule';

  @override
  String get badgeRungNight25 => 'Mondscheinfahrer';

  @override
  String get badgeRungNight50 => 'Nachtaktiv';

  @override
  String get badgeFamEarlyName => 'Frühaufsteher';

  @override
  String get badgeFamEarlyAbout =>
      'Fahrten, die zwischen 4 und 7 Uhr losgingen.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Starte $n Fahrten zwischen 4 und 7 Uhr.';
  }

  @override
  String get badgeRungEarly1 => 'Sonnenaufgangsrunde';

  @override
  String get badgeRungEarly5 => 'Frühaufsteher';

  @override
  String get badgeRungEarly25 => 'Morgenpatrouille';

  @override
  String get badgeFamStreakName => 'Serie';

  @override
  String get badgeFamStreakAbout =>
      'Deine längste Serie von Tagen in Folge mit aufgezeichneter Fahrt.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Fahr an $n Tagen in Folge.';
  }

  @override
  String get badgeRungStreak3 => '3 Tage in Serie';

  @override
  String get badgeRungStreak7 => '7 Tage in Serie';

  @override
  String get badgeRungStreak14 => '14 Tage in Serie';

  @override
  String get badgeRungStreak30 => '30 Tage in Serie';

  @override
  String get badgeFamSmoothName => 'Sanfter Fahrstil';

  @override
  String get badgeFamSmoothAbout =>
      'Dein durchschnittlicher Fahrscore – je seltener du hart bremst, stark beschleunigst oder ruckartig fährst, desto höher.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Im Schnitt $n Punkte bei mindestens 5 Fahrten.';
  }

  @override
  String get badgeRungSmooth80 => 'Ruhige Hand';

  @override
  String get badgeRungSmoothOperator => 'Butterweich';

  @override
  String get badgeRungSmooth95 => 'Seidenweich';

  @override
  String get badgeRungSmooth98 => 'Mühelos';

  @override
  String get badgeUnitRides => 'Fahrten';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'Tage';

  @override
  String get badgeUnitPts => 'Pkt.';

  @override
  String get badgeTierBronze => 'Bronze';

  @override
  String get badgeTierSilver => 'Silber';

  @override
  String get badgeTierGold => 'Gold';

  @override
  String get badgeTierPlatinum => 'Platin';

  @override
  String get badgeTierDiamond => 'Diamant';

  @override
  String get turnStart => 'Start';

  @override
  String get turnSlightLeft => 'Leicht links';

  @override
  String get turnLeft => 'Links abbiegen';

  @override
  String get turnSharpLeft => 'Scharf links';

  @override
  String get turnSlightRight => 'Leicht rechts';

  @override
  String get turnRight => 'Rechts abbiegen';

  @override
  String get turnSharpRight => 'Scharf rechts';

  @override
  String get turnUTurn => 'Bitte wenden';

  @override
  String get turnStraight => 'Geradeaus weiter';

  @override
  String get turnArrive => 'Du bist am Ziel';

  @override
  String get compassNorth => 'Norden';

  @override
  String get compassNorthEast => 'Nordosten';

  @override
  String get compassEast => 'Osten';

  @override
  String get compassSouthEast => 'Südosten';

  @override
  String get compassSouth => 'Süden';

  @override
  String get compassSouthWest => 'Südwesten';

  @override
  String get compassWest => 'Westen';

  @override
  String get compassNorthWest => 'Nordwesten';

  @override
  String turnHead(String direction) {
    return 'Richtung $direction fahren';
  }

  @override
  String get notifChannelCrash => 'Unfallverdacht';

  @override
  String get notifChannelCrashDesc =>
      'Erscheint, wenn ThrottleIQ einen möglichen Unfall vermutet. Nicht deaktivieren.';

  @override
  String get notifChannelRides => 'Fahrten bestätigen';

  @override
  String get notifChannelRidesDesc =>
      'Fragt, mit welchem Bike eine automatisch erkannte Fahrt war.';

  @override
  String get notifChannelDigest => 'Wochenrückblick';

  @override
  String get notifChannelDigestDesc => 'Deine Fahrten der Woche im Überblick.';

  @override
  String get notifCrashTitle => 'Unfall erkannt';

  @override
  String notifCrashBody(int seconds) {
    return 'Tippe innerhalb von $seconds s auf „Alles okay“, wenn es dir gut geht. ThrottleIQ kontaktiert niemanden für dich.';
  }

  @override
  String get notifImOk => 'Alles okay';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Fahrt erkannt – $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Zugeordnet: $bike. Tippe zum Bestätigen oder Ändern.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Aufzeichnung gestoppt';

  @override
  String get notifRecordingStoppedBody =>
      'Dein Handy hat ThrottleIQ während der Fahrt beendet. Tippe, um die Fahrt fortzusetzen.';

  @override
  String get notifForgottenRideTitle => 'Noch unterwegs?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Dein Bike steht seit $time. Öffne ThrottleIQ, um die Fahrt dort zu beenden.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Du hast dich länger nicht bewegt, daher wurde die Aufzeichnung pausiert. Öffne ThrottleIQ, um die Fahrt abzuschließen.';

  @override
  String get notifConfirm => 'Bestätigen';

  @override
  String get notifDigestTitle => 'Heute auf der Straße';

  @override
  String get notifDigestTap => 'Tippe, um deinen Tag zu sehen.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides Fahrten',
      one: '1 Fahrt',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bei $count noch das Bike bestätigen',
      one: 'bei 1 noch das Bike bestätigen',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Anonyme Nutzungsstatistik teilen';

  @override
  String get shareUsageStatsDesc =>
      'Welche Bildschirme genutzt werden und ein paar wichtige Schritte, etwa der Start einer Fahrt. Nie dein Standort, deine Fahrten, Nachrichten oder dein Name – und keine Werbung.';

  @override
  String get safeQrPrintAction => 'Sticker drucken';

  @override
  String get safeQrStickerTitle => 'MEDIZINISCHE NOTFALLINFOS';

  @override
  String get safeQrStickerCaption =>
      'Mit jeder Handykamera scannen. Geht auch offline.';

  @override
  String get safeQrPrintFailed =>
      'Der Druckdialog konnte nicht geöffnet werden.';

  @override
  String get feedSortHot => 'Angesagt';

  @override
  String get joinRideBadCode => 'Zu diesem Code gibt es keine Fahrt.';

  @override
  String get joinRideAlreadyEnded => 'Diese Fahrt ist schon beendet.';

  @override
  String get joinRideFull => 'Diese Fahrt ist voll.';

  @override
  String get joinRideRemoved =>
      'Der Ersteller hat dich aus dieser Fahrt entfernt.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Du kannst mit höchstens $max Freunden gleichzeitig fahren.';
  }

  @override
  String get groupRidePickAtLeastOne => 'Wähle mindestens 1 Fahrer aus.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Wähle mindestens $min Fahrer – es fehlen noch $short.';
  }

  @override
  String get usernameRuleError =>
      'Benutzernamen brauchen 3-20 Zeichen: Buchstaben, Ziffern oder Unterstrich.';

  @override
  String get groupRideTalkButton => 'Gruppenfunk';

  @override
  String get groupRideLiveBannerTitle => 'Du bist auf einer Live-Gruppenfahrt';

  @override
  String get groupRideLiveBannerAction => 'Gruppenfunk öffnen';

  @override
  String get groupRideRideStats => 'Fahrtdaten';

  @override
  String get maintSettingsTitle => 'Wartungseinstellungen';

  @override
  String get maintCustomizeChecks => 'Punkte anpassen';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Wähle, was du wie oft im Blick haben willst';

  @override
  String get maintSyncOdometer => 'Km-Stand abgleichen';

  @override
  String get maintSyncOdometerSubtitle =>
      'App an den echten Stand deines Bikes anpassen';

  @override
  String get maintResetLogSubtitle =>
      'Mehrere Punkte auf einmal als erledigt markieren';

  @override
  String get maintDistanceUnits => 'Entfernungseinheit';

  @override
  String get currencyTitle => 'Währung';

  @override
  String get currencyHint =>
      'Ändert nur das Symbol. Beträge werden nicht umgerechnet.';

  @override
  String get maintRunningCosts => 'Laufende Kosten';

  @override
  String get maintRunningCostsEmpty =>
      'Trag Spritpreis, Verbrauch und Servicekosten ein, um zu sehen, was jede Fahrt kostet';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost pro $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Preis pro Liter';

  @override
  String get maintFuelPricePerGallon => 'Preis pro Gallone';

  @override
  String get maintAverageMileage => 'Durchschnittsverbrauch';

  @override
  String get maintServiceCosts => 'Servicekosten';

  @override
  String get maintServiceCostsHint =>
      'Tippe auf einen Punkt, um die üblichen Kosten einzutragen. Sobald du Services mit Kosten einträgst, zählt stattdessen deren Durchschnitt.';

  @override
  String get maintTypicalCost => 'Übliche Kosten pro Service';

  @override
  String get maintTypicalCostHelper =>
      'Dient als Schätzwert für die Fahrtkosten, bis du echte Kosten einträgst.';

  @override
  String maintCostFromHistory(String cost) {
    return 'Ø $cost eingetragen';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'üblich $cost';
  }

  @override
  String get maintCostNotSet => 'Keine Kosten hinterlegt';

  @override
  String get rideCostTitle => 'Fahrtkosten';

  @override
  String get rideCostHint =>
      'Trag Spritpreis, Verbrauch und Servicekosten ein, um zu sehen, was dich diese Fahrt gekostet hat.';

  @override
  String get rideCostSetUp => 'Einrichten';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Schätzung · $distance km zu $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Schätzung · $distance mi zu $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Sprit $change gegenüber deinem üblichen Fahren (Verkehr & Tempo dieser Fahrt)';
  }

  @override
  String get partOrderButton => 'Bestellen';

  @override
  String partOrderTitle(String part) {
    return '$part bestellen';
  }

  @override
  String get partOrderTestingNotice =>
      'Diese Funktion wird noch getestet. Es wird keine echte Bestellung aufgegeben und nichts berechnet.';

  @override
  String get partOrderCod => 'Per Nachnahme';

  @override
  String get partOrderName => 'Dein Name';

  @override
  String get partOrderPhone => 'Telefonnummer';

  @override
  String get partOrderAddress => 'Lieferadresse';

  @override
  String get partOrderQuantity => 'Menge';

  @override
  String get partOrderRequired => 'Pflichtfeld';

  @override
  String get partOrderPlace => 'Testbestellung aufgeben';

  @override
  String get partOrderPlacedTitle => 'Testbestellung erfasst';

  @override
  String get partOrderPlacedBody =>
      'Diese Funktion wird noch getestet. Es wurde nichts bestellt und nichts berechnet.';

  @override
  String get noOtherRidersYet => 'Noch keine anderen Fahrer.';

  @override
  String get loadMore => 'Mehr laden';

  @override
  String get loadOlderMessages => 'Ältere Nachrichten laden';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min gefahren';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nicht selbst aufgezeichnet',
      one: '1 nicht selbst aufgezeichnet',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Heute';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrten',
      one: '1 Fahrt',
      zero: 'Noch keine Fahrten',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min gefahren · $jamMinutes min im Verkehr gestanden';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Davon $count Fahrten nicht selbst aufgezeichnet',
      one: 'Davon 1 Fahrt nicht selbst aufgezeichnet',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'Erkannte Fahrten stehen in deiner Fahrtenliste';

  @override
  String get autoDetectedBadge => 'Auto-erkannt';

  @override
  String get autoDetectedReportHint =>
      'Automatisch erkannte Fahrt. Tippe, um ein Problem damit zu melden.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Hartes Bremsen $rate/100 km · −$pct %';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Staubige oder nasse Straßen · −$pct %';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Stop-and-go $share % · −$pct %';
  }

  @override
  String adaptedTo(String km) {
    return 'An deine Fahrweise angepasst: alle $km';
  }

  @override
  String get addCustomCheck => 'Eigenen Punkt hinzufügen';

  @override
  String get advanceWarning => 'Vorwarnung';

  @override
  String get advanceWarningHelper =>
      'Ab wann „Bald fällig“ gilt. Leer lassen für den Standardwert.';

  @override
  String get allGoodNothingDue => 'Alles gut, nichts fällig';

  @override
  String allGoodUntil(String date) {
    return 'Alles gut bis ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'bei $km';
  }

  @override
  String get bundleBrakeService => 'Bremsenservice';

  @override
  String get bundleChainCare => 'Kettenpflege';

  @override
  String get bundleGeneralService => 'Allgemeiner Service';

  @override
  String get bundleOilChange => 'Ölwechsel';

  @override
  String get checkNotTracked =>
      'Wird nicht überwacht. Schalte den Punkt unter „Punkte anpassen“ ein, um erinnert zu werden.';

  @override
  String comingUpNextDays(int days) {
    return 'Steht an · nächste $days Tage';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'pro $unit, alles drin';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Erste $first → letzte $latest · Schnitt $avg';
  }

  @override
  String get countingFromBaseline => 'Gezählt ab: ';

  @override
  String get customCheckName => 'Name des Punkts';

  @override
  String get customChecksSection => 'Deine eigenen Punkte';

  @override
  String daysShort(int days) {
    return '$days T';
  }

  @override
  String get daysUnit => 'Tage';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Das löscht alle $count Einträge dieses Servicetermins, hier und in der Cloud.',
      one: 'Das löscht den Eintrag hier und in der Cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Servicetermin löschen?';

  @override
  String get doneIt => 'Erledigt';

  @override
  String dueInDays(int days) {
    return 'in ~$days Tagen';
  }

  @override
  String get dueOverdue => 'überfällig';

  @override
  String get dueToday => 'heute fällig';

  @override
  String get dueTomorrow => 'morgen';

  @override
  String get editInterval => 'Intervall ändern';

  @override
  String get editVisitTitle => 'Servicetermin bearbeiten';

  @override
  String everyNDays(int days) {
    return 'alle $days Tage';
  }

  @override
  String get exportFailed =>
      'Der Servicenachweis konnte nicht erstellt werden. Versuch es noch mal.';

  @override
  String get exportNothingYet =>
      'Trag zuerst einen Service ein. Es gibt noch nichts zu exportieren.';

  @override
  String get exportServiceRecord => 'Servicenachweis exportieren';

  @override
  String get exportServiceRecordSubtitle =>
      'Ein PDF mit allen Terminen und Belegen, für Käufer oder deine Werkstatt';

  @override
  String freeServiceN(int n) {
    return 'Gratis-Service Nr. $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Gratis-Services in der Garantie:',
      one: '1 Gratis-Service in der Garantie:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galerie';

  @override
  String groupAllGood(int count) {
    return 'Alles gut · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Steht an · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Braucht Aufmerksamkeit · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Bitte prüfen · $count';
  }

  @override
  String get intervalDaysLabel => 'Oder alle (Tage)';

  @override
  String get intervalNeedKmOrDays =>
      'Gib eine Strecke, eine Anzahl Tage oder beides ein';

  @override
  String get intervalSection => 'Intervall';

  @override
  String get intervalSourceTemplate => 'Aus dem Serviceplan deines Bikes';

  @override
  String get intervalSourceUser => 'Von dir festgelegt';

  @override
  String get intervalWhicheverFirst =>
      'Fällig, sobald eins davon erreicht ist.';

  @override
  String get itemHistory => 'Historie';

  @override
  String lastServiceLine(String details) {
    return 'Zuletzt: $details';
  }

  @override
  String get lastServicedLabel => 'Zuletzt gemacht: ';

  @override
  String limitsByDate(String date) {
    return 'bis $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km oder $date, was zuerst kommt';
  }

  @override
  String get logItNow => 'Jetzt eintragen';

  @override
  String get logVisitTitle => 'Servicetermin eintragen';

  @override
  String get maintAdaptSubtitle =>
      'Verkürzt Intervalle bei Stop-and-go, hartem Bremsen und schlechten Straßen';

  @override
  String get maintAdaptTitle => 'An meine Fahrweise anpassen';

  @override
  String maintAlertDueSoon(String item) {
    return '$item bald fällig';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item ist überfällig';
  }

  @override
  String get maintDueToday => 'Heute fällig';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'noch $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'noch $km oder $days Tage, was zuerst kommt';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'War vor $days Tagen fällig',
      one: 'War gestern fällig',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km drüber';
  }

  @override
  String get maintRemindersSubtitle =>
      'Sag mir Bescheid, wenn etwas fällig ist und bevor Papiere ablaufen';

  @override
  String get maintRemindersTitle => 'Wartungserinnerungen';

  @override
  String get maintScheduleNotSet =>
      'Nicht eingerichtet. Tippe, um den Serviceplan deines Bikes zu wählen';

  @override
  String get maintScheduleTitle => 'Serviceplan & Fahrbedingungen';

  @override
  String get maintUnknownStatus =>
      'Noch nicht bekannt. Gib an, wann es zuletzt gemacht wurde';

  @override
  String get markFixed => 'Behoben';

  @override
  String get moneyTitle => 'Laufende Kosten';

  @override
  String nextDueLine(String item, String when) {
    return 'Als Nächstes: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Als Nächstes dran: $item';
  }

  @override
  String get notSure => 'Nicht sicher';

  @override
  String get notifChannelMaintenance => 'Wartung';

  @override
  String get notifChannelMaintenanceDesc =>
      'Service-Erinnerungen und ablaufende Papiere';

  @override
  String get odometerAtThatTime => 'Kilometerstand zu dem Zeitpunkt';

  @override
  String get oilBrandLabel => 'Verwendetes Öl';

  @override
  String get oilDetails => 'Motoröl';

  @override
  String get oilGradeFull => 'Vollsynthetisch';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Etwa alle $km $unit oder $days Tage wechseln';
  }

  @override
  String get oilGradeMineral => 'Mineralisch';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Nächster Ölwechsel in $km $unit oder $days Tagen';
  }

  @override
  String get oilGradeSemi => 'Teilsynthetisch';

  @override
  String get oneOffJob => 'Etwas anderes (einmalig)';

  @override
  String get orJoiner => ' oder ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc: abgelaufen';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc: läuft in $days Tagen ab';
  }

  @override
  String get paperworkDrivingLicence => 'Führerschein';

  @override
  String get paperworkEmpty =>
      'Trag Kfz-Steuer, Versicherung und andere Papiere ein, dann wirst du erinnert, bevor sie ablaufen.';

  @override
  String get paperworkEmptyAbroad =>
      'Trag Kfz-Steuer, Versicherung und andere Papiere ein, dann wirst du erinnert, bevor sie ablaufen.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Abgelaufen am $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Läuft am $date ab · noch $days Tage';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Läuft am $date ab';
  }

  @override
  String get paperworkFitness => 'HU (TÜV)';

  @override
  String get paperworkInspection => 'HU (TÜV)';

  @override
  String get paperworkInsurance => 'Versicherung';

  @override
  String get paperworkPickExpiry => 'Ablaufdatum wählen';

  @override
  String get paperworkRegistration => 'Zulassung';

  @override
  String get paperworkRoadTax => 'Kfz-Steuer';

  @override
  String get paperworkTaxToken => 'Kfz-Steuer';

  @override
  String get paperworkTitle => 'Papiere';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Service $maint + Sprit $fuel';
  }

  @override
  String get pickDateOptional => 'Datum (optional)';

  @override
  String get precheckAllGood => 'Alles gut';

  @override
  String get precheckChain => 'Kette';

  @override
  String get precheckChainHint =>
      'Etwa 2–3 cm Durchhang, geschmiert, keine steifen Stellen';

  @override
  String get precheckControls => 'Bedienung';

  @override
  String get precheckControlsHint =>
      'Bremsen, Kupplung, Gas und Züge laufen sauber';

  @override
  String get precheckInstructions =>
      'Geh einmal ums Bike und tippe an, was nicht stimmt. Dauert etwa 30 Sekunden.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Im Schnellcheck gemeldet · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Zuletzt vor $days Tagen gecheckt',
      one: 'Zuletzt gestern gecheckt',
      zero: 'Heute gecheckt',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Licht';

  @override
  String get precheckLightsHint =>
      'Scheinwerfer, Rücklicht, Bremslicht, Blinker, Hupe';

  @override
  String get precheckNeedsWork => 'Braucht Aufmerksamkeit';

  @override
  String get precheckNever => 'Einmal pro Woche 30 Sekunden ums Bike';

  @override
  String get precheckOil => 'Öl & Flüssigkeiten';

  @override
  String get precheckOilHint =>
      'Ölstand im Schauglas, nichts undicht, Bremsflüssigkeit über MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Probleme speichern',
      one: '1 Problem speichern',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Ständer';

  @override
  String get precheckStandsHint => 'Seiten- und Hauptständer federn zurück';

  @override
  String get precheckTires => 'Reifen & Räder';

  @override
  String get precheckTiresHint => 'Druck, Profil, keine Schnitte oder Beulen';

  @override
  String get precheckTitle => 'Schnellcheck';

  @override
  String projectedDue(String date, String when) {
    return 'Voraussichtlich: $date ($when)';
  }

  @override
  String get quickPicks => 'Schnellauswahl';

  @override
  String get receiptLabel => 'Beleg';

  @override
  String get receiptPickFailed =>
      'Dieses Foto konnte nicht hinzugefügt werden.';

  @override
  String get remindMeLater => 'Später erinnern';

  @override
  String get removeCheck => 'Punkt entfernen';

  @override
  String get ridingProfileNormal => 'Meist befestigte Straßen';

  @override
  String get ridingProfileNormalHelper =>
      'Stadt und Landstraße auf ordentlichem Belag.';

  @override
  String get ridingProfileSevere => 'Staubige, nasse oder kaputte Straßen';

  @override
  String get ridingProfileSevereHelper =>
      'Baustellenstaub, überflutete Straßen, holprige Dorfstraßen. Luftfilter und Kette sind früher fällig.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'noch $days Tage',
      one: 'noch 1 Tag',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'noch $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'noch $km oder $days Tage';
  }

  @override
  String rowOverBy(String km) {
    return '$km drüber';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tage drüber',
      one: '1 Tag drüber',
      zero: 'Heute fällig',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Termin speichern · $count Punkte';
  }

  @override
  String get scheduleApproximate => 'Ungefähr';

  @override
  String get scheduleVerified => 'Aus dem Handbuch';

  @override
  String get serviceRecordColCost => 'Kosten';

  @override
  String get serviceRecordColDate => 'Datum';

  @override
  String get serviceRecordColOdometer => 'Km-Stand';

  @override
  String get serviceRecordColShop => 'Werkstatt';

  @override
  String get serviceRecordColWork => 'Arbeiten';

  @override
  String get serviceRecordFooter =>
      'Mit ThrottleIQ aus den eigenen Einträgen des Besitzers erstellt';

  @override
  String serviceRecordGenerated(String date) {
    return 'Erstellt am $date';
  }

  @override
  String get serviceRecordTitle => 'Servicenachweis';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Termine',
      one: '1 Termin',
    );
    return '$_temp0 · $total insgesamt';
  }

  @override
  String get serviceVisit => 'Servicetermin';

  @override
  String get setLastDone => 'Letztes Mal angeben';

  @override
  String get setLastDoneHelper =>
      'Ungefähr reicht. Ab da startet nur der Countdown.';

  @override
  String setLastDoneTitle(String item) {
    return '$item: Wann zuletzt gemacht?';
  }

  @override
  String get setupCardBody =>
      'Wähle den Serviceplan deines Bikes und gib an, wann das Öl zuletzt gewechselt wurde, dann stimmen alle Fälligkeiten.';

  @override
  String get setupCardTitle => 'Wartung einrichten';

  @override
  String get setupLastOilQuestion => 'Wann war der letzte Ölwechsel?';

  @override
  String get setupOilLabel => 'Motoröl';

  @override
  String get setupOilUnknown => 'Weiß ich nicht';

  @override
  String get setupOthersSame =>
      'Alles andere wurde bei dem Service auch gemacht';

  @override
  String get setupResetIntervals =>
      'Intervalle dieses Plans für alle Punkte nehmen';

  @override
  String get setupResetIntervalsHelper =>
      'Ersetzt Intervalle, die du geändert hast. Aus: deine Änderungen bleiben.';

  @override
  String get setupRoadsLabel => 'Deine Straßen';

  @override
  String get setupSave => 'Speichern und Wartung anzeigen';

  @override
  String get setupScheduleLabel => 'Serviceplan';

  @override
  String get setupTelemetryNote =>
      'Verkehr und Bremsen werden aus deinen Fahrten ermittelt. Das kannst du in den Einstellungen ausschalten.';

  @override
  String get setupTitle => 'Wartung einrichten';

  @override
  String get shopKindAuthorized => 'Vertragswerkstatt';

  @override
  String get shopKindLocal => 'Freie Werkstatt';

  @override
  String get shopKindSelf => 'Selbst gemacht';

  @override
  String get shopNameHint => 'z. B. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Wo';

  @override
  String get showAllItems => 'Alle Punkte anzeigen';

  @override
  String showMoreVisits(int count) {
    return '$count weitere anzeigen';
  }

  @override
  String get showTrackedOnly => 'Nur überwachte anzeigen';

  @override
  String snoozedFor(int days) {
    return 'OK, kommt in $days Tagen wieder.';
  }

  @override
  String get spendOil => 'Motoröl & Filter';

  @override
  String get spendParts => 'Andere Teile & Arbeiten';

  @override
  String get spendVisits => 'Service (nicht aufgeschlüsselt)';

  @override
  String get spentLast12Months => 'in den letzten 12 Monaten ausgegeben';

  @override
  String get statusUnknown => 'Unbekannt';

  @override
  String get today => 'Heute';

  @override
  String get undo => 'Rückgängig';

  @override
  String get upNext => 'Als Nächstes';

  @override
  String get visitDetails => 'Details zum Termin';

  @override
  String get visitPickSomething =>
      'Hake mindestens eine Sache ab, die gemacht wurde.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte eingetragen',
      one: '1 Punkt eingetragen',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Rechnungsbetrag (optional)';

  @override
  String get visitUpdated => 'Termin aktualisiert';

  @override
  String get warnDaysBefore => 'Tage vorher';

  @override
  String warnKmBefore(String unit) {
    return '$unit vorher';
  }

  @override
  String get whatWasDone => 'Was gemacht wurde';

  @override
  String get odometerPhotoHelper =>
      'Tipp den Stand ein, der auf deinem Foto zu sehen ist.';

  @override
  String get forumPulse => 'Neues';

  @override
  String get forumHubs => 'Boards';

  @override
  String get pulseFilterAll => 'Alle';

  @override
  String get pulseFilterMyBikes => 'Meine Bikes';

  @override
  String get pulseFilterHelp => 'Hilfe & Lösungen';

  @override
  String get pulseFilterDiy => 'DIY-Anleitungen';

  @override
  String get pulseFilterMostVoted => 'Meiste Stimmen';

  @override
  String get pulseFilterSaved => 'Gespeichert';

  @override
  String get pulseEmptyTitle => 'An deiner Boxenmauer ist es ruhig';

  @override
  String get pulseEmptyBody =>
      'Folge ein paar Boards oder füge dein Bike in der Garage hinzu, dann landen die neuesten Diskussionen hier.';

  @override
  String get pulseExploreHubs => 'Boards entdecken';

  @override
  String get pulseNoPostsYet =>
      'Noch keine Diskussionen in deinen Boards. Fang eine an!';

  @override
  String get pulseNoMatches => 'Noch keine Beiträge zu diesem Filter.';

  @override
  String get pulseNoSaved =>
      'Tippe bei einem Beitrag auf das Lesezeichen, um ihn hier zu speichern.';

  @override
  String get savePost => 'Beitrag speichern';

  @override
  String get unsavePost => 'Aus Gespeichert entfernen';

  @override
  String get searchForumsHint => 'Foren, Marken, Fahrer suchen';

  @override
  String get startDiscussion => 'Diskussion starten';

  @override
  String get createRiderClub => 'Club gründen';

  @override
  String get yourGarageHubs => 'Deine Garage';

  @override
  String get garageHubEmpty =>
      'Füge dein Bike in der Garage hinzu, um die Diskussionen zu Fehlersuche und Tuning freizuschalten, die nur Besitzer sehen.';

  @override
  String get openGarage => 'Garage öffnen';

  @override
  String get askOwners => 'Besitzer fragen';

  @override
  String get browseModelBoard => 'Board ansehen';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Threads',
      one: '1 Thread',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Marken-Fahrerlager';

  @override
  String get openPaddock => 'Ins Fahrerlager';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Fahrer',
      one: '1 Fahrer',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Themenboards';

  @override
  String get communityClubs => 'Fahrerclubs';

  @override
  String get clubMaintainerBadge => 'Moderator';

  @override
  String get boardWrenchBench => 'Die Werkbank';

  @override
  String get boardWrenchBenchBlurb => 'Wartung, Service, selbst schrauben';

  @override
  String get boardSparkPlug => 'Zündkerzen-Ecke';

  @override
  String get boardSparkPlugBlurb => 'Elektrik, Batterie, ECU-Tuning';

  @override
  String get boardApexLab => 'Kurvenlabor';

  @override
  String get boardApexLabBlurb => 'Fahrtechnik, Trackdays, Kurven';

  @override
  String get boardTwoStroke => 'Zweitakt-Fahne';

  @override
  String get boardTwoStrokeBlurb => 'Klassische Zweitakter, Vergaser, Gemisch';

  @override
  String get boardEngineRebuild => 'Motorrevision';

  @override
  String get boardEngineRebuildBlurb => 'Zylinder, Kurbeltrieb, Bearbeitung';

  @override
  String get boardOilReviews => 'Öl im Test';

  @override
  String get boardOilReviewsBlurb => 'Motoröl, Sorten, Wechselintervalle';

  @override
  String get boardDirtTrails => 'Dreck & Trails';

  @override
  String get boardDirtTrailsBlurb => 'Offroad-Bikes und Trailfahren';

  @override
  String get boardMileageLab => 'Sparlabor';

  @override
  String get boardMileageLabBlurb => 'Spritspartipps und echte Werte';

  @override
  String openBrandForumNamed(String brand) {
    return 'Markenforum „$brand“ öffnen';
  }

  @override
  String get forumPostTypeLabel => 'Art des Beitrags';

  @override
  String get forumPostTypeTroubleshoot => 'Fehlersuche';

  @override
  String get forumPostTypeDiyGuide => 'DIY-Anleitung';

  @override
  String get forumPostTypeGearReview => 'Ausrüstungstest';

  @override
  String get forumPostTypeGeneral => 'Allgemein';

  @override
  String get forumTagSolved => 'Gelöst';

  @override
  String get forumTagHelpNeeded => 'Hilfe gesucht';

  @override
  String get forumTagGuide => 'Anleitung';

  @override
  String get forumTagGear => 'Ausrüstung';

  @override
  String get forumAttachMyBike => 'Mein Bike im Beitrag zeigen';

  @override
  String get forumNoBikeToAttach =>
      'Füge in der Garage ein Bike hinzu, um es in deinen Beiträgen zu zeigen.';

  @override
  String get forumAttachmentRide => 'Fahrtübersicht';

  @override
  String get forumAttachmentMaintenance => 'Wartungsbuch';

  @override
  String get forumRemoveAttachment => 'Anhang entfernen';

  @override
  String attachmentSharedFrom(String name) {
    return 'Geteilt aus dem eigenen Wartungsbuch von $name.';
  }

  @override
  String get forumAcceptedSolution => 'Akzeptierte Lösung';

  @override
  String get forumAcceptSolution => 'Als Lösung akzeptieren';

  @override
  String get forumUnacceptSolution => 'Als Lösung entfernen';

  @override
  String get forumMarkSolved => 'Als gelöst markieren';

  @override
  String get forumReopen => 'Wieder öffnen';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Die Lösung konnte nicht aktualisiert werden: $e';
  }

  @override
  String get shareToForum => 'Im Forum teilen';

  @override
  String rideAttachmentTitle(String date) {
    return 'Fahrt am $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Fotos hinzufügen ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Beiträge',
      one: '1 Beitrag',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Fotos konnten nicht hochgeladen werden: $e';
  }

  @override
  String get chatTyping => 'schreibt…';

  @override
  String get signOutFailed =>
      'Abmelden fehlgeschlagen. Bitte versuch es noch mal.';

  @override
  String get deleteAccountFailed =>
      'Dein Konto konnte nicht gelöscht werden. Bitte versuch es noch mal.';

  @override
  String get deleteAccountOffline =>
      'Keine Verbindung. Prüfe dein Internet und versuch es noch mal.';

  @override
  String get updateRequiredTitle => 'Update nötig';

  @override
  String get updateRequiredBody =>
      'Diese Version von ThrottleIQ funktioniert nicht mehr mit dem Server. Installiere die neueste Version, um die App weiter zu nutzen.';

  @override
  String get updateRequiredAction => 'Neueste Version holen';

  @override
  String get updateRequiredPlayAction => 'Bei Google Play aktualisieren';

  @override
  String get updateRequiredExportRides => 'Meine Fahrten exportieren';

  @override
  String get updateRequiredNoRidesToExport =>
      'Auf diesem Handy gibt es keine Fahrten zum Exportieren.';

  @override
  String get sideloadBlockedTitle => 'Installiere ThrottleIQ über Google Play';

  @override
  String get sideloadBlockedBody =>
      'Diese Kopie von ThrottleIQ wurde nicht über Google Play installiert (zum Beispiel eine heruntergeladene oder selbst gebaute APK) und kann sich daher nicht mit dem Server verbinden. Installiere die App über Google Play oder schau dich im Demomodus um.';

  @override
  String get sideloadBlockedPlayAction => 'Play Store öffnen';

  @override
  String get sideloadBlockedTesting =>
      'Google Play ist auf deinem Gerät nicht verfügbar? Schreib uns auf WhatsApp (01327045005), wir helfen dir.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Auf WhatsApp schreiben';

  @override
  String get sideloadBlockedDemoAction => 'Demomodus testen';

  @override
  String get reauthRequiredTitle => 'Bestätige, dass du es bist';

  @override
  String get reauthRequiredBody =>
      'Bestätige zu deiner Sicherheit dein Passwort, um dein Konto zu löschen.';

  @override
  String get reauthWrongPassword => 'Das Passwort ist falsch.';

  @override
  String get reauthFailed =>
      'Deine Identität konnte nicht bestätigt werden. Das Konto wurde nicht gelöscht.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Auch löschen (optional):';

  @override
  String get archiveOptSharedRides => 'Geteilte Fahrten';

  @override
  String get archiveOptSharedRidesHint =>
      'Entfernt die Fahrten dieses Bikes aus dem Community-Feed.';

  @override
  String get archiveOptMiles => 'Berechnete Kilometer';

  @override
  String get archiveOptMilesHint =>
      'Setzt Strecke und Fahrtenzähler dieses Bikes zurück. Die Fahrten bleiben in deinem Verlauf.';

  @override
  String get archiveOptServiceLogs => 'Serviceeinträge';

  @override
  String get archiveOptServiceLogsHint =>
      'Löscht die Wartungshistorie dieses Bikes.';

  @override
  String get archiveOptPhotos => 'Fotos';

  @override
  String get archiveOptPhotosHint =>
      'Entfernt das Bike-Foto und die Servicebelege.';

  @override
  String get archiveBikeConfirm => 'Bike archivieren';

  @override
  String get bikeArchivedTitle => 'Bike archiviert';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike ist archiviert. Am $date, also in drei Monaten, werden das Bike und alle seine Fahrten und Einträge endgültig gelöscht. Bis dahin kannst du es wiederherstellen, eine Kopie seiner Daten herunterladen oder es sofort löschen.';
  }

  @override
  String get downloadLocalCopy => 'Lokale Kopie herunterladen';

  @override
  String get deleteNowAction => 'Jetzt löschen';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days Tagen',
      one: '1 Tag',
      zero: 'weniger als einem Tag',
    );
    return 'Wird gelöscht in $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Die geteilten Fahrten konnten nicht entfernt werden, deshalb wurde das Bike nicht archiviert. Prüfe deine Verbindung und versuch es noch mal.';

  @override
  String get badgeHowToEarn => 'So holst du es dir';

  @override
  String badgeEarnedOn(String date) {
    return 'Geholt am $date';
  }

  @override
  String get badgeEarnedStatus => 'Geholt';

  @override
  String get badgeLockedStatus => 'Gesperrt';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'noch $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Teilen';

  @override
  String badgeShareText(String badge) {
    return 'Ich habe auf ThrottleIQ das Abzeichen „$badge“ geholt.';
  }

  @override
  String get badgeViewDetails => 'Für Details tippen';

  @override
  String tourStepCounter(int current, int total) {
    return 'Schritt $current von $total';
  }

  @override
  String get tourBack => 'Zurück';

  @override
  String get tourNext => 'Weiter';

  @override
  String get tourFinish => 'Losfahren';

  @override
  String get tourShowMeLive => 'Bildschirm zeigen';

  @override
  String get tourRecordTitle => 'Bereit? Los geht\'s';

  @override
  String get tourRecordSubtitle =>
      'Der Tab „Aufnahme“ ist deine Basis: Bike wählen, Solo oder Gruppe, und los.';

  @override
  String get tourRecordBikeTitle => 'Dein aktives Bike';

  @override
  String get tourRecordBikeBody =>
      'Diese Fahrt zählt für das Bike auf der Karte ganz oben. Tippe darauf, um das Bike zu wechseln.';

  @override
  String get tourRecordModeTitle => 'Solo oder Gruppe';

  @override
  String get tourRecordModeBody =>
      'Fahr solo oder starte eine Gruppenfahrt und lade Freunde ein oder teile einen Code zum Beitreten.';

  @override
  String get tourRecordStartTitle => 'Zum Starten halten';

  @override
  String get tourRecordStartBody =>
      'Halte den Startring gedrückt, so startet nie aus Versehen eine Fahrt.';

  @override
  String get tourCockpitTitle => 'Dein Live-Cockpit';

  @override
  String get tourCockpitSubtitle =>
      'Sobald du startest, übernimmt ein Cockpit, das du mit einem Blick ablesen kannst.';

  @override
  String get tourCockpitLocation => 'Aufnahme › Fahrt starten';

  @override
  String get tourCockpitGaugesTitle => 'Tempo auf einen Blick';

  @override
  String get tourCockpitGaugesBody =>
      'Tempo live und groß, dazu Strecke und Durchschnittstempo, gut lesbar aus der Lenkerhalterung. Pausieren, fortsetzen oder beenden geht jederzeit.';

  @override
  String get tourCockpitShareTitle => 'Teile deinen Live-Standort';

  @override
  String get tourCockpitShareBody =>
      'Schick deiner Familie einen Live-Link, damit sie deine Fahrt verfolgen kann. Er endet mit der Fahrt.';

  @override
  String get tourCockpitSafetyTitle => 'Warnungen beim Fahren';

  @override
  String get tourCockpitSafetyBody =>
      'Du wirst bei zu hohem Tempo, hartem Bremsen und Müdigkeit gewarnt. ThrottleIQ erkennt noch keine Unfälle und kontaktiert auch niemanden für dich.';

  @override
  String get tourAutoTitle => 'Auto-Tracking';

  @override
  String get tourAutoSubtitle =>
      'Start vergessen? ThrottleIQ kann deine Fahrten bemerken und für dich aufzeichnen.';

  @override
  String get tourAutoLocation => 'Garage › Einstellungen';

  @override
  String get tourAutoDetectTitle => 'Einmal einschalten';

  @override
  String get tourAutoDetectBody =>
      'Schalte „Fahrten automatisch erkennen“ in den Einstellungen ein, dann startet die Aufzeichnung von selbst, wenn du losfährst.';

  @override
  String get tourAutoFilterTitle => 'Lässt kurze Wege weg';

  @override
  String get tourAutoFilterBody =>
      'Fußwege und sehr kurze Strecken werden übersprungen. Eine Fahrt mit Bus oder Auto kann trotzdem aufgezeichnet werden: Lösch sie, dann wird ihre Strecke wieder von deinem Bike abgezogen.';

  @override
  String get tourAutoHistoryTitle => 'Erkannte Fahrten prüfen';

  @override
  String get tourAutoHistoryBody =>
      'Erkannte Fahrten erscheinen in deiner Fahrtenliste. Öffne eine, um sie zu prüfen oder zu löschen.';

  @override
  String get tourRidesTitle => 'Dein Fahren in Zahlen';

  @override
  String get tourRidesSubtitle =>
      'Der Tab „Fahrten“ macht aus jeder Fahrt Trends, einen Score und Abzeichen.';

  @override
  String get tourRidesScoreTitle => 'Score und Fahrerrang';

  @override
  String get tourRidesScoreBody =>
      'Dein Score zeigt, wie sanft du fährst. Dein Rang wächst mit der Strecke, die du fährst.';

  @override
  String get tourRidesChartsTitle => 'Trenddiagramme';

  @override
  String get tourRidesChartsBody =>
      'Öffne den Tab „Analyse“ für Strecke und Tempo im Zeitverlauf. Unter „Verlauf“ kannst du „Alle Fahrten“ öffnen, sie sortieren und zu jeder Fahrt die Übersicht ansehen.';

  @override
  String get tourRidesBadgesTitle => 'Abzeichen';

  @override
  String get tourRidesBadgesBody =>
      'Tippe neben „Deine Reise“ auf dein Foto, um dein Profil zu öffnen. Dort sind deine Abzeichen. Tippe auf eins, um zu sehen, was du dafür tun musst.';

  @override
  String get tourGarageTitle => 'Deine Garage';

  @override
  String get tourGarageSubtitle =>
      'Alle deine Bikes, jedes mit eigenen Fahrten, eigener Strecke und eigener Servicehistorie.';

  @override
  String get tourGarageActiveTitle => 'Aktives Bike festlegen';

  @override
  String get tourGarageActiveBody =>
      'Neue Fahrten und Kilometer zählen für das aktive Bike. Du kannst es jederzeit wechseln.';

  @override
  String get tourGarageDetailTitle => 'Die Seite deines Bikes';

  @override
  String get tourGarageDetailBody =>
      'Tippe auf ein Bike, um seine Wartungsseite zu öffnen: Wartungspunkte, Sprit und Fahrten. Foto und Daten änderst du über das Menü ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Alte Bikes archivieren';

  @override
  String get tourGarageArchiveBody =>
      'Bike verkauft? Archivier es. Es bleibt 90 Tage unter „Archivierte Bikes“, und bis dahin kannst du es wiederherstellen.';

  @override
  String get tourMaintenanceTitle => 'Wartung nach Plan';

  @override
  String get tourMaintenanceSubtitle =>
      'Service-Erinnerungen nach den Kilometern, die du wirklich fährst.';

  @override
  String get tourMaintenanceLocation => 'Garage › Wartung';

  @override
  String get tourMaintenanceDueTitle => 'Sofort sehen, was fällig ist';

  @override
  String get tourMaintenanceDueBody =>
      'Öl, Kette, Bremsen und mehr, jeweils mit farbigem Countdown bis zum nächsten Service.';

  @override
  String get tourMaintenanceOdoTitle => 'Km-Stand abgleichen';

  @override
  String get tourMaintenanceOdoBody =>
      'Gib ab und zu den echten Kilometerstand deines Bikes ein, damit jeder Countdown stimmt.';

  @override
  String get tourMaintenanceLogTitle => 'Service eintragen';

  @override
  String get tourMaintenanceLogBody =>
      'Trag ein, was gemacht wurde, und der Countdown startet neu.';

  @override
  String get tourPlacesTitle => 'Orte für Fahrer';

  @override
  String get tourPlacesSubtitle =>
      'Tankstellen, Werkstätten, Teile und Treffpunkte in deiner Nähe, auf der Karte oder als Liste.';

  @override
  String get tourPlacesMapTitle => 'Karte und Filter';

  @override
  String get tourPlacesMapBody =>
      'Filtere nach Kategorie, wechsle zwischen Karte und Liste und lass dir den Weg zu jedem Ort zeigen.';

  @override
  String get tourPlacesSavedTitle => 'Gespeicherte Orte';

  @override
  String get tourPlacesSavedBody =>
      'Tippe neben „Alle“ auf „Gespeichert“, um die Orte zu sehen, die du dir gemerkt hast. Sie funktionieren offline.';

  @override
  String get tourPlacesAddTitle => 'Ort hinzufügen';

  @override
  String get tourPlacesAddBody =>
      'Du kennst eine gute Werkstatt? Trag sie ein und bewerte Orte, um anderen Fahrern zu helfen.';

  @override
  String get tourSocialTitle => 'Zusammen fahren';

  @override
  String get tourSocialSubtitle =>
      'Fahrten teilen, Fahrer finden und über Bikes reden, alles an einem Ort.';

  @override
  String get tourSocialFeedTitle => 'Feed und Leute';

  @override
  String get tourSocialFeedBody =>
      'Sieh dir geteilte Fahrten an, finde Fahrer zum Folgen und schreib ihnen direkt.';

  @override
  String get tourSocialForumsTitle => 'Foren';

  @override
  String get tourSocialForumsBody =>
      'Foren zu einzelnen Modellen für Umbauten, Probleme und Treffen.';

  @override
  String get tourSocialGroupTitle => 'Gruppenfahrten';

  @override
  String get tourSocialGroupBody =>
      'Fahrt als Gruppe auf einer Live-Karte, mit Gruppenfunk an alle.';

  @override
  String get tourProfileTitle => 'Dein Fahrerprofil';

  @override
  String get tourProfileSubtitle =>
      'Deine öffentliche Seite: Statistik, Garage, Follower und wem du folgst.';

  @override
  String get tourProfileLocation => 'Garage › Profil ansehen';

  @override
  String get tourProfileQrTitle => 'Per QR folgen';

  @override
  String get tourProfileQrBody =>
      'Zeig deinen QR-Code, damit dir ein Kumpel mit einem Scan folgen kann, oder scanne seinen.';

  @override
  String get tourProfilePrivacyTitle => 'Du bestimmst, wer was sieht';

  @override
  String get tourProfilePrivacyBody =>
      'Unter „Profil bearbeiten“ legst du fest, wer dein Profil und deine Bikes sehen kann.';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR-Notfallkarte';

  @override
  String get tourProfileSafeQrBody =>
      'Richte in den Einstellungen eine scanbare Karte mit Blutgruppe und Notfallkontakten für Ersthelfer ein.';

  @override
  String get tourForumsFindTitle => 'Finde das Forum zu deinem Bike';

  @override
  String get tourForumsFindBody =>
      'Neueste Beiträge stehen oben. Scroll etwas weiter zum Forum deines Bikes, zu Marken und Themenboards, oder such nach Bike oder Thema.';

  @override
  String get tourForumsAskTitle => 'Fragen und antworten';

  @override
  String get tourForumsAskBody =>
      'Tippe auf „Posten“, um nach einem Problem zu fragen oder eine DIY-Anleitung oder einen Ausrüstungstest zu teilen. Die Antwort, die geholfen hat, wird als Lösung markiert.';

  @override
  String get tourForumsBikeTitle => 'Zeig dein Bike';

  @override
  String get tourForumsBikeBody =>
      'Häng dein Bike oder ein Wartungsbuch an einen Beitrag, damit andere genau wissen, was du fährst.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Alle deine Bikes, jedes mit eigenem Kilometerstand und eigener Servicehistorie.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Die Wartung öffnet sich beim aktiven Bike. Du kannst es jederzeit wechseln.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Tippe auf ein Bike, um seine Wartungsseite zu öffnen: Wartungspunkte und Sprit. Foto und Daten änderst du über das Menü ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Deine öffentliche Seite: Statistik und Garage.';

  @override
  String get fuelTitle => 'Sprit';

  @override
  String get fuelLogTitle => 'Tankbuch';

  @override
  String get fuelAddTitle => 'Tankstopp eintragen';

  @override
  String get fuelEditTitle => 'Tankstopp bearbeiten';

  @override
  String get fuelLitersLabel => 'Liter';

  @override
  String get fuelGallonsLabel => 'Gallonen';

  @override
  String get fuelKmAgoLabel => 'Vor wie vielen km getankt? (optional)';

  @override
  String get fuelMilesAgoLabel => 'Vor wie vielen Meilen getankt? (optional)';

  @override
  String get fuelKmAgoHint =>
      'Eintragen vergessen? Gib die seitdem gefahrenen km ein, dann wird der Kilometerstand zurückgerechnet.';

  @override
  String get fuelMilesAgoHint =>
      'Eintragen vergessen? Gib die seitdem gefahrenen Meilen ein, dann wird der Meilenstand zurückgerechnet.';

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
    return '$item in $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item seit $when überfällig';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item jetzt fällig';
  }

  @override
  String get widgetServiceFallback => 'Service';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tagen',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Noch keine Daten';

  @override
  String get widgetNoServiceData => 'Noch keine Servicedaten';

  @override
  String get widgetNoBike => 'Noch kein Bike';

  @override
  String get widgetNoFuelData => 'Noch kein Tankstopp';

  @override
  String widgetStreakDays(int count) {
    return 'Serie: $count T';
  }

  @override
  String get fuelTotalCostLabel => 'Gesamtpreis';

  @override
  String get fuelPricePerLiterLabel => 'Preis pro Liter';

  @override
  String get fuelPriceHint =>
      'Gib zwei der drei Werte ein: Liter, Gesamtpreis, Preis pro Liter. Der dritte wird berechnet.';

  @override
  String get fuelPriceHintGallons =>
      'Gib zwei der drei Werte ein: Gallonen, Gesamtpreis, Preis pro Gallone. Der dritte wird berechnet.';

  @override
  String get fuelFullTankLabel => 'Vollgetankt';

  @override
  String fuelFullTankHint(String unit) {
    return 'Nötig für $unit. Ausschalten, wenn du nur nachgetankt hast.';
  }

  @override
  String get fuelStationLabel => 'Tankstelle (optional)';

  @override
  String get fuelSave => 'Tankstopp speichern';

  @override
  String get fuelSaved => 'Tankstopp gespeichert';

  @override
  String get fuelUpdated => 'Tankstopp aktualisiert';

  @override
  String get fuelSaveFailed =>
      'Der Tankstopp konnte nicht gespeichert werden. Bitte versuch es noch mal.';

  @override
  String get fuelDeleteTitle => 'Diesen Tankstopp löschen?';

  @override
  String get fuelDeleteBody =>
      'Er wird von diesem Handy und aus deinem Backup entfernt.';

  @override
  String get fuelDeleted => 'Tankstopp gelöscht';

  @override
  String get fuelMoneyRequired =>
      'Gib den Gesamtpreis oder den Preis pro Liter ein';

  @override
  String get fuelMoneyRequiredGallons =>
      'Gib den Gesamtpreis oder den Preis pro Gallone ein';

  @override
  String get fuelOdometerBelowEarlier =>
      'Niedriger als der Kilometerstand eines früheren Tankstopps';

  @override
  String get visitOdometerBelowEarlier =>
      'Niedriger als der Stand bei einem früheren Termin. Wenn der Tacho getauscht wurde, kannst du trotzdem speichern.';

  @override
  String get fuelOdometerAboveLater =>
      'Höher als der Kilometerstand eines späteren Tankstopps';

  @override
  String get fuelEmptyTitle => 'Noch keine Tankstopps eingetragen';

  @override
  String fuelEmptyBody(String unit) {
    return 'Trag jeden Tankstopp ein, um deine echten $unit und deine Spritkosten zu sehen.';
  }

  @override
  String get fuelPartial => 'Teilfüllung';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'Ø $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Letzte $unit';
  }

  @override
  String get fuelTotalSpent => 'Spritkosten';

  @override
  String get fuelTotalLiters => 'Liter';

  @override
  String fuelCostPerKm(String unit) {
    return 'Kosten pro $unit';
  }

  @override
  String get fuelAvgPrice => 'Ø Preis/L';

  @override
  String get fuelAvgPriceGallon => 'Ø Preis/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tankstopps',
      one: '1 Tankstopp',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit siehst du, sobald du zweimal vollgetankt hast.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Noch keine Tankstopps. Trag einen ein, um $unit im Blick zu behalten.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Ø $efficiency $unit · zuletzt getankt $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Zuletzt getankt $date';
  }

  @override
  String get archiveOptFuelLogs => 'Tankbuch';

  @override
  String get archiveOptFuelLogsHint => 'Löscht alle Tankstopps dieses Bikes.';

  @override
  String get chartFuelSpend => 'Spritkosten pro Monat';

  @override
  String get chartFuelEfficiency => 'Verbrauch';

  @override
  String get chartFuelCostPerKm => 'Spritkosten pro km';

  @override
  String get chartFuelGallons => 'Gallonen pro Monat';

  @override
  String get chartFuelLiters => 'Liter pro Monat';

  @override
  String get fuelChartEmptyHint => 'Trag Tankstopps ein, um das zu sehen';

  @override
  String get analyticsColMonth => 'Monat';

  @override
  String get analyticsColFillUps => 'Tankstopps';

  @override
  String get analyticsColDistance => 'Strecke';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Dein Höchstwert war $value im $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Strecken zwischen vollen Tanks',
      one: '1 Strecke zwischen zwei vollen Tanks',
    );
    return 'Im Schnitt $value über $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Trag zwei volle Tankfüllungen ein, um das zu messen.';

  @override
  String get oemGuideTitle => 'Damit die Aufzeichnung läuft';

  @override
  String oemGuideIntro(String brand) {
    return 'Handys von $brand schließen Apps im Hintergrund, um Akku zu sparen. Das kann eine Fahrt vorzeitig abbrechen. Ändere diese drei Einstellungen einmal.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Schalte Autostart (auch Automatischer Start oder Hintergrundstart genannt) für ThrottleIQ ein.';

  @override
  String get oemGuideOpenAutostart => 'Autostart-Einstellungen öffnen';

  @override
  String get oemGuideStepBattery =>
      'Stell in der App-Info von ThrottleIQ den Akku auf „Keine Beschränkungen“ oder „Hintergrundaktivität zulassen“.';

  @override
  String get oemGuideStepLock =>
      'Sperre ThrottleIQ bei den zuletzt verwendeten Apps (Karte lange drücken oder nach unten ziehen), damit die App beim Aufräumen nicht geschlossen wird.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Schritt-für-Schritt-Anleitung für $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Brechen Fahrten auf $brand ab?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Handys von $brand können ThrottleIQ während der Fahrt schließen, um Akku zu sparen. Drei Einstellungen verhindern das, es dauert eine Minute.';
  }

  @override
  String get oemGuideShowMe => 'Zeig\'s mir';

  @override
  String get oemGuideStepSleepingApps =>
      'Entferne ThrottleIQ unter Akku (Gerätewartung) → Nutzungsgrenzen im Hintergrund aus „Apps im Standby“ und „Apps im tiefen Standby“.';

  @override
  String get oemGuideOpenBatterySettings => 'Akku-Einstellungen öffnen';

  @override
  String get oemGuideSettingsTitle => 'Brechen Fahrten immer wieder ab?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Akku-Einstellungen, mit denen $brand-Handys weiter aufzeichnen';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Manche Handys schließen Apps im Hintergrund, um Akku zu sparen. Das kann eine Fahrt vorzeitig abbrechen. Wenn das öfter passiert, ändere diese drei Einstellungen einmal.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Schritt-für-Schritt-Anleitungen für andere Handys';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Akku-Einstellungen, mit denen dein Handy weiter aufzeichnet';

  @override
  String get yourThrottleIqSection => 'Dein ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Behalte nur, was du nutzt. Was du ausschaltest, wird ausgeblendet und erfasst nichts mehr. Es wird nichts gelöscht, du kannst also alles jederzeit wieder einschalten.';

  @override
  String get communityFieldLabel => 'Community';

  @override
  String get communityFullLabel => 'Alles';

  @override
  String get communityFullDescription => 'Fahrten, Fahrer & Foren';

  @override
  String get communityForumsLabel => 'Nur Foren';

  @override
  String get communityForumsDescription => 'Kein Feed, keine Leute';

  @override
  String get communityOffLabel => 'Aus';

  @override
  String get communityOffDescription => 'Keine Community';

  @override
  String get placesModuleTitle => 'Orte & Routen';

  @override
  String get placesModuleSubtitle =>
      'Tankstellen, Werkstätten, Polizeikontrollen und gespeicherte Routen';

  @override
  String get rideTrackingModuleTitle => 'Fahrten aufzeichnen';

  @override
  String get rideTrackingModuleSubtitle =>
      'Aufzeichnung, Fahrtanalyse und automatischer Kilometerstand. Nutzt deinen Standort.';

  @override
  String get moduleKeepOnAction => 'Eingeschaltet lassen';

  @override
  String get moduleTurnOffAction => 'Ausschalten';

  @override
  String get communityForumsOnlyWarningTitle =>
      'Fahrten und Fahrer ausblenden?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Du siehst keine Fahrten mehr, die andere teilen. Du kannst auch niemandem mehr folgen oder schreiben und bei keiner Gruppenfahrt mitfahren. Fahrer auf denselben Straßen warnen oft als Erste vor einer Sperrung.';

  @override
  String get communityOffWarningTitle => 'Community ausschalten?';

  @override
  String get communityOffWarningBody =>
      'Dann fehlen dir auch die Foren, in denen Besitzer genau deines Bikes Fragen beantworten und Lösungen teilen. Was du schon gepostet hast, bleibt online.';

  @override
  String get placesOffWarningTitle => 'Orte ausschalten?';

  @override
  String get placesOffWarningBody =>
      'Du siehst dann keine Orte mehr, die Fahrer eingetragen haben oder die aus OpenStreetMap kommen (Tankstellen, Werkstätten, Polizeikontrollen, Blitzer), und auch deine gespeicherten Routen nicht.';

  @override
  String get rideTrackingOffWarningTitle => 'Aufzeichnung ausschalten?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ nutzt deinen Standort dann nicht mehr. Aufzeichnung, Analyse und Fahrterkennung gehen aus, und Service-Erinnerungen können sich nur noch nach den Kilometerständen richten, die du eingibst. Deine bisherigen Fahrten bleiben erhalten.';

  @override
  String get rideTrackingOffDuringRide =>
      'Beende deine Fahrt, bevor du die Aufzeichnung ausschaltest.';

  @override
  String get modulesUpdatedSnack =>
      'Fertig. Deine Tabs zeigen jetzt nur, was du nutzt.';

  @override
  String get simpleRidesWeekTitle => 'Letzte 7 Tage';

  @override
  String get simpleRidesListTitle => 'Deine Fahrten';

  @override
  String get simpleRidesFuel => 'Spritkosten (Schätzung)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Gefahrene Kilometer pro Tag, letzte 7 Tage: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Sprit etwa $amount';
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
  String get simpleRidesEmptyTitle => 'Noch keine Fahrten';

  @override
  String get simpleRidesEmptyBody =>
      'Starte eine Fahrt, dann steht sie hier mit Strecke, Zeit und Spritkosten.';

  @override
  String get simpleRidesStartRide => 'FAHRT STARTEN';

  @override
  String get simpleRidesNoBikeTitle => 'Füge erst dein Bike hinzu';

  @override
  String get simpleRidesNoBikeBody =>
      'Fahrten werden bei deinem Bike gespeichert. Füge es hinzu, um loszulegen.';

  @override
  String get simpleRidesAddBike => 'Bike hinzufügen';

  @override
  String get simpleRidesDistance => 'Strecke';

  @override
  String get simpleRidesTime => 'Zeit';

  @override
  String get simpleRidesTopSpeed => 'Höchsttempo';

  @override
  String get simpleRidesAvgSpeed => 'Durchschnittstempo';

  @override
  String get simpleRidesNotFound => 'Diese Fahrt ist nicht auf diesem Handy.';

  @override
  String get simpleBikeChecksTitle => 'Wartung';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Erledigt';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte sind in Ordnung',
      one: '1 Punkt ist in Ordnung',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Noch keine Wartungspunkte eingerichtet. Sag uns, wann was zuletzt gemacht wurde, dann erinnern wir dich.';

  @override
  String get simpleBikeSetupAction => 'Wartung einrichten';

  @override
  String get simpleBikeFuelTitle => 'Tankhistorie';

  @override
  String get simpleBikeFuelEmpty => 'Noch keine Tankstopps.';

  @override
  String get simpleBikeAddFuel => 'Tanken eintragen';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'In der Nähe finden';

  @override
  String get simpleBikeNearbyAction =>
      'Tankstellen und Werkstätten in meiner Nähe';

  @override
  String get simpleBikeNearbyFuel => 'Tankstellen';

  @override
  String get simpleBikeNearbyGarage => 'Werkstätten';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Im Umkreis von $distance nichts gefunden.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit entfernt';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Füge erst dein Bike hinzu';

  @override
  String get simpleBikeNoBikeBody =>
      'Wartungspunkte, Sprit und Papiere stehen dann hier.';

  @override
  String get simpleBikeAddBike => 'Bike hinzufügen';

  @override
  String get simpleModeTitle => 'Einfacher Modus';

  @override
  String get simpleModeSubtitle =>
      'Nur das Wichtigste: große Buttons, klare Zahlen. Schalte ihn jederzeit aus, dann ist alles wieder da.';

  @override
  String get simpleModeOnTitle => 'Zum einfachen Modus wechseln?';

  @override
  String get simpleModeOnBody =>
      'Du siehst nur das Wichtigste. Foren, Chat, Feed, Orte, Routen und detaillierte Statistiken werden ausgeblendet, nicht gelöscht. Schalte den Modus jederzeit in den Einstellungen aus, um sie zurückzuholen.';

  @override
  String get simpleModeOnAction => 'Wechseln';

  @override
  String get simpleModeNavHome => 'Start';

  @override
  String get simpleModeNavBike => 'Bike';

  @override
  String get simpleModeOffSnack => 'Die volle App ist zurück.';

  @override
  String get simpleModeCommunityPeople =>
      'Der einfache Modus behält „Leute“: Fahrer finden und ihnen folgen. Foren, Chat und Feed sind ausgeblendet.';

  @override
  String get simpleModeCommunityHidden =>
      'Die Community ist im einfachen Modus ausgeblendet.';

  @override
  String get simpleHomeOpenRide => 'Fahrt läuft: öffnen';

  @override
  String get simpleHomeNoBike =>
      'Füge dein Bike hinzu, um Fahrten, Sprit und Service an einem Ort zu sehen.';

  @override
  String get simpleHomeNoFuel =>
      'Noch kein Tankstopp eingetragen. Trag deinen nächsten ein, um Ausgaben und Verbrauch zu sehen.';

  @override
  String get simpleHomeThisMonth => 'Dieser Monat';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit gefahren';
  }

  @override
  String get simpleHomeFuelSpent => 'für Sprit ausgegeben';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Verbrauch $kmpl $unit · gut';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Verbrauch $kmpl $unit · okay';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Verbrauch $kmpl $unit · schlechter als sonst';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Bei dir üblich: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Verbrauch: noch zu wenig Daten. Tanke zweimal voll, um ihn zu sehen.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Verbrauch $kmpl $unit · noch einmal volltanken für ein Urteil';
  }

  @override
  String get simpleHomeHelp => 'Notfall';

  @override
  String get simpleHomeHelpTitle => 'Notfall';

  @override
  String get simpleHomeHelpBody =>
      'Ruf einen Familienkontakt an oder schick ihm per SMS, wo du bist. Es wird nichts gesendet, bis du in deiner Nachrichten-App auf Senden tippst.';

  @override
  String get simpleHomeSendLocation => 'Meinen Standort senden';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Ich brauche Hilfe. Ich bin hier: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Dein Standort konnte nicht ermittelt werden. Prüfe, ob der Standort an ist, und versuch es noch mal.';

  @override
  String get simpleHomeSmsFailed =>
      'Deine Nachrichten-App konnte nicht geöffnet werden.';

  @override
  String get simpleHomeNoContacts =>
      'Du hast noch keinen Familienkontakt hinzugefügt.';

  @override
  String get simpleHomeAddContact => 'Familienkontakt hinzufügen';

  @override
  String get simpleHomeContactsFailed =>
      'Deine Familienkontakte konnten nicht geladen werden. Prüfe dein Internet und versuch es noch mal.';

  @override
  String get manualOdometerHint =>
      'Fahrten werden nicht aufgezeichnet. Aktualisiere den Stand also ab und zu, damit die Service-Erinnerungen stimmen.';

  @override
  String get phonePlacementLabel => 'Handy';

  @override
  String get phonePlacementMount => 'In der Halterung';

  @override
  String get phonePlacementPocket => 'In der Tasche';

  @override
  String get phonePlacementBag => 'Im Gepäck';

  @override
  String get phonePlacementHint =>
      'Hilft der App, einen Sturz von einer Bodenwelle zu unterscheiden.';

  @override
  String impactQuestionTitle(String time) {
    return 'Möglicher Sturz um $time';
  }

  @override
  String get impactQuestionBody =>
      'Dein Handy hat einen harten Schlag gespürt und sich dann nicht mehr bewegt. Bist du gestürzt?';

  @override
  String get impactAnswerYes => 'Ja, ich bin gestürzt';

  @override
  String get impactAnswerPhoneFell => 'Nein, nur das Handy fiel';

  @override
  String get impactAnswerBump => 'Nein, nur eine Bodenwelle';

  @override
  String get impactAnswerJump => 'Nein, Sprung oder Landung';

  @override
  String get rideTerrainOffRoad => 'Offroad';

  @override
  String get rideTerrainTooltip =>
      'Offroad-Modus: Landungen nach Sprüngen werden nicht als Sturz gewertet';

  @override
  String get impactAnswerHardStop => 'Nein, hart gebremst';

  @override
  String get impactAnswerUnsure => 'Nicht sicher';

  @override
  String get impactFollowUpTitle =>
      'Gut, dass du okay bist. Zwei kurze Fragen helfen der App beim Lernen:';

  @override
  String get impactSeverityLabel => 'Wie schlimm war es?';

  @override
  String get impactSeverityNone => 'Unverletzt';

  @override
  String get impactSeverityMinor => 'Leicht verletzt';

  @override
  String get impactSeverityMedical => 'Ärztliche Hilfe nötig';

  @override
  String get impactSurfaceLabel => 'Straßenbelag';

  @override
  String get surfacePaved => 'Asphalt';

  @override
  String get surfaceBroken => 'Kaputte Straße';

  @override
  String get surfaceDirt => 'Erde';

  @override
  String get surfaceGravel => 'Schotter';

  @override
  String get surfaceWet => 'Nass';

  @override
  String get surfaceRailCrossing => 'Bahnübergang';

  @override
  String get surfaceSpeedBump => 'Bremsschwelle';

  @override
  String get impactSaveAnswer => 'Speichern';

  @override
  String get impactThanks => 'Danke – das hilft.';

  @override
  String get reportCrashAction => 'Unfall oder Sturz melden';

  @override
  String get reportCrashTitle => 'Wann ist es passiert?';

  @override
  String get reportCrashBody =>
      'Schieb den Regler auf den Moment deines Sturzes. So lernt die App aus Stürzen, die sie übersehen hat.';

  @override
  String get reportCrashSaved => 'Gemeldet. Danke.';

  @override
  String get crashResearchTitle => 'Hilf, die Unfallerkennung zu verbessern';

  @override
  String get crashResearchDesc =>
      'Teilt deine Antworten zu Stürzen und die Sensordaten rund um den Moment, ohne deinen Namen oder genauen Standort (nur ein Gebiet von ~1 km). Standardmäßig aus.';

  @override
  String get editRide => 'Fahrt bearbeiten';

  @override
  String get seeMore => 'Mehr ansehen';

  @override
  String get deleteRide => 'Fahrt löschen';

  @override
  String get deleteSharedPostBody =>
      'Das löscht nur den geteilten Beitrag. Deine Fahrtdaten bleiben in deinem Verlauf.\n\nUm alles zu dieser Fahrt zu löschen, geh auf Fahrten → Verlauf → diese Fahrt → Löschen.';

  @override
  String get deleteRideConfirmTitle => 'Diese Fahrt löschen?';

  @override
  String get deleteRideConfirmBody =>
      'Das löscht die Fahrt samt Route und Statistik endgültig aus deinem Verlauf. Falls es dazu einen geteilten Beitrag gibt, wird er auch entfernt. Das lässt sich nicht rückgängig machen.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Änderungen konnten nicht gespeichert werden: $e';
  }

  @override
  String get rideActionsTooltip => 'Fahrtaktionen';

  @override
  String get copCheckpointHere => 'Polizeikontrolle hier';

  @override
  String get parkingPinHere => 'Parkplatz merken';

  @override
  String get batterySaver => 'Akku sparen';

  @override
  String get minimizeRide => 'Minimieren';

  @override
  String get checkpointExpiresInDay => 'Läuft in 24 h ab';

  @override
  String get checkpointPermanent => 'Dauerhaft';

  @override
  String get checkpointSaved => 'Polizeikontrolle gespeichert';

  @override
  String get checkpointSaveFailed =>
      'Polizeikontrolle konnte nicht gespeichert werden';

  @override
  String get noGpsFixYet => 'Noch kein GPS-Signal';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Aufzeichnung · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Fahrt pausiert · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Weg zum Bike';

  @override
  String placeReportedAt(String time) {
    return 'Gemeldet $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'läuft in $hours h ab';
  }

  @override
  String get placeReportExpired => 'abgelaufen';

  @override
  String get placesCacheTitle => 'Offline-Orte';

  @override
  String get placesCacheSubtitle =>
      'Tankstellen, Werkstätten und andere Orte von deinen Fahrten, auf diesem Handy gespeichert, damit sie ohne Internet laden.';

  @override
  String get placesCacheClear => 'Leeren';

  @override
  String get placesCacheCleared => 'Gespeicherte Orte gelöscht';

  @override
  String get placesCacheClearFailed =>
      'Gespeicherte Orte konnten nicht gelöscht werden';

  @override
  String get forumShare => 'Teilen';

  @override
  String get forumShareToGroupsTitle => 'In Gruppen teilen';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Jeder Beitrag erscheint in „Alle Fahrer“. Du kannst zusätzlich bis zu $max Gruppen wählen.';
  }

  @override
  String get allRidersGroup => 'Alle Fahrer';

  @override
  String get allRidersGroupSubtitle => 'Jeder Beitrag aus jeder Gruppe';

  @override
  String get noticeBoard => 'Schwarzes Brett von ThrottleIQ';

  @override
  String get noticeBoardSubtitle =>
      'Offizielle Neuigkeiten vom ThrottleIQ-Team';

  @override
  String get pinnedNotice => 'Angepinnter Hinweis';

  @override
  String get waitingToUpload => 'Wartet auf Upload';

  @override
  String get forumShareYourGroups => 'Deine Gruppen';

  @override
  String forumShareCount(int count, int max) {
    return '$count von $max Gruppen';
  }

  @override
  String get advancedSettingsTitle => 'Erweitert';

  @override
  String get advancedSettingsSubtitle =>
      'App-Bereiche, Offline-Daten, Forschung und der Indriyo-Spiegel';

  @override
  String get indriyoSection => 'Indriyo-Spiegel';

  @override
  String get indriyoDescription =>
      'Kopple die Indriyo-Rückkamera, um beim Fahren einen Rückspiegel auf dem Handy zu sehen. Er gibt keine Warnungen.';

  @override
  String get indriyoEnableTitle => 'Indriyo verwenden';

  @override
  String get indriyoEnableSubtitle =>
      'Fügt dem Fahrbildschirm einen Spiegel-Button hinzu';

  @override
  String get indriyoPairingSteps =>
      '1. Schalte die Indriyo-Kamera ein.\n2. Verbinde dich in den WLAN-Einstellungen deines Handys mit ihrem WLAN.\n3. Tippe auf „Verbindung testen“.';

  @override
  String get indriyoStreamUrlLabel => 'Stream-Adresse der Kamera';

  @override
  String get indriyoTestConnection => 'Verbindung testen';

  @override
  String get indriyoTesting => 'Wird getestet…';

  @override
  String get indriyoConnected => 'Kamera gefunden. Indriyo ist gekoppelt.';

  @override
  String get indriyoNotConnected =>
      'Kamera nicht erreichbar. Prüfe, ob du mit ihrem WLAN verbunden bist und die Adresse stimmt.';

  @override
  String get indriyoInvalidUrl =>
      'Gib eine Adresse ein, die mit http:// oder https:// beginnt';

  @override
  String get indriyoSimulationTitle => 'Demomodus';

  @override
  String get indriyoSimulationSubtitle =>
      'Zeigt erfundenen Verkehr und erfundene Warnungen statt der Kamera. Nur zum Ausprobieren des Spiegels.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Spritkosten pro Meile';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Du kannst bis zu $max Notfallkontakte hinzufügen. Entferne einen, um einen anderen hinzuzufügen.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, Live-Gruppenfahrt, $count unterwegs. Öffnen';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Bei der Fahrt von $name mitfahren?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Wenn du beitrittst, sehen $name und alle anderen bei dieser Fahrt deinen Live-Standort, solange die Gruppenkarte offen ist. Fahr nur bei Leuten mit, die du kennst. Deine eigene Fahrt wird dabei auch aufgezeichnet.';
  }

  @override
  String get groupRideShareLocationTitle => 'Deinen Live-Standort teilen?';

  @override
  String get groupRideShareLocationBody =>
      'Alle bei dieser Fahrt, auch der Organisator, sehen, wo du bist, solange diese Karte offen ist. Wenn du nicht teilst, siehst du die Gruppe trotzdem.';

  @override
  String get groupRideNotSharingLocation =>
      'Du teilst deinen Standort nicht, daher sieht dich die Gruppe nicht. Du siehst die anderen trotzdem.';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name folgen?';
  }

  @override
  String get followLinkConfirmBody =>
      'Folge nur Fahrern, die du kennst. Wenn sie dir zurückfolgen, können sie die Fahrten und Profildetails sehen, die du mit gegenseitigen Followern teilst.';

  @override
  String get followLinkUnavailable =>
      'Das Profil dieses Fahrers konnte nicht geladen werden, deshalb folgst du niemandem neu. Prüfe deine Verbindung oder such den Fahrer über die Suche.';

  @override
  String get maintRecordsTitle => 'Historie, Kosten & Papiere';

  @override
  String get themeSection => 'Design';

  @override
  String get themeDescription => 'Farben, Schrift und Ecken für die ganze App.';

  @override
  String get themeDarkClassicLabel => 'Dunkel Klassisch';

  @override
  String get themeNeoWhiteLabel => 'Neo Hell';

  @override
  String get themeNeoDarkLabel => 'Neo Dunkel';

  @override
  String get themeRetroWhiteLabel => 'Retro Hell';

  @override
  String get themeWhiteEditorialLabel => 'Magazin Hell';

  @override
  String get batchExportTitle => 'Mehrere Fahrten exportieren';

  @override
  String get batchExportSubtitle =>
      'Viele Fahrten als ein GPX + ein JSON, für Tabellen oder KI';

  @override
  String get batchExportAllBikes => 'Alle Bikes';

  @override
  String get batchExportAnyDate => 'Jedes Datum';

  @override
  String get batchExportMinKm => 'Min. km';

  @override
  String get batchExportMaxKm => 'Max. km';

  @override
  String get batchExportAction => 'Exportieren';

  @override
  String get batchExportNoRides =>
      'Keine beendeten Fahrten passen zu diesen Filtern';

  @override
  String get forumsFeedEmpty =>
      'Noch keine Beiträge. Tippe auf „Posten“ und mach den Anfang!';

  @override
  String get boardBrands => 'Marken';

  @override
  String get forumPostButton => 'Posten';

  @override
  String get forumPostTypeOthers => 'Sonstiges';

  @override
  String get forumTopicSearchHint => 'Themen suchen, z. B. Yamaha oder Öl';

  @override
  String get forumSuggested => 'Vorschläge';

  @override
  String get forumEveryPostInFeed =>
      'Jeder Beitrag erscheint im Foren-Feed, mit oder ohne Thema.';

  @override
  String forumTopicsLabel(int max) {
    return 'Themen (bis zu $max)';
  }

  @override
  String get goalsTitle => 'Was willst du mit ThrottleIQ machen?';

  @override
  String get goalsSubtitle =>
      'Wähle, was du brauchst. Den Rest kannst du später einschalten.';

  @override
  String get goalTracking => 'Meine Fahrten aufzeichnen';

  @override
  String get goalTrackingDesc =>
      'Automatische Aufzeichnung, Fahrtstatistik und Tipps für besseres Fahren';

  @override
  String get goalMaintenance => 'Wartung & laufende Kosten';

  @override
  String get goalMaintenanceDesc =>
      'Service-Erinnerungen, Sprit und tägliche Kosten';

  @override
  String get goalFamily => 'Fahrten live mit der Familie teilen';

  @override
  String get goalFamilyDesc =>
      'Leg unter Einstellungen > Erweitert ein Passwort fest, dann bekommst du einen Link, der zeigt, wo du bist';

  @override
  String get goalConnect => 'Mit Fahrern vernetzen';

  @override
  String get goalConnectDesc => 'Feed, Chat und Gruppenfahrten';

  @override
  String get goalHelp => 'Hilfe bei Problemen mit dem Bike';

  @override
  String get goalHelpDesc => 'Fragen und antworten in den Foren';

  @override
  String get goalLocal => 'Werkstätten & Tankstellen bewerten';

  @override
  String get goalLocalDesc => 'Orte in deiner Nähe ansehen und bewerten';

  @override
  String get goalAlwaysIncluded => 'Immer dabei';

  @override
  String get goalsFootnote =>
      'Es wird nichts gelöscht. Jederzeit änderbar unter Einstellungen → Erweitert.';

  @override
  String get goalsContinue => 'Weiter';

  @override
  String get goalsContinueMaintenanceOnly => 'Nur mit Wartung weiter';

  @override
  String get offerTitle1 => 'Mehr aus ThrottleIQ holen?';

  @override
  String get offerTitle2 => 'Noch mit leichtem Gepäck unterwegs?';

  @override
  String get offerBody =>
      'Diese Bereiche sind aus. Hake an, was du einschalten willst.';

  @override
  String get offerTurnOn => 'Einschalten';

  @override
  String get offerNotNow => 'Nicht jetzt';

  @override
  String get offerRemindWeek => 'In einer Woche erinnern';

  @override
  String get offerDontAskAgain => 'Nicht mehr fragen';

  @override
  String odometerCheckQuestion(String reading) {
    return 'Stimmt $reading noch?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Enthält $delta aus automatisch erkannten Fahrten seit der letzten Prüfung';
  }

  @override
  String get odometerCheckPromptHint =>
      'Bestätige den Stand deines Bikes, damit die Wartungs-Countdowns stimmen.';

  @override
  String get odometerCheckYesRight => 'Ja, stimmt';

  @override
  String get odometerCheckFixIt => 'Korrigieren';

  @override
  String get odometerCheckNotNow => 'Nicht jetzt';

  @override
  String get odometerConfirmedToast => 'Kilometerstand bestätigt';

  @override
  String get spendOther => 'Sonstiges (Notizen und To-dos)';

  @override
  String get serviceRecordOther => 'Sonstiges';

  @override
  String get bikeNotesTitle => 'Notizen';

  @override
  String get bikeNotesAll => 'Alle Notizen';

  @override
  String get bikeNotesCardEmpty =>
      'Schreib dir eine Notiz oder ein To-do zu diesem Bike auf.';

  @override
  String get bikeNotesEmpty => 'Hier ist noch nichts.';

  @override
  String get bikeNotesNote => 'Notiz';

  @override
  String get bikeNotesTodo => 'To-do';

  @override
  String get bikeNotesTextHint => 'Was willst du dir merken?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Kosten in $currency (optional)';
  }

  @override
  String get bikeNotesPin => 'Auf der Wartungsseite anpinnen';

  @override
  String get bikeNotesAdd => 'Hinzufügen';

  @override
  String get bikeNotesSave => 'Speichern';

  @override
  String get bikeNotesDelete => 'Löschen';

  @override
  String get odometerMi => 'Meilenstand (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Aktuell ($value)';
  }

  @override
  String get snoozeThreeDays => '3 Tage';

  @override
  String get snoozeOneWeek => '1 Woche';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Nach $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, kommt nach $distance wieder.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Aus dem Handbuch von $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Schätzung: verkürzt Intervalle bei Staub/Stop-and-go, nicht aus dem Handbuch';

  @override
  String get ridesOnThisBike => 'Fahrten mit diesem Bike';

  @override
  String get setupHistoryLabel => 'Was weißt du noch?';

  @override
  String get setupHistoryHelper =>
      'Lass die Felder leer, wenn es gerade erst gemacht wurde. Was du nicht weißt, wird dir zum Prüfen aufgelistet.';

  @override
  String get setupHistoryDone => 'Schon gemacht';

  @override
  String get setupHistoryNotFitted => 'Hat mein Bike nicht';

  @override
  String get leanGaugesAction => 'Schräglage & G';

  @override
  String get voiceCoachSubtitle => 'Gesprochene Warnungen während der Fahrt';

  @override
  String get voiceCoachOverspeed => 'Zu schnell, ab dem Limit oben';

  @override
  String get voiceCoachLean => 'Schräglage';

  @override
  String get voiceCoachFatigue => 'Müdigkeit: Zeit für eine Pause';

  @override
  String get voiceCoachAction => 'Sprachcoach';

  @override
  String get lapTimerAction => 'Rundenzeit (Linie hier)';

  @override
  String get leanEstimateLabel => 'SCHRÄGLAGE (CA.)';

  @override
  String get gForceLabel => 'G-KRAFT';

  @override
  String get gForcePeakLabel => 'MAX. G';

  @override
  String get lapWaiting =>
      'Rundenzeit: Fahr wieder an dieser Stelle vorbei, um eine Runde abzuschließen';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Runde $count · letzte $last · beste $best';
  }

  @override
  String get coachOverspeed => 'Zu schnell. Fahr langsamer.';

  @override
  String get coachTakeABreak => 'Du fährst schon eine Weile. Mach eine Pause.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg Grad Schräglage.';
  }

  @override
  String get leanLeftShort => 'links';

  @override
  String get leanRightShort => 'rechts';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Schräglage $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Kurven und G-Kraft';

  @override
  String get analysisMaxLean => 'Max. Schräglage (Schätzung)';

  @override
  String get analysisLeanLeftRight => 'Schräglage links / rechts';

  @override
  String get analysisPeakLateral => 'Max. in Kurven';

  @override
  String get analysisPeakBrake => 'Max. beim Bremsen';

  @override
  String get analysisPeakAccel => 'Max. beim Beschleunigen';

  @override
  String get analysisSpeedMixTitle => 'Tempo-Mix (Zeit · Strecke)';

  @override
  String get speedBandStopped => 'Stand (unter 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Stand (unter 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Stadt ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Zügig ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Schnell ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Kurven (Schätzung)';

  @override
  String get analysisCornersTotal => 'Kurven';

  @override
  String get analysisCornersLeftRight => 'Links / rechts';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Kurven pro $unit';
  }

  @override
  String get analysisLeaningShare => 'Fahrzeit in Schräglage';

  @override
  String get analysisLongestTurn => 'Längste Kurve';

  @override
  String get analysisTrailBrake => 'Hartes Bremsen in Schräglage';

  @override
  String get analysisSkillsTitle => 'Fahrkönnen (Schätzung)';

  @override
  String get skillBraking => 'Bremsen';

  @override
  String get skillThrottle => 'Gas';

  @override
  String get skillCornering => 'Balance';

  @override
  String get skillPace => 'Gleichmäßigkeit';

  @override
  String get skillSpeed => 'Tempodisziplin';

  @override
  String analysisPer100Title(String unit) {
    return 'Ereignisse pro 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Bergauf';

  @override
  String get analysisMaxGrade => 'Steilster Anstieg';

  @override
  String get analysisClimbRate => 'Steigrate';

  @override
  String get analysisJamCostTitle => 'Staukosten (Schätzung)';

  @override
  String get analysisJamFuel => 'Im Stand verbrauchter Sprit';

  @override
  String get analysisJamMoney => 'Kosten';

  @override
  String get chartLeanBalance => 'Schräglage links/rechts';

  @override
  String get chartSpeedByHour => 'Tempo in Fahrt nach Startzeit';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Am schnellsten beim Start um $fast, am langsamsten um $slow';
  }

  @override
  String get chartHarshPer100Km => 'Harte Ereignisse pro 100 km';

  @override
  String get sensorCheckAction => 'Sensoren prüfen';

  @override
  String sensorCheckScore(int score) {
    return 'Sensorzustand $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Kein GPS-Signal. Prüfe die Standortberechtigung und geh nach draußen.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS auf $meters m genau';
  }

  @override
  String get sensorCheckImuOk => 'Bewegungssensor funktioniert';

  @override
  String get sensorCheckImuMissing => 'Keine Werte vom Bewegungssensor';

  @override
  String get sensorCheckBatteryOk =>
      'Akku-Einstellungen erlauben Aufzeichnung im Hintergrund';

  @override
  String get sensorCheckBatteryLimited =>
      'Die Akku-Optimierung kann die Aufzeichnung im Hintergrund stoppen';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF-Bericht';

  @override
  String get rideReportTitle => 'ThrottleIQ-Fahrtbericht';

  @override
  String get recordingPreciseLocationOff =>
      'Der genaue Standort ist aus. Schalte ihn in den Einstellungen ein, um eine Fahrt aufzuzeichnen.';

  @override
  String get autoTrackingChannelName => 'Fahrtaufzeichnung';

  @override
  String get autoTrackingChannelDesc =>
      'Erscheint, während ThrottleIQ eine Fahrt aufzeichnet oder auf eine wartet.';

  @override
  String get autoTrackingWatchingNotification => 'Achtet auf Fahrten';

  @override
  String get indriyoNoSignal => 'KEIN KAMERASIGNAL';

  @override
  String get indriyoMirrorOnly => 'NUR SPIEGEL - KEINE WARNUNGEN';

  @override
  String statsShareGetApp(String link) {
    return 'Hol dir ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$name aus dieser Fahrt entfernen?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Der Fahrer sieht dann nicht mehr, wo die Gruppe ist, und kann dieser Fahrt nicht mehr mit dem Code beitreten.';

  @override
  String get groupRideEndForAllTitle => 'Gruppenfahrt für alle beenden?';

  @override
  String get groupRideEndForAllBody =>
      'Du hast diese Fahrt gestartet. Wenn du sie verlässt, endet sie für die ganze Gruppe und der Fahrtcode funktioniert nicht mehr. Deine eigene Aufzeichnung läuft weiter.';

  @override
  String notifFollowedYou(String name) {
    return '$name folgt dir jetzt';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name hat dich zu einer gemeinsamen Fahrt eingeladen';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name ist deiner Fahrt beigetreten';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count unterwegs';
  }

  @override
  String get deleteReplyQuestion => 'Antwort löschen?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Antworten',
      one: '1 Antwort',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Ort hinzugefügt';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$number anrufen (Notruf)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Ich brauche Hilfe. Mein letzter bekannter Standort, $minutes min alt: $link';
  }

  @override
  String get privacyPolicy => 'Datenschutzerklärung';

  @override
  String get privacyPolicySubtitle =>
      'Was wir speichern, wer es sieht und wie du es löschst';

  @override
  String get byContinuingYouAgree =>
      'Wenn du fortfährst, stimmst du den Community-Regeln und der Datenschutzerklärung zu.';

  @override
  String get forgotPassword => 'Passwort vergessen?';

  @override
  String passwordResetSent(String email) {
    return 'Falls es zu $email ein Konto gibt, ist ein Link zum Zurücksetzen des Passworts unterwegs. Schau in deinen Posteingang und den Spam-Ordner.';
  }

  @override
  String get deleteAccountExplain =>
      'Das lässt sich nicht rückgängig machen. Eventuell musst du dich noch mal anmelden.\n\nWird jetzt gelöscht: dein Login, alles auf diesem Handy sowie deine Fahrten und GPS-Tracks in der Cloud, geteilte Fahrten, Bikes, Wartungs- und Tankeinträge, gespeicherte Routen, Notfallkontakte, die medizinische Karte, wer dir folgt und wem du folgst, Mitteilungen und Live-Links. Dein Profil wird ausgeblendet.\n\nWird jetzt nicht gelöscht: Forenbeiträge und Antworten, Kommentare, Bewertungen, Orte, Nachrichten, Gruppenfahrten, hochgeladene Fotos, Unfalldaten, Abzeichen sowie deine Profil- und Benutzernamen-Einträge. Diese Daten und alles, was gerade nicht entfernt werden konnte, werden innerhalb von 30 Tagen von Hand gelöscht, wenn du von der Adresse, mit der du dich registriert hast, an hello@blankframe.tech schreibst.';

  @override
  String bugReportSendTo(String email) {
    return 'Schick die Meldung an $email.';
  }

  @override
  String get timeAgoJustNow => 'gerade eben';

  @override
  String timeAgoSeconds(String count) {
    return 'vor $count s';
  }

  @override
  String timeAgoMinutes(String count) {
    return 'vor $count min';
  }

  @override
  String timeAgoHours(String count) {
    return 'vor $count h';
  }

  @override
  String timeAgoDays(String count) {
    return 'vor $count T';
  }

  @override
  String get thisIsEbike => 'Das Bike ist elektrisch';

  @override
  String get checkHintFuel => 'z. B. Oktan 95, Shell V-Power, 14 L Tankinhalt';

  @override
  String get checkHintOilChange =>
      'z. B. Motul 7100 10W-40 synthetisch (1,2 L)';

  @override
  String get checkHintOilFilter => 'z. B. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'z. B. vorn: 110/70 R17 (DOT 2423), hinten: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'z. B. DID 520 X-Ring (114 Glieder), Motul Kettenpaste';

  @override
  String get checkHintChainTension =>
      'z. B. 25-30 mm Durchhang auf dem Seitenständer';

  @override
  String get checkHintBrakeFluid =>
      'z. B. Motul DOT 5.1 / DOT 4 Bremsflüssigkeit';

  @override
  String get checkHintFrontPads => 'z. B. Brembo Sinter 07BB38SA';

  @override
  String get checkHintRearPads =>
      'z. B. Nissin OEM Beläge / Bremsbacken hinten';

  @override
  String get checkHintSparkPlug => 'z. B. NGK CPR8EA-9, 0,8-0,9 mm Abstand';

  @override
  String get checkHintBattery => 'z. B. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant =>
      'z. B. Motul Motocool Expert 50:50 Fertigmischung';

  @override
  String get checkHintAirFilter => 'z. B. BMC / K&N auswaschbarer Luftfilter';

  @override
  String get checkHintOther =>
      'z. B. Marke, Daten, Teilenummern, Herstellungsdatum, Notizen...';

  @override
  String get placeAddedOnRideMap =>
      'Blitzer hinzugefügt. Er erscheint auf der Fahrtkarte.';

  @override
  String rideShareText(String link) {
    return 'Sieh dir diese Fahrt auf ThrottleIQ an: $link';
  }

  @override
  String get rideCardScanHint => 'Scannen und Fahrt ansehen';
}
