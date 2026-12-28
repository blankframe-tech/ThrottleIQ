// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get suggestedForYou => 'Förslag till dig';

  @override
  String get showMore => 'Visa fler';

  @override
  String get settingsTitle => 'Inställningar';

  @override
  String get riderFallbackName => 'Förare';

  @override
  String get appearanceSection => 'Utseende';

  @override
  String get languageSection => 'Språk';

  @override
  String get languageSystemLabel => 'Systemstandard';

  @override
  String get languageSystemDescription => 'Följ telefonen';

  @override
  String get emergencyContactsSection => 'Nödkontakter';

  @override
  String get emergencyContactsDescription =>
      'Används på ditt SafeQR-kort och för knappen Nödläge i Enkelt läge. ThrottleIQ upptäcker inte krascher och larmar ingen ännu.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ larmar ännu inte de här kontakterna automatiskt.';

  @override
  String get emergencyContactsAckTitle => 'Kontakterna larmas inte ännu';

  @override
  String get emergencyContactsAckBody =>
      'Kontakten är sparad, men ThrottleIQ kan ännu inte skicka sms eller mejl till personen efter en krasch. Tills det går: berätta för någon vilken väg du ska köra innan du ger dig av.';

  @override
  String get emergencyContactsAckAction => 'Jag förstår';

  @override
  String get emergencyContactsEmpty =>
      'Inga kontakter ännu – lägg till någon du litar på.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Kunde inte läsa in kontakter: $error';
  }

  @override
  String get addAction => 'Lägg till';

  @override
  String get cancelAction => 'Avbryt';

  @override
  String get addEmergencyContactTitle => 'Lägg till nödkontakt';

  @override
  String get contactNameField => 'Namn';

  @override
  String get contactPhoneField => 'Telefon';

  @override
  String get contactEmailFieldOptional => 'E-post (valfritt)';

  @override
  String get signOutAction => 'Logga ut';

  @override
  String get navSocialLabel => 'Socialt';

  @override
  String get navRidesLabel => 'Turer';

  @override
  String get navRecordLabel => 'Spela in';

  @override
  String get navPlacesLabel => 'Platser';

  @override
  String get navProfileLabel => 'Profil';

  @override
  String get bikePickerSheetTitle => 'Dagens hoj';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turer',
      one: '1 tur',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Byt';

  @override
  String get ridesStatLabel => 'Turer';

  @override
  String get kilometresStatLabel => 'Kilometer';

  @override
  String get dayStreakStatLabel => 'Dagar i rad';

  @override
  String get rideNotFoundMessage => 'Turen hittades inte';

  @override
  String get niceRideGreeting => 'Snyggt kört!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Snyggt kört, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'tid';

  @override
  String get avgSpeedStatLabel => 'snitt';

  @override
  String get maxSpeedStatLabel => 'max';

  @override
  String get movingStatLabel => 'i rörelse';

  @override
  String get jamStatLabel => 'i kö';

  @override
  String get scoreSmoothLabel => 'Mjukt';

  @override
  String get scoreSteadyLabel => 'Stabilt';

  @override
  String get scoreAggressiveLabel => 'Aggressivt';

  @override
  String get speedBandIdleLabel => 'Stilla';

  @override
  String get speedBandNormalLabel => 'Normalt';

  @override
  String get speedBandBriskLabel => 'Raskt';

  @override
  String get speedBandHardLabel => 'Hårt';

  @override
  String get speedOutlierTitle => 'Fortare än vanligt här';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Du var uppe i $riderKmh km/h på en del av turen – förare här brukar ligga runt $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Du var uppe i $riderMph mph på en del av turen – förare här brukar ligga runt $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Körpoäng';

  @override
  String get outOf100Label => 'av 100';

  @override
  String get hardBrakesStatLabel => 'hårdbromsar';

  @override
  String get rapidAccelStatLabel => 'hård acc.';

  @override
  String get highJerkStatLabel => 'ryck';

  @override
  String get routeSectionLabel => 'Rutt';

  @override
  String get saveAndDoneAction => 'Spara & klar';

  @override
  String get shareAction => 'Dela';

  @override
  String get rideReplayPlay => 'Spela upp turen';

  @override
  String get rideReplayPause => 'Pausa uppspelningen';

  @override
  String get exportJsonAction => 'Exportera JSON';

  @override
  String get exportGpxAction => 'Exportera GPX';

  @override
  String get exportCsvAction => 'Exportera CSV';

  @override
  String get exportFailedMessage => 'Exporten misslyckades';

  @override
  String get telemetrySectionLabel => 'Telemetri';

  @override
  String get ridingPaceLabel => 'Snittfart i rörelse';

  @override
  String get movingStoppedLabel => 'I rörelse / stilla';

  @override
  String get routeGpsDetailsLabel => 'Ruttens GPS-data';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spårpunkter',
      one: '1 spårpunkt',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Start';

  @override
  String get finishPointLabel => 'Mål';

  @override
  String get exploreFullRouteAction => 'Utforska hela rutten på kartan';

  @override
  String get saveAsRouteAction => 'Spara som rutt';

  @override
  String get mapExpandHintLabel => 'Tryck för att förstora';

  @override
  String get elevationGainLabel => 'Höjdmeter upp';

  @override
  String get elevationLossLabel => 'Höjdmeter ned';

  @override
  String get elevationProfileLabel => 'Höjdprofil';

  @override
  String get speedProfileLabel => 'Fartprofil';

  @override
  String get rideExportShareSubject => 'Turexport från ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Upptäck turer automatiskt';

  @override
  String get autoTrackingTileSubtitle =>
      'Loggar turen utan att du trycker på start. Drar ungefär 3–5 % batteri per dag när du inte kör.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Slå på platstjänster så att ThrottleIQ kan upptäcka turer.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Platsbehörighet krävs för att upptäcka turer. Tryck på INSTÄLLNINGAR, öppna Plats, välj ”Alltid” (Android: ”Tillåt alltid”), kom sedan tillbaka och slå på det här igen.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ behöver platsåtkomst i bakgrunden för att upptäcka turer. Tryck på INSTÄLLNINGAR, öppna Plats, välj ”Alltid” (Android: ”Tillåt alltid”), kom sedan tillbaka och slå på det här igen.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Kunde inte starta spårning i bakgrunden på den här enheten.';

  @override
  String get bikeConfirmationTitle => 'Vilken hoj var det?';

  @override
  String get bikeConfirmationBody =>
      'Vi upptäckte turen automatiskt och loggade den på din aktiva hoj. Bekräfta så att servicepåminnelserna stämmer.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Turen uppdaterad.';

  @override
  String get notAMotorcycleRideAction => 'Inte en mc-tur';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Inte en mc-tur?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Turen raderas och sträckan dras av från hojen, så att servicepåminnelserna stämmer. Om turen har delats tas även inlägget bort. Det går inte att ångra.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Loggad på $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Byt hoj';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Grupp';

  @override
  String get rideModeInviteFriendsAction => 'Bjud in vänner';

  @override
  String get rideModeJoinByCodeAction => 'Gå med via kod';

  @override
  String get joinRideByCodeTitle => 'Gå med i en tur';

  @override
  String get joinRideByCodeSubtitle =>
      'Ange koden på 6 tecken som du fått av den som skapade turen.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Gå med';

  @override
  String get joinRideCodeInvalidFormat =>
      'Det där ser inte ut som en giltig kod.';

  @override
  String get joinRideGenericError =>
      'Kunde inte gå med i turen. Kontrollera koden och försök igen.';

  @override
  String get shareRideCodeButtonTooltip => 'Dela turkod';

  @override
  String get shareRideCodeTitle => 'Dela turens kod';

  @override
  String get shareRideCodeSubtitle =>
      'Alla som har koden kan gå med så länge turen är aktiv.';

  @override
  String get shareRideCodeCopyAction => 'Kopiera kod';

  @override
  String get shareRideCodeShareAction => 'Dela';

  @override
  String get shareRideCodeCopied => 'Koden kopierad till urklipp';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Häng med på min ThrottleIQ-tur ”$rideName” – gå med via koden $code!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Ett skanningsbart kort med medicinsk info för räddningspersonal';

  @override
  String get safeQrIntro =>
      'Vem som helst kan skanna kortet med mobilkameran – utan app eller konto. Fyll i det du vill att räddningspersonal eller trafikpolis ska veta.';

  @override
  String get safeQrEmptyStateHint =>
      'Lägg till din blodgrupp nedan för att skapa kortet';

  @override
  String get safeQrMedicalInfoSection => 'Medicinsk info';

  @override
  String get safeQrBloodGroupField => 'Blodgrupp';

  @override
  String get safeQrBloodGroupHint => 't.ex. O+';

  @override
  String get safeQrAllergiesField => 'Allergier';

  @override
  String get safeQrConditionsField => 'Sjukdomar och tillstånd';

  @override
  String get safeQrMedicationsField => 'Aktuella mediciner';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (din första nödkontakt) tas med automatiskt.';
  }

  @override
  String get safeQrNoContactNote =>
      'Lägg till en nödkontakt ovan så tas den med på kortet automatiskt.';

  @override
  String get safeQrSaveAction => 'Spara';

  @override
  String get safeQrSavedMessage => 'SafeQR-info sparad.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Sparas privat på ditt konto, så att uppgifterna finns kvar efter en ominstallation eller på en ny telefon. Bara du kan se dem tills någon skannar QR-koden.';

  @override
  String get safeQrShareImageAction => 'Spara eller dela QR-bild';

  @override
  String get myQrTitle => 'Min QR-kod';

  @override
  String get myQrIntro =>
      'Förare som skannar koden följer dig. Det funkar med ThrottleIQ:s skanner eller vilken mobilkamera som helst.';

  @override
  String get myQrShareAction => 'Dela';

  @override
  String get myQrSaveAction => 'Spara bild';

  @override
  String myQrShareText(String link) {
    return 'Följ mig på ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'QR-koden sparad bland dina bilder.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ kan inte spara bland dina bilder. Tillåt åtkomst till bilder i Inställningar.';

  @override
  String get myQrImageFailed => 'Kunde inte skapa bilden av din QR-kod.';

  @override
  String get scanQrAction => 'Skanna QR';

  @override
  String get scanQrTitle => 'Skanna en förares QR';

  @override
  String get scanQrHint =>
      'Rikta kameran mot en annan förares QR-kod i ThrottleIQ för att följa föraren.';

  @override
  String get scanQrTorch => 'Ficklampa';

  @override
  String get scanQrCameraDenied =>
      'Kameraåtkomst är avstängd. Tillåt den i Inställningar för att skanna QR-koder.';

  @override
  String get scanQrCameraError => 'Kameran kunde inte starta.';

  @override
  String followLinkFollowed(String name) {
    return 'Nu följer du $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Du följer redan $name.';
  }

  @override
  String get followLinkSelf => 'Det där är din egen QR-kod.';

  @override
  String get followLinkInvalid => 'Det där är ingen förarkod från ThrottleIQ.';

  @override
  String get followLinkSignInFirst => 'Logga in så kan du följa föraren.';

  @override
  String get followLinkFailed =>
      'Kunde inte följa föraren. Kontrollera anslutningen och försök igen.';

  @override
  String get safeQrShareImageFailed => 'Kunde inte skapa QR-bilden.';

  @override
  String get weatherUnavailableTooltip => 'Väderdata saknas för den här turen';

  @override
  String get weatherUnavailableLabel => 'Väder saknas';

  @override
  String get overspeedSettingTitle => 'Gräns för fartvarning';

  @override
  String get overspeedSettingSubtitle =>
      'Vibration och varning på skärmen när du kör fortare än så här';

  @override
  String get alertFlashSettingTitle => 'Blinka på kartan vid varningar';

  @override
  String get alertFlashSettingSubtitle =>
      'Färgar turskärmen vid hårdbromsning, för hög fart och trötthet';

  @override
  String get iosAutoTrackingAdvisory =>
      'För att turer ska upptäckas utan avbrott på iOS: låt ThrottleIQ ligga kvar i bakgrunden i stället för att tvångsstänga den i appväxlaren.';

  @override
  String get recentDetectionsTitle => 'Historik för autospårning';

  @override
  String get recentDetectionsSubtitle =>
      'Se de senaste resorna som autospårningen sparat eller kasserat';

  @override
  String get recentDetectionsEmpty => 'Inga automatiska upptäckter ännu.';

  @override
  String get rejectionTooShort => 'Sträckan var för kort';

  @override
  String get rejectionTooSlow => 'Farten var för låg för att räknas som en tur';

  @override
  String get rejectionTooFewFixes => 'För få GPS-positioner';

  @override
  String get rejectionNoMovement => 'Ingen fordonsrörelse upptäcktes';

  @override
  String get rideAlertHardBraking => 'Ta det lugnt med bromsen';

  @override
  String get rideAlertRapidAccel => 'Mjukare på gasen';

  @override
  String get rideAlertOverspeed => 'Håll koll på farten';

  @override
  String get rideAlertFatigue => 'Dags för en paus';

  @override
  String get liveShareAgainAction => 'Dela länken igen';

  @override
  String get liveShareStopAction => 'Sluta dela nu';

  @override
  String get liveShareStopDescription =>
      'Länken slutar fungera. Turen fortsätter spelas in.';

  @override
  String get email => 'E-post';

  @override
  String get emailRequired => 'E-post krävs';

  @override
  String get invalidEmail => 'Ogiltig e-postadress';

  @override
  String get password => 'Lösenord';

  @override
  String get showPassword => 'Visa lösenord';

  @override
  String get passwordTooShort => 'Lösenordet är för kort';

  @override
  String get signIn => 'Logga in';

  @override
  String get orDivider => 'eller';

  @override
  String get continueWithGoogle => 'Fortsätt med Google';

  @override
  String get noAccountPrompt => 'Har du inget konto? ';

  @override
  String get signUp => 'Registrera dig';

  @override
  String get welcomeBack => 'Välkommen tillbaka';

  @override
  String get signInSubtitle => 'Logga in för att fortsätta spåra dina turer';

  @override
  String get startRide => 'Starta en tur';

  @override
  String get autoTracking => 'Autospårning';

  @override
  String get maintenance => 'Underhåll';

  @override
  String get thatUsernameTakenTry =>
      'Användarnamnet är upptaget – prova ett annat.';

  @override
  String errorWithDetail(Object e) {
    return 'Fel: $e';
  }

  @override
  String get whatShouldWeCall => 'Vad ska vi kalla dig?';

  @override
  String get addFirstBike => 'Lägg till din första hoj';

  @override
  String get nameHandleSoCommunity =>
      'Ditt namn och @användarnamn så att andra kan hitta dig.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ håller koll på turer och underhåll för varje hoj.';

  @override
  String get continueAction => 'Fortsätt →';

  @override
  String get addBikeTakeTour => 'Lägg till hoj & ta rundturen';

  @override
  String get backArrow => '← Tillbaka';

  @override
  String get skipNow => 'Hoppa över nu';

  @override
  String get fullName => 'Fullständigt namn *';

  @override
  String get eGRahimHossain => 't.ex. Rahim Hossain';

  @override
  String get nameRequired => 'Namn krävs';

  @override
  String get username => 'Användarnamn *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Bokstäver, siffror, understreck · 3–20 tecken';

  @override
  String get n320CharactersLetters =>
      '3–20 tecken: bokstäver, siffror, understreck';

  @override
  String get brand => 'Märke *';

  @override
  String get model => 'Modell *';

  @override
  String get year => 'Årsmodell';

  @override
  String get engineCc => 'Motor (cc)';

  @override
  String get exitDemo => 'Avsluta demo';

  @override
  String get yourInfo => 'Om dig';

  @override
  String get yourBike => 'Din hoj';

  @override
  String get featureTour => 'Rundtur';

  @override
  String get createAccount => 'Skapa konto';

  @override
  String get back => 'Tillbaka';

  @override
  String get joinThrottleiq => 'Gå med i ThrottleIQ';

  @override
  String get trackEveryRideRemember => 'Spåra varje tur, minns varje mil';

  @override
  String get n6Characters => 'Minst 6 tecken';

  @override
  String get min6Characters => 'Minst 6 tecken';

  @override
  String get confirmPassword => 'Bekräfta lösenord';

  @override
  String get passwordsDoNotMatch => 'Lösenorden stämmer inte överens';

  @override
  String get signUpWithGoogle => 'Registrera dig med Google';

  @override
  String get alreadyHaveAccount => 'Har du redan ett konto? ';

  @override
  String get rideSmarterTrackDeeper => 'Kör smartare. Se mer.';

  @override
  String get skipTour => 'Hoppa över';

  @override
  String get addBike => 'Lägg till hoj';

  @override
  String get active => 'AKTIV';

  @override
  String get distance => 'STRÄCKA';

  @override
  String get directions => 'Vägbeskrivning';

  @override
  String get backTour => 'Till rundturen';

  @override
  String get next => 'Nästa →';

  @override
  String get closeGuide => 'Stäng guiden';

  @override
  String get throttleiqLiveRide => 'Livetur i ThrottleIQ';

  @override
  String get liveSharingStopped => 'Livedelningen avslutad';

  @override
  String get discardThisRide => 'Kassera turen?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance under $duration raderas. Turen sparas inte i historiken och går inte att återställa.';
  }

  @override
  String get keepRecording => 'Fortsätt spela in';

  @override
  String get discard => 'Kassera';

  @override
  String get liveSharing => 'Livedelning på';

  @override
  String get turnShareLiveLocation => 'Slå på & dela liveposition';

  @override
  String get distanceLabel => 'Sträcka';

  @override
  String get avgSpeed => 'Snittfart';

  @override
  String get confidence => 'Tillförlitlighet';

  @override
  String get resume => 'Återuppta';

  @override
  String get pause => 'Pausa';

  @override
  String get endRide => 'Avsluta tur';

  @override
  String get discardRide => 'Kassera tur';

  @override
  String get rideKeptFromLast => 'Turen finns kvar sedan sist';

  @override
  String get resumeCarryDiscardIt =>
      'Återuppta för att fortsätta, eller kassera den och börja om.';

  @override
  String get crashDetected => 'KRASCH UPPTÄCKT';

  @override
  String get okEmergencyContactsWill =>
      'Är du OK? Om du inte svarar innan tiden går ut sparas turen som en möjlig krasch. ThrottleIQ kontaktar ingen åt dig.';

  @override
  String get seconds => 'sekunder';

  @override
  String get imOk => 'JAG ÄR OK';

  @override
  String get brakeCaps => 'BROMS';

  @override
  String get accelCaps => 'GAS';

  @override
  String get turnOnLocation => 'Slå på Plats';

  @override
  String get openAppSettings => 'Öppna appinställningar';

  @override
  String get reportProblem => 'Rapportera ett problem';

  @override
  String get noBikeYet => 'Ingen hoj ännu';

  @override
  String get addBikeRideThrottleiq =>
      'Lägg till hojen du kör så kan ThrottleIQ börja hålla koll på den.';

  @override
  String get addABike => 'Lägg till en hoj';

  @override
  String get backgroundLocation => 'Plats i bakgrunden';

  @override
  String get backgroundLocationRationale =>
      'När ”Upptäck turer automatiskt” är på samlar ThrottleIQ in platsdata för att upptäcka och spela in dina turer, även när appen är stängd eller inte används. Appen känner först efter rörelse och slår på GPS först när du färdas i ett fordon. På nästa skärm ombeds du ge platsåtkomst med ”Tillåt alltid”. Du kan stänga av det här när som helst i Inställningar.';

  @override
  String get notNow => 'Inte nu';

  @override
  String get continueLabel => 'Fortsätt';

  @override
  String get turnOnCaps => 'SLÅ PÅ';

  @override
  String get settingsCaps => 'INSTÄLLNINGAR';

  @override
  String get close => 'Stäng';

  @override
  String get fetchingRoute => 'Hämtar rutt…';

  @override
  String get routeNotAvailable => 'Rutten är inte tillgänglig';

  @override
  String get zoomIn => 'Zooma in';

  @override
  String get zoomOut => 'Zooma ut';

  @override
  String get recenterRoute => 'Centrera rutten';

  @override
  String get fullscreenMap => 'Karta i helskärm';

  @override
  String get rideRecorded => 'Tur inspelad';

  @override
  String get unknownDate => 'Okänt datum';

  @override
  String get savedCaps => 'SPARAD';

  @override
  String get discardedCaps => 'KASSERAD';

  @override
  String get briefTripNotClassified => 'Kort resa, räknades inte som tur';

  @override
  String get activeHours => 'Aktiva tider';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Letar bara efter turer mellan $startMinutes och $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Letar efter turer hela dagen.';

  @override
  String get fromLabel => 'Från';

  @override
  String get untilLabel => 'Till';

  @override
  String get startTimeMustBe => 'Starttiden måste vara före sluttiden.';

  @override
  String get endRideQuestion => 'Avsluta turen?';

  @override
  String get rideWillBeSaved => 'Turen sparas.';

  @override
  String get shareRideAfterSaving => 'Dela turen när den har sparats';

  @override
  String get keepRiding => 'Fortsätt köra';

  @override
  String endRideCutIdle(String time) {
    return 'Avsluta kl. $time, när hojen stannade';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Tar inte med de sista $minutes min, när du inte satt på hojen.';
  }

  @override
  String get endRidePressHold => 'Avsluta tur. Håll inne.';

  @override
  String get keepHolding => 'Fortsätt hålla…';

  @override
  String get holdEndRide => 'Håll inne för att avsluta';

  @override
  String get startRidePressHold => 'Starta tur. Håll inne.';

  @override
  String get goCaps => 'KÖR';

  @override
  String get holdCaps => 'HÅLL';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ spelar in din tur i bakgrunden';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ upptäckte en tur och spelar in den';

  @override
  String get rideRecordingActive => 'Turen spelas in';

  @override
  String get rideDetected => 'Tur upptäckt';

  @override
  String get recordingLocationOff =>
      'Plats är avstängd. Slå på platstjänster för att starta en tur.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ behöver platsbehörighet för att spåra turen. Ge den i Inställningar.';

  @override
  String get addBikeBeforeRecording =>
      'Lägg till en hoj innan du spelar in en tur.';

  @override
  String get recordingStartFailed => 'Kunde inte starta turen. Försök igen.';

  @override
  String get aRider => 'En förare';

  @override
  String get followUnnamedRider => 'den här föraren';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Livepositioner är inte tillgängliga: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Platsbehörighet är avstängd – gruppen kan inte se dig. Du kan fortfarande se dem.';

  @override
  String locationUnavailable(Object e) {
    return 'Platsen är inte tillgänglig: $e';
  }

  @override
  String get leaveGroupRide => 'Lämna gruppturen?';

  @override
  String get othersStopSeeingPosition =>
      'De andra slutar se din position. Din egen inspelning fortsätter – avsluta den från turskärmen.';

  @override
  String get stay => 'Stanna';

  @override
  String get leave => 'Lämna';

  @override
  String couldntLeave(Object e) {
    return 'Kunde inte lämna: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Mikrofonåtkomst är avstängd – du kan fortfarande höra gruppen.';

  @override
  String couldntStartRecording(Object e) {
    return 'Kunde inte starta inspelningen: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Kunde inte skicka röstmeddelandet: $e';
  }

  @override
  String get groupRide => 'Grupptur';

  @override
  String get thisGroupRideNo => 'Gruppturen finns inte längre.';

  @override
  String get recordingReleaseSend => 'Spelar in – släpp för att skicka';

  @override
  String playing(Object note) {
    return 'Spelar upp $note…';
  }

  @override
  String get holdTalk => 'Håll inne för att prata';

  @override
  String get unmuteVoiceNotes => 'Slå på röstmeddelanden';

  @override
  String get muteVoiceNotes => 'Tysta röstmeddelanden';

  @override
  String get nobodyThisRideYet => 'Ingen är med på turen ännu.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Kör – $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Inbjudna – $pendingCount väntar';
  }

  @override
  String get hasntJoinedYet => 'Har inte gått med ännu';

  @override
  String get groupRideNoPosition => 'ingen position ännu';

  @override
  String get groupRidePositionAgeUnknown => 'positionens ålder okänd';

  @override
  String groupRideLastSeen(String ago) {
    return 'sågs $ago';
  }

  @override
  String get groupRideShowEveryone => 'Visa alla på kartan';

  @override
  String you(Object userName) {
    return '$userName (du)';
  }

  @override
  String get waitingFirstPosition => 'Väntar på första positionen…';

  @override
  String get deleteSharedRide => 'Radera delad tur?';

  @override
  String get thisRemovesItFrom =>
      'Turen tas bort från flödet för alla. Din lokala turhistorik påverkas inte.';

  @override
  String get sharedRideDeleteFailed =>
      'Kunde inte radera den delade turen. Kontrollera anslutningen och försök igen.';

  @override
  String get sharedPostNotRemoved =>
      'Turen är raderad, men det delade inlägget kunde inte tas bort. Radera det från Mina delade turer när du är online.';

  @override
  String get delete => 'Radera';

  @override
  String get mySharedRides => 'Mina delade turer';

  @override
  String get haventSharedAnyRides => 'Du har inte delat några turer ännu';

  @override
  String get pinToProfile => 'Fäst på profilen';

  @override
  String get unpinFromProfile => 'Lossa från profilen';

  @override
  String get pinnedRidesHeading => 'Fästa';

  @override
  String get longestRideStat => 'längsta tur';

  @override
  String get dayStreakStat => 'dagar i rad';

  @override
  String pinLimitReached(int count) {
    return 'Du kan fästa upp till $count turer';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Kunde inte uppdatera fästa turer: $error';
  }

  @override
  String get sharedRidesHeading => 'Delade turer';

  @override
  String get noSharedRidesYet => 'Inga delade turer ännu';

  @override
  String get notifications => 'Aviseringar';

  @override
  String get noNotificationsYet => 'Inga aviseringar ännu';

  @override
  String couldntJoinRide(Object e) {
    return 'Kunde inte gå med i turen: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · tryck för att gå med';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · tryck för att visa';
  }

  @override
  String get anyoneThrottleiq => 'Alla på ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Gäller även dem som börjar följa dig senare. Man kan följa dig utan ditt godkännande.';

  @override
  String get routeEndsHiddenNote =>
      'Kartan döljer området runt turens start och mål, men det dolda området är ungefärligt och ingen exakt gräns.';

  @override
  String get ridersFollowEachOther => 'Förare som du följer och som följer dig';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Du kan lägga till upp till $maxRidePhotos foton. Ta bort ett för att lägga till ett nytt.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Högst $maxRidePhotos foton per tur – de första $remaining behölls.';
  }

  @override
  String get rideShared => 'Turen är delad';

  @override
  String get savedWellPostIt =>
      'Sparad – vi lägger upp den när du är online igen';

  @override
  String failedShareRide(Object e) {
    return 'Kunde inte dela turen: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Lägg till upp till $maxRidePhotos foton på turen eller hojen';
  }

  @override
  String get shareRide => 'Dela tur';

  @override
  String get saySomethingAboutThis => 'Skriv något om turen';

  @override
  String get sharePreviewLabel => 'Så här blir det';

  @override
  String get photosOptional => 'Foton (valfritt)';

  @override
  String get whoCanSeeThis => 'Vem kan se det här';

  @override
  String get saveAsRoute => 'Spara som rutt';

  @override
  String get routeSavedMyRoutes => 'Rutten sparad i Mina rutter!';

  @override
  String failedPostComment(Object e) {
    return 'Kunde inte publicera kommentaren: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Rösten gick inte fram: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Kunde inte spara rutten: $e';
  }

  @override
  String get rideDetails => 'Turdetaljer';

  @override
  String get rideNotFoundRemoved => 'Turen saknas eller är borttagen';

  @override
  String get reportRide => 'Rapportera tur';

  @override
  String get noGpsTrackAvailable => 'Det finns inget GPS-spår för turen';

  @override
  String get speedPerformanceDetails => 'Fart & prestanda';

  @override
  String get maxSpeed => 'Toppfart';

  @override
  String get duration => 'Tid';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount spårpunkter',
      one: '1 spårpunkt',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Start: ';

  @override
  String get finishColon => 'Mål: ';

  @override
  String get ridePhotos => 'Foton från turen';

  @override
  String get upvote => 'Rösta upp';

  @override
  String get downvote => 'Rösta ned';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments kommentarer',
      one: '1 kommentar',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe =>
      'Inga kommentarer ännu. Bli först med att kommentera!';

  @override
  String get addComment => 'Skriv en kommentar...';

  @override
  String get send => 'Skicka';

  @override
  String get searchRidersForums => 'Sök förare och forum';

  @override
  String get messages => 'Meddelanden';

  @override
  String get feed => 'Flöde';

  @override
  String get forums => 'Forum';

  @override
  String get peopleTabLabel => 'Personer';

  @override
  String get ridingNowSectionTitle => 'KÖR JUST NU';

  @override
  String get searchRidersHint => 'Sök förare på namn eller @användarnamn';

  @override
  String get notFollowingAnyoneYet =>
      'Du följer ingen ännu. Sök ovan för att hitta förare.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Inget hittades för ”$query”.\nProva ett namn, ett @användarnamn, en e-postadress eller ett forumnamn.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Kunde inte söka efter förare: $error';
  }

  @override
  String get noRidersMatchThat => 'Inga förare matchar sökningen.';

  @override
  String couldntSearchForums(Object error) {
    return 'Kunde inte söka i forum: $error';
  }

  @override
  String get noForumsMatchThat => 'Inga forum matchar sökningen.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount följare',
      one: '1 följare',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount inlägg',
      one: '1 inlägg',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Inget från dem du följer ännu';

  @override
  String get noRidesYet => 'Inga turer ännu';

  @override
  String get searchRidersAboveFollow =>
      'Sök efter förare ovan och följ dem, så fylls det på här.';

  @override
  String get shareRideFromIts =>
      'Dela en tur från dess sammanfattning så är du igång.';

  @override
  String get tryAgain => 'Försök igen';

  @override
  String get youreAllCaughtUp => 'Du har sett allt';

  @override
  String get details => 'Detaljer';

  @override
  String get noCommentsYet => 'Inga kommentarer ännu';

  @override
  String get following => 'Följer';

  @override
  String get follow => 'Följ';

  @override
  String get rideWithFriends => 'Kör med vänner';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends valda';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Välj $minGroupRideFriends–$maxGroupRideFriends förare. Din tur börjar spelas in direkt; de går med via sina aviseringar.';
  }

  @override
  String get usernameEmail => 'Namn, @användarnamn eller e-post';

  @override
  String get startGroupRide => 'Starta grupptur';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Starta grupptur med $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Sök på namn, @användarnamn eller e-post';

  @override
  String get noRidersFound => 'Inga förare hittades';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Grupptur med $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Kunde inte starta gruppturen: $e';
  }

  @override
  String get signCreateForum => 'Logga in för att skapa ett forum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Kunde inte skapa forumet: $e';
  }

  @override
  String get createForum => 'Skapa ett forum';

  @override
  String get eGSundayBreakfast => 't.ex. Söndagsfrukost på hoj';

  @override
  String get descriptionOptional => 'Beskrivning (valfritt)';

  @override
  String get whatsThisForumAbout => 'Vad handlar forumet om?';

  @override
  String get youllBeAbleModerate =>
      'Du kan moderera inlägg här och göra andra förare till ansvariga.';

  @override
  String get create => 'Skapa';

  @override
  String failedPostReply(Object e) {
    return 'Kunde inte publicera svaret: $e';
  }

  @override
  String get post => 'Publicera';

  @override
  String get postNotFound => 'Inlägget hittades inte';

  @override
  String get noRepliesYetBe =>
      'Inga svar ännu – bli först med att hjälpa till.';

  @override
  String get writeReply => 'Skriv ett svar...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Sluta följa';

  @override
  String get manageMaintainers => 'Hantera ansvariga';

  @override
  String get newPost => 'Nytt inlägg';

  @override
  String get noPostsYet => 'Inga inlägg ännu';

  @override
  String get beFirstAskQuestion =>
      'Bli först med att ställa en fråga eller dela något.';

  @override
  String get title => 'Rubrik';

  @override
  String get titleRequired => 'Rubrik krävs';

  @override
  String get whatsGoing => 'Vad är på gång?';

  @override
  String get saySomethingBeforePosting => 'Skriv något innan du publicerar';

  @override
  String get couldntRecordVoteCheck =>
      'Kunde inte registrera din röst – kontrollera anslutningen och försök igen.';

  @override
  String get deletePostQuestion => 'Radera inlägget?';

  @override
  String get thisRemovesPostIts =>
      'Inlägget och svaren på det tas bort från forumet. Det går inte att ångra.';

  @override
  String couldNotDelete(Object e) {
    return 'Kunde inte radera: $e';
  }

  @override
  String get deletePost => 'Radera inlägg';

  @override
  String get reportPost => 'Rapportera inlägg';

  @override
  String fromUser(Object displayName) {
    return 'från $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Kunde inte uppdatera ansvariga: $e';
  }

  @override
  String get maintainers => 'Ansvariga';

  @override
  String get maintainersCanDeletePosts =>
      'Ansvariga kan radera inlägg och svar i det här forumet.';

  @override
  String get noMaintainersYet => 'Inga ansvariga ännu.';

  @override
  String get remove => 'Ta bort';

  @override
  String get addByRiderUid => 'Lägg till med förarens UID';

  @override
  String couldNotOpenForum(Object e) {
    return 'Kunde inte öppna forumet: $e';
  }

  @override
  String get yourBikes => 'Dina hojar';

  @override
  String get addBikeGarageSee =>
      'Lägg till en hoj i garaget för att se dess forum här.';

  @override
  String get riderForums => 'Förarnas forum';

  @override
  String get noRiderMadeForums =>
      'Inga forum skapade av förare ännu. Skapa det första.';

  @override
  String get findForum => 'Hitta ett forum';

  @override
  String get searchBrandEG => 'Sök ett märke, t.ex. Yamaha';

  @override
  String get searchForums => 'Sök forum';

  @override
  String get brands => 'Märken';

  @override
  String get topics => 'Ämnen';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount inlägg',
      one: '1 inlägg',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount följare',
      one: '1 följare',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Aviseringsinställningar';

  @override
  String get newMessage => 'Nytt meddelande';

  @override
  String get newMessageTitle => 'Nytt meddelande';

  @override
  String get noMessagesYet => 'Inga meddelanden ännu';

  @override
  String get startConversation => 'Starta en konversation';

  @override
  String get loading => 'Läser in...';

  @override
  String get sayHi => 'Säg hej!';

  @override
  String get searchRiderByUsername =>
      'Sök förare på namn, @användarnamn eller e-post...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Inga förare hittades för ”$text”';
  }

  @override
  String get retry => 'Försök igen';

  @override
  String get chat => 'Chatt';

  @override
  String get cantMessageThisRider => 'Du kan inte skriva till den här föraren';

  @override
  String get deletedRider => 'Raderad förare';

  @override
  String get chatPeerDeleted => 'Den här föraren har raderat sitt konto';

  @override
  String get messageDeleted => 'Meddelandet raderat';

  @override
  String get messageHint => 'Meddelande...';

  @override
  String get spamMisleading => 'Spam eller vilseledande';

  @override
  String get harassmentBullying => 'Trakasserier eller mobbning';

  @override
  String get hateSpeech => 'Hatpropaganda';

  @override
  String get inappropriateContent => 'Olämpligt innehåll';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Rapporten har skickats. Vi granskar den inom kort.';

  @override
  String failedSubmitReport(Object e) {
    return 'Kunde inte skicka rapporten: $e';
  }

  @override
  String get report => 'Rapportera';

  @override
  String get whyReportingThis => 'Varför rapporterar du det här?';

  @override
  String get reportReviewPromise =>
      'En människa läser varje rapport inom 24 timmar. Ditt namn visas inte för föraren du rapporterar.';

  @override
  String get communityRules => 'Regler för communityn';

  @override
  String get additionalDetailsOptional => 'Fler detaljer (valfritt)';

  @override
  String get submitReport => 'Skicka rapport';

  @override
  String get audiencePublic => 'Offentligt';

  @override
  String get audienceFollowers => 'Följare';

  @override
  String get audienceMutual => 'Ömsesidiga';

  @override
  String get selfHarm => 'Självskada';

  @override
  String get otherReason => 'Annat';

  @override
  String followMyRideLive(String url) {
    return 'Följ min tur live: $url';
  }

  @override
  String get logServiceTitle => 'Logga service';

  @override
  String get serviceType => 'Typ av service';

  @override
  String get whatDidService => 'Vad har du servat? *';

  @override
  String get eGRadiatorFlush => 't.ex. byte av kylarvätska';

  @override
  String get nameService => 'Ge servicen ett namn';

  @override
  String get odometerKm => 'Mätarställning (km) *';

  @override
  String get requiredField => 'Krävs';

  @override
  String get invalidNumber => 'Ogiltigt tal';

  @override
  String get odometerSyncFailed =>
      'Kunde inte synka mätarställningen. Försök igen.';

  @override
  String get visitSaveFailed => 'Kunde inte spara besöket. Försök igen.';

  @override
  String get costOptional => 'Kostnad (valfritt)';

  @override
  String get notesOptional => 'Anteckningar (valfritt)';

  @override
  String configuredSpec(Object specNote) {
    return 'Angiven specifikation: $specNote';
  }

  @override
  String get eGOctane95 => 't.ex. 95 oktan, tankade 12 L, macken hemma...';

  @override
  String get eGUsedMotul => 't.ex. använde Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Infoga specifikation: $specNote';
  }

  @override
  String get saveServiceLog => 'Spara service';

  @override
  String get yourMotorcycle => 'Din motorcykel';

  @override
  String get setupMaintenance => 'Ställ in underhåll';

  @override
  String get editTrackedChecks => 'Redigera kontroller';

  @override
  String get skip => 'Hoppa över';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Vad vill du hålla koll på för $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Välj de delar som ThrottleIQ ska bevaka. Vi beräknar slitaget utifrån din mätarställning och meddelar dig innan det är dags för service.';

  @override
  String get recommended => 'Rekommenderas';

  @override
  String get selectAll => 'Markera alla';

  @override
  String get clear => 'Rensa';

  @override
  String trackChecks(Object enabledCount) {
    return 'Bevaka $enabledCount kontroller';
  }

  @override
  String get savePreferences => 'Spara inställningar';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory av $categoryItemsCount aktiva';
  }

  @override
  String get noActiveBike => 'Ingen aktiv hoj';

  @override
  String get addMotorcycleGarageTrack =>
      'Lägg till en motorcykel i garaget för att hålla koll på underhållet.';

  @override
  String get syncOdo => 'Synka mätare';

  @override
  String get customize => 'Anpassa';

  @override
  String get log => 'Logga';

  @override
  String get resetServiceLog => 'Nollställ servicelogg';

  @override
  String get trackedChecks => 'Bevakade kontroller';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount bevakas';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Alla ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Åtgärda ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Inga kontroller bevakas ännu. Tryck på ”Anpassa” ovan för att välja kontroller.';

  @override
  String get noChecksMatchingThis => 'Inga kontroller matchar filtret.';

  @override
  String get serviceHistory => 'Servicehistorik';

  @override
  String total(Object totalCost) {
    return 'Totalt: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Ingen service loggad ännu.';

  @override
  String get whenServiceBikeLog =>
      'När du servar hojen, logga det här så börjar intervallen om.';

  @override
  String get switchBike => 'Byt hoj';

  @override
  String get switchAction => 'Byt';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Underhåll rekommenderas omgående';

  @override
  String get upcomingScheduledMaintenance => 'Planerat underhåll på gång';

  @override
  String get allSystemsNominal => 'Allt ser bra ut';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Alla $total bevakade delar är i gott skick';
  }

  @override
  String get dueSoonTitle => 'Snart dags';

  @override
  String get whatWouldLikeMaintain => 'Vad vill du hålla koll på?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Alla vill inte bevaka allt. Välj det som är viktigt för $displayName, eller tryck för att ändra intervall och lägga till specifikationer (oljemärke, däckens datum/dimension):';
  }

  @override
  String get essentials4 => 'Det viktigaste (4)';

  @override
  String get all8Items => 'Alla 8 punkter';

  @override
  String get savingPreferences => 'Sparar inställningar...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Börja bevaka ($enabledCount punkter)';
  }

  @override
  String get seeAll20Checks => 'Se alla 20+ kontroller & avancerade val';

  @override
  String get dueSoon => 'Snart dags';

  @override
  String intervalEvery(Object imperial) {
    return 'Intervall: $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Senast gjort: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Ingen tidigare service registrerad';

  @override
  String get edit => 'Redigera';

  @override
  String get deleteLog => 'Radera logg';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Vill du verkligen radera posten $displayLabel?';
  }

  @override
  String get trackDashboard => 'Bevaka i översikten';

  @override
  String get calculateWearMonitorInterval =>
      'Beräkna slitage och bevaka intervall';

  @override
  String get serviceInterval => 'Serviceintervall';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervall i sträcka ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Ange ett positivt tal';

  @override
  String get specificationsExtraInfo => 'Specifikationer & extra info';

  @override
  String get optionalText => 'Valfri text';

  @override
  String get specsOilGradeTyre =>
      'Specifikationer (oljeklass, däckdimension & datum...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Syns på underhållskortet så att du snabbt hittar det.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Mätarställningen synkad till $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Synka mätarställning';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Synka ThrottleIQ med $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Har du kört offline eller utan att telefonen spårade? Fota hojens instrumentpanel/hastighetsmätare eller skriv in den aktuella mätarställningen nedan.';

  @override
  String get scanningInstrumentCluster => 'Läser av instrumentpanelen...';

  @override
  String get takePhoto => 'Ta foto';

  @override
  String get fromPhotos => 'Från Bilder';

  @override
  String get currentAppOdometer => 'Mätarställning i appen:';

  @override
  String get physicalInstrumentClusterReading => 'Mätarställning på hojen *';

  @override
  String get enterValidPositiveNumber => 'Ange ett giltigt positivt tal';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit tillagda (körning offline inräknad)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit mindre (utgångsvärdet justeras)';
  }

  @override
  String get confirmSyncOdometer => 'Bekräfta & synka';

  @override
  String get resetSelectedItems => 'Nollställ valda punkter?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'Det här loggar ”$label” som servat i dag vid hojens aktuella mätarställning och räknar om nästa servicedatum. Tidigare historik finns kvar.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'Det här loggar $selectedCount punkter som servade i dag vid hojens aktuella mätarställning och räknar om nästa servicedatum. Tidigare historik finns kvar.';
  }

  @override
  String get reset => 'Nollställ';

  @override
  String get n1ItemResetServiced =>
      '1 punkt nollställd och loggad som servad i dag.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count punkter nollställda och loggade som servade i dag.';
  }

  @override
  String get resetServiceLogTitle => 'Nollställ servicelogg';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Bocka för det du just har servat på $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Valda punkter loggas som servade i dag vid aktuell mätarställning och nästa servicedatum räknas om. Inget raderas.';

  @override
  String get noTrackedChecksYet =>
      'Inga kontroller bevakas ännu. Lägg till några under ”Anpassa” först.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount av $remindersCount valda';
  }

  @override
  String get selectItemsReset => 'Välj punkter att nollställa';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Senast gjort för $kmSinceService $unit sedan';
  }

  @override
  String get cropBikePhoto => 'Beskär hojens foto';

  @override
  String get bikeAdded => 'Hojen är tillagd.';

  @override
  String get setServiceIntervals => 'Ange serviceintervall';

  @override
  String get editBike => 'Redigera hoj';

  @override
  String get addPhoto => 'Lägg till foto';

  @override
  String get crop => 'Beskär';

  @override
  String get replace => 'Byt ut';

  @override
  String odometerReadingKm(String unit) {
    return 'Mätarställning ($unit)';
  }

  @override
  String get bikeColor => 'Hojens färg';

  @override
  String get saveChanges => 'Spara ändringar';

  @override
  String get bikeNotFound => 'Hojen hittades inte';

  @override
  String archived(Object displayName) {
    return '$displayName (arkiverad)';
  }

  @override
  String get discussThisBike => 'Diskutera hojen';

  @override
  String get unarchiveBike => 'Avarkivera hoj';

  @override
  String get archiveDeleteBike => 'Arkivera eller radera hoj';

  @override
  String get totalDistance => 'Total sträcka';

  @override
  String get totalRides => 'Antal turer';

  @override
  String get odometer => 'Mätarställning';

  @override
  String get engine => 'Motor';

  @override
  String get rideHistory => 'Turhistorik';

  @override
  String get importGpxAction => 'Importera GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Turen importerad: $distance. Den räknas nu in i hojens sträcka.';
  }

  @override
  String get gpxImportTooLarge =>
      'Filen är för stor för att importeras (högst 10 MB eller 100 000 punkter).';

  @override
  String get gpxImportNotGpx => 'Det här är ingen GPX-fil.';

  @override
  String get gpxImportNoTrack =>
      'GPX-filen har inget spår med tider att importera.';

  @override
  String get gpxImportOverlapsRide =>
      'Du har redan en tur vid den här tiden, så den här importerades inte.';

  @override
  String get noRidesYetThis => 'Inga turer med den här hojen ännu';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Ta bort $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'När du arkiverar hojen döljs den i garaget och när du väljer hoj. Efter 90 dagar raderas hojen och alla dess turer och loggar permanent. Fram till dess kan du avarkivera den.';

  @override
  String get deleteBikeAllIts => 'Radera hojen och alla dess turer';

  @override
  String get archiveBikeKeepRides => 'Arkivera hojen (behåll turerna)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Kunde inte arkivera hojen: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Kunde inte radera hojen: $e';
  }

  @override
  String get bikeBackGarage => 'Hojen är tillbaka i garaget';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Kunde inte avarkivera hojen: $e';
  }

  @override
  String get deleteBikeQuestion => 'Radera hojen och alla dess turer?';

  @override
  String get usingDefaultServiceIntervals =>
      'Använder förvalda serviceintervall';

  @override
  String get serviceMaintenance => 'Service & underhåll';

  @override
  String nextSummary(Object summary) {
    return 'Nästa: $summary';
  }

  @override
  String get intervals => 'Intervall';

  @override
  String get viewAll => 'Visa alla';

  @override
  String get yourBikesTitle => 'Dina hojar';

  @override
  String get viewProfile => 'Visa profil';

  @override
  String get myPlaces => 'Mina platser';

  @override
  String get noBikesYet => 'Inga hojar ännu';

  @override
  String get addFirstBikeGet => 'Lägg till din första hoj för att komma igång';

  @override
  String get setActive => 'Gör aktiv';

  @override
  String get totalLower => 'totalt';

  @override
  String get ridesLower => 'turer';

  @override
  String get lastRide => 'senaste tur';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Arkiverade hojar ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount turer · $totalDistanceM';
  }

  @override
  String get unarchive => 'Avarkivera';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Hojar i dvala ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Påminnelser pausade';

  @override
  String get hibernatedRemindersPausedLong =>
      'I dvala: servicepåminnelserna är pausade. Väck hojen för att se vad som behöver göras; tidsbaserade kontroller fortsätter där de pausades.';

  @override
  String get wakeBike => 'Väck';

  @override
  String get hibernateBike => 'Lägg i dvala';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (i dvala)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Lägga $bikeName i dvala?';
  }

  @override
  String get hibernateBikeBody =>
      'För en hoj som står ett tag, till exempel under en renovering. Inget raderas: turer, stories, loggar och foton finns kvar. Hojen försvinner från garagelistan och när du väljer hoj, och alla servicepåminnelser pausas. Väck den när du vill från ”Hojar i dvala” längst ned i garaget; tidsbaserade kontroller fortsätter där de pausades.';

  @override
  String get bikeHibernatedSnack =>
      'Hojen ligger i dvala. Påminnelser pausade.';

  @override
  String get myFollowers => 'Mina följare';

  @override
  String get onlyMe => 'Bara jag';

  @override
  String get blockedUsers => 'Blockerade användare';

  @override
  String get noBlockedUsers => 'Inga blockerade användare';

  @override
  String get errorLoadingUser => 'Kunde inte läsa in användaren';

  @override
  String get unknownUser => 'Okänd användare';

  @override
  String get unblock => 'Avblockera';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Kunde inte spara profilen: $e';
  }

  @override
  String get editProfile => 'Redigera profil';

  @override
  String get displayName => 'Visningsnamn';

  @override
  String get nickname => 'Smeknamn';

  @override
  String get shownCardsFeed => 'Visas på kort & i flödet';

  @override
  String get usernameField => 'Användarnamn';

  @override
  String get n320LettersNumbers => '3–20 bokstäver, siffror eller understreck';

  @override
  String get bio => 'Om mig';

  @override
  String get whoCanSeeProfile => 'Vem kan se min profil';

  @override
  String get everyone => 'Alla';

  @override
  String get mutuals => 'Ömsesidiga följare';

  @override
  String get whoCanSeeBikes => 'Vem kan se mina hojar';

  @override
  String get garageProfileSeparateFrom =>
      'Ditt garage på profilen. Ställs in separat från vem som kan se själva profilen.';

  @override
  String get tellRidersAboutYourself => 'Berätta om dig själv för andra förare';

  @override
  String get goodBioGetsMore => 'En bra presentation ger dig fler följare.';

  @override
  String get eGFzS =>
      't.ex. ”Kör FZ-S i Göteborg. Tur varje helg. Kaffe & kurvor.”';

  @override
  String get saveBio => 'Spara presentation';

  @override
  String get privacySafety => 'Integritet & säkerhet';

  @override
  String get manageAccountsHaveBlocked => 'Hantera konton du har blockerat';

  @override
  String get seeDemoFeatureTour => 'Se demo & rundtur';

  @override
  String get replayInteractiveFeatureGuides =>
      'Kör de interaktiva guiderna och säkerhetsgenomgången igen';

  @override
  String get sendBugReport => 'Skicka felrapport';

  @override
  String get somethingBrokenLetTeam => 'Något som strular? Berätta för teamet';

  @override
  String get deleteAccount => 'Radera konto';

  @override
  String get deleteAccountQuestion => 'Radera kontot?';

  @override
  String get thisActionIrreversibleAll =>
      'Det går inte att ångra. Din inloggning och allt som sparats på den här telefonen raderas nu. Dina uppgifter i molnet (profil, turer och GPS-spår, hojar, nödkontakter, inlägg och meddelanden) raderas manuellt inom 30 dagar från din begäran. Begär det genom att mejla hello@blankframe.tech från adressen du registrerade dig med.';

  @override
  String get deletePermanently => 'Radera permanent';

  @override
  String get deletingAccount => 'Raderar kontot...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Fel när kontot skulle raderas: $e';
  }

  @override
  String get syncIssues => 'Synkproblem';

  @override
  String get n1UpdateCouldntBe => '1 uppdatering kunde inte skickas';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count uppdateringar kunde inte skickas';
  }

  @override
  String get rideShare => 'Delning av tur';

  @override
  String get endingLiveShare => 'Avslut av livedelning';

  @override
  String get maintenanceLog => 'Underhållslogg';

  @override
  String get cloudUpdate => 'Molnuppdatering';

  @override
  String get everythingSynced => 'Allt är synkat';

  @override
  String get synced => 'Synkat';

  @override
  String get couldntSyncYetWell =>
      'Kunde inte synka ännu. Vi fortsätter försöka i bakgrunden.';

  @override
  String get discardThisUpdate => 'Kassera uppdateringen?';

  @override
  String get itWontBeSent => 'Den skickas inte. Det går inte att ångra.';

  @override
  String get signViewProfile => 'Logga in för att se din profil';

  @override
  String get userBlocked => 'Användaren är blockerad';

  @override
  String get reportUser => 'Rapportera användare';

  @override
  String get blockUser => 'Blockera användare';

  @override
  String couldntBlockRider(String error) {
    return 'Kunde inte blockera föraren: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Lösenordslänk (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Alla turer delas till /r/@username, och platsen där din senaste tur slutade ligger kvar (bra om du tappar telefonen). Bara de som har ditt lösenord kan öppna den. Avstängd som standard. Knappen Dela under en tur skapar fortfarande en länk för bara den turen.';

  @override
  String get publicLiveLinkPasswordTitle => 'Länkens lösenord';

  @override
  String get publicLiveLinkPasswordBody =>
      'Alla som öppnar din länk måste ange det här. Använd minst 12 tecken och dela det bara med personer du litar på. När du väljer ett nytt lösenord slutar det gamla gälla. Du syns live från och med nästa tur.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Använd minst 12 tecken.';

  @override
  String get publicLiveLinkChangePassword => 'Byt lösenord';

  @override
  String get publicLiveLinkSave => 'Spara';

  @override
  String get audienceAnyFollower => 'Alla som följer dig';

  @override
  String get tapEditFinishSetting =>
      'Tryck på Redigera för att göra klart din profil';

  @override
  String get riderNotFound => 'Föraren hittades inte';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Kör med oss sedan $createdAt';
  }

  @override
  String get followersLabel => 'följare';

  @override
  String get followingLabel => 'följer';

  @override
  String get message => 'Meddelande';

  @override
  String get totalDistanceLower => 'total sträcka';

  @override
  String get ridesLogged => 'loggade turer';

  @override
  String get badges => 'Utmärkelser';

  @override
  String get noBadgesEarnedYet => 'Inga utmärkelser ännu';

  @override
  String get myGarageLower => 'Mitt garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Vem kan se mina hojar – ändra det under Redigera';

  @override
  String get thisProfilePrivate => 'Profilen är privat';

  @override
  String get youreOffline => 'Du är offline';

  @override
  String get couldntLoadProfile => 'Kunde inte läsa in profilen';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nollställ $count punkter',
      one: 'Nollställ 1 punkt',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides turer',
      one: '1 tur',
    );
    return 'Det här raderar $_temp0, tillhörande rutter och hojens underhållslogg permanent, både på telefonen och i molnet. Skriv ”$expected” för att bekräfta.';
  }

  @override
  String get svcTypeOilChange => 'Oljebyte';

  @override
  String get svcTypeAirFilter => 'Luftfilter';

  @override
  String get svcTypeChain => 'Kedjesmörjning';

  @override
  String get svcTypeTire => 'Däckkontroll';

  @override
  String get svcTypeRadiatorCoolant => 'Kylare / kylarvätska';

  @override
  String get svcTypeFrontDiscPads => 'Bromsbelägg fram';

  @override
  String get svcTypeRearDrumPads => 'Bromsbackar bak';

  @override
  String get svcTypeBrakeFluid => 'Bromsvätska';

  @override
  String get svcTypeSparkPlug => 'Tändstift';

  @override
  String get svcTypeBattery => 'Batteri';

  @override
  String get svcTypeValveClearance => 'Ventilspel';

  @override
  String get svcTypeClutchCable => 'Kopplingsvajer';

  @override
  String get svcTypeSuspension => 'Fjädring';

  @override
  String get svcTypeOilFilter => 'Oljefilter';

  @override
  String get svcTypeChainTension => 'Kedjespänning & slack';

  @override
  String get svcTypeBrakeRotors => 'Bromsskivor';

  @override
  String get svcTypeForkSeals => 'Gaffelolja & tätningar';

  @override
  String get svcTypeWheelBearings => 'Hjullager';

  @override
  String get svcTypeDriveBelt => 'Drivrem';

  @override
  String get svcTypeThrottleCables => 'Gas & vajrar';

  @override
  String get svcTypeFuel => 'Bränsle';

  @override
  String get svcTypeCustom => 'Egen';

  @override
  String get svcDescOilChange => 'Tappa ur motoroljan & fyll på med ny.';

  @override
  String get svcDescOilFilter => 'Byt oljefilter så att smuts inte samlas.';

  @override
  String get svcDescAirFilter =>
      'Rengör eller byt luftfiltret för bästa luftflöde.';

  @override
  String get svcDescChain => 'Tvätta bort vägsmuts & smörj drivkedjan.';

  @override
  String get svcDescChainTension =>
      'Kontrollera kedjans slack & rikta in bakaxeln.';

  @override
  String get svcDescTire =>
      'Kontrollera lufttryck, mönsterdjup & torrsprickor.';

  @override
  String get svcDescRadiatorCoolant =>
      'Spola ur kylsystemet och fyll på ny kylarvätska.';

  @override
  String get svcDescFrontDiscPads =>
      'Kontrollera hur tjocka bromsbeläggen fram är.';

  @override
  String get svcDescRearDrumPads =>
      'Kontrollera bromsbelägg eller bromsbackar bak.';

  @override
  String get svcDescBrakeFluid => 'Lufta & fyll på hydraulisk DOT-bromsvätska.';

  @override
  String get svcDescSparkPlug =>
      'Kontrollera elektrodavståndet eller byt tändstift.';

  @override
  String get svcDescBattery => 'Mät polspänning, anslutningar & laddning.';

  @override
  String get svcDescValveClearance =>
      'Mät & justera ventilspelet på insug och avgas.';

  @override
  String get svcDescClutchCable =>
      'Kontrollera handtagets spel & smörj kopplingsvajern.';

  @override
  String get svcDescThrottleCables =>
      'Kontrollera gasens spel och retur & smörj vajrarna.';

  @override
  String get svcDescSuspension =>
      'Kontrollera bakdämparens dämpning & länkagets bussningar.';

  @override
  String get svcDescForkSeals =>
      'Kontrollera om gaffeltätningarna läcker & byt gaffelolja.';

  @override
  String get svcDescBrakeRotors =>
      'Mät bromsskivornas tjocklek & kontrollera om de är skeva.';

  @override
  String get svcDescWheelBearings =>
      'Kontrollera om hjullagren fram & bak glappar eller kärvar.';

  @override
  String get svcDescDriveBelt =>
      'Kontrollera remmens nedböjning, kuggar & spänning.';

  @override
  String get svcDescFuel => 'Håll koll på tankningar, räckvidd och bränsletyp.';

  @override
  String get svcDescCustom => 'En kontroll du har lagt till själv.';

  @override
  String get maintCatEngine => 'Motor & vätskor';

  @override
  String get maintCatDrivetrain => 'Drivlina & reglage';

  @override
  String get maintCatBraking => 'Bromssystem';

  @override
  String get maintCatChassisElectrical => 'Chassi & el';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km över intervallet';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · om $km km';
  }

  @override
  String get noReviewsYet => 'Inga omdömen ännu';

  @override
  String get pickLocationMapFirst => 'Välj platsen på kartan först.';

  @override
  String get takeAPhoto => 'Ta ett foto';

  @override
  String get chooseFromGallery => 'Välj från galleriet';

  @override
  String get couldNotOpenCamera => 'Kunde inte öppna kameran eller galleriet.';

  @override
  String get couldntLookThatSpot =>
      'Kunde inte slå upp stället – beskriv det själv.';

  @override
  String get photoDidntUploadSaving =>
      'Fotot laddades inte upp – platsen sparas utan det.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Kunde inte lägga till platsen: $e';
  }

  @override
  String get addPhotoOptional => 'Lägg till ett foto (valfritt)';

  @override
  String get shopfrontPictureMakesThis =>
      'Med ett foto på fasaden är stället lätt att hitta';

  @override
  String get couldntLoadThatPhoto => 'Kunde inte läsa in fotot';

  @override
  String get replacePhoto => 'Byt foto';

  @override
  String get removePhoto => 'Ta bort foto';

  @override
  String get addPlace => 'Lägg till plats';

  @override
  String get location => 'Plats';

  @override
  String get category => 'Kategori';

  @override
  String get nameStar => 'Namn *';

  @override
  String get eGRahmanMotors => 't.ex. Rahman Motors';

  @override
  String get addressOptional => 'Adress (valfritt)';

  @override
  String get eGBesideOmuk => 't.ex. bredvid Omuk School, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Skriv som du skulle förklara det för en kompis – landmärken, inte en formell gatuadress. ”Bredvid Omuk School” eller ”strax efter rondellen vid Mirpur 10” hjälper mycket mer här.';

  @override
  String get lookingUp => 'Söker…';

  @override
  String get usePinsArea => 'Använd området vid nålen';

  @override
  String get phoneOptional => 'Telefon (valfritt)';

  @override
  String get hoursOptional => 'Öppettider (valfritt)';

  @override
  String get eG9am9pm => 't.ex. 9–21 eller dygnet runt';

  @override
  String get haventAddedAnyPlaces => 'Du har inte lagt till några platser ännu';

  @override
  String verified(Object displayName) {
    return '$displayName · Verifierad';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'Du har redan lämnat ett omdöme om den här platsen.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Kunde inte skicka omdömet: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Fotona laddades inte upp ($e). Ditt omdöme finns kvar – tryck på Skicka för att försöka igen.';
  }

  @override
  String get place => 'Plats';

  @override
  String get placeNotFound => 'Platsen hittades inte';

  @override
  String get addReview => 'Skriv ett omdöme';

  @override
  String get rateThisPlace => 'Betygsätt platsen';

  @override
  String get shareExperience => 'Berätta hur det var...';

  @override
  String get submitReview => 'Skicka omdöme';

  @override
  String get reviews => 'Omdömen';

  @override
  String get noReviewsYetBe => 'Inga omdömen ännu – bli först!';

  @override
  String get officialPoint => 'Officiell plats';

  @override
  String get n00Reviews => '★ 0 (0 omdömen)';

  @override
  String get couldntOpenMapsApp =>
      'Kunde inte öppna någon kartapp för vägbeskrivning';

  @override
  String get couldntOpenDialler => 'Kunde inte öppna telefonappen';

  @override
  String get call => 'Ring';

  @override
  String get youLabel => 'Du';

  @override
  String get recordThisRideThrottleiq => 'Spela in turen i ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Din kartapp visar vägen. ThrottleIQ kan logga resan i bakgrunden samtidigt.';

  @override
  String get recordGo => 'Spela in & kör';

  @override
  String get justDirections => 'Bara vägbeskrivning';

  @override
  String get dontAskAgain => 'Fråga inte igen';

  @override
  String get noNewPlacesFound => 'Inga nya platser hittades i närheten';

  @override
  String couldNotImportNearby(Object e) {
    return 'Kunde inte importera platser i närheten: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Importera platser i närheten från OpenStreetMap';

  @override
  String get allFilter => 'Alla';

  @override
  String get browseRoutes => 'Bläddra bland rutter →';

  @override
  String get openSettings => 'Öppna inställningar';

  @override
  String get placesCommunityNote =>
      'Den här kartan görs av förare som du. Ju fler i närheten som lägger till platser, desto bättre blir den. Vet du en bra verkstad? Lägg till den.';

  @override
  String get inviteFriendsNote =>
      'Det är roligare att köra med vänner. Bjud in dem du brukar köra med.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Jag spelar in mina turer med ThrottleIQ. Skaffa den och kör med mig: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Inga platser i närheten ännu';

  @override
  String get addGarageFuelPump =>
      'Lägg till en verkstad, en mack, en reservdelsbutik eller ett mc-kafé och hjälp andra förare.';

  @override
  String get addPlaceLower => 'Lägg till plats';

  @override
  String get placesHubTabPlaces => 'Platser';

  @override
  String get placesHubTabRoutes => 'Rutter';

  @override
  String get placesHubTabSaved => 'Sparade';

  @override
  String get placesSearchHint => 'Sök mackar, verkstäder, mc-kaféer…';

  @override
  String get placesClearSearch => 'Rensa sökning';

  @override
  String get placesFiltersTooltip => 'Filter';

  @override
  String get placesMapView => 'Karta';

  @override
  String get placesFullMap => 'Karta i helskärm';

  @override
  String get placesExitFullMap => 'Stäng helskärm';

  @override
  String get placesListView => 'Lista';

  @override
  String get placesLocateMe => 'Centrera på mig';

  @override
  String get placesRadiusLabel => 'Sökradie';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Sortera efter';

  @override
  String get placesSortDistance => 'Närmast';

  @override
  String get placesSortRating => 'Högst betyg';

  @override
  String get placesVerifiedOnly => 'Bara verifierade platser';

  @override
  String get placesVerifiedOnlyHint => 'Kontrollerade av ThrottleIQ-teamet';

  @override
  String get placesFeaturesLabel => 'Finns här';

  @override
  String get placesFiltersReset => 'Nollställ';

  @override
  String get placesNoMatches => 'Inga platser matchar';

  @override
  String get placesNoMatchesHint =>
      'Prova en större radie, en annan kategori eller färre filter.';

  @override
  String get placesClearFilters => 'Rensa filter';

  @override
  String placesWidenRadius(String km) {
    return 'Sök inom $km km';
  }

  @override
  String get placesSearchWider => 'Sök längre bort';

  @override
  String placesSearchingWider(String km) {
    return 'Söker längre bort: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Inget inom $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Gränsen för utökad sökning är nådd för tillfället. Visar bara platser i närheten; försök igen senare.';

  @override
  String get placesWideSearchCoolDown =>
      'Vänta några sekunder innan du söker längre bort igen.';

  @override
  String get placesWideSearchPaused =>
      'Utökad sökning är avstängd medan ThrottleIQ ligger över sin dagliga servergräns.';

  @override
  String get placesWideSearchFailed =>
      'Kunde inte söka längre bort. Kontrollera anslutningen och försök igen.';

  @override
  String get placeTagOpen24h => 'Dygnet runt';

  @override
  String get placeTagOctane95 => '95 oktan';

  @override
  String get placeTagDigitalPayment => 'Digital betalning';

  @override
  String get placeTagEfiDiagnostics => 'EFI-diagnostik';

  @override
  String get placeTagPunctureRepair => 'Punkteringslagning';

  @override
  String get placeTagPaddockStand => 'Paddockstöd';

  @override
  String get placeTagGenuineParts => 'Originaldelar';

  @override
  String get placeTagBikeParking => 'Mc-parkering';

  @override
  String get placeTagRestrooms => 'Toalett';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Verifierad';

  @override
  String get placeRiderApproved => 'Förarnas val';

  @override
  String get placeRiderApprovedHint =>
      'Betyg 4,5★ eller högre från minst 5 ThrottleIQ-förare';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count förare',
      one: '1 förare',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Spara';

  @override
  String get placeSavedLabel => 'Sparad';

  @override
  String get placeSavedSnack =>
      'Sparad – du hittar den under fliken Sparade, även offline';

  @override
  String get placeUnsavedSnack => 'Borttagen från sparade platser';

  @override
  String get placeSaveFailed => 'Kunde inte uppdatera dina sparade platser';

  @override
  String radarWithin(String km) {
    return 'inom $km km';
  }

  @override
  String get placesScanOsmTitle => 'Inget på kartan här ännu';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ kan hämta mackar, verkstäder och reservdelsbutiker i området från OpenStreetMap, den fria community-kartan. Det sker bara när du trycker, och samma plats läggs aldrig till två gånger.';

  @override
  String get placesScanOsm => 'Skanna OpenStreetMap';

  @override
  String get placesScanning => 'Skannar…';

  @override
  String get placesOsmDialogTitle => 'Importera från OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Lägger till de mackar, verkstäder och reservdelsbutiker inom $km km som finns i OpenStreetMap men inte i ThrottleIQ ännu. Platser som redan finns här dubbleras inte.';
  }

  @override
  String get placesOsmImportAction => 'Importera';

  @override
  String get placesMoreActions => 'Mer';

  @override
  String get placesAddedByMe => 'Platser jag lagt till';

  @override
  String get placesLocationDeniedTitle => 'ThrottleIQ kan inte se var du är';

  @override
  String get placesAllowLocation => 'Tillåt plats';

  @override
  String get placesGpsOffTitle => 'GPS är avstängd';

  @override
  String get placesOfflineTitle => 'Du är offline';

  @override
  String get placesOfflineBody =>
      'Platser i närheten kräver en anslutning. Dina sparade platser fungerar ändå offline.';

  @override
  String get placesOpenSaved => 'Öppna sparade platser';

  @override
  String get savedPlacesEmptyTitle => 'Inga sparade platser ännu';

  @override
  String get savedPlacesEmptyBody =>
      'Tryck på bokmärket på en plats för att spara den här. Sparade platser fungerar även utan täckning.';

  @override
  String get savedPlacesContributedBody =>
      'Se och hantera ställena du lagt till för andra förare.';

  @override
  String get addPlaceFeaturesLabel => 'Finns här (valfritt)';

  @override
  String get addPlaceFeaturesHint => 'Vad skulle nästa förare vilja veta?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platser',
      one: '1 plats',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Kunde inte uppdatera synligheten: $e';
  }

  @override
  String get deleteRouteQuestion => 'Radera rutten?';

  @override
  String get thisRemovesSavedRoute =>
      'Den sparade rutten tas bort. Turen den kom från påverkas inte.';

  @override
  String get deleteRouteTitle => 'Radera rutt';

  @override
  String get routeNotFound => 'Rutten hittades inte';

  @override
  String get turns => 'Svängar';

  @override
  String get ridden => 'Körd';

  @override
  String get privateLabel => 'Privat';

  @override
  String get anyRiderCanFind => 'Alla förare kan hitta och köra rutten';

  @override
  String get onlyCanSeeThis => 'Bara du kan se rutten';

  @override
  String get startNavigation => 'Starta navigering';

  @override
  String get turnByTurn => 'Sväng för sväng';

  @override
  String get derivedFromRecordedTrack =>
      'Bygger på det inspelade spåret – avstånden gäller längs rutten.';

  @override
  String get sharedByAnotherRider => 'Delad av en annan förare';

  @override
  String sharedBy(Object value) {
    return 'Delad av $value';
  }

  @override
  String get canRideItBut =>
      'Du kan köra den, men bara ägaren kan ändra eller radera den.';

  @override
  String get locationPermissionOffSo =>
      'Platsbehörighet är avstängd, så svängarna kan inte följas. Slå på den i Inställningar för att navigera.';

  @override
  String get locationServicesOffTurn =>
      'Platstjänster är avstängda. Slå på dem för att navigera.';

  @override
  String get thisRouteHasNo => 'Rutten har inget spår att följa.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Utanför rutten – $distanceM från linjen';
  }

  @override
  String get remaining => 'Kvar';

  @override
  String get eta => 'Ankomst';

  @override
  String get end => 'Avsluta';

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
    return 'om $distance';
  }

  @override
  String get navArrivedStillRecording => 'Du är framme – spelar fortfarande in';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Vägvisningen är av. Turen spelas fortfarande in.';

  @override
  String get navStopGuidance => 'Stoppa vägvisning';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns svängar';
  }

  @override
  String get navRecordsRideExplainer =>
      'När du följer rutten spelas en tur in, precis som med knappen Spela in.';

  @override
  String get navAttachExplainer =>
      'Vägvisningen läggs till i turen du redan spelar in.';

  @override
  String get navStartRideAndGuide => 'Starta tur & visa vägen';

  @override
  String get navGuideOnThisRide => 'Visa vägen på den här turen';

  @override
  String followedRoutePill(Object name) {
    return 'Följde $name';
  }

  @override
  String get routes => 'Rutter';

  @override
  String get myRoutes => 'Mina rutter';

  @override
  String get discover => 'Upptäck';

  @override
  String get noSavedRoutesYet => 'Inga sparade rutter ännu';

  @override
  String get noPublicRoutesYet => 'Inga offentliga rutter ännu';

  @override
  String get finishRideThenTap =>
      'Avsluta en tur och tryck sedan på ”Spara som rutt” på delningsskärmen.';

  @override
  String get publicRoutesOtherRiders =>
      'Offentliga rutter som andra förare sparar visas här.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · körd $timesRidden×';
  }

  @override
  String get thisRideHasNo => 'Turen har inget spår att spara som rutt.';

  @override
  String get routeSaved => 'Rutten sparad';

  @override
  String get loadingTrack => 'Läser in spår…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount punkter';
  }

  @override
  String get routeName => 'Ruttens namn';

  @override
  String get eGDhakaMawa => 't.ex. Göteborg – Marstrand, morgontur';

  @override
  String get giveRouteName => 'Ge rutten ett namn';

  @override
  String get roadSurfaceBestTime =>
      'Vägens skick, bästa tid att köra, var man kan stanna…';

  @override
  String get saveRoute => 'Spara rutt';

  @override
  String get topSpeed => 'Toppfart';

  @override
  String get bestScore => 'Bästa poäng';

  @override
  String get allRides => 'Alla turer';

  @override
  String get noRidesYetDot => 'Inga turer ännu.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Visar $shownCount av $sortedCount';
  }

  @override
  String get distanceLower => 'sträcka';

  @override
  String get topLower => 'topp';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount hårdbromsar',
      one: '1 hårdbroms',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount ryck',
      one: '1 ryck',
    );
    return '$_temp0 · $rapidAccelCount hård acc. · $_temp1';
  }

  @override
  String get journey => 'Din resa';

  @override
  String get goRideStartJourney => 'Ta en tur för att börja din resa.';

  @override
  String get totalKm => 'km totalt';

  @override
  String level(Object level, Object rank) {
    return 'Nivå $level · $rank';
  }

  @override
  String get distanceOverTime => 'Sträcka över tid';

  @override
  String get avgSpeedOverTime => 'Snittfart över tid';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount av $badgesCount uppnådda';
  }

  @override
  String get avgSpeedLower => 'snittfart';

  @override
  String get topSpeedLower => 'toppfart';

  @override
  String get score => 'poäng';

  @override
  String get recentRides => 'Senaste turer';

  @override
  String get rides => 'Dina turer';

  @override
  String shown(Object showing, Object total) {
    return '$showing av $total visas';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount av $badgesCount uppnådda';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Du: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Nästa: $def – $progress $unit kvar';
  }

  @override
  String get everyTierEarnedNothing =>
      'Alla nivåer uppnådda. Inget kvar att jaga här.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Uppnådd. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Du är på $progress av $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'För få turer ännu';

  @override
  String get ridesAnalyticsTab => 'Analys';

  @override
  String get ridesHistoryTab => 'Historik';

  @override
  String riderLevel(int level) {
    return 'Nivå $level';
  }

  @override
  String get chartDistancePerRide => 'Sträcka per tur';

  @override
  String get chartWeeklyDistance => 'Sträcka per vecka';

  @override
  String get chartAvgSpeed => 'Snittfart';

  @override
  String get chartTopSpeed => 'Toppfart';

  @override
  String get chartRideDuration => 'Turens längd i tid';

  @override
  String get chartMovingVsStopped => 'I rörelse / stilla';

  @override
  String get chartJamTime => 'Tid i kö';

  @override
  String get chartRidingScore => 'Körpoäng';

  @override
  String get chartHardBraking => 'Hårdbromsning';

  @override
  String get chartRapidAccel => 'Hård acceleration';

  @override
  String get chartOverspeed => 'Fartvarningar per tur';

  @override
  String get chartMaxLean => 'Största lutning per tur';

  @override
  String get chartPeakG => 'Högsta g i kurva per tur';

  @override
  String get chartElevationGain => 'Höjdmeter upp per tur';

  @override
  String get chartActivityCalendar => 'Kördagar';

  @override
  String get chartHourOfDay => 'Turer per timme på dygnet';

  @override
  String get chartWeekday => 'Turer per veckodag';

  @override
  String get chartDistanceByBike => 'Sträcka per hoj';

  @override
  String get chartLongestRides => 'Längsta turerna';

  @override
  String get analyticsRange7d => '7 d';

  @override
  String get analyticsRange30d => '30 d';

  @override
  String get analyticsRange90d => '90 d';

  @override
  String get analyticsRange1y => '1 år';

  @override
  String get analyticsRangeAll => 'Allt';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Max';

  @override
  String get analyticsAvg => 'Snitt';

  @override
  String get analyticsTotal => 'Totalt';

  @override
  String get analyticsTrend => 'mot föregående';

  @override
  String get analyticsNoTrend => 'Inga äldre data';

  @override
  String get analyticsInsight => 'Insikt';

  @override
  String get analyticsData => 'Data';

  @override
  String get analyticsDownloadData => 'Ladda ned data';

  @override
  String get analyticsExportFailed => 'Kunde inte exportera data';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Datum';

  @override
  String get analyticsColWeekOf => 'Vecka från';

  @override
  String get analyticsColHour => 'Timme';

  @override
  String get analyticsColDay => 'Dag';

  @override
  String get analyticsColBike => 'Hoj';

  @override
  String get analyticsColRides => 'Turer';

  @override
  String get analyticsColMoving => 'I rörelse';

  @override
  String get analyticsColStopped => 'Stilla';

  @override
  String get analyticsColLateral => 'Kurvtagning';

  @override
  String get analyticsColAccel => 'Acceleration';

  @override
  String get analyticsColBrake => 'Bromsning';

  @override
  String get analyticsColClimb => 'Uppför';

  @override
  String get analyticsColDescent => 'Nedför';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'turer';

  @override
  String get analyticsUnitEvents => 'händelser';

  @override
  String get analyticsUnknownBike => 'Okänd hoj';

  @override
  String get yearInReviewTitle => 'Årets tillbakablick';

  @override
  String yearInReviewHeading(String year) {
    return 'Mitt $year på två hjul';
  }

  @override
  String get yearInReviewLongestRide => 'Längsta tur';

  @override
  String get yearInReviewFavouriteBike => 'Favorithoj';

  @override
  String get yearInReviewShareFailed => 'Kunde inte skapa bilden. Försök igen.';

  @override
  String get yearInReviewLoadFailed => 'Kunde inte läsa in dina turer.';

  @override
  String get yearInReviewRideTime => 'Tid på hojen';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Flitigaste månaden';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change mot $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Spåra dina turer gratis med ThrottleIQ. Skanna för att hämta appen på Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Mitt $year på två hjul hittills';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change mot samma tid $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Ditt $year på två hjul är klart. Tryck för att se och dela.';
  }

  @override
  String get yearStoryCoverSub => 'En tillbakablick från ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratis på Google Play';

  @override
  String get yearStoryDistanceKicker => 'Körd sträcka';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× runt jorden';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent % av vägen runt jorden';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'Dhaka till Cox\'s Bazar, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'Årets turer';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'På $days olika dagar',
      one: 'På 1 dag',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Längsta svit: $days dagar i rad';
  }

  @override
  String get yearStoryTimeKicker => 'Timmar i sadeln';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'Det är $days dygn i sträck';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Snittur: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance den månaden';
  }

  @override
  String get yearStoryWeekdayKicker => 'Favoritdag på hojen';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent % av mina turer';
  }

  @override
  String get yearStoryClockKicker => 'Min körklocka';

  @override
  String get yearStoryEarlyBird => 'Morgonpigg';

  @override
  String get yearStoryDaylight => 'Dagsljuscruisare';

  @override
  String get yearStorySunset => 'Solnedgångsjägare';

  @override
  String get yearStoryNightOwl => 'Nattuggla';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent % av mina turer började i gryningen';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent % av mina turer kördes mitt på ljusa dagen';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent % av mina turer började kring solnedgången';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent % av mina turer började efter mörkrets inbrott';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Den $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Rutt: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× min snittur';
  }

  @override
  String get yearStoryClimbKicker => 'Höjdmeter uppför';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× Mount Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent % av Mount Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Största lutningen';

  @override
  String get yearStoryLeanNote => 'Uppskattat från GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count av mina $total turer';
  }

  @override
  String get yearStoryGrowthKicker => 'Ett steg upp';

  @override
  String yearStoryGrowthMore(String year) {
    return 'fler kilometer än $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'fler kilometer än vid samma tid $year';
  }

  @override
  String get yearStoryMute => 'Stäng av musiken';

  @override
  String get yearStoryUnmute => 'Spela musik';

  @override
  String get yearStoryNext => 'Nästa sida';

  @override
  String get yearStoryPrevious => 'Föregående sida';

  @override
  String get yearStoryReplay => 'Spela igen';

  @override
  String get yearStoryChooseYear => 'Välj år';

  @override
  String get yearStoryShareSlide => 'Dela den här';

  @override
  String get yearStoryVideoKicker => 'En sak till';

  @override
  String get yearStoryVideoTitle => 'Hela ditt år i en video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds sekunder med musik, i rätt format för Reels, Shorts och Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Skapa video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Skapar din video… $percent %';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Låt den här skärmen vara öppen.';

  @override
  String get yearStoryVideoShare => 'Dela video';

  @override
  String get yearStoryVideoSave => 'Spara i Bilder';

  @override
  String get yearStoryVideoSaved => 'Videon sparad bland dina bilder.';

  @override
  String get yearStoryVideoFailed => 'Kunde inte skapa videon. Försök igen.';

  @override
  String get analyticsTapForDetails => 'Tryck på ett diagram för detaljer';

  @override
  String get insightNotEnoughData =>
      'Inte tillräckligt många turer under perioden ännu.';

  @override
  String insightTrendUp(String percent) {
    return 'Upp $percent % mot föregående period.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'Ned $percent % mot föregående period.';
  }

  @override
  String get insightTrendFlat => 'Ungefär samma som föregående period.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Ditt högsta var $value den $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Du kör oftast runt $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'Din flitigaste kördag är $day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike står för $percent % av din sträcka.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Du har kört $current dagar i rad. Ditt rekord är $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Din längsta svit av kördagar är $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Din längsta tur var $value den $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean av $total turer hade inga.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Du stod stilla $percent % av turtiden.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Din största lutning var ungefär $value den $date. Uppskattat från GPS, så se det som en fingervisning.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turer',
      one: '1 tur',
    );
    return 'Du har klättrat $value totalt på $_temp0.';
  }

  @override
  String get cropPhoto => 'Beskär foto';

  @override
  String get free => 'Fritt';

  @override
  String get couldNotOpenThat => 'Kunde inte öppna fotot.';

  @override
  String get couldNotSaveCropped => 'Kunde inte spara det beskurna fotot.';

  @override
  String get done => 'Klar';

  @override
  String get rotate => 'Rotera';

  @override
  String get pleaseDescribeProblemBefore =>
      'Beskriv problemet innan du skickar.';

  @override
  String get couldNotSendReport => 'Kunde inte skicka rapporten. Försök igen.';

  @override
  String get describeWhatHappenedUid =>
      'Beskriv vad som hände. Ditt UID och appens version skickas med automatiskt.';

  @override
  String get eGMessagesWouldnt =>
      't.ex. ”Meddelanden gick inte att skicka – jag fick ett fel om behörigheter.”';

  @override
  String get sending => 'Skickar…';

  @override
  String get sendReport => 'Skicka rapport';

  @override
  String get startCaps => 'START';

  @override
  String get finishCaps => 'MÅL';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Punkt $selectedPointIndex av $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS-punkter • Tryck på rutten för att se punkterna';
  }

  @override
  String get saveRouteTitle => 'Spara rutt';

  @override
  String get dragMapMovePin => 'Dra kartan för att flytta nålen';

  @override
  String get noRouteRecorded => 'Ingen rutt inspelad';

  @override
  String get sortRecent => 'Senaste';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count platser importerade från OpenStreetMap',
      one: '1 plats importerad från OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Du är offline. Kontrollera internetanslutningen och försök igen.';

  @override
  String get errTimeout =>
      'Det tar för lång tid. Kontrollera anslutningen och försök igen.';

  @override
  String get errNoPermission => 'Du har inte behörighet att se det här.';

  @override
  String get errNotFound => 'Det gick inte att hitta – det kan ha tagits bort.';

  @override
  String get errTooManyRequests =>
      'ThrottleIQ:s databas är överbelastad eftersom för många förare använder den just nu. Försök igen senare.';

  @override
  String get overQuotaBar =>
      'ThrottleIQ:s databas är överbelastad eftersom för många förare använder den just nu. Dina data ligger tryggt på telefonen och laddas upp automatiskt, oftast inom ett dygn.';

  @override
  String get errNotReady =>
      'Det här är inte klart ännu. Försök igen om några minuter.';

  @override
  String get errLoadGeneric =>
      'Något gick fel när det här skulle läsas in. Försök igen.';

  @override
  String get errUnknown => 'Ett okänt fel uppstod';

  @override
  String get authUserNotFound =>
      'Det finns inget konto med den e-postadressen. Registrera dig först.';

  @override
  String get authWrongPassword => 'Fel lösenord. Försök igen.';

  @override
  String get authInvalidEmail => 'Ogiltig e-postadress.';

  @override
  String get authUserDisabled => 'Kontot har inaktiverats.';

  @override
  String get authOperationNotAllowed =>
      'Inloggning med e-post är inte aktiverad.';

  @override
  String get authTooManyRequests =>
      'För många inloggningsförsök. Försök igen senare.';

  @override
  String get authInvalidCredential => 'Fel e-post eller lösenord.';

  @override
  String get authEmailInUse =>
      'Det finns redan ett konto med den e-postadressen.';

  @override
  String get authWeakPassword =>
      'Lösenordet är för svagt. Använd minst 6 tecken.';

  @override
  String get authNetworkFailed =>
      'Nätverksfel. Kontrollera internetanslutningen.';

  @override
  String get authAccountExistsDifferent =>
      'Det finns ett konto med den e-postadressen, men med en annan inloggningsmetod.';

  @override
  String get errNetworkFailed =>
      'Nätverksanslutningen misslyckades. Kontrollera ditt internet.';

  @override
  String get errPermissionDenied =>
      'Åtkomst nekad. Kontrollera dina kontoinställningar.';

  @override
  String get errGeneric => 'Något gick fel. Försök igen.';

  @override
  String get errLocationOff =>
      'Plats är avstängd. Slå på GPS i enhetens inställningar för att använda funktionen.';

  @override
  String get errLocationPermission =>
      'Funktionen kräver platsbehörighet. Ge den i Inställningar → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Kunde inte hämta din position. Kontrollera att GPS är på och försök igen.';

  @override
  String authGeneric(String error) {
    return 'Inloggningsfel: $error';
  }

  @override
  String get placeCatFuel => 'Bränsle';

  @override
  String get placeCatGarage => 'Verkstad';

  @override
  String get placeCatParts => 'Delar';

  @override
  String get placeCatAiCamera => 'AI-kamera';

  @override
  String get placeCatPolice => 'Polis';

  @override
  String get placeCatRecreation => 'Fritid';

  @override
  String get greetLateNight1 => 'Ute och kör sent, va?';

  @override
  String get greetLateNight2 => 'Så här dags är vägarna dina.';

  @override
  String get greetLateNight3 => 'Kan du inte sova? Ta en sväng.';

  @override
  String greetLateNight4(String name) {
    return 'Tomma gator, $name.';
  }

  @override
  String get greetLateNight5 => 'Ingen där ute utom du.';

  @override
  String get greetEarlyMorning1 => 'Hinn före trafiken.';

  @override
  String get greetEarlyMorning2 => 'Kallstart, fria vägar.';

  @override
  String get greetEarlyMorning3 => 'Mil i soluppgången är något extra.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Uppe tidigt, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Först ut.';

  @override
  String greetMorning1(String name) {
    return 'God morgon, $name.';
  }

  @override
  String get greetMorning2 => 'Redo när du är.';

  @override
  String get greetMorning3 => 'Kaffe först, sen kurvor.';

  @override
  String get greetMorning4 => 'Full tank, ny dag.';

  @override
  String greetMorning5(String name) {
    return 'Vart bär det av, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'God eftermiddag, $name.';
  }

  @override
  String get greetAfternoon2 => 'Bra dag för en tur.';

  @override
  String get greetAfternoon3 => 'Solen är framme. Vägarna väntar.';

  @override
  String greetAfternoon4(String name) {
    return 'Långa vägen hem, $name?';
  }

  @override
  String get greetAfternoon5 => 'Perfekt läge att smita iväg.';

  @override
  String greetEvening1(String name) {
    return 'God kväll, $name.';
  }

  @override
  String get greetEvening2 => 'Gyllene timmen. Kör.';

  @override
  String greetEvening3(String name) {
    return 'Tur i solnedgången, $name?';
  }

  @override
  String get greetEvening4 => 'Stämpla ut. På med stället.';

  @override
  String get greetEvening5 => 'Dagens bästa ljus.';

  @override
  String get greetNight1 => 'Nattkörare.';

  @override
  String get greetNight2 => 'En till före läggdags?';

  @override
  String greetNight3(String name) {
    return 'Lugna vägar, $name.';
  }

  @override
  String get greetNight4 => 'Sval luft, tomma filer.';

  @override
  String greetNight5(String name) {
    return 'Lyset på, $name.';
  }

  @override
  String get greetingNameFallback => 'hojåkare';

  @override
  String get quote0Setup => 'Din tur,';

  @override
  String get quote0Payoff => 'smartare.';

  @override
  String get quote1Setup => 'Två hjul,';

  @override
  String get quote1Payoff => 'ett hjärtslag.';

  @override
  String get quote2Setup => 'Varje tur,';

  @override
  String get quote2Payoff => 'en historia värd att logga.';

  @override
  String get quote3Setup => 'Lita på gasen,';

  @override
  String get quote3Payoff => 'respektera vägen.';

  @override
  String get quote4Setup => 'Vägen framför dig';

  @override
  String get quote4Payoff => 'är den enda plan du behöver.';

  @override
  String get quote5Setup => 'Rid på vinden,';

  @override
  String get quote5Payoff => 'äg vägen.';

  @override
  String get quote6Setup => 'Mjukt är snabbt.';

  @override
  String get quote6Payoff => 'Snabbt är mjukt.';

  @override
  String get quote7Setup => 'Vissa vägar';

  @override
  String get quote7Payoff => 'glömmer man inte.';

  @override
  String get quote8Setup => 'Jaga horisonten,';

  @override
  String get quote8Payoff => 'inte rödstrecket.';

  @override
  String get quote9Setup => 'Milen gör';

  @override
  String get quote9Payoff => 'hojen till din.';

  @override
  String get quote10Setup => 'Varje växling';

  @override
  String get quote10Payoff => 'är ett beslut.';

  @override
  String get quote11Setup => 'Kör långt.';

  @override
  String get quote11Payoff => 'Kör smart.';

  @override
  String get quote12Setup => 'De bästa turerna';

  @override
  String get quote12Payoff => 'börjar utan plan.';

  @override
  String get quote13Setup => 'Två hjul,';

  @override
  String get quote13Payoff => 'oändligt med vägar.';

  @override
  String get quote14Setup => 'Fart framåt är';

  @override
  String get quote14Payoff => 'ett slags frihet.';

  @override
  String get quote15Setup => 'Läs vägen';

  @override
  String get quote15Payoff => 'innan den läser dig.';

  @override
  String get noRatingsYet => 'Inga betyg ännu';

  @override
  String get statusOverdue => 'Försenad';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Misstänkt krasch';

  @override
  String scoreValue(int score) {
    return 'Poäng $score';
  }

  @override
  String get activePill => 'Aktiv';

  @override
  String get captionLabel => 'Bildtext';

  @override
  String get commentsLabel => 'Kommentarer';

  @override
  String get ridersLabel => 'Förare';

  @override
  String get rankNewRider => 'Ny förare';

  @override
  String get rankWeekendRider => 'Helgåkare';

  @override
  String get rankSteadyCruiser => 'Stadig cruisare';

  @override
  String get rankRoadRegular => 'Stammis på vägen';

  @override
  String get rankSeasonedRider => 'Rutinerad förare';

  @override
  String get rankRoadMaster => 'Vägens mästare';

  @override
  String get tiersLabel => 'Nivåer';

  @override
  String get rankVeteran => 'Veteran';

  @override
  String get badgeFamFirstName => 'Första turen';

  @override
  String get badgeFamFirstAbout =>
      'Där alla förare börjar – din första inspelade tur.';

  @override
  String get badgeFamFirstReq => 'Spela in din första tur.';

  @override
  String get badgeRungFirstRide => 'Första turen';

  @override
  String get badgeFamRidesName => 'Turer';

  @override
  String get badgeFamRidesAbout => 'Hur många turer du har spelat in totalt.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Spela in $n turer.';
  }

  @override
  String get badgeRungRides10 => '10 turer';

  @override
  String get badgeRungRides25 => '25 turer';

  @override
  String get badgeRungRides50 => '50 turer';

  @override
  String get badgeRungRides100 => '100 turer';

  @override
  String get badgeRungRides250 => '250 turer';

  @override
  String get badgeFamDistanceName => 'Sträcka';

  @override
  String get badgeFamDistanceAbout =>
      'Total sträcka för alla turer du har spelat in.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Kör $n km totalt.';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1 000 km';

  @override
  String get badgeRungKm2500 => '2 500 km';

  @override
  String get badgeRungKm5000 => '5 000 km';

  @override
  String get badgeFamLongRideName => 'Längsta tur';

  @override
  String get badgeFamLongRideAbout =>
      'Sträckan på din allra längsta inspelade tur.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Kör $n km på en och samma tur.';
  }

  @override
  String get badgeRungLongRide50 => 'Dagsutflykt';

  @override
  String get badgeRungLongRide100 => 'Hundringen';

  @override
  String get badgeRungLongRide200 => 'Långdistansare';

  @override
  String get badgeRungLongRide400 => 'Touråkare';

  @override
  String get badgeRungLongRide800 => 'Järnåkare';

  @override
  String get badgeFamSaddleTimeName => 'Tid i sadeln';

  @override
  String get badgeFamSaddleTimeAbout =>
      'Tiden för din allra längsta inspelade tur.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Kör i $n timmar utan att avsluta inspelningen.';
  }

  @override
  String get badgeRungSaddle1h => 'En timme';

  @override
  String get badgeRungSaddle2h => 'Två timmar';

  @override
  String get badgeRungSaddle4h => 'Fyra timmar';

  @override
  String get badgeRungSaddle8h => 'Åtta timmar';

  @override
  String get badgeFamNightName => 'Nattkörare';

  @override
  String get badgeFamNightAbout =>
      'Turer som startar efter kl. 21 eller före kl. 4.';

  @override
  String badgeFamNightReq(String n) {
    return 'Starta $n turer mellan kl. 21 och 4.';
  }

  @override
  String get badgeRungNight1 => 'I mörkret';

  @override
  String get badgeRungNight5 => 'Nattuggla';

  @override
  String get badgeRungNight25 => 'I månsken';

  @override
  String get badgeRungNight50 => 'Nattaktiv';

  @override
  String get badgeFamEarlyName => 'Morgonpigg';

  @override
  String get badgeFamEarlyAbout => 'Turer som startar mellan kl. 4 och 7.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Starta $n turer mellan kl. 4 och 7.';
  }

  @override
  String get badgeRungEarly1 => 'Soluppgångstur';

  @override
  String get badgeRungEarly5 => 'Morgonpigg';

  @override
  String get badgeRungEarly25 => 'Gryningspatrull';

  @override
  String get badgeFamStreakName => 'Svit';

  @override
  String get badgeFamStreakAbout =>
      'Ditt längsta antal dagar i rad med en inspelad tur.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Kör $n dagar i rad.';
  }

  @override
  String get badgeRungStreak3 => '3 dagar i rad';

  @override
  String get badgeRungStreak7 => '7 dagar i rad';

  @override
  String get badgeRungStreak14 => '14 dagar i rad';

  @override
  String get badgeRungStreak30 => '30 dagar i rad';

  @override
  String get badgeFamSmoothName => 'Mjuk körning';

  @override
  String get badgeFamSmoothAbout =>
      'Din genomsnittliga körpoäng – färre hårdbromsningar, hårda accelerationer och ryck ger högre poäng.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Snitta $n poäng på minst 5 turer.';
  }

  @override
  String get badgeRungSmooth80 => 'Stadig hand';

  @override
  String get badgeRungSmoothOperator => 'Mjuk i handen';

  @override
  String get badgeRungSmooth95 => 'Silke';

  @override
  String get badgeRungSmooth98 => 'Lekande lätt';

  @override
  String get badgeUnitRides => 'turer';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'dagar';

  @override
  String get badgeUnitPts => 'p';

  @override
  String get badgeTierBronze => 'Brons';

  @override
  String get badgeTierSilver => 'Silver';

  @override
  String get badgeTierGold => 'Guld';

  @override
  String get badgeTierPlatinum => 'Platina';

  @override
  String get badgeTierDiamond => 'Diamant';

  @override
  String get turnStart => 'Start';

  @override
  String get turnSlightLeft => 'Svagt vänster';

  @override
  String get turnLeft => 'Sväng vänster';

  @override
  String get turnSharpLeft => 'Skarpt vänster';

  @override
  String get turnSlightRight => 'Svagt höger';

  @override
  String get turnRight => 'Sväng höger';

  @override
  String get turnSharpRight => 'Skarpt höger';

  @override
  String get turnUTurn => 'Gör en U-sväng';

  @override
  String get turnStraight => 'Fortsätt rakt fram';

  @override
  String get turnArrive => 'Du är framme';

  @override
  String get compassNorth => 'norrut';

  @override
  String get compassNorthEast => 'åt nordost';

  @override
  String get compassEast => 'österut';

  @override
  String get compassSouthEast => 'åt sydost';

  @override
  String get compassSouth => 'söderut';

  @override
  String get compassSouthWest => 'åt sydväst';

  @override
  String get compassWest => 'västerut';

  @override
  String get compassNorthWest => 'åt nordväst';

  @override
  String turnHead(String direction) {
    return 'Kör $direction';
  }

  @override
  String get notifChannelCrash => 'Kraschvarningar';

  @override
  String get notifChannelCrashDesc =>
      'Visas när ThrottleIQ tror att du kan ha kraschat. Stäng inte av.';

  @override
  String get notifChannelRides => 'Bekräfta turer';

  @override
  String get notifChannelRidesDesc =>
      'Frågar vilken hoj en automatiskt upptäckt tur kördes med.';

  @override
  String get notifChannelDigest => 'Veckosammandrag';

  @override
  String get notifChannelDigestDesc => 'En sammanfattning av veckans körning.';

  @override
  String get notifCrashTitle => 'Krasch upptäckt';

  @override
  String notifCrashBody(int seconds) {
    return 'Tryck på ”Jag är OK” inom $seconds s om allt är bra. ThrottleIQ kontaktar ingen åt dig.';
  }

  @override
  String get notifImOk => 'Jag är OK';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Tur upptäckt – $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Vi loggade den på $bike. Tryck för att bekräfta eller ändra.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Inspelningen stoppades';

  @override
  String get notifRecordingStoppedBody =>
      'Telefonen stoppade ThrottleIQ mitt i turen. Tryck för att återuppta turen.';

  @override
  String get notifForgottenRideTitle => 'Kör du fortfarande?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Hojen har inte rört sig sedan $time. Öppna ThrottleIQ för att avsluta turen där.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Turen har stått stilla ett tag, så inspelningen pausades. Öppna ThrottleIQ för att avsluta.';

  @override
  String get notifConfirm => 'Bekräfta';

  @override
  String get notifDigestTitle => 'Dagen på vägen';

  @override
  String get notifDigestTap => 'Tryck för att se din dag.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides turer',
      one: '1 tur',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saknar bekräftad hoj',
      one: '1 saknar bekräftad hoj',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Dela anonym användningsstatistik';

  @override
  String get shareUsageStatsDesc =>
      'Vilka skärmar som används och några viktiga steg, som att starta en tur. Aldrig din plats, dina turer, meddelanden eller ditt namn – och ingen reklam.';

  @override
  String get safeQrPrintAction => 'Skriv ut dekal';

  @override
  String get safeQrStickerTitle => 'MEDICINSK NÖDINFORMATION';

  @override
  String get safeQrStickerCaption =>
      'Skanna med valfri mobilkamera. Fungerar offline.';

  @override
  String get safeQrPrintFailed => 'Kunde inte öppna utskriftsfönstret.';

  @override
  String get feedSortHot => 'Hett';

  @override
  String get joinRideBadCode => 'Koden stämmer inte med någon tur.';

  @override
  String get joinRideAlreadyEnded => 'Turen är redan avslutad.';

  @override
  String get joinRideFull => 'Turen är full.';

  @override
  String get joinRideRemoved =>
      'Den som skapade turen har tagit bort dig från den.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Du kan bara köra med $max vänner åt gången.';
  }

  @override
  String get groupRidePickAtLeastOne => 'Välj minst 1 förare att köra med.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Välj minst $min förare – $short till.';
  }

  @override
  String get usernameRuleError =>
      'Användarnamn måste ha 3–20 tecken: bokstäver, siffror eller understreck.';

  @override
  String get groupRideTalkButton => 'Gruppsnack';

  @override
  String get groupRideLiveBannerTitle => 'Du är med på en grupptur live';

  @override
  String get groupRideLiveBannerAction => 'Öppna push-to-talk';

  @override
  String get groupRideRideStats => 'Turstatistik';

  @override
  String get maintSettingsTitle => 'Underhållsinställningar';

  @override
  String get maintCustomizeChecks => 'Anpassa kontroller';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Välj vad du vill bevaka och hur ofta';

  @override
  String get maintSyncOdometer => 'Synka mätarställning';

  @override
  String get maintSyncOdometerSubtitle =>
      'Ställ in appen efter hojens riktiga mätare';

  @override
  String get maintResetLogSubtitle =>
      'Markera flera punkter som servade på en gång';

  @override
  String get maintDistanceUnits => 'Enhet för sträcka';

  @override
  String get currencyTitle => 'Valuta';

  @override
  String get currencyHint => 'Ändrar bara symbolen. Beloppen räknas inte om.';

  @override
  String get maintRunningCosts => 'Driftkostnader';

  @override
  String get maintRunningCostsEmpty =>
      'Ange bränslepris, bränsleekonomi och servicekostnader för att se vad varje tur kostar';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost per $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Pris per liter';

  @override
  String get maintFuelPricePerGallon => 'Pris per gallon';

  @override
  String get maintAverageMileage => 'Bränsleekonomi, snitt';

  @override
  String get maintServiceCosts => 'Servicekostnader';

  @override
  String get maintServiceCostsHint =>
      'Tryck på en punkt för att ange vad den brukar kosta. När du har loggat service med kostnad används snittet av den i stället.';

  @override
  String get maintTypicalCost => 'Vanlig kostnad per service';

  @override
  String get maintTypicalCostHelper =>
      'Används för att uppskatta turens kostnad tills du loggar verkliga kostnader.';

  @override
  String maintCostFromHistory(String cost) {
    return 'snitt $cost loggat';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'vanligtvis $cost';
  }

  @override
  String get maintCostNotSet => 'Kostnad saknas';

  @override
  String get rideCostTitle => 'Turens kostnad';

  @override
  String get rideCostHint =>
      'Lägg till bränslepris, bränsleekonomi och servicekostnader för att se vad turen kostade dig.';

  @override
  String get rideCostSetUp => 'Ställ in';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Uppskattning · $distance km à $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Uppskattning · $distance mi à $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Bränsle $change mot din vanliga körning (turens trafik & fart)';
  }

  @override
  String get partOrderButton => 'Beställ';

  @override
  String partOrderTitle(String part) {
    return 'Beställ $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Funktionen testas. Ingen riktig beställning görs och inget debiteras.';

  @override
  String get partOrderCod => 'Betala vid leverans';

  @override
  String get partOrderName => 'Ditt namn';

  @override
  String get partOrderPhone => 'Telefonnummer';

  @override
  String get partOrderAddress => 'Leveransadress';

  @override
  String get partOrderQuantity => 'Antal';

  @override
  String get partOrderRequired => 'Krävs';

  @override
  String get partOrderPlace => 'Gör demobeställning';

  @override
  String get partOrderPlacedTitle => 'Demobeställning registrerad';

  @override
  String get partOrderPlacedBody =>
      'Funktionen testas. Ingen beställning gjordes och inget debiterades.';

  @override
  String get noOtherRidersYet => 'Inga andra förare att visa ännu.';

  @override
  String get loadMore => 'Läs in fler';

  @override
  String get loadOlderMessages => 'Läs in äldre meddelanden';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min körning';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count som du inte spelade in',
      one: '1 som du inte spelade in',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'I dag';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count turer',
      one: '1 tur',
      zero: 'Inga turer ännu',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min körning · $jamMinutes min stilla i trafiken';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inklusive $count turer du inte spelade in',
      one: 'Inklusive 1 tur du inte spelade in',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'Upptäckta turer finns i listan Turer';

  @override
  String get autoDetectedBadge => 'Autoupptäckt';

  @override
  String get autoDetectedReportHint =>
      'Autoupptäckt tur. Tryck för att rapportera ett problem med den.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Hårdbromsning $rate/100 km · −$pct %';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Dammiga eller våta vägar · −$pct %';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Kökörning $share % · −$pct %';
  }

  @override
  String adaptedTo(String km) {
    return 'Anpassat efter din körning: intervall $km';
  }

  @override
  String get addCustomCheck => 'Lägg till egen kontroll';

  @override
  String get advanceWarning => 'Förvarning';

  @override
  String get advanceWarningHelper =>
      'När ”snart dags” börjar gälla. Lämna tomt för standardvärdet.';

  @override
  String get allGoodNothingDue => 'Allt bra, inget att göra';

  @override
  String allGoodUntil(String date) {
    return 'Allt bra till ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'vid $km';
  }

  @override
  String get bundleBrakeService => 'Bromsservice';

  @override
  String get bundleChainCare => 'Kedjevård';

  @override
  String get bundleGeneralService => 'Allmän service';

  @override
  String get bundleOilChange => 'Oljebyte';

  @override
  String get checkNotTracked =>
      'Bevakas inte. Slå på den i Anpassa kontroller för att få påminnelser.';

  @override
  String comingUpNextDays(int days) {
    return 'På gång · kommande $days dagar';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'per $unit, allt inräknat';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Första $first → senaste $latest · snitt $avg';
  }

  @override
  String get countingFromBaseline => 'Räknas från: ';

  @override
  String get customCheckName => 'Kontrollens namn';

  @override
  String get customChecksSection => 'Dina egna kontroller';

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String get daysUnit => 'dagar';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Alla $count punkter som loggats vid besöket raderas, här och i molnet.',
      one: 'Den loggade punkten raderas här och i molnet.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Radera besöket?';

  @override
  String get doneIt => 'Gjort';

  @override
  String dueInDays(int days) {
    return 'om ~$days dagar';
  }

  @override
  String get dueOverdue => 'försenat';

  @override
  String get dueToday => 'ska göras i dag';

  @override
  String get dueTomorrow => 'i morgon';

  @override
  String get editInterval => 'Redigera intervall';

  @override
  String get editVisitTitle => 'Redigera besök';

  @override
  String everyNDays(int days) {
    return 'med $days dagars mellanrum';
  }

  @override
  String get exportFailed => 'Kunde inte skapa serviceboken. Försök igen.';

  @override
  String get exportNothingYet =>
      'Logga en service först. Det finns inget att exportera ännu.';

  @override
  String get exportServiceRecord => 'Exportera servicebok';

  @override
  String get exportServiceRecordSubtitle =>
      'En PDF med alla besök och kvitton, till en köpare eller din mekaniker';

  @override
  String freeServiceN(int n) {
    return 'Gratis service nr $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis servicar inom garantin:',
      one: '1 gratis service inom garantin:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galleri';

  @override
  String groupAllGood(int count) {
    return 'Allt bra · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'På gång · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Behöver åtgärdas · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Kontrollera de här · $count';
  }

  @override
  String get intervalDaysLabel => 'Eller antal dagar';

  @override
  String get intervalNeedKmOrDays =>
      'Ange en sträcka, ett antal dagar eller båda';

  @override
  String get intervalSection => 'Intervall';

  @override
  String get intervalSourceTemplate => 'Från hojens serviceschema';

  @override
  String get intervalSourceUser => 'Angett av dig';

  @override
  String get intervalWhicheverFirst => 'Det som inträffar först gäller.';

  @override
  String get itemHistory => 'Historik';

  @override
  String lastServiceLine(String details) {
    return 'Senast: $details';
  }

  @override
  String get lastServicedLabel => 'Senast gjort: ';

  @override
  String limitsByDate(String date) {
    return 'senast $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km eller $date, det som kommer först';
  }

  @override
  String get logItNow => 'Logga nu';

  @override
  String get logVisitTitle => 'Logga ett besök';

  @override
  String get maintAdaptSubtitle =>
      'Förkorta intervallen vid kökörning, hårdbromsning och dåliga vägar';

  @override
  String get maintAdaptTitle => 'Anpassa efter min körning';

  @override
  String maintAlertDueSoon(String item) {
    return '$item: snart dags';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item: försenat';
  }

  @override
  String get maintDueToday => 'Ska göras i dag';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar kvar',
      one: '1 dag kvar',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km kvar';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km eller $days dagar kvar, det som kommer först';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Skulle ha gjorts för $days dagar sedan',
      one: 'Skulle ha gjorts i går',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km över';
  }

  @override
  String get maintRemindersSubtitle =>
      'Meddela mig när något ska göras och innan papper går ut';

  @override
  String get maintRemindersTitle => 'Underhållspåminnelser';

  @override
  String get maintScheduleNotSet =>
      'Inte inställt. Tryck för att välja hojens serviceschema';

  @override
  String get maintScheduleTitle => 'Schema & körförhållanden';

  @override
  String get maintUnknownStatus =>
      'Inte känt ännu. Ange när det gjordes senast';

  @override
  String get markFixed => 'Åtgärdat';

  @override
  String get moneyTitle => 'Driftkostnader';

  @override
  String nextDueLine(String item, String when) {
    return 'Nästa: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Näst på tur: $item';
  }

  @override
  String get notSure => 'Vet inte';

  @override
  String get notifChannelMaintenance => 'Underhåll';

  @override
  String get notifChannelMaintenanceDesc =>
      'Servicepåminnelser och papper som går ut';

  @override
  String get odometerAtThatTime => 'Mätarställning vid tillfället';

  @override
  String get oilBrandLabel => 'Använd olja';

  @override
  String get oilDetails => 'Motorolja';

  @override
  String get oilGradeFull => 'Helsyntet';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Byt efter ungefär $km $unit eller $days dagar';
  }

  @override
  String get oilGradeMineral => 'Mineral';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Nästa oljebyte inställt på $km $unit eller $days dagar';
  }

  @override
  String get oilGradeSemi => 'Halvsyntet';

  @override
  String get oneOffJob => 'Något annat (engångsjobb)';

  @override
  String get orJoiner => ' eller ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc har gått ut';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc går ut om $days dagar';
  }

  @override
  String get paperworkDrivingLicence => 'Körkort';

  @override
  String get paperworkEmpty =>
      'Lägg till fordonsskatt, försäkring och andra papper för att få en påminnelse innan de går ut.';

  @override
  String get paperworkEmptyAbroad =>
      'Lägg till fordonsskatt, försäkring och andra papper för att få en påminnelse innan de går ut.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Gick ut $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Går ut $date · $days dagar kvar';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Går ut $date';
  }

  @override
  String get paperworkFitness => 'Besiktning';

  @override
  String get paperworkInspection => 'Besiktning';

  @override
  String get paperworkInsurance => 'Försäkring';

  @override
  String get paperworkPickExpiry => 'Välj utgångsdatum';

  @override
  String get paperworkRegistration => 'Registreringsbevis';

  @override
  String get paperworkRoadTax => 'Fordonsskatt';

  @override
  String get paperworkTaxToken => 'Fordonsskatt';

  @override
  String get paperworkTitle => 'Papper';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Service $maint + bränsle $fuel';
  }

  @override
  String get pickDateOptional => 'Datum (valfritt)';

  @override
  String get precheckAllGood => 'Allt bra';

  @override
  String get precheckChain => 'Kedja';

  @override
  String get precheckChainHint =>
      'Cirka 2–3 cm slack, smord, inga tröga ställen';

  @override
  String get precheckControls => 'Reglage';

  @override
  String get precheckControlsHint =>
      'Bromsar, koppling, gas och vajrar går mjukt';

  @override
  String get precheckInstructions =>
      'Gå ett varv runt hojen och tryck på det som inte är som det ska. Cirka 30 sekunder.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Noterat vid snabbkoll · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Senast kontrollerad för $days dagar sedan',
      one: 'Senast kontrollerad i går',
      zero: 'Kontrollerad i dag',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Ljus';

  @override
  String get precheckLightsHint =>
      'Strålkastare, bakljus, bromsljus, blinkers, tuta';

  @override
  String get precheckNeedsWork => 'Behöver åtgärdas';

  @override
  String get precheckNever =>
      'Ett varv runt hojen på 30 sekunder, en gång i veckan';

  @override
  String get precheckOil => 'Olja & vätskor';

  @override
  String get precheckOilHint =>
      'Oljenivå i synglaset, inga läckor, bromsvätska över MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Spara $count problem',
      one: 'Spara 1 problem',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Stöd';

  @override
  String get precheckStandsHint => 'Sidostöd och centralstöd fjädrar tillbaka';

  @override
  String get precheckTires => 'Däck & hjul';

  @override
  String get precheckTiresHint => 'Lufttryck, mönster, inga jack eller bulor';

  @override
  String get precheckTitle => 'Snabbkoll';

  @override
  String projectedDue(String date, String when) {
    return 'Beräknat: $date ($when)';
  }

  @override
  String get quickPicks => 'Snabbval';

  @override
  String get receiptLabel => 'Kvitto';

  @override
  String get receiptPickFailed => 'Kunde inte lägga till fotot.';

  @override
  String get remindMeLater => 'Påminn mig senare';

  @override
  String get removeCheck => 'Ta bort kontroll';

  @override
  String get ridingProfileNormal => 'Mest asfalterade vägar';

  @override
  String get ridingProfileNormalHelper =>
      'Stads- och landsvägskörning på hyfsade vägar.';

  @override
  String get ridingProfileSevere => 'Dammiga, våta eller trasiga vägar';

  @override
  String get ridingProfileSevereHelper =>
      'Byggdamm, översvämmade gator, dåliga byvägar. Luftfilter och kedja behöver service tidigare.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar kvar',
      one: '1 dag kvar',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km kvar';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km eller $days dagar kvar';
  }

  @override
  String rowOverBy(String km) {
    return '$km över';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar för sent',
      one: '1 dag för sent',
      zero: 'Ska göras i dag',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Spara besök · $count punkter';
  }

  @override
  String get scheduleApproximate => 'Ungefärligt';

  @override
  String get scheduleVerified => 'Från instruktionsboken';

  @override
  String get serviceRecordColCost => 'Kostnad';

  @override
  String get serviceRecordColDate => 'Datum';

  @override
  String get serviceRecordColOdometer => 'Mätarställning';

  @override
  String get serviceRecordColShop => 'Verkstad';

  @override
  String get serviceRecordColWork => 'Utfört arbete';

  @override
  String get serviceRecordFooter =>
      'Skapad med ThrottleIQ utifrån ägarens egna uppgifter';

  @override
  String serviceRecordGenerated(String date) {
    return 'Skapad $date';
  }

  @override
  String get serviceRecordTitle => 'Servicebok';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count besök',
      one: '1 besök',
    );
    return '$_temp0 · $total totalt';
  }

  @override
  String get serviceVisit => 'Servicebesök';

  @override
  String get setLastDone => 'Ange senast gjort';

  @override
  String get setLastDoneHelper =>
      'Ungefär räcker. Det är bara där nedräkningen börjar.';

  @override
  String setLastDoneTitle(String item) {
    return 'När gjordes $item senast?';
  }

  @override
  String get setupCardBody =>
      'Välj hojens serviceschema och ange när oljan senast byttes, så får du riktiga servicedatum.';

  @override
  String get setupCardTitle => 'Ställ in underhåll';

  @override
  String get setupLastOilQuestion => 'När byttes oljan senast?';

  @override
  String get setupOilLabel => 'Motorolja';

  @override
  String get setupOilUnknown => 'Jag vet inte';

  @override
  String get setupOthersSame => 'Allt annat gjordes också vid den servicen';

  @override
  String get setupResetIntervals =>
      'Använd schemats intervall för alla kontroller';

  @override
  String get setupResetIntervalsHelper =>
      'Ersätter intervall du har ändrat. Låt det vara av om du vill behålla dina ändringar.';

  @override
  String get setupRoadsLabel => 'Dina vägar';

  @override
  String get setupSave => 'Spara och visa mitt underhåll';

  @override
  String get setupScheduleLabel => 'Serviceschema';

  @override
  String get setupTelemetryNote =>
      'Trafik och bromsning mäts från dina turer. Du kan stänga av det i inställningarna.';

  @override
  String get setupTitle => 'Ställ in underhåll';

  @override
  String get shopKindAuthorized => 'Märkesverkstad';

  @override
  String get shopKindLocal => 'Lokal mekaniker';

  @override
  String get shopKindSelf => 'Gjorde det själv';

  @override
  String get shopNameHint => 't.ex. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Var';

  @override
  String get showAllItems => 'Visa alla punkter';

  @override
  String showMoreVisits(int count) {
    return 'Visa $count till';
  }

  @override
  String get showTrackedOnly => 'Visa bara bevakade';

  @override
  String snoozedFor(int days) {
    return 'OK, påminnelsen kommer tillbaka om $days dagar.';
  }

  @override
  String get spendOil => 'Motorolja & filter';

  @override
  String get spendParts => 'Andra delar & arbete';

  @override
  String get spendVisits => 'Service (ospecificerad)';

  @override
  String get spentLast12Months => 'utgifter de senaste 12 månaderna';

  @override
  String get statusUnknown => 'Okänt';

  @override
  String get today => 'I dag';

  @override
  String get undo => 'Ångra';

  @override
  String get upNext => 'Näst på tur';

  @override
  String get visitDetails => 'Om besöket';

  @override
  String get visitPickSomething => 'Bocka för minst en sak som gjordes.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter loggade',
      one: '1 punkt loggad',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Totalsumma (valfritt)';

  @override
  String get visitUpdated => 'Besöket uppdaterat';

  @override
  String get warnDaysBefore => 'Dagar innan';

  @override
  String warnKmBefore(String unit) {
    return '$unit innan';
  }

  @override
  String get whatWasDone => 'Vad som gjordes';

  @override
  String get odometerPhotoHelper =>
      'Skriv in mätarställningen som syns på fotot.';

  @override
  String get forumPulse => 'Puls';

  @override
  String get forumHubs => 'Hubbar';

  @override
  String get pulseFilterAll => 'Alla';

  @override
  String get pulseFilterMyBikes => 'Mina hojar';

  @override
  String get pulseFilterHelp => 'Hjälp & lösningar';

  @override
  String get pulseFilterDiy => 'DIY-guider';

  @override
  String get pulseFilterMostVoted => 'Flest röster';

  @override
  String get pulseFilterSaved => 'Sparade';

  @override
  String get pulseEmptyTitle => 'Det är tyst i depån';

  @override
  String get pulseEmptyBody =>
      'Följ några hubbar eller lägg till din hoj i Garage, så dyker de senaste diskussionerna upp här.';

  @override
  String get pulseExploreHubs => 'Utforska hubbar';

  @override
  String get pulseNoPostsYet =>
      'Inga diskussioner i dina hubbar ännu. Starta en!';

  @override
  String get pulseNoMatches => 'Inga inlägg matchar filtret ännu.';

  @override
  String get pulseNoSaved =>
      'Tryck på bokmärket på ett inlägg för att spara det här.';

  @override
  String get savePost => 'Spara inlägg';

  @override
  String get unsavePost => 'Ta bort från sparade';

  @override
  String get searchForumsHint => 'Sök forum, märken, förare';

  @override
  String get startDiscussion => 'Starta en diskussion';

  @override
  String get createRiderClub => 'Skapa klubb';

  @override
  String get yourGarageHubs => 'Ditt garage';

  @override
  String get garageHubEmpty =>
      'Lägg till din hoj i Garage för att låsa upp ägarnas egna diskussioner om felsökning och trimning.';

  @override
  String get openGarage => 'Öppna Garage';

  @override
  String get askOwners => 'Fråga ägare';

  @override
  String get browseModelBoard => 'Visa forumet';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trådar',
      one: '1 tråd',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Märkesdepåer';

  @override
  String get openPaddock => 'Öppna depån';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count förare',
      one: '1 förare',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Ämnesforum';

  @override
  String get communityClubs => 'Förarklubbar';

  @override
  String get clubMaintainerBadge => 'Ansvarig';

  @override
  String get boardWrenchBench => 'Mekbänken';

  @override
  String get boardWrenchBenchBlurb => 'Underhåll, service, fixa själv';

  @override
  String get boardSparkPlug => 'Tändstiftshörnan';

  @override
  String get boardSparkPlugBlurb => 'El, batteri, ECU-mappning';

  @override
  String get boardApexLab => 'Apexlabbet';

  @override
  String get boardApexLabBlurb => 'Körteknik, bandagar, kurvtagning';

  @override
  String get boardTwoStroke => 'Tvåtaktsrök';

  @override
  String get boardTwoStrokeBlurb =>
      'Klassiska tvåtaktare, förgasare, oljeblandning';

  @override
  String get boardEngineRebuild => 'Motorrenovering';

  @override
  String get boardEngineRebuildBlurb => 'Topp, vevparti, bearbetning';

  @override
  String get boardOilReviews => 'Oljetester';

  @override
  String get boardOilReviewsBlurb => 'Motorolja, klasser, bytesintervall';

  @override
  String get boardDirtTrails => 'Grus & stig';

  @override
  String get boardDirtTrailsBlurb => 'Offroadhojar och stigkörning';

  @override
  String get boardMileageLab => 'Bränslelabbet';

  @override
  String get boardMileageLabBlurb =>
      'Tips om bränsleekonomi och riktiga siffror';

  @override
  String openBrandForumNamed(String brand) {
    return 'Öppna märkesforumet ”$brand”';
  }

  @override
  String get forumPostTypeLabel => 'Typ av inlägg';

  @override
  String get forumPostTypeTroubleshoot => 'Felsökning';

  @override
  String get forumPostTypeDiyGuide => 'DIY-guide';

  @override
  String get forumPostTypeGearReview => 'Utrustningstest';

  @override
  String get forumPostTypeGeneral => 'Allmänt';

  @override
  String get forumTagSolved => 'Löst';

  @override
  String get forumTagHelpNeeded => 'Behöver hjälp';

  @override
  String get forumTagGuide => 'Guide';

  @override
  String get forumTagGear => 'Utrustning';

  @override
  String get forumAttachMyBike => 'Visa min hoj på inlägget';

  @override
  String get forumNoBikeToAttach =>
      'Lägg till en hoj i Garage för att visa den på dina inlägg.';

  @override
  String get forumAttachmentRide => 'Tursammanfattning';

  @override
  String get forumAttachmentMaintenance => 'Underhållslogg';

  @override
  String get forumRemoveAttachment => 'Ta bort bilaga';

  @override
  String attachmentSharedFrom(String name) {
    return 'Delad av $name från egen logg.';
  }

  @override
  String get forumAcceptedSolution => 'Godkänd lösning';

  @override
  String get forumAcceptSolution => 'Godkänn som lösning';

  @override
  String get forumUnacceptSolution => 'Ta bort som lösning';

  @override
  String get forumMarkSolved => 'Markera som löst';

  @override
  String get forumReopen => 'Öppna igen';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Kunde inte uppdatera lösningen: $e';
  }

  @override
  String get shareToForum => 'Dela i forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Tur den $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Lägg till foton ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count inlägg',
      one: '1 inlägg',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Kunde inte ladda upp foto(n): $e';
  }

  @override
  String get chatTyping => 'skriver…';

  @override
  String get signOutFailed => 'Kunde inte logga ut. Försök igen.';

  @override
  String get deleteAccountFailed =>
      'Kunde inte radera ditt konto. Försök igen.';

  @override
  String get deleteAccountOffline =>
      'Ingen anslutning. Kontrollera ditt internet och försök igen.';

  @override
  String get updateRequiredTitle => 'Uppdatering krävs';

  @override
  String get updateRequiredBody =>
      'Den här versionen av ThrottleIQ fungerar inte längre med servern. Installera den senaste versionen för att fortsätta använda appen.';

  @override
  String get updateRequiredAction => 'Hämta senaste versionen';

  @override
  String get updateRequiredPlayAction => 'Uppdatera på Google Play';

  @override
  String get updateRequiredExportRides => 'Exportera mina turer';

  @override
  String get updateRequiredNoRidesToExport =>
      'Det finns inga turer på den här telefonen att exportera.';

  @override
  String get sideloadBlockedTitle => 'Installera ThrottleIQ från Google Play';

  @override
  String get sideloadBlockedBody =>
      'Den här kopian av ThrottleIQ installerades inte från Google Play (det kan till exempel vara en APK du laddat ned eller byggt själv), så den kan inte ansluta till servern. Installera appen från Google Play eller titta runt i demoläget.';

  @override
  String get sideloadBlockedPlayAction => 'Öppna Play Butik';

  @override
  String get sideloadBlockedTesting =>
      'Finns inte Google Play på din enhet? Skriv till oss på WhatsApp (01327045005) så hjälper vi dig.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Skriv på WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Prova demoläget';

  @override
  String get reauthRequiredTitle => 'Bekräfta att det är du';

  @override
  String get reauthRequiredBody =>
      'Av säkerhetsskäl behöver du bekräfta ditt lösenord för att radera kontot.';

  @override
  String get reauthWrongPassword => 'Lösenordet är fel.';

  @override
  String get reauthFailed =>
      'Kunde inte bekräfta din identitet. Kontot har inte raderats.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Radera även (valfritt):';

  @override
  String get archiveOptSharedRides => 'Delade turer';

  @override
  String get archiveOptSharedRidesHint =>
      'Tar bort hojens turer från communityflödet.';

  @override
  String get archiveOptMiles => 'Beräknad sträcka';

  @override
  String get archiveOptMilesHint =>
      'Nollställer hojens sträcka och turräknare. Turerna finns kvar i din historik.';

  @override
  String get archiveOptServiceLogs => 'Serviceloggar';

  @override
  String get archiveOptServiceLogsHint => 'Raderar hojens underhållshistorik.';

  @override
  String get archiveOptPhotos => 'Foton';

  @override
  String get archiveOptPhotosHint => 'Tar bort hojens bild och servicekvitton.';

  @override
  String get archiveBikeConfirm => 'Arkivera hoj';

  @override
  String get bikeArchivedTitle => 'Hojen är arkiverad';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike är arkiverad. Den $date, om tre månader, raderas hojen och alla dess turer och loggar permanent. Fram till dess kan du avarkivera den, ladda ned en kopia av dess data eller radera den direkt.';
  }

  @override
  String get downloadLocalCopy => 'Ladda ned en lokal kopia';

  @override
  String get deleteNowAction => 'Radera nu';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagar',
      one: '1 dag',
      zero: 'mindre än en dag',
    );
    return 'Raderas om $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Kunde inte exportera: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Kunde inte ta bort de delade turerna, så hojen arkiverades inte. Kontrollera anslutningen och försök igen.';

  @override
  String get badgeHowToEarn => 'Så får du den';

  @override
  String badgeEarnedOn(String date) {
    return 'Uppnådd $date';
  }

  @override
  String get badgeEarnedStatus => 'Uppnådd';

  @override
  String get badgeLockedStatus => 'Låst';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit kvar';
  }

  @override
  String get badgeShareAction => 'Dela';

  @override
  String badgeShareText(String badge) {
    return 'Jag har fått utmärkelsen $badge på ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Tryck för detaljer';

  @override
  String tourStepCounter(int current, int total) {
    return 'Steg $current av $total';
  }

  @override
  String get tourBack => 'Tillbaka';

  @override
  String get tourNext => 'Nästa';

  @override
  String get tourFinish => 'Börja köra';

  @override
  String get tourShowMeLive => 'Visa skärmen';

  @override
  String get tourRecordTitle => 'Klara, färdiga, kör';

  @override
  String get tourRecordSubtitle =>
      'Fliken Spela in är utgångspunkten: välj hoj, välj hur du kör och ge dig av.';

  @override
  String get tourRecordBikeTitle => 'Din aktiva hoj';

  @override
  String get tourRecordBikeBody =>
      'Hojkortet högst upp visar vilken hoj turen räknas till. Tryck på det för att byta hoj.';

  @override
  String get tourRecordModeTitle => 'Solo eller grupp';

  @override
  String get tourRecordModeBody =>
      'Kör solo, eller starta en grupptur och bjud in vänner eller dela en kod.';

  @override
  String get tourRecordStartTitle => 'Håll inne för att starta';

  @override
  String get tourRecordStartBody =>
      'Håll inne startringen, så startar du aldrig en tur av misstag.';

  @override
  String get tourCockpitTitle => 'Din cockpit under turen';

  @override
  String get tourCockpitSubtitle =>
      'När du startar fylls skärmen av en cockpit som du läser av med en snabb blick.';

  @override
  String get tourCockpitLocation => 'Spela in › Starta tur';

  @override
  String get tourCockpitGaugesTitle => 'Se farten direkt';

  @override
  String get tourCockpitGaugesBody =>
      'Stor visning av fart, sträcka och snittfart, lätt att läsa från ett styrfäste. Pausa, återuppta eller avsluta när du vill.';

  @override
  String get tourCockpitShareTitle => 'Dela din liveposition';

  @override
  String get tourCockpitShareBody =>
      'Skicka en livelänk till familjen så att de kan följa turen. Delningen avslutas när turen är slut.';

  @override
  String get tourCockpitSafetyTitle => 'Varningar under turen';

  @override
  String get tourCockpitSafetyBody =>
      'Få varningar om för hög fart, hårdbromsning och trötthet. ThrottleIQ upptäcker ännu inte krascher och kontaktar ingen åt dig.';

  @override
  String get tourAutoTitle => 'Autospårning';

  @override
  String get tourAutoSubtitle =>
      'Glömde du trycka på start? ThrottleIQ kan märka att du kör och logga turen åt dig.';

  @override
  String get tourAutoLocation => 'Garage › Inställningar';

  @override
  String get tourAutoDetectTitle => 'Slå på en gång';

  @override
  String get tourAutoDetectBody =>
      'Slå på ”Upptäck turer automatiskt” i Inställningar så startar inspelningen av sig själv när du kör iväg.';

  @override
  String get tourAutoFilterTitle => 'Hoppar över korta resor';

  @override
  String get tourAutoFilterBody =>
      'Promenader och mycket korta resor hoppas över. En buss- eller bilresa kan ändå spelas in: radera den så dras sträckan av från din hoj.';

  @override
  String get tourAutoHistoryTitle => 'Granska upptäckter';

  @override
  String get tourAutoHistoryBody =>
      'Upptäckta turer visas i listan Turer. Öppna en för att kontrollera eller radera den.';

  @override
  String get tourRidesTitle => 'Din körning i siffror';

  @override
  String get tourRidesSubtitle =>
      'Fliken Turer gör om varje tur till trender, poäng och utmärkelser.';

  @override
  String get tourRidesScoreTitle => 'Poäng och förarrang';

  @override
  String get tourRidesScoreBody =>
      'Poängen visar hur mjukt du kör. Din rang stiger med sträckan du kör.';

  @override
  String get tourRidesChartsTitle => 'Trenddiagram';

  @override
  String get tourRidesChartsBody =>
      'Öppna fliken Analys för sträcka och fart över tid. Under Historik öppnar du Alla turer för att sortera dem och se en turs sammanfattning.';

  @override
  String get tourRidesBadgesTitle => 'Utmärkelser';

  @override
  String get tourRidesBadgesBody =>
      'Tryck på ditt foto bredvid Din resa för att öppna profilen. Där finns dina utmärkelser; tryck på en för att se vad som krävs för att låsa upp den.';

  @override
  String get tourGarageTitle => 'Ditt garage';

  @override
  String get tourGarageSubtitle =>
      'Alla dina hojar, var och en med egna turer, egen sträcka och servicehistorik.';

  @override
  String get tourGarageActiveTitle => 'Välj aktiv hoj';

  @override
  String get tourGarageActiveBody =>
      'Nya turer och kilometer räknas till den aktiva hojen. Byt när du vill.';

  @override
  String get tourGarageDetailTitle => 'Hojens egen sida';

  @override
  String get tourGarageDetailBody =>
      'Tryck på en hoj för att öppna dess underhållssida: kontroller, bränsle och turer. Ändra foto och specifikationer i menyn ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Arkivera gamla hojar';

  @override
  String get tourGarageArchiveBody =>
      'Sålt en hoj? Arkivera den. Den ligger under Arkiverade hojar i 90 dagar, och fram till dess kan du avarkivera den.';

  @override
  String get tourMaintenanceTitle => 'Underhåll i tid';

  @override
  String get tourMaintenanceSubtitle =>
      'Servicepåminnelser utifrån kilometrarna du faktiskt kör.';

  @override
  String get tourMaintenanceLocation => 'Garage › Underhåll';

  @override
  String get tourMaintenanceDueTitle => 'Se direkt vad som är på gång';

  @override
  String get tourMaintenanceDueBody =>
      'Olja, kedja, bromsar och mer, alla med en färgkodad nedräkning till nästa service.';

  @override
  String get tourMaintenanceOdoTitle => 'Synka mätarställningen';

  @override
  String get tourMaintenanceOdoBody =>
      'Skriv in hojens riktiga mätarställning då och då så att alla nedräkningar stämmer.';

  @override
  String get tourMaintenanceLogTitle => 'Logga en service';

  @override
  String get tourMaintenanceLogBody =>
      'Skriv in vad som gjordes så börjar nedräkningen om.';

  @override
  String get tourPlacesTitle => 'Platser för förare';

  @override
  String get tourPlacesSubtitle =>
      'Bränsle, verkstäder, reservdelar och träffpunkter nära dig, på karta eller i lista.';

  @override
  String get tourPlacesMapTitle => 'Karta och filter';

  @override
  String get tourPlacesMapBody =>
      'Filtrera på kategori, växla mellan karta och lista och få vägbeskrivning till alla platser.';

  @override
  String get tourPlacesSavedTitle => 'Sparade platser';

  @override
  String get tourPlacesSavedBody =>
      'Tryck på Sparade, bredvid Alla, för att se platserna du har bokmärkt. De fungerar offline.';

  @override
  String get tourPlacesAddTitle => 'Lägg till en plats';

  @override
  String get tourPlacesAddBody =>
      'Känner du till en bra mekaniker? Lägg till stället och betygsätt platser för att hjälpa andra förare.';

  @override
  String get tourSocialTitle => 'Kör tillsammans';

  @override
  String get tourSocialSubtitle =>
      'Dela turer, hitta förare och snacka hoj, allt på samma ställe.';

  @override
  String get tourSocialFeedTitle => 'Turflöde och personer';

  @override
  String get tourSocialFeedBody =>
      'Se delade turer, hitta förare att följa och skriv direkt till dem.';

  @override
  String get tourSocialForumsTitle => 'Forum';

  @override
  String get tourSocialForumsBody =>
      'Forum per hojmodell för modifieringar, problem och träffar.';

  @override
  String get tourSocialGroupTitle => 'Gruppturer';

  @override
  String get tourSocialGroupBody =>
      'Kör i grupp på en livekarta, med push-to-talk till hela gänget.';

  @override
  String get tourProfileTitle => 'Din förarprofil';

  @override
  String get tourProfileSubtitle =>
      'Din offentliga sida: statistik, garage, följare och vilka du följer.';

  @override
  String get tourProfileLocation => 'Garage › Visa profil';

  @override
  String get tourProfileQrTitle => 'Följ via QR';

  @override
  String get tourProfileQrBody =>
      'Visa din QR-kod så att en körkompis kan följa dig med en skanning, eller skanna kompisens.';

  @override
  String get tourProfilePrivacyTitle => 'Du väljer vem som ser vad';

  @override
  String get tourProfilePrivacyBody =>
      'Under Redigera profil bestämmer du vem som kan se din profil och dina hojar.';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR, ditt medicinska kort';

  @override
  String get tourProfileSafeQrBody =>
      'Skapa i Inställningar ett skanningsbart kort med blodgrupp och nödkontakter för räddningspersonal.';

  @override
  String get tourForumsFindTitle => 'Hitta hojens forum';

  @override
  String get tourForumsFindBody =>
      'De senaste inläggen visas först. Scrolla lite för att hitta hojens forum, Märken och ämnesforum, eller sök på hoj eller ämne.';

  @override
  String get tourForumsAskTitle => 'Fråga och svara';

  @override
  String get tourForumsAskBody =>
      'Tryck på Skriv inlägg för att fråga om ett problem eller dela en DIY-guide eller ett utrustningstest. Svaret som löste problemet markeras som lösningen.';

  @override
  String get tourForumsBikeTitle => 'Visa din hoj';

  @override
  String get tourForumsBikeBody =>
      'Bifoga din hoj eller en underhållslogg till ett inlägg, så att andra vet exakt vad du kör.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Alla dina hojar, var och en med egen mätarställning och servicehistorik.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Underhåll öppnas för den aktiva hojen. Byt när du vill.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Tryck på en hoj för att öppna dess underhållssida: kontroller och bränsle. Ändra foto och specifikationer i menyn ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Din offentliga sida: statistik och garage.';

  @override
  String get fuelTitle => 'Bränsle';

  @override
  String get fuelLogTitle => 'Bränslelogg';

  @override
  String get fuelAddTitle => 'Logga tankning';

  @override
  String get fuelEditTitle => 'Redigera tankning';

  @override
  String get fuelLitersLabel => 'Liter';

  @override
  String get fuelGallonsLabel => 'Gallon';

  @override
  String get fuelKmAgoLabel => 'Tankade för hur många km sedan? (valfritt)';

  @override
  String get fuelMilesAgoLabel =>
      'Tankade för hur många miles sedan? (valfritt)';

  @override
  String get fuelKmAgoHint =>
      'Glömde du logga? Ange hur många km du kört sedan dess, så räknas mätarställningen bakåt.';

  @override
  String get fuelMilesAgoHint =>
      'Glömde du logga? Ange hur många miles du kört sedan dess, så räknas mätarställningen bakåt.';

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
    return '$item om $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: $when över tiden';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item ska göras nu';
  }

  @override
  String get widgetServiceFallback => 'Service';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagar',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Inga data ännu';

  @override
  String get widgetNoServiceData => 'Inga servicedata ännu';

  @override
  String get widgetNoBike => 'Ingen hoj ännu';

  @override
  String get widgetNoFuelData => 'Inga tankningar ännu';

  @override
  String widgetStreakDays(int count) {
    return 'Svit: $count d';
  }

  @override
  String get fuelTotalCostLabel => 'Totalt betalat';

  @override
  String get fuelPricePerLiterLabel => 'Pris per liter';

  @override
  String get fuelPriceHint =>
      'Fyll i två av liter, totalt betalat och pris per liter; det tredje räknas ut.';

  @override
  String get fuelPriceHintGallons =>
      'Fyll i två av gallon, totalt betalat och pris per gallon; det tredje räknas ut.';

  @override
  String get fuelFullTankLabel => 'Full tank';

  @override
  String fuelFullTankHint(String unit) {
    return 'Behövs för $unit. Stäng av om du inte tankade fullt.';
  }

  @override
  String get fuelStationLabel => 'Mack (valfritt)';

  @override
  String get fuelSave => 'Spara tankning';

  @override
  String get fuelSaved => 'Tankningen sparad';

  @override
  String get fuelUpdated => 'Tankningen uppdaterad';

  @override
  String get fuelSaveFailed => 'Kunde inte spara tankningen. Försök igen.';

  @override
  String get fuelDeleteTitle => 'Radera tankningen?';

  @override
  String get fuelDeleteBody =>
      'Den tas bort från telefonen och din säkerhetskopia.';

  @override
  String get fuelDeleted => 'Tankningen raderad';

  @override
  String get fuelMoneyRequired => 'Ange totalsumma eller pris per liter';

  @override
  String get fuelMoneyRequiredGallons =>
      'Ange totalsumma eller pris per gallon';

  @override
  String get fuelOdometerBelowEarlier =>
      'Lägre än mätarställningen vid en tidigare tankning';

  @override
  String get visitOdometerBelowEarlier =>
      'Lägre än mätarställningen vid ett tidigare besök. Om mätaren har bytts kan du spara ändå.';

  @override
  String get fuelOdometerAboveLater =>
      'Högre än mätarställningen vid en senare tankning';

  @override
  String get fuelEmptyTitle => 'Inga tankningar loggade ännu';

  @override
  String fuelEmptyBody(String unit) {
    return 'Logga varje tankning för att se dina verkliga $unit och bränslekostnader.';
  }

  @override
  String get fuelPartial => 'Delvis';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'Snitt $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Senaste $unit';
  }

  @override
  String get fuelTotalSpent => 'Bränslekostnad';

  @override
  String get fuelTotalLiters => 'Liter';

  @override
  String fuelCostPerKm(String unit) {
    return 'Kostnad per $unit';
  }

  @override
  String get fuelAvgPrice => 'Snittpris/L';

  @override
  String get fuelAvgPriceGallon => 'Snittpris/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tankningar',
      one: '1 tankning',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit visas efter två tankningar till full tank.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Inga tankningar ännu. Logga en för att följa $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Snitt $efficiency $unit · tankade senast $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Tankade senast $date';
  }

  @override
  String get archiveOptFuelLogs => 'Bränsleloggar';

  @override
  String get archiveOptFuelLogsHint => 'Raderar hojens tankningshistorik.';

  @override
  String get chartFuelSpend => 'Bränslekostnad per månad';

  @override
  String get chartFuelEfficiency => 'Bränsleekonomi';

  @override
  String get chartFuelCostPerKm => 'Bränslekostnad per km';

  @override
  String get chartFuelGallons => 'Gallon per månad';

  @override
  String get chartFuelLiters => 'Liter per månad';

  @override
  String get fuelChartEmptyHint => 'Logga tankningar för att se det här';

  @override
  String get analyticsColMonth => 'Månad';

  @override
  String get analyticsColFillUps => 'Tankningar';

  @override
  String get analyticsColDistance => 'Sträcka';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Ditt högsta var $value i $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sträckor mellan fulla tankar',
      one: '1 sträcka mellan fulla tankar',
    );
    return 'Snitt $value över $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Logga två tankningar till full tank för att mäta det här.';

  @override
  String get oemGuideTitle => 'Håll inspelningen igång';

  @override
  String oemGuideIntro(String brand) {
    return 'Telefoner från $brand stänger appar i bakgrunden för att spara batteri, vilket kan klippa av en tur. Ändra de här tre inställningarna en gång.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Slå på Autostart (kallas även automatisk start eller bakgrundsstart) för ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Öppna autostart';

  @override
  String get oemGuideStepBattery =>
      'I appinformationen för ThrottleIQ ställer du in Batteri på ”Inga begränsningar” eller ”Tillåt bakgrundsaktivitet”.';

  @override
  String get oemGuideStepLock =>
      'Lås ThrottleIQ bland senaste appar (håll fingret på kortet eller dra det nedåt), så stängs appen inte när du rensar.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Steg för steg för telefoner från $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Klipps turerna av på $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Telefoner från $brand kan stänga ThrottleIQ mitt i turen för att spara batteri. Tre inställningar stoppar det, och det tar en minut.';
  }

  @override
  String get oemGuideShowMe => 'Visa mig';

  @override
  String get oemGuideStepSleepingApps =>
      'Under Batteri (Enhetsvård) → Gränser för bakgrundsanvändning tar du bort ThrottleIQ från Appar i viloläge och Appar i djupt viloläge.';

  @override
  String get oemGuideOpenBatterySettings => 'Öppna batteriinställningar';

  @override
  String get oemGuideSettingsTitle => 'Avbryts dina turer?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Batteriinställningar som låter telefoner från $brand fortsätta spela in';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Vissa telefoner stänger appar i bakgrunden för att spara batteri, vilket kan klippa av en tur. Om det händer ofta, ändra de här tre inställningarna en gång.';

  @override
  String get oemGuideMoreHelpGeneric => 'Steg för steg för andra telefoner';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Batteriinställningar som låter telefonen fortsätta spela in';

  @override
  String get yourThrottleIqSection => 'Ditt ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Behåll bara det du använder. När du stänger av något döljs det och slutar samla in data. Inget raderas, så du kan slå på det igen när du vill.';

  @override
  String get communityFieldLabel => 'Community';

  @override
  String get communityFullLabel => 'Allt';

  @override
  String get communityFullDescription => 'Turer, förare & forum';

  @override
  String get communityForumsLabel => 'Bara forum';

  @override
  String get communityForumsDescription => 'Inget flöde, inga personer';

  @override
  String get communityOffLabel => 'Av';

  @override
  String get communityOffDescription => 'Ingen community';

  @override
  String get placesModuleTitle => 'Platser & rutter';

  @override
  String get placesModuleSubtitle =>
      'Bränsle, mekaniker, poliskontroller och sparade rutter';

  @override
  String get rideTrackingModuleTitle => 'Turspårning';

  @override
  String get rideTrackingModuleSubtitle =>
      'Inspelning, turanalys och automatisk mätarställning. Använder din plats.';

  @override
  String get moduleKeepOnAction => 'Behåll på';

  @override
  String get moduleTurnOffAction => 'Stäng av';

  @override
  String get communityForumsOnlyWarningTitle => 'Dölja turer och förare?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Du ser inte turer som andra delar, och du kan inte följa, skriva till eller köra grupptur med någon. Förare på samma vägar är ofta först med att varna för en avstängd väg.';

  @override
  String get communityOffWarningTitle => 'Stänga av communityn?';

  @override
  String get communityOffWarningBody =>
      'Du förlorar även forumen, där ägare av exakt din hoj svarar på frågor och delar lösningar. Det du redan har publicerat ligger kvar.';

  @override
  String get placesOffWarningTitle => 'Stänga av Platser?';

  @override
  String get placesOffWarningBody =>
      'Du ser inte platser som förare lagt till eller som kommer från OpenStreetMap (mackar, mekaniker, poliskontroller, fartkameror), och inte heller dina sparade rutter.';

  @override
  String get rideTrackingOffWarningTitle => 'Stänga av turspårning?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ slutar använda din plats. Turinspelning, analys och turupptäckt stängs av, och servicepåminnelser kan bara utgå från mätarställningarna du skriver in. Dina tidigare turer finns kvar.';

  @override
  String get rideTrackingOffDuringRide =>
      'Avsluta turen innan du stänger av turspårning.';

  @override
  String get modulesUpdatedSnack =>
      'Klart. Nu visar flikarna bara det du använder.';

  @override
  String get simpleRidesWeekTitle => 'Senaste 7 dagarna';

  @override
  String get simpleRidesListTitle => 'Dina turer';

  @override
  String get simpleRidesFuel => 'Bränslekostnad (uppskattad)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Körda kilometer per dag, senaste 7 dagarna: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Bränsle ca $amount';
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
  String get simpleRidesEmptyTitle => 'Inga turer ännu';

  @override
  String get simpleRidesEmptyBody =>
      'Starta en tur så visas den här med sträcka, tid och bränslekostnad.';

  @override
  String get simpleRidesStartRide => 'STARTA TUR';

  @override
  String get simpleRidesNoBikeTitle => 'Lägg till din hoj först';

  @override
  String get simpleRidesNoBikeBody =>
      'Turer sparas på din hoj, så lägg till den för att börja.';

  @override
  String get simpleRidesAddBike => 'Lägg till hoj';

  @override
  String get simpleRidesDistance => 'Sträcka';

  @override
  String get simpleRidesTime => 'Tid';

  @override
  String get simpleRidesTopSpeed => 'Toppfart';

  @override
  String get simpleRidesAvgSpeed => 'Snittfart';

  @override
  String get simpleRidesNotFound => 'Turen finns inte på den här telefonen.';

  @override
  String get simpleBikeChecksTitle => 'Underhåll';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Klart';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kontroller är OK',
      one: '1 kontroll är OK',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Inga kontroller inställda ännu. Berätta när var och en gjordes senast så påminner vi dig.';

  @override
  String get simpleBikeSetupAction => 'Ställ in underhåll';

  @override
  String get simpleBikeFuelTitle => 'Tankningshistorik';

  @override
  String get simpleBikeFuelEmpty => 'Inga tankningar ännu.';

  @override
  String get simpleBikeAddFuel => 'Lägg till tankning';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Hitta i närheten';

  @override
  String get simpleBikeNearbyAction => 'Hitta mackar och mekaniker nära mig';

  @override
  String get simpleBikeNearbyFuel => 'Mackar';

  @override
  String get simpleBikeNearbyGarage => 'Mekaniker';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Inga hittades inom $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit bort';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Lägg till din hoj först';

  @override
  String get simpleBikeNoBikeBody =>
      'Hojens servicekontroller, bränsle och papper visas här.';

  @override
  String get simpleBikeAddBike => 'Lägg till hoj';

  @override
  String get simpleModeTitle => 'Enkelt läge';

  @override
  String get simpleModeSubtitle =>
      'Bara det viktigaste: stora knappar, tydliga siffror. Stäng av när du vill för att få tillbaka allt.';

  @override
  String get simpleModeOnTitle => 'Byta till Enkelt läge?';

  @override
  String get simpleModeOnBody =>
      'Du ser bara det viktigaste. Forum, chatt, turflöde, Platser, rutter och detaljerad statistik döljs men raderas inte. Stäng av läget när du vill i Inställningar för att få tillbaka dem.';

  @override
  String get simpleModeOnAction => 'Byt till Enkelt läge';

  @override
  String get simpleModeNavHome => 'Hem';

  @override
  String get simpleModeNavBike => 'Hoj';

  @override
  String get simpleModeOffSnack => 'Hela appen är tillbaka.';

  @override
  String get simpleModeCommunityPeople =>
      'I Enkelt läge finns Personer kvar: hitta förare och följ dem. Forum, chatt och turflöde är dolda.';

  @override
  String get simpleModeCommunityHidden => 'Communityn är dold i Enkelt läge.';

  @override
  String get simpleHomeOpenRide => 'Tur pågår: öppna den';

  @override
  String get simpleHomeNoBike =>
      'Lägg till din hoj för att se turer, bränsle och service på ett ställe.';

  @override
  String get simpleHomeNoFuel =>
      'Inga tankningar ännu. Lägg till nästa för att se vad du lägger på bränsle och din bränsleekonomi.';

  @override
  String get simpleHomeThisMonth => 'Den här månaden';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit körda';
  }

  @override
  String get simpleHomeFuelSpent => 'lagt på bränsle';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Bränsleekonomi $kmpl $unit · bra';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Bränsleekonomi $kmpl $unit · okej';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Bränsleekonomi $kmpl $unit · lägre än vanligt';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Ditt vanliga: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Bränsleekonomi: för lite data ännu. Fyll tanken helt två gånger för att se den.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Bränsleekonomi $kmpl $unit · en full tank till för att bedöma den';
  }

  @override
  String get simpleHomeHelp => 'Nödläge';

  @override
  String get simpleHomeHelpTitle => 'Nödläge';

  @override
  String get simpleHomeHelpBody =>
      'Ring en familjekontakt eller sms:a var du är. Inget skickas förrän du trycker på skicka i din meddelandeapp.';

  @override
  String get simpleHomeSendLocation => 'Skicka min position';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Jag behöver hjälp. Jag är här: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Kunde inte hämta din position. Kontrollera att plats är på och försök igen.';

  @override
  String get simpleHomeSmsFailed => 'Kunde inte öppna din meddelandeapp.';

  @override
  String get simpleHomeNoContacts =>
      'Du har inte lagt till någon familjekontakt ännu.';

  @override
  String get simpleHomeAddContact => 'Lägg till en familjekontakt';

  @override
  String get simpleHomeContactsFailed =>
      'Kunde inte läsa in dina familjekontakter. Kontrollera ditt internet och försök igen.';

  @override
  String get manualOdometerHint =>
      'Turer spåras inte, så uppdatera det här då och då för att servicepåminnelserna ska stämma.';

  @override
  String get phonePlacementLabel => 'Telefon';

  @override
  String get phonePlacementMount => 'I hållare';

  @override
  String get phonePlacementPocket => 'I fickan';

  @override
  String get phonePlacementBag => 'I väskan';

  @override
  String get phonePlacementHint =>
      'Hjälper appen att skilja en omkullkörning från ett gupp.';

  @override
  String impactQuestionTitle(String time) {
    return 'Möjlig omkullkörning kl. $time';
  }

  @override
  String get impactQuestionBody =>
      'Telefonen kände en hård stöt och slutade sedan röra sig. Körde du omkull?';

  @override
  String get impactAnswerYes => 'Ja, jag körde omkull';

  @override
  String get impactAnswerPhoneFell => 'Nej, telefonen ramlade';

  @override
  String get impactAnswerBump => 'Nej, bara ett gupp';

  @override
  String get impactAnswerJump => 'Nej, ett hopp eller en landning';

  @override
  String get rideTerrainOffRoad => 'Terräng';

  @override
  String get rideTerrainTooltip =>
      'Terrängläge: landningar efter hopp flaggas inte som omkullkörningar';

  @override
  String get impactAnswerHardStop => 'Nej, jag bromsade hårt';

  @override
  String get impactAnswerUnsure => 'Osäker';

  @override
  String get impactFollowUpTitle =>
      'Skönt att du är OK. Två snabba frågor hjälper appen att lära sig:';

  @override
  String get impactSeverityLabel => 'Hur illa var det?';

  @override
  String get impactSeverityNone => 'Ingen skada';

  @override
  String get impactSeverityMinor => 'Lindrig skada';

  @override
  String get impactSeverityMedical => 'Behövde vård';

  @override
  String get impactSurfaceLabel => 'Underlag';

  @override
  String get surfacePaved => 'Asfalt';

  @override
  String get surfaceBroken => 'Trasig väg';

  @override
  String get surfaceDirt => 'Jord';

  @override
  String get surfaceGravel => 'Grus';

  @override
  String get surfaceWet => 'Vått';

  @override
  String get surfaceRailCrossing => 'Järnvägsövergång';

  @override
  String get surfaceSpeedBump => 'Farthinder';

  @override
  String get impactSaveAnswer => 'Spara';

  @override
  String get impactThanks => 'Tack – det hjälper.';

  @override
  String get reportCrashAction => 'Rapportera krasch eller omkullkörning';

  @override
  String get reportCrashTitle => 'När hände det?';

  @override
  String get reportCrashBody =>
      'Dra till ögonblicket då du körde omkull. Det hjälper appen att lära sig av dem den missade.';

  @override
  String get reportCrashSaved => 'Rapporterat. Tack.';

  @override
  String get crashResearchTitle =>
      'Hjälp till att förbättra kraschdetekteringen';

  @override
  String get crashResearchDesc =>
      'Delar dina svar om omkullkörningar och sensorvärdena runt dem, utan ditt namn eller exakta plats (bara ett område på ~1 km). Avstängt som standard.';

  @override
  String get editRide => 'Redigera tur';

  @override
  String get seeMore => 'Visa mer';

  @override
  String get deleteRide => 'Radera tur';

  @override
  String get deleteSharedPostBody =>
      'Det här raderar bara det delade inlägget. Turens data finns kvar i din historik.\n\nOm du vill radera allt om turen går du till Turer → Historik → den turen → Radera.';

  @override
  String get deleteRideConfirmTitle => 'Radera turen?';

  @override
  String get deleteRideConfirmBody =>
      'Det här raderar turen, dess rutt och statistik permanent från din historik. Om turen har delats tas även inlägget bort. Det går inte att ångra.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Kunde inte spara ändringarna: $e';
  }

  @override
  String get rideActionsTooltip => 'Åtgärder för turen';

  @override
  String get copCheckpointHere => 'Poliskontroll här';

  @override
  String get parkingPinHere => 'Parkeringsnål';

  @override
  String get batterySaver => 'Batterisparläge';

  @override
  String get minimizeRide => 'Minimera';

  @override
  String get checkpointExpiresInDay => 'Går ut om 24 h';

  @override
  String get checkpointPermanent => 'Permanent';

  @override
  String get checkpointSaved => 'Poliskontrollen sparad';

  @override
  String get checkpointSaveFailed => 'Kunde inte spara poliskontrollen';

  @override
  String get noGpsFixYet => 'Ingen GPS-position ännu';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Spelar in tur · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Tur pausad · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Hitta till hojen';

  @override
  String placeReportedAt(String time) {
    return 'Rapporterad $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'går ut om $hours h';
  }

  @override
  String get placeReportExpired => 'utgången';

  @override
  String get placesCacheTitle => 'Platser offline';

  @override
  String get placesCacheSubtitle =>
      'Mackar, verkstäder och andra platser från dina turer som sparats på telefonen, så att de visas utan mobildata.';

  @override
  String get placesCacheClear => 'Rensa';

  @override
  String get placesCacheCleared => 'Sparade platser rensade';

  @override
  String get placesCacheClearFailed => 'Kunde inte rensa sparade platser';

  @override
  String get forumShare => 'Dela';

  @override
  String get forumShareToGroupsTitle => 'Dela i grupper';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Alla inlägg visas i Alla förare. Du kan även välja upp till $max grupper.';
  }

  @override
  String get allRidersGroup => 'Alla förare';

  @override
  String get allRidersGroupSubtitle => 'Alla inlägg från alla grupper';

  @override
  String get noticeBoard => 'ThrottleIQ:s anslagstavla';

  @override
  String get noticeBoardSubtitle => 'Officiella nyheter från ThrottleIQ-teamet';

  @override
  String get pinnedNotice => 'Fäst anslag';

  @override
  String get waitingToUpload => 'Väntar på uppladdning';

  @override
  String get forumShareYourGroups => 'Dina grupper';

  @override
  String forumShareCount(int count, int max) {
    return '$count av $max grupper';
  }

  @override
  String get advancedSettingsTitle => 'Avancerat';

  @override
  String get advancedSettingsSubtitle =>
      'Appens delar, offlinedata, forskning och Indriyo-spegeln';

  @override
  String get indriyoSection => 'Indriyo-spegel';

  @override
  String get indriyoDescription =>
      'Parkoppla bakåtkameran Indriyo för att ha en backspegel på skärmen när du kör. Den ger inga varningar.';

  @override
  String get indriyoEnableTitle => 'Använd Indriyo';

  @override
  String get indriyoEnableSubtitle =>
      'Lägger till en spegelknapp på turskärmen';

  @override
  String get indriyoPairingSteps =>
      '1. Slå på Indriyo-kameran.\n2. Anslut till dess wifi i telefonens wifi-inställningar.\n3. Tryck på Testa anslutning.';

  @override
  String get indriyoStreamUrlLabel => 'Adress till kamerans videoström';

  @override
  String get indriyoTestConnection => 'Testa anslutning';

  @override
  String get indriyoTesting => 'Testar…';

  @override
  String get indriyoConnected => 'Kameran hittades. Indriyo är parkopplad.';

  @override
  String get indriyoNotConnected =>
      'Kunde inte nå kameran. Kontrollera att du är ansluten till dess wifi och att adressen stämmer.';

  @override
  String get indriyoInvalidUrl =>
      'Ange en adress som börjar med http:// eller https://';

  @override
  String get indriyoSimulationTitle => 'Demoläge';

  @override
  String get indriyoSimulationSubtitle =>
      'Visar påhittad trafik och påhittade varningar i stället för kameran. Bara för att prova spegeln.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Bränslekostnad per mile';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Du kan lägga till upp till $max nödkontakter. Ta bort en för att lägga till en ny.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, grupptur live, $count kör. Öppna';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Gå med i turen med $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'När du går med delas din liveposition med $name och alla andra på turen så länge gruppkartan är öppen. Gå bara med förare du känner. Din egen tur börjar också spelas in.';
  }

  @override
  String get groupRideShareLocationTitle => 'Dela din liveposition?';

  @override
  String get groupRideShareLocationBody =>
      'Alla på turen, även den som ordnar den, ser var du är så länge kartan är öppen. Om du inte delar kan du ändå se gruppen.';

  @override
  String get groupRideNotSharingLocation =>
      'Du delar inte din position, så gruppen kan inte se dig. Du kan fortfarande se dem.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Följa $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Följ bara förare du känner. Om de följer dig tillbaka kan de se turerna och profiluppgifterna du delar med ömsesidiga följare.';

  @override
  String get followLinkUnavailable =>
      'Kunde inte läsa in förarens profil, så ingen följdes. Kontrollera anslutningen eller hitta föraren via Sök.';

  @override
  String get maintRecordsTitle => 'Historik, kostnader & papper';

  @override
  String get themeSection => 'Tema';

  @override
  String get themeDescription => 'Färger, typsnitt och hörn för hela appen.';

  @override
  String get themeDarkClassicLabel => 'Mörk klassisk';

  @override
  String get themeNeoWhiteLabel => 'Neo ljus';

  @override
  String get themeNeoDarkLabel => 'Neo mörk';

  @override
  String get themeRetroWhiteLabel => 'Retro ljus';

  @override
  String get themeWhiteEditorialLabel => 'Ljust magasin';

  @override
  String get batchExportTitle => 'Exportera flera turer';

  @override
  String get batchExportSubtitle =>
      'Många turer som en GPX + en JSON, för kalkylark eller AI';

  @override
  String get batchExportAllBikes => 'Alla hojar';

  @override
  String get batchExportAnyDate => 'Alla datum';

  @override
  String get batchExportMinKm => 'Min km';

  @override
  String get batchExportMaxKm => 'Max km';

  @override
  String get batchExportAction => 'Exportera';

  @override
  String get batchExportNoRides => 'Inga avslutade turer matchar filtren';

  @override
  String get forumsFeedEmpty =>
      'Inga inlägg ännu. Tryck på Skriv inlägg för att starta!';

  @override
  String get boardBrands => 'Märken';

  @override
  String get forumPostButton => 'Skriv inlägg';

  @override
  String get forumPostTypeOthers => 'Övrigt';

  @override
  String get forumTopicSearchHint => 'Sök ämnen, t.ex. Yamaha eller olja';

  @override
  String get forumSuggested => 'Förslag';

  @override
  String get forumEveryPostInFeed =>
      'Alla inlägg visas i forumflödet, med eller utan ämne.';

  @override
  String forumTopicsLabel(int max) {
    return 'Ämnen (högst $max)';
  }

  @override
  String get goalsTitle => 'Vad vill du ha ut av ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Välj det du behöver. Du kan slå på resten senare.';

  @override
  String get goalTracking => 'Spåra mina turer';

  @override
  String get goalTrackingDesc =>
      'Automatisk turspårning, turstatistik och tips för att köra bättre';

  @override
  String get goalMaintenance => 'Underhåll & driftkostnader';

  @override
  String get goalMaintenanceDesc =>
      'Servicepåminnelser, bränsle och daglig kostnad';

  @override
  String get goalFamily => 'Dela turer live med familjen';

  @override
  String get goalFamilyDesc =>
      'Välj ett lösenord under Inställningar > Avancerat så får du en länk som visar var du är';

  @override
  String get goalConnect => 'Få kontakt med förare';

  @override
  String get goalConnectDesc => 'Turflöde, chatt och gruppturer';

  @override
  String get goalHelp => 'Få hjälp med hojproblem';

  @override
  String get goalHelpDesc => 'Fråga och svara i forumen';

  @override
  String get goalLocal => 'Betygsätt verkstäder & mackar';

  @override
  String get goalLocalDesc => 'Se och betygsätt platser nära dig';

  @override
  String get goalAlwaysIncluded => 'Ingår alltid';

  @override
  String get goalsFootnote =>
      'Inget raderas. Ändra när du vill i Inställningar → Avancerat.';

  @override
  String get goalsContinue => 'Fortsätt';

  @override
  String get goalsContinueMaintenanceOnly => 'Fortsätt med bara underhåll';

  @override
  String get offerTitle1 => 'Vill du ha mer av ThrottleIQ?';

  @override
  String get offerTitle2 => 'Kör du fortfarande med lätt packning?';

  @override
  String get offerBody => 'De här delarna är av. Bocka för det du vill slå på.';

  @override
  String get offerTurnOn => 'Slå på';

  @override
  String get offerNotNow => 'Inte nu';

  @override
  String get offerRemindWeek => 'Påminn mig om en vecka';

  @override
  String get offerDontAskAgain => 'Fråga inte igen';

  @override
  String odometerCheckQuestion(String reading) {
    return 'Stämmer $reading fortfarande?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Inklusive $delta från autoupptäckta resor sedan senaste kontrollen';
  }

  @override
  String get odometerCheckPromptHint =>
      'Bekräfta hojens mätarställning så att nedräkningarna för underhåll stämmer.';

  @override
  String get odometerCheckYesRight => 'Ja, det stämmer';

  @override
  String get odometerCheckFixIt => 'Rätta';

  @override
  String get odometerCheckNotNow => 'Inte nu';

  @override
  String get odometerConfirmedToast => 'Mätarställning bekräftad';

  @override
  String get spendOther => 'Annat (anteckningar och att göra)';

  @override
  String get serviceRecordOther => 'Annat';

  @override
  String get bikeNotesTitle => 'Anteckningar';

  @override
  String get bikeNotesAll => 'Alla anteckningar';

  @override
  String get bikeNotesCardEmpty =>
      'Skriv en anteckning eller något att göra för hojen.';

  @override
  String get bikeNotesEmpty => 'Inget här ännu.';

  @override
  String get bikeNotesNote => 'Anteckning';

  @override
  String get bikeNotesTodo => 'Att göra';

  @override
  String get bikeNotesTextHint => 'Vad vill du komma ihåg?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Kostnad i $currency (valfritt)';
  }

  @override
  String get bikeNotesPin => 'Fäst på underhållssidan';

  @override
  String get bikeNotesAdd => 'Lägg till';

  @override
  String get bikeNotesSave => 'Spara';

  @override
  String get bikeNotesDelete => 'Radera';

  @override
  String get odometerMi => 'Mätarställning (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Aktuell ($value)';
  }

  @override
  String get snoozeThreeDays => '3 dagar';

  @override
  String get snoozeOneWeek => '1 vecka';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Efter $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, påminnelsen kommer tillbaka efter $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Från instruktionsboken för $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Uppskattning: förkortar intervall vid damm/kökörning, inte från instruktionsboken';

  @override
  String get ridesOnThisBike => 'Turer med hojen';

  @override
  String get setupHistoryLabel => 'Vad mer vet du?';

  @override
  String get setupHistoryHelper =>
      'Lämna fälten tomma om det just är gjort. Det du inte vet listas så att du kan kontrollera det.';

  @override
  String get setupHistoryDone => 'Gjort tidigare';

  @override
  String get setupHistoryNotFitted => 'Finns inte på min hoj';

  @override
  String get leanGaugesAction => 'Lutnings- & g-mätare';

  @override
  String get voiceCoachSubtitle => 'Talade varningar under körningen';

  @override
  String get voiceCoachOverspeed => 'För hög fart, vid gränsen ovan';

  @override
  String get voiceCoachLean => 'Lutningsvinkel';

  @override
  String get voiceCoachFatigue => 'Trötthet: dags för paus';

  @override
  String get voiceCoachAction => 'Röstcoach';

  @override
  String get lapTimerAction => 'Varvtidtagning (linje här)';

  @override
  String get leanEstimateLabel => 'LUTNING (UPPSK.)';

  @override
  String get gForceLabel => 'G-KRAFT';

  @override
  String get gForcePeakLabel => 'HÖGSTA G';

  @override
  String get lapWaiting =>
      'Varvtidtagning: kör förbi den här punkten igen för att avsluta ett varv';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Varv $count · senaste $last · bästa $best';
  }

  @override
  String get coachOverspeed => 'För hög fart. Sakta ned.';

  @override
  String get coachTakeABreak => 'Du har kört ett bra tag. Ta en paus.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg graders lutning.';
  }

  @override
  String get leanLeftShort => 'vänster';

  @override
  String get leanRightShort => 'höger';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Lutning $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Kurvtagning och g-kraft';

  @override
  String get analysisMaxLean => 'Största lutning (uppskattad)';

  @override
  String get analysisLeanLeftRight => 'Lutning vänster / höger';

  @override
  String get analysisPeakLateral => 'Högsta g i kurva';

  @override
  String get analysisPeakBrake => 'Hårdaste bromsning';

  @override
  String get analysisPeakAccel => 'Hårdaste acceleration';

  @override
  String get analysisSpeedMixTitle => 'Fartfördelning (tid · sträcka)';

  @override
  String get speedBandStopped => 'Stilla (under 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Stilla (under 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Stad ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Rask ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Snabb ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Kurvor (uppskattning)';

  @override
  String get analysisCornersTotal => 'Kurvor';

  @override
  String get analysisCornersLeftRight => 'Vänster / höger';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Kurvor per $unit';
  }

  @override
  String get analysisLeaningShare => 'Andel av körtiden i lutning';

  @override
  String get analysisLongestTurn => 'Längsta kurvan';

  @override
  String get analysisTrailBrake => 'Hårdbromsning under lutning';

  @override
  String get analysisSkillsTitle => 'Körteknik (uppskattning)';

  @override
  String get skillBraking => 'Bromsning';

  @override
  String get skillThrottle => 'Gas';

  @override
  String get skillCornering => 'Balans';

  @override
  String get skillPace => 'Jämnhet';

  @override
  String get skillSpeed => 'Fartdisciplin';

  @override
  String analysisPer100Title(String unit) {
    return 'Händelser per 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Stigning';

  @override
  String get analysisMaxGrade => 'Brantaste stigning';

  @override
  String get analysisClimbRate => 'Stigningstakt';

  @override
  String get analysisJamCostTitle => 'Köernas kostnad (uppskattning)';

  @override
  String get analysisJamFuel => 'Bränsle förbrukat stillastående';

  @override
  String get analysisJamMoney => 'Kostnad';

  @override
  String get chartLeanBalance => 'Balans vänster/höger i lutning';

  @override
  String get chartSpeedByHour => 'Fart i rörelse per starttimme';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Snabbast när du startar kl. $fast, långsammast kl. $slow';
  }

  @override
  String get chartHarshPer100Km => 'Hårda händelser per 100 km';

  @override
  String get sensorCheckAction => 'Kontrollera sensorer';

  @override
  String sensorCheckScore(int score) {
    return 'Sensorstatus $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Ingen GPS-position. Kontrollera platsbehörigheten och gå utomhus.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS-noggrannhet $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Rörelsesensorn fungerar';

  @override
  String get sensorCheckImuMissing => 'Inga värden från rörelsesensorn';

  @override
  String get sensorCheckBatteryOk =>
      'Batteriinställningarna tillåter inspelning i bakgrunden';

  @override
  String get sensorCheckBatteryLimited =>
      'Batterioptimering kan stoppa inspelning i bakgrunden';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF-rapport';

  @override
  String get rideReportTitle => 'Turrapport från ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'Exakt plats är avstängd. Slå på den i Inställningar för att spela in en tur.';

  @override
  String get autoTrackingChannelName => 'Turinspelning';

  @override
  String get autoTrackingChannelDesc =>
      'Visas när ThrottleIQ spelar in en tur eller letar efter en.';

  @override
  String get autoTrackingWatchingNotification => 'Letar efter turer';

  @override
  String get indriyoNoSignal => 'INGEN KAMERASIGNAL';

  @override
  String get indriyoMirrorOnly => 'BARA SPEGEL - INGA VARNINGAR';

  @override
  String statsShareGetApp(String link) {
    return 'Hämta ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Ta bort $name från turen?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Föraren slutar se var gruppen är och kan inte gå med i turen igen med koden.';

  @override
  String get groupRideEndForAllTitle => 'Avsluta gruppturen för alla?';

  @override
  String get groupRideEndForAllBody =>
      'Du startade turen, så om du lämnar avslutas den för hela gruppen och turkoden slutar fungera. Din egen inspelning fortsätter.';

  @override
  String notifFollowedYou(String name) {
    return '$name har börjat följa dig';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name bjöd in dig att köra tillsammans';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name gick med i din tur';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count kör';
  }

  @override
  String get deleteReplyQuestion => 'Radera svaret?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count svar',
      one: '1 svar',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Platsen tillagd';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Ring $number (nödnummer)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Jag behöver hjälp. Min senast kända position, $minutes min gammal: $link';
  }

  @override
  String get privacyPolicy => 'Integritetspolicy';

  @override
  String get privacyPolicySubtitle =>
      'Vad vi sparar, vem som ser det och hur du raderar det';

  @override
  String get byContinuingYouAgree =>
      'Genom att fortsätta godkänner du reglerna för communityn och integritetspolicyn.';

  @override
  String get forgotPassword => 'Glömt lösenordet?';

  @override
  String passwordResetSent(String email) {
    return 'Om $email har ett konto är en länk för att återställa lösenordet på väg. Kolla inkorgen och skräpposten.';
  }

  @override
  String get deleteAccountExplain =>
      'Det går inte att ångra. Du kan behöva logga in igen.\n\nRaderas nu: din inloggning, allt på den här telefonen samt dina turer och GPS-spår i molnet, delade turer, hojar, underhålls- och bränsleloggar, sparade rutter, nödkontakter, medicinskt kort, följningar, aviseringar och livelänkar. Din profil döljs.\n\nRaderas inte nu: foruminlägg och svar, kommentarer, omdömen, platser, meddelanden, gruppturer, uppladdade foton, kraschuppgifter, utmärkelser samt dina profil- och användarnamnsuppgifter. Dessa uppgifter, och allt som inte gick att ta bort just nu, raderas manuellt inom 30 dagar efter att du har mejlat hello@blankframe.tech från adressen du registrerade dig med.';

  @override
  String bugReportSendTo(String email) {
    return 'Skicka rapporten till $email.';
  }

  @override
  String get timeAgoJustNow => 'just nu';

  @override
  String timeAgoSeconds(String count) {
    return 'för $count s sedan';
  }

  @override
  String timeAgoMinutes(String count) {
    return 'för $count min sedan';
  }

  @override
  String timeAgoHours(String count) {
    return 'för $count h sedan';
  }

  @override
  String timeAgoDays(String count) {
    return 'för $count d sedan';
  }

  @override
  String get thisIsEbike => 'Det här är en elhoj';

  @override
  String get checkHintFuel => 't.ex. 95 oktan, Shell V-Power, tank på 14 L';

  @override
  String get checkHintOilChange => 't.ex. Motul 7100 10W-40 helsyntet (1,2 L)';

  @override
  String get checkHintOilFilter => 't.ex. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      't.ex. Fram: 110/70 R17 (DOT 2423), Bak: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      't.ex. DID 520 X-Ring (114 länkar), Motul kedjepasta';

  @override
  String get checkHintChainTension => 't.ex. 25–30 mm slack på sidostödet';

  @override
  String get checkHintBrakeFluid => 't.ex. Motul DOT 5.1 / DOT 4 bromsvätska';

  @override
  String get checkHintFrontPads => 't.ex. Brembo sintrade 07BB38SA';

  @override
  String get checkHintRearPads => 't.ex. Nissin original, belägg / backar bak';

  @override
  String get checkHintSparkPlug =>
      't.ex. NGK CPR8EA-9, elektrodavstånd 0,8–0,9 mm';

  @override
  String get checkHintBattery => 't.ex. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant =>
      't.ex. Motul Motocool Expert 50:50 färdigblandad';

  @override
  String get checkHintAirFilter => 't.ex. BMC / K&N tvättbart luftfilter';

  @override
  String get checkHintOther =>
      't.ex. märke, specifikationer, artikelnummer, tillverkningsdatum, anteckningar...';

  @override
  String get placeAddedOnRideMap =>
      'Fartkameran är tillagd. Den visas på turkartan.';

  @override
  String rideShareText(String link) {
    return 'Se den här turen på ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Skanna för att se turen';
}
