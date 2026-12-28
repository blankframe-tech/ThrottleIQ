// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get suggestedForYou => 'Aanbevolen voor jou';

  @override
  String get showMore => 'Meer tonen';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get riderFallbackName => 'Rijder';

  @override
  String get appearanceSection => 'Weergave';

  @override
  String get languageSection => 'Taal';

  @override
  String get languageSystemLabel => 'Systeemtaal';

  @override
  String get languageSystemDescription => 'Volg je telefoon';

  @override
  String get emergencyContactsSection => 'Noodcontacten';

  @override
  String get emergencyContactsDescription =>
      'Staan op je SafeQR-kaart en achter de knop Noodgeval in de eenvoudige modus. ThrottleIQ detecteert nog geen crashes en waarschuwt nog niemand.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ waarschuwt deze contacten nog niet automatisch.';

  @override
  String get emergencyContactsAckTitle => 'Contacten krijgen nog geen melding';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ heeft dit contact opgeslagen, maar kan dit contact na een crash nog geen sms of e-mail sturen. Vertel tot die tijd altijd iemand je route voordat je gaat rijden.';

  @override
  String get emergencyContactsAckAction => 'Ik begrijp het';

  @override
  String get emergencyContactsEmpty =>
      'Nog geen contacten. Voeg iemand toe die je vertrouwt.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Kan contacten niet laden: $error';
  }

  @override
  String get addAction => 'Toevoegen';

  @override
  String get cancelAction => 'Annuleren';

  @override
  String get addEmergencyContactTitle => 'Noodcontact toevoegen';

  @override
  String get contactNameField => 'Naam';

  @override
  String get contactPhoneField => 'Telefoon';

  @override
  String get contactEmailFieldOptional => 'E-mail (optioneel)';

  @override
  String get signOutAction => 'Uitloggen';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Ritten';

  @override
  String get navRecordLabel => 'Opnemen';

  @override
  String get navPlacesLabel => 'Plekken';

  @override
  String get navProfileLabel => 'Profiel';

  @override
  String get bikePickerSheetTitle => 'Vandaag op';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ritten',
      one: '1 rit',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Wissel';

  @override
  String get ridesStatLabel => 'Ritten';

  @override
  String get kilometresStatLabel => 'Kilometers';

  @override
  String get dayStreakStatLabel => 'Dagen op rij';

  @override
  String get rideNotFoundMessage => 'Rit niet gevonden';

  @override
  String get niceRideGreeting => 'Lekker gereden!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Lekker gereden, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'duur';

  @override
  String get avgSpeedStatLabel => 'gem.';

  @override
  String get maxSpeedStatLabel => 'max';

  @override
  String get movingStatLabel => 'rijdend';

  @override
  String get jamStatLabel => 'in file';

  @override
  String get scoreSmoothLabel => 'Soepel';

  @override
  String get scoreSteadyLabel => 'Stabiel';

  @override
  String get scoreAggressiveLabel => 'Agressief';

  @override
  String get speedBandIdleLabel => 'Stil';

  @override
  String get speedBandNormalLabel => 'Normaal';

  @override
  String get speedBandBriskLabel => 'Vlot';

  @override
  String get speedBandHardLabel => 'Hard';

  @override
  String get speedOutlierTitle => 'Sneller dan normaal hier';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Je reed $riderKmh km/h op een deel van deze rit. Rijders zitten hier meestal rond de $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Je reed $riderMph mph op een deel van deze rit. Rijders zitten hier meestal rond de $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Rijscore';

  @override
  String get outOf100Label => 'van de 100';

  @override
  String get hardBrakesStatLabel => 'hard geremd';

  @override
  String get rapidAccelStatLabel => 'hard opgetr.';

  @override
  String get highJerkStatLabel => 'schokken';

  @override
  String get routeSectionLabel => 'Route';

  @override
  String get saveAndDoneAction => 'Opslaan & klaar';

  @override
  String get shareAction => 'Delen';

  @override
  String get rideReplayPlay => 'Rit afspelen';

  @override
  String get rideReplayPause => 'Afspelen pauzeren';

  @override
  String get exportJsonAction => 'JSON exporteren';

  @override
  String get exportGpxAction => 'GPX exporteren';

  @override
  String get exportCsvAction => 'CSV exporteren';

  @override
  String get exportFailedMessage => 'Exporteren mislukt';

  @override
  String get telemetrySectionLabel => 'Telemetrie';

  @override
  String get ridingPaceLabel => 'Gem. rijsnelheid';

  @override
  String get movingStoppedLabel => 'Rijdend / stil';

  @override
  String get routeGpsDetailsLabel => 'GPS-details route';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trackpunten',
      one: '1 trackpunt',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Start';

  @override
  String get finishPointLabel => 'Finish';

  @override
  String get exploreFullRouteAction => 'Volledige route op kaart';

  @override
  String get saveAsRouteAction => 'Opslaan als route';

  @override
  String get mapExpandHintLabel => 'Tik om te vergroten';

  @override
  String get elevationGainLabel => 'Stijging';

  @override
  String get elevationLossLabel => 'Daling';

  @override
  String get elevationProfileLabel => 'Hoogteprofiel';

  @override
  String get speedProfileLabel => 'Snelheidsprofiel';

  @override
  String get rideExportShareSubject => 'ThrottleIQ-ritexport';

  @override
  String get autoTrackingTileTitle => 'Ritten automatisch herkennen';

  @override
  String get autoTrackingTileSubtitle =>
      'Logt een rit zonder dat je op start tikt. Kost ongeveer 3–5% accu per dag als je niet rijdt.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Zet locatievoorzieningen aan zodat ThrottleIQ ritten kan herkennen.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Locatietoegang is nodig om ritten te herkennen. Tik op INSTELLINGEN, open Locatie, kies \"Altijd\" (Android: \"Altijd toestaan\"), kom dan terug en zet dit weer aan.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ heeft locatietoegang op de achtergrond nodig om ritten te herkennen. Tik op INSTELLINGEN, open Locatie, kies \"Altijd\" (Android: \"Altijd toestaan\"), kom dan terug en zet dit weer aan.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Tracking op de achtergrond kon niet starten op dit toestel.';

  @override
  String get bikeConfirmationTitle => 'Welke motor was dit?';

  @override
  String get bikeConfirmationBody =>
      'We hebben deze rit automatisch herkend en op je actieve motor gelogd. Bevestig het even, zodat je onderhoudsherinneringen blijven kloppen.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Rit bijgewerkt.';

  @override
  String get notAMotorcycleRideAction => 'Geen motorrit';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Geen motorrit?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Dit verwijdert de rit en haalt de afstand weer van de motor af, zodat je onderhoudsherinneringen blijven kloppen. Een eventuele gedeelde post verdwijnt ook. Dit kun je niet ongedaan maken.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Gelogd op $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Andere motor';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Groep';

  @override
  String get rideModeInviteFriendsAction => 'Vrienden uitnodigen';

  @override
  String get rideModeJoinByCodeAction => 'Meedoen met code';

  @override
  String get joinRideByCodeTitle => 'Meedoen met rit';

  @override
  String get joinRideByCodeSubtitle =>
      'Vul de code van 6 tekens in die de maker van de rit met je deelde.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Meedoen';

  @override
  String get joinRideCodeInvalidFormat => 'Dat lijkt geen geldige code.';

  @override
  String get joinRideGenericError =>
      'Meedoen is niet gelukt. Controleer de code en probeer het opnieuw.';

  @override
  String get shareRideCodeButtonTooltip => 'Ritcode delen';

  @override
  String get shareRideCodeTitle => 'Deel de code van deze rit';

  @override
  String get shareRideCodeSubtitle =>
      'Iedereen met deze code kan meedoen zolang de rit loopt.';

  @override
  String get shareRideCodeCopyAction => 'Code kopiëren';

  @override
  String get shareRideCodeShareAction => 'Delen';

  @override
  String get shareRideCodeCopied => 'Code gekopieerd';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Rij mee met mijn ThrottleIQ-rit \"$rideName\". Met code $code zit je erbij!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Een scanbare kaart met medische info voor hulpverleners';

  @override
  String get safeQrIntro =>
      'Iedereen kan dit scannen met de camera van een telefoon, zonder app of account. Vul in wat een hulpverlener of de verkeerspolitie volgens jou moet weten.';

  @override
  String get safeQrEmptyStateHint =>
      'Vul hieronder je bloedgroep in om je kaart te maken';

  @override
  String get safeQrMedicalInfoSection => 'Medische info';

  @override
  String get safeQrBloodGroupField => 'Bloedgroep';

  @override
  String get safeQrBloodGroupHint => 'bijv. O+';

  @override
  String get safeQrAllergiesField => 'Allergieën';

  @override
  String get safeQrConditionsField => 'Medische aandoeningen';

  @override
  String get safeQrMedicationsField => 'Huidige medicijnen';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (je eerste noodcontact) staat er automatisch bij.';
  }

  @override
  String get safeQrNoContactNote =>
      'Voeg hierboven een noodcontact toe, dan komt het automatisch op deze kaart.';

  @override
  String get safeQrSaveAction => 'Opslaan';

  @override
  String get safeQrSavedMessage => 'SafeQR-info opgeslagen.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Privé opgeslagen in je account, dus je hebt het terug na een herinstallatie of op een nieuwe telefoon. Alleen jij kunt het zien, tot iemand de QR scant.';

  @override
  String get safeQrShareImageAction => 'QR-afbeelding opslaan/delen';

  @override
  String get myQrTitle => 'Mijn QR-code';

  @override
  String get myQrIntro =>
      'Rijders die deze code scannen, volgen jou. Het werkt met de scanner van ThrottleIQ of met elke telefooncamera.';

  @override
  String get myQrShareAction => 'Delen';

  @override
  String get myQrSaveAction => 'Opslaan';

  @override
  String myQrShareText(String link) {
    return 'Volg me op ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'QR-code opgeslagen bij je foto\'s.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ kan niets bij je foto\'s opslaan. Geef toegang tot foto\'s in Instellingen.';

  @override
  String get myQrImageFailed => 'Kan je QR-afbeelding niet maken.';

  @override
  String get scanQrAction => 'QR scannen';

  @override
  String get scanQrTitle => 'Scan de QR van een rijder';

  @override
  String get scanQrHint =>
      'Richt de camera op de ThrottleIQ-QR-code van een andere rijder om die te volgen.';

  @override
  String get scanQrTorch => 'Zaklamp';

  @override
  String get scanQrCameraDenied =>
      'Cameratoegang staat uit. Zet die aan in Instellingen om QR-codes te scannen.';

  @override
  String get scanQrCameraError => 'De camera kon niet starten.';

  @override
  String followLinkFollowed(String name) {
    return 'Je volgt nu $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Je volgt $name al.';
  }

  @override
  String get followLinkSelf => 'Dat is je eigen QR-code.';

  @override
  String get followLinkInvalid => 'Dat is geen rijderscode van ThrottleIQ.';

  @override
  String get followLinkSignInFirst => 'Log in om deze rijder te gaan volgen.';

  @override
  String get followLinkFailed =>
      'Kan deze rijder niet volgen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get safeQrShareImageFailed => 'Kan de QR-afbeelding niet maken.';

  @override
  String get weatherUnavailableTooltip => 'Geen weergegevens voor deze rit';

  @override
  String get weatherUnavailableLabel => 'Weer niet beschikbaar';

  @override
  String get overspeedSettingTitle => 'Grens snelheidswaarschuwing';

  @override
  String get overspeedSettingSubtitle =>
      'Trilling en melding op het scherm boven deze snelheid';

  @override
  String get alertFlashSettingTitle => 'Kaart laten oplichten bij waarschuwing';

  @override
  String get alertFlashSettingSubtitle =>
      'Kleurt het ritscherm bij hard remmen, te hard rijden en vermoeidheid';

  @override
  String get iosAutoTrackingAdvisory =>
      'Wil je dat ritten op iOS steeds herkend worden? Laat ThrottleIQ dan op de achtergrond staan en sluit de app niet geforceerd af via de app-wisselaar.';

  @override
  String get recentDetectionsTitle => 'Automatisch herkend';

  @override
  String get recentDetectionsSubtitle =>
      'Bekijk welke ritten onlangs automatisch zijn opgenomen of weggegooid';

  @override
  String get recentDetectionsEmpty => 'Nog geen ritten automatisch herkend.';

  @override
  String get rejectionTooShort => 'De afstand was te kort';

  @override
  String get rejectionTooSlow => 'Te langzaam om als rit te tellen';

  @override
  String get rejectionTooFewFixes => 'Te weinig GPS-punten';

  @override
  String get rejectionNoMovement => 'Geen voertuigbeweging gevonden';

  @override
  String get rideAlertHardBraking => 'Rustig aan met remmen';

  @override
  String get rideAlertRapidAccel => 'Rustig met het gas';

  @override
  String get rideAlertOverspeed => 'Let op je snelheid';

  @override
  String get rideAlertFatigue => 'Tijd voor een pauze';

  @override
  String get liveShareAgainAction => 'Link opnieuw delen';

  @override
  String get liveShareStopAction => 'Stop nu met delen';

  @override
  String get liveShareStopDescription =>
      'De link werkt dan niet meer. Je rit wordt gewoon verder opgenomen.';

  @override
  String get email => 'E-mail';

  @override
  String get emailRequired => 'E-mail is verplicht';

  @override
  String get invalidEmail => 'Ongeldig e-mailadres';

  @override
  String get password => 'Wachtwoord';

  @override
  String get showPassword => 'Wachtwoord tonen';

  @override
  String get passwordTooShort => 'Wachtwoord te kort';

  @override
  String get signIn => 'Inloggen';

  @override
  String get orDivider => 'of';

  @override
  String get continueWithGoogle => 'Doorgaan met Google';

  @override
  String get noAccountPrompt => 'Nog geen account? ';

  @override
  String get signUp => 'Registreren';

  @override
  String get welcomeBack => 'Welkom terug';

  @override
  String get signInSubtitle => 'Log in en ga verder met je ritten';

  @override
  String get startRide => 'Een rit starten';

  @override
  String get autoTracking => 'Autotracking';

  @override
  String get maintenance => 'Onderhoud';

  @override
  String get thatUsernameTakenTry =>
      'Die gebruikersnaam is al bezet, probeer een andere.';

  @override
  String errorWithDetail(Object e) {
    return 'Fout: $e';
  }

  @override
  String get whatShouldWeCall => 'Hoe mogen we je noemen?';

  @override
  String get addFirstBike => 'Voeg je eerste motor toe';

  @override
  String get nameHandleSoCommunity =>
      'Je naam en @gebruikersnaam, zodat de community je kan vinden.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ houdt ritten en onderhoud per motor bij.';

  @override
  String get continueAction => 'Doorgaan →';

  @override
  String get addBikeTakeTour => 'Motor toevoegen & rondleiding';

  @override
  String get backArrow => '← Terug';

  @override
  String get skipNow => 'Nu overslaan';

  @override
  String get fullName => 'Volledige naam *';

  @override
  String get eGRahimHossain => 'bijv. Rahim Hossain';

  @override
  String get nameRequired => 'Naam is verplicht';

  @override
  String get username => 'Gebruikersnaam *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Letters, cijfers, underscore · 3–20 tekens';

  @override
  String get n320CharactersLetters =>
      '3-20 tekens: letters, cijfers, underscore';

  @override
  String get brand => 'Merk *';

  @override
  String get model => 'Model *';

  @override
  String get year => 'Bouwjaar';

  @override
  String get engineCc => 'Cilinderinhoud (cc)';

  @override
  String get exitDemo => 'Demo sluiten';

  @override
  String get yourInfo => 'Jouw gegevens';

  @override
  String get yourBike => 'Jouw motor';

  @override
  String get featureTour => 'Rondleiding';

  @override
  String get createAccount => 'Account maken';

  @override
  String get back => 'Terug';

  @override
  String get joinThrottleiq => 'Word lid van ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Elke rit opgenomen, elke kilometer onthouden';

  @override
  String get n6Characters => '6 of meer tekens';

  @override
  String get min6Characters => 'Minimaal 6 tekens';

  @override
  String get confirmPassword => 'Wachtwoord bevestigen';

  @override
  String get passwordsDoNotMatch => 'Wachtwoorden zijn niet gelijk';

  @override
  String get signUpWithGoogle => 'Registreren met Google';

  @override
  String get alreadyHaveAccount => 'Heb je al een account? ';

  @override
  String get rideSmarterTrackDeeper => 'Rij slimmer. Weet meer.';

  @override
  String get skipTour => 'Overslaan';

  @override
  String get addBike => 'Motor toevoegen';

  @override
  String get active => 'ACTIEF';

  @override
  String get distance => 'AFSTAND';

  @override
  String get directions => 'Route';

  @override
  String get backTour => 'Terug naar rondleiding';

  @override
  String get next => 'Volgende →';

  @override
  String get closeGuide => 'Gids sluiten';

  @override
  String get throttleiqLiveRide => 'Live rit op ThrottleIQ';

  @override
  String get liveSharingStopped => 'Live delen gestopt';

  @override
  String get discardThisRide => 'Deze rit weggooien?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance in $duration wordt verwijderd. Deze rit komt niet in je geschiedenis en is niet terug te halen.';
  }

  @override
  String get keepRecording => 'Doorgaan met opnemen';

  @override
  String get discard => 'Weggooien';

  @override
  String get liveSharing => 'Live delen aan';

  @override
  String get turnShareLiveLocation => 'Aanzetten & live locatie delen';

  @override
  String get distanceLabel => 'Afstand';

  @override
  String get avgSpeed => 'Gem. snelheid';

  @override
  String get confidence => 'Betrouwbaarheid';

  @override
  String get resume => 'Hervatten';

  @override
  String get pause => 'Pauze';

  @override
  String get endRide => 'Rit beëindigen';

  @override
  String get discardRide => 'Rit weggooien';

  @override
  String get rideKeptFromLast => 'Rit van vorige keer bewaard';

  @override
  String get resumeCarryDiscardIt =>
      'Hervat om door te gaan, of gooi hem weg en begin opnieuw.';

  @override
  String get crashDetected => 'CRASH GEDETECTEERD';

  @override
  String get okEmergencyContactsWill =>
      'Ben je oké? Als je niet reageert voordat de tijd om is, wordt de rit opgeslagen als mogelijke crash. ThrottleIQ neemt voor jou met niemand contact op.';

  @override
  String get seconds => 'seconden';

  @override
  String get imOk => 'IK BEN OKÉ';

  @override
  String get brakeCaps => 'REM';

  @override
  String get accelCaps => 'GAS';

  @override
  String get turnOnLocation => 'Locatie aanzetten';

  @override
  String get openAppSettings => 'App-instellingen openen';

  @override
  String get reportProblem => 'Probleem melden';

  @override
  String get noBikeYet => 'Nog geen motor';

  @override
  String get addBikeRideThrottleiq =>
      'Voeg de motor toe waarop je rijdt, dan kan ThrottleIQ hem gaan bijhouden.';

  @override
  String get addABike => 'Motor toevoegen';

  @override
  String get backgroundLocation => 'Locatie op de achtergrond';

  @override
  String get backgroundLocationRationale =>
      'Als \"Ritten automatisch herkennen\" aanstaat, verzamelt ThrottleIQ je locatie om je ritten te herkennen en op te nemen, ook als de app gesloten is of niet wordt gebruikt. De app let eerst op beweging en zet GPS pas aan als je in of op een voertuig rijdt. Het volgende scherm vraagt om locatietoegang \"Altijd toestaan\". Je kunt dit altijd uitzetten in Instellingen.';

  @override
  String get notNow => 'Niet nu';

  @override
  String get continueLabel => 'Doorgaan';

  @override
  String get turnOnCaps => 'AANZETTEN';

  @override
  String get settingsCaps => 'INSTELLINGEN';

  @override
  String get close => 'Sluiten';

  @override
  String get fetchingRoute => 'Route ophalen…';

  @override
  String get routeNotAvailable => 'Route niet beschikbaar';

  @override
  String get zoomIn => 'Inzoomen';

  @override
  String get zoomOut => 'Uitzoomen';

  @override
  String get recenterRoute => 'Route centreren';

  @override
  String get fullscreenMap => 'Kaart op volledig scherm';

  @override
  String get rideRecorded => 'Rit opgenomen';

  @override
  String get unknownDate => 'Datum onbekend';

  @override
  String get savedCaps => 'OPGESLAGEN';

  @override
  String get discardedCaps => 'WEGGEGOOID';

  @override
  String get briefTripNotClassified => 'Kort ritje, niet als rit geteld';

  @override
  String get activeHours => 'Actieve uren';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Let alleen op ritten tussen $startMinutes en $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Let de hele dag op ritten.';

  @override
  String get fromLabel => 'Van';

  @override
  String get untilLabel => 'Tot';

  @override
  String get startTimeMustBe => 'De starttijd moet voor de eindtijd liggen.';

  @override
  String get endRideQuestion => 'Rit beëindigen?';

  @override
  String get rideWillBeSaved => 'Je rit wordt opgeslagen.';

  @override
  String get shareRideAfterSaving => 'Rit delen na opslaan';

  @override
  String get keepRiding => 'Doorrijden';

  @override
  String endRideCutIdle(String time) {
    return 'Eindigen om $time, toen de motor stilstond';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Laat de laatste $minutes min weg, toen je van de motor af was.';
  }

  @override
  String get endRidePressHold => 'Rit beëindigen. Houd ingedrukt.';

  @override
  String get keepHolding => 'Blijf vasthouden…';

  @override
  String get holdEndRide => 'Houd vast om te stoppen';

  @override
  String get startRidePressHold => 'Rit starten. Houd ingedrukt.';

  @override
  String get goCaps => 'START';

  @override
  String get holdCaps => 'HOUD VAST';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ neemt je rit op de achtergrond op';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ heeft een rit herkend en neemt hem op';

  @override
  String get rideRecordingActive => 'Rit wordt opgenomen';

  @override
  String get rideDetected => 'Rit herkend';

  @override
  String get recordingLocationOff =>
      'Locatie staat uit. Zet locatievoorzieningen aan om een rit te starten.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ heeft locatietoegang nodig om je rit op te nemen. Geef die in Instellingen.';

  @override
  String get addBikeBeforeRecording =>
      'Voeg eerst een motor toe voordat je een rit opneemt.';

  @override
  String get recordingStartFailed =>
      'Kan de rit niet starten. Probeer het opnieuw.';

  @override
  String get aRider => 'Een rijder';

  @override
  String get followUnnamedRider => 'deze rijder';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Live posities niet beschikbaar: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Locatietoegang staat uit. De groep ziet jou niet, jij ziet de groep nog wel.';

  @override
  String locationUnavailable(Object e) {
    return 'Locatie niet beschikbaar: $e';
  }

  @override
  String get leaveGroupRide => 'Groepsrit verlaten?';

  @override
  String get othersStopSeeingPosition =>
      'De anderen zien je positie niet meer. Je eigen ritopname loopt door. Die beëindig je op het ritscherm.';

  @override
  String get stay => 'Blijven';

  @override
  String get leave => 'Verlaten';

  @override
  String couldntLeave(Object e) {
    return 'Verlaten mislukt: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Microfoontoegang staat uit. Je hoort de groep nog wel.';

  @override
  String couldntStartRecording(Object e) {
    return 'Kan opname niet starten: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Kan spraakbericht niet versturen: $e';
  }

  @override
  String get groupRide => 'Groepsrit';

  @override
  String get thisGroupRideNo => 'Deze groepsrit bestaat niet meer.';

  @override
  String get recordingReleaseSend => 'Opname loopt, laat los om te versturen';

  @override
  String playing(Object note) {
    return '$note afspelen…';
  }

  @override
  String get holdTalk => 'Vasthouden & praten';

  @override
  String get unmuteVoiceNotes => 'Spraakberichten aan';

  @override
  String get muteVoiceNotes => 'Spraakberichten dempen';

  @override
  String get nobodyThisRideYet => 'Er rijdt nog niemand mee.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Rijdt mee: $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Uitgenodigd: $pendingCount nog niet gereageerd';
  }

  @override
  String get hasntJoinedYet => 'Doet nog niet mee';

  @override
  String get groupRideNoPosition => 'nog geen positie';

  @override
  String get groupRidePositionAgeUnknown => 'tijd van positie onbekend';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago gezien';
  }

  @override
  String get groupRideShowEveryone => 'Toon iedereen op de kaart';

  @override
  String you(Object userName) {
    return '$userName (jij)';
  }

  @override
  String get waitingFirstPosition => 'Wachten op de eerste positie…';

  @override
  String get deleteSharedRide => 'Gedeelde rit verwijderen?';

  @override
  String get thisRemovesItFrom =>
      'De rit verdwijnt voor iedereen uit de feed. Je eigen ritgeschiedenis op je telefoon verandert niet.';

  @override
  String get sharedRideDeleteFailed =>
      'Kan de gedeelde rit niet verwijderen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get sharedPostNotRemoved =>
      'Rit verwijderd, maar de gedeelde post niet. Verwijder die bij Mijn gedeelde ritten zodra je online bent.';

  @override
  String get delete => 'Verwijderen';

  @override
  String get mySharedRides => 'Mijn gedeelde ritten';

  @override
  String get haventSharedAnyRides => 'Je hebt nog geen ritten gedeeld';

  @override
  String get pinToProfile => 'Vastzetten op profiel';

  @override
  String get unpinFromProfile => 'Losmaken van profiel';

  @override
  String get pinnedRidesHeading => 'Vastgezet';

  @override
  String get longestRideStat => 'langste rit';

  @override
  String get dayStreakStat => 'dagen op rij';

  @override
  String pinLimitReached(int count) {
    return 'Je kunt maximaal $count ritten vastzetten';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Kan vastgezette ritten niet bijwerken: $error';
  }

  @override
  String get sharedRidesHeading => 'Gedeelde ritten';

  @override
  String get noSharedRidesYet => 'Nog geen gedeelde ritten';

  @override
  String get notifications => 'Meldingen';

  @override
  String get noNotificationsYet => 'Nog geen meldingen';

  @override
  String couldntJoinRide(Object e) {
    return 'Kan niet meedoen met de rit: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · tik om mee te doen';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · tik om te bekijken';
  }

  @override
  String get anyoneThrottleiq => 'Iedereen op ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Ook mensen die je later gaan volgen. Om je te volgen is je toestemming niet nodig.';

  @override
  String get routeEndsHiddenNote =>
      'De kaart verbergt het gebied rond het begin en einde van je rit, maar dat gebied is een benadering en geen exacte grens.';

  @override
  String get ridersFollowEachOther => 'Rijders die jij volgt en die jou volgen';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Je kunt maximaal $maxRidePhotos foto\'s toevoegen. Verwijder er een om een andere toe te voegen.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Maximaal $maxRidePhotos foto\'s per rit. Alleen de eerste $remaining zijn bewaard.';
  }

  @override
  String get rideShared => 'Rit gedeeld';

  @override
  String get savedWellPostIt =>
      'Opgeslagen. We plaatsen hem zodra je weer online bent';

  @override
  String failedShareRide(Object e) {
    return 'Rit delen mislukt: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Voeg tot $maxRidePhotos foto\'s van je rit of motor toe';
  }

  @override
  String get shareRide => 'Rit delen';

  @override
  String get saySomethingAboutThis => 'Vertel iets over deze rit';

  @override
  String get sharePreviewLabel => 'Zo komt het eruit te zien';

  @override
  String get photosOptional => 'Foto\'s (optioneel)';

  @override
  String get whoCanSeeThis => 'Wie kan dit zien';

  @override
  String get saveAsRoute => 'Opslaan als route';

  @override
  String get routeSavedMyRoutes => 'Route opgeslagen bij Mijn routes!';

  @override
  String failedPostComment(Object e) {
    return 'Reactie plaatsen mislukt: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Stemmen mislukt: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Kan route niet opslaan: $e';
  }

  @override
  String get rideDetails => 'Ritdetails';

  @override
  String get rideNotFoundRemoved => 'Rit niet gevonden of verwijderd';

  @override
  String get reportRide => 'Rit melden';

  @override
  String get noGpsTrackAvailable => 'Geen GPS-track voor deze rit';

  @override
  String get speedPerformanceDetails => 'Details snelheid & prestaties';

  @override
  String get maxSpeed => 'Topsnelheid';

  @override
  String get duration => 'Duur';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount trackpunten',
      one: '1 trackpunt',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Start: ';

  @override
  String get finishColon => 'Finish: ';

  @override
  String get ridePhotos => 'Foto\'s van de rit';

  @override
  String get upvote => 'Stem omhoog';

  @override
  String get downvote => 'Stem omlaag';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments reacties',
      one: '1 reactie',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Nog geen reacties. Wees de eerste!';

  @override
  String get addComment => 'Schrijf een reactie...';

  @override
  String get send => 'Versturen';

  @override
  String get searchRidersForums => 'Zoek rijders en forums';

  @override
  String get messages => 'Berichten';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Forums';

  @override
  String get peopleTabLabel => 'Mensen';

  @override
  String get ridingNowSectionTitle => 'NU ONDERWEG';

  @override
  String get searchRidersHint => 'Zoek rijders op naam of @gebruikersnaam';

  @override
  String get notFollowingAnyoneYet =>
      'Je volgt nog niemand. Zoek hierboven naar rijders.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Niets gevonden voor \"$query\".\nProbeer een naam, een @gebruikersnaam, een e-mailadres of een forumnaam.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Kan rijders niet zoeken: $error';
  }

  @override
  String get noRidersMatchThat => 'Geen rijders gevonden.';

  @override
  String couldntSearchForums(Object error) {
    return 'Kan forums niet zoeken: $error';
  }

  @override
  String get noForumsMatchThat => 'Geen forums gevonden.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount volgers',
      one: '1 volger',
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
  String get nothingFromRidersYet => 'Nog niets van jouw rijders';

  @override
  String get noRidesYet => 'Nog geen ritten';

  @override
  String get searchRidersAboveFollow =>
      'Zoek hierboven rijders en volg ze om dit te vullen.';

  @override
  String get shareRideFromIts =>
      'Deel een rit vanaf het overzicht van die rit om te beginnen.';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get youreAllCaughtUp => 'Je bent helemaal bij';

  @override
  String get details => 'Details';

  @override
  String get noCommentsYet => 'Nog geen reacties';

  @override
  String get following => 'Volgend';

  @override
  String get follow => 'Volgen';

  @override
  String get rideWithFriends => 'Rij met vrienden';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends gekozen';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Kies $minGroupRideFriends–$maxGroupRideFriends rijders. Je rit wordt meteen opgenomen; zij doen mee via hun meldingen.';
  }

  @override
  String get usernameEmail => 'Naam, @gebruikersnaam of e-mail';

  @override
  String get startGroupRide => 'Groepsrit starten';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Groepsrit starten met $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Zoek op naam, @gebruikersnaam of e-mail';

  @override
  String get noRidersFound => 'Geen rijders gevonden';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Groepsrit van $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Kan de groepsrit niet starten: $e';
  }

  @override
  String get signCreateForum => 'Log in om een forum te maken.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Kan het forum niet maken: $e';
  }

  @override
  String get createForum => 'Forum maken';

  @override
  String get eGSundayBreakfast => 'bijv. Zondagse ontbijtritten';

  @override
  String get descriptionOptional => 'Omschrijving (optioneel)';

  @override
  String get whatsThisForumAbout => 'Waar gaat dit forum over?';

  @override
  String get youllBeAbleModerate =>
      'Je kunt hier posts modereren en andere rijders moderator maken.';

  @override
  String get create => 'Maken';

  @override
  String failedPostReply(Object e) {
    return 'Reactie plaatsen mislukt: $e';
  }

  @override
  String get post => 'Plaatsen';

  @override
  String get postNotFound => 'Post niet gevonden';

  @override
  String get noRepliesYetBe => 'Nog geen reacties. Help jij als eerste?';

  @override
  String get writeReply => 'Schrijf een reactie...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Ontvolgen';

  @override
  String get manageMaintainers => 'Moderators beheren';

  @override
  String get newPost => 'Nieuwe post';

  @override
  String get noPostsYet => 'Nog geen posts';

  @override
  String get beFirstAskQuestion => 'Stel als eerste een vraag of deel iets.';

  @override
  String get title => 'Titel';

  @override
  String get titleRequired => 'Titel is verplicht';

  @override
  String get whatsGoing => 'Wat speelt er?';

  @override
  String get saySomethingBeforePosting => 'Schrijf iets voordat je plaatst';

  @override
  String get couldntRecordVoteCheck =>
      'Je stem is niet opgeslagen. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get deletePostQuestion => 'Post verwijderen?';

  @override
  String get thisRemovesPostIts =>
      'Dit verwijdert de post en de reacties uit het forum. Dit kun je niet ongedaan maken.';

  @override
  String couldNotDelete(Object e) {
    return 'Verwijderen mislukt: $e';
  }

  @override
  String get deletePost => 'Post verwijderen';

  @override
  String get reportPost => 'Post melden';

  @override
  String fromUser(Object displayName) {
    return 'van $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Kan moderators niet bijwerken: $e';
  }

  @override
  String get maintainers => 'Moderators';

  @override
  String get maintainersCanDeletePosts =>
      'Moderators kunnen posts en reacties in dit forum verwijderen.';

  @override
  String get noMaintainersYet => 'Nog geen moderators.';

  @override
  String get remove => 'Verwijderen';

  @override
  String get addByRiderUid => 'Toevoegen via UID van rijder';

  @override
  String couldNotOpenForum(Object e) {
    return 'Kan forum niet openen: $e';
  }

  @override
  String get yourBikes => 'Jouw motoren';

  @override
  String get addBikeGarageSee =>
      'Zet een motor in je garage om hier het forum ervan te zien.';

  @override
  String get riderForums => 'Rijdersforums';

  @override
  String get noRiderMadeForums =>
      'Nog geen forums van rijders. Maak de eerste.';

  @override
  String get findForum => 'Forum zoeken';

  @override
  String get searchBrandEG => 'Zoek een merk, bijv. Yamaha';

  @override
  String get searchForums => 'Forums zoeken';

  @override
  String get brands => 'Merken';

  @override
  String get topics => 'Onderwerpen';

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
      other: '$followerCount volgers',
      one: '1 volger',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Meldingsinstellingen';

  @override
  String get newMessage => 'Nieuw bericht';

  @override
  String get newMessageTitle => 'Nieuw bericht';

  @override
  String get noMessagesYet => 'Nog geen berichten';

  @override
  String get startConversation => 'Gesprek starten';

  @override
  String get loading => 'Laden...';

  @override
  String get sayHi => 'Zeg hoi!';

  @override
  String get searchRiderByUsername =>
      'Zoek rijder op naam, @gebruikersnaam of e-mail...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Geen rijders gevonden voor \"$text\"';
  }

  @override
  String get retry => 'Opnieuw';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider => 'Je kunt deze rijder geen bericht sturen';

  @override
  String get deletedRider => 'Verwijderde rijder';

  @override
  String get chatPeerDeleted =>
      'Deze rijder heeft zijn of haar account verwijderd';

  @override
  String get messageDeleted => 'Bericht verwijderd';

  @override
  String get messageHint => 'Bericht...';

  @override
  String get spamMisleading => 'Spam of misleidend';

  @override
  String get harassmentBullying => 'Intimidatie of pesten';

  @override
  String get hateSpeech => 'Haatzaaien';

  @override
  String get inappropriateContent => 'Ongepaste inhoud';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Melding verstuurd. We bekijken die binnenkort.';

  @override
  String failedSubmitReport(Object e) {
    return 'Melding versturen mislukt: $e';
  }

  @override
  String get report => 'Melden';

  @override
  String get whyReportingThis => 'Waarom meld je dit?';

  @override
  String get reportReviewPromise =>
      'Elke melding wordt binnen 24 uur door een mens gelezen. De rijder die je meldt, ziet jouw naam niet.';

  @override
  String get communityRules => 'Communityregels';

  @override
  String get additionalDetailsOptional => 'Extra toelichting (optioneel)';

  @override
  String get submitReport => 'Melding versturen';

  @override
  String get audiencePublic => 'Openbaar';

  @override
  String get audienceFollowers => 'Volgers';

  @override
  String get audienceMutual => 'Wederzijds';

  @override
  String get selfHarm => 'Zelfbeschadiging';

  @override
  String get otherReason => 'Anders';

  @override
  String followMyRideLive(String url) {
    return 'Volg mijn rit live: $url';
  }

  @override
  String get logServiceTitle => 'Onderhoud loggen';

  @override
  String get serviceType => 'Soort onderhoud';

  @override
  String get whatDidService => 'Wat heb je gedaan? *';

  @override
  String get eGRadiatorFlush => 'bijv. Radiateur gespoeld';

  @override
  String get nameService => 'Geef het onderhoud een naam';

  @override
  String get odometerKm => 'Kilometerstand (km) *';

  @override
  String get requiredField => 'Verplicht';

  @override
  String get invalidNumber => 'Ongeldig getal';

  @override
  String get odometerSyncFailed =>
      'Kan de kilometerstand niet bijwerken. Probeer het opnieuw.';

  @override
  String get visitSaveFailed =>
      'Kan de beurt niet opslaan. Probeer het opnieuw.';

  @override
  String get costOptional => 'Kosten (optioneel)';

  @override
  String get notesOptional => 'Notities (optioneel)';

  @override
  String configuredSpec(Object specNote) {
    return 'Ingestelde specs: $specNote';
  }

  @override
  String get eGOctane95 => 'bijv. Octaan 95, 12L getankt, pomp om de hoek...';

  @override
  String get eGUsedMotul => 'bijv. Motul 10W40 gebruikt...';

  @override
  String insertSpec(Object specNote) {
    return 'Specs invoegen: $specNote';
  }

  @override
  String get saveServiceLog => 'Onderhoud opslaan';

  @override
  String get yourMotorcycle => 'Jouw motor';

  @override
  String get setupMaintenance => 'Onderhoud instellen';

  @override
  String get editTrackedChecks => 'Gevolgde punten bewerken';

  @override
  String get skip => 'Overslaan';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Wat wil je bijhouden voor $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Kies de onderdelen die ThrottleIQ in de gaten moet houden. We berekenen de slijtage op basis van je kilometerstand en waarschuwen je voordat onderhoud nodig is.';

  @override
  String get recommended => 'Aanbevolen';

  @override
  String get selectAll => 'Alles kiezen';

  @override
  String get clear => 'Wissen';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount punten volgen';
  }

  @override
  String get savePreferences => 'Voorkeuren opslaan';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory van $categoryItemsCount actief';
  }

  @override
  String get noActiveBike => 'Geen actieve motor';

  @override
  String get addMotorcycleGarageTrack =>
      'Zet een motor in je garage om onderhoud bij te houden.';

  @override
  String get syncOdo => 'Km-stand';

  @override
  String get customize => 'Aanpassen';

  @override
  String get log => 'Loggen';

  @override
  String get resetServiceLog => 'Onderhoudslog resetten';

  @override
  String get trackedChecks => 'Gevolgde punten';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount gevolgd';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Alles ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Aandacht ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'Oké ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Je volgt nog geen punten. Tik hierboven op \"Aanpassen\" om punten te kiezen.';

  @override
  String get noChecksMatchingThis => 'Geen punten bij dit filter.';

  @override
  String get serviceHistory => 'Onderhoudshistorie';

  @override
  String total(Object totalCost) {
    return 'Totaal: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Nog geen onderhoud gelogd.';

  @override
  String get whenServiceBikeLog =>
      'Onderhoud gedaan? Log het hier, dan beginnen de intervallen opnieuw.';

  @override
  String get switchBike => 'Andere motor';

  @override
  String get switchAction => 'Wissel';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Direct onderhoud aanbevolen';

  @override
  String get upcomingScheduledMaintenance => 'Gepland onderhoud komt eraan';

  @override
  String get allSystemsNominal => 'Alles in orde';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Alle $total gevolgde onderdelen zijn in orde';
  }

  @override
  String get dueSoonTitle => 'Bijna nodig';

  @override
  String get whatWouldLikeMaintain => 'Wat wil je onderhouden?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Niet iedereen wil alles bijhouden. Kies wat jij belangrijk vindt voor $displayName, of tik om intervallen aan te passen en specs toe te voegen (oliemerk, bandendatum/-maat):';
  }

  @override
  String get essentials4 => 'Basis (4)';

  @override
  String get all8Items => 'Alle 8 punten';

  @override
  String get savingPreferences => 'Voorkeuren opslaan...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Begin met volgen ($enabledCount punten)';
  }

  @override
  String get seeAll20Checks => 'Alle 20+ punten & uitgebreide instellingen';

  @override
  String get dueSoon => 'Bijna nodig';

  @override
  String intervalEvery(Object imperial) {
    return 'Elke $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Laatst gedaan: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Geen eerder onderhoud vastgelegd';

  @override
  String get edit => 'Bewerken';

  @override
  String get deleteLog => 'Log verwijderen';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Weet je zeker dat je dit onderhoud ($displayLabel) wilt verwijderen?';
  }

  @override
  String get trackDashboard => 'Volgen op dashboard';

  @override
  String get calculateWearMonitorInterval =>
      'Slijtage berekenen en interval bewaken';

  @override
  String get serviceInterval => 'Onderhoudsinterval';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervalafstand ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Vul een positief getal in';

  @override
  String get specificationsExtraInfo => 'Specificaties & extra info';

  @override
  String get optionalText => 'Optionele tekst';

  @override
  String get specsOilGradeTyre => 'Specs (oliesoort, bandenmaat & -datum...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Staat op je onderhoudskaart, zodat je het snel terugvindt.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Kilometerstand bijgewerkt naar $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Km-stand bijwerken';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Zet ThrottleIQ gelijk met $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Offline gereden of zonder telefoon? Maak een foto van je dashboard of teller, of vul hieronder de huidige stand in.';

  @override
  String get scanningInstrumentCluster => 'Teller wordt gescand...';

  @override
  String get takePhoto => 'Foto maken';

  @override
  String get fromPhotos => 'Uit foto\'s';

  @override
  String get currentAppOdometer => 'Km-stand nu in de app:';

  @override
  String get physicalInstrumentClusterReading =>
      'Stand op de teller van je motor *';

  @override
  String get enterValidPositiveNumber => 'Vul een geldig positief getal in';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit erbij (offline gereden kilometers verwerkt)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit eraf (beginstand wordt gecorrigeerd)';
  }

  @override
  String get confirmSyncOdometer => 'Bevestigen & bijwerken';

  @override
  String get resetSelectedItems => 'Gekozen punten resetten?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'Dit logt \"$label\" als vandaag gedaan bij de huidige kilometerstand en zet de datum voor de volgende keer opnieuw. Je historie blijft bewaard.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'Dit logt $selectedCount punten als vandaag gedaan bij de huidige kilometerstand en zet de datums voor de volgende keer opnieuw. Je historie blijft bewaard.';
  }

  @override
  String get reset => 'Resetten';

  @override
  String get n1ItemResetServiced => '1 punt gereset: vandaag gedaan.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count punten gereset: vandaag gedaan.';
  }

  @override
  String get resetServiceLogTitle => 'Onderhoudslog resetten';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Vink aan wat je net hebt gedaan aan $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Gekozen punten worden gelogd als vandaag gedaan bij de huidige kilometerstand, met een nieuwe datum voor de volgende keer. Er wordt niets verwijderd.';

  @override
  String get noTrackedChecksYet =>
      'Je volgt nog geen punten. Stel er eerst een paar in onder \"Aanpassen\".';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount van $remindersCount gekozen';
  }

  @override
  String get selectItemsReset => 'Kies punten om te resetten';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Laatst gedaan: $kmSinceService $unit geleden';
  }

  @override
  String get cropBikePhoto => 'Motorfoto bijsnijden';

  @override
  String get bikeAdded => 'Motor toegevoegd.';

  @override
  String get setServiceIntervals => 'Intervallen instellen';

  @override
  String get editBike => 'Motor bewerken';

  @override
  String get addPhoto => 'Foto toevoegen';

  @override
  String get crop => 'Bijsnijden';

  @override
  String get replace => 'Vervangen';

  @override
  String odometerReadingKm(String unit) {
    return 'Kilometerstand ($unit)';
  }

  @override
  String get bikeColor => 'Kleur van de motor';

  @override
  String get saveChanges => 'Wijzigingen opslaan';

  @override
  String get bikeNotFound => 'Motor niet gevonden';

  @override
  String archived(Object displayName) {
    return '$displayName (gearchiveerd)';
  }

  @override
  String get discussThisBike => 'Bespreek deze motor';

  @override
  String get unarchiveBike => 'Motor terugzetten';

  @override
  String get archiveDeleteBike => 'Motor archiveren of verwijderen';

  @override
  String get totalDistance => 'Totale afstand';

  @override
  String get totalRides => 'Totaal ritten';

  @override
  String get odometer => 'Km-stand';

  @override
  String get engine => 'Motorblok';

  @override
  String get rideHistory => 'Ritgeschiedenis';

  @override
  String get importGpxAction => 'GPX importeren';

  @override
  String gpxImportedMessage(String distance) {
    return 'Rit geïmporteerd: $distance. Die telt nu mee voor deze motor.';
  }

  @override
  String get gpxImportTooLarge =>
      'Dit bestand is te groot om te importeren (maximaal 10 MB of 100.000 punten).';

  @override
  String get gpxImportNotGpx => 'Dit is geen GPX-bestand.';

  @override
  String get gpxImportNoTrack =>
      'Dit GPX-bestand heeft geen track met tijden om te importeren.';

  @override
  String get gpxImportOverlapsRide =>
      'Je hebt al een rit op dit tijdstip, dus deze is niet geïmporteerd.';

  @override
  String get noRidesYetThis => 'Nog geen ritten met deze motor';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName verwijderen?';
  }

  @override
  String get archivingHidesThisBike =>
      'Archiveren verbergt deze motor in je garage en keuzelijsten. Na 90 dagen worden de motor en al zijn ritten en logs definitief verwijderd. Tot die tijd kun je hem terugzetten.';

  @override
  String get deleteBikeAllIts => 'Motor en alle ritten verwijderen';

  @override
  String get archiveBikeKeepRides => 'Motor archiveren (ritten houden)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Kan deze motor niet archiveren: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Kan deze motor niet verwijderen: $e';
  }

  @override
  String get bikeBackGarage => 'De motor staat weer in je garage';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Kan deze motor niet terugzetten: $e';
  }

  @override
  String get deleteBikeQuestion => 'Motor en alle ritten verwijderen?';

  @override
  String get usingDefaultServiceIntervals => 'Standaardintervallen in gebruik';

  @override
  String get serviceMaintenance => 'Beurten & onderhoud';

  @override
  String nextSummary(Object summary) {
    return 'Volgende: $summary';
  }

  @override
  String get intervals => 'Intervallen';

  @override
  String get viewAll => 'Alles bekijken';

  @override
  String get yourBikesTitle => 'Jouw motoren';

  @override
  String get viewProfile => 'Profiel bekijken';

  @override
  String get myPlaces => 'Mijn plekken';

  @override
  String get noBikesYet => 'Nog geen motoren';

  @override
  String get addFirstBikeGet => 'Voeg je eerste motor toe om te beginnen';

  @override
  String get setActive => 'Actief maken';

  @override
  String get totalLower => 'totaal';

  @override
  String get ridesLower => 'ritten';

  @override
  String get lastRide => 'laatste rit';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Gearchiveerde motoren ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount ritten · $totalDistanceM';
  }

  @override
  String get unarchive => 'Terugzetten';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Gestalde motoren ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Herinneringen gepauzeerd';

  @override
  String get hibernatedRemindersPausedLong =>
      'Gestald: onderhoudsherinneringen zijn gepauzeerd. Haal de motor uit de stalling om te zien wat er moet gebeuren; punten op datum lopen verder waar ze waren gebleven.';

  @override
  String get wakeBike => 'Uit stalling';

  @override
  String get hibernateBike => 'Stallen';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (gestald)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName stallen?';
  }

  @override
  String get hibernateBikeBody =>
      'Voor een motor die een tijdje stilstaat, bijvoorbeeld tijdens een opknapbeurt. Er wordt niets verwijderd: ritten, verhalen, logs en foto\'s blijven. De motor verdwijnt uit de garagelijst en keuzelijsten, en alle onderhoudsherinneringen pauzeren. Haal hem weer uit de stalling wanneer je wilt via \"Gestalde motoren\" onderaan de garage; punten op datum lopen verder waar ze waren gebleven.';

  @override
  String get bikeHibernatedSnack => 'Motor gestald. Herinneringen gepauzeerd.';

  @override
  String get myFollowers => 'Mijn volgers';

  @override
  String get onlyMe => 'Alleen ik';

  @override
  String get blockedUsers => 'Geblokkeerde gebruikers';

  @override
  String get noBlockedUsers => 'Geen geblokkeerde gebruikers';

  @override
  String get errorLoadingUser => 'Fout bij laden van gebruiker';

  @override
  String get unknownUser => 'Onbekende gebruiker';

  @override
  String get unblock => 'Deblokkeren';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Kan profiel niet opslaan: $e';
  }

  @override
  String get editProfile => 'Profiel bewerken';

  @override
  String get displayName => 'Weergavenaam';

  @override
  String get nickname => 'Bijnaam';

  @override
  String get shownCardsFeed => 'Te zien op kaarten & in de feed';

  @override
  String get usernameField => 'Gebruikersnaam';

  @override
  String get n320LettersNumbers => '3-20 letters, cijfers of underscores';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Wie kan mijn profiel zien';

  @override
  String get everyone => 'Iedereen';

  @override
  String get mutuals => 'Wederzijdse volgers';

  @override
  String get whoCanSeeBikes => 'Wie kan mijn motoren zien';

  @override
  String get garageProfileSeparateFrom =>
      'Je garage op je profiel. Staat los van wie het profiel zelf kan zien.';

  @override
  String get tellRidersAboutYourself => 'Vertel rijders iets over jezelf';

  @override
  String get goodBioGetsMore => 'Een goede bio levert je meer volgers op.';

  @override
  String get eGFzS =>
      'bijv. \"FZ-S-rijder uit Utrecht. Toert in het weekend. Koffie & bochten.\"';

  @override
  String get saveBio => 'Bio opslaan';

  @override
  String get privacySafety => 'Privacy & veiligheid';

  @override
  String get manageAccountsHaveBlocked =>
      'Beheer accounts die je hebt geblokkeerd';

  @override
  String get seeDemoFeatureTour => 'Demo & rondleiding bekijken';

  @override
  String get replayInteractiveFeatureGuides =>
      'Bekijk de interactieve uitleg en veiligheidstips opnieuw';

  @override
  String get sendBugReport => 'Bug melden';

  @override
  String get somethingBrokenLetTeam =>
      'Werkt er iets niet? Laat het het team weten';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountQuestion => 'Account verwijderen?';

  @override
  String get thisActionIrreversibleAll =>
      'Dit kun je niet ongedaan maken. Je login en alles op deze telefoon worden nu verwijderd. Je cloudgegevens (profiel, ritten en GPS-tracks, motoren, noodcontacten, posts en berichten) worden met de hand verwijderd binnen 30 dagen na je verzoek. Dat verzoek doe je door te mailen naar hello@blankframe.tech vanaf het adres waarmee je je hebt geregistreerd.';

  @override
  String get deletePermanently => 'Definitief verwijderen';

  @override
  String get deletingAccount => 'Account verwijderen...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Fout bij verwijderen van account: $e';
  }

  @override
  String get syncIssues => 'Syncproblemen';

  @override
  String get n1UpdateCouldntBe => '1 update kon niet worden verstuurd';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count updates konden niet worden verstuurd';
  }

  @override
  String get rideShare => 'Gedeelde rit';

  @override
  String get endingLiveShare => 'Stoppen van live delen';

  @override
  String get maintenanceLog => 'Onderhoudslog';

  @override
  String get cloudUpdate => 'Cloudupdate';

  @override
  String get everythingSynced => 'Alles is gesynchroniseerd';

  @override
  String get synced => 'Gesynchroniseerd';

  @override
  String get couldntSyncYetWell =>
      'Synchroniseren lukt nog niet. We blijven het op de achtergrond proberen.';

  @override
  String get discardThisUpdate => 'Deze update weggooien?';

  @override
  String get itWontBeSent =>
      'De update wordt niet verstuurd. Dit kun je niet ongedaan maken.';

  @override
  String get signViewProfile => 'Log in om je profiel te bekijken';

  @override
  String get userBlocked => 'Gebruiker geblokkeerd';

  @override
  String get reportUser => 'Gebruiker melden';

  @override
  String get blockUser => 'Gebruiker blokkeren';

  @override
  String couldntBlockRider(String error) {
    return 'Kan deze rijder niet blokkeren: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Link met wachtwoord (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Elke rit wordt gedeeld op /r/@username, en de plek waar je laatste rit eindigde blijft staan (handig als je telefoon valt). Alleen mensen met je wachtwoord kunnen de link openen. Staat standaard uit. De knop Delen tijdens een rit maakt nog steeds een link voor één rit.';

  @override
  String get publicLiveLinkPasswordTitle => 'Wachtwoord voor link';

  @override
  String get publicLiveLinkPasswordBody =>
      'Iedereen die je link opent, moet dit invullen. Gebruik minstens 12 tekens en deel het alleen met mensen die je vertrouwt. Met een nieuw wachtwoord werkt het oude niet meer. Je bent live te volgen vanaf je volgende rit.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Gebruik minstens 12 tekens.';

  @override
  String get publicLiveLinkChangePassword => 'Wachtwoord wijzigen';

  @override
  String get publicLiveLinkSave => 'Opslaan';

  @override
  String get audienceAnyFollower => 'Iedereen die jou volgt';

  @override
  String get tapEditFinishSetting =>
      'Tik op Bewerken om je profiel af te maken';

  @override
  String get riderNotFound => 'Rijder niet gevonden';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Rijdt met ons mee sinds $createdAt';
  }

  @override
  String get followersLabel => 'volgers';

  @override
  String get followingLabel => 'volgend';

  @override
  String get message => 'Bericht';

  @override
  String get totalDistanceLower => 'totale afstand';

  @override
  String get ridesLogged => 'ritten gelogd';

  @override
  String get badges => 'Badges';

  @override
  String get noBadgesEarnedYet => 'Nog geen badges verdiend';

  @override
  String get myGarageLower => 'Mijn garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Wie kan mijn motoren zien? Wijzig dit onder Bewerken';

  @override
  String get thisProfilePrivate => 'Dit profiel is privé';

  @override
  String get youreOffline => 'Je bent offline';

  @override
  String get couldntLoadProfile => 'Kan profiel niet laden';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punten resetten',
      one: '1 punt resetten',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ritten',
      one: '1 rit',
    );
    return 'Dit verwijdert definitief $_temp0, de routes ervan en het onderhoudslog van deze motor, op deze telefoon en in de cloud. Typ \"$expected\" om te bevestigen.';
  }

  @override
  String get svcTypeOilChange => 'Olie verversen';

  @override
  String get svcTypeAirFilter => 'Luchtfilter';

  @override
  String get svcTypeChain => 'Ketting smeren';

  @override
  String get svcTypeTire => 'Bandencheck';

  @override
  String get svcTypeRadiatorCoolant => 'Radiateur / koelvloeistof';

  @override
  String get svcTypeFrontDiscPads => 'Remblokken voor';

  @override
  String get svcTypeRearDrumPads => 'Remschoenen achter';

  @override
  String get svcTypeBrakeFluid => 'Remvloeistof';

  @override
  String get svcTypeSparkPlug => 'Bougie';

  @override
  String get svcTypeBattery => 'Accu';

  @override
  String get svcTypeValveClearance => 'Klepspeling';

  @override
  String get svcTypeClutchCable => 'Koppelingskabel';

  @override
  String get svcTypeSuspension => 'Vering';

  @override
  String get svcTypeOilFilter => 'Oliefilter';

  @override
  String get svcTypeChainTension => 'Kettingspanning';

  @override
  String get svcTypeBrakeRotors => 'Remschijven';

  @override
  String get svcTypeForkSeals => 'Vorkolie & keerringen';

  @override
  String get svcTypeWheelBearings => 'Wiellagers';

  @override
  String get svcTypeDriveBelt => 'Aandrijfriem';

  @override
  String get svcTypeThrottleCables => 'Gas & kabels';

  @override
  String get svcTypeFuel => 'Brandstof';

  @override
  String get svcTypeCustom => 'Eigen punt';

  @override
  String get svcDescOilChange => 'Motorolie aftappen en verse olie erin.';

  @override
  String get svcDescOilFilter =>
      'Oliefilter vervangen, zodat vuil zich niet ophoopt.';

  @override
  String get svcDescAirFilter =>
      'Luchtfilter schoonmaken of vervangen voor een goede luchtstroom.';

  @override
  String get svcDescChain =>
      'Vuil van de ketting halen en kettingspray aanbrengen.';

  @override
  String get svcDescChainTension =>
      'Kettingspanning controleren en achteras uitlijnen.';

  @override
  String get svcDescTire =>
      'Bandenspanning, profiel en droogtescheurtjes controleren.';

  @override
  String get svcDescRadiatorCoolant =>
      'Koelsysteem spoelen en nieuwe koelvloeistof erin.';

  @override
  String get svcDescFrontDiscPads =>
      'Dikte van de remblokken voor controleren.';

  @override
  String get svcDescRearDrumPads =>
      'Remblokken of remschoenen achter controleren.';

  @override
  String get svcDescBrakeFluid =>
      'Hydraulische DOT-remvloeistof verversen en ontluchten.';

  @override
  String get svcDescSparkPlug =>
      'Elektrodenafstand controleren of bougies vervangen.';

  @override
  String get svcDescBattery =>
      'Poolspanning, aansluitingen en laadtoestand testen.';

  @override
  String get svcDescValveClearance =>
      'Klepspeling van in- en uitlaat meten en afstellen.';

  @override
  String get svcDescClutchCable =>
      'Vrije slag van de hendel controleren en koppelingskabel smeren.';

  @override
  String get svcDescThrottleCables =>
      'Speling en terugslag van het gas controleren en kabels smeren.';

  @override
  String get svcDescSuspension =>
      'Demping van de achterschokbreker en bussen van de linkage controleren.';

  @override
  String get svcDescForkSeals =>
      'Vorkkeerringen op olielekkage controleren en vorkolie verversen.';

  @override
  String get svcDescBrakeRotors =>
      'Dikte van de remschijven meten en op kromtrekken controleren.';

  @override
  String get svcDescWheelBearings =>
      'Wiellagers voor en achter op speling en ruw lopen controleren.';

  @override
  String get svcDescDriveBelt =>
      'Doorbuiging, tanden en spanning van de riem controleren.';

  @override
  String get svcDescFuel =>
      'Tankbeurten, actieradius en soort brandstof bijhouden.';

  @override
  String get svcDescCustom => 'Onderhoudspunt dat je zelf hebt gemaakt.';

  @override
  String get maintCatEngine => 'Motorblok & vloeistoffen';

  @override
  String get maintCatDrivetrain => 'Aandrijving & bediening';

  @override
  String get maintCatBraking => 'Remsysteem';

  @override
  String get maintCatChassisElectrical => 'Rijwielgedeelte & elektra';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km te laat';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · over $km km';
  }

  @override
  String get noReviewsYet => 'Nog geen reviews';

  @override
  String get pickLocationMapFirst => 'Kies eerst de plek op de kaart.';

  @override
  String get takeAPhoto => 'Foto maken';

  @override
  String get chooseFromGallery => 'Kiezen uit galerij';

  @override
  String get couldNotOpenCamera => 'Kan de camera of galerij niet openen.';

  @override
  String get couldntLookThatSpot =>
      'Kan die plek niet opzoeken. Beschrijf hem gewoon zelf.';

  @override
  String get photoDidntUploadSaving =>
      'Foto uploaden is mislukt. De plek wordt zonder foto opgeslagen.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Kan plek niet toevoegen: $e';
  }

  @override
  String get addPhotoOptional => 'Foto toevoegen (optioneel)';

  @override
  String get shopfrontPictureMakesThis =>
      'Met een foto van de gevel is deze plek makkelijk te vinden';

  @override
  String get couldntLoadThatPhoto => 'Kan die foto niet laden';

  @override
  String get replacePhoto => 'Foto vervangen';

  @override
  String get removePhoto => 'Foto verwijderen';

  @override
  String get addPlace => 'Plek toevoegen';

  @override
  String get location => 'Locatie';

  @override
  String get category => 'Categorie';

  @override
  String get nameStar => 'Naam *';

  @override
  String get eGRahmanMotors => 'bijv. Rahman Motors';

  @override
  String get addressOptional => 'Adres (optioneel)';

  @override
  String get eGBesideOmuk => 'bijv. Naast Omuk School, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Schrijf het zoals je het een vriend zou uitleggen: herkenningspunten, geen officieel adres. \"Naast Omuk School\" of \"net na de rotonde Mirpur 10\" helpt hier veel meer.';

  @override
  String get lookingUp => 'Opzoeken…';

  @override
  String get usePinsArea => 'Gebied van de pin gebruiken';

  @override
  String get phoneOptional => 'Telefoon (optioneel)';

  @override
  String get hoursOptional => 'Openingstijden (optioneel)';

  @override
  String get eG9am9pm => 'bijv. 9:00 - 21:00, of 24/7';

  @override
  String get haventAddedAnyPlaces => 'Je hebt nog geen plekken toegevoegd';

  @override
  String verified(Object displayName) {
    return '$displayName · Geverifieerd';
  }

  @override
  String get youveAlreadyReviewedThis => 'Je hebt deze plek al beoordeeld.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Kan review niet versturen: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Foto\'s zijn niet geüpload ($e). Je review is bewaard. Tik op Review versturen om het opnieuw te proberen.';
  }

  @override
  String get place => 'Plek';

  @override
  String get placeNotFound => 'Plek niet gevonden';

  @override
  String get addReview => 'Schrijf je review';

  @override
  String get rateThisPlace => 'Beoordeel deze plek';

  @override
  String get shareExperience => 'Deel je ervaring...';

  @override
  String get submitReview => 'Review versturen';

  @override
  String get reviews => 'Reviews';

  @override
  String get noReviewsYetBe => 'Nog geen reviews. Wees de eerste!';

  @override
  String get officialPoint => 'Officieel punt';

  @override
  String get n00Reviews => '★ 0 (0 reviews)';

  @override
  String get couldntOpenMapsApp => 'Kan geen kaartenapp openen voor de route';

  @override
  String get couldntOpenDialler => 'Kan de telefoonapp niet openen';

  @override
  String get call => 'Bellen';

  @override
  String get youLabel => 'Jij';

  @override
  String get recordThisRideThrottleiq => 'Deze rit opnemen in ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Je kaartenapp wijst de weg. ThrottleIQ kan de rit tegelijk op de achtergrond loggen.';

  @override
  String get recordGo => 'Opnemen & gaan';

  @override
  String get justDirections => 'Alleen route';

  @override
  String get dontAskAgain => 'Niet meer vragen';

  @override
  String get noNewPlacesFound => 'Geen nieuwe plekken in de buurt gevonden';

  @override
  String couldNotImportNearby(Object e) {
    return 'Kan plekken in de buurt niet importeren: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Plekken in de buurt importeren uit OpenStreetMap';

  @override
  String get allFilter => 'Alles';

  @override
  String get browseRoutes => 'Routes bekijken →';

  @override
  String get openSettings => 'Instellingen openen';

  @override
  String get placesCommunityNote =>
      'Deze kaart wordt gemaakt door rijders zoals jij. Hoe meer rijders bij jou in de buurt plekken toevoegen, hoe beter hij wordt. Ken je een goede werkplaats? Voeg hem toe.';

  @override
  String get inviteFriendsNote =>
      'Samen rijden is leuker. Nodig de mensen uit met wie je rijdt.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Ik leg mijn ritten vast met ThrottleIQ. Download het en rijd mee: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Nog geen plekken in de buurt';

  @override
  String get addGarageFuelPump =>
      'Voeg een werkplaats, tankstation, onderdelenzaak of motorcafé toe en help andere rijders.';

  @override
  String get addPlaceLower => 'Plek toevoegen';

  @override
  String get placesHubTabPlaces => 'Plekken';

  @override
  String get placesHubTabRoutes => 'Routes';

  @override
  String get placesHubTabSaved => 'Opgeslagen';

  @override
  String get placesSearchHint => 'Zoek tankstations, werkplaatsen, motorcafés…';

  @override
  String get placesClearSearch => 'Zoekopdracht wissen';

  @override
  String get placesFiltersTooltip => 'Filters';

  @override
  String get placesMapView => 'Kaart';

  @override
  String get placesFullMap => 'Kaart op volledig scherm';

  @override
  String get placesExitFullMap => 'Volledig scherm sluiten';

  @override
  String get placesListView => 'Lijst';

  @override
  String get placesLocateMe => 'Centreer op mij';

  @override
  String get placesRadiusLabel => 'Zoekstraal';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Sorteren op';

  @override
  String get placesSortDistance => 'Dichtstbij';

  @override
  String get placesSortRating => 'Best beoordeeld';

  @override
  String get placesVerifiedOnly => 'Alleen geverifieerde plekken';

  @override
  String get placesVerifiedOnlyHint => 'Gecontroleerd door het ThrottleIQ-team';

  @override
  String get placesFeaturesLabel => 'Kenmerken';

  @override
  String get placesFiltersReset => 'Resetten';

  @override
  String get placesNoMatches => 'Geen plekken gevonden';

  @override
  String get placesNoMatchesHint =>
      'Probeer een grotere straal, een andere categorie of minder filters.';

  @override
  String get placesClearFilters => 'Filters wissen';

  @override
  String placesWidenRadius(String km) {
    return 'Zoek binnen $km km';
  }

  @override
  String get placesSearchWider => 'Ruimer zoeken';

  @override
  String placesSearchingWider(String km) {
    return 'Ruimer zoeken: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Niets binnen $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Limiet voor ruimer zoeken is voor nu bereikt. Je ziet alleen plekken in de buurt; probeer het later opnieuw.';

  @override
  String get placesWideSearchCoolDown =>
      'Wacht een paar seconden voordat je weer ruimer zoekt.';

  @override
  String get placesWideSearchPaused =>
      'Ruimer zoeken staat uit zolang ThrottleIQ over de dagelijkse serverlimiet zit.';

  @override
  String get placesWideSearchFailed =>
      'Ruimer zoeken is mislukt. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get placeTagOpen24h => '24/7 open';

  @override
  String get placeTagOctane95 => 'Octaan 95';

  @override
  String get placeTagDigitalPayment => 'Digitaal betalen';

  @override
  String get placeTagEfiDiagnostics => 'EFI-diagnose';

  @override
  String get placeTagPunctureRepair => 'Lekke band repareren';

  @override
  String get placeTagPaddockStand => 'Paddockstand';

  @override
  String get placeTagGenuineParts => 'Originele onderdelen';

  @override
  String get placeTagBikeParking => 'Motorparking';

  @override
  String get placeTagRestrooms => 'Toiletten';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Geverifieerd';

  @override
  String get placeRiderApproved => 'Rijderskeuze';

  @override
  String get placeRiderApprovedHint =>
      '4,5★ of hoger volgens minstens 5 ThrottleIQ-rijders';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rijders',
      one: '1 rijder',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Opslaan';

  @override
  String get placeSavedLabel => 'Opgeslagen';

  @override
  String get placeSavedSnack =>
      'Opgeslagen. Je vindt hem in de tab Opgeslagen, ook offline';

  @override
  String get placeUnsavedSnack => 'Verwijderd uit opgeslagen plekken';

  @override
  String get placeSaveFailed => 'Kan je opgeslagen plekken niet bijwerken';

  @override
  String radarWithin(String km) {
    return 'binnen $km km';
  }

  @override
  String get placesScanOsmTitle => 'Hier staat nog niets op de kaart';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ kan tankstations, werkplaatsen en onderdelenzaken in dit gebied ophalen uit OpenStreetMap, de gratis kaart van de community. Dat gebeurt alleen als je erop tikt, en een plek wordt nooit dubbel toegevoegd.';

  @override
  String get placesScanOsm => 'OpenStreetMap scannen';

  @override
  String get placesScanning => 'Scannen…';

  @override
  String get placesOsmDialogTitle => 'Importeren uit OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Voegt de tankstations, werkplaatsen en onderdelenzaken binnen $km km toe die OpenStreetMap wel kent en ThrottleIQ nog niet. Plekken die er al staan, komen er niet dubbel in.';
  }

  @override
  String get placesOsmImportAction => 'Importeren';

  @override
  String get placesMoreActions => 'Meer';

  @override
  String get placesAddedByMe => 'Door mij toegevoegd';

  @override
  String get placesLocationDeniedTitle => 'ThrottleIQ kan je locatie niet zien';

  @override
  String get placesAllowLocation => 'Locatie toestaan';

  @override
  String get placesGpsOffTitle => 'GPS staat uit';

  @override
  String get placesOfflineTitle => 'Je bent offline';

  @override
  String get placesOfflineBody =>
      'Voor plekken in de buurt heb je verbinding nodig. Je opgeslagen plekken werken ook offline.';

  @override
  String get placesOpenSaved => 'Opgeslagen plekken openen';

  @override
  String get savedPlacesEmptyTitle => 'Nog geen opgeslagen plekken';

  @override
  String get savedPlacesEmptyBody =>
      'Tik bij een plek op de bladwijzer om hem hier te bewaren. Opgeslagen plekken werken ook zonder bereik.';

  @override
  String get savedPlacesContributedBody =>
      'Bekijk en beheer de plekken die je voor andere rijders hebt toegevoegd.';

  @override
  String get addPlaceFeaturesLabel => 'Kenmerken (optioneel)';

  @override
  String get addPlaceFeaturesHint =>
      'Wat is handig om te weten voor de volgende rijder?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plekken',
      one: '1 plek',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Kan zichtbaarheid niet bijwerken: $e';
  }

  @override
  String get deleteRouteQuestion => 'Route verwijderen?';

  @override
  String get thisRemovesSavedRoute =>
      'Dit verwijdert de opgeslagen route. De rit waar die vandaan komt, blijft gewoon staan.';

  @override
  String get deleteRouteTitle => 'Route verwijderen';

  @override
  String get routeNotFound => 'Route niet gevonden';

  @override
  String get turns => 'Afslagen';

  @override
  String get ridden => 'Gereden';

  @override
  String get privateLabel => 'Privé';

  @override
  String get anyRiderCanFind => 'Elke rijder kan deze route vinden en rijden';

  @override
  String get onlyCanSeeThis => 'Alleen jij kunt deze route zien';

  @override
  String get startNavigation => 'Navigatie starten';

  @override
  String get turnByTurn => 'Afslag voor afslag';

  @override
  String get derivedFromRecordedTrack =>
      'Afgeleid van de opgenomen track. Afstanden zijn gemeten langs de route.';

  @override
  String get sharedByAnotherRider => 'Gedeeld door een andere rijder';

  @override
  String sharedBy(Object value) {
    return 'Gedeeld door $value';
  }

  @override
  String get canRideItBut =>
      'Je kunt hem rijden, maar alleen de eigenaar kan hem wijzigen of verwijderen.';

  @override
  String get locationPermissionOffSo =>
      'Locatietoegang staat uit, dus afslagen kunnen niet worden gevolgd. Zet die aan in Instellingen om te navigeren.';

  @override
  String get locationServicesOffTurn =>
      'Locatievoorzieningen staan uit. Zet ze aan om te navigeren.';

  @override
  String get thisRouteHasNo => 'Deze route heeft geen track om te volgen.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Van de route af: $distanceM van de lijn';
  }

  @override
  String get remaining => 'Resterend';

  @override
  String get eta => 'Aankomst';

  @override
  String get end => 'Einde';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '${hours}u ${minutes}m';
  }

  @override
  String navInDistance(Object distance) {
    return 'over $distance';
  }

  @override
  String get navArrivedStillRecording => 'Je bent er. De opname loopt nog';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Navigatie uit. Je rit wordt nog steeds opgenomen.';

  @override
  String get navStopGuidance => 'Navigatie stoppen';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns afslagen';
  }

  @override
  String get navRecordsRideExplainer =>
      'Als je deze route volgt, wordt je rit opgenomen, net als met de knop Opnemen.';

  @override
  String get navAttachExplainer =>
      'De navigatie komt bij de rit die je al opneemt.';

  @override
  String get navStartRideAndGuide => 'Rit starten & navigeren';

  @override
  String get navGuideOnThisRide => 'Navigeer op deze rit';

  @override
  String followedRoutePill(Object name) {
    return '$name gevolgd';
  }

  @override
  String get routes => 'Routes';

  @override
  String get myRoutes => 'Mijn routes';

  @override
  String get discover => 'Ontdekken';

  @override
  String get noSavedRoutesYet => 'Nog geen opgeslagen routes';

  @override
  String get noPublicRoutesYet => 'Nog geen openbare routes';

  @override
  String get finishRideThenTap =>
      'Maak een rit af en tik dan op \"Opslaan als route\" in het deelscherm.';

  @override
  String get publicRoutesOtherRiders =>
      'Openbare routes die andere rijders opslaan, verschijnen hier.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× gereden';
  }

  @override
  String get thisRideHasNo =>
      'Deze rit heeft geen track om als route op te slaan.';

  @override
  String get routeSaved => 'Route opgeslagen';

  @override
  String get loadingTrack => 'Track laden…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount punten';
  }

  @override
  String get routeName => 'Naam van de route';

  @override
  String get eGDhakaMawa => 'bijv. Ochtendrit Utrecht – Arnhem';

  @override
  String get giveRouteName => 'Geef de route een naam';

  @override
  String get roadSurfaceBestTime =>
      'Wegdek, beste tijd om te rijden, waar je kunt stoppen…';

  @override
  String get saveRoute => 'Route opslaan';

  @override
  String get topSpeed => 'Topsnelheid';

  @override
  String get bestScore => 'Beste score';

  @override
  String get allRides => 'Alle ritten';

  @override
  String get noRidesYetDot => 'Nog geen ritten.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$shownCount van $sortedCount getoond';
  }

  @override
  String get distanceLower => 'afstand';

  @override
  String get topLower => 'top';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount× hard geremd',
      one: '1× hard geremd',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount schokken',
      one: '1 schok',
    );
    return '$_temp0 · $rapidAccelCount× hard opgetrokken · $_temp1';
  }

  @override
  String get journey => 'Jouw reis';

  @override
  String get goRideStartJourney => 'Maak een rit om je reis te beginnen.';

  @override
  String get totalKm => 'totaal km';

  @override
  String level(Object level, Object rank) {
    return 'Level $level · $rank';
  }

  @override
  String get distanceOverTime => 'Afstand door de tijd';

  @override
  String get avgSpeedOverTime => 'Gem. snelheid door de tijd';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount van $badgesCount verdiend';
  }

  @override
  String get avgSpeedLower => 'gem. snelheid';

  @override
  String get topSpeedLower => 'topsnelheid';

  @override
  String get score => 'score';

  @override
  String get recentRides => 'Recente ritten';

  @override
  String get rides => 'Jouw ritten';

  @override
  String shown(Object showing, Object total) {
    return '$showing van $total getoond';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount van $badgesCount verdiend';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Jij: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Volgende: $def, nog $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Alle niveaus verdiend. Hier valt niets meer te halen.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Verdiend. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Je zit op $progress van $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Nog niet genoeg ritten';

  @override
  String get ridesAnalyticsTab => 'Analyse';

  @override
  String get ridesHistoryTab => 'Geschiedenis';

  @override
  String riderLevel(int level) {
    return 'Level $level';
  }

  @override
  String get chartDistancePerRide => 'Afstand per rit';

  @override
  String get chartWeeklyDistance => 'Afstand per week';

  @override
  String get chartAvgSpeed => 'Gemiddelde snelheid';

  @override
  String get chartTopSpeed => 'Topsnelheid';

  @override
  String get chartRideDuration => 'Duur van de rit';

  @override
  String get chartMovingVsStopped => 'Rijdend vs. stil';

  @override
  String get chartJamTime => 'Tijd in de file';

  @override
  String get chartRidingScore => 'Rijscore';

  @override
  String get chartHardBraking => 'Hard remmen';

  @override
  String get chartRapidAccel => 'Hard optrekken';

  @override
  String get chartOverspeed => 'Snelheidswaarschuwingen per rit';

  @override
  String get chartMaxLean => 'Max. hellingshoek per rit';

  @override
  String get chartPeakG => 'Hoogste g in bochten per rit';

  @override
  String get chartElevationGain => 'Hoogtemeters per rit';

  @override
  String get chartActivityCalendar => 'Rijdagen';

  @override
  String get chartHourOfDay => 'Ritten per uur van de dag';

  @override
  String get chartWeekday => 'Ritten per weekdag';

  @override
  String get chartDistanceByBike => 'Afstand per motor';

  @override
  String get chartLongestRides => 'Langste ritten';

  @override
  String get analyticsRange7d => '7D';

  @override
  String get analyticsRange30d => '30D';

  @override
  String get analyticsRange90d => '90D';

  @override
  String get analyticsRange1y => '1J';

  @override
  String get analyticsRangeAll => 'Alles';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Max';

  @override
  String get analyticsAvg => 'Gemiddeld';

  @override
  String get analyticsTotal => 'Totaal';

  @override
  String get analyticsTrend => 'vs. vorige';

  @override
  String get analyticsNoTrend => 'Geen eerdere data';

  @override
  String get analyticsInsight => 'Inzicht';

  @override
  String get analyticsData => 'Data';

  @override
  String get analyticsDownloadData => 'Data downloaden';

  @override
  String get analyticsExportFailed => 'Kan de data niet exporteren';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Datum';

  @override
  String get analyticsColWeekOf => 'Week van';

  @override
  String get analyticsColHour => 'Uur';

  @override
  String get analyticsColDay => 'Dag';

  @override
  String get analyticsColBike => 'Motor';

  @override
  String get analyticsColRides => 'Ritten';

  @override
  String get analyticsColMoving => 'Rijdend';

  @override
  String get analyticsColStopped => 'Stil';

  @override
  String get analyticsColLateral => 'Bochten';

  @override
  String get analyticsColAccel => 'Optrekken';

  @override
  String get analyticsColBrake => 'Remmen';

  @override
  String get analyticsColClimb => 'Stijging';

  @override
  String get analyticsColDescent => 'Daling';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'ritten';

  @override
  String get analyticsUnitEvents => 'keer';

  @override
  String get analyticsUnknownBike => 'Onbekende motor';

  @override
  String get yearInReviewTitle => 'Jaaroverzicht';

  @override
  String yearInReviewHeading(String year) {
    return 'Mijn $year op twee wielen';
  }

  @override
  String get yearInReviewLongestRide => 'Langste rit';

  @override
  String get yearInReviewFavouriteBike => 'Favoriete motor';

  @override
  String get yearInReviewShareFailed =>
      'Kan de afbeelding niet maken. Probeer het opnieuw.';

  @override
  String get yearInReviewLoadFailed => 'Kan je ritten niet laden.';

  @override
  String get yearInReviewRideTime => 'Tijd onderweg';

  @override
  String yearInReviewHours(String hours) {
    return '$hours u';
  }

  @override
  String get yearInReviewBusiestMonth => 'Drukste maand';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change t.o.v. $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Houd je ritten gratis bij met ThrottleIQ. Scan om de app op Google Play te vinden.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Mijn $year tot nu toe op twee wielen';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change t.o.v. dit moment in $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Jouw $year op twee wielen staat klaar. Tik om te bekijken en te delen.';
  }

  @override
  String get yearStoryCoverSub => 'Een terugblik op je ritten door ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratis op Google Play';

  @override
  String get yearStoryDistanceKicker => 'Gereden afstand';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× de aarde rond';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% van een rondje om de aarde';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return '$times× van Dhaka naar Cox\'s Bazar';
  }

  @override
  String get yearStoryRidesKicker => 'Ritten dit jaar';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Op $days verschillende dagen',
      one: 'Op 1 dag',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Langste reeks: $days dagen op rij';
  }

  @override
  String get yearStoryTimeKicker => 'Uren in het zadel';

  @override
  String get yearStoryHoursUnit => 'u';

  @override
  String yearStoryTimeDays(String days) {
    return 'Dat zijn $days dagen, dag en nacht';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Gemiddelde rit: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance gereden die maand';
  }

  @override
  String get yearStoryWeekdayKicker => 'Favoriete rijdag';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% van mijn ritten';
  }

  @override
  String get yearStoryClockKicker => 'Mijn rijklok';

  @override
  String get yearStoryEarlyBird => 'Vroege vogel';

  @override
  String get yearStoryDaylight => 'Dagrijder';

  @override
  String get yearStorySunset => 'Zonsondergangjager';

  @override
  String get yearStoryNightOwl => 'Nachtbraker';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% van mijn ritten begon bij zonsopkomst';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% van mijn ritten was op klaarlichte dag';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% van mijn ritten begon rond zonsondergang';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% van mijn ritten begon in het donker';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Op $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Route: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× mijn gemiddelde rit';
  }

  @override
  String get yearStoryClimbKicker => 'Hoogtemeters';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× de Mount Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% van de Mount Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Grootste hellingshoek';

  @override
  String get yearStoryLeanNote => 'Geschat via GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count van mijn $total ritten';
  }

  @override
  String get yearStoryGrowthKicker => 'Level omhoog';

  @override
  String yearStoryGrowthMore(String year) {
    return 'meer kilometers dan in $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'meer kilometers dan op dit punt in $year';
  }

  @override
  String get yearStoryMute => 'Muziek uit';

  @override
  String get yearStoryUnmute => 'Muziek aan';

  @override
  String get yearStoryNext => 'Volgende pagina';

  @override
  String get yearStoryPrevious => 'Vorige pagina';

  @override
  String get yearStoryReplay => 'Nog een keer';

  @override
  String get yearStoryChooseYear => 'Jaar kiezen';

  @override
  String get yearStoryShareSlide => 'Deel dit';

  @override
  String get yearStoryVideoKicker => 'Nog één ding';

  @override
  String get yearStoryVideoTitle => 'Je hele jaar in één video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds seconden met muziek, op maat voor Reels, Shorts en Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Video maken';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Je video wordt gemaakt… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Houd dit scherm open.';

  @override
  String get yearStoryVideoShare => 'Video delen';

  @override
  String get yearStoryVideoSave => 'Opslaan in Foto\'s';

  @override
  String get yearStoryVideoSaved => 'Video opgeslagen bij je foto\'s.';

  @override
  String get yearStoryVideoFailed =>
      'Kan de video niet maken. Probeer het opnieuw.';

  @override
  String get analyticsTapForDetails => 'Tik op een grafiek voor details';

  @override
  String get insightNotEnoughData => 'Nog niet genoeg ritten in deze periode.';

  @override
  String insightTrendUp(String percent) {
    return '$percent% meer dan de vorige periode.';
  }

  @override
  String insightTrendDown(String percent) {
    return '$percent% minder dan de vorige periode.';
  }

  @override
  String get insightTrendFlat => 'Ongeveer gelijk aan de vorige periode.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Je hoogste waarde was $value op $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Je rijdt het vaakst rond $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day is je drukste rijdag.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike is goed voor $percent% van je afstand.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Je hebt $current dagen op rij gereden. Je record is $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Je langste reeks rijdagen is $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Je langste rit was $value op $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean van $total ritten hadden er geen.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Je stond $percent% van je rittijd stil.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Je grootste hellingshoek was ongeveer $value op $date. Geschat via GPS, dus zie het als indicatie.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ritten',
      one: '1 rit',
    );
    return 'Je klom in totaal $value in $_temp0.';
  }

  @override
  String get cropPhoto => 'Foto bijsnijden';

  @override
  String get free => 'Vrij';

  @override
  String get couldNotOpenThat => 'Kan die foto niet openen.';

  @override
  String get couldNotSaveCropped => 'Kan de bijgesneden foto niet opslaan.';

  @override
  String get done => 'Klaar';

  @override
  String get rotate => 'Draaien';

  @override
  String get pleaseDescribeProblemBefore =>
      'Beschrijf eerst het probleem voordat je verstuurt.';

  @override
  String get couldNotSendReport =>
      'Kan de melding niet versturen. Probeer het opnieuw.';

  @override
  String get describeWhatHappenedUid =>
      'Beschrijf wat er gebeurde. Je UID en appversie gaan automatisch mee.';

  @override
  String get eGMessagesWouldnt =>
      'bijv. \"Berichten werden niet verstuurd. Ik kreeg een foutmelding over rechten.\"';

  @override
  String get sending => 'Versturen…';

  @override
  String get sendReport => 'Melding versturen';

  @override
  String get startCaps => 'START';

  @override
  String get finishCaps => 'FINISH';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Punt $selectedPointIndex van $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS-punten • Tik op de route om punten te bekijken';
  }

  @override
  String get saveRouteTitle => 'Route opslaan';

  @override
  String get dragMapMovePin => 'Sleep de kaart om de pin te verplaatsen';

  @override
  String get noRouteRecorded => 'Geen route opgenomen';

  @override
  String get sortRecent => 'Recent';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count plekken geïmporteerd uit OpenStreetMap',
      one: '1 plek geïmporteerd uit OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Je bent offline. Controleer je internetverbinding en probeer het opnieuw.';

  @override
  String get errTimeout =>
      'Dit duurt te lang. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get errNoPermission => 'Je hebt geen toestemming om dit te bekijken.';

  @override
  String get errNotFound => 'Niet gevonden. Misschien is het verwijderd.';

  @override
  String get errTooManyRequests =>
      'De database van ThrottleIQ is overbelast omdat te veel rijders hem nu gebruiken. Probeer het later opnieuw.';

  @override
  String get overQuotaBar =>
      'De database van ThrottleIQ is overbelast omdat te veel rijders hem nu gebruiken. Je gegevens staan veilig op deze telefoon en worden automatisch geüpload, meestal binnen een dag.';

  @override
  String get errNotReady =>
      'Dit is nog niet klaar. Probeer het over een paar minuten opnieuw.';

  @override
  String get errLoadGeneric =>
      'Er ging iets mis bij het laden. Probeer het opnieuw.';

  @override
  String get errUnknown => 'Er is een onbekende fout opgetreden';

  @override
  String get authUserNotFound =>
      'Geen account gevonden met dit e-mailadres. Registreer je eerst.';

  @override
  String get authWrongPassword => 'Onjuist wachtwoord. Probeer het opnieuw.';

  @override
  String get authInvalidEmail => 'Ongeldig e-mailadres.';

  @override
  String get authUserDisabled => 'Dit account is uitgeschakeld.';

  @override
  String get authOperationNotAllowed =>
      'Inloggen met e-mail is niet ingeschakeld.';

  @override
  String get authTooManyRequests =>
      'Te veel inlogpogingen. Probeer het later opnieuw.';

  @override
  String get authInvalidCredential => 'Ongeldig e-mailadres of wachtwoord.';

  @override
  String get authEmailInUse => 'Er bestaat al een account met dit e-mailadres.';

  @override
  String get authWeakPassword =>
      'Wachtwoord is te zwak. Gebruik minstens 6 tekens.';

  @override
  String get authNetworkFailed =>
      'Netwerkfout. Controleer je internetverbinding.';

  @override
  String get authAccountExistsDifferent =>
      'Er bestaat een account met dit e-mailadres, maar met een andere inlogmethode.';

  @override
  String get errNetworkFailed =>
      'Netwerkverbinding mislukt. Controleer je internet.';

  @override
  String get errPermissionDenied =>
      'Toegang geweigerd. Controleer je accountinstellingen.';

  @override
  String get errGeneric => 'Er ging iets mis. Probeer het opnieuw.';

  @override
  String get errLocationOff =>
      'Locatie staat uit. Zet GPS aan in de instellingen van je toestel om deze functie te gebruiken.';

  @override
  String get errLocationPermission =>
      'Voor deze functie is locatietoegang nodig. Geef die in Instellingen → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Kan je locatie niet bepalen. Controleer of GPS aanstaat en probeer het opnieuw.';

  @override
  String authGeneric(String error) {
    return 'Fout bij inloggen: $error';
  }

  @override
  String get placeCatFuel => 'Tankstation';

  @override
  String get placeCatGarage => 'Werkplaats';

  @override
  String get placeCatParts => 'Onderdelen';

  @override
  String get placeCatAiCamera => 'AI-camera';

  @override
  String get placeCatPolice => 'Politie';

  @override
  String get placeCatRecreation => 'Ontspanning';

  @override
  String get greetLateNight1 => 'Laat ritje, hè?';

  @override
  String get greetLateNight2 => 'De weg is nu van jou.';

  @override
  String get greetLateNight3 => 'Kun je niet slapen? Rij het eruit.';

  @override
  String greetLateNight4(String name) {
    return 'Lege straten, $name.';
  }

  @override
  String get greetLateNight5 => 'Niemand op de weg behalve jij.';

  @override
  String get greetEarlyMorning1 => 'Wees de drukte voor.';

  @override
  String get greetEarlyMorning2 => 'Koude start, lege wegen.';

  @override
  String get greetEarlyMorning3 => 'Rijden bij zonsopkomst is anders.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Vroeg op, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Als eerste op pad.';

  @override
  String greetMorning1(String name) {
    return 'Goedemorgen, $name.';
  }

  @override
  String get greetMorning2 => 'Klaar als jij het bent.';

  @override
  String get greetMorning3 => 'Eerst koffie, dan bochten.';

  @override
  String get greetMorning4 => 'Volle tank, frisse dag.';

  @override
  String greetMorning5(String name) {
    return 'Waarheen, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Goedemiddag, $name.';
  }

  @override
  String get greetAfternoon2 => 'Goede dag om te rijden.';

  @override
  String get greetAfternoon3 => 'De zon schijnt. De weg roept.';

  @override
  String greetAfternoon4(String name) {
    return 'Omweg naar huis, $name?';
  }

  @override
  String get greetAfternoon5 => 'Perfect moment om ertussenuit te gaan.';

  @override
  String greetEvening1(String name) {
    return 'Goedenavond, $name.';
  }

  @override
  String get greetEvening2 => 'Gouden uurtje. Rijden.';

  @override
  String greetEvening3(String name) {
    return 'Ritje bij zonsondergang, $name?';
  }

  @override
  String get greetEvening4 => 'Werk klaar. Pak aan.';

  @override
  String get greetEvening5 => 'Het mooiste licht van de dag.';

  @override
  String get greetNight1 => 'Nachtrijder.';

  @override
  String get greetNight2 => 'Nog eentje voor het slapen?';

  @override
  String greetNight3(String name) {
    return 'Stille wegen, $name.';
  }

  @override
  String get greetNight4 => 'Koele lucht, lege wegen.';

  @override
  String greetNight5(String name) {
    return 'Licht aan, $name.';
  }

  @override
  String get greetingNameFallback => 'rijder';

  @override
  String get quote0Setup => 'Jouw rit,';

  @override
  String get quote0Payoff => 'maar slimmer.';

  @override
  String get quote1Setup => 'Twee wielen,';

  @override
  String get quote1Payoff => 'één hartslag.';

  @override
  String get quote2Setup => 'Elke rit';

  @override
  String get quote2Payoff => 'is een verhaal om te bewaren.';

  @override
  String get quote3Setup => 'Vertrouw op je gas,';

  @override
  String get quote3Payoff => 'respecteer de weg.';

  @override
  String get quote4Setup => 'De weg voor je';

  @override
  String get quote4Payoff => 'is het enige plan dat je nodig hebt.';

  @override
  String get quote5Setup => 'Rij met de wind,';

  @override
  String get quote5Payoff => 'de weg is van jou.';

  @override
  String get quote6Setup => 'Soepel is snel.';

  @override
  String get quote6Payoff => 'Snel is soepel.';

  @override
  String get quote7Setup => 'Sommige wegen';

  @override
  String get quote7Payoff => 'vergeet je nooit.';

  @override
  String get quote8Setup => 'Jaag op de horizon,';

  @override
  String get quote8Payoff => 'niet op het rode gebied.';

  @override
  String get quote9Setup => 'Kilometers maken';

  @override
  String get quote9Payoff => 'de machine van jou.';

  @override
  String get quote10Setup => 'Elke keer schakelen';

  @override
  String get quote10Payoff => 'is een keuze.';

  @override
  String get quote11Setup => 'Rij ver.';

  @override
  String get quote11Payoff => 'Rij slim.';

  @override
  String get quote12Setup => 'De beste ritten';

  @override
  String get quote12Payoff => 'beginnen zonder plan.';

  @override
  String get quote13Setup => 'Twee wielen,';

  @override
  String get quote13Payoff => 'eindeloze wegen.';

  @override
  String get quote14Setup => 'Vaart is';

  @override
  String get quote14Payoff => 'een soort vrijheid.';

  @override
  String get quote15Setup => 'Lees de weg';

  @override
  String get quote15Payoff => 'voordat hij jou leest.';

  @override
  String get noRatingsYet => 'Nog geen beoordelingen';

  @override
  String get statusOverdue => 'Te laat';

  @override
  String get statusOk => 'Oké';

  @override
  String get crashSuspectedBadge => 'Mogelijke crash';

  @override
  String scoreValue(int score) {
    return 'Score $score';
  }

  @override
  String get activePill => 'Actief';

  @override
  String get captionLabel => 'Bijschrift';

  @override
  String get commentsLabel => 'Reacties';

  @override
  String get ridersLabel => 'Rijders';

  @override
  String get rankNewRider => 'Nieuwe rijder';

  @override
  String get rankWeekendRider => 'Weekendrijder';

  @override
  String get rankSteadyCruiser => 'Rustige toerder';

  @override
  String get rankRoadRegular => 'Vaste rijder';

  @override
  String get rankSeasonedRider => 'Ervaren rijder';

  @override
  String get rankRoadMaster => 'Meester van de weg';

  @override
  String get tiersLabel => 'Niveaus';

  @override
  String get rankVeteran => 'Veteraan';

  @override
  String get badgeFamFirstName => 'Eerste rit';

  @override
  String get badgeFamFirstAbout =>
      'Waar elke rijder begint: je eerste opgenomen rit.';

  @override
  String get badgeFamFirstReq => 'Neem je eerste rit op.';

  @override
  String get badgeRungFirstRide => 'Eerste rit';

  @override
  String get badgeFamRidesName => 'Ritten';

  @override
  String get badgeFamRidesAbout =>
      'Hoeveel ritten je in totaal hebt opgenomen.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Neem $n ritten op.';
  }

  @override
  String get badgeRungRides10 => '10 ritten';

  @override
  String get badgeRungRides25 => '25 ritten';

  @override
  String get badgeRungRides50 => '50 ritten';

  @override
  String get badgeRungRides100 => '100 ritten';

  @override
  String get badgeRungRides250 => '250 ritten';

  @override
  String get badgeFamDistanceName => 'Afstand';

  @override
  String get badgeFamDistanceAbout =>
      'Totale afstand van alle ritten die je hebt opgenomen.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Rij in totaal $n km.';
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
  String get badgeFamLongRideName => 'Langste rit';

  @override
  String get badgeFamLongRideAbout =>
      'De afstand van je langste opgenomen rit.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Rij $n km in één rit.';
  }

  @override
  String get badgeRungLongRide50 => 'Dagjesrijder';

  @override
  String get badgeRungLongRide100 => 'Honderdklapper';

  @override
  String get badgeRungLongRide200 => 'Langeafstander';

  @override
  String get badgeRungLongRide400 => 'Toerrijder';

  @override
  String get badgeRungLongRide800 => 'IJzeren rijder';

  @override
  String get badgeFamSaddleTimeName => 'Zadeltijd';

  @override
  String get badgeFamSaddleTimeAbout => 'De duur van je langste opgenomen rit.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Rij $n uur zonder de opname te beëindigen.';
  }

  @override
  String get badgeRungSaddle1h => 'Eén uur';

  @override
  String get badgeRungSaddle2h => 'Twee uur';

  @override
  String get badgeRungSaddle4h => 'Vier uur';

  @override
  String get badgeRungSaddle8h => 'Acht uur';

  @override
  String get badgeFamNightName => 'Nachtrijder';

  @override
  String get badgeFamNightAbout => 'Ritten die na 21:00 of voor 4:00 beginnen.';

  @override
  String badgeFamNightReq(String n) {
    return 'Start $n ritten tussen 21:00 en 4:00.';
  }

  @override
  String get badgeRungNight1 => 'In het donker';

  @override
  String get badgeRungNight5 => 'Nachtbraker';

  @override
  String get badgeRungNight25 => 'Maanlichtrijder';

  @override
  String get badgeRungNight50 => 'Nachtdier';

  @override
  String get badgeFamEarlyName => 'Vroege vogel';

  @override
  String get badgeFamEarlyAbout => 'Ritten die tussen 4:00 en 7:00 beginnen.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Start $n ritten tussen 4:00 en 7:00.';
  }

  @override
  String get badgeRungEarly1 => 'Zonsopkomstrit';

  @override
  String get badgeRungEarly5 => 'Vroege vogel';

  @override
  String get badgeRungEarly25 => 'Ochtendpatrouille';

  @override
  String get badgeFamStreakName => 'Reeks';

  @override
  String get badgeFamStreakAbout =>
      'Je langste reeks dagen achter elkaar met een opgenomen rit.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Rij $n dagen op rij.';
  }

  @override
  String get badgeRungStreak3 => '3 dagen op rij';

  @override
  String get badgeRungStreak7 => '7 dagen op rij';

  @override
  String get badgeRungStreak14 => '14 dagen op rij';

  @override
  String get badgeRungStreak30 => '30 dagen op rij';

  @override
  String get badgeFamSmoothName => 'Soepelheid';

  @override
  String get badgeFamSmoothAbout =>
      'Je gemiddelde rijscore. Minder hard remmen, hard optrekken en schokkerig rijden geeft een hogere score.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Haal gemiddeld $n punten over minstens 5 ritten.';
  }

  @override
  String get badgeRungSmooth80 => 'Vaste hand';

  @override
  String get badgeRungSmoothOperator => 'Soepele rijder';

  @override
  String get badgeRungSmooth95 => 'Zijdezacht';

  @override
  String get badgeRungSmooth98 => 'Moeiteloos';

  @override
  String get badgeUnitRides => 'ritten';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'u';

  @override
  String get badgeUnitDays => 'dagen';

  @override
  String get badgeUnitPts => 'ptn';

  @override
  String get badgeTierBronze => 'Brons';

  @override
  String get badgeTierSilver => 'Zilver';

  @override
  String get badgeTierGold => 'Goud';

  @override
  String get badgeTierPlatinum => 'Platina';

  @override
  String get badgeTierDiamond => 'Diamant';

  @override
  String get turnStart => 'Start';

  @override
  String get turnSlightLeft => 'Flauwe bocht links';

  @override
  String get turnLeft => 'Linksaf';

  @override
  String get turnSharpLeft => 'Scherp linksaf';

  @override
  String get turnSlightRight => 'Flauwe bocht rechts';

  @override
  String get turnRight => 'Rechtsaf';

  @override
  String get turnSharpRight => 'Scherp rechtsaf';

  @override
  String get turnUTurn => 'Keer om';

  @override
  String get turnStraight => 'Rechtdoor';

  @override
  String get turnArrive => 'Je bent aangekomen';

  @override
  String get compassNorth => 'het noorden';

  @override
  String get compassNorthEast => 'het noordoosten';

  @override
  String get compassEast => 'het oosten';

  @override
  String get compassSouthEast => 'het zuidoosten';

  @override
  String get compassSouth => 'het zuiden';

  @override
  String get compassSouthWest => 'het zuidwesten';

  @override
  String get compassWest => 'het westen';

  @override
  String get compassNorthWest => 'het noordwesten';

  @override
  String turnHead(String direction) {
    return 'Rij richting $direction';
  }

  @override
  String get notifChannelCrash => 'Crashmeldingen';

  @override
  String get notifChannelCrashDesc =>
      'Verschijnt als ThrottleIQ denkt dat je mogelijk bent gecrasht. Niet uitschakelen.';

  @override
  String get notifChannelRides => 'Ritbevestigingen';

  @override
  String get notifChannelRidesDesc =>
      'Vraagt op welke motor je een automatisch herkende rit reed.';

  @override
  String get notifChannelDigest => 'Weekoverzicht';

  @override
  String get notifChannelDigestDesc => 'Je wekelijkse ritoverzicht.';

  @override
  String get notifCrashTitle => 'Crash gedetecteerd';

  @override
  String notifCrashBody(int seconds) {
    return 'Tik binnen ${seconds}s op \"Ik ben oké\" als alles goed is. ThrottleIQ neemt voor jou met niemand contact op.';
  }

  @override
  String get notifImOk => 'Ik ben oké';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Rit herkend: $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Gelogd op $bike. Tik om te bevestigen of te wijzigen.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Opname gestopt';

  @override
  String get notifRecordingStoppedBody =>
      'Je telefoon heeft ThrottleIQ tijdens de rit gestopt. Tik om je rit te hervatten.';

  @override
  String get notifForgottenRideTitle => 'Nog aan het rijden?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Je motor staat stil sinds $time. Open ThrottleIQ om de rit daar te beëindigen.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Je rit staat al een tijdje stil, dus de opname is gepauzeerd. Open ThrottleIQ om af te ronden.';

  @override
  String get notifConfirm => 'Bevestigen';

  @override
  String get notifDigestTitle => 'Vandaag op de weg';

  @override
  String get notifDigestTap => 'Tik om je dag te bekijken.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ritten',
      one: '1 rit',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'bij $count ritten motor bevestigen',
      one: 'bij 1 rit motor bevestigen',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Anonieme gebruiksstatistieken delen';

  @override
  String get shareUsageStatsDesc =>
      'Welke schermen je gebruikt en een paar belangrijke stappen, zoals een rit starten. Nooit je locatie, ritten, berichten of naam, en geen reclame.';

  @override
  String get safeQrPrintAction => 'Sticker printen';

  @override
  String get safeQrStickerTitle => 'MEDISCHE INFO BIJ NOOD';

  @override
  String get safeQrStickerCaption =>
      'Scan met elke telefooncamera. Werkt offline.';

  @override
  String get safeQrPrintFailed => 'Kan het printvenster niet openen.';

  @override
  String get feedSortHot => 'Populair';

  @override
  String get joinRideBadCode => 'Die code hoort niet bij een rit.';

  @override
  String get joinRideAlreadyEnded => 'Deze rit is al afgelopen.';

  @override
  String get joinRideFull => 'Deze rit zit vol.';

  @override
  String get joinRideRemoved =>
      'De maker van de rit heeft je uit deze rit verwijderd.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Je kunt met maximaal $max vrienden tegelijk rijden.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Kies minstens 1 rijder om samen mee te rijden.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Kies minstens $min rijders, nog $short te gaan.';
  }

  @override
  String get usernameRuleError =>
      'Gebruikersnamen hebben 3-20 tekens: letters, cijfers of underscores.';

  @override
  String get groupRideTalkButton => 'Groepsgesprek';

  @override
  String get groupRideLiveBannerTitle => 'Je zit in een live groepsrit';

  @override
  String get groupRideLiveBannerAction => 'Push-to-talk openen';

  @override
  String get groupRideRideStats => 'Ritstatistieken';

  @override
  String get maintSettingsTitle => 'Onderhoudsinstellingen';

  @override
  String get maintCustomizeChecks => 'Punten aanpassen';

  @override
  String get maintCustomizeChecksSubtitle => 'Kies wat je bijhoudt en hoe vaak';

  @override
  String get maintSyncOdometer => 'Km-stand bijwerken';

  @override
  String get maintSyncOdometerSubtitle =>
      'Zet de app gelijk met de echte stand van je motor';

  @override
  String get maintResetLogSubtitle =>
      'Markeer meerdere punten tegelijk als gedaan';

  @override
  String get maintDistanceUnits => 'Afstandseenheid';

  @override
  String get currencyTitle => 'Valuta';

  @override
  String get currencyHint =>
      'Verandert alleen het symbool. Bedragen worden niet omgerekend.';

  @override
  String get maintRunningCosts => 'Rijkosten';

  @override
  String get maintRunningCostsEmpty =>
      'Vul brandstofprijs, verbruik en onderhoudskosten in om te zien wat elke rit kost';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost per $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Prijs per liter';

  @override
  String get maintFuelPricePerGallon => 'Prijs per gallon';

  @override
  String get maintAverageMileage => 'Gemiddeld verbruik';

  @override
  String get maintServiceCosts => 'Onderhoudskosten';

  @override
  String get maintServiceCostsHint =>
      'Tik op een punt om de gebruikelijke kosten in te stellen. Zodra je onderhoud met kosten logt, wordt het gemiddelde daarvan gebruikt.';

  @override
  String get maintTypicalCost => 'Gebruikelijke kosten per beurt';

  @override
  String get maintTypicalCostHelper =>
      'Wordt gebruikt om ritkosten te schatten tot je echte kosten logt.';

  @override
  String maintCostFromHistory(String cost) {
    return 'gem. $cost gelogd';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'meestal $cost';
  }

  @override
  String get maintCostNotSet => 'Kosten niet ingesteld';

  @override
  String get rideCostTitle => 'Ritkosten';

  @override
  String get rideCostHint =>
      'Vul je brandstofprijs, verbruik en onderhoudskosten in om te zien wat deze rit je kostte.';

  @override
  String get rideCostSetUp => 'Instellen';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Schatting · $distance km à $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Schatting · $distance mi à $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Brandstof $change t.o.v. hoe je normaal rijdt (verkeer & snelheid van deze rit)';
  }

  @override
  String get partOrderButton => 'Bestellen';

  @override
  String partOrderTitle(String part) {
    return '$part bestellen';
  }

  @override
  String get partOrderTestingNotice =>
      'Deze functie wordt getest. Er wordt geen echte bestelling geplaatst en je betaalt niets.';

  @override
  String get partOrderCod => 'Contant bij levering';

  @override
  String get partOrderName => 'Je naam';

  @override
  String get partOrderPhone => 'Telefoonnummer';

  @override
  String get partOrderAddress => 'Bezorgadres';

  @override
  String get partOrderQuantity => 'Aantal';

  @override
  String get partOrderRequired => 'Verplicht';

  @override
  String get partOrderPlace => 'Demobestelling plaatsen';

  @override
  String get partOrderPlacedTitle => 'Demobestelling vastgelegd';

  @override
  String get partOrderPlacedBody =>
      'Deze functie wordt getest. Er is geen bestelling geplaatst en je hebt niets betaald.';

  @override
  String get noOtherRidersYet => 'Nog geen andere rijders om te tonen.';

  @override
  String get loadMore => 'Meer laden';

  @override
  String get loadOlderMessages => 'Oudere berichten laden';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min gereden';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count niet door jou opgenomen',
      one: '1 niet door jou opgenomen',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Vandaag';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ritten',
      one: '1 rit',
      zero: 'Nog geen ritten',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min gereden · $jamMinutes min stil in het verkeer';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Inclusief $count ritten die je niet zelf opnam',
      one: 'Inclusief 1 rit die je niet zelf opnam',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'Herkende ritten staan in je lijst Ritten';

  @override
  String get autoDetectedBadge => 'Automatisch herkend';

  @override
  String get autoDetectedReportHint =>
      'Automatisch herkende rit. Tik om een probleem ermee te melden.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Hard remmen $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Stoffige of natte wegen · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Stop-and-go $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Aangepast aan hoe je rijdt: elke $km';
  }

  @override
  String get addCustomCheck => 'Eigen punt toevoegen';

  @override
  String get advanceWarning => 'Vooraf waarschuwen';

  @override
  String get advanceWarningHelper =>
      'Vanaf wanneer \"bijna nodig\" geldt. Laat leeg voor de standaardwaarde.';

  @override
  String get allGoodNothingDue => 'Alles goed, niets nodig';

  @override
  String allGoodUntil(String date) {
    return 'Alles goed tot ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'bij $km';
  }

  @override
  String get bundleBrakeService => 'Remmenbeurt';

  @override
  String get bundleChainCare => 'Kettingonderhoud';

  @override
  String get bundleGeneralService => 'Algemene beurt';

  @override
  String get bundleOilChange => 'Olie verversen';

  @override
  String get checkNotTracked =>
      'Wordt niet gevolgd. Zet het aan bij Punten aanpassen om herinneringen te krijgen.';

  @override
  String comingUpNextDays(int days) {
    return 'Binnenkort · komende $days dagen';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'per $unit, alles bij elkaar';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Eerste $first → laatste $latest · gemiddeld $avg';
  }

  @override
  String get countingFromBaseline => 'Telt vanaf: ';

  @override
  String get customCheckName => 'Naam van het punt';

  @override
  String get customChecksSection => 'Je eigen punten';

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String get daysUnit => 'dagen';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Dit verwijdert alle $count punten van deze beurt, hier en in de cloud.',
      one: 'Dit verwijdert het gelogde punt hier en in de cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Beurt verwijderen?';

  @override
  String get doneIt => 'Gedaan';

  @override
  String dueInDays(int days) {
    return 'over ~$days dagen';
  }

  @override
  String get dueOverdue => 'te laat';

  @override
  String get dueToday => 'vandaag nodig';

  @override
  String get dueTomorrow => 'morgen';

  @override
  String get editInterval => 'Interval bewerken';

  @override
  String get editVisitTitle => 'Beurt bewerken';

  @override
  String everyNDays(int days) {
    return 'elke $days dagen';
  }

  @override
  String get exportFailed =>
      'Kan het onderhoudsoverzicht niet maken. Probeer het opnieuw.';

  @override
  String get exportNothingYet =>
      'Log eerst een beurt. Er valt nog niets te exporteren.';

  @override
  String get exportServiceRecord => 'Onderhoudsoverzicht exporteren';

  @override
  String get exportServiceRecordSubtitle =>
      'Een pdf van elke beurt en bon, voor een koper of je monteur';

  @override
  String freeServiceN(int n) {
    return 'Gratis beurt #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gratis beurten onder garantie:',
      one: '1 gratis beurt onder garantie:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galerij';

  @override
  String groupAllGood(int count) {
    return 'Alles goed · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Binnenkort · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Aandacht nodig · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Controleer deze · $count';
  }

  @override
  String get intervalDaysLabel => 'Of elke (dagen)';

  @override
  String get intervalNeedKmOrDays =>
      'Vul een afstand, een aantal dagen of allebei in';

  @override
  String get intervalSection => 'Interval';

  @override
  String get intervalSourceTemplate => 'Uit het schema van je motor';

  @override
  String get intervalSourceUser => 'Door jou ingesteld';

  @override
  String get intervalWhicheverFirst => 'Wat het eerst komt, telt.';

  @override
  String get itemHistory => 'Geschiedenis';

  @override
  String lastServiceLine(String details) {
    return 'Laatst: $details';
  }

  @override
  String get lastServicedLabel => 'Laatst gedaan: ';

  @override
  String limitsByDate(String date) {
    return 'uiterlijk $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km of $date, wat het eerst komt';
  }

  @override
  String get logItNow => 'Nu loggen';

  @override
  String get logVisitTitle => 'Beurt loggen';

  @override
  String get maintAdaptSubtitle =>
      'Verkort intervallen bij stop-and-go-verkeer, hard remmen en slechte wegen';

  @override
  String get maintAdaptTitle => 'Aanpassen aan mijn rijstijl';

  @override
  String maintAlertDueSoon(String item) {
    return '$item bijna nodig';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item is te laat';
  }

  @override
  String get maintDueToday => 'Vandaag nodig';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nog $days dagen',
      one: 'nog 1 dag',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'nog $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'nog $km of $days dagen, wat het eerst komt';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Was $days dagen geleden nodig',
      one: 'Was gisteren nodig',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km te laat';
  }

  @override
  String get maintRemindersSubtitle =>
      'Geef me een melding als onderhoud nodig is en voordat papieren verlopen';

  @override
  String get maintRemindersTitle => 'Onderhoudsherinneringen';

  @override
  String get maintScheduleNotSet =>
      'Niet ingesteld. Tik om het schema van je motor te kiezen';

  @override
  String get maintScheduleTitle => 'Schema & rijomstandigheden';

  @override
  String get maintUnknownStatus =>
      'Nog niet bekend. Vul in wanneer het voor het laatst is gedaan';

  @override
  String get markFixed => 'Opgelost';

  @override
  String get moneyTitle => 'Rijkosten';

  @override
  String nextDueLine(String item, String when) {
    return 'Volgende: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Als volgende: $item';
  }

  @override
  String get notSure => 'Weet ik niet';

  @override
  String get notifChannelMaintenance => 'Onderhoud';

  @override
  String get notifChannelMaintenanceDesc =>
      'Onderhoudsherinneringen en papieren die verlopen';

  @override
  String get odometerAtThatTime => 'Km-stand op dat moment';

  @override
  String get oilBrandLabel => 'Gebruikte olie';

  @override
  String get oilDetails => 'Motorolie';

  @override
  String get oilGradeFull => 'Volsynthetisch';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Ververs ongeveer elke $km $unit of $days dagen';
  }

  @override
  String get oilGradeMineral => 'Mineraal';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Volgende olieverversing over $km $unit of $days dagen';
  }

  @override
  String get oilGradeSemi => 'Halfsynthetisch';

  @override
  String get oneOffJob => 'Iets anders (eenmalig)';

  @override
  String get orJoiner => ' of ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc is verlopen';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc verloopt over $days dagen';
  }

  @override
  String get paperworkDrivingLicence => 'Rijbewijs';

  @override
  String get paperworkEmpty =>
      'Voeg je wegenbelasting, verzekering en andere papieren toe en krijg een herinnering voordat ze verlopen.';

  @override
  String get paperworkEmptyAbroad =>
      'Voeg je wegenbelasting, verzekering en andere papieren toe en krijg een herinnering voordat ze verlopen.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Verlopen op $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Verloopt $date · nog $days dagen';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Verloopt $date';
  }

  @override
  String get paperworkFitness => 'Keuringsbewijs';

  @override
  String get paperworkInspection => 'Keuringsbewijs';

  @override
  String get paperworkInsurance => 'Verzekering';

  @override
  String get paperworkPickExpiry => 'Kies vervaldatum';

  @override
  String get paperworkRegistration => 'Kentekenbewijs';

  @override
  String get paperworkRoadTax => 'Wegenbelasting';

  @override
  String get paperworkTaxToken => 'Wegenbelasting';

  @override
  String get paperworkTitle => 'Papieren';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Onderhoud $maint + brandstof $fuel';
  }

  @override
  String get pickDateOptional => 'Datum (optioneel)';

  @override
  String get precheckAllGood => 'Alles goed';

  @override
  String get precheckChain => 'Ketting';

  @override
  String get precheckChainHint =>
      'Ongeveer 2–3 cm speling, gesmeerd, geen stroeve plekken';

  @override
  String get precheckControls => 'Bediening';

  @override
  String get precheckControlsHint =>
      'Remmen, koppeling, gas en kabels werken soepel';

  @override
  String get precheckInstructions =>
      'Loop om de motor en tik aan wat niet in orde is. Ongeveer 30 seconden.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Gemeld bij snelle check · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen geleden voor het laatst gecontroleerd',
      one: 'Gisteren voor het laatst gecontroleerd',
      zero: 'Vandaag gecontroleerd',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Verlichting';

  @override
  String get precheckLightsHint =>
      'Koplamp, achterlicht, remlicht, knipperlichten, claxon';

  @override
  String get precheckNeedsWork => 'Aandacht nodig';

  @override
  String get precheckNever => 'Een rondje van 30 seconden, één keer per week';

  @override
  String get precheckOil => 'Olie & vloeistoffen';

  @override
  String get precheckOilHint =>
      'Oliepeil in het kijkglas, geen lekken, remvloeistof boven MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count problemen opslaan',
      one: '1 probleem opslaan',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Standaards';

  @override
  String get precheckStandsHint => 'Zijstandaard en middenbok veren terug';

  @override
  String get precheckTires => 'Banden & wielen';

  @override
  String get precheckTiresHint => 'Spanning, profiel, geen sneden of bulten';

  @override
  String get precheckTitle => 'Snelle check';

  @override
  String projectedDue(String date, String when) {
    return 'Verwacht: $date ($when)';
  }

  @override
  String get quickPicks => 'Snelkeuze';

  @override
  String get receiptLabel => 'Bon';

  @override
  String get receiptPickFailed => 'Kan die foto niet toevoegen.';

  @override
  String get remindMeLater => 'Herinner me later';

  @override
  String get removeCheck => 'Punt verwijderen';

  @override
  String get ridingProfileNormal => 'Vooral verharde wegen';

  @override
  String get ridingProfileNormalHelper =>
      'Stad en snelweg op behoorlijke wegen.';

  @override
  String get ridingProfileSevere => 'Stoffige, natte of kapotte wegen';

  @override
  String get ridingProfileSevereHelper =>
      'Bouwstof, ondergelopen straten, ruwe dorpswegen. Luchtfilter en ketting zijn eerder aan de beurt.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'nog $days dagen',
      one: 'nog 1 dag',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'nog $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'nog $km of $days dagen';
  }

  @override
  String rowOverBy(String km) {
    return '$km te laat';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen te laat',
      one: '1 dag te laat',
      zero: 'Vandaag nodig',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Beurt opslaan · $count punten';
  }

  @override
  String get scheduleApproximate => 'Bij benadering';

  @override
  String get scheduleVerified => 'Uit het boekje';

  @override
  String get serviceRecordColCost => 'Kosten';

  @override
  String get serviceRecordColDate => 'Datum';

  @override
  String get serviceRecordColOdometer => 'Km-stand';

  @override
  String get serviceRecordColShop => 'Werkplaats';

  @override
  String get serviceRecordColWork => 'Uitgevoerd werk';

  @override
  String get serviceRecordFooter =>
      'Gemaakt met ThrottleIQ op basis van de eigen gegevens van de eigenaar';

  @override
  String serviceRecordGenerated(String date) {
    return 'Gemaakt op $date';
  }

  @override
  String get serviceRecordTitle => 'Onderhoudsoverzicht';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count beurten',
      one: '1 beurt',
    );
    return '$_temp0 · $total in totaal';
  }

  @override
  String get serviceVisit => 'Onderhoudsbeurt';

  @override
  String get setLastDone => 'Laatste keer invullen';

  @override
  String get setLastDoneHelper =>
      'Ongeveer is prima. Het is alleen het startpunt van het aftellen.';

  @override
  String setLastDoneTitle(String item) {
    return 'Wanneer is dit voor het laatst gedaan: $item?';
  }

  @override
  String get setupCardBody =>
      'Kies het schema van je motor en vul in wanneer de olie voor het laatst is ververst, dan kloppen alle datums.';

  @override
  String get setupCardTitle => 'Onderhoud instellen';

  @override
  String get setupLastOilQuestion =>
      'Wanneer is de olie voor het laatst ververst?';

  @override
  String get setupOilLabel => 'Motorolie';

  @override
  String get setupOilUnknown => 'Weet ik niet';

  @override
  String get setupOthersSame => 'Al het andere is bij die beurt ook gedaan';

  @override
  String get setupResetIntervals =>
      'Gebruik de intervallen van dit schema voor elk punt';

  @override
  String get setupResetIntervalsHelper =>
      'Vervangt intervallen die je zelf hebt aangepast. Uit: jouw aanpassingen blijven.';

  @override
  String get setupRoadsLabel => 'Jouw wegen';

  @override
  String get setupSave => 'Opslaan en mijn onderhoud tonen';

  @override
  String get setupScheduleLabel => 'Onderhoudsschema';

  @override
  String get setupTelemetryNote =>
      'Verkeer en remmen worden gemeten uit je ritten. Je kunt dat uitzetten in de instellingen.';

  @override
  String get setupTitle => 'Onderhoud instellen';

  @override
  String get shopKindAuthorized => 'Dealerwerkplaats';

  @override
  String get shopKindLocal => 'Lokale monteur';

  @override
  String get shopKindSelf => 'Zelf gedaan';

  @override
  String get shopNameHint => 'bijv. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Waar';

  @override
  String get showAllItems => 'Alle punten tonen';

  @override
  String showMoreVisits(int count) {
    return 'Nog $count tonen';
  }

  @override
  String get showTrackedOnly => 'Alleen gevolgde tonen';

  @override
  String snoozedFor(int days) {
    return 'Oké, over $days dagen zie je het weer.';
  }

  @override
  String get spendOil => 'Motorolie & filter';

  @override
  String get spendParts => 'Andere onderdelen & werk';

  @override
  String get spendVisits => 'Beurten (niet uitgesplitst)';

  @override
  String get spentLast12Months => 'uitgegeven in de laatste 12 maanden';

  @override
  String get statusUnknown => 'Onbekend';

  @override
  String get today => 'Vandaag';

  @override
  String get undo => 'Ongedaan maken';

  @override
  String get upNext => 'Als volgende';

  @override
  String get visitDetails => 'Details van de beurt';

  @override
  String get visitPickSomething => 'Vink minstens één ding aan dat is gedaan.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punten gelogd',
      one: '1 punt gelogd',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Totaalbedrag (optioneel)';

  @override
  String get visitUpdated => 'Beurt bijgewerkt';

  @override
  String get warnDaysBefore => 'Dagen vooraf';

  @override
  String warnKmBefore(String unit) {
    return '$unit vooraf';
  }

  @override
  String get whatWasDone => 'Wat is er gedaan';

  @override
  String get odometerPhotoHelper => 'Typ de stand die op je foto staat.';

  @override
  String get forumPulse => 'Pulse';

  @override
  String get forumHubs => 'Hubs';

  @override
  String get pulseFilterAll => 'Alles';

  @override
  String get pulseFilterMyBikes => 'Mijn motoren';

  @override
  String get pulseFilterHelp => 'Hulp & fixes';

  @override
  String get pulseFilterDiy => 'DIY-gidsen';

  @override
  String get pulseFilterMostVoted => 'Meeste stemmen';

  @override
  String get pulseFilterSaved => 'Opgeslagen';

  @override
  String get pulseEmptyTitle => 'Stil aan je pitmuur';

  @override
  String get pulseEmptyBody =>
      'Volg een paar hubs of zet je motor in Garage, dan verschijnen de nieuwste discussies hier.';

  @override
  String get pulseExploreHubs => 'Hubs ontdekken';

  @override
  String get pulseNoPostsYet =>
      'Nog geen discussies in jouw hubs. Begin er een!';

  @override
  String get pulseNoMatches => 'Nog geen posts bij dit filter.';

  @override
  String get pulseNoSaved =>
      'Tik bij een post op de bladwijzer om hem hier te bewaren.';

  @override
  String get savePost => 'Post opslaan';

  @override
  String get unsavePost => 'Uit opgeslagen halen';

  @override
  String get searchForumsHint => 'Zoek forums, merken, rijders';

  @override
  String get startDiscussion => 'Discussie starten';

  @override
  String get createRiderClub => 'Club maken';

  @override
  String get yourGarageHubs => 'Jouw garage';

  @override
  String get garageHubEmpty =>
      'Zet je motor in Garage voor discussies over storingen en tuning, alleen voor eigenaren.';

  @override
  String get openGarage => 'Garage openen';

  @override
  String get askOwners => 'Vraag het eigenaren';

  @override
  String get browseModelBoard => 'Board bekijken';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count topics',
      one: '1 topic',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Merkpaddocks';

  @override
  String get openPaddock => 'Paddock openen';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rijders',
      one: '1 rijder',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Themaboards';

  @override
  String get communityClubs => 'Rijdersclubs';

  @override
  String get clubMaintainerBadge => 'Moderator';

  @override
  String get boardWrenchBench => 'De Werkbank';

  @override
  String get boardWrenchBenchBlurb => 'Onderhoud, beurten, zelf repareren';

  @override
  String get boardSparkPlug => 'Bougiehoek';

  @override
  String get boardSparkPlugBlurb => 'Elektra, accu, ECU-tuning';

  @override
  String get boardApexLab => 'Apexlab';

  @override
  String get boardApexLabBlurb => 'Rijvaardigheid, circuitdagen, bochtenwerk';

  @override
  String get boardTwoStroke => 'Tweetaktrook';

  @override
  String get boardTwoStrokeBlurb =>
      'Klassieke tweetakten, carburateurs, mengsmering';

  @override
  String get boardEngineRebuild => 'Blokrevisie';

  @override
  String get boardEngineRebuildBlurb =>
      'Kop en cilinder, onderblok, machinaal werk';

  @override
  String get boardOilReviews => 'Oliereviews';

  @override
  String get boardOilReviewsBlurb =>
      'Motorolie, viscositeit, verversingsintervallen';

  @override
  String get boardDirtTrails => 'Zand & paden';

  @override
  String get boardDirtTrailsBlurb => 'Offroadmotoren en onverharde routes';

  @override
  String get boardMileageLab => 'Verbruikslab';

  @override
  String get boardMileageLabBlurb => 'Zuinig rijden: tips en echte cijfers';

  @override
  String openBrandForumNamed(String brand) {
    return 'Open het merkforum van \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Soort post';

  @override
  String get forumPostTypeTroubleshoot => 'Storing';

  @override
  String get forumPostTypeDiyGuide => 'DIY-gids';

  @override
  String get forumPostTypeGearReview => 'Uitrustingsreview';

  @override
  String get forumPostTypeGeneral => 'Algemeen';

  @override
  String get forumTagSolved => 'Opgelost';

  @override
  String get forumTagHelpNeeded => 'Hulp nodig';

  @override
  String get forumTagGuide => 'Gids';

  @override
  String get forumTagGear => 'Uitrusting';

  @override
  String get forumAttachMyBike => 'Mijn motor bij deze post tonen';

  @override
  String get forumNoBikeToAttach =>
      'Zet een motor in Garage om die bij je posts te tonen.';

  @override
  String get forumAttachmentRide => 'Ritoverzicht';

  @override
  String get forumAttachmentMaintenance => 'Onderhoudslog';

  @override
  String get forumRemoveAttachment => 'Bijlage verwijderen';

  @override
  String attachmentSharedFrom(String name) {
    return 'Gedeeld uit het eigen log van $name.';
  }

  @override
  String get forumAcceptedSolution => 'Geaccepteerde oplossing';

  @override
  String get forumAcceptSolution => 'Accepteren als oplossing';

  @override
  String get forumUnacceptSolution => 'Niet meer als oplossing';

  @override
  String get forumMarkSolved => 'Markeer als opgelost';

  @override
  String get forumReopen => 'Heropenen';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Kan de oplossing niet bijwerken: $e';
  }

  @override
  String get shareToForum => 'Delen op forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Rit op $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Foto\'s toevoegen ($count/$max)';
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
    return 'Kan foto(\'s) niet uploaden: $e';
  }

  @override
  String get chatTyping => 'typt…';

  @override
  String get signOutFailed => 'Uitloggen is mislukt. Probeer het opnieuw.';

  @override
  String get deleteAccountFailed =>
      'Kan je account niet verwijderen. Probeer het opnieuw.';

  @override
  String get deleteAccountOffline =>
      'Geen verbinding. Controleer je internet en probeer het opnieuw.';

  @override
  String get updateRequiredTitle => 'Update nodig';

  @override
  String get updateRequiredBody =>
      'Deze versie van ThrottleIQ werkt niet meer met de server. Installeer de nieuwste versie om de app te blijven gebruiken.';

  @override
  String get updateRequiredAction => 'Nieuwste versie ophalen';

  @override
  String get updateRequiredPlayAction => 'Updaten via Google Play';

  @override
  String get updateRequiredExportRides => 'Mijn ritten exporteren';

  @override
  String get updateRequiredNoRidesToExport =>
      'Er staan geen ritten op deze telefoon om te exporteren.';

  @override
  String get sideloadBlockedTitle => 'Installeer ThrottleIQ via Google Play';

  @override
  String get sideloadBlockedBody =>
      'Deze kopie van ThrottleIQ is niet via Google Play geïnstalleerd (bijvoorbeeld een APK die je hebt gedownload of zelf gebouwd) en kan daarom geen verbinding maken met de server. Installeer de app via Google Play, of kijk rond in de demomodus.';

  @override
  String get sideloadBlockedPlayAction => 'Play Store openen';

  @override
  String get sideloadBlockedTesting =>
      'Geen Google Play op je toestel? Stuur ons een WhatsApp-bericht (01327045005) voor hulp.';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsApp-bericht sturen';

  @override
  String get sideloadBlockedDemoAction => 'Demomodus proberen';

  @override
  String get reauthRequiredTitle => 'Bevestig dat jij het bent';

  @override
  String get reauthRequiredBody =>
      'Voor je veiligheid: bevestig je wachtwoord om je account te verwijderen.';

  @override
  String get reauthWrongPassword => 'Dat wachtwoord klopt niet.';

  @override
  String get reauthFailed =>
      'Kan je identiteit niet bevestigen. Account niet verwijderd.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Ook verwijderen (optioneel):';

  @override
  String get archiveOptSharedRides => 'Gedeelde ritten';

  @override
  String get archiveOptSharedRidesHint =>
      'Haalt de ritten van deze motor uit de communityfeed.';

  @override
  String get archiveOptMiles => 'Berekende kilometers';

  @override
  String get archiveOptMilesHint =>
      'Zet de afstand en het aantal ritten van deze motor op nul. De ritten blijven in je geschiedenis.';

  @override
  String get archiveOptServiceLogs => 'Onderhoudslogs';

  @override
  String get archiveOptServiceLogsHint =>
      'Verwijdert de onderhoudshistorie van deze motor.';

  @override
  String get archiveOptPhotos => 'Foto\'s';

  @override
  String get archiveOptPhotosHint =>
      'Verwijdert de foto van de motor en de onderhoudsbonnen.';

  @override
  String get archiveBikeConfirm => 'Motor archiveren';

  @override
  String get bikeArchivedTitle => 'Motor gearchiveerd';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike is gearchiveerd. Op $date, over drie maanden, worden de motor en al zijn ritten en logs definitief verwijderd. Tot dan kun je de motor terugzetten, een kopie van de gegevens downloaden of hem nu verwijderen.';
  }

  @override
  String get downloadLocalCopy => 'Lokale kopie downloaden';

  @override
  String get deleteNowAction => 'Nu verwijderen';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days dagen',
      one: '1 dag',
      zero: 'minder dan een dag',
    );
    return 'Wordt verwijderd over $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Kan niet exporteren: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Kan de gedeelde ritten niet verwijderen, dus de motor is niet gearchiveerd. Controleer je verbinding en probeer het opnieuw.';

  @override
  String get badgeHowToEarn => 'Zo verdien je hem';

  @override
  String badgeEarnedOn(String date) {
    return 'Verdiend op $date';
  }

  @override
  String get badgeEarnedStatus => 'Verdiend';

  @override
  String get badgeLockedStatus => 'Vergrendeld';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'nog $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Delen';

  @override
  String badgeShareText(String badge) {
    return 'Ik heb de badge $badge verdiend op ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Tik voor details';

  @override
  String tourStepCounter(int current, int total) {
    return 'Stap $current van $total';
  }

  @override
  String get tourBack => 'Terug';

  @override
  String get tourNext => 'Volgende';

  @override
  String get tourFinish => 'Rijden maar';

  @override
  String get tourShowMeLive => 'Laat het scherm zien';

  @override
  String get tourRecordTitle => 'Klaar voor de start';

  @override
  String get tourRecordSubtitle =>
      'De tab Opnemen is je thuisbasis: kies een motor, kies hoe je rijdt en ga.';

  @override
  String get tourRecordBikeTitle => 'Je actieve motor';

  @override
  String get tourRecordBikeBody =>
      'Deze rit telt mee voor de motor op de kaart bovenaan. Tik erop om van motor te wisselen.';

  @override
  String get tourRecordModeTitle => 'Solo of groep';

  @override
  String get tourRecordModeBody =>
      'Rij solo, of start een groepsrit en nodig vrienden uit of deel een code.';

  @override
  String get tourRecordStartTitle => 'Vasthouden om te starten';

  @override
  String get tourRecordStartBody =>
      'Houd de startring ingedrukt, dan start een rit nooit door een verkeerde tik.';

  @override
  String get tourCockpitTitle => 'Je live cockpit';

  @override
  String get tourCockpitSubtitle =>
      'Zodra je start, krijg je een cockpit op je scherm die je in één oogopslag leest.';

  @override
  String get tourCockpitLocation => 'Opnemen › Rit starten';

  @override
  String get tourCockpitGaugesTitle => 'Snelheid in één oogopslag';

  @override
  String get tourCockpitGaugesBody =>
      'Grote live snelheid, afstand en gemiddelde, leesbaar vanaf je stuurhouder. Pauzeer, hervat of stop wanneer je wilt.';

  @override
  String get tourCockpitShareTitle => 'Deel je live locatie';

  @override
  String get tourCockpitShareBody =>
      'Stuur je familie een live link zodat ze je rit kunnen volgen. Het delen stopt als de rit eindigt.';

  @override
  String get tourCockpitSafetyTitle => 'Waarschuwingen onderweg';

  @override
  String get tourCockpitSafetyBody =>
      'Krijg een waarschuwing bij te hard rijden, hard remmen en vermoeidheid. ThrottleIQ detecteert nog geen crashes en neemt voor jou nog met niemand contact op.';

  @override
  String get tourAutoTitle => 'Autotracking';

  @override
  String get tourAutoSubtitle =>
      'Vergeten te starten? ThrottleIQ kan je ritten opmerken en voor je loggen.';

  @override
  String get tourAutoLocation => 'Garage › Instellingen';

  @override
  String get tourAutoDetectTitle => 'Eén keer aanzetten';

  @override
  String get tourAutoDetectBody =>
      'Zet \"Ritten automatisch herkennen\" aan in Instellingen, dan start de opname vanzelf als je wegrijdt.';

  @override
  String get tourAutoFilterTitle => 'Slaat korte ritjes over';

  @override
  String get tourAutoFilterBody =>
      'Wandelingen en heel korte ritjes worden overgeslagen. Een bus- of autorit kan toch worden opgenomen: verwijder die, dan gaat de afstand van je motor af.';

  @override
  String get tourAutoHistoryTitle => 'Herkende ritten nakijken';

  @override
  String get tourAutoHistoryBody =>
      'Herkende ritten staan in je lijst Ritten. Open er een om hem te controleren of te verwijderen.';

  @override
  String get tourRidesTitle => 'Jouw ritten in cijfers';

  @override
  String get tourRidesSubtitle =>
      'De tab Ritten maakt van elke rit trends, een score en badges.';

  @override
  String get tourRidesScoreTitle => 'Score en rang';

  @override
  String get tourRidesScoreBody =>
      'Je score laat zien hoe soepel je rijdt. Je rang groeit met de afstand die je aflegt.';

  @override
  String get tourRidesChartsTitle => 'Trendgrafieken';

  @override
  String get tourRidesChartsBody =>
      'Open de tab Analyse voor afstand en snelheid door de tijd. Open bij Geschiedenis \"Alle ritten\" om ze te sorteren en het overzicht van elke rit te zien.';

  @override
  String get tourRidesBadgesTitle => 'Badges';

  @override
  String get tourRidesBadgesBody =>
      'Tik op je foto naast Jouw reis om je profiel te openen. Daar staan je badges; tik op een badge om te zien hoe je hem verdient.';

  @override
  String get tourGarageTitle => 'Jouw garage';

  @override
  String get tourGarageSubtitle =>
      'Al je motoren, elk met eigen ritten, afstand en onderhoudshistorie.';

  @override
  String get tourGarageActiveTitle => 'Kies de actieve motor';

  @override
  String get tourGarageActiveBody =>
      'Nieuwe ritten en kilometers gaan naar de actieve motor. Wissel wanneer je wilt.';

  @override
  String get tourGarageDetailTitle => 'De pagina van je motor';

  @override
  String get tourGarageDetailBody =>
      'Tik op een motor om de onderhoudspagina te openen: punten, brandstof en ritten. Bewerk foto en specs via het menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Oude motoren archiveren';

  @override
  String get tourGarageArchiveBody =>
      'Motor verkocht? Archiveer hem. Hij blijft 90 dagen bij Gearchiveerde motoren staan, en tot die tijd kun je hem terugzetten.';

  @override
  String get tourMaintenanceTitle => 'Onderhoud op tijd';

  @override
  String get tourMaintenanceSubtitle =>
      'Onderhoudsherinneringen op basis van de kilometers die je echt rijdt.';

  @override
  String get tourMaintenanceLocation => 'Garage › Onderhoud';

  @override
  String get tourMaintenanceDueTitle => 'Zie meteen wat er moet gebeuren';

  @override
  String get tourMaintenanceDueBody =>
      'Olie, ketting, remmen en meer, elk met een gekleurde aftelling tot het volgende onderhoud.';

  @override
  String get tourMaintenanceOdoTitle => 'Werk de km-stand bij';

  @override
  String get tourMaintenanceOdoBody =>
      'Vul af en toe de echte kilometerstand van je motor in, dan blijven alle aftellingen kloppen.';

  @override
  String get tourMaintenanceLogTitle => 'Log een beurt';

  @override
  String get tourMaintenanceLogBody =>
      'Leg vast wat er is gedaan en het aftellen begint opnieuw.';

  @override
  String get tourPlacesTitle => 'Plekken voor rijders';

  @override
  String get tourPlacesSubtitle =>
      'Brandstof, werkplaatsen, onderdelen en ontmoetingsplekken bij jou in de buurt, op een kaart of in een lijst.';

  @override
  String get tourPlacesMapTitle => 'Kaart en filters';

  @override
  String get tourPlacesMapBody =>
      'Filter op categorie, wissel tussen kaart en lijst en krijg een route naar elke plek.';

  @override
  String get tourPlacesSavedTitle => 'Opgeslagen plekken';

  @override
  String get tourPlacesSavedBody =>
      'Tik op Opgeslagen, naast Alles, om de plekken te zien die je hebt bewaard. Ze werken offline.';

  @override
  String get tourPlacesAddTitle => 'Voeg een plek toe';

  @override
  String get tourPlacesAddBody =>
      'Ken je een goede monteur? Voeg hem toe en beoordeel plekken om andere rijders te helpen.';

  @override
  String get tourSocialTitle => 'Samen rijden';

  @override
  String get tourSocialSubtitle =>
      'Deel ritten, vind rijders en praat over motoren, allemaal op één plek.';

  @override
  String get tourSocialFeedTitle => 'Rittenfeed en mensen';

  @override
  String get tourSocialFeedBody =>
      'Bekijk gedeelde ritten, vind rijders om te volgen en stuur ze direct een bericht.';

  @override
  String get tourSocialForumsTitle => 'Forums';

  @override
  String get tourSocialForumsBody =>
      'Forums per model voor mods, problemen en treffens.';

  @override
  String get tourSocialGroupTitle => 'Groepsritten';

  @override
  String get tourSocialGroupBody =>
      'Rij als groep op een live kaart, met push-to-talk naar iedereen.';

  @override
  String get tourProfileTitle => 'Je rijdersprofiel';

  @override
  String get tourProfileSubtitle =>
      'Je openbare pagina: statistieken, garage, volgers en wie jij volgt.';

  @override
  String get tourProfileLocation => 'Garage › Profiel bekijken';

  @override
  String get tourProfileQrTitle => 'Volgen via QR';

  @override
  String get tourProfileQrBody =>
      'Laat je QR-code zien, dan volgt een motormaat je met één scan. Of scan die van hem of haar.';

  @override
  String get tourProfilePrivacyTitle => 'Jij kiest wie wat ziet';

  @override
  String get tourProfilePrivacyBody =>
      'Bepaal onder Profiel bewerken wie je profiel en je motoren kan zien.';

  @override
  String get tourProfileSafeQrTitle => 'Medische SafeQR-kaart';

  @override
  String get tourProfileSafeQrBody =>
      'Maak in Instellingen een scanbare kaart met je bloedgroep en noodcontacten voor hulpverleners.';

  @override
  String get tourForumsFindTitle => 'Vind het forum van je motor';

  @override
  String get tourForumsFindBody =>
      'Recente posts staan bovenaan. Scrol een stukje voor het forum van je motor, Merken en themaboards, of zoek op motor of onderwerp.';

  @override
  String get tourForumsAskTitle => 'Vraag en antwoord';

  @override
  String get tourForumsAskBody =>
      'Tik op Plaatsen om een probleem voor te leggen of een DIY-gids of uitrustingsreview te delen. Het antwoord dat het probleem oploste, wordt gemarkeerd als oplossing.';

  @override
  String get tourForumsBikeTitle => 'Laat je motor zien';

  @override
  String get tourForumsBikeBody =>
      'Voeg je motor of een onderhoudslog toe aan een post, dan weten anderen precies waar je op rijdt.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Al je motoren, elk met eigen kilometerstand en onderhoudshistorie.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Onderhoud opent bij de actieve motor. Wissel wanneer je wilt.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Tik op een motor om de onderhoudspagina te openen: punten en brandstof. Bewerk foto en specs via het menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Je openbare pagina: statistieken en garage.';

  @override
  String get fuelTitle => 'Brandstof';

  @override
  String get fuelLogTitle => 'Tanklog';

  @override
  String get fuelAddTitle => 'Tankbeurt loggen';

  @override
  String get fuelEditTitle => 'Tankbeurt bewerken';

  @override
  String get fuelLitersLabel => 'Liter';

  @override
  String get fuelGallonsLabel => 'Gallons';

  @override
  String get fuelKmAgoLabel => 'Hoeveel km geleden getankt? (optioneel)';

  @override
  String get fuelMilesAgoLabel => 'Hoeveel mijl geleden getankt? (optioneel)';

  @override
  String get fuelKmAgoHint =>
      'Vergeten te loggen? Vul in hoeveel km je sindsdien hebt gereden, dan wordt de kilometerstand teruggerekend.';

  @override
  String get fuelMilesAgoHint =>
      'Vergeten te loggen? Vul in hoeveel mijl je sindsdien hebt gereden, dan wordt de kilometerstand teruggerekend.';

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
    return '$item over $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item $when te laat';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item nu nodig';
  }

  @override
  String get widgetServiceFallback => 'Onderhoud';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dagen',
      one: '1 dag',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Nog geen data';

  @override
  String get widgetNoServiceData => 'Nog geen onderhoudsdata';

  @override
  String get widgetNoBike => 'Nog geen motor';

  @override
  String get widgetNoFuelData => 'Nog niet getankt';

  @override
  String widgetStreakDays(int count) {
    return '$count d op rij';
  }

  @override
  String get fuelTotalCostLabel => 'Totaal betaald';

  @override
  String get fuelPricePerLiterLabel => 'Prijs per liter';

  @override
  String get fuelPriceHint =>
      'Vul twee van de drie in: liters, totaal betaald en prijs per liter. De derde wordt berekend.';

  @override
  String get fuelPriceHintGallons =>
      'Vul twee van de drie in: gallons, totaal betaald en prijs per gallon. De derde wordt berekend.';

  @override
  String get fuelFullTankLabel => 'Volgetankt';

  @override
  String fuelFullTankHint(String unit) {
    return 'Nodig voor $unit. Zet uit als je niet hebt volgetankt.';
  }

  @override
  String get fuelStationLabel => 'Tankstation (optioneel)';

  @override
  String get fuelSave => 'Tankbeurt opslaan';

  @override
  String get fuelSaved => 'Tankbeurt opgeslagen';

  @override
  String get fuelUpdated => 'Tankbeurt bijgewerkt';

  @override
  String get fuelSaveFailed =>
      'Kan de tankbeurt niet opslaan. Probeer het opnieuw.';

  @override
  String get fuelDeleteTitle => 'Deze tankbeurt verwijderen?';

  @override
  String get fuelDeleteBody =>
      'De tankbeurt wordt verwijderd van deze telefoon en uit je back-up.';

  @override
  String get fuelDeleted => 'Tankbeurt verwijderd';

  @override
  String get fuelMoneyRequired => 'Vul het totaal of de prijs per liter in';

  @override
  String get fuelMoneyRequiredGallons =>
      'Vul het totaal of de prijs per gallon in';

  @override
  String get fuelOdometerBelowEarlier =>
      'Lager dan de kilometerstand van een eerdere tankbeurt';

  @override
  String get visitOdometerBelowEarlier =>
      'Lager dan de stand bij een eerdere beurt. Is de teller vervangen? Dan kun je gewoon opslaan.';

  @override
  String get fuelOdometerAboveLater =>
      'Hoger dan de kilometerstand van een latere tankbeurt';

  @override
  String get fuelEmptyTitle => 'Nog geen tankbeurten gelogd';

  @override
  String fuelEmptyBody(String unit) {
    return 'Log elke tankbeurt om je echte $unit en brandstofkosten te zien.';
  }

  @override
  String get fuelPartial => 'Deels';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'Gem. $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Laatste $unit';
  }

  @override
  String get fuelTotalSpent => 'Brandstofkosten';

  @override
  String get fuelTotalLiters => 'Liter';

  @override
  String fuelCostPerKm(String unit) {
    return 'Kosten per $unit';
  }

  @override
  String get fuelAvgPrice => 'Gem. prijs/L';

  @override
  String get fuelAvgPriceGallon => 'Gem. prijs/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tankbeurten',
      one: '1 tankbeurt',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit verschijnt na twee keer voltanken.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Nog geen tankbeurten. Log er een om $unit bij te houden.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Gem. $efficiency $unit · laatst getankt $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Laatst getankt $date';
  }

  @override
  String get archiveOptFuelLogs => 'Tanklogs';

  @override
  String get archiveOptFuelLogsHint =>
      'Verwijdert alle tankbeurten van deze motor.';

  @override
  String get chartFuelSpend => 'Brandstofkosten per maand';

  @override
  String get chartFuelEfficiency => 'Verbruik';

  @override
  String get chartFuelCostPerKm => 'Brandstofkosten per km';

  @override
  String get chartFuelGallons => 'Gallons per maand';

  @override
  String get chartFuelLiters => 'Liters per maand';

  @override
  String get fuelChartEmptyHint => 'Log tankbeurten om dit te zien';

  @override
  String get analyticsColMonth => 'Maand';

  @override
  String get analyticsColFillUps => 'Tankbeurten';

  @override
  String get analyticsColDistance => 'Afstand';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Je hoogste waarde was $value in $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count volle tanks',
      one: '1 volle tank',
    );
    return 'Gemiddeld $value over $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Log twee keer een volle tank om dit te meten.';

  @override
  String get oemGuideTitle => 'Zorg dat je ritten blijven lopen';

  @override
  String oemGuideIntro(String brand) {
    return 'Telefoons van $brand sluiten apps op de achtergrond om de accu te sparen, waardoor een rit te vroeg kan stoppen. Pas deze drie instellingen één keer aan.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Zet Automatisch starten (ook wel Auto-launch of Starten op achtergrond) aan voor ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Automatisch starten openen';

  @override
  String get oemGuideStepBattery =>
      'Zet bij de app-info van ThrottleIQ Batterij op \"Geen beperkingen\" of \"Achtergrondactiviteit toestaan\".';

  @override
  String get oemGuideStepLock =>
      'Vergrendel ThrottleIQ bij recente apps (houd de kaart ingedrukt of trek hem omlaag), zodat de app niet sluit als je ze wist.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Stap-voor-stapgids voor $brand-telefoons';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Stoppen ritten te vroeg op $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Telefoons van $brand kunnen ThrottleIQ tijdens een rit sluiten om de accu te sparen. Drie instellingen voorkomen dat, en het kost een minuut.';
  }

  @override
  String get oemGuideShowMe => 'Laat zien';

  @override
  String get oemGuideStepSleepingApps =>
      'Ga naar Batterij (Apparaatonderhoud) → Limieten voor achtergrondgebruik en haal ThrottleIQ uit Apps in slaapstand en Apps in diepe slaapstand.';

  @override
  String get oemGuideOpenBatterySettings => 'Accu-instellingen openen';

  @override
  String get oemGuideSettingsTitle => 'Stoppen ritten steeds?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Accu-instellingen waarmee telefoons van $brand blijven opnemen';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Sommige telefoons sluiten apps op de achtergrond om de accu te sparen, waardoor een rit te vroeg kan stoppen. Blijft dat gebeuren? Pas deze drie instellingen dan één keer aan.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Stap-voor-stapgidsen voor andere telefoons';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Accu-instellingen waarmee je telefoon blijft opnemen';

  @override
  String get yourThrottleIqSection => 'Jouw ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Houd alleen wat je gebruikt. Als je iets uitzet, verdwijnt het uit beeld en stopt het met gegevens verzamelen. Er wordt niets verwijderd, dus je kunt het altijd weer aanzetten.';

  @override
  String get communityFieldLabel => 'Community';

  @override
  String get communityFullLabel => 'Alles';

  @override
  String get communityFullDescription => 'Ritten, rijders & forums';

  @override
  String get communityForumsLabel => 'Alleen forums';

  @override
  String get communityForumsDescription => 'Geen feed of mensen';

  @override
  String get communityOffLabel => 'Uit';

  @override
  String get communityOffDescription => 'Geen community';

  @override
  String get placesModuleTitle => 'Plekken & routes';

  @override
  String get placesModuleSubtitle =>
      'Brandstof, monteurs, politiecontroles en opgeslagen routes';

  @override
  String get rideTrackingModuleTitle => 'Ritten bijhouden';

  @override
  String get rideTrackingModuleSubtitle =>
      'Opnemen, ritanalyse en automatische kilometerstand. Gebruikt je locatie.';

  @override
  String get moduleKeepOnAction => 'Aan laten';

  @override
  String get moduleTurnOffAction => 'Uitzetten';

  @override
  String get communityForumsOnlyWarningTitle => 'Ritten en rijders verbergen?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Je ziet geen ritten die anderen delen, je kunt niemand volgen of berichten sturen en je kunt geen groepsrit maken. Rijders op dezelfde wegen zijn vaak de eersten die waarschuwen voor een afgesloten weg.';

  @override
  String get communityOffWarningTitle => 'Community uitzetten?';

  @override
  String get communityOffWarningBody =>
      'Je bent dan ook de forums kwijt, waar eigenaren van precies jouw motor vragen beantwoorden en oplossingen delen. Wat je al hebt geplaatst, blijft staan.';

  @override
  String get placesOffWarningTitle => 'Plekken uitzetten?';

  @override
  String get placesOffWarningBody =>
      'Je ziet geen plekken van rijders of uit OpenStreetMap (tankstations, monteurs, politiecontroles, flitspalen) en ook je opgeslagen routes niet.';

  @override
  String get rideTrackingOffWarningTitle => 'Ritten bijhouden uitzetten?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ gebruikt je locatie dan niet meer. Ritten opnemen, analyse en ritherkenning gaan uit, en onderhoudsherinneringen werken alleen nog met de kilometerstanden die je zelf invult. Je eerdere ritten blijven bewaard.';

  @override
  String get rideTrackingOffDuringRide =>
      'Rond eerst je rit af voordat je ritten bijhouden uitzet.';

  @override
  String get modulesUpdatedSnack =>
      'Klaar. Je tabs tonen nu alleen wat je gebruikt.';

  @override
  String get simpleRidesWeekTitle => 'Laatste 7 dagen';

  @override
  String get simpleRidesListTitle => 'Jouw ritten';

  @override
  String get simpleRidesFuel => 'Brandstofkosten (schatting)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Gereden kilometers per dag, laatste 7 dagen: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Brandstof ongeveer $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours u $minutes min';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes min';
  }

  @override
  String get simpleRidesEmptyTitle => 'Nog geen ritten';

  @override
  String get simpleRidesEmptyBody =>
      'Start een rit, dan verschijnt die hier met afstand, tijd en brandstofkosten.';

  @override
  String get simpleRidesStartRide => 'START RIT';

  @override
  String get simpleRidesNoBikeTitle => 'Voeg eerst je motor toe';

  @override
  String get simpleRidesNoBikeBody =>
      'Ritten worden bij je motor opgeslagen, dus voeg die toe om te beginnen.';

  @override
  String get simpleRidesAddBike => 'Motor toevoegen';

  @override
  String get simpleRidesDistance => 'Afstand';

  @override
  String get simpleRidesTime => 'Tijd';

  @override
  String get simpleRidesTopSpeed => 'Topsnelheid';

  @override
  String get simpleRidesAvgSpeed => 'Gemiddelde snelheid';

  @override
  String get simpleRidesNotFound => 'Deze rit staat niet op deze telefoon.';

  @override
  String get simpleBikeChecksTitle => 'Onderhoud';

  @override
  String get simpleBikeCheckOk => 'Oké';

  @override
  String get simpleBikeCheckDone => 'Gedaan';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punten zijn in orde',
      one: '1 punt is in orde',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Nog geen punten ingesteld. Vertel ons wanneer alles voor het laatst is gedaan, dan herinneren we je eraan.';

  @override
  String get simpleBikeSetupAction => 'Onderhoud instellen';

  @override
  String get simpleBikeFuelTitle => 'Tankgeschiedenis';

  @override
  String get simpleBikeFuelEmpty => 'Nog geen tankbeurten.';

  @override
  String get simpleBikeAddFuel => 'Tankbeurt loggen';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'In de buurt zoeken';

  @override
  String get simpleBikeNearbyAction =>
      'Zoek tankstations en monteurs in de buurt';

  @override
  String get simpleBikeNearbyFuel => 'Tankstations';

  @override
  String get simpleBikeNearbyGarage => 'Monteurs';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Niets gevonden binnen $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit hiervandaan';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Voeg eerst je motor toe';

  @override
  String get simpleBikeNoBikeBody =>
      'Onderhoudspunten, brandstof en papieren verschijnen hier.';

  @override
  String get simpleBikeAddBike => 'Motor toevoegen';

  @override
  String get simpleModeTitle => 'Eenvoudige modus';

  @override
  String get simpleModeSubtitle =>
      'Alleen de basis: grote knoppen, duidelijke cijfers. Zet het uit wanneer je wilt en je hebt alles terug.';

  @override
  String get simpleModeOnTitle => 'Eenvoudige modus aanzetten?';

  @override
  String get simpleModeOnBody =>
      'Je ziet alleen de basis. Forums, chat, de rittenfeed, Plekken, routes en uitgebreide statistieken worden verborgen, niet verwijderd. Zet de modus uit in Instellingen wanneer je ze terug wilt.';

  @override
  String get simpleModeOnAction => 'Eenvoudig aanzetten';

  @override
  String get simpleModeNavHome => 'Home';

  @override
  String get simpleModeNavBike => 'Motor';

  @override
  String get simpleModeOffSnack => 'De volledige app is terug.';

  @override
  String get simpleModeCommunityPeople =>
      'In de eenvoudige modus blijft Mensen: vind rijders en volg ze. Forums, chat en de rittenfeed zijn verborgen.';

  @override
  String get simpleModeCommunityHidden =>
      'De community is verborgen in de eenvoudige modus.';

  @override
  String get simpleHomeOpenRide => 'Rit loopt: openen';

  @override
  String get simpleHomeNoBike =>
      'Voeg je motor toe om je ritten, brandstof en onderhoud op één plek te zien.';

  @override
  String get simpleHomeNoFuel =>
      'Nog geen tankbeurt gelogd. Log de volgende om te zien wat je uitgeeft en wat je verbruikt.';

  @override
  String get simpleHomeThisMonth => 'Deze maand';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit gereden';
  }

  @override
  String get simpleHomeFuelSpent => 'aan brandstof';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Verbruik $kmpl $unit · goed';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Verbruik $kmpl $unit · oké';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Verbruik $kmpl $unit · minder zuinig dan normaal';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Normaal: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Verbruik: nog niet genoeg data. Tank twee keer vol om het te zien.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Verbruik $kmpl $unit · nog één volle tank om het te beoordelen';
  }

  @override
  String get simpleHomeHelp => 'Noodgeval';

  @override
  String get simpleHomeHelpTitle => 'Noodgeval';

  @override
  String get simpleHomeHelpBody =>
      'Bel een familiecontact, of stuur een sms met waar je bent. Er wordt niets verstuurd tot je in je berichtenapp op verzenden tikt.';

  @override
  String get simpleHomeSendLocation => 'Mijn locatie sturen';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Ik heb hulp nodig. Ik ben hier: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Kan je locatie niet bepalen. Controleer of locatie aanstaat en probeer het opnieuw.';

  @override
  String get simpleHomeSmsFailed => 'Kan je berichtenapp niet openen.';

  @override
  String get simpleHomeNoContacts =>
      'Je hebt nog geen familiecontact toegevoegd.';

  @override
  String get simpleHomeAddContact => 'Familiecontact toevoegen';

  @override
  String get simpleHomeContactsFailed =>
      'Kan je familiecontacten niet laden. Controleer je internet en probeer het opnieuw.';

  @override
  String get manualOdometerHint =>
      'Je ritten worden niet bijgehouden, dus werk dit af en toe bij om je onderhoudsherinneringen kloppend te houden.';

  @override
  String get phonePlacementLabel => 'Telefoon';

  @override
  String get phonePlacementMount => 'In houder';

  @override
  String get phonePlacementPocket => 'In zak';

  @override
  String get phonePlacementBag => 'In tas';

  @override
  String get phonePlacementHint =>
      'Helpt de app een val van een hobbel te onderscheiden.';

  @override
  String impactQuestionTitle(String time) {
    return 'Mogelijke val om $time';
  }

  @override
  String get impactQuestionBody =>
      'Je telefoon voelde een harde klap en bewoog daarna niet meer. Ben je gevallen?';

  @override
  String get impactAnswerYes => 'Ja, ik ben gevallen';

  @override
  String get impactAnswerPhoneFell => 'Nee, mijn telefoon viel';

  @override
  String get impactAnswerBump => 'Nee, gewoon een hobbel';

  @override
  String get impactAnswerJump => 'Nee, een sprong of landing';

  @override
  String get rideTerrainOffRoad => 'Offroad';

  @override
  String get rideTerrainTooltip =>
      'Offroadmodus: landingen na een sprong tellen niet als val';

  @override
  String get impactAnswerHardStop => 'Nee, ik remde hard';

  @override
  String get impactAnswerUnsure => 'Weet ik niet';

  @override
  String get impactFollowUpTitle =>
      'Fijn dat je oké bent. Met twee korte vragen leert de app bij:';

  @override
  String get impactSeverityLabel => 'Hoe erg was het?';

  @override
  String get impactSeverityNone => 'Geen letsel';

  @override
  String get impactSeverityMinor => 'Licht letsel';

  @override
  String get impactSeverityMedical => 'Medische hulp nodig';

  @override
  String get impactSurfaceLabel => 'Wegdek';

  @override
  String get surfacePaved => 'Verhard';

  @override
  String get surfaceBroken => 'Kapotte weg';

  @override
  String get surfaceDirt => 'Onverhard';

  @override
  String get surfaceGravel => 'Grind';

  @override
  String get surfaceWet => 'Nat';

  @override
  String get surfaceRailCrossing => 'Spoorwegovergang';

  @override
  String get surfaceSpeedBump => 'Drempel';

  @override
  String get impactSaveAnswer => 'Opslaan';

  @override
  String get impactThanks => 'Bedankt, daar hebben we wat aan.';

  @override
  String get reportCrashAction => 'Crash of val melden';

  @override
  String get reportCrashTitle => 'Wanneer gebeurde het?';

  @override
  String get reportCrashBody =>
      'Schuif naar het moment dat je viel. Zo leert de app van de vallen die hij heeft gemist.';

  @override
  String get reportCrashSaved => 'Gemeld. Bedankt.';

  @override
  String get crashResearchTitle => 'Help crashdetectie verbeteren';

  @override
  String get crashResearchDesc =>
      'Deelt je antwoorden over vallen en de sensormetingen eromheen, zonder je naam of exacte locatie (alleen een gebied van ~1 km). Staat standaard uit.';

  @override
  String get editRide => 'Rit bewerken';

  @override
  String get seeMore => 'Meer zien';

  @override
  String get deleteRide => 'Rit verwijderen';

  @override
  String get deleteSharedPostBody =>
      'Dit verwijdert alleen de gedeelde post. Je ritgegevens blijven in je geschiedenis.\n\nWil je alles van deze rit verwijderen? Ga naar Ritten → Geschiedenis → die rit → Verwijderen.';

  @override
  String get deleteRideConfirmTitle => 'Deze rit verwijderen?';

  @override
  String get deleteRideConfirmBody =>
      'Dit verwijdert de rit, de route en de statistieken definitief uit je geschiedenis. Een eventuele gedeelde post verdwijnt ook. Dit kun je niet ongedaan maken.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Kan wijzigingen niet opslaan: $e';
  }

  @override
  String get rideActionsTooltip => 'Ritacties';

  @override
  String get copCheckpointHere => 'Politiecontrole hier';

  @override
  String get parkingPinHere => 'Parkeerpin';

  @override
  String get batterySaver => 'Accubesparing';

  @override
  String get minimizeRide => 'Minimaliseren';

  @override
  String get checkpointExpiresInDay => 'Verloopt over 24 u';

  @override
  String get checkpointPermanent => 'Permanent';

  @override
  String get checkpointSaved => 'Politiecontrole opgeslagen';

  @override
  String get checkpointSaveFailed => 'Kan politiecontrole niet opslaan';

  @override
  String get noGpsFixYet => 'Nog geen GPS-signaal';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Rit wordt opgenomen · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Rit gepauzeerd · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Route naar motor';

  @override
  String placeReportedAt(String time) {
    return 'Gemeld $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'verloopt over $hours u';
  }

  @override
  String get placeReportExpired => 'verlopen';

  @override
  String get placesCacheTitle => 'Offline plekken';

  @override
  String get placesCacheSubtitle =>
      'Tankstations, werkplaatsen en andere plekken die van je ritten op deze telefoon zijn opgeslagen, zodat ze zonder internet laden.';

  @override
  String get placesCacheClear => 'Wissen';

  @override
  String get placesCacheCleared => 'Opgeslagen plekken gewist';

  @override
  String get placesCacheClearFailed => 'Kan opgeslagen plekken niet wissen';

  @override
  String get forumShare => 'Delen';

  @override
  String get forumShareToGroupsTitle => 'Delen in groepen';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Elke post verschijnt in Alle rijders. Je kunt ook maximaal $max groepen kiezen.';
  }

  @override
  String get allRidersGroup => 'Alle rijders';

  @override
  String get allRidersGroupSubtitle => 'Alle posts uit alle groepen';

  @override
  String get noticeBoard => 'ThrottleIQ-prikbord';

  @override
  String get noticeBoardSubtitle => 'Officiële updates van het ThrottleIQ-team';

  @override
  String get pinnedNotice => 'Vastgezette mededeling';

  @override
  String get waitingToUpload => 'Wacht op upload';

  @override
  String get forumShareYourGroups => 'Jouw groepen';

  @override
  String forumShareCount(int count, int max) {
    return '$count van $max groepen';
  }

  @override
  String get advancedSettingsTitle => 'Geavanceerd';

  @override
  String get advancedSettingsSubtitle =>
      'App-onderdelen, offline gegevens, onderzoek en de Indriyo-spiegel';

  @override
  String get indriyoSection => 'Indriyo-spiegel';

  @override
  String get indriyoDescription =>
      'Koppel de Indriyo-achtercamera en zie tijdens het rijden een achteruitkijkspiegel op je scherm. Hij geeft geen waarschuwingen.';

  @override
  String get indriyoEnableTitle => 'Indriyo gebruiken';

  @override
  String get indriyoEnableSubtitle =>
      'Voegt een spiegelknop toe aan het ritscherm';

  @override
  String get indriyoPairingSteps =>
      '1. Zet de Indriyo-camera aan.\n2. Maak in de wifi-instellingen van je telefoon verbinding met de wifi van de camera.\n3. Tik op Verbinding testen.';

  @override
  String get indriyoStreamUrlLabel => 'Streamadres van de camera';

  @override
  String get indriyoTestConnection => 'Verbinding testen';

  @override
  String get indriyoTesting => 'Testen…';

  @override
  String get indriyoConnected => 'Camera gevonden. Indriyo is gekoppeld.';

  @override
  String get indriyoNotConnected =>
      'Kan de camera niet bereiken. Controleer of je met de wifi van de camera verbonden bent en of het adres klopt.';

  @override
  String get indriyoInvalidUrl =>
      'Vul een adres in dat begint met http:// of https://';

  @override
  String get indriyoSimulationTitle => 'Demomodus';

  @override
  String get indriyoSimulationSubtitle =>
      'Toont verzonnen verkeer en waarschuwingen in plaats van de camera. Alleen om de spiegel uit te proberen.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Brandstofkosten per mijl';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Je kunt maximaal $max noodcontacten toevoegen. Verwijder er een om een ander toe te voegen.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, live groepsrit, $count onderweg. Openen';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Meedoen met de rit van $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Als je meedoet, deel je je live locatie met $name en iedereen in deze rit zolang de groepskaart open is. Doe alleen mee met rijders die je kent. Je eigen rit wordt dan ook opgenomen.';
  }

  @override
  String get groupRideShareLocationTitle => 'Je live locatie delen?';

  @override
  String get groupRideShareLocationBody =>
      'Iedereen in deze rit, ook de organisator, ziet waar je bent zolang deze kaart open is. Als je niet deelt, kun je de groep nog steeds zien.';

  @override
  String get groupRideNotSharingLocation =>
      'Je deelt je locatie niet, dus de groep ziet jou niet. Jij ziet de groep nog wel.';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name volgen?';
  }

  @override
  String get followLinkConfirmBody =>
      'Volg alleen rijders die je kent. Als ze jou terugvolgen, kunnen ze de ritten en profielgegevens zien die je met wederzijdse volgers deelt.';

  @override
  String get followLinkUnavailable =>
      'Kan het profiel van deze rijder niet laden, dus er is niemand gevolgd. Controleer je verbinding of zoek de rijder via Zoeken.';

  @override
  String get maintRecordsTitle => 'Historie, kosten & papieren';

  @override
  String get themeSection => 'Thema';

  @override
  String get themeDescription =>
      'Kleuren, lettertype en hoeken voor de hele app.';

  @override
  String get themeDarkClassicLabel => 'Klassiek donker';

  @override
  String get themeNeoWhiteLabel => 'Neo wit';

  @override
  String get themeNeoDarkLabel => 'Neo donker';

  @override
  String get themeRetroWhiteLabel => 'Retro wit';

  @override
  String get themeWhiteEditorialLabel => 'Magazine wit';

  @override
  String get batchExportTitle => 'Ritten in bulk exporteren';

  @override
  String get batchExportSubtitle =>
      'Veel ritten als één GPX + één JSON, voor spreadsheets of AI';

  @override
  String get batchExportAllBikes => 'Alle motoren';

  @override
  String get batchExportAnyDate => 'Elke datum';

  @override
  String get batchExportMinKm => 'Min. km';

  @override
  String get batchExportMaxKm => 'Max. km';

  @override
  String get batchExportAction => 'Exporteren';

  @override
  String get batchExportNoRides => 'Geen afgeronde ritten bij deze filters';

  @override
  String get forumsFeedEmpty =>
      'Nog geen posts. Tik op Plaatsen om te beginnen!';

  @override
  String get boardBrands => 'Merken';

  @override
  String get forumPostButton => 'Plaatsen';

  @override
  String get forumPostTypeOthers => 'Overig';

  @override
  String get forumTopicSearchHint => 'Zoek onderwerpen, bijv. Yamaha of olie';

  @override
  String get forumSuggested => 'Voorgesteld';

  @override
  String get forumEveryPostInFeed =>
      'Elke post staat in de forumfeed, met of zonder onderwerp.';

  @override
  String forumTopicsLabel(int max) {
    return 'Onderwerpen (max. $max)';
  }

  @override
  String get goalsTitle => 'Wat wil je met ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Kies wat je nodig hebt. De rest kun je later aanzetten.';

  @override
  String get goalTracking => 'Mijn ritten bijhouden';

  @override
  String get goalTrackingDesc =>
      'Ritten automatisch opnemen, ritstatistieken en tips om beter te rijden';

  @override
  String get goalMaintenance => 'Onderhoud & rijkosten';

  @override
  String get goalMaintenanceDesc =>
      'Onderhoudsherinneringen, brandstof en kosten per dag';

  @override
  String get goalFamily => 'Ritten live delen met familie';

  @override
  String get goalFamilyDesc =>
      'Stel een wachtwoord in bij Instellingen > Geavanceerd voor een link die laat zien waar je bent';

  @override
  String get goalConnect => 'Contact met rijders';

  @override
  String get goalConnectDesc => 'Rittenfeed, chat en groepsritten';

  @override
  String get goalHelp => 'Hulp bij motorproblemen';

  @override
  String get goalHelpDesc => 'Vraag en antwoord op de forums';

  @override
  String get goalLocal => 'Werkplaatsen & tankstations beoordelen';

  @override
  String get goalLocalDesc => 'Bekijk en beoordeel plekken in de buurt';

  @override
  String get goalAlwaysIncluded => 'Altijd inbegrepen';

  @override
  String get goalsFootnote =>
      'Er wordt niets verwijderd. Je kunt dit altijd wijzigen in Instellingen → Geavanceerd.';

  @override
  String get goalsContinue => 'Doorgaan';

  @override
  String get goalsContinueMaintenanceOnly => 'Doorgaan met alleen onderhoud';

  @override
  String get offerTitle1 => 'Wil je meer uit ThrottleIQ halen?';

  @override
  String get offerTitle2 => 'Nog steeds met lichte bepakking?';

  @override
  String get offerBody =>
      'Deze onderdelen staan uit. Vink aan wat je wilt aanzetten.';

  @override
  String get offerTurnOn => 'Aanzetten';

  @override
  String get offerNotNow => 'Niet nu';

  @override
  String get offerRemindWeek => 'Herinner me over een week';

  @override
  String get offerDontAskAgain => 'Niet meer vragen';

  @override
  String odometerCheckQuestion(String reading) {
    return 'Klopt $reading nog?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Inclusief $delta van automatisch herkende ritten sinds de laatste controle';
  }

  @override
  String get odometerCheckPromptHint =>
      'Bevestig de stand van je motor, dan blijven de aftellingen voor onderhoud kloppen.';

  @override
  String get odometerCheckYesRight => 'Ja, klopt';

  @override
  String get odometerCheckFixIt => 'Corrigeren';

  @override
  String get odometerCheckNotNow => 'Niet nu';

  @override
  String get odometerConfirmedToast => 'Kilometerstand bevestigd';

  @override
  String get spendOther => 'Overig (notities en taken)';

  @override
  String get serviceRecordOther => 'Overig';

  @override
  String get bikeNotesTitle => 'Notities';

  @override
  String get bikeNotesAll => 'Alle notities';

  @override
  String get bikeNotesCardEmpty =>
      'Schrijf een notitie of taak op voor deze motor.';

  @override
  String get bikeNotesEmpty => 'Nog niets hier.';

  @override
  String get bikeNotesNote => 'Notitie';

  @override
  String get bikeNotesTodo => 'Taak';

  @override
  String get bikeNotesTextHint => 'Wat wil je onthouden?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Kosten in $currency (optioneel)';
  }

  @override
  String get bikeNotesPin => 'Vastzetten op de onderhoudspagina';

  @override
  String get bikeNotesAdd => 'Toevoegen';

  @override
  String get bikeNotesSave => 'Opslaan';

  @override
  String get bikeNotesDelete => 'Verwijderen';

  @override
  String get odometerMi => 'Kilometerstand (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Huidig ($value)';
  }

  @override
  String get snoozeThreeDays => '3 dagen';

  @override
  String get snoozeOneWeek => '1 week';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Na $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'Oké, na $distance zie je het weer.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Uit het $brand-boekje ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Schatting: verkort intervallen bij stof en stop-and-go, niet uit het boekje';

  @override
  String get ridesOnThisBike => 'Ritten met deze motor';

  @override
  String get setupHistoryLabel => 'Wat weet je nog meer?';

  @override
  String get setupHistoryHelper =>
      'Laat de velden leeg als het net is gedaan. Wat je niet weet, komt in een lijst om na te kijken.';

  @override
  String get setupHistoryDone => 'Eerder gedaan';

  @override
  String get setupHistoryNotFitted => 'Niet op mijn motor';

  @override
  String get leanGaugesAction => 'Hellingshoek- & G-meters';

  @override
  String get voiceCoachSubtitle =>
      'Gesproken waarschuwingen tijdens het rijden';

  @override
  String get voiceCoachOverspeed => 'Te hard, bij de limiet hierboven';

  @override
  String get voiceCoachLean => 'Hellingshoek';

  @override
  String get voiceCoachFatigue => 'Vermoeidheid: tijd voor pauze';

  @override
  String get voiceCoachAction => 'Spraakcoach';

  @override
  String get lapTimerAction => 'Rondetimer (lijn hier)';

  @override
  String get leanEstimateLabel => 'HOEK (GESCHAT)';

  @override
  String get gForceLabel => 'G-KRACHT';

  @override
  String get gForcePeakLabel => 'PIEK-G';

  @override
  String get lapWaiting =>
      'Rondetimer: rij weer langs dit punt om een ronde af te maken';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Ronde $count · laatste $last · beste $best';
  }

  @override
  String get coachOverspeed => 'Je rijdt te hard. Minder snelheid.';

  @override
  String get coachTakeABreak => 'Je rijdt al een tijdje. Neem pauze.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg graden hellingshoek.';
  }

  @override
  String get leanLeftShort => 'links';

  @override
  String get leanRightShort => 'rechts';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Hoek $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Bochten en G-krachten';

  @override
  String get analysisMaxLean => 'Max. hellingshoek (schatting)';

  @override
  String get analysisLeanLeftRight => 'Hoek links / rechts';

  @override
  String get analysisPeakLateral => 'Piek in bochten';

  @override
  String get analysisPeakBrake => 'Piek bij remmen';

  @override
  String get analysisPeakAccel => 'Piek bij optrekken';

  @override
  String get analysisSpeedMixTitle => 'Snelheidsverdeling (tijd · afstand)';

  @override
  String get speedBandStopped => 'Stil (onder 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Stil (onder 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Stad ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Vlot ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Snel ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Bochten (schatting)';

  @override
  String get analysisCornersTotal => 'Bochten';

  @override
  String get analysisCornersLeftRight => 'Links / rechts';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Bochten per $unit';
  }

  @override
  String get analysisLeaningShare => 'Rijtijd dat je schuin ligt';

  @override
  String get analysisLongestTurn => 'Langste bocht';

  @override
  String get analysisTrailBrake => 'Hard remmen terwijl je schuin ligt';

  @override
  String get analysisSkillsTitle => 'Rijvaardigheid (schatting)';

  @override
  String get skillBraking => 'Remmen';

  @override
  String get skillThrottle => 'Gas';

  @override
  String get skillCornering => 'Balans';

  @override
  String get skillPace => 'Gelijkmatigheid';

  @override
  String get skillSpeed => 'Snelheidsdiscipline';

  @override
  String analysisPer100Title(String unit) {
    return 'Gebeurtenissen per 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Klimmen';

  @override
  String get analysisMaxGrade => 'Steilste klim';

  @override
  String get analysisClimbRate => 'Klimsnelheid';

  @override
  String get analysisJamCostTitle => 'Kosten van files (schatting)';

  @override
  String get analysisJamFuel => 'Brandstof verbruikt bij stilstand';

  @override
  String get analysisJamMoney => 'Kosten';

  @override
  String get chartLeanBalance => 'Balans hellingshoek links/rechts';

  @override
  String get chartSpeedByHour => 'Rijsnelheid per startuur';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Het snelst als je om $fast start, het langzaamst om $slow';
  }

  @override
  String get chartHarshPer100Km => 'Ruwe acties per 100 km';

  @override
  String get sensorCheckAction => 'Sensoren checken';

  @override
  String sensorCheckScore(int score) {
    return 'Sensorstatus $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Geen GPS-signaal. Controleer de locatietoegang en ga naar buiten.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS tot op $meters m nauwkeurig';
  }

  @override
  String get sensorCheckImuOk => 'Bewegingssensor werkt';

  @override
  String get sensorCheckImuMissing => 'Geen metingen van bewegingssensor';

  @override
  String get sensorCheckBatteryOk =>
      'Accu-instellingen staan opnemen op de achtergrond toe';

  @override
  String get sensorCheckBatteryLimited =>
      'Accuoptimalisatie kan opnemen op de achtergrond stoppen';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF-rapport';

  @override
  String get rideReportTitle => 'ThrottleIQ-ritrapport';

  @override
  String get recordingPreciseLocationOff =>
      'Exacte locatie staat uit. Zet die aan in Instellingen om een rit op te nemen.';

  @override
  String get autoTrackingChannelName => 'Ritopname';

  @override
  String get autoTrackingChannelDesc =>
      'Zichtbaar terwijl ThrottleIQ een rit opneemt of op ritten let.';

  @override
  String get autoTrackingWatchingNotification => 'Let op ritten';

  @override
  String get indriyoNoSignal => 'GEEN CAMERABEELD';

  @override
  String get indriyoMirrorOnly => 'ALLEEN SPIEGEL - GEEN WAARSCHUWINGEN';

  @override
  String statsShareGetApp(String link) {
    return 'Download ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$name uit deze rit verwijderen?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'De rijder ziet niet meer waar de groep is en kan met de code niet opnieuw meedoen.';

  @override
  String get groupRideEndForAllTitle => 'Groepsrit voor iedereen beëindigen?';

  @override
  String get groupRideEndForAllBody =>
      'Jij hebt deze rit gestart. Als je weggaat, eindigt hij voor de hele groep en werkt de ritcode niet meer. Je eigen ritopname loopt door.';

  @override
  String notifFollowedYou(String name) {
    return '$name volgt je nu';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name nodigt je uit om samen te rijden';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name doet mee met je rit';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count onderweg';
  }

  @override
  String get deleteReplyQuestion => 'Reactie verwijderen?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reacties',
      one: '1 reactie',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Plek toegevoegd';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Bel $number (noodnummer)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Ik heb hulp nodig. Mijn laatst bekende locatie, $minutes min oud: $link';
  }

  @override
  String get privacyPolicy => 'Privacybeleid';

  @override
  String get privacyPolicySubtitle =>
      'Wat we opslaan, wie het ziet en hoe je het verwijdert';

  @override
  String get byContinuingYouAgree =>
      'Door verder te gaan ga je akkoord met de communityregels en het privacybeleid.';

  @override
  String get forgotPassword => 'Wachtwoord vergeten?';

  @override
  String passwordResetSent(String email) {
    return 'Als $email een account heeft, is er een link onderweg om je wachtwoord opnieuw in te stellen. Kijk in je inbox en spammap.';
  }

  @override
  String get deleteAccountExplain =>
      'Dit kun je niet ongedaan maken. Mogelijk moet je opnieuw inloggen.\n\nWordt nu verwijderd: je login, alles op deze telefoon, en in de cloud je ritten en GPS-tracks, gedeelde ritten, motoren, onderhouds- en tanklogs, opgeslagen routes, noodcontacten, medische kaart, wie je volgt en wie jou volgt, meldingen en live links. Je profiel wordt verborgen.\n\nWordt nu niet verwijderd: forumposts en antwoorden, reacties, reviews, plekken, berichten, groepsritten, geüploade foto\'s, crashgegevens, badges, en je profiel- en gebruikersnaamgegevens. Deze gegevens, en alles wat nu niet kon worden verwijderd, worden binnen 30 dagen met de hand verwijderd als je mailt naar hello@blankframe.tech vanaf het adres waarmee je je hebt geregistreerd.';

  @override
  String bugReportSendTo(String email) {
    return 'Stuur de melding naar $email.';
  }

  @override
  String get timeAgoJustNow => 'zojuist';

  @override
  String timeAgoSeconds(String count) {
    return '$count sec geleden';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count min geleden';
  }

  @override
  String timeAgoHours(String count) {
    return '$count u geleden';
  }

  @override
  String timeAgoDays(String count) {
    return '$count d geleden';
  }

  @override
  String get thisIsEbike => 'Dit is een elektrische motor';

  @override
  String get checkHintFuel => 'bijv. Octaan 95, Shell V-Power, tankinhoud 14L';

  @override
  String get checkHintOilChange => 'bijv. Motul 7100 10W-40 synthetisch (1,2L)';

  @override
  String get checkHintOilFilter => 'bijv. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'bijv. Voor: 110/70 R17 (DOT 2423), achter: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'bijv. DID 520 X-ring (114 schakels), Motul-kettingpasta';

  @override
  String get checkHintChainTension =>
      'bijv. 25-30 mm speling op de zijstandaard';

  @override
  String get checkHintBrakeFluid => 'bijv. Motul DOT 5.1 / DOT 4 remvloeistof';

  @override
  String get checkHintFrontPads => 'bijv. Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads =>
      'bijv. Nissin OEM-remblokken / -remschoenen achter';

  @override
  String get checkHintSparkPlug =>
      'bijv. NGK CPR8EA-9, elektrodenafstand 0,8-0,9 mm';

  @override
  String get checkHintBattery => 'bijv. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant =>
      'bijv. Motul Motocool Expert 50:50, kant-en-klaar';

  @override
  String get checkHintAirFilter =>
      'bijv. BMC / K&N uitwasbaar luchtfilterelement';

  @override
  String get checkHintOther =>
      'bijv. Merk, specs, onderdeelnummers, productiedatums, notities...';

  @override
  String get placeAddedOnRideMap =>
      'Flitspaal toegevoegd. Hij staat op de ritkaart.';

  @override
  String rideShareText(String link) {
    return 'Bekijk deze rit op ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Scan om deze rit te bekijken';
}
