// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get suggestedForYou => 'మీ కోసం సూచనలు';

  @override
  String get showMore => 'మరిన్ని చూపించు';

  @override
  String get settingsTitle => 'సెట్టింగ్స్';

  @override
  String get riderFallbackName => 'రైడర్';

  @override
  String get appearanceSection => 'రూపం';

  @override
  String get languageSection => 'భాష';

  @override
  String get languageSystemLabel => 'సిస్టమ్ డిఫాల్ట్';

  @override
  String get languageSystemDescription => 'మీ ఫోన్ భాషనే వాడుతుంది';

  @override
  String get emergencyContactsSection => 'ఎమర్జెన్సీ కాంటాక్ట్‌లు';

  @override
  String get emergencyContactsDescription =>
      'మీ SafeQR కార్డులో, సింపుల్ మోడ్‌లోని ఎమర్జెన్సీ బటన్‌లో వీటిని వాడతాం. ThrottleIQ ఇంకా యాక్సిడెంట్‌లను గుర్తించదు, ఎవరికీ అలర్ట్ పంపదు.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ ఇంకా ఈ కాంటాక్ట్‌లకు ఆటోమేటిక్‌గా అలర్ట్ పంపదు.';

  @override
  String get emergencyContactsAckTitle => 'కాంటాక్ట్‌లకు ఇంకా అలర్ట్ వెళ్లదు';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ ఈ కాంటాక్ట్‌ను సేవ్ చేసింది, కానీ యాక్సిడెంట్ తర్వాత వారికి SMS లేదా ఇమెయిల్ పంపడం ఇంకా సాధ్యం కాదు. అప్పటివరకు, బయలుదేరే ముందు మీ రూట్ ఎవరికైనా చెప్పండి.';

  @override
  String get emergencyContactsAckAction => 'అర్థమైంది';

  @override
  String get emergencyContactsEmpty =>
      'ఇంకా కాంటాక్ట్‌లు లేవు — మీకు నమ్మకమైన వారిని జోడించండి.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'కాంటాక్ట్‌లు లోడ్ కాలేదు: $error';
  }

  @override
  String get addAction => 'జోడించు';

  @override
  String get cancelAction => 'రద్దు చేయి';

  @override
  String get addEmergencyContactTitle => 'ఎమర్జెన్సీ కాంటాక్ట్ జోడించండి';

  @override
  String get contactNameField => 'పేరు';

  @override
  String get contactPhoneField => 'ఫోన్';

  @override
  String get contactEmailFieldOptional => 'ఇమెయిల్ (తప్పనిసరి కాదు)';

  @override
  String get signOutAction => 'సైన్ అవుట్';

  @override
  String get navSocialLabel => 'సోషల్';

  @override
  String get navRidesLabel => 'రైడ్‌లు';

  @override
  String get navRecordLabel => 'రికార్డ్';

  @override
  String get navPlacesLabel => 'ప్లేస్‌లు';

  @override
  String get navProfileLabel => 'ప్రొఫైల్';

  @override
  String get bikePickerSheetTitle => 'ఈరోజు ఏ బైక్';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడ్‌లు',
      one: '1 రైడ్',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'మార్చు';

  @override
  String get ridesStatLabel => 'రైడ్‌లు';

  @override
  String get kilometresStatLabel => 'కిలోమీటర్లు';

  @override
  String get dayStreakStatLabel => 'రోజుల స్ట్రీక్';

  @override
  String get rideNotFoundMessage => 'రైడ్ దొరకలేదు';

  @override
  String get niceRideGreeting => 'సూపర్ రైడ్!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'సూపర్ రైడ్, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'సమయం';

  @override
  String get avgSpeedStatLabel => 'సగటు';

  @override
  String get maxSpeedStatLabel => 'గరిష్ఠం';

  @override
  String get movingStatLabel => 'కదులుతూ';

  @override
  String get jamStatLabel => 'జామ్‌లో';

  @override
  String get scoreSmoothLabel => 'స్మూత్';

  @override
  String get scoreSteadyLabel => 'నిలకడ';

  @override
  String get scoreAggressiveLabel => 'దూకుడు';

  @override
  String get speedBandIdleLabel => 'ఐడిల్';

  @override
  String get speedBandNormalLabel => 'నార్మల్';

  @override
  String get speedBandBriskLabel => 'వేగం';

  @override
  String get speedBandHardLabel => 'చాలా వేగం';

  @override
  String get speedOutlierTitle => 'ఇక్కడ మామూలు కంటే వేగం';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'ఈ రైడ్‌లో ఒక చోట మీరు $riderKmh km/h అందుకున్నారు — ఇక్కడ రైడర్లు సాధారణంగా $baselineKmh km/h దగ్గర వెళ్తారు.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'ఈ రైడ్‌లో ఒక చోట మీరు $riderMph mph అందుకున్నారు — ఇక్కడ రైడర్లు సాధారణంగా $baselineMph mph దగ్గర వెళ్తారు.';
  }

  @override
  String get ridingScoreLabel => 'రైడింగ్ స్కోర్';

  @override
  String get outOf100Label => '100కి';

  @override
  String get hardBrakesStatLabel => 'సడన్ బ్రేక్‌లు';

  @override
  String get rapidAccelStatLabel => 'సడన్ యాక్సిలరేషన్';

  @override
  String get highJerkStatLabel => 'గట్టి కుదుపులు';

  @override
  String get routeSectionLabel => 'రూట్';

  @override
  String get saveAndDoneAction => 'సేవ్ చేసి ముగించు';

  @override
  String get shareAction => 'షేర్ చేయి';

  @override
  String get rideReplayPlay => 'రైడ్ రీప్లే ప్లే చేయి';

  @override
  String get rideReplayPause => 'రైడ్ రీప్లే ఆపు';

  @override
  String get exportJsonAction => 'JSON ఎక్స్‌పోర్ట్';

  @override
  String get exportGpxAction => 'GPX ఎక్స్‌పోర్ట్';

  @override
  String get exportCsvAction => 'CSV ఎక్స్‌పోర్ట్';

  @override
  String get exportFailedMessage => 'ఎక్స్‌పోర్ట్ కాలేదు';

  @override
  String get telemetrySectionLabel => 'టెలిమెట్రీ';

  @override
  String get ridingPaceLabel => 'కదిలేటప్పుడు సగటు వేగం';

  @override
  String get movingStoppedLabel => 'కదిలిన / ఆగిన సమయం';

  @override
  String get routeGpsDetailsLabel => 'రూట్ GPS వివరాలు';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ట్రాక్ పాయింట్లు',
      one: '1 ట్రాక్ పాయింట్',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'ప్రారంభం';

  @override
  String get finishPointLabel => 'ముగింపు';

  @override
  String get exploreFullRouteAction => 'మ్యాప్‌లో పూర్తి రూట్ చూడండి';

  @override
  String get saveAsRouteAction => 'రూట్‌గా సేవ్ చేయి';

  @override
  String get mapExpandHintLabel => 'పెద్దగా చూడటానికి మ్యాప్ నొక్కండి';

  @override
  String get elevationGainLabel => 'మొత్తం ఎక్కిన ఎత్తు';

  @override
  String get elevationLossLabel => 'మొత్తం దిగిన ఎత్తు';

  @override
  String get elevationProfileLabel => 'ఎత్తు గ్రాఫ్';

  @override
  String get speedProfileLabel => 'స్పీడ్ గ్రాఫ్';

  @override
  String get rideExportShareSubject => 'ThrottleIQ రైడ్ ఎక్స్‌పోర్ట్';

  @override
  String get autoTrackingTileTitle => 'రైడ్‌లను ఆటోమేటిక్‌గా గుర్తించు';

  @override
  String get autoTrackingTileSubtitle =>
      'మీరు స్టార్ట్ నొక్కకుండానే రైడ్ రికార్డ్ అవుతుంది. మీరు రైడ్ చేయనప్పుడు రోజుకు సుమారు 3–5% బ్యాటరీ వాడుతుంది.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'ThrottleIQ రైడ్‌లను గుర్తించాలంటే లొకేషన్ సర్వీసెస్ ఆన్ చేయండి.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'రైడ్‌లను గుర్తించాలంటే లొకేషన్ పర్మిషన్ కావాలి. సెట్టింగ్స్ నొక్కి, Location తెరిచి, \"Always\" (Android: \"Allow all the time\") ఎంచుకోండి. తర్వాత తిరిగి వచ్చి దీన్ని మళ్లీ ఆన్ చేయండి.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'రైడ్‌లను గుర్తించడానికి ThrottleIQకి బ్యాక్‌గ్రౌండ్ లొకేషన్ కావాలి. సెట్టింగ్స్ నొక్కి, Location తెరిచి, \"Always\" (Android: \"Allow all the time\") ఎంచుకోండి. తర్వాత తిరిగి వచ్చి దీన్ని మళ్లీ ఆన్ చేయండి.';

  @override
  String get autoTrackingStartFailedMessage =>
      'ఈ ఫోన్‌లో బ్యాక్‌గ్రౌండ్ ట్రాకింగ్ స్టార్ట్ కాలేదు.';

  @override
  String get bikeConfirmationTitle => 'ఇది ఏ బైక్?';

  @override
  String get bikeConfirmationBody =>
      'ఈ రైడ్‌ను ఆటోమేటిక్‌గా గుర్తించి మీ యాక్టివ్ బైక్‌కు నమోదు చేశాం. సర్వీస్ రిమైండర్లు కరెక్ట్‌గా ఉండాలంటే కన్ఫర్మ్ చేయండి.';

  @override
  String get bikeConfirmationUpdatedMessage => 'రైడ్ అప్‌డేట్ అయింది.';

  @override
  String get notAMotorcycleRideAction => 'ఇది బైక్ రైడ్ కాదు';

  @override
  String get notAMotorcycleRideConfirmTitle => 'ఇది బైక్ రైడ్ కాదా?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'ఈ రైడ్ డిలీట్ అవుతుంది, దాని దూరం బైక్ లెక్క నుంచి తీసేస్తాం. దీంతో సర్వీస్ రిమైండర్లు కరెక్ట్‌గా ఉంటాయి. షేర్ చేసిన పోస్ట్ ఉంటే అది కూడా పోతుంది. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '$bikeNameకు నమోదైంది';
  }

  @override
  String get changeBikeSheetTitle => 'బైక్ మార్చండి';

  @override
  String get rideModeSoloLabel => 'సోలో';

  @override
  String get rideModeGroupLabel => 'గ్రూప్';

  @override
  String get rideModeInviteFriendsAction => 'ఫ్రెండ్స్‌ను పిలవండి';

  @override
  String get rideModeJoinByCodeAction => 'కోడ్‌తో చేరండి';

  @override
  String get joinRideByCodeTitle => 'రైడ్‌లో చేరండి';

  @override
  String get joinRideByCodeSubtitle =>
      'రైడ్ క్రియేట్ చేసినవారు మీకు పంపిన 6 అక్షరాల కోడ్ ఇవ్వండి.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'చేరండి';

  @override
  String get joinRideCodeInvalidFormat => 'ఇది సరైన కోడ్‌లా లేదు.';

  @override
  String get joinRideGenericError =>
      'ఆ రైడ్‌లో చేరడం కుదరలేదు. కోడ్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get shareRideCodeButtonTooltip => 'రైడ్ కోడ్ షేర్ చేయి';

  @override
  String get shareRideCodeTitle => 'ఈ రైడ్ కోడ్ షేర్ చేయండి';

  @override
  String get shareRideCodeSubtitle =>
      'రైడ్ నడుస్తున్నంతసేపు ఈ కోడ్ ఉన్న ఎవరైనా చేరవచ్చు.';

  @override
  String get shareRideCodeCopyAction => 'కోడ్ కాపీ చేయి';

  @override
  String get shareRideCodeShareAction => 'షేర్ చేయి';

  @override
  String get shareRideCodeCopied => 'కోడ్ క్లిప్‌బోర్డ్‌కు కాపీ అయింది';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'నా ThrottleIQ రైడ్ \"$rideName\"లో చేరండి — $code కోడ్‌తో వచ్చేయండి!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'ప్రథమ సహాయం చేసేవారి కోసం స్కాన్ చేయగల మెడికల్ కార్డు';

  @override
  String get safeQrIntro =>
      'ఎవరైనా ఫోన్ కెమెరాతో దీన్ని స్కాన్ చేయవచ్చు — వారికి యాప్ గానీ అకౌంట్ గానీ అవసరం లేదు. సహాయానికి వచ్చినవారికి లేదా ట్రాఫిక్ పోలీసులకు ఏం తెలియాలో అది రాయండి.';

  @override
  String get safeQrEmptyStateHint =>
      'మీ కార్డు తయారవ్వాలంటే కింద మీ బ్లడ్ గ్రూప్ ఇవ్వండి';

  @override
  String get safeQrMedicalInfoSection => 'మెడికల్ సమాచారం';

  @override
  String get safeQrBloodGroupField => 'బ్లడ్ గ్రూప్';

  @override
  String get safeQrBloodGroupHint => 'ఉదా. O+';

  @override
  String get safeQrAllergiesField => 'అలర్జీలు';

  @override
  String get safeQrConditionsField => 'ఆరోగ్య సమస్యలు';

  @override
  String get safeQrMedicationsField => 'ఇప్పుడు వాడుతున్న మందులు';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (మీ మొదటి ఎమర్జెన్సీ కాంటాక్ట్) ఆటోమేటిక్‌గా ఇందులో ఉంటారు.';
  }

  @override
  String get safeQrNoContactNote =>
      'ఈ కార్డులో ఆటోమేటిక్‌గా రావాలంటే పైన ఒక ఎమర్జెన్సీ కాంటాక్ట్ జోడించండి.';

  @override
  String get safeQrSaveAction => 'సేవ్ చేయి';

  @override
  String get safeQrSavedMessage => 'SafeQR సమాచారం సేవ్ అయింది.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'మీ అకౌంట్‌లో ప్రైవేట్‌గా సేవ్ అవుతుంది, కాబట్టి యాప్ మళ్లీ ఇన్‌స్టాల్ చేసినా, కొత్త ఫోన్ తీసుకున్నా తిరిగి వస్తుంది. ఎవరైనా QR స్కాన్ చేసేవరకు ఇది మీకు మాత్రమే కనిపిస్తుంది.';

  @override
  String get safeQrShareImageAction => 'QR ఇమేజ్ సేవ్ లేదా షేర్ చేయి';

  @override
  String get myQrTitle => 'నా QR కోడ్';

  @override
  String get myQrIntro =>
      'ఈ కోడ్ స్కాన్ చేసిన రైడర్లు మిమ్మల్ని ఫాలో అవుతారు. ThrottleIQ స్కానర్‌తో గానీ ఏ ఫోన్ కెమెరాతో గానీ పనిచేస్తుంది.';

  @override
  String get myQrShareAction => 'షేర్ చేయి';

  @override
  String get myQrSaveAction => 'ఇమేజ్ సేవ్ చేయి';

  @override
  String myQrShareText(String link) {
    return 'ThrottleIQలో నన్ను ఫాలో అవ్వండి: $link';
  }

  @override
  String get myQrSaved => 'QR కోడ్ మీ ఫోటోలలో సేవ్ అయింది.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ మీ ఫోటోలలో సేవ్ చేయలేకపోతోంది. సెట్టింగ్స్‌లో ఫోటోల పర్మిషన్ ఇవ్వండి.';

  @override
  String get myQrImageFailed => 'మీ QR కోడ్ ఇమేజ్ తయారు కాలేదు.';

  @override
  String get scanQrAction => 'QR స్కాన్ చేయి';

  @override
  String get scanQrTitle => 'రైడర్ QR స్కాన్ చేయండి';

  @override
  String get scanQrHint =>
      'మరో రైడర్‌ను ఫాలో అవ్వడానికి వారి ThrottleIQ QR కోడ్ వైపు కెమెరా పెట్టండి.';

  @override
  String get scanQrTorch => 'ఫ్లాష్‌లైట్';

  @override
  String get scanQrCameraDenied =>
      'కెమెరా పర్మిషన్ ఆఫ్‌లో ఉంది. QR కోడ్‌లు స్కాన్ చేయడానికి సెట్టింగ్స్‌లో అనుమతించండి.';

  @override
  String get scanQrCameraError => 'కెమెరా స్టార్ట్ కాలేదు.';

  @override
  String followLinkFollowed(String name) {
    return 'మీరు ఇప్పుడు $nameను ఫాలో అవుతున్నారు.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'మీరు ఇప్పటికే $nameను ఫాలో అవుతున్నారు.';
  }

  @override
  String get followLinkSelf => 'అది మీ సొంత QR కోడే.';

  @override
  String get followLinkInvalid => 'అది ThrottleIQ రైడర్ కోడ్ కాదు.';

  @override
  String get followLinkSignInFirst =>
      'ఈ రైడర్‌ను ఫాలో అవ్వడం పూర్తి చేయడానికి సైన్ ఇన్ చేయండి.';

  @override
  String get followLinkFailed =>
      'ఈ రైడర్‌ను ఫాలో అవ్వడం కుదరలేదు. ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get safeQrShareImageFailed => 'QR ఇమేజ్ తయారు కాలేదు.';

  @override
  String get weatherUnavailableTooltip => 'ఈ రైడ్‌కు వాతావరణ సమాచారం లేదు';

  @override
  String get weatherUnavailableLabel => 'వాతావరణ సమాచారం లేదు';

  @override
  String get overspeedSettingTitle => 'ఓవర్‌స్పీడ్ వార్నింగ్ లిమిట్';

  @override
  String get overspeedSettingSubtitle =>
      'ఈ వేగం దాటితే వైబ్రేషన్, స్క్రీన్ అలర్ట్ వస్తాయి';

  @override
  String get alertFlashSettingTitle => 'అలర్ట్ వచ్చినప్పుడు మ్యాప్ ఫ్లాష్ చేయి';

  @override
  String get alertFlashSettingSubtitle =>
      'సడన్ బ్రేక్, ఓవర్‌స్పీడ్, అలసట సమయంలో రైడ్ స్క్రీన్ రంగు మారుతుంది';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOSలో రైడ్ గుర్తింపు ఆగకుండా ఉండాలంటే, ThrottleIQను యాప్ స్విచ్చర్ నుంచి ఫోర్స్-క్లోజ్ చేయకుండా బ్యాక్‌గ్రౌండ్‌లో ఉంచండి.';

  @override
  String get recentDetectionsTitle => 'ఆటో-డిటెక్షన్ హిస్టరీ';

  @override
  String get recentDetectionsSubtitle =>
      'ఆటో-ట్రాకింగ్ ఈమధ్య రికార్డ్ చేసిన లేదా వదిలేసిన ట్రిప్‌లు చూడండి';

  @override
  String get recentDetectionsEmpty =>
      'ఈమధ్య ఆటో-డిటెక్షన్‌లు ఏవీ నమోదు కాలేదు.';

  @override
  String get rejectionTooShort => 'ట్రిప్ దూరం చాలా తక్కువ';

  @override
  String get rejectionTooSlow => 'రైడ్ అనుకోవడానికి వేగం చాలా తక్కువ';

  @override
  String get rejectionTooFewFixes => 'సరిపడా GPS పాయింట్లు రాలేదు';

  @override
  String get rejectionNoMovement => 'బండి కదిలినట్లు కనిపించలేదు';

  @override
  String get rideAlertHardBraking => 'బ్రేక్ మెల్లగా వేయండి';

  @override
  String get rideAlertRapidAccel => 'థ్రాటిల్ స్మూత్‌గా ఇవ్వండి';

  @override
  String get rideAlertOverspeed => 'స్పీడ్ చూసుకోండి';

  @override
  String get rideAlertFatigue => 'బ్రేక్ తీసుకునే టైమ్ అయింది';

  @override
  String get liveShareAgainAction => 'లింక్ మళ్లీ షేర్ చేయి';

  @override
  String get liveShareStopAction => 'షేరింగ్ ఇప్పుడే ఆపు';

  @override
  String get liveShareStopDescription =>
      'లింక్ పనిచేయడం ఆగిపోతుంది. మీ రైడ్ రికార్డ్ అవుతూనే ఉంటుంది.';

  @override
  String get email => 'ఇమెయిల్';

  @override
  String get emailRequired => 'ఇమెయిల్ అవసరం';

  @override
  String get invalidEmail => 'ఇమెయిల్ సరిగ్గా లేదు';

  @override
  String get password => 'పాస్‌వర్డ్';

  @override
  String get showPassword => 'పాస్‌వర్డ్ చూపించు';

  @override
  String get passwordTooShort => 'పాస్‌వర్డ్ చాలా చిన్నది';

  @override
  String get signIn => 'సైన్ ఇన్';

  @override
  String get orDivider => 'లేదా';

  @override
  String get continueWithGoogle => 'Googleతో కొనసాగండి';

  @override
  String get noAccountPrompt => 'అకౌంట్ లేదా? ';

  @override
  String get signUp => 'సైన్ అప్';

  @override
  String get welcomeBack => 'మళ్లీ స్వాగతం';

  @override
  String get signInSubtitle =>
      'మీ రైడ్‌లు ట్రాక్ చేయడం కొనసాగించడానికి సైన్ ఇన్ చేయండి';

  @override
  String get startRide => 'రైడ్ స్టార్ట్ చేయండి';

  @override
  String get autoTracking => 'ఆటో ట్రాకింగ్';

  @override
  String get maintenance => 'మెయింటెనెన్స్';

  @override
  String get thatUsernameTakenTry =>
      'ఆ యూజర్‌నేమ్ వేరేవారు తీసుకున్నారు — ఇంకొకటి ప్రయత్నించండి.';

  @override
  String errorWithDetail(Object e) {
    return 'ఎర్రర్: $e';
  }

  @override
  String get whatShouldWeCall => 'మిమ్మల్ని ఏమని పిలవాలి?';

  @override
  String get addFirstBike => 'మీ మొదటి బైక్ జోడించండి';

  @override
  String get nameHandleSoCommunity =>
      'కమ్యూనిటీ మిమ్మల్ని కనుక్కోవడానికి మీ పేరు, @handle.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ ప్రతి బైక్‌కు విడిగా రైడ్‌లు, మెయింటెనెన్స్ ట్రాక్ చేస్తుంది.';

  @override
  String get continueAction => 'కొనసాగండి →';

  @override
  String get addBikeTakeTour => 'బైక్ జోడించి టూర్ చూడండి';

  @override
  String get backArrow => '← వెనక్కి';

  @override
  String get skipNow => 'ప్రస్తుతానికి వద్దు';

  @override
  String get fullName => 'పూర్తి పేరు *';

  @override
  String get eGRahimHossain => 'ఉదా. రహీం హుస్సేన్';

  @override
  String get nameRequired => 'పేరు అవసరం';

  @override
  String get username => 'యూజర్‌నేమ్ *';

  @override
  String get lettersNumbersUnderscore3 =>
      'అక్షరాలు, అంకెలు, అండర్‌స్కోర్ · 3–20';

  @override
  String get n320CharactersLetters =>
      '3-20 క్యారెక్టర్లు: అక్షరాలు, అంకెలు, అండర్‌స్కోర్';

  @override
  String get brand => 'బ్రాండ్ *';

  @override
  String get model => 'మోడల్ *';

  @override
  String get year => 'సంవత్సరం';

  @override
  String get engineCc => 'ఇంజిన్ CC';

  @override
  String get exitDemo => 'డెమో నుంచి బయటకు';

  @override
  String get yourInfo => 'మీ వివరాలు';

  @override
  String get yourBike => 'మీ బైక్';

  @override
  String get featureTour => 'ఫీచర్ టూర్';

  @override
  String get createAccount => 'అకౌంట్ క్రియేట్ చేయి';

  @override
  String get back => 'వెనక్కి';

  @override
  String get joinThrottleiq => 'ThrottleIQలో చేరండి';

  @override
  String get trackEveryRideRemember =>
      'ప్రతి రైడ్ ట్రాక్ చేయండి, ప్రతి కిలోమీటరూ గుర్తుంచుకోండి';

  @override
  String get n6Characters => '6+ క్యారెక్టర్లు';

  @override
  String get min6Characters => 'కనీసం 6 క్యారెక్టర్లు';

  @override
  String get confirmPassword => 'పాస్‌వర్డ్ మళ్లీ ఇవ్వండి';

  @override
  String get passwordsDoNotMatch => 'పాస్‌వర్డ్‌లు ఒకేలా లేవు';

  @override
  String get signUpWithGoogle => 'Googleతో సైన్ అప్ చేయండి';

  @override
  String get alreadyHaveAccount => 'ఇప్పటికే అకౌంట్ ఉందా? ';

  @override
  String get rideSmarterTrackDeeper =>
      'తెలివిగా రైడ్ చేయండి. ఇంకా వివరంగా ట్రాక్ చేయండి.';

  @override
  String get skipTour => 'టూర్ వదిలేయి';

  @override
  String get addBike => 'బైక్ జోడించు';

  @override
  String get active => 'యాక్టివ్';

  @override
  String get distance => 'దూరం';

  @override
  String get directions => 'దారి చూపు';

  @override
  String get backTour => 'టూర్‌కు తిరిగి';

  @override
  String get next => 'తర్వాత →';

  @override
  String get closeGuide => 'గైడ్ మూసేయి';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ లైవ్ రైడ్';

  @override
  String get liveSharingStopped => 'లైవ్ షేరింగ్ ఆగింది';

  @override
  String get discardThisRide => 'ఈ రైడ్ వదిలేయాలా?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$durationలో వెళ్లిన $distance డిలీట్ అవుతుంది. ఈ రైడ్ మీ హిస్టరీలో సేవ్ కాదు, తిరిగి తెచ్చుకోలేరు.';
  }

  @override
  String get keepRecording => 'రికార్డింగ్ కొనసాగించు';

  @override
  String get discard => 'వదిలేయి';

  @override
  String get liveSharing => 'లైవ్ షేరింగ్ ఆన్';

  @override
  String get turnShareLiveLocation => 'ఆన్ చేసి లైవ్ లొకేషన్ షేర్ చేయి';

  @override
  String get distanceLabel => 'దూరం';

  @override
  String get avgSpeed => 'సగటు వేగం';

  @override
  String get confidence => 'కాన్ఫిడెన్స్';

  @override
  String get resume => 'కొనసాగించు';

  @override
  String get pause => 'పాజ్';

  @override
  String get endRide => 'రైడ్ ముగించు';

  @override
  String get discardRide => 'రైడ్ వదిలేయి';

  @override
  String get rideKeptFromLast => 'గత రైడ్ అలాగే ఉంది';

  @override
  String get resumeCarryDiscardIt =>
      'కొనసాగించండి, లేదా వదిలేసి కొత్తగా మొదలుపెట్టండి.';

  @override
  String get crashDetected => 'యాక్సిడెంట్ జరిగి ఉండవచ్చు';

  @override
  String get okEmergencyContactsWill =>
      'మీరు బాగానే ఉన్నారా? టైమర్ ముగిసేలోపు మీరు స్పందించకపోతే, ఈ రైడ్ \"యాక్సిడెంట్ జరిగి ఉండవచ్చు\" అని సేవ్ అవుతుంది. ThrottleIQ మీ తరఫున ఎవరినీ సంప్రదించదు.';

  @override
  String get seconds => 'సెకన్లు';

  @override
  String get imOk => 'నేను బాగున్నాను';

  @override
  String get brakeCaps => 'బ్రేక్';

  @override
  String get accelCaps => 'యాక్సిల్';

  @override
  String get turnOnLocation => 'లొకేషన్ ఆన్ చేయి';

  @override
  String get openAppSettings => 'యాప్ సెట్టింగ్స్ తెరువు';

  @override
  String get reportProblem => 'సమస్య రిపోర్ట్ చేయి';

  @override
  String get noBikeYet => 'ఇంకా బైక్ లేదు';

  @override
  String get addBikeRideThrottleiq =>
      'మీరు నడిపే బైక్ జోడించండి, ThrottleIQ ట్రాక్ చేయడం మొదలుపెడుతుంది.';

  @override
  String get addABike => 'బైక్ జోడించండి';

  @override
  String get backgroundLocation => 'బ్యాక్‌గ్రౌండ్ లొకేషన్';

  @override
  String get backgroundLocationRationale =>
      '\"రైడ్‌లను ఆటోమేటిక్‌గా గుర్తించు\" ఆన్‌లో ఉన్నప్పుడు, యాప్ మూసి ఉన్నా లేదా వాడుకలో లేకున్నా, మీ రైడ్‌లను గుర్తించి రికార్డ్ చేయడానికి ThrottleIQ మీ లొకేషన్‌ను సేకరిస్తుంది. ఇది ముందు కదలికను గమనిస్తుంది, మీరు వాహనంలో కదులుతున్నప్పుడు మాత్రమే GPS ఆన్ చేస్తుంది. తర్వాతి స్క్రీన్ \"Allow all the time\" లొకేషన్ పర్మిషన్ అడుగుతుంది. దీన్ని సెట్టింగ్స్‌లో ఎప్పుడైనా ఆఫ్ చేయవచ్చు.';

  @override
  String get notNow => 'ఇప్పుడు కాదు';

  @override
  String get continueLabel => 'కొనసాగండి';

  @override
  String get turnOnCaps => 'ఆన్ చేయి';

  @override
  String get settingsCaps => 'సెట్టింగ్స్';

  @override
  String get close => 'మూసేయి';

  @override
  String get fetchingRoute => 'రూట్ తెస్తోంది…';

  @override
  String get routeNotAvailable => 'రూట్ అందుబాటులో లేదు';

  @override
  String get zoomIn => 'జూమ్ ఇన్';

  @override
  String get zoomOut => 'జూమ్ అవుట్';

  @override
  String get recenterRoute => 'రూట్‌ను మధ్యకు తెచ్చు';

  @override
  String get fullscreenMap => 'ఫుల్‌స్క్రీన్ మ్యాప్';

  @override
  String get rideRecorded => 'రైడ్ రికార్డ్ అయింది';

  @override
  String get unknownDate => 'తేదీ తెలియదు';

  @override
  String get savedCaps => 'సేవ్ అయింది';

  @override
  String get discardedCaps => 'వదిలేసింది';

  @override
  String get briefTripNotClassified => 'చిన్న ట్రిప్, రైడ్‌గా లెక్కించలేదు';

  @override
  String get activeHours => 'పనిచేసే సమయం';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return '$startMinutes నుంచి $endMinutes మధ్య మాత్రమే రైడ్‌ల కోసం చూస్తుంది.';
  }

  @override
  String get watchingRidesAllDay => 'రోజంతా రైడ్‌ల కోసం చూస్తుంది.';

  @override
  String get fromLabel => 'నుంచి';

  @override
  String get untilLabel => 'వరకు';

  @override
  String get startTimeMustBe => 'మొదలయ్యే సమయం ముగిసే సమయం కంటే ముందు ఉండాలి.';

  @override
  String get endRideQuestion => 'రైడ్ ముగించాలా?';

  @override
  String get rideWillBeSaved => 'మీ రైడ్ సేవ్ అవుతుంది.';

  @override
  String get shareRideAfterSaving => 'సేవ్ అయ్యాక రైడ్ షేర్ చేయి';

  @override
  String get keepRiding => 'రైడ్ కొనసాగించు';

  @override
  String endRideCutIdle(String time) {
    return '$timeకి, బైక్ ఆగినప్పుడే ముగించు';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'బైక్ కదలని చివరి $minutes నిమిషాలు తీసేస్తుంది.';
  }

  @override
  String get endRidePressHold => 'రైడ్ ముగించు. నొక్కి పట్టుకోండి.';

  @override
  String get keepHolding => 'అలాగే పట్టుకోండి…';

  @override
  String get holdEndRide => 'ముగించడానికి పట్టుకోండి';

  @override
  String get startRidePressHold => 'రైడ్ స్టార్ట్. నొక్కి పట్టుకోండి.';

  @override
  String get goCaps => 'గో';

  @override
  String get holdCaps => 'పట్టుకోండి';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ మీ రైడ్‌ను బ్యాక్‌గ్రౌండ్‌లో రికార్డ్ చేస్తోంది';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ఒక రైడ్‌ను గుర్తించి రికార్డ్ చేస్తోంది';

  @override
  String get rideRecordingActive => 'రైడ్ రికార్డ్ అవుతోంది';

  @override
  String get rideDetected => 'రైడ్ గుర్తించాం';

  @override
  String get recordingLocationOff =>
      'లొకేషన్ ఆఫ్‌లో ఉంది. రైడ్ స్టార్ట్ చేయడానికి లొకేషన్ సర్వీసెస్ ఆన్ చేయండి.';

  @override
  String get recordingPermissionDenied =>
      'మీ రైడ్ ట్రాక్ చేయడానికి ThrottleIQకి లొకేషన్ పర్మిషన్ కావాలి. సెట్టింగ్స్‌లో ఇవ్వండి.';

  @override
  String get addBikeBeforeRecording =>
      'రైడ్ రికార్డ్ చేసే ముందు ఒక బైక్ జోడించండి.';

  @override
  String get recordingStartFailed =>
      'రైడ్ స్టార్ట్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get aRider => 'ఒక రైడర్';

  @override
  String get followUnnamedRider => 'ఈ రైడర్';

  @override
  String livePositionsUnavailable(Object e) {
    return 'లైవ్ లొకేషన్‌లు రావడం లేదు: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'లొకేషన్ పర్మిషన్ ఆఫ్‌లో ఉంది — గ్రూప్‌కు మీరు కనిపించరు. వాళ్లు మాత్రం మీకు కనిపిస్తారు.';

  @override
  String locationUnavailable(Object e) {
    return 'లొకేషన్ అందుబాటులో లేదు: $e';
  }

  @override
  String get leaveGroupRide => 'గ్రూప్ రైడ్ నుంచి వెళ్లిపోవాలా?';

  @override
  String get othersStopSeeingPosition =>
      'మీ లొకేషన్ ఇక మిగతావాళ్లకు కనిపించదు. మీ సొంత రైడ్ రికార్డింగ్ నడుస్తూనే ఉంటుంది — దాన్ని రైడ్ స్క్రీన్ నుంచి ముగించండి.';

  @override
  String get stay => 'ఉండు';

  @override
  String get leave => 'వెళ్లిపో';

  @override
  String couldntLeave(Object e) {
    return 'బయటకు రావడం కుదరలేదు: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'మైక్రోఫోన్ పర్మిషన్ ఆఫ్‌లో ఉంది — గ్రూప్ మాటలు మాత్రం మీకు వినిపిస్తాయి.';

  @override
  String couldntStartRecording(Object e) {
    return 'రికార్డింగ్ స్టార్ట్ కాలేదు: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'వాయిస్ నోట్ వెళ్లలేదు: $e';
  }

  @override
  String get groupRide => 'గ్రూప్ రైడ్';

  @override
  String get thisGroupRideNo => 'ఈ గ్రూప్ రైడ్ ఇప్పుడు లేదు.';

  @override
  String get recordingReleaseSend => 'రికార్డ్ అవుతోంది — పంపడానికి వదలండి';

  @override
  String playing(Object note) {
    return '$note ప్లే అవుతోంది…';
  }

  @override
  String get holdTalk => 'నొక్కి మాట్లాడండి';

  @override
  String get unmuteVoiceNotes => 'వాయిస్ నోట్స్ అన్‌మ్యూట్ చేయి';

  @override
  String get muteVoiceNotes => 'వాయిస్ నోట్స్ మ్యూట్ చేయి';

  @override
  String get nobodyThisRideYet => 'ఈ రైడ్‌లో ఇంకా ఎవరూ లేరు.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'రైడ్‌లో — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'పిలిచినవారు — $pendingCount మంది రావాలి';
  }

  @override
  String get hasntJoinedYet => 'ఇంకా చేరలేదు';

  @override
  String get groupRideNoPosition => 'లొకేషన్ ఇంకా రాలేదు';

  @override
  String get groupRidePositionAgeUnknown => 'లొకేషన్ సమయం తెలియదు';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago కనిపించారు';
  }

  @override
  String get groupRideShowEveryone => 'మ్యాప్‌లో అందరినీ చూపించండి';

  @override
  String you(Object userName) {
    return '$userName (మీరు)';
  }

  @override
  String get waitingFirstPosition => 'మొదటి లొకేషన్ కోసం చూస్తోంది…';

  @override
  String get deleteSharedRide => 'షేర్ చేసిన రైడ్ డిలీట్ చేయాలా?';

  @override
  String get thisRemovesItFrom =>
      'ఇది అందరి ఫీడ్ నుంచీ పోతుంది. మీ ఫోన్‌లోని రైడ్ హిస్టరీకి ఏమీ కాదు.';

  @override
  String get sharedRideDeleteFailed =>
      'షేర్ చేసిన రైడ్ డిలీట్ కాలేదు. ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get sharedPostNotRemoved =>
      'రైడ్ డిలీట్ అయింది, కానీ షేర్ చేసిన పోస్ట్ తొలగలేదు. ఆన్‌లైన్‌లో ఉన్నప్పుడు \"నేను షేర్ చేసిన రైడ్‌లు\" నుంచి డిలీట్ చేయండి.';

  @override
  String get delete => 'డిలీట్';

  @override
  String get mySharedRides => 'నేను షేర్ చేసిన రైడ్‌లు';

  @override
  String get haventSharedAnyRides => 'మీరు ఇంకా ఏ రైడ్‌నూ షేర్ చేయలేదు';

  @override
  String get pinToProfile => 'ప్రొఫైల్‌లో పిన్ చేయి';

  @override
  String get unpinFromProfile => 'ప్రొఫైల్ నుంచి పిన్ తీసేయి';

  @override
  String get pinnedRidesHeading => 'పిన్ చేసినవి';

  @override
  String get longestRideStat => 'లాంగెస్ట్ రైడ్';

  @override
  String get dayStreakStat => 'రోజుల స్ట్రీక్';

  @override
  String pinLimitReached(int count) {
    return 'గరిష్ఠంగా $count రైడ్‌లు పిన్ చేయవచ్చు';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'పిన్‌లు అప్‌డేట్ కాలేదు: $error';
  }

  @override
  String get sharedRidesHeading => 'షేర్ చేసిన రైడ్‌లు';

  @override
  String get noSharedRidesYet => 'ఇంకా షేర్ చేసిన రైడ్‌లు లేవు';

  @override
  String get notifications => 'నోటిఫికేషన్‌లు';

  @override
  String get noNotificationsYet => 'ఇంకా నోటిఫికేషన్‌లు లేవు';

  @override
  String couldntJoinRide(Object e) {
    return 'రైడ్‌లో చేరడం కుదరలేదు: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · చేరడానికి నొక్కండి';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · చూడటానికి నొక్కండి';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQలో ఎవరైనా';

  @override
  String get peopleWhoFollow =>
      'తర్వాత మిమ్మల్ని ఫాలో అయ్యేవారు కూడా ఇందులో ఉంటారు. ఫాలో అవ్వడానికి మీ అనుమతి అవసరం లేదు.';

  @override
  String get routeEndsHiddenNote =>
      'మీ రైడ్ మొదలైన, ముగిసిన చోట్ల చుట్టుపక్కల ప్రాంతాన్ని మ్యాప్ దాచేస్తుంది, కానీ దాచే ప్రాంతం సుమారుగానే ఉంటుంది, కచ్చితమైన హద్దు కాదు.';

  @override
  String get ridersFollowEachOther => 'మీరు, వారు ఒకరినొకరు ఫాలో అయ్యే రైడర్లు';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'గరిష్ఠంగా $maxRidePhotos ఫోటోలు జోడించవచ్చు. ఇంకొకటి పెట్టాలంటే ఒకటి తీసేయండి.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'ఒక రైడ్‌కు $maxRidePhotos ఫోటోలే — మొదటి $remaining ఉంచాం.';
  }

  @override
  String get rideShared => 'రైడ్ షేర్ అయింది';

  @override
  String get savedWellPostIt =>
      'సేవ్ అయింది — మీరు ఆన్‌లైన్‌కు రాగానే పోస్ట్ చేస్తాం';

  @override
  String failedShareRide(Object e) {
    return 'రైడ్ షేర్ కాలేదు: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'రైడ్ లేదా బైక్ ఫోటోలు $maxRidePhotos వరకు జోడించండి';
  }

  @override
  String get shareRide => 'రైడ్ షేర్ చేయి';

  @override
  String get saySomethingAboutThis => 'ఈ రైడ్ గురించి ఏదైనా చెప్పండి';

  @override
  String get sharePreviewLabel => 'ఇలా కనిపిస్తుంది';

  @override
  String get photosOptional => 'ఫోటోలు (తప్పనిసరి కాదు)';

  @override
  String get whoCanSeeThis => 'ఇది ఎవరికి కనిపించాలి';

  @override
  String get saveAsRoute => 'రూట్‌గా సేవ్ చేయి';

  @override
  String get routeSavedMyRoutes => 'రూట్ \"నా రూట్‌లు\"లో సేవ్ అయింది!';

  @override
  String failedPostComment(Object e) {
    return 'కామెంట్ పోస్ట్ కాలేదు: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'ఓటు పడలేదు: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'రూట్ సేవ్ కాలేదు: $e';
  }

  @override
  String get rideDetails => 'రైడ్ వివరాలు';

  @override
  String get rideNotFoundRemoved => 'రైడ్ దొరకలేదు లేదా తొలగించారు';

  @override
  String get reportRide => 'రైడ్‌ను రిపోర్ట్ చేయి';

  @override
  String get noGpsTrackAvailable => 'ఈ రైడ్‌కు GPS ట్రాక్ లేదు';

  @override
  String get speedPerformanceDetails => 'స్పీడ్, పర్ఫార్మెన్స్ వివరాలు';

  @override
  String get maxSpeed => 'గరిష్ఠ వేగం';

  @override
  String get duration => 'సమయం';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount ట్రాక్ పాయింట్లు',
      one: '1 ట్రాక్ పాయింట్',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'ప్రారంభం: ';

  @override
  String get finishColon => 'ముగింపు: ';

  @override
  String get ridePhotos => 'రైడ్ ఫోటోలు';

  @override
  String get upvote => 'అప్‌వోట్';

  @override
  String get downvote => 'డౌన్‌వోట్';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments కామెంట్లు',
      one: '1 కామెంట్',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe =>
      'ఇంకా కామెంట్లు లేవు. మొదటి కామెంట్ మీరే పెట్టండి!';

  @override
  String get addComment => 'కామెంట్ రాయండి...';

  @override
  String get send => 'పంపు';

  @override
  String get searchRidersForums => 'రైడర్లు, ఫోరమ్‌ల కోసం వెతకండి';

  @override
  String get messages => 'మెసేజ్‌లు';

  @override
  String get feed => 'ఫీడ్';

  @override
  String get forums => 'ఫోరమ్‌లు';

  @override
  String get peopleTabLabel => 'రైడర్లు';

  @override
  String get ridingNowSectionTitle => 'ఇప్పుడు రైడ్‌లో';

  @override
  String get searchRidersHint => 'పేరు లేదా @username తో రైడర్లను వెతకండి';

  @override
  String get notFollowingAnyoneYet =>
      'మీరు ఇంకా ఎవరినీ ఫాలో అవ్వడం లేదు. రైడర్ల కోసం పైన వెతకండి.';

  @override
  String nothingFoundTryUsername(Object query) {
    return '\"$query\" కోసం ఏమీ దొరకలేదు.\nపేరు, @username, ఇమెయిల్ లేదా ఫోరమ్ పేరుతో ప్రయత్నించండి.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'రైడర్లను వెతకలేకపోయాం: $error';
  }

  @override
  String get noRidersMatchThat => 'దానికి సరిపోయే రైడర్లు లేరు.';

  @override
  String couldntSearchForums(Object error) {
    return 'ఫోరమ్‌లను వెతకలేకపోయాం: $error';
  }

  @override
  String get noForumsMatchThat => 'దానికి సరిపోయే ఫోరమ్‌లు లేవు.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount ఫాలోవర్లు',
      one: '1 ఫాలోవర్',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount పోస్ట్‌లు',
      one: '1 పోస్ట్',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'మీ రైడర్ల నుంచి ఇంకా ఏమీ లేదు';

  @override
  String get noRidesYet => 'ఇంకా రైడ్‌లు లేవు';

  @override
  String get searchRidersAboveFollow =>
      'ఇక్కడ రైడ్‌లు కనిపించాలంటే పైన రైడర్లను వెతికి ఫాలో అవ్వండి.';

  @override
  String get shareRideFromIts =>
      'మొదలుపెట్టడానికి ఒక రైడ్‌ను దాని సమ్మరీ స్క్రీన్ నుంచి షేర్ చేయండి.';

  @override
  String get tryAgain => 'మళ్లీ ట్రై';

  @override
  String get youreAllCaughtUp => 'అన్నీ చూసేశారు';

  @override
  String get details => 'వివరాలు';

  @override
  String get noCommentsYet => 'ఇంకా కామెంట్లు లేవు';

  @override
  String get following => 'ఫాలో అవుతున్నారు';

  @override
  String get follow => 'ఫాలో';

  @override
  String get rideWithFriends => 'ఫ్రెండ్స్‌తో రైడ్';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends ఎంచుకున్నారు';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return '$minGroupRideFriends–$maxGroupRideFriends మంది రైడర్లను ఎంచుకోండి. మీ రైడ్ వెంటనే రికార్డ్ అవ్వడం మొదలవుతుంది; వాళ్లు తమ నోటిఫికేషన్‌ల నుంచి చేరతారు.';
  }

  @override
  String get usernameEmail => 'పేరు, @username లేదా ఇమెయిల్';

  @override
  String get startGroupRide => 'గ్రూప్ రైడ్ స్టార్ట్ చేయి';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount మందితో గ్రూప్ రైడ్ స్టార్ట్ చేయి';
  }

  @override
  String get searchByUsernameEmail => 'పేరు, @username లేదా ఇమెయిల్‌తో వెతకండి';

  @override
  String get noRidersFound => 'రైడర్లు ఎవరూ దొరకలేదు';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName గ్రూప్ రైడ్';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'గ్రూప్ రైడ్ స్టార్ట్ కాలేదు: $e';
  }

  @override
  String get signCreateForum => 'ఫోరమ్ క్రియేట్ చేయడానికి సైన్ ఇన్ చేయండి.';

  @override
  String couldNotCreateForum(Object e) {
    return 'ఫోరమ్ క్రియేట్ కాలేదు: $e';
  }

  @override
  String get createForum => 'ఫోరమ్ క్రియేట్ చేయండి';

  @override
  String get eGSundayBreakfast => 'ఉదా. ఆదివారం బ్రేక్‌ఫాస్ట్ రైడ్‌లు';

  @override
  String get descriptionOptional => 'వివరణ (తప్పనిసరి కాదు)';

  @override
  String get whatsThisForumAbout => 'ఈ ఫోరమ్ దేని గురించి?';

  @override
  String get youllBeAbleModerate =>
      'ఇక్కడి పోస్ట్‌లను మీరు మోడరేట్ చేయవచ్చు, ఇతర రైడర్లను మెయింటెయినర్లుగా జోడించవచ్చు.';

  @override
  String get create => 'క్రియేట్';

  @override
  String failedPostReply(Object e) {
    return 'రిప్లై పోస్ట్ కాలేదు: $e';
  }

  @override
  String get post => 'పోస్ట్';

  @override
  String get postNotFound => 'పోస్ట్ దొరకలేదు';

  @override
  String get noRepliesYetBe => 'ఇంకా రిప్లైలు లేవు — ముందుగా మీరే సాయం చేయండి.';

  @override
  String get writeReply => 'రిప్లై రాయండి...';

  @override
  String get forum => 'ఫోరమ్';

  @override
  String get unfollow => 'అన్‌ఫాలో';

  @override
  String get manageMaintainers => 'మెయింటెయినర్లను మేనేజ్ చేయి';

  @override
  String get newPost => 'కొత్త పోస్ట్';

  @override
  String get noPostsYet => 'ఇంకా పోస్ట్‌లు లేవు';

  @override
  String get beFirstAskQuestion =>
      'ముందుగా మీరే ఏదైనా అడగండి లేదా షేర్ చేయండి.';

  @override
  String get title => 'టైటిల్';

  @override
  String get titleRequired => 'టైటిల్ అవసరం';

  @override
  String get whatsGoing => 'ఏంటి సంగతులు?';

  @override
  String get saySomethingBeforePosting => 'పోస్ట్ చేసే ముందు ఏదైనా రాయండి';

  @override
  String get couldntRecordVoteCheck =>
      'మీ ఓటు నమోదు కాలేదు — ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get deletePostQuestion => 'పోస్ట్ డిలీట్ చేయాలా?';

  @override
  String get thisRemovesPostIts =>
      'ఈ పోస్ట్, దాని రిప్లైలు ఫోరమ్ నుంచి పోతాయి. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String couldNotDelete(Object e) {
    return 'డిలీట్ కాలేదు: $e';
  }

  @override
  String get deletePost => 'పోస్ట్ డిలీట్ చేయి';

  @override
  String get reportPost => 'పోస్ట్‌ను రిపోర్ట్ చేయి';

  @override
  String fromUser(Object displayName) {
    return '$displayName నుంచి';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'మెయింటెయినర్లు అప్‌డేట్ కాలేదు: $e';
  }

  @override
  String get maintainers => 'మెయింటెయినర్లు';

  @override
  String get maintainersCanDeletePosts =>
      'మెయింటెయినర్లు ఈ ఫోరమ్‌లో పోస్ట్‌లు, రిప్లైలు డిలీట్ చేయవచ్చు.';

  @override
  String get noMaintainersYet => 'ఇంకా మెయింటెయినర్లు లేరు.';

  @override
  String get remove => 'తీసేయి';

  @override
  String get addByRiderUid => 'రైడర్ UIDతో జోడించండి';

  @override
  String couldNotOpenForum(Object e) {
    return 'ఫోరమ్ తెరుచుకోలేదు: $e';
  }

  @override
  String get yourBikes => 'మీ బైక్‌లు';

  @override
  String get addBikeGarageSee =>
      'మీ గ్యారేజ్‌లో బైక్ జోడిస్తే దాని ఫోరమ్ ఇక్కడ కనిపిస్తుంది.';

  @override
  String get riderForums => 'రైడర్ ఫోరమ్‌లు';

  @override
  String get noRiderMadeForums =>
      'రైడర్లు చేసిన ఫోరమ్‌లు ఇంకా లేవు. మొదటిది మీరే క్రియేట్ చేయండి.';

  @override
  String get findForum => 'ఫోరమ్ వెతకండి';

  @override
  String get searchBrandEG => 'బ్రాండ్ వెతకండి, ఉదా. Yamaha';

  @override
  String get searchForums => 'ఫోరమ్‌లు వెతుకు';

  @override
  String get brands => 'బ్రాండ్‌లు';

  @override
  String get topics => 'టాపిక్‌లు';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount పోస్ట్‌లు',
      one: '1 పోస్ట్',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount ఫాలోవర్లు',
      one: '1 ఫాలోవర్',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'నోటిఫికేషన్ సెట్టింగ్స్';

  @override
  String get newMessage => 'కొత్త మెసేజ్';

  @override
  String get newMessageTitle => 'కొత్త మెసేజ్';

  @override
  String get noMessagesYet => 'ఇంకా మెసేజ్‌లు లేవు';

  @override
  String get startConversation => 'మాట్లాడటం మొదలుపెట్టండి';

  @override
  String get loading => 'లోడ్ అవుతోంది...';

  @override
  String get sayHi => 'హాయ్ చెప్పండి!';

  @override
  String get searchRiderByUsername =>
      'పేరు, @username లేదా ఇమెయిల్‌తో రైడర్‌ను వెతకండి...';

  @override
  String noRidersFoundFor(Object text) {
    return '\"$text\" కోసం రైడర్లు ఎవరూ దొరకలేదు';
  }

  @override
  String get retry => 'మళ్లీ ట్రై';

  @override
  String get chat => 'చాట్';

  @override
  String get cantMessageThisRider => 'ఈ రైడర్‌కు మీరు మెసేజ్ చేయలేరు';

  @override
  String get deletedRider => 'డిలీట్ అయిన రైడర్';

  @override
  String get chatPeerDeleted => 'ఈ రైడర్ తమ అకౌంట్ డిలీట్ చేశారు';

  @override
  String get messageDeleted => 'మెసేజ్ డిలీట్ అయింది';

  @override
  String get messageHint => 'మెసేజ్...';

  @override
  String get spamMisleading => 'స్పామ్ లేదా తప్పుదోవ పట్టించేది';

  @override
  String get harassmentBullying => 'వేధింపులు లేదా బుల్లీయింగ్';

  @override
  String get hateSpeech => 'ద్వేషపూరిత మాటలు';

  @override
  String get inappropriateContent => 'అనుచితమైన కంటెంట్';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'రిపోర్ట్ అందింది. త్వరలో పరిశీలిస్తాం.';

  @override
  String failedSubmitReport(Object e) {
    return 'రిపోర్ట్ వెళ్లలేదు: $e';
  }

  @override
  String get report => 'రిపోర్ట్';

  @override
  String get whyReportingThis => 'దీన్ని ఎందుకు రిపోర్ట్ చేస్తున్నారు?';

  @override
  String get reportReviewPromise =>
      'ప్రతి రిపోర్ట్‌ను 24 గంటల్లోపు ఒక మనిషే చదువుతారు. మీరు రిపోర్ట్ చేసిన రైడర్‌కు మీ పేరు చూపించం.';

  @override
  String get communityRules => 'కమ్యూనిటీ నియమాలు';

  @override
  String get additionalDetailsOptional => 'అదనపు వివరాలు (తప్పనిసరి కాదు)';

  @override
  String get submitReport => 'రిపోర్ట్ పంపు';

  @override
  String get audiencePublic => 'పబ్లిక్';

  @override
  String get audienceFollowers => 'ఫాలోవర్లు';

  @override
  String get audienceMutual => 'మ్యూచువల్';

  @override
  String get selfHarm => 'స్వీయ హాని';

  @override
  String get otherReason => 'ఇతరం';

  @override
  String followMyRideLive(String url) {
    return 'నా రైడ్‌ను లైవ్‌లో చూడండి: $url';
  }

  @override
  String get logServiceTitle => 'సర్వీస్ ఎంట్రీ';

  @override
  String get serviceType => 'సర్వీస్ రకం';

  @override
  String get whatDidService => 'ఏం సర్వీస్ చేయించారు? *';

  @override
  String get eGRadiatorFlush => 'ఉదా. రేడియేటర్ ఫ్లష్';

  @override
  String get nameService => 'సర్వీస్ పేరు ఇవ్వండి';

  @override
  String get odometerKm => 'ఓడోమీటర్ (km) *';

  @override
  String get requiredField => 'తప్పనిసరి';

  @override
  String get invalidNumber => 'నంబర్ సరిగ్గా లేదు';

  @override
  String get odometerSyncFailed =>
      'ఓడోమీటర్ సింక్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get visitSaveFailed => 'ఈ సర్వీస్ సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get costOptional => 'ఖర్చు (తప్పనిసరి కాదు)';

  @override
  String get notesOptional => 'నోట్స్ (తప్పనిసరి కాదు)';

  @override
  String configuredSpec(Object specNote) {
    return 'సెట్ చేసిన స్పెక్: $specNote';
  }

  @override
  String get eGOctane95 => 'ఉదా. Octane 95, 12L ఫిల్లింగ్, ఇంటి దగ్గర బంక్...';

  @override
  String get eGUsedMotul => 'ఉదా. Motul 10W40 వాడాం...';

  @override
  String insertSpec(Object specNote) {
    return 'స్పెక్ చేర్చు: $specNote';
  }

  @override
  String get saveServiceLog => 'సర్వీస్ ఎంట్రీ సేవ్ చేయి';

  @override
  String get yourMotorcycle => 'మీ బైక్';

  @override
  String get setupMaintenance => 'మెయింటెనెన్స్ సెటప్';

  @override
  String get editTrackedChecks => 'ట్రాక్ చేసే చెక్‌లు ఎడిట్ చేయి';

  @override
  String get skip => 'వదిలేయి';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeNameకు ఏమేం ట్రాక్ చేయాలి?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'ThrottleIQ గమనించాల్సిన పార్ట్‌లు ఎంచుకోండి. మీ ఓడోమీటర్ ఆధారంగా అరుగుదల లెక్కించి, సర్వీస్ టైమ్ కాకముందే మీకు చెబుతాం.';

  @override
  String get recommended => 'సిఫార్సు చేసినవి';

  @override
  String get selectAll => 'అన్నీ ఎంచుకో';

  @override
  String get clear => 'క్లియర్';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount చెక్‌లు ట్రాక్ చేయి';
  }

  @override
  String get savePreferences => 'ప్రిఫరెన్స్‌లు సేవ్ చేయి';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCountలో $activeInCategory యాక్టివ్';
  }

  @override
  String get noActiveBike => 'యాక్టివ్ బైక్ లేదు';

  @override
  String get addMotorcycleGarageTrack =>
      'మెయింటెనెన్స్ ట్రాక్ చేయడానికి మీ గ్యారేజ్‌లో బైక్ జోడించండి.';

  @override
  String get syncOdo => 'ఓడో సింక్';

  @override
  String get customize => 'కస్టమైజ్';

  @override
  String get log => 'ఎంట్రీ';

  @override
  String get resetServiceLog => 'సర్వీస్ లాగ్ రీసెట్ చేయి';

  @override
  String get trackedChecks => 'ట్రాక్ చేసే చెక్‌లు';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount ట్రాక్‌లో';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'అన్నీ ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'చూడాల్సినవి ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'ఓకే ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'ఇంకా ఏ చెక్‌లూ ట్రాక్ కావడం లేదు. ఎంచుకోవడానికి పైన \"కస్టమైజ్\" నొక్కండి.';

  @override
  String get noChecksMatchingThis => 'ఈ ఫిల్టర్‌కు సరిపోయే చెక్‌లు లేవు.';

  @override
  String get serviceHistory => 'సర్వీస్ హిస్టరీ';

  @override
  String total(Object totalCost) {
    return 'మొత్తం: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'ఇంకా సర్వీస్ రికార్డులు లేవు.';

  @override
  String get whenServiceBikeLog =>
      'బైక్ సర్వీస్ చేయించినప్పుడు ఇక్కడ ఎంట్రీ చేయండి, ఇంటర్వెల్స్ రీసెట్ అవుతాయి.';

  @override
  String get switchBike => 'బైక్ మార్చు';

  @override
  String get switchAction => 'మార్చు';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'వెంటనే మెయింటెనెన్స్ చూడటం మంచిది';

  @override
  String get upcomingScheduledMaintenance => 'త్వరలో చేయాల్సిన మెయింటెనెన్స్';

  @override
  String get allSystemsNominal => 'అన్నీ బాగున్నాయి';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'ట్రాక్ చేసే $total పార్ట్‌లూ మంచి కండిషన్‌లో ఉన్నాయి';
  }

  @override
  String get dueSoonTitle => 'త్వరలో';

  @override
  String get whatWouldLikeMaintain => 'ఏమేం మెయింటెయిన్ చేయాలనుకుంటున్నారు?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'అందరికీ అన్నీ ట్రాక్ చేయాలని ఉండదు. $displayNameకు మీకు ముఖ్యమైనవి ఎంచుకోండి, లేదా నొక్కి ఇంటర్వెల్స్ మార్చండి, స్పెక్స్ జోడించండి (ఆయిల్ బ్రాండ్, టైర్ తేదీలు/సైజులు):';
  }

  @override
  String get essentials4 => 'ముఖ్యమైనవి (4)';

  @override
  String get all8Items => 'మొత్తం 8';

  @override
  String get savingPreferences => 'ప్రిఫరెన్స్‌లు సేవ్ అవుతున్నాయి...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'ట్రాకింగ్ స్టార్ట్ చేయి ($enabledCount)';
  }

  @override
  String get seeAll20Checks => 'మొత్తం 20+ చెక్‌లు, అడ్వాన్స్‌డ్ సెటప్ చూడండి';

  @override
  String get dueSoon => 'త్వరలో';

  @override
  String intervalEvery(Object imperial) {
    return 'ప్రతి $imperialకి';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'చివరిగా చేసింది: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'ఇంతకుముందు సర్వీస్ రికార్డ్ లేదు';

  @override
  String get edit => 'ఎడిట్';

  @override
  String get deleteLog => 'ఎంట్రీ డిలీట్ చేయి';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'ఈ $displayLabel రికార్డ్‌ను నిజంగా డిలీట్ చేయాలా?';
  }

  @override
  String get trackDashboard => 'డ్యాష్‌బోర్డ్‌లో ట్రాక్ చేయి';

  @override
  String get calculateWearMonitorInterval =>
      'అరుగుదల లెక్కించి ఇంటర్వెల్ గమనిస్తుంది';

  @override
  String get serviceInterval => 'సర్వీస్ ఇంటర్వెల్';

  @override
  String intervalDistanceKm(String unit) {
    return 'ఇంటర్వెల్ దూరం ($unit)';
  }

  @override
  String get enterPositiveNumber => 'సున్నా కంటే పెద్ద నంబర్ ఇవ్వండి';

  @override
  String get specificationsExtraInfo => 'స్పెక్స్, అదనపు సమాచారం';

  @override
  String get optionalText => 'టెక్స్ట్ (తప్పనిసరి కాదు)';

  @override
  String get specsOilGradeTyre =>
      'స్పెక్స్ (ఆయిల్ గ్రేడ్, టైర్ సైజులు, తేదీలు...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'త్వరగా చూసుకోవడానికి మీ మెయింటెనెన్స్ కార్డులో కనిపిస్తుంది.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'ఓడోమీటర్ $newKm $unitకి సింక్ అయింది!';
  }

  @override
  String get syncOdometer => 'ఓడోమీటర్ సింక్ చేయి';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQను $displayNameతో సరిచేయండి';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'ఆఫ్‌లైన్‌లో లేదా ఫోన్ ట్రాకింగ్ లేకుండా రైడ్ చేశారా? మీ బైక్ డ్యాష్‌బోర్డ్/స్పీడోమీటర్ ఫోటో తీయండి లేదా ఇప్పటి రీడింగ్ కింద ఇవ్వండి.';

  @override
  String get scanningInstrumentCluster => 'మీటర్ స్కాన్ అవుతోంది...';

  @override
  String get takePhoto => 'ఫోటో తీయి';

  @override
  String get fromPhotos => 'ఫోటోల నుంచి';

  @override
  String get currentAppOdometer => 'యాప్‌లో ఇప్పటి ఓడోమీటర్:';

  @override
  String get physicalInstrumentClusterReading => 'బైక్ మీటర్‌పై రీడింగ్ *';

  @override
  String get enterValidPositiveNumber =>
      'సరైన, సున్నా కంటే పెద్ద నంబర్ ఇవ్వండి';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit జోడించాం (ఆఫ్‌లైన్ రైడింగ్ లెక్కలోకి వచ్చింది)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit తగ్గింపు (బేస్‌లైన్ సరిచేస్తోంది)';
  }

  @override
  String get confirmSyncOdometer => 'కన్ఫర్మ్ చేసి ఓడోమీటర్ సింక్ చేయి';

  @override
  String get resetSelectedItems => 'ఎంచుకున్నవి రీసెట్ చేయాలా?';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" ఈరోజు, బైక్ ఇప్పటి ఓడోమీటర్ దగ్గర సర్వీస్ అయినట్లు నమోదవుతుంది, దాని గడువు తేదీ రీసెట్ అవుతుంది. పాత హిస్టరీ అలాగే ఉంటుంది.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount ఐటమ్‌లు ఈరోజు, బైక్ ఇప్పటి ఓడోమీటర్ దగ్గర సర్వీస్ అయినట్లు నమోదవుతాయి, వాటి గడువు తేదీలు రీసెట్ అవుతాయి. పాత హిస్టరీ అలాగే ఉంటుంది.';
  }

  @override
  String get reset => 'రీసెట్';

  @override
  String get n1ItemResetServiced =>
      '1 ఐటమ్ ఈరోజు సర్వీస్ అయినట్లు రీసెట్ అయింది.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count ఐటమ్‌లు ఈరోజు సర్వీస్ అయినట్లు రీసెట్ అయ్యాయి.';
  }

  @override
  String get resetServiceLogTitle => 'సర్వీస్ లాగ్ రీసెట్';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayNameకు ఇప్పుడే సర్వీస్ చేయించినవి టిక్ చేయండి';
  }

  @override
  String get selectedItemsLoggedAs =>
      'ఎంచుకున్నవి ఈరోజు, ఇప్పటి ఓడోమీటర్ దగ్గర సర్వీస్ అయినట్లు నమోదవుతాయి, వాటి గడువు తేదీ రీసెట్ అవుతుంది. ఏదీ డిలీట్ కాదు.';

  @override
  String get noTrackedChecksYet =>
      'ఇంకా ట్రాక్ చేసే చెక్‌లు లేవు. ముందు \"కస్టమైజ్\"లో కొన్ని సెట్ చేయండి.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCountలో $selectedCount ఎంచుకున్నారు';
  }

  @override
  String get selectItemsReset => 'రీసెట్ చేయాల్సినవి ఎంచుకోండి';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'చివరిగా $kmSinceService $unit క్రితం చేశారు';
  }

  @override
  String get cropBikePhoto => 'బైక్ ఫోటో క్రాప్ చేయండి';

  @override
  String get bikeAdded => 'బైక్ జోడించాం.';

  @override
  String get setServiceIntervals => 'సర్వీస్ ఇంటర్వెల్స్ సెట్ చేయి';

  @override
  String get editBike => 'బైక్ ఎడిట్';

  @override
  String get addPhoto => 'ఫోటో జోడించు';

  @override
  String get crop => 'క్రాప్';

  @override
  String get replace => 'మార్చు';

  @override
  String odometerReadingKm(String unit) {
    return 'ఓడోమీటర్ రీడింగ్ ($unit)';
  }

  @override
  String get bikeColor => 'బైక్ రంగు';

  @override
  String get saveChanges => 'మార్పులు సేవ్ చేయి';

  @override
  String get bikeNotFound => 'బైక్ దొరకలేదు';

  @override
  String archived(Object displayName) {
    return '$displayName (ఆర్కైవ్)';
  }

  @override
  String get discussThisBike => 'ఈ బైక్ గురించి చర్చించండి';

  @override
  String get unarchiveBike => 'బైక్ అన్‌ఆర్కైవ్ చేయి';

  @override
  String get archiveDeleteBike => 'బైక్ ఆర్కైవ్ లేదా డిలీట్ చేయి';

  @override
  String get totalDistance => 'మొత్తం దూరం';

  @override
  String get totalRides => 'మొత్తం రైడ్‌లు';

  @override
  String get odometer => 'ఓడోమీటర్';

  @override
  String get engine => 'ఇంజిన్';

  @override
  String get rideHistory => 'రైడ్ హిస్టరీ';

  @override
  String get importGpxAction => 'GPX ఇంపోర్ట్';

  @override
  String gpxImportedMessage(String distance) {
    return 'రైడ్ ఇంపోర్ట్ అయింది: $distance. ఇది ఇప్పుడు ఈ బైక్ దూరంలో కలుస్తుంది.';
  }

  @override
  String get gpxImportTooLarge =>
      'ఈ ఫైల్ ఇంపోర్ట్ చేయడానికి చాలా పెద్దది (గరిష్ఠంగా 10 MB లేదా 100,000 పాయింట్లు).';

  @override
  String get gpxImportNotGpx => 'ఇది GPX ఫైల్ కాదు.';

  @override
  String get gpxImportNoTrack =>
      'ఈ GPX ఫైల్‌లో ఇంపోర్ట్ చేయడానికి సమయంతో కూడిన ట్రాక్ లేదు.';

  @override
  String get gpxImportOverlapsRide =>
      'ఈ సమయంలో మీకు ఇప్పటికే ఒక రైడ్ ఉంది, కాబట్టి ఇది ఇంపోర్ట్ కాలేదు.';

  @override
  String get noRidesYetThis => 'ఈ బైక్‌కు ఇంకా రైడ్‌లు లేవు';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayNameను తీసేయాలా?';
  }

  @override
  String get archivingHidesThisBike =>
      'ఆర్కైవ్ చేస్తే ఈ బైక్ మీ గ్యారేజ్‌లో, బైక్ ఎంపికల్లో కనిపించదు. 90 రోజుల తర్వాత బైక్, దాని రైడ్‌లు, లాగ్‌లు అన్నీ శాశ్వతంగా డిలీట్ అవుతాయి. అప్పటివరకు అన్‌ఆర్కైవ్ చేయవచ్చు.';

  @override
  String get deleteBikeAllIts => 'బైక్, దాని రైడ్‌లన్నీ డిలీట్ చేయి';

  @override
  String get archiveBikeKeepRides => 'బైక్ ఆర్కైవ్ చేయి (రైడ్‌లు ఉంటాయి)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'ఈ బైక్ ఆర్కైవ్ కాలేదు: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'ఈ బైక్ డిలీట్ కాలేదు: $e';
  }

  @override
  String get bikeBackGarage => 'బైక్ మళ్లీ మీ గ్యారేజ్‌లోకి వచ్చింది';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'ఈ బైక్ అన్‌ఆర్కైవ్ కాలేదు: $e';
  }

  @override
  String get deleteBikeQuestion => 'బైక్, దాని రైడ్‌లన్నీ డిలీట్ చేయాలా?';

  @override
  String get usingDefaultServiceIntervals =>
      'డిఫాల్ట్ సర్వీస్ ఇంటర్వెల్స్ వాడుతోంది';

  @override
  String get serviceMaintenance => 'సర్వీస్ & మెయింటెనెన్స్';

  @override
  String nextSummary(Object summary) {
    return 'తర్వాత: $summary';
  }

  @override
  String get intervals => 'ఇంటర్వెల్స్';

  @override
  String get viewAll => 'అన్నీ చూడు';

  @override
  String get yourBikesTitle => 'మీ బైక్‌లు';

  @override
  String get viewProfile => 'ప్రొఫైల్ చూడు';

  @override
  String get myPlaces => 'నా ప్లేస్‌లు';

  @override
  String get noBikesYet => 'ఇంకా బైక్‌లు లేవు';

  @override
  String get addFirstBikeGet => 'మొదలుపెట్టడానికి మీ మొదటి బైక్ జోడించండి';

  @override
  String get setActive => 'యాక్టివ్ చేయి';

  @override
  String get totalLower => 'మొత్తం';

  @override
  String get ridesLower => 'రైడ్‌లు';

  @override
  String get lastRide => 'చివరి రైడ్';

  @override
  String archivedBikes(Object bikesCount) {
    return 'ఆర్కైవ్ బైక్‌లు ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount రైడ్‌లు · $totalDistanceM';
  }

  @override
  String get unarchive => 'అన్‌ఆర్కైవ్';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'స్టోరేజ్‌లోని బైక్‌లు ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'రిమైండర్లు ఆగాయి';

  @override
  String get hibernatedRemindersPausedLong =>
      'స్టోరేజ్‌లో ఉంది: సర్వీస్ రిమైండర్లు ఆగాయి. ఏం చేయించాలో చూడాలంటే బైక్‌ను స్టోరేజ్ నుంచి తీయండి; సమయాన్ని బట్టి ఉండే చెక్‌లు ఆగిన చోటి నుంచే కొనసాగుతాయి.';

  @override
  String get wakeBike => 'బయటకు తీయి';

  @override
  String get hibernateBike => 'స్టోరేజ్‌లో పెట్టు';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (స్టోరేజ్‌లో)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeNameను స్టోరేజ్‌లో పెట్టాలా?';
  }

  @override
  String get hibernateBikeBody =>
      'రీబిల్డ్ లాంటి కారణాలతో కొంతకాలం పక్కన పెట్టిన బైక్ కోసం ఇది. ఏదీ డిలీట్ కాదు: రైడ్‌లు, స్టోరీలు, లాగ్‌లు, ఫోటోలు అలాగే ఉంటాయి. అది గ్యారేజ్ లిస్ట్‌లో, బైక్ ఎంపికల్లో కనిపించదు, దాని సర్వీస్ రిమైండర్లన్నీ ఆగుతాయి. గ్యారేజ్ అడుగున ఉన్న \"స్టోరేజ్‌లోని బైక్‌లు\" నుంచి ఎప్పుడైనా బయటకు తీయండి; సమయాన్ని బట్టి ఉండే చెక్‌లు ఆగిన చోటి నుంచే కొనసాగుతాయి.';

  @override
  String get bikeHibernatedSnack =>
      'బైక్ స్టోరేజ్‌లోకి వెళ్లింది. రిమైండర్లు ఆగాయి.';

  @override
  String get myFollowers => 'నా ఫాలోవర్లు';

  @override
  String get onlyMe => 'నేను మాత్రమే';

  @override
  String get blockedUsers => 'బ్లాక్ చేసిన యూజర్లు';

  @override
  String get noBlockedUsers => 'బ్లాక్ చేసిన యూజర్లు లేరు';

  @override
  String get errorLoadingUser => 'యూజర్ లోడ్ కాలేదు';

  @override
  String get unknownUser => 'తెలియని యూజర్';

  @override
  String get unblock => 'అన్‌బ్లాక్';

  @override
  String couldNotSaveProfile(Object e) {
    return 'ప్రొఫైల్ సేవ్ కాలేదు: $e';
  }

  @override
  String get editProfile => 'ప్రొఫైల్ ఎడిట్';

  @override
  String get displayName => 'కనిపించే పేరు';

  @override
  String get nickname => 'నిక్‌నేమ్';

  @override
  String get shownCardsFeed => 'కార్డులు, ఫీడ్‌లో కనిపిస్తుంది';

  @override
  String get usernameField => 'యూజర్‌నేమ్';

  @override
  String get n320LettersNumbers => '3-20 అక్షరాలు, అంకెలు లేదా అండర్‌స్కోర్';

  @override
  String get bio => 'బయో';

  @override
  String get whoCanSeeProfile => 'నా ప్రొఫైల్ ఎవరు చూడవచ్చు';

  @override
  String get everyone => 'అందరూ';

  @override
  String get mutuals => 'మ్యూచువల్స్';

  @override
  String get whoCanSeeBikes => 'నా బైక్‌లు ఎవరు చూడవచ్చు';

  @override
  String get garageProfileSeparateFrom =>
      'మీ ప్రొఫైల్‌లోని మీ గ్యారేజ్. ప్రొఫైల్ ఎవరు చూడవచ్చనే దానికి ఇది వేరు.';

  @override
  String get tellRidersAboutYourself => 'మీ గురించి రైడర్లకు చెప్పండి';

  @override
  String get goodBioGetsMore => 'మంచి బయో ఉంటే ఎక్కువ మంది ఫాలో అవుతారు.';

  @override
  String get eGFzS =>
      'ఉదా. \"హైదరాబాద్ నుంచి FZ-S రైడర్. వీకెండ్ టూరర్. కాఫీ & కార్నర్స్.\"';

  @override
  String get saveBio => 'బయో సేవ్ చేయి';

  @override
  String get privacySafety => 'ప్రైవసీ & సేఫ్టీ';

  @override
  String get manageAccountsHaveBlocked =>
      'మీరు బ్లాక్ చేసిన అకౌంట్‌లు మేనేజ్ చేయండి';

  @override
  String get seeDemoFeatureTour => 'డెమో, ఫీచర్ టూర్ చూడండి';

  @override
  String get replayInteractiveFeatureGuides =>
      'ఇంటరాక్టివ్ ఫీచర్ గైడ్‌లు, సేఫ్టీ వివరణ మళ్లీ చూడండి';

  @override
  String get sendBugReport => 'బగ్ రిపోర్ట్ పంపు';

  @override
  String get somethingBrokenLetTeam => 'ఏదైనా పనిచేయడం లేదా? టీమ్‌కు చెప్పండి';

  @override
  String get deleteAccount => 'అకౌంట్ డిలీట్ చేయి';

  @override
  String get deleteAccountQuestion => 'అకౌంట్ డిలీట్ చేయాలా?';

  @override
  String get thisActionIrreversibleAll =>
      'దీన్ని వెనక్కి తీసుకోలేరు. మీ సైన్-ఇన్, ఈ ఫోన్‌లో ఉన్న మొత్తం డేటా ఇప్పుడే డిలీట్ అవుతాయి. మీ క్లౌడ్ డేటా (ప్రొఫైల్, రైడ్‌లు, GPS ట్రాక్‌లు, బైక్‌లు, ఎమర్జెన్సీ కాంటాక్ట్‌లు, పోస్ట్‌లు, మెసేజ్‌లు) మీరు రిక్వెస్ట్ చేసిన 30 రోజుల్లోపు మా టీమ్ మాన్యువల్‌గా డిలీట్ చేస్తుంది. రిక్వెస్ట్ చేయడానికి, మీరు సైన్ అప్ చేసిన ఇమెయిల్ నుంచి hello@blankframe.tech కు మెయిల్ చేయండి.';

  @override
  String get deletePermanently => 'శాశ్వతంగా డిలీట్ చేయి';

  @override
  String get deletingAccount => 'అకౌంట్ డిలీట్ అవుతోంది...';

  @override
  String errorDeletingAccount(Object e) {
    return 'అకౌంట్ డిలీట్ చేయడంలో ఎర్రర్: $e';
  }

  @override
  String get syncIssues => 'సింక్ సమస్యలు';

  @override
  String get n1UpdateCouldntBe => '1 అప్‌డేట్ వెళ్లలేదు';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count అప్‌డేట్‌లు వెళ్లలేదు';
  }

  @override
  String get rideShare => 'రైడ్ షేర్';

  @override
  String get endingLiveShare => 'లైవ్ షేర్ ముగింపు';

  @override
  String get maintenanceLog => 'మెయింటెనెన్స్ లాగ్';

  @override
  String get cloudUpdate => 'క్లౌడ్ అప్‌డేట్';

  @override
  String get everythingSynced => 'అన్నీ సింక్ అయ్యాయి';

  @override
  String get synced => 'సింక్ అయింది';

  @override
  String get couldntSyncYetWell =>
      'ఇంకా సింక్ కాలేదు. బ్యాక్‌గ్రౌండ్‌లో ప్రయత్నిస్తూనే ఉంటాం.';

  @override
  String get discardThisUpdate => 'ఈ అప్‌డేట్ వదిలేయాలా?';

  @override
  String get itWontBeSent => 'ఇది వెళ్లదు. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String get signViewProfile => 'మీ ప్రొఫైల్ చూడటానికి సైన్ ఇన్ చేయండి';

  @override
  String get userBlocked => 'యూజర్‌ను బ్లాక్ చేశారు';

  @override
  String get reportUser => 'యూజర్‌ను రిపోర్ట్ చేయి';

  @override
  String get blockUser => 'యూజర్‌ను బ్లాక్ చేయి';

  @override
  String couldntBlockRider(String error) {
    return 'ఈ రైడర్‌ను బ్లాక్ చేయలేకపోయాం: $error';
  }

  @override
  String get publicLiveLinkTitle => 'పాస్‌వర్డ్ లింక్ (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'ప్రతి రైడ్ /r/@username లో షేర్ అవుతుంది, మీ చివరి రైడ్ ముగిసిన చోటు కూడా అందులో ఉంటుంది (ఫోన్ ఎక్కడైనా పడిపోతే పనికొస్తుంది). మీ పాస్‌వర్డ్ తెలిసినవారు మాత్రమే తెరవగలరు. డిఫాల్ట్‌గా ఆఫ్‌లో ఉంటుంది. రైడ్‌లో ఉండే షేర్ బటన్ ఎప్పటిలాగే ఒక్క రైడ్ లింక్ ఇస్తుంది.';

  @override
  String get publicLiveLinkPasswordTitle => 'లింక్ పాస్‌వర్డ్';

  @override
  String get publicLiveLinkPasswordBody =>
      'మీ లింక్ తెరిచే ఎవరైనా దీన్ని ఇవ్వాలి. కనీసం 12 క్యారెక్టర్లు వాడండి, మీరు నమ్మేవారితోనే షేర్ చేయండి. కొత్త పాస్‌వర్డ్ పెడితే పాతది పనిచేయదు. మీ తర్వాతి రైడ్ నుంచి లైవ్‌లో కనిపిస్తుంది.';

  @override
  String get publicLiveLinkPasswordTooShort => 'కనీసం 12 క్యారెక్టర్లు వాడండి.';

  @override
  String get publicLiveLinkChangePassword => 'పాస్‌వర్డ్ మార్చు';

  @override
  String get publicLiveLinkSave => 'సేవ్ చేయి';

  @override
  String get audienceAnyFollower => 'మిమ్మల్ని ఫాలో అయ్యే ఎవరైనా';

  @override
  String get tapEditFinishSetting =>
      'మీ ప్రొఫైల్ పూర్తి చేయడానికి ఎడిట్ నొక్కండి';

  @override
  String get riderNotFound => 'రైడర్ దొరకలేదు';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAt నుంచి మాతో రైడ్ చేస్తున్నారు';
  }

  @override
  String get followersLabel => 'ఫాలోవర్లు';

  @override
  String get followingLabel => 'ఫాలోయింగ్';

  @override
  String get message => 'మెసేజ్';

  @override
  String get totalDistanceLower => 'మొత్తం దూరం';

  @override
  String get ridesLogged => 'నమోదైన రైడ్‌లు';

  @override
  String get badges => 'బ్యాడ్జ్‌లు';

  @override
  String get noBadgesEarnedYet => 'ఇంకా బ్యాడ్జ్‌లు రాలేదు';

  @override
  String get myGarageLower => 'నా గ్యారేజ్';

  @override
  String get garage => 'గ్యారేజ్';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'నా బైక్‌లు ఎవరు చూడవచ్చు — దీన్ని ఎడిట్‌లో మార్చండి';

  @override
  String get thisProfilePrivate => 'ఈ ప్రొఫైల్ ప్రైవేట్';

  @override
  String get youreOffline => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get couldntLoadProfile => 'ప్రొఫైల్ లోడ్ కాలేదు';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఐటమ్‌లు రీసెట్ చేయి',
      one: '1 ఐటమ్ రీసెట్ చేయి',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides రైడ్‌లు',
      one: '1 రైడ్',
    );
    return 'ఇది $_temp0, వాటి రూట్‌లు, ఈ బైక్ మెయింటెనెన్స్ లాగ్‌ను ఈ ఫోన్‌లో, క్లౌడ్‌లో శాశ్వతంగా డిలీట్ చేస్తుంది. కన్ఫర్మ్ చేయడానికి \"$expected\" అని టైప్ చేయండి.';
  }

  @override
  String get svcTypeOilChange => 'ఆయిల్ చేంజ్';

  @override
  String get svcTypeAirFilter => 'ఎయిర్ ఫిల్టర్';

  @override
  String get svcTypeChain => 'చైన్ లూబ్';

  @override
  String get svcTypeTire => 'టైర్ చెక్';

  @override
  String get svcTypeRadiatorCoolant => 'రేడియేటర్ / కూలెంట్';

  @override
  String get svcTypeFrontDiscPads => 'ఫ్రంట్ డిస్క్ ప్యాడ్‌లు';

  @override
  String get svcTypeRearDrumPads => 'రియర్ డ్రమ్ ప్యాడ్‌లు';

  @override
  String get svcTypeBrakeFluid => 'బ్రేక్ ఫ్లూయిడ్';

  @override
  String get svcTypeSparkPlug => 'స్పార్క్ ప్లగ్';

  @override
  String get svcTypeBattery => 'బ్యాటరీ';

  @override
  String get svcTypeValveClearance => 'వాల్వ్ క్లియరెన్స్';

  @override
  String get svcTypeClutchCable => 'క్లచ్ కేబుల్';

  @override
  String get svcTypeSuspension => 'సస్పెన్షన్';

  @override
  String get svcTypeOilFilter => 'ఆయిల్ ఫిల్టర్';

  @override
  String get svcTypeChainTension => 'చైన్ లూజ్ & టైట్';

  @override
  String get svcTypeBrakeRotors => 'బ్రేక్ డిస్క్‌లు';

  @override
  String get svcTypeForkSeals => 'ఫోర్క్ ఆయిల్ & సీల్స్';

  @override
  String get svcTypeWheelBearings => 'వీల్ బేరింగ్‌లు';

  @override
  String get svcTypeDriveBelt => 'డ్రైవ్ బెల్ట్';

  @override
  String get svcTypeThrottleCables => 'థ్రాటిల్ & కేబుల్స్';

  @override
  String get svcTypeFuel => 'పెట్రోల్';

  @override
  String get svcTypeCustom => 'కస్టమ్';

  @override
  String get svcDescOilChange => 'ఇంజిన్ ఆయిల్ తీసేసి కొత్త ఆయిల్ పోయించండి.';

  @override
  String get svcDescOilFilter => 'మురికి పేరుకోకుండా ఆయిల్ ఫిల్టర్ మార్చండి.';

  @override
  String get svcDescAirFilter =>
      'గాలి బాగా వెళ్లేలా ఎయిర్ ఫిల్టర్ శుభ్రం చేయండి లేదా మార్చండి.';

  @override
  String get svcDescChain => 'రోడ్డు మురికి తుడిచి చైన్‌కు చైన్ లూబ్ వేయండి.';

  @override
  String get svcDescChainTension =>
      'చైన్ ఎంత లూజ్‌గా ఉందో చూసి, వెనుక యాక్సిల్ అలైన్ చేయండి.';

  @override
  String get svcDescTire => 'టైర్ గాలి, ట్రెడ్ అరుగుదల, రబ్బరు పగుళ్లు చూడండి.';

  @override
  String get svcDescRadiatorCoolant =>
      'రేడియేటర్ కూలెంట్ ఫ్లష్ చేసి మళ్లీ నింపండి.';

  @override
  String get svcDescFrontDiscPads => 'ముందు బ్రేక్ ప్యాడ్‌ల మందం చూడండి.';

  @override
  String get svcDescRearDrumPads =>
      'వెనుక బ్రేక్ ప్యాడ్‌లు లేదా డ్రమ్ బ్రేక్ షూలు చూడండి.';

  @override
  String get svcDescBrakeFluid =>
      'DOT బ్రేక్ ఫ్లూయిడ్ బ్లీడ్ చేసి మళ్లీ నింపండి.';

  @override
  String get svcDescSparkPlug =>
      'ఎలక్ట్రోడ్ గ్యాప్ చూడండి లేదా స్పార్క్ ప్లగ్‌లు మార్చండి.';

  @override
  String get svcDescBattery =>
      'టెర్మినల్ వోల్టేజ్, కనెక్షన్‌లు, చార్జ్ స్థితి టెస్ట్ చేయండి.';

  @override
  String get svcDescValveClearance =>
      'ఇన్‌టేక్ / ఎగ్జాస్ట్ వాల్వ్ క్లియరెన్స్ కొలిచి అడ్జస్ట్ చేయండి.';

  @override
  String get svcDescClutchCable =>
      'లివర్ ఫ్రీ-ప్లే చూసి క్లచ్ కేబుల్‌కు లూబ్ వేయండి.';

  @override
  String get svcDescThrottleCables =>
      'థ్రాటిల్ ప్లే, వదిలితే వెనక్కి వస్తుందో లేదో చూసి, కేబుల్స్‌కు లూబ్ వేయండి.';

  @override
  String get svcDescSuspension =>
      'వెనుక షాక్ డ్యాంపింగ్, లింకేజ్ పివట్ బుష్‌లు చూడండి.';

  @override
  String get svcDescForkSeals =>
      'ముందు ఫోర్క్ సీల్స్ నుంచి ఆయిల్ కారుతోందో చూసి, ఫోర్క్ ఆయిల్ మార్చండి.';

  @override
  String get svcDescBrakeRotors =>
      'బ్రేక్ డిస్క్ మందం కొలిచి, వంకర పోయిందో లేదో చూడండి.';

  @override
  String get svcDescWheelBearings =>
      'ముందు, వెనుక వీల్ బేరింగ్‌లలో ప్లే/గరుకుదనం ఉందో చూడండి.';

  @override
  String get svcDescDriveBelt => 'బెల్ట్ వంగడం, పళ్ల కండిషన్, టెన్షన్ చూడండి.';

  @override
  String get svcDescFuel =>
      'పెట్రోల్ ఫిల్లింగ్‌లు, ట్యాంక్ రేంజ్, పెట్రోల్ రకం ట్రాక్ చేయండి.';

  @override
  String get svcDescCustom => 'రైడర్ సొంతంగా పెట్టుకున్న మెయింటెనెన్స్ చెక్.';

  @override
  String get maintCatEngine => 'ఇంజిన్ & ఫ్లూయిడ్స్';

  @override
  String get maintCatDrivetrain => 'డ్రైవ్ & కంట్రోల్స్';

  @override
  String get maintCatBraking => 'బ్రేకింగ్ సిస్టమ్';

  @override
  String get maintCatChassisElectrical => 'ఛాసిస్ & ఎలక్ట్రికల్';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km దాటిపోయింది';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · ఇంకా $km kmలో';
  }

  @override
  String get noReviewsYet => 'ఇంకా రివ్యూలు లేవు';

  @override
  String get pickLocationMapFirst => 'ముందు మ్యాప్‌లో లొకేషన్ ఎంచుకోండి.';

  @override
  String get takeAPhoto => 'ఫోటో తీయండి';

  @override
  String get chooseFromGallery => 'గ్యాలరీ నుంచి ఎంచుకోండి';

  @override
  String get couldNotOpenCamera => 'కెమెరా లేదా గ్యాలరీ తెరుచుకోలేదు.';

  @override
  String get couldntLookThatSpot => 'ఆ చోటి వివరాలు దొరకలేదు — మీరే రాయండి.';

  @override
  String get photoDidntUploadSaving =>
      'ఫోటో అప్‌లోడ్ కాలేదు — అది లేకుండానే ప్లేస్ సేవ్ చేస్తున్నాం.';

  @override
  String couldNotAddPlace(Object e) {
    return 'ప్లేస్ జోడించలేకపోయాం: $e';
  }

  @override
  String get addPhotoOptional => 'ఫోటో జోడించండి (తప్పనిసరి కాదు)';

  @override
  String get shopfrontPictureMakesThis =>
      'షాప్ ముందు ఫోటో ఉంటే ఈ ప్లేస్ సులువుగా గుర్తుపట్టవచ్చు';

  @override
  String get couldntLoadThatPhoto => 'ఆ ఫోటో లోడ్ కాలేదు';

  @override
  String get replacePhoto => 'ఫోటో మార్చు';

  @override
  String get removePhoto => 'ఫోటో తీసేయి';

  @override
  String get addPlace => 'ప్లేస్ జోడించు';

  @override
  String get location => 'లొకేషన్';

  @override
  String get category => 'కేటగిరీ';

  @override
  String get nameStar => 'పేరు *';

  @override
  String get eGRahmanMotors => 'ఉదా. రెహమాన్ మోటార్స్';

  @override
  String get addressOptional => 'అడ్రస్ (తప్పనిసరి కాదు)';

  @override
  String get eGBesideOmuk => 'ఉదా. గవర్నమెంట్ స్కూల్ పక్కన, మీర్‌పూర్ 10';

  @override
  String get writeItWayYoud =>
      'ఫ్రెండ్‌కు చెప్పినట్లు రాయండి — ల్యాండ్‌మార్క్‌లు చెప్పండి, పక్కా పోస్టల్ అడ్రస్ కాదు. \"గవర్నమెంట్ స్కూల్ పక్కన\" లేదా \"మీర్‌పూర్ 10 సర్కిల్ దాటగానే\" అంటే ఇక్కడ చాలా ఎక్కువ ఉపయోగం.';

  @override
  String get lookingUp => 'వెతుకుతోంది…';

  @override
  String get usePinsArea => 'పిన్ ఏరియా వాడు';

  @override
  String get phoneOptional => 'ఫోన్ (తప్పనిసరి కాదు)';

  @override
  String get hoursOptional => 'తెరిచి ఉండే సమయం (తప్పనిసరి కాదు)';

  @override
  String get eG9am9pm => 'ఉదా. 9am - 9pm, లేదా 24/7';

  @override
  String get haventAddedAnyPlaces => 'మీరు ఇంకా ఏ ప్లేస్‌లూ జోడించలేదు';

  @override
  String verified(Object displayName) {
    return '$displayName · వెరిఫైడ్';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'మీరు ఇప్పటికే ఈ ప్లేస్‌కు రివ్యూ ఇచ్చారు.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'రివ్యూ వెళ్లలేదు: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'ఫోటోలు అప్‌లోడ్ కాలేదు ($e). మీ రివ్యూ అలాగే ఉంది — మళ్లీ ప్రయత్నించడానికి \"రివ్యూ పంపు\" నొక్కండి.';
  }

  @override
  String get place => 'ప్లేస్';

  @override
  String get placeNotFound => 'ప్లేస్ దొరకలేదు';

  @override
  String get addReview => 'మీ రివ్యూ జోడించండి';

  @override
  String get rateThisPlace => 'ఈ ప్లేస్‌కు రేటింగ్ ఇవ్వండి';

  @override
  String get shareExperience => 'మీ అనుభవం చెప్పండి...';

  @override
  String get submitReview => 'రివ్యూ పంపు';

  @override
  String get reviews => 'రివ్యూలు';

  @override
  String get noReviewsYetBe => 'ఇంకా రివ్యూలు లేవు — మొదటిది మీరే ఇవ్వండి!';

  @override
  String get officialPoint => 'అధికారిక పాయింట్';

  @override
  String get n00Reviews => '★ 0 (0 రివ్యూలు)';

  @override
  String get couldntOpenMapsApp => 'దారి చూపడానికి మ్యాప్స్ యాప్ తెరుచుకోలేదు';

  @override
  String get couldntOpenDialler => 'డయలర్ తెరుచుకోలేదు';

  @override
  String get call => 'కాల్';

  @override
  String get youLabel => 'మీరు';

  @override
  String get recordThisRideThrottleiq =>
      'ఈ రైడ్‌ను ThrottleIQలో రికార్డ్ చేయాలా?';

  @override
  String get mapsAppGivesDirections =>
      'దారి మీ మ్యాప్స్ యాప్ చూపిస్తుంది. అదే సమయంలో ThrottleIQ బ్యాక్‌గ్రౌండ్‌లో ట్రిప్ రికార్డ్ చేయగలదు.';

  @override
  String get recordGo => 'రికార్డ్ & గో';

  @override
  String get justDirections => 'దారి మాత్రమే';

  @override
  String get dontAskAgain => 'మళ్లీ అడగవద్దు';

  @override
  String get noNewPlacesFound => 'దగ్గర్లో కొత్త ప్లేస్‌లు దొరకలేదు';

  @override
  String couldNotImportNearby(Object e) {
    return 'దగ్గర్లోని ప్లేస్‌లు ఇంపోర్ట్ కాలేదు: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'OpenStreetMap నుంచి దగ్గర్లోని ప్లేస్‌లు ఇంపోర్ట్ చేయి';

  @override
  String get allFilter => 'అన్నీ';

  @override
  String get browseRoutes => 'రూట్‌లు చూడండి →';

  @override
  String get openSettings => 'సెట్టింగ్స్ తెరువు';

  @override
  String get placesCommunityNote =>
      'ఈ మ్యాప్‌ను మీలాంటి రైడర్లే తయారు చేస్తారు. మీ దగ్గరి రైడర్లు ఎన్ని ప్లేస్‌లు జోడిస్తే ఇది అంత బాగుంటుంది. మంచి మెకానిక్ షాప్ తెలుసా? జోడించండి.';

  @override
  String get inviteFriendsNote =>
      'ఫ్రెండ్స్‌తో రైడ్ ఇంకా బాగుంటుంది. మీతో రైడ్ చేసేవాళ్లను పిలవండి.';

  @override
  String inviteFriendsMessage(String url) {
    return 'నా రైడ్‌లను ThrottleIQలో రికార్డ్ చేస్తాను. డౌన్‌లోడ్ చేసుకుని నాతో రైడ్ చేయండి: $url';
  }

  @override
  String get noPlacesNearbyYet => 'దగ్గర్లో ఇంకా ప్లేస్‌లు లేవు';

  @override
  String get addGarageFuelPump =>
      'ఇతర రైడర్లకు సాయంగా మెకానిక్ షాప్, పెట్రోల్ బంక్, స్పేర్ పార్ట్స్ షాప్ లేదా బైకర్ కేఫ్ జోడించండి.';

  @override
  String get addPlaceLower => 'ప్లేస్ జోడించు';

  @override
  String get placesHubTabPlaces => 'ప్లేస్‌లు';

  @override
  String get placesHubTabRoutes => 'రూట్‌లు';

  @override
  String get placesHubTabSaved => 'సేవ్ చేసినవి';

  @override
  String get placesSearchHint => 'బంక్‌లు, మెకానిక్‌లు, బైకర్ కేఫ్‌లు వెతకండి…';

  @override
  String get placesClearSearch => 'సెర్చ్ క్లియర్ చేయి';

  @override
  String get placesFiltersTooltip => 'ఫిల్టర్లు';

  @override
  String get placesMapView => 'మ్యాప్';

  @override
  String get placesFullMap => 'ఫుల్-స్క్రీన్ మ్యాప్';

  @override
  String get placesExitFullMap => 'ఫుల్ స్క్రీన్ నుంచి బయటకు';

  @override
  String get placesListView => 'లిస్ట్';

  @override
  String get placesLocateMe => 'నా లొకేషన్‌కు తెచ్చు';

  @override
  String get placesRadiusLabel => 'ఎంత దూరం వరకు వెతకాలి';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'సార్ట్ చేయి';

  @override
  String get placesSortDistance => 'దగ్గరివి';

  @override
  String get placesSortRating => 'టాప్ రేటింగ్';

  @override
  String get placesVerifiedOnly => 'వెరిఫైడ్ ప్లేస్‌లు మాత్రమే';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQ టీమ్ చెక్ చేసినవి';

  @override
  String get placesFeaturesLabel => 'సౌకర్యాలు';

  @override
  String get placesFiltersReset => 'రీసెట్';

  @override
  String get placesNoMatches => 'సరిపోయే ప్లేస్‌లు లేవు';

  @override
  String get placesNoMatchesHint =>
      'ఇంకా ఎక్కువ దూరం, వేరే కేటగిరీ లేదా తక్కువ ఫిల్టర్లతో ప్రయత్నించండి.';

  @override
  String get placesClearFilters => 'ఫిల్టర్లు క్లియర్ చేయి';

  @override
  String placesWidenRadius(String km) {
    return '$km km వరకు వెతుకు';
  }

  @override
  String get placesSearchWider => 'ఇంకా దూరం వెతుకు';

  @override
  String placesSearchingWider(String km) {
    return 'ఇంకా దూరం వెతుకుతోంది: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km లోపు ఏమీ లేదు.';
  }

  @override
  String get placesWideSearchCapped =>
      'ప్రస్తుతానికి దూరపు సెర్చ్ లిమిట్ అయిపోయింది. దగ్గర్లోని ప్లేస్‌లు మాత్రమే చూపిస్తున్నాం; తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get placesWideSearchCoolDown =>
      'మళ్లీ దూరం వెతకడానికి ముందు కొన్ని సెకన్లు ఆగండి.';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQ రోజువారీ సర్వర్ లిమిట్ దాటింది, కాబట్టి దూరపు సెర్చ్ ప్రస్తుతం ఆఫ్‌లో ఉంది.';

  @override
  String get placesWideSearchFailed =>
      'ఇంకా దూరం వెతకలేకపోయాం. ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get placeTagOpen24h => '24/7 ఓపెన్';

  @override
  String get placeTagOctane95 => 'Octane 95';

  @override
  String get placeTagDigitalPayment => 'డిజిటల్ పేమెంట్';

  @override
  String get placeTagEfiDiagnostics => 'EFI డయాగ్నస్టిక్స్';

  @override
  String get placeTagPunctureRepair => 'పంక్చర్ రిపేర్';

  @override
  String get placeTagPaddockStand => 'ప్యాడాక్ స్టాండ్';

  @override
  String get placeTagGenuineParts => 'జెన్యూన్ పార్ట్స్';

  @override
  String get placeTagBikeParking => 'బైక్ పార్కింగ్';

  @override
  String get placeTagRestrooms => 'టాయిలెట్లు';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes నిమి';
  }

  @override
  String get placeVerifiedBadge => 'వెరిఫైడ్';

  @override
  String get placeRiderApproved => 'రైడర్లు మెచ్చినది';

  @override
  String get placeRiderApprovedHint =>
      'కనీసం 5 మంది ThrottleIQ రైడర్లు 4.5★ లేదా అంతకంటే ఎక్కువ ఇచ్చారు';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడర్లు',
      one: '1 రైడర్',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'సేవ్ చేయి';

  @override
  String get placeSavedLabel => 'సేవ్ అయింది';

  @override
  String get placeSavedSnack =>
      'సేవ్ అయింది — ఆఫ్‌లైన్‌లో కూడా \"సేవ్ చేసినవి\" ట్యాబ్‌లో చూడండి';

  @override
  String get placeUnsavedSnack => 'సేవ్ చేసిన ప్లేస్‌ల నుంచి తీసేశాం';

  @override
  String get placeSaveFailed => 'మీ సేవ్ చేసిన ప్లేస్‌లు అప్‌డేట్ కాలేదు';

  @override
  String radarWithin(String km) {
    return '$km km లోపు';
  }

  @override
  String get placesScanOsmTitle => 'ఇక్కడ ఇంకా ఏమీ మ్యాప్ కాలేదు';

  @override
  String get placesScanOsmBody =>
      'ఈ ఏరియాలోని పెట్రోల్ బంక్‌లు, మెకానిక్ షాప్‌లు, స్పేర్ పార్ట్స్ షాప్‌లను ఉచిత కమ్యూనిటీ మ్యాప్ అయిన OpenStreetMap నుంచి ThrottleIQ తేగలదు. మీరు నొక్కినప్పుడే ఇది జరుగుతుంది, ఒకే ప్లేస్‌ను రెండుసార్లు జోడించదు.';

  @override
  String get placesScanOsm => 'OpenStreetMap స్కాన్ చేయి';

  @override
  String get placesScanning => 'స్కాన్ అవుతోంది…';

  @override
  String get placesOsmDialogTitle => 'OpenStreetMap నుంచి ఇంపోర్ట్ చేయాలా?';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km లోపు OpenStreetMapలో ఉండి ThrottleIQలో ఇంకా లేని పెట్రోల్ బంక్‌లు, మెకానిక్ షాప్‌లు, స్పేర్ పార్ట్స్ షాప్‌లను జోడిస్తుంది. ఇప్పటికే ఉన్న ప్లేస్‌లు రెండోసారి రావు.';
  }

  @override
  String get placesOsmImportAction => 'ఇంపోర్ట్';

  @override
  String get placesMoreActions => 'మరిన్ని';

  @override
  String get placesAddedByMe => 'నేను జోడించిన ప్లేస్‌లు';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQకి మీ లొకేషన్ కనిపించడం లేదు';

  @override
  String get placesAllowLocation => 'లొకేషన్ అనుమతించు';

  @override
  String get placesGpsOffTitle => 'GPS ఆఫ్‌లో ఉంది';

  @override
  String get placesOfflineTitle => 'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు';

  @override
  String get placesOfflineBody =>
      'దగ్గర్లోని ప్లేస్‌లకు ఇంటర్నెట్ కావాలి. మీరు సేవ్ చేసిన ప్లేస్‌లు ఆఫ్‌లైన్‌లో కూడా పనిచేస్తాయి.';

  @override
  String get placesOpenSaved => 'సేవ్ చేసిన ప్లేస్‌లు తెరువు';

  @override
  String get savedPlacesEmptyTitle => 'ఇంకా సేవ్ చేసిన ప్లేస్‌లు లేవు';

  @override
  String get savedPlacesEmptyBody =>
      'ఏ ప్లేస్‌నైనా ఇక్కడ ఉంచడానికి దాని బుక్‌మార్క్ నొక్కండి. సేవ్ చేసిన ప్లేస్‌లు సిగ్నల్ లేకున్నా పనిచేస్తాయి.';

  @override
  String get savedPlacesContributedBody =>
      'ఇతర రైడర్ల కోసం మీరు జోడించిన చోట్లు చూడండి, మేనేజ్ చేయండి.';

  @override
  String get addPlaceFeaturesLabel => 'సౌకర్యాలు (తప్పనిసరి కాదు)';

  @override
  String get addPlaceFeaturesHint =>
      'తర్వాత వచ్చే రైడర్‌కు ఏం తెలిస్తే ఉపయోగం?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ప్లేస్‌లు',
      one: '1 ప్లేస్',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'ఎవరికి కనిపించాలో మార్చలేకపోయాం: $e';
  }

  @override
  String get deleteRouteQuestion => 'రూట్ డిలీట్ చేయాలా?';

  @override
  String get thisRemovesSavedRoute =>
      'సేవ్ చేసిన రూట్ పోతుంది. ఆ రూట్ తీసుకున్న రైడ్‌కు ఏమీ కాదు.';

  @override
  String get deleteRouteTitle => 'రూట్ డిలీట్ చేయి';

  @override
  String get routeNotFound => 'రూట్ దొరకలేదు';

  @override
  String get turns => 'మలుపులు';

  @override
  String get ridden => 'రైడ్ చేసింది';

  @override
  String get privateLabel => 'ప్రైవేట్';

  @override
  String get anyRiderCanFind => 'ఏ రైడర్ అయినా ఈ రూట్ కనుక్కుని రైడ్ చేయవచ్చు';

  @override
  String get onlyCanSeeThis => 'ఈ రూట్ మీకు మాత్రమే కనిపిస్తుంది';

  @override
  String get startNavigation => 'నావిగేషన్ స్టార్ట్ చేయి';

  @override
  String get turnByTurn => 'ప్రతి మలుపూ';

  @override
  String get derivedFromRecordedTrack =>
      'రికార్డ్ చేసిన ట్రాక్ నుంచి తీసినవి — దూరాలు రూట్ వెంబడి లెక్క.';

  @override
  String get sharedByAnotherRider => 'మరో రైడర్ షేర్ చేశారు';

  @override
  String sharedBy(Object value) {
    return '$value షేర్ చేశారు';
  }

  @override
  String get canRideItBut =>
      'మీరు దీనిపై రైడ్ చేయవచ్చు, కానీ దీన్ని క్రియేట్ చేసినవారు మాత్రమే మార్చగలరు లేదా డిలీట్ చేయగలరు.';

  @override
  String get locationPermissionOffSo =>
      'లొకేషన్ పర్మిషన్ ఆఫ్‌లో ఉంది, కాబట్టి మలుపులు ట్రాక్ చేయలేం. నావిగేట్ చేయడానికి సెట్టింగ్స్‌లో ఆన్ చేయండి.';

  @override
  String get locationServicesOffTurn =>
      'లొకేషన్ సర్వీసెస్ ఆఫ్‌లో ఉన్నాయి. నావిగేట్ చేయడానికి ఆన్ చేయండి.';

  @override
  String get thisRouteHasNo => 'ఈ రూట్‌లో ఫాలో అవ్వడానికి ట్రాక్ లేదు.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'రూట్ తప్పారు — లైన్ నుంచి $distanceM దూరం';
  }

  @override
  String get remaining => 'మిగిలింది';

  @override
  String get eta => 'ETA';

  @override
  String get end => 'ముగించు';

  @override
  String get etaUnderAMinute => '<1 నిమి';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes నిమి';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hoursగం $minutesనిమి';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance తర్వాత';
  }

  @override
  String get navArrivedStillRecording =>
      'మీరు చేరుకున్నారు — ఇంకా రికార్డ్ అవుతోంది';

  @override
  String get navGuidanceStoppedStillRecording =>
      'గైడెన్స్ ఆఫ్. మీ రైడ్ ఇంకా రికార్డ్ అవుతోంది.';

  @override
  String get navStopGuidance => 'గైడెన్స్ ఆపు';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns మలుపులు';
  }

  @override
  String get navRecordsRideExplainer =>
      'ఈ రూట్‌ను ఫాలో అయితే, అచ్చం రికార్డ్ బటన్ లాగే రైడ్ రికార్డ్ అవుతుంది.';

  @override
  String get navAttachExplainer =>
      'మీరు ఇప్పటికే రికార్డ్ చేస్తున్న రైడ్‌కు గైడెన్స్ జోడిస్తాం.';

  @override
  String get navStartRideAndGuide => 'రైడ్ స్టార్ట్ చేసి దారి చూపు';

  @override
  String get navGuideOnThisRide => 'ఈ రైడ్‌లో దారి చూపు';

  @override
  String followedRoutePill(Object name) {
    return '$name రూట్‌లో వెళ్లారు';
  }

  @override
  String get routes => 'రూట్‌లు';

  @override
  String get myRoutes => 'నా రూట్‌లు';

  @override
  String get discover => 'డిస్కవర్';

  @override
  String get noSavedRoutesYet => 'ఇంకా సేవ్ చేసిన రూట్‌లు లేవు';

  @override
  String get noPublicRoutesYet => 'ఇంకా పబ్లిక్ రూట్‌లు లేవు';

  @override
  String get finishRideThenTap =>
      'ఒక రైడ్ పూర్తి చేసి, షేర్ స్క్రీన్‌లో \"రూట్‌గా సేవ్ చేయి\" నొక్కండి.';

  @override
  String get publicRoutesOtherRiders =>
      'ఇతర రైడర్లు సేవ్ చేసే పబ్లిక్ రూట్‌లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× రైడ్ చేశారు';
  }

  @override
  String get thisRideHasNo => 'రూట్‌గా సేవ్ చేయడానికి ఈ రైడ్‌లో ట్రాక్ లేదు.';

  @override
  String get routeSaved => 'రూట్ సేవ్ అయింది';

  @override
  String get loadingTrack => 'ట్రాక్ లోడ్ అవుతోంది…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount పాయింట్లు';
  }

  @override
  String get routeName => 'రూట్ పేరు';

  @override
  String get eGDhakaMawa => 'ఉదా. హైదరాబాద్ – వికారాబాద్ మార్నింగ్ రైడ్';

  @override
  String get giveRouteName => 'రూట్‌కు పేరు పెట్టండి';

  @override
  String get roadSurfaceBestTime =>
      'రోడ్డు ఎలా ఉంది, ఏ టైమ్‌లో వెళ్లాలి, ఎక్కడ ఆగాలి…';

  @override
  String get saveRoute => 'రూట్ సేవ్ చేయి';

  @override
  String get topSpeed => 'టాప్ స్పీడ్';

  @override
  String get bestScore => 'బెస్ట్ స్కోర్';

  @override
  String get allRides => 'అన్ని రైడ్‌లు';

  @override
  String get noRidesYetDot => 'ఇంకా రైడ్‌లు లేవు.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCountలో $shownCount చూపిస్తోంది';
  }

  @override
  String get distanceLower => 'దూరం';

  @override
  String get topLower => 'టాప్';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount సడన్ బ్రేక్‌లు',
      one: '1 సడన్ బ్రేక్',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount కుదుపులు',
      one: '1 కుదుపు',
    );
    return '$_temp0 · $rapidAccelCount సడన్ యాక్సిలరేషన్ · $_temp1';
  }

  @override
  String get journey => 'మీ జర్నీ';

  @override
  String get goRideStartJourney =>
      'మీ జర్నీ మొదలుపెట్టడానికి ఒక రైడ్‌కు వెళ్లండి.';

  @override
  String get totalKm => 'మొత్తం km';

  @override
  String level(Object level, Object rank) {
    return 'లెవల్ $level · $rank';
  }

  @override
  String get distanceOverTime => 'దూరం ట్రెండ్';

  @override
  String get avgSpeedOverTime => 'సగటు వేగం ట్రెండ్';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCountలో $earnedCount సాధించారు';
  }

  @override
  String get avgSpeedLower => 'సగటు వేగం';

  @override
  String get topSpeedLower => 'టాప్ స్పీడ్';

  @override
  String get score => 'స్కోర్';

  @override
  String get recentRides => 'ఈమధ్య రైడ్‌లు';

  @override
  String get rides => 'మీ రైడ్‌లు';

  @override
  String shown(Object showing, Object total) {
    return '$totalలో $showing చూపిస్తోంది';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $badgesCountలో $earnedCount సాధించారు';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'మీరు: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'తర్వాత: $def — ఇంకా $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'అన్ని లెవల్స్ సాధించారు. ఇక్కడ ఇక మిగిలింది ఏమీ లేదు.';

  @override
  String earnedThreshold(Object threshold) {
    return 'సాధించారు. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold మీరు ఇప్పుడు $threshold2 $unitలో $progress దగ్గర ఉన్నారు.';
  }

  @override
  String get notEnoughRidesYet => 'ఇంకా సరిపడా రైడ్‌లు లేవు';

  @override
  String get ridesAnalyticsTab => 'అనలిటిక్స్';

  @override
  String get ridesHistoryTab => 'హిస్టరీ';

  @override
  String riderLevel(int level) {
    return 'లెవల్ $level';
  }

  @override
  String get chartDistancePerRide => 'ఒక్కో రైడ్ దూరం';

  @override
  String get chartWeeklyDistance => 'వారానికి దూరం';

  @override
  String get chartAvgSpeed => 'సగటు వేగం';

  @override
  String get chartTopSpeed => 'టాప్ స్పీడ్';

  @override
  String get chartRideDuration => 'రైడ్ సమయం';

  @override
  String get chartMovingVsStopped => 'కదిలింది vs ఆగింది';

  @override
  String get chartJamTime => 'ట్రాఫిక్‌లో ఇరుక్కున్న సమయం';

  @override
  String get chartRidingScore => 'రైడింగ్ స్కోర్';

  @override
  String get chartHardBraking => 'సడన్ బ్రేక్';

  @override
  String get chartRapidAccel => 'సడన్ యాక్సిలరేషన్';

  @override
  String get chartOverspeed => 'ఒక్కో రైడ్‌లో ఓవర్‌స్పీడ్ అలర్ట్‌లు';

  @override
  String get chartMaxLean => 'ఒక్కో రైడ్‌లో గరిష్ఠ లీన్ యాంగిల్';

  @override
  String get chartPeakG => 'ఒక్కో రైడ్‌లో గరిష్ఠ కార్నరింగ్ g';

  @override
  String get chartElevationGain => 'ఒక్కో రైడ్‌లో ఎక్కిన ఎత్తు';

  @override
  String get chartActivityCalendar => 'రైడ్ చేసిన రోజులు';

  @override
  String get chartHourOfDay => 'ఏ గంటలో ఎన్ని రైడ్‌లు';

  @override
  String get chartWeekday => 'వారంలో ఏ రోజు ఎన్ని రైడ్‌లు';

  @override
  String get chartDistanceByBike => 'ఒక్కో బైక్ దూరం';

  @override
  String get chartLongestRides => 'లాంగెస్ట్ రైడ్‌లు';

  @override
  String get analyticsRange7d => '7 రో';

  @override
  String get analyticsRange30d => '30 రో';

  @override
  String get analyticsRange90d => '90 రో';

  @override
  String get analyticsRange1y => '1 సం';

  @override
  String get analyticsRangeAll => 'మొత్తం';

  @override
  String get analyticsMin => 'కనిష్ఠం';

  @override
  String get analyticsMax => 'గరిష్ఠం';

  @override
  String get analyticsAvg => 'సగటు';

  @override
  String get analyticsTotal => 'మొత్తం';

  @override
  String get analyticsTrend => 'గతంతో పోలిస్తే';

  @override
  String get analyticsNoTrend => 'పాత డేటా లేదు';

  @override
  String get analyticsInsight => 'విశ్లేషణ';

  @override
  String get analyticsData => 'డేటా';

  @override
  String get analyticsDownloadData => 'డేటా డౌన్‌లోడ్ చేయి';

  @override
  String get analyticsExportFailed => 'డేటా ఎక్స్‌పోర్ట్ కాలేదు';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'తేదీ';

  @override
  String get analyticsColWeekOf => 'వారం మొదలు';

  @override
  String get analyticsColHour => 'గంట';

  @override
  String get analyticsColDay => 'రోజు';

  @override
  String get analyticsColBike => 'బైక్';

  @override
  String get analyticsColRides => 'రైడ్‌లు';

  @override
  String get analyticsColMoving => 'కదిలింది';

  @override
  String get analyticsColStopped => 'ఆగింది';

  @override
  String get analyticsColLateral => 'కార్నరింగ్';

  @override
  String get analyticsColAccel => 'యాక్సిలరేషన్';

  @override
  String get analyticsColBrake => 'బ్రేకింగ్';

  @override
  String get analyticsColClimb => 'ఎక్కింది';

  @override
  String get analyticsColDescent => 'దిగింది';

  @override
  String get analyticsUnitMin => 'నిమి';

  @override
  String get analyticsUnitRides => 'రైడ్‌లు';

  @override
  String get analyticsUnitEvents => 'సార్లు';

  @override
  String get analyticsUnknownBike => 'తెలియని బైక్';

  @override
  String get yearInReviewTitle => 'ఇయర్ ఇన్ రివ్యూ';

  @override
  String yearInReviewHeading(String year) {
    return 'రెండు చక్రాలపై నా $year';
  }

  @override
  String get yearInReviewLongestRide => 'లాంగెస్ట్ రైడ్';

  @override
  String get yearInReviewFavouriteBike => 'ఫేవరెట్ బైక్';

  @override
  String get yearInReviewShareFailed =>
      'ఇమేజ్ తయారు కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get yearInReviewLoadFailed => 'మీ రైడ్‌లు లోడ్ కాలేదు.';

  @override
  String get yearInReviewRideTime => 'రైడ్ చేసిన సమయం';

  @override
  String yearInReviewHours(String hours) {
    return '$hours గం';
  }

  @override
  String get yearInReviewBusiestMonth => 'ఎక్కువ రైడ్ చేసిన నెల';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$yearతో పోలిస్తే $change';
  }

  @override
  String get yearInReviewGetApp =>
      'ThrottleIQతో మీ రైడ్‌లు ఉచితంగా ట్రాక్ చేయండి. Google Playలో పొందడానికి స్కాన్ చేయండి.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'ఇప్పటివరకు రెండు చక్రాలపై నా $year';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$yearలో ఇదే సమయంతో పోలిస్తే $change';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'రెండు చక్రాలపై మీ $year రెడీ. చూసి షేర్ చేయడానికి నొక్కండి.';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQ అందించే రైడ్ రీక్యాప్';

  @override
  String get yearStoryFooter => 'Google Playలో ఉచితం';

  @override
  String get yearStoryDistanceKicker => 'రైడ్ చేసిన దూరం';

  @override
  String yearStoryEarthLaps(String laps) {
    return 'భూమి చుట్టూ $laps×';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return 'భూమి చుట్టూ దారిలో $percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'ఢాకా నుంచి కాక్స్ బజార్‌కు $times×';
  }

  @override
  String get yearStoryRidesKicker => 'ఈ ఏడాది రైడ్‌లు';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days వేర్వేరు రోజుల్లో',
      one: '1 రోజు',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'లాంగెస్ట్ స్ట్రీక్: వరుసగా $days రోజులు';
  }

  @override
  String get yearStoryTimeKicker => 'బైక్‌పై గడిపిన గంటలు';

  @override
  String get yearStoryHoursUnit => 'గం';

  @override
  String yearStoryTimeDays(String days) {
    return 'అంటే రాత్రింబవళ్లు కలిపి $days రోజులు';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'సగటు రైడ్: $minutes నిమి';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'ఆ నెలలో $distance రైడ్ చేశా';
  }

  @override
  String get yearStoryWeekdayKicker => 'రైడ్‌కు ఇష్టమైన రోజు';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'నా రైడ్‌లలో $percent%';
  }

  @override
  String get yearStoryClockKicker => 'నా రైడింగ్ గడియారం';

  @override
  String get yearStoryEarlyBird => 'ఎర్లీ బర్డ్';

  @override
  String get yearStoryDaylight => 'డేలైట్ క్రూజర్';

  @override
  String get yearStorySunset => 'సన్‌సెట్ ఛేజర్';

  @override
  String get yearStoryNightOwl => 'రాత్రి రాజా';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'నా రైడ్‌లలో $percent% తెల్లవారుజామున మొదలయ్యాయి';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'నా రైడ్‌లలో $percent% పట్టపగలే';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'నా రైడ్‌లలో $percent% సూర్యాస్తమయం వేళ మొదలయ్యాయి';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'నా రైడ్‌లలో $percent% చీకటి పడ్డాక మొదలయ్యాయి';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$dateన';
  }

  @override
  String yearStoryRoute(String name) {
    return 'రూట్: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return 'నా సగటు రైడ్ కంటే $times×';
  }

  @override
  String get yearStoryClimbKicker => 'ఎక్కిన మీటర్లు';

  @override
  String get yearStoryMetresUnit => 'మీ';

  @override
  String yearStoryEverestTimes(String times) {
    return 'ఎవరెస్ట్ శిఖరం $times×';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'ఎవరెస్ట్ శిఖరంలో $percent%';
  }

  @override
  String get yearStoryLeanKicker => 'గరిష్ఠ లీన్';

  @override
  String get yearStoryLeanNote => 'GPS ఆధారంగా అంచనా';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'నా $total రైడ్‌లలో $count';
  }

  @override
  String get yearStoryGrowthKicker => 'లెవల్ పెరిగింది';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year కంటే ఎక్కువ కిలోమీటర్లు';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$yearలో ఇదే సమయానికంటే ఎక్కువ కిలోమీటర్లు';
  }

  @override
  String get yearStoryMute => 'మ్యూజిక్ మ్యూట్';

  @override
  String get yearStoryUnmute => 'మ్యూజిక్ ప్లే చేయి';

  @override
  String get yearStoryNext => 'తర్వాతి పేజీ';

  @override
  String get yearStoryPrevious => 'ముందటి పేజీ';

  @override
  String get yearStoryReplay => 'మళ్లీ చూడు';

  @override
  String get yearStoryChooseYear => 'ఏడాది ఎంచుకో';

  @override
  String get yearStoryShareSlide => 'ఇది షేర్ చేయి';

  @override
  String get yearStoryVideoKicker => 'ఇంకో విషయం';

  @override
  String get yearStoryVideoTitle => 'మీ ఏడాది మొత్తం, ఒకే వీడియోలో';

  @override
  String yearStoryVideoBody(String seconds) {
    return 'మ్యూజిక్‌తో $seconds సెకన్లు, Reels, Shorts, Status సైజులో.';
  }

  @override
  String get yearStoryVideoCreate => 'వీడియో తయారు చేయి';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'మీ వీడియో తయారవుతోంది… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'ఈ స్క్రీన్ తెరిచే ఉంచండి.';

  @override
  String get yearStoryVideoShare => 'వీడియో షేర్ చేయి';

  @override
  String get yearStoryVideoSave => 'ఫోటోలలో సేవ్ చేయి';

  @override
  String get yearStoryVideoSaved => 'వీడియో మీ ఫోటోలలో సేవ్ అయింది.';

  @override
  String get yearStoryVideoFailed =>
      'వీడియో తయారు కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get analyticsTapForDetails => 'వివరాల కోసం చార్ట్ నొక్కండి';

  @override
  String get insightNotEnoughData => 'ఈ వ్యవధిలో ఇంకా సరిపడా రైడ్‌లు లేవు.';

  @override
  String insightTrendUp(String percent) {
    return 'గత వ్యవధి కంటే $percent% పెరిగింది.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'గత వ్యవధి కంటే $percent% తగ్గింది.';
  }

  @override
  String get insightTrendFlat => 'గత వ్యవధితో దాదాపు సమానం.';

  @override
  String insightPeakValue(String value, String date) {
    return 'మీ గరిష్ఠం $dateన $value.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'మీరు ఎక్కువగా $hour ప్రాంతంలో రైడ్ చేస్తారు.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'మీరు ఎక్కువగా రైడ్ చేసే రోజు $day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return 'మీ దూరంలో $percent% $bikeపైనే.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'మీరు వరుసగా $current రోజులు రైడ్ చేశారు. మీ రికార్డ్ $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'మీరు వరుసగా రైడ్ చేసిన గరిష్ఠ రోజులు $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'మీ లాంగెస్ట్ రైడ్ $dateన $value.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$total రైడ్‌లలో $clean రైడ్‌లలో ఒక్కటీ లేదు.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'మీ రైడింగ్ సమయంలో $percent% ఆగి ఉన్నారు.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'మీ గరిష్ఠ లీన్ $dateన సుమారు $value. ఇది GPS ఆధారంగా అంచనా, కాబట్టి ఒక ఐడియా కోసమే తీసుకోండి.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడ్‌లలో',
      one: '1 రైడ్‌లో',
    );
    return '$_temp0 మీరు మొత్తం $value ఎత్తు ఎక్కారు.';
  }

  @override
  String get cropPhoto => 'ఫోటో క్రాప్ చేయండి';

  @override
  String get free => 'ఫ్రీ';

  @override
  String get couldNotOpenThat => 'ఆ ఫోటో తెరుచుకోలేదు.';

  @override
  String get couldNotSaveCropped => 'క్రాప్ చేసిన ఫోటో సేవ్ కాలేదు.';

  @override
  String get done => 'పూర్తయింది';

  @override
  String get rotate => 'తిప్పు';

  @override
  String get pleaseDescribeProblemBefore => 'పంపే ముందు సమస్య ఏంటో రాయండి.';

  @override
  String get couldNotSendReport => 'రిపోర్ట్ వెళ్లలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get describeWhatHappenedUid =>
      'ఏం జరిగిందో రాయండి. మీ UID, యాప్ వెర్షన్ ఆటోమేటిక్‌గా చేరతాయి.';

  @override
  String get eGMessagesWouldnt =>
      'ఉదా. \"మెసేజ్‌లు వెళ్లడం లేదు — పర్మిషన్‌ల గురించి ఎర్రర్ వచ్చింది.\"';

  @override
  String get sending => 'పంపుతోంది…';

  @override
  String get sendReport => 'రిపోర్ట్ పంపు';

  @override
  String get startCaps => 'ప్రారంభం';

  @override
  String get finishCaps => 'ముగింపు';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'వేపాయింట్ #$selectedPointIndex / $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS పాయింట్లు • వేపాయింట్లు చూడటానికి రూట్ నొక్కండి';
  }

  @override
  String get saveRouteTitle => 'రూట్ సేవ్ చేయి';

  @override
  String get dragMapMovePin => 'పిన్ జరపడానికి మ్యాప్ లాగండి';

  @override
  String get noRouteRecorded => 'రూట్ రికార్డ్ కాలేదు';

  @override
  String get sortRecent => 'కొత్తవి';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMap నుంచి $count ప్లేస్‌లు ఇంపోర్ట్ అయ్యాయి',
      one: 'OpenStreetMap నుంచి 1 ప్లేస్ ఇంపోర్ట్ అయింది',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'మీరు ఆఫ్‌లైన్‌లో ఉన్నారు. ఇంటర్నెట్ కనెక్షన్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get errTimeout =>
      'చాలా సమయం పడుతోంది. ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get errNoPermission => 'దీన్ని చూడటానికి మీకు పర్మిషన్ లేదు.';

  @override
  String get errNotFound => 'అది దొరకలేదు — తొలగించి ఉండవచ్చు.';

  @override
  String get errTooManyRequests =>
      'ప్రస్తుతం చాలా మంది రైడర్లు వాడుతున్నందున ThrottleIQ డేటాబేస్‌పై లోడ్ ఎక్కువైంది. కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get overQuotaBar =>
      'ప్రస్తుతం చాలా మంది రైడర్లు వాడుతున్నందున ThrottleIQ డేటాబేస్‌పై లోడ్ ఎక్కువైంది. మీ డేటా ఈ ఫోన్‌లో సేఫ్‌గా ఉంది, ఆటోమేటిక్‌గా అప్‌లోడ్ అవుతుంది, సాధారణంగా ఒక రోజులోపు.';

  @override
  String get errNotReady =>
      'ఇది ఇంకా రెడీ కాలేదు. కొన్ని నిమిషాల తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get errLoadGeneric =>
      'లోడ్ చేయడంలో ఏదో సమస్య వచ్చింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get errUnknown => 'తెలియని ఎర్రర్ వచ్చింది';

  @override
  String get authUserNotFound =>
      'ఈ ఇమెయిల్‌తో అకౌంట్ లేదు. ముందు సైన్ అప్ చేయండి.';

  @override
  String get authWrongPassword => 'పాస్‌వర్డ్ తప్పు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get authInvalidEmail => 'ఇమెయిల్ అడ్రస్ సరిగ్గా లేదు.';

  @override
  String get authUserDisabled => 'ఈ అకౌంట్‌ను డిసేబుల్ చేశారు.';

  @override
  String get authOperationNotAllowed => 'ఇమెయిల్‌తో సైన్ ఇన్ ఎనేబుల్ కాలేదు.';

  @override
  String get authTooManyRequests =>
      'చాలాసార్లు లాగిన్ ప్రయత్నించారు. కాసేపటి తర్వాత మళ్లీ ప్రయత్నించండి.';

  @override
  String get authInvalidCredential => 'ఇమెయిల్ లేదా పాస్‌వర్డ్ తప్పు.';

  @override
  String get authEmailInUse => 'ఈ ఇమెయిల్‌తో ఇప్పటికే అకౌంట్ ఉంది.';

  @override
  String get authWeakPassword =>
      'పాస్‌వర్డ్ చాలా బలహీనంగా ఉంది. కనీసం 6 క్యారెక్టర్లు వాడండి.';

  @override
  String get authNetworkFailed =>
      'నెట్‌వర్క్ ఎర్రర్. మీ ఇంటర్నెట్ కనెక్షన్ చూసుకోండి.';

  @override
  String get authAccountExistsDifferent =>
      'ఈ ఇమెయిల్‌తో అకౌంట్ ఉంది, కానీ సైన్-ఇన్ పద్ధతి వేరు.';

  @override
  String get errNetworkFailed =>
      'నెట్‌వర్క్ కనెక్ట్ కాలేదు. మీ ఇంటర్నెట్ చూసుకోండి.';

  @override
  String get errPermissionDenied =>
      'పర్మిషన్ లేదు. మీ అకౌంట్ సెట్టింగ్స్ చూసుకోండి.';

  @override
  String get errGeneric => 'ఏదో సమస్య వచ్చింది. మళ్లీ ప్రయత్నించండి.';

  @override
  String get errLocationOff =>
      'లొకేషన్ ఆఫ్‌లో ఉంది. ఈ ఫీచర్ వాడటానికి ఫోన్ సెట్టింగ్స్‌లో GPS ఆన్ చేయండి.';

  @override
  String get errLocationPermission =>
      'ఈ ఫీచర్‌కు లొకేషన్ పర్మిషన్ కావాలి. సెట్టింగ్స్ → ThrottleIQలో ఇవ్వండి.';

  @override
  String get errLocationGeneric =>
      'మీ లొకేషన్ దొరకలేదు. GPS ఆన్‌లో ఉందో చూసి మళ్లీ ప్రయత్నించండి.';

  @override
  String authGeneric(String error) {
    return 'సైన్-ఇన్ ఎర్రర్: $error';
  }

  @override
  String get placeCatFuel => 'పెట్రోల్';

  @override
  String get placeCatGarage => 'మెకానిక్ షాప్';

  @override
  String get placeCatParts => 'పార్ట్స్';

  @override
  String get placeCatAiCamera => 'AI కెమెరా';

  @override
  String get placeCatPolice => 'పోలీస్ చెక్‌పోస్ట్';

  @override
  String get placeCatRecreation => 'రిలాక్స్';

  @override
  String get greetLateNight1 => 'అర్ధరాత్రి రైడ్‌లా?';

  @override
  String get greetLateNight2 => 'ఈ టైమ్‌లో రోడ్లన్నీ మీవే.';

  @override
  String get greetLateNight3 => 'నిద్ర రావడం లేదా? ఒక రైడ్ వేయండి.';

  @override
  String greetLateNight4(String name) {
    return 'రోడ్లన్నీ ఖాళీ, $name.';
  }

  @override
  String get greetLateNight5 => 'బయట మీరు తప్ప ఎవరూ లేరు.';

  @override
  String get greetEarlyMorning1 => 'ట్రాఫిక్ కంటే ముందే బయలుదేరండి.';

  @override
  String get greetEarlyMorning2 => 'కోల్డ్ స్టార్ట్, ఖాళీ రోడ్లు.';

  @override
  String get greetEarlyMorning3 => 'సూర్యోదయం రైడ్ ఫీలే వేరు.';

  @override
  String greetEarlyMorning4(String name) {
    return 'పొద్దున్నే లేచారా, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'అందరికంటే ముందు మీరే.';

  @override
  String greetMorning1(String name) {
    return 'గుడ్ మార్నింగ్, $name.';
  }

  @override
  String get greetMorning2 => 'మీరు రెడీ అంటే రెడీ.';

  @override
  String get greetMorning3 => 'ముందు కాఫీ, తర్వాత కార్నర్స్.';

  @override
  String get greetMorning4 => 'ఫుల్ ట్యాంక్, ఫ్రెష్ డే.';

  @override
  String greetMorning5(String name) {
    return 'ఎక్కడికి, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'గుడ్ ఆఫ్టర్‌నూన్, $name.';
  }

  @override
  String get greetAfternoon2 => 'రైడ్‌కు మంచి రోజు.';

  @override
  String get greetAfternoon3 => 'ఎండ వచ్చింది. రోడ్లు పిలుస్తున్నాయి.';

  @override
  String greetAfternoon4(String name) {
    return 'ఇంటికి లాంగ్ రూట్‌లోనా, $name?';
  }

  @override
  String get greetAfternoon5 => 'మెల్లగా జారుకోవడానికి కరెక్ట్ టైమ్.';

  @override
  String greetEvening1(String name) {
    return 'గుడ్ ఈవినింగ్, $name.';
  }

  @override
  String get greetEvening2 => 'గోల్డెన్ అవర్. పదండి.';

  @override
  String greetEvening3(String name) {
    return 'సన్‌సెట్ రైడ్‌కా, $name?';
  }

  @override
  String get greetEvening4 => 'పని అయిపోయింది. గేర్ వేసుకోండి.';

  @override
  String get greetEvening5 => 'రోజులో బెస్ట్ వెలుతురు ఇదే.';

  @override
  String get greetNight1 => 'నైట్ రైడర్.';

  @override
  String get greetNight2 => 'పడుకునే ముందు ఇంకో రైడ్?';

  @override
  String greetNight3(String name) {
    return 'ప్రశాంతమైన రోడ్లు, $name.';
  }

  @override
  String get greetNight4 => 'చల్లగాలి, ఖాళీ లేన్‌లు.';

  @override
  String greetNight5(String name) {
    return 'హెడ్‌లైట్ ఆన్ చేయండి, $name.';
  }

  @override
  String get greetingNameFallback => 'రైడర్';

  @override
  String get quote0Setup => 'మీ రైడ్,';

  @override
  String get quote0Payoff => 'ఇంకా స్మార్ట్‌గా.';

  @override
  String get quote1Setup => 'రెండు చక్రాలు,';

  @override
  String get quote1Payoff => 'ఒకే గుండె చప్పుడు.';

  @override
  String get quote2Setup => 'ప్రతి రైడ్,';

  @override
  String get quote2Payoff => 'రాసుకోదగ్గ ఒక కథ.';

  @override
  String get quote3Setup => 'థ్రాటిల్‌ను నమ్మండి,';

  @override
  String get quote3Payoff => 'రోడ్డును గౌరవించండి.';

  @override
  String get quote4Setup => 'ముందున్న రోడ్డే';

  @override
  String get quote4Payoff => 'మీకు కావాల్సిన ఒకే ఒక్క ప్లాన్.';

  @override
  String get quote5Setup => 'గాలితో దూసుకెళ్లండి,';

  @override
  String get quote5Payoff => 'రోడ్డు మీదే.';

  @override
  String get quote6Setup => 'స్మూత్ అంటేనే ఫాస్ట్.';

  @override
  String get quote6Payoff => 'ఫాస్ట్ అంటేనే స్మూత్.';

  @override
  String get quote7Setup => 'కొన్ని రోడ్లు';

  @override
  String get quote7Payoff => 'ఎప్పటికీ మర్చిపోలేం.';

  @override
  String get quote8Setup => 'హొరైజన్ వెంట పడండి,';

  @override
  String get quote8Payoff => 'రెడ్‌లైన్ వెంట కాదు.';

  @override
  String get quote9Setup => 'కిలోమీటర్లు తిరిగేకొద్దీ';

  @override
  String get quote9Payoff => 'బైక్ మీదవుతుంది.';

  @override
  String get quote10Setup => 'ప్రతి గేర్ మార్పూ';

  @override
  String get quote10Payoff => 'ఒక నిర్ణయమే.';

  @override
  String get quote11Setup => 'దూరం వెళ్లండి.';

  @override
  String get quote11Payoff => 'తెలివిగా వెళ్లండి.';

  @override
  String get quote12Setup => 'బెస్ట్ రైడ్‌లు';

  @override
  String get quote12Payoff => 'ప్లాన్ లేకుండానే మొదలవుతాయి.';

  @override
  String get quote13Setup => 'రెండు చక్రాలు,';

  @override
  String get quote13Payoff => 'అంతులేని రోడ్లు.';

  @override
  String get quote14Setup => 'ముందుకు సాగడమే';

  @override
  String get quote14Payoff => 'ఒక రకమైన స్వేచ్ఛ.';

  @override
  String get quote15Setup => 'రోడ్డును మీరు చదవండి,';

  @override
  String get quote15Payoff => 'అది మిమ్మల్ని చదివేలోపే.';

  @override
  String get noRatingsYet => 'ఇంకా రేటింగ్‌లు లేవు';

  @override
  String get statusOverdue => 'గడువు దాటింది';

  @override
  String get statusOk => 'ఓకే';

  @override
  String get crashSuspectedBadge => 'యాక్సిడెంట్ అనుమానం';

  @override
  String scoreValue(int score) {
    return 'స్కోర్ $score';
  }

  @override
  String get activePill => 'యాక్టివ్';

  @override
  String get captionLabel => 'క్యాప్షన్';

  @override
  String get commentsLabel => 'కామెంట్లు';

  @override
  String get ridersLabel => 'రైడర్లు';

  @override
  String get rankNewRider => 'కొత్త రైడర్';

  @override
  String get rankWeekendRider => 'వీకెండ్ రైడర్';

  @override
  String get rankSteadyCruiser => 'స్టెడీ క్రూజర్';

  @override
  String get rankRoadRegular => 'రోడ్ రెగ్యులర్';

  @override
  String get rankSeasonedRider => 'అనుభవం ఉన్న రైడర్';

  @override
  String get rankRoadMaster => 'రోడ్ మాస్టర్';

  @override
  String get tiersLabel => 'లెవల్స్';

  @override
  String get rankVeteran => 'వెటరన్';

  @override
  String get badgeFamFirstName => 'మొదటి రైడ్';

  @override
  String get badgeFamFirstAbout =>
      'ప్రతి రైడర్ మొదలయ్యేది ఇక్కడే — మీరు రికార్డ్ చేసిన మొదటి రైడ్.';

  @override
  String get badgeFamFirstReq => 'మీ మొదటి రైడ్ రికార్డ్ చేయండి.';

  @override
  String get badgeRungFirstRide => 'మొదటి రైడ్';

  @override
  String get badgeFamRidesName => 'రైడ్‌లు';

  @override
  String get badgeFamRidesAbout =>
      'ఇప్పటివరకు మీరు రికార్డ్ చేసిన మొత్తం రైడ్‌లు.';

  @override
  String badgeFamRidesReq(String n) {
    return '$n రైడ్‌లు రికార్డ్ చేయండి.';
  }

  @override
  String get badgeRungRides10 => '10 రైడ్‌లు';

  @override
  String get badgeRungRides25 => '25 రైడ్‌లు';

  @override
  String get badgeRungRides50 => '50 రైడ్‌లు';

  @override
  String get badgeRungRides100 => '100 రైడ్‌లు';

  @override
  String get badgeRungRides250 => '250 రైడ్‌లు';

  @override
  String get badgeFamDistanceName => 'దూరం';

  @override
  String get badgeFamDistanceAbout =>
      'మీరు రికార్డ్ చేసిన అన్ని రైడ్‌ల మొత్తం దూరం.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'మొత్తం $n km రైడ్ చేయండి.';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1,000 km';

  @override
  String get badgeRungKm2500 => '2,500 km';

  @override
  String get badgeRungKm5000 => '5,000 km';

  @override
  String get badgeFamLongRideName => 'లాంగెస్ట్ రైడ్';

  @override
  String get badgeFamLongRideAbout =>
      'మీరు రికార్డ్ చేసిన వాటిలో ఒక్క రైడ్‌లో వెళ్లిన గరిష్ఠ దూరం.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'ఒకే రైడ్‌లో $n km వెళ్లండి.';
  }

  @override
  String get badgeRungLongRide50 => 'డే ట్రిప్పర్';

  @override
  String get badgeRungLongRide100 => 'సెంచరీ';

  @override
  String get badgeRungLongRide200 => 'లాంగ్ హాలర్';

  @override
  String get badgeRungLongRide400 => 'టూరర్';

  @override
  String get badgeRungLongRide800 => 'ఐరన్ రైడర్';

  @override
  String get badgeFamSaddleTimeName => 'సాడిల్ టైమ్';

  @override
  String get badgeFamSaddleTimeAbout =>
      'మీరు రికార్డ్ చేసిన వాటిలో ఎక్కువసేపు సాగిన ఒక్క రైడ్ సమయం.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'రికార్డింగ్ ముగించకుండా $n గంటలు రైడ్ చేయండి.';
  }

  @override
  String get badgeRungSaddle1h => 'ఒక గంట';

  @override
  String get badgeRungSaddle2h => 'రెండు గంటలు';

  @override
  String get badgeRungSaddle4h => 'నాలుగు గంటలు';

  @override
  String get badgeRungSaddle8h => 'ఎనిమిది గంటలు';

  @override
  String get badgeFamNightName => 'నైట్ రైడర్';

  @override
  String get badgeFamNightAbout =>
      'రాత్రి 9 తర్వాత లేదా తెల్లవారుజామున 4 లోపు మొదలైన రైడ్‌లు.';

  @override
  String badgeFamNightReq(String n) {
    return 'రాత్రి 9 నుంచి తెల్లవారుజామున 4 మధ్య $n రైడ్‌లు మొదలుపెట్టండి.';
  }

  @override
  String get badgeRungNight1 => 'చీకటి పడ్డాక';

  @override
  String get badgeRungNight5 => 'రాత్రి రాజా';

  @override
  String get badgeRungNight25 => 'మూన్‌లైటర్';

  @override
  String get badgeRungNight50 => 'రాత్రి సంచారి';

  @override
  String get badgeFamEarlyName => 'ఎర్లీ బర్డ్';

  @override
  String get badgeFamEarlyAbout =>
      'తెల్లవారుజామున 4 నుంచి ఉదయం 7 మధ్య మొదలైన రైడ్‌లు.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'తెల్లవారుజామున 4 నుంచి ఉదయం 7 మధ్య $n రైడ్‌లు మొదలుపెట్టండి.';
  }

  @override
  String get badgeRungEarly1 => 'సన్‌రైజ్ రైడ్';

  @override
  String get badgeRungEarly5 => 'ఎర్లీ బర్డ్';

  @override
  String get badgeRungEarly25 => 'వేకువ రైడర్';

  @override
  String get badgeFamStreakName => 'స్ట్రీక్';

  @override
  String get badgeFamStreakAbout =>
      'రోజూ రైడ్ రికార్డ్ చేస్తూ వరుసగా సాగిన గరిష్ఠ రోజులు.';

  @override
  String badgeFamStreakReq(String n) {
    return 'వరుసగా $n రోజులు రైడ్ చేయండి.';
  }

  @override
  String get badgeRungStreak3 => '3 రోజుల స్ట్రీక్';

  @override
  String get badgeRungStreak7 => '7 రోజుల స్ట్రీక్';

  @override
  String get badgeRungStreak14 => '14 రోజుల స్ట్రీక్';

  @override
  String get badgeRungStreak30 => '30 రోజుల స్ట్రీక్';

  @override
  String get badgeFamSmoothName => 'స్మూత్‌నెస్';

  @override
  String get badgeFamSmoothAbout =>
      'మీ సగటు రైడింగ్ స్కోర్ — సడన్ బ్రేక్‌లు, సడన్ యాక్సిలరేషన్, కుదుపులు ఎంత తక్కువైతే స్కోర్ అంత ఎక్కువ.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'కనీసం 5 రైడ్‌లలో సగటున $n పాయింట్లు సాధించండి.';
  }

  @override
  String get badgeRungSmooth80 => 'స్టెడీ హ్యాండ్స్';

  @override
  String get badgeRungSmoothOperator => 'స్మూత్ ఆపరేటర్';

  @override
  String get badgeRungSmooth95 => 'సిల్క్';

  @override
  String get badgeRungSmooth98 => 'అలవోక';

  @override
  String get badgeUnitRides => 'రైడ్‌లు';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'గం';

  @override
  String get badgeUnitDays => 'రోజులు';

  @override
  String get badgeUnitPts => 'పాయింట్లు';

  @override
  String get badgeTierBronze => 'బ్రాంజ్';

  @override
  String get badgeTierSilver => 'సిల్వర్';

  @override
  String get badgeTierGold => 'గోల్డ్';

  @override
  String get badgeTierPlatinum => 'ప్లాటినం';

  @override
  String get badgeTierDiamond => 'డైమండ్';

  @override
  String get turnStart => 'ప్రారంభం';

  @override
  String get turnSlightLeft => 'కొంచెం ఎడమకు';

  @override
  String get turnLeft => 'ఎడమకు తిరగండి';

  @override
  String get turnSharpLeft => 'షార్ప్‌గా ఎడమకు';

  @override
  String get turnSlightRight => 'కొంచెం కుడికి';

  @override
  String get turnRight => 'కుడికి తిరగండి';

  @override
  String get turnSharpRight => 'షార్ప్‌గా కుడికి';

  @override
  String get turnUTurn => 'యూ-టర్న్ తీసుకోండి';

  @override
  String get turnStraight => 'నేరుగా వెళ్లండి';

  @override
  String get turnArrive => 'మీరు చేరుకున్నారు';

  @override
  String get compassNorth => 'ఉత్తరం';

  @override
  String get compassNorthEast => 'ఈశాన్యం';

  @override
  String get compassEast => 'తూర్పు';

  @override
  String get compassSouthEast => 'ఆగ్నేయం';

  @override
  String get compassSouth => 'దక్షిణం';

  @override
  String get compassSouthWest => 'నైరుతి';

  @override
  String get compassWest => 'పడమర';

  @override
  String get compassNorthWest => 'వాయవ్యం';

  @override
  String turnHead(String direction) {
    return '$direction వైపు వెళ్లండి';
  }

  @override
  String get notifChannelCrash => 'యాక్సిడెంట్ అలర్ట్‌లు';

  @override
  String get notifChannelCrashDesc =>
      'మీకు యాక్సిడెంట్ అయి ఉండవచ్చని ThrottleIQ అనుకున్నప్పుడు చూపిస్తుంది. డిసేబుల్ చేయవద్దు.';

  @override
  String get notifChannelRides => 'రైడ్ కన్ఫర్మేషన్‌లు';

  @override
  String get notifChannelRidesDesc =>
      'ఆటోమేటిక్‌గా గుర్తించిన రైడ్ ఏ బైక్‌పై చేశారో అడుగుతుంది.';

  @override
  String get notifChannelDigest => 'వీక్లీ సమ్మరీ';

  @override
  String get notifChannelDigestDesc => 'మీ వారం రైడింగ్ సమ్మరీ.';

  @override
  String get notifCrashTitle => 'యాక్సిడెంట్ జరిగి ఉండవచ్చు';

  @override
  String notifCrashBody(int seconds) {
    return 'మీరు బాగానే ఉంటే $seconds సెకన్లలో \"నేను బాగున్నాను\" నొక్కండి. ThrottleIQ మీ తరఫున ఎవరినీ సంప్రదించదు.';
  }

  @override
  String get notifImOk => 'నేను బాగున్నాను';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'రైడ్ గుర్తించాం — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'దీన్ని $bikeకు నమోదు చేశాం. కన్ఫర్మ్ చేయడానికి లేదా మార్చడానికి నొక్కండి.';
  }

  @override
  String get notifRecordingStoppedTitle => 'రికార్డింగ్ ఆగింది';

  @override
  String get notifRecordingStoppedBody =>
      'మీ ఫోన్ రైడ్ మధ్యలో ThrottleIQను ఆపేసింది. రైడ్ కొనసాగించడానికి నొక్కండి.';

  @override
  String get notifForgottenRideTitle => 'ఇంకా రైడ్‌లోనే ఉన్నారా?';

  @override
  String notifForgottenRideBody(String time) {
    return '$time నుంచి మీ బైక్ కదలలేదు. రైడ్‌ను అక్కడే ముగించడానికి ThrottleIQ తెరవండి.';
  }

  @override
  String get notifRecordingIdleBody =>
      'కాసేపటిగా మీ బైక్ కదలలేదు, అందుకే రికార్డింగ్ పాజ్ అయింది. ముగించడానికి ThrottleIQ తెరవండి.';

  @override
  String get notifConfirm => 'కన్ఫర్మ్';

  @override
  String get notifDigestTitle => 'ఈరోజు రోడ్డుపై';

  @override
  String get notifDigestTap => 'మీ రోజు ఎలా సాగిందో చూడటానికి నొక్కండి.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides రైడ్‌లు',
      one: '1 రైడ్',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడ్‌లకు బైక్ కన్ఫర్మ్ చేయాలి',
      one: '1 రైడ్‌కు బైక్ కన్ఫర్మ్ చేయాలి',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'అనామక యూసేజ్ స్టాట్స్ షేర్ చేయి';

  @override
  String get shareUsageStatsDesc =>
      'ఏ స్క్రీన్‌లు వాడుతున్నారు, రైడ్ స్టార్ట్ చేయడం లాంటి కొన్ని ముఖ్యమైన స్టెప్స్ మాత్రమే. మీ లొకేషన్, రైడ్‌లు, మెసేజ్‌లు లేదా పేరు ఎప్పుడూ కాదు — యాడ్స్ కూడా ఉండవు.';

  @override
  String get safeQrPrintAction => 'స్టిక్కర్ ప్రింట్ చేయి';

  @override
  String get safeQrStickerTitle => 'ఎమర్జెన్సీ మెడికల్ సమాచారం';

  @override
  String get safeQrStickerCaption =>
      'ఏ ఫోన్ కెమెరాతోనైనా స్కాన్ చేయండి. ఆఫ్‌లైన్‌లో పనిచేస్తుంది.';

  @override
  String get safeQrPrintFailed => 'ప్రింట్ విండో తెరుచుకోలేదు.';

  @override
  String get feedSortHot => 'హాట్';

  @override
  String get joinRideBadCode => 'ఆ కోడ్‌కు సరిపోయే రైడ్ లేదు.';

  @override
  String get joinRideAlreadyEnded => 'ఈ రైడ్ ఇప్పటికే ముగిసింది.';

  @override
  String get joinRideFull => 'ఈ రైడ్ ఫుల్ అయింది.';

  @override
  String get joinRideRemoved =>
      'రైడ్ క్రియేట్ చేసినవారు మిమ్మల్ని ఈ రైడ్ నుంచి తీసేశారు.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'ఒకేసారి $max మంది ఫ్రెండ్స్‌తోనే రైడ్ చేయగలరు.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'కలిసి రైడ్ చేయడానికి కనీసం 1 రైడర్‌ను ఎంచుకోండి.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'కనీసం $min మంది రైడర్లను ఎంచుకోండి — ఇంకా $short కావాలి.';
  }

  @override
  String get usernameRuleError =>
      'యూజర్‌నేమ్‌లో 3-20 క్యారెక్టర్లు ఉండాలి: అక్షరాలు, అంకెలు లేదా అండర్‌స్కోర్.';

  @override
  String get groupRideTalkButton => 'గ్రూప్ టాక్';

  @override
  String get groupRideLiveBannerTitle => 'మీరు లైవ్ గ్రూప్ రైడ్‌లో ఉన్నారు';

  @override
  String get groupRideLiveBannerAction => 'పుష్-టు-టాక్ తెరువు';

  @override
  String get groupRideRideStats => 'రైడ్ స్టాట్స్';

  @override
  String get maintSettingsTitle => 'మెయింటెనెన్స్ సెట్టింగ్స్';

  @override
  String get maintCustomizeChecks => 'చెక్‌లు కస్టమైజ్ చేయి';

  @override
  String get maintCustomizeChecksSubtitle =>
      'ఏం ట్రాక్ చేయాలో, ఎంత తరచుగానో ఎంచుకోండి';

  @override
  String get maintSyncOdometer => 'ఓడోమీటర్ సింక్ చేయి';

  @override
  String get maintSyncOdometerSubtitle =>
      'మీ బైక్ అసలు రీడింగ్‌కు తగ్గట్టు యాప్‌ను సరిచేయండి';

  @override
  String get maintResetLogSubtitle =>
      'ఒకేసారి చాలా ఐటమ్‌లు సర్వీస్ అయినట్లు మార్క్ చేయండి';

  @override
  String get maintDistanceUnits => 'దూరం యూనిట్లు';

  @override
  String get currencyTitle => 'కరెన్సీ';

  @override
  String get currencyHint => 'గుర్తు మాత్రమే మారుతుంది, మొత్తాలు మారవు.';

  @override
  String get maintRunningCosts => 'రన్నింగ్ ఖర్చు';

  @override
  String get maintRunningCostsEmpty =>
      'ఒక్కో రైడ్‌కు ఎంత ఖర్చవుతుందో చూడటానికి పెట్రోల్ ధర, మైలేజ్, సర్వీస్ ఖర్చులు ఇవ్వండి';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $unitకు $cost';
  }

  @override
  String get maintFuelPricePerLitre => 'లీటర్ ధర';

  @override
  String get maintFuelPricePerGallon => 'గ్యాలన్ ధర';

  @override
  String get maintAverageMileage => 'సగటు మైలేజ్';

  @override
  String get maintServiceCosts => 'సర్వీస్ ఖర్చులు';

  @override
  String get maintServiceCostsHint =>
      'సాధారణ ఖర్చు సెట్ చేయడానికి ఐటమ్ నొక్కండి. ఖర్చుతో సర్వీస్‌లు ఎంట్రీ చేశాక, వాటి సగటు వాడతాం.';

  @override
  String get maintTypicalCost => 'ఒక్కో సర్వీస్‌కు సాధారణ ఖర్చు';

  @override
  String get maintTypicalCostHelper =>
      'మీరు అసలు ఖర్చులు ఎంట్రీ చేసేవరకు రైడ్ ఖర్చు అంచనాకు వాడతాం.';

  @override
  String maintCostFromHistory(String cost) {
    return 'ఎంట్రీల సగటు $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'సాధారణంగా $cost';
  }

  @override
  String get maintCostNotSet => 'ఖర్చు సెట్ చేయలేదు';

  @override
  String get rideCostTitle => 'రైడ్ ఖర్చు';

  @override
  String get rideCostHint =>
      'ఈ రైడ్‌కు మీకు ఎంత ఖర్చయిందో చూడటానికి పెట్రోల్ ధర, మైలేజ్, సర్వీస్ ఖర్చులు ఇవ్వండి.';

  @override
  String get rideCostSetUp => 'సెటప్ చేయి';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'అంచనా · $distance km, $perKm/km చొప్పున';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'అంచనా · $distance mi, $rate చొప్పున';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'మీ మామూలు రైడింగ్‌తో పోలిస్తే పెట్రోల్ $change (ఈ రైడ్ ట్రాఫిక్, స్పీడ్ బట్టి)';
  }

  @override
  String get partOrderButton => 'ఆర్డర్';

  @override
  String partOrderTitle(String part) {
    return '$part ఆర్డర్ చేయండి';
  }

  @override
  String get partOrderTestingNotice =>
      'ఈ ఫీచర్‌ను టెస్ట్ చేస్తున్నాం. నిజమైన ఆర్డర్ వెళ్లదు, డబ్బు కట్ కాదు.';

  @override
  String get partOrderCod => 'క్యాష్ ఆన్ డెలివరీ';

  @override
  String get partOrderName => 'మీ పేరు';

  @override
  String get partOrderPhone => 'ఫోన్ నంబర్';

  @override
  String get partOrderAddress => 'డెలివరీ అడ్రస్';

  @override
  String get partOrderQuantity => 'ఎన్ని';

  @override
  String get partOrderRequired => 'తప్పనిసరి';

  @override
  String get partOrderPlace => 'డెమో ఆర్డర్ పెట్టు';

  @override
  String get partOrderPlacedTitle => 'డెమో ఆర్డర్ నమోదైంది';

  @override
  String get partOrderPlacedBody =>
      'ఈ ఫీచర్‌ను టెస్ట్ చేస్తున్నాం. ఆర్డర్ వెళ్లలేదు, డబ్బు కట్ కాలేదు.';

  @override
  String get noOtherRidersYet => 'చూపించడానికి ఇంకా వేరే రైడర్లు లేరు.';

  @override
  String get loadMore => 'మరిన్ని లోడ్ చేయి';

  @override
  String get loadOlderMessages => 'పాత మెసేజ్‌లు లోడ్ చేయి';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes నిమి రైడింగ్';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count మీరు రికార్డ్ చేయనివి',
      one: '1 మీరు రికార్డ్ చేయనిది',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'ఈరోజు';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడ్‌లు',
      one: '1 రైడ్',
      zero: 'ఇంకా రైడ్‌లు లేవు',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes నిమి రైడింగ్ · $jamMinutes నిమి ట్రాఫిక్‌లో ఆగారు';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'మీరు రికార్డ్ చేయని $count రైడ్‌లతో కలిపి',
      one: 'మీరు రికార్డ్ చేయని 1 రైడ్‌తో కలిపి',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'గుర్తించిన రైడ్‌లు మీ రైడ్‌ల లిస్ట్‌లో ఉంటాయి';

  @override
  String get autoDetectedBadge => 'ఆటో-డిటెక్ట్';

  @override
  String get autoDetectedReportHint =>
      'ఆటోమేటిక్‌గా గుర్తించిన రైడ్. ఇందులో సమస్య ఉంటే రిపోర్ట్ చేయడానికి నొక్కండి.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'సడన్ బ్రేక్ $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'దుమ్ము లేదా తడి రోడ్లు · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'ఆగి ఆగి ట్రాఫిక్ $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'మీ రైడింగ్‌కు తగ్గట్టు: ప్రతి $kmకి';
  }

  @override
  String get addCustomCheck => 'మీ సొంత చెక్ జోడించండి';

  @override
  String get advanceWarning => 'ముందస్తు వార్నింగ్';

  @override
  String get advanceWarningHelper =>
      '\"త్వరలో\" ఎప్పుడు మొదలవ్వాలి. డిఫాల్ట్ కోసం ఖాళీగా వదిలేయండి.';

  @override
  String get allGoodNothingDue => 'అన్నీ బాగున్నాయి, ఇప్పుడేమీ చేయించక్కర్లేదు';

  @override
  String allGoodUntil(String date) {
    return '~$date వరకు అన్నీ ఓకే';
  }

  @override
  String atOdometer(String km) {
    return '$km దగ్గర';
  }

  @override
  String get bundleBrakeService => 'బ్రేక్ సర్వీస్';

  @override
  String get bundleChainCare => 'చైన్ కేర్';

  @override
  String get bundleGeneralService => 'జనరల్ సర్వీసింగ్';

  @override
  String get bundleOilChange => 'ఆయిల్ చేంజ్';

  @override
  String get checkNotTracked =>
      'ట్రాక్ కావడం లేదు. రిమైండర్లు రావాలంటే \"చెక్‌లు కస్టమైజ్ చేయి\"లో ఆన్ చేయండి.';

  @override
  String comingUpNextDays(int days) {
    return 'రాబోయేవి · వచ్చే $days రోజులు';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'ప్రతి $unitకు, అన్నీ కలిపి';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'మొదట $first → తాజాగా $latest · సగటు $avg';
  }

  @override
  String get countingFromBaseline => 'లెక్క మొదలు: ';

  @override
  String get customCheckName => 'చెక్ పేరు';

  @override
  String get customChecksSection => 'మీ సొంత చెక్‌లు';

  @override
  String daysShort(int days) {
    return '$days రో';
  }

  @override
  String get daysUnit => 'రోజులు';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ఈ సర్వీస్‌లో నమోదు చేసిన మొత్తం $count ఐటమ్‌లు ఇక్కడ, క్లౌడ్‌లో డిలీట్ అవుతాయి.',
      one: 'నమోదు చేసిన ఐటమ్ ఇక్కడ, క్లౌడ్‌లో డిలీట్ అవుతుంది.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'సర్వీస్ డిలీట్ చేయాలా?';

  @override
  String get doneIt => 'చేయించాను';

  @override
  String dueInDays(int days) {
    return '~$days రోజుల్లో';
  }

  @override
  String get dueOverdue => 'గడువు దాటింది';

  @override
  String get dueToday => 'ఈరోజే';

  @override
  String get dueTomorrow => 'రేపు';

  @override
  String get editInterval => 'ఇంటర్వెల్ ఎడిట్';

  @override
  String get editVisitTitle => 'సర్వీస్ ఎడిట్';

  @override
  String everyNDays(int days) {
    return 'ప్రతి $days రోజులకు';
  }

  @override
  String get exportFailed =>
      'సర్వీస్ రికార్డ్ తయారు కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get exportNothingYet =>
      'ముందు ఒక సర్వీస్ ఎంట్రీ చేయండి. ఎక్స్‌పోర్ట్ చేయడానికి ఇంకా ఏమీ లేదు.';

  @override
  String get exportServiceRecord => 'సర్వీస్ రికార్డ్ ఎక్స్‌పోర్ట్';

  @override
  String get exportServiceRecordSubtitle =>
      'బైక్ కొనేవారికి లేదా మీ మెకానిక్‌కు, అన్ని సర్వీస్‌లు, రసీదులతో PDF';

  @override
  String freeServiceN(int n) {
    return 'ఫ్రీ సర్వీస్ #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'వారంటీలో $count ఫ్రీ సర్వీస్‌లు:',
      one: 'వారంటీలో 1 ఫ్రీ సర్వీస్:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'గ్యాలరీ';

  @override
  String groupAllGood(int count) {
    return 'అన్నీ ఓకే · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'రాబోయేవి · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'చూడాల్సినవి · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'వీటిని చెక్ చేయండి · $count';
  }

  @override
  String get intervalDaysLabel => 'లేదా ఎన్ని రోజులకు';

  @override
  String get intervalNeedKmOrDays => 'దూరం, రోజుల సంఖ్య, లేదా రెండూ ఇవ్వండి';

  @override
  String get intervalSection => 'ఇంటర్వెల్';

  @override
  String get intervalSourceTemplate => 'మీ బైక్ షెడ్యూల్ నుంచి';

  @override
  String get intervalSourceUser => 'మీరు సెట్ చేసింది';

  @override
  String get intervalWhicheverFirst => 'ఏది ముందొస్తే అప్పుడు చేయించాలి.';

  @override
  String get itemHistory => 'హిస్టరీ';

  @override
  String lastServiceLine(String details) {
    return 'చివరిది: $details';
  }

  @override
  String get lastServicedLabel => 'చివరిగా చేసింది: ';

  @override
  String limitsByDate(String date) {
    return '$date లోపు';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km లేదా $date, ఏది ముందొస్తే అది';
  }

  @override
  String get logItNow => 'ఇప్పుడే ఎంట్రీ చేయి';

  @override
  String get logVisitTitle => 'సర్వీస్ ఎంట్రీ చేయండి';

  @override
  String get maintAdaptSubtitle =>
      'ఆగి ఆగి ట్రాఫిక్, సడన్ బ్రేక్, గతుకుల రోడ్లకు తగ్గట్టు ఇంటర్వెల్స్ తగ్గించు';

  @override
  String get maintAdaptTitle => 'నా రైడింగ్‌కు తగ్గట్టు మార్చు';

  @override
  String maintAlertDueSoon(String item) {
    return '$item త్వరలో చేయించాలి';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item గడువు దాటింది';
  }

  @override
  String get maintDueToday => 'ఈరోజే చేయించాలి';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ఇంకా $days రోజులు',
      one: 'ఇంకా 1 రోజు',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'ఇంకా $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'ఇంకా $km లేదా $days రోజులు, ఏది ముందొస్తే అది';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days రోజుల క్రితమే చేయించాల్సింది',
      one: 'నిన్నే చేయించాల్సింది',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km దాటింది';
  }

  @override
  String get maintRemindersSubtitle =>
      'ఏదైనా చేయించాల్సి వచ్చినప్పుడు, పేపర్ల గడువు ముగిసే ముందు నాకు చెప్పు';

  @override
  String get maintRemindersTitle => 'మెయింటెనెన్స్ రిమైండర్లు';

  @override
  String get maintScheduleNotSet =>
      'సెటప్ చేయలేదు. మీ బైక్ షెడ్యూల్ ఎంచుకోవడానికి నొక్కండి';

  @override
  String get maintScheduleTitle => 'షెడ్యూల్, రైడింగ్ పరిస్థితులు';

  @override
  String get maintUnknownStatus =>
      'ఇంకా తెలియదు. చివరిగా ఎప్పుడు చేయించారో సెట్ చేయండి';

  @override
  String get markFixed => 'సరిచేశాను';

  @override
  String get moneyTitle => 'రన్నింగ్ ఖర్చు';

  @override
  String nextDueLine(String item, String when) {
    return 'తర్వాత: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'తర్వాతిది: $item';
  }

  @override
  String get notSure => 'సరిగ్గా తెలియదు';

  @override
  String get notifChannelMaintenance => 'మెయింటెనెన్స్';

  @override
  String get notifChannelMaintenanceDesc => 'సర్వీస్ రిమైండర్లు, పేపర్ల గడువు';

  @override
  String get odometerAtThatTime => 'అప్పటి ఓడోమీటర్';

  @override
  String get oilBrandLabel => 'వాడిన ఆయిల్';

  @override
  String get oilDetails => 'ఇంజిన్ ఆయిల్';

  @override
  String get oilGradeFull => 'ఫుల్ సింథటిక్';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'సుమారు ప్రతి $km $unit లేదా $days రోజులకు మార్చండి';
  }

  @override
  String get oilGradeMineral => 'మినరల్';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'తర్వాతి ఆయిల్ చేంజ్ $km $unit లేదా $days రోజులకు సెట్ అయింది';
  }

  @override
  String get oilGradeSemi => 'సెమీ-సింథటిక్';

  @override
  String get oneOffJob => 'వేరే పని (ఒక్కసారి మాత్రమే)';

  @override
  String get orJoiner => ' లేదా ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc గడువు ముగిసింది';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc గడువు $days రోజుల్లో ముగుస్తుంది';
  }

  @override
  String get paperworkDrivingLicence => 'డ్రైవింగ్ లైసెన్స్';

  @override
  String get paperworkEmpty =>
      'గడువు ముగిసేలోపు గుర్తుచేయడానికి మీ రోడ్ ట్యాక్స్, ఇన్సూరెన్స్, ఇతర పేపర్లు జోడించండి.';

  @override
  String get paperworkEmptyAbroad =>
      'గడువు ముగిసేలోపు గుర్తుచేయడానికి మీ రోడ్ ట్యాక్స్, ఇన్సూరెన్స్, ఇతర పేపర్లు జోడించండి.';

  @override
  String paperworkExpiredOn(String date) {
    return '$dateన గడువు ముగిసింది';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return '$dateన గడువు ముగుస్తుంది · ఇంకా $days రోజులు';
  }

  @override
  String paperworkExpiryValue(String date) {
    return '$dateన గడువు ముగుస్తుంది';
  }

  @override
  String get paperworkFitness => 'ఫిట్‌నెస్ సర్టిఫికెట్';

  @override
  String get paperworkInspection => 'ఫిట్‌నెస్ సర్టిఫికెట్';

  @override
  String get paperworkInsurance => 'ఇన్సూరెన్స్';

  @override
  String get paperworkPickExpiry => 'గడువు తేదీ ఎంచుకోండి';

  @override
  String get paperworkRegistration => 'రిజిస్ట్రేషన్ (RC)';

  @override
  String get paperworkRoadTax => 'రోడ్ ట్యాక్స్';

  @override
  String get paperworkTaxToken => 'రోడ్ ట్యాక్స్';

  @override
  String get paperworkTitle => 'పేపర్లు';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'సర్వీసింగ్ $maint + పెట్రోల్ $fuel';
  }

  @override
  String get pickDateOptional => 'తేదీ (తప్పనిసరి కాదు)';

  @override
  String get precheckAllGood => 'అన్నీ ఓకే';

  @override
  String get precheckChain => 'చైన్';

  @override
  String get precheckChainHint =>
      'సుమారు 2–3 cm లూజ్, లూబ్ వేసి ఉండాలి, ఎక్కడా టైట్ ఉండకూడదు';

  @override
  String get precheckControls => 'కంట్రోల్స్';

  @override
  String get precheckControlsHint =>
      'బ్రేక్‌లు, క్లచ్, థ్రాటిల్, కేబుల్స్ స్మూత్‌గా పనిచేయాలి';

  @override
  String get precheckInstructions =>
      'బైక్ చుట్టూ తిరిగి చూసి, సరిగ్గా లేనివి నొక్కండి. సుమారు 30 సెకన్లు.';

  @override
  String precheckIssueFlagged(String date) {
    return 'క్విక్ చెక్‌లో గుర్తించారు · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'చివరిగా $days రోజుల క్రితం చెక్ చేశారు',
      one: 'చివరిగా నిన్న చెక్ చేశారు',
      zero: 'ఈరోజు చెక్ చేశారు',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'లైట్లు';

  @override
  String get precheckLightsHint =>
      'హెడ్‌లైట్, టెయిల్ లైట్, బ్రేక్ లైట్, ఇండికేటర్లు, హారన్';

  @override
  String get precheckNeedsWork => 'చూడాల్సినవి';

  @override
  String get precheckNever =>
      'వారానికి ఒకసారి 30 సెకన్లు బైక్ చుట్టూ తిరిగి చూడండి';

  @override
  String get precheckOil => 'ఆయిల్ & ఫ్లూయిడ్స్';

  @override
  String get precheckOilHint =>
      'విండోలో ఆయిల్ లెవల్ కనిపించాలి, లీకేజీ ఉండకూడదు, బ్రేక్ ఫ్లూయిడ్ MIN పైన ఉండాలి';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సమస్యలు సేవ్ చేయి',
      one: '1 సమస్య సేవ్ చేయి',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'స్టాండ్‌లు';

  @override
  String get precheckStandsHint =>
      'సైడ్, సెంటర్ స్టాండ్‌లు స్ప్రింగ్‌తో వెనక్కి రావాలి';

  @override
  String get precheckTires => 'టైర్లు & వీల్స్';

  @override
  String get precheckTiresHint =>
      'గాలి, ట్రెడ్ బాగుండాలి, కోతలు, ఉబ్బులు ఉండకూడదు';

  @override
  String get precheckTitle => 'క్విక్ చెక్';

  @override
  String projectedDue(String date, String when) {
    return 'అంచనా: $date ($when)';
  }

  @override
  String get quickPicks => 'త్వరగా ఎంచుకోండి';

  @override
  String get receiptLabel => 'రసీదు';

  @override
  String get receiptPickFailed => 'ఆ ఫోటో జోడించలేకపోయాం.';

  @override
  String get remindMeLater => 'తర్వాత గుర్తుచేయి';

  @override
  String get removeCheck => 'చెక్ తీసేయి';

  @override
  String get ridingProfileNormal => 'ఎక్కువగా మంచి రోడ్లు';

  @override
  String get ridingProfileNormalHelper => 'మంచి రోడ్లపై సిటీ, హైవే రైడింగ్.';

  @override
  String get ridingProfileSevere => 'దుమ్ము, తడి లేదా పాడైన రోడ్లు';

  @override
  String get ridingProfileSevereHelper =>
      'కన్‌స్ట్రక్షన్ దుమ్ము, నీళ్లు నిలిచే వీధులు, గతుకుల పల్లె రోడ్లు. ఎయిర్ ఫిల్టర్, చైన్ త్వరగా చూడాల్సి వస్తుంది.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ఇంకా $days రోజులు',
      one: 'ఇంకా 1 రోజు',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'ఇంకా $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'ఇంకా $km లేదా $days రోజులు';
  }

  @override
  String rowOverBy(String km) {
    return '$km దాటింది';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days రోజులు దాటింది',
      one: '1 రోజు దాటింది',
      zero: 'ఈరోజే చేయించాలి',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'సర్వీస్ సేవ్ చేయి · $count ఐటమ్‌లు';
  }

  @override
  String get scheduleApproximate => 'సుమారు';

  @override
  String get scheduleVerified => 'మాన్యువల్ నుంచి';

  @override
  String get serviceRecordColCost => 'ఖర్చు';

  @override
  String get serviceRecordColDate => 'తేదీ';

  @override
  String get serviceRecordColOdometer => 'ఓడోమీటర్';

  @override
  String get serviceRecordColShop => 'మెకానిక్ షాప్';

  @override
  String get serviceRecordColWork => 'చేసిన పని';

  @override
  String get serviceRecordFooter =>
      'ఓనర్ సొంత రికార్డుల నుంచి ThrottleIQతో తయారైంది';

  @override
  String serviceRecordGenerated(String date) {
    return '$dateన తయారైంది';
  }

  @override
  String get serviceRecordTitle => 'సర్వీస్ రికార్డ్';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count సర్వీస్‌లు',
      one: '1 సర్వీస్',
    );
    return '$_temp0 · మొత్తం $total';
  }

  @override
  String get serviceVisit => 'సర్వీస్ విజిట్';

  @override
  String get setLastDone => 'చివరిగా ఎప్పుడో సెట్ చేయి';

  @override
  String get setLastDoneHelper =>
      'సుమారుగా చెప్పినా చాలు. కౌంట్‌డౌన్ ఎక్కడ మొదలవ్వాలో చెప్పడానికే ఇది.';

  @override
  String setLastDoneTitle(String item) {
    return '$item చివరిగా ఎప్పుడు చేయించారు?';
  }

  @override
  String get setupCardBody =>
      'మీ బైక్ షెడ్యూల్ ఎంచుకుని, ఆయిల్ చివరిగా ఎప్పుడు మార్చారో చెప్పండి, అప్పుడు ప్రతి గడువు తేదీ మీ బైక్‌కు తగ్గట్టు వస్తుంది.';

  @override
  String get setupCardTitle => 'మెయింటెనెన్స్ సెటప్ చేయండి';

  @override
  String get setupLastOilQuestion => 'ఆయిల్ చివరిగా ఎప్పుడు మార్చారు?';

  @override
  String get setupOilLabel => 'ఇంజిన్ ఆయిల్';

  @override
  String get setupOilUnknown => 'నాకు తెలియదు';

  @override
  String get setupOthersSame => 'మిగతావన్నీ కూడా ఆ సర్వీస్‌లోనే చేయించాను';

  @override
  String get setupResetIntervals => 'ప్రతి చెక్‌కు ఈ షెడ్యూల్ ఇంటర్వెల్స్ వాడు';

  @override
  String get setupResetIntervalsHelper =>
      'మీరు ఎడిట్ చేసిన ఇంటర్వెల్స్ స్థానంలో ఇవి వస్తాయి. ఆఫ్‌లో ఉంటే మీ ఎడిట్‌లు అలాగే ఉంటాయి.';

  @override
  String get setupRoadsLabel => 'మీ రోడ్లు';

  @override
  String get setupSave => 'సేవ్ చేసి నా మెయింటెనెన్స్ చూపించు';

  @override
  String get setupScheduleLabel => 'సర్వీస్ షెడ్యూల్';

  @override
  String get setupTelemetryNote =>
      'ట్రాఫిక్, బ్రేకింగ్ మీ రైడ్‌ల నుంచి కొలుస్తాం. సెట్టింగ్స్‌లో దాన్ని ఆఫ్ చేయవచ్చు.';

  @override
  String get setupTitle => 'మెయింటెనెన్స్ సెటప్';

  @override
  String get shopKindAuthorized => 'సర్వీస్ సెంటర్';

  @override
  String get shopKindLocal => 'లోకల్ మెకానిక్';

  @override
  String get shopKindSelf => 'నేనే చేసుకున్నా';

  @override
  String get shopNameHint => 'ఉదా. రహీమ్ మోటార్స్, ACI 3S మీర్‌పూర్';

  @override
  String get shopNameLabel => 'ఎక్కడ';

  @override
  String get showAllItems => 'అన్ని ఐటమ్‌లు చూపించు';

  @override
  String showMoreVisits(int count) {
    return 'ఇంకా $count చూపించు';
  }

  @override
  String get showTrackedOnly => 'ట్రాక్ చేసేవి మాత్రమే చూపించు';

  @override
  String snoozedFor(int days) {
    return 'సరే, $days రోజుల తర్వాత మళ్లీ వస్తుంది.';
  }

  @override
  String get spendOil => 'ఇంజిన్ ఆయిల్ & ఫిల్టర్';

  @override
  String get spendParts => 'ఇతర పార్ట్స్ & పని';

  @override
  String get spendVisits => 'సర్వీసింగ్ (విడి వివరాలు లేవు)';

  @override
  String get spentLast12Months => 'గత 12 నెలల ఖర్చు';

  @override
  String get statusUnknown => 'తెలియదు';

  @override
  String get today => 'ఈరోజు';

  @override
  String get undo => 'అన్‌డూ';

  @override
  String get upNext => 'తర్వాతిది';

  @override
  String get visitDetails => 'సర్వీస్ వివరాలు';

  @override
  String get visitPickSomething => 'చేయించిన వాటిలో కనీసం ఒకటి టిక్ చేయండి.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఐటమ్‌లు నమోదయ్యాయి',
      one: '1 ఐటమ్ నమోదైంది',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'మొత్తం బిల్లు (తప్పనిసరి కాదు)';

  @override
  String get visitUpdated => 'సర్వీస్ ఎంట్రీ అప్‌డేట్ అయింది';

  @override
  String get warnDaysBefore => 'ఎన్ని రోజుల ముందు';

  @override
  String warnKmBefore(String unit) {
    return 'ఎన్ని $unit ముందు';
  }

  @override
  String get whatWasDone => 'ఏం చేయించారు';

  @override
  String get odometerPhotoHelper => 'మీ ఫోటోలో కనిపించే రీడింగ్ టైప్ చేయండి.';

  @override
  String get forumPulse => 'పల్స్';

  @override
  String get forumHubs => 'హబ్‌లు';

  @override
  String get pulseFilterAll => 'అన్నీ';

  @override
  String get pulseFilterMyBikes => 'నా బైక్‌లు';

  @override
  String get pulseFilterHelp => 'సాయం & పరిష్కారాలు';

  @override
  String get pulseFilterDiy => 'DIY గైడ్‌లు';

  @override
  String get pulseFilterMostVoted => 'ఎక్కువ ఓట్లు';

  @override
  String get pulseFilterSaved => 'సేవ్ చేసినవి';

  @override
  String get pulseEmptyTitle => 'మీ పిట్ వాల్‌లో ఇంకా సందడి లేదు';

  @override
  String get pulseEmptyBody =>
      'కొన్ని హబ్‌లను ఫాలో అవ్వండి లేదా గ్యారేజ్‌లో మీ బైక్ జోడించండి, వాటి తాజా చర్చలు ఇక్కడికి వస్తాయి.';

  @override
  String get pulseExploreHubs => 'హబ్‌లు చూడండి';

  @override
  String get pulseNoPostsYet =>
      'మీ హబ్‌లలో ఇంకా చర్చలు లేవు. మీరే మొదలుపెట్టండి!';

  @override
  String get pulseNoMatches => 'ఈ ఫిల్టర్‌కు సరిపోయే పోస్ట్‌లు ఇంకా లేవు.';

  @override
  String get pulseNoSaved =>
      'ఏ పోస్ట్‌నైనా ఇక్కడ సేవ్ చేయడానికి దాని బుక్‌మార్క్ నొక్కండి.';

  @override
  String get savePost => 'పోస్ట్ సేవ్ చేయి';

  @override
  String get unsavePost => 'సేవ్ నుంచి తీసేయి';

  @override
  String get searchForumsHint => 'ఫోరమ్‌లు, బ్రాండ్‌లు, రైడర్లను వెతకండి';

  @override
  String get startDiscussion => 'చర్చ మొదలుపెట్టండి';

  @override
  String get createRiderClub => 'క్లబ్ క్రియేట్ చేయి';

  @override
  String get yourGarageHubs => 'మీ గ్యారేజ్';

  @override
  String get garageHubEmpty =>
      'ఓనర్లకు మాత్రమే ఉండే ట్రబుల్‌షూటింగ్, ట్యూనింగ్ చర్చలు తెరవడానికి గ్యారేజ్‌లో మీ బైక్ జోడించండి.';

  @override
  String get openGarage => 'గ్యారేజ్ తెరువు';

  @override
  String get askOwners => 'ఓనర్లను అడగండి';

  @override
  String get browseModelBoard => 'బోర్డ్ చూడండి';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count థ్రెడ్‌లు',
      one: '1 థ్రెడ్',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'బ్రాండ్ ప్యాడాక్‌లు';

  @override
  String get openPaddock => 'ప్యాడాక్ తెరువు';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రైడర్లు',
      one: '1 రైడర్',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'టాపిక్ బోర్డ్‌లు';

  @override
  String get communityClubs => 'రైడర్ క్లబ్‌లు';

  @override
  String get clubMaintainerBadge => 'మెయింటెయినర్';

  @override
  String get boardWrenchBench => 'రెంచ్ బెంచ్';

  @override
  String get boardWrenchBenchBlurb => 'మెయింటెనెన్స్, సర్వీసింగ్, DIY రిపేర్లు';

  @override
  String get boardSparkPlug => 'స్పార్క్ ప్లగ్ కార్నర్';

  @override
  String get boardSparkPlugBlurb => 'ఎలక్ట్రికల్, బ్యాటరీ, ECU ట్యూనింగ్';

  @override
  String get boardApexLab => 'అపెక్స్ ల్యాబ్';

  @override
  String get boardApexLabBlurb => 'రైడింగ్ స్కిల్స్, ట్రాక్ డేస్, కార్నరింగ్';

  @override
  String get boardTwoStroke => 'టూ-స్ట్రోక్ స్మోక్';

  @override
  String get boardTwoStrokeBlurb => 'క్లాసిక్ 2Tలు, కార్బ్‌లు, ప్రీమిక్స్';

  @override
  String get boardEngineRebuild => 'ఇంజిన్ రీబిల్డ్';

  @override
  String get boardEngineRebuildBlurb => 'టాప్ ఎండ్, బాటమ్ ఎండ్, మెషినింగ్';

  @override
  String get boardOilReviews => 'ఆయిల్ రివ్యూలు';

  @override
  String get boardOilReviewsBlurb =>
      'ఇంజిన్ ఆయిల్, గ్రేడ్‌లు, మార్చాల్సిన ఇంటర్వెల్స్';

  @override
  String get boardDirtTrails => 'డర్ట్ & ట్రైల్స్';

  @override
  String get boardDirtTrailsBlurb => 'ఆఫ్-రోడ్ బైక్‌లు, ట్రైల్ రైడింగ్';

  @override
  String get boardMileageLab => 'మైలేజ్ ల్యాబ్';

  @override
  String get boardMileageLabBlurb => 'మైలేజ్ టిప్స్, నిజమైన లెక్కలు';

  @override
  String openBrandForumNamed(String brand) {
    return '\"$brand\" బ్రాండ్ ఫోరమ్ తెరువు';
  }

  @override
  String get forumPostTypeLabel => 'పోస్ట్ రకం';

  @override
  String get forumPostTypeTroubleshoot => 'ట్రబుల్‌షూట్';

  @override
  String get forumPostTypeDiyGuide => 'DIY గైడ్';

  @override
  String get forumPostTypeGearReview => 'గేర్ రివ్యూ';

  @override
  String get forumPostTypeGeneral => 'జనరల్';

  @override
  String get forumTagSolved => 'పరిష్కారమైంది';

  @override
  String get forumTagHelpNeeded => 'సాయం కావాలి';

  @override
  String get forumTagGuide => 'గైడ్';

  @override
  String get forumTagGear => 'గేర్';

  @override
  String get forumAttachMyBike => 'ఈ పోస్ట్‌లో నా బైక్ చూపించు';

  @override
  String get forumNoBikeToAttach =>
      'మీ పోస్ట్‌లలో చూపించడానికి గ్యారేజ్‌లో బైక్ జోడించండి.';

  @override
  String get forumAttachmentRide => 'రైడ్ సమ్మరీ';

  @override
  String get forumAttachmentMaintenance => 'మెయింటెనెన్స్ లాగ్';

  @override
  String get forumRemoveAttachment => 'అటాచ్‌మెంట్ తీసేయి';

  @override
  String attachmentSharedFrom(String name) {
    return '$name సొంత లాగ్ నుంచి షేర్ చేశారు.';
  }

  @override
  String get forumAcceptedSolution => 'అంగీకరించిన పరిష్కారం';

  @override
  String get forumAcceptSolution => 'పరిష్కారంగా అంగీకరించు';

  @override
  String get forumUnacceptSolution => 'పరిష్కారం నుంచి తీసేయి';

  @override
  String get forumMarkSolved => 'పరిష్కారమైందని మార్క్ చేయి';

  @override
  String get forumReopen => 'మళ్లీ తెరువు';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'పరిష్కారం అప్‌డేట్ కాలేదు: $e';
  }

  @override
  String get shareToForum => 'ఫోరమ్‌లో షేర్ చేయి';

  @override
  String rideAttachmentTitle(String date) {
    return '$date రైడ్';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'ఫోటోలు జోడించు ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count పోస్ట్‌లు',
      one: '1 పోస్ట్',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'ఫోటో(లు) అప్‌లోడ్ కాలేదు: $e';
  }

  @override
  String get chatTyping => 'టైప్ చేస్తున్నారు…';

  @override
  String get signOutFailed => 'సైన్ అవుట్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get deleteAccountFailed =>
      'మీ అకౌంట్ డిలీట్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get deleteAccountOffline =>
      'కనెక్షన్ లేదు. మీ ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get updateRequiredTitle => 'అప్‌డేట్ అవసరం';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ ఈ వెర్షన్ ఇక సర్వర్‌తో పనిచేయదు. యాప్ వాడటం కొనసాగించడానికి లేటెస్ట్ వెర్షన్ ఇన్‌స్టాల్ చేయండి.';

  @override
  String get updateRequiredAction => 'లేటెస్ట్ వెర్షన్ పొందండి';

  @override
  String get updateRequiredPlayAction => 'Google Playలో అప్‌డేట్ చేయి';

  @override
  String get updateRequiredExportRides => 'నా రైడ్‌ల ఎక్స్‌పోర్ట్';

  @override
  String get updateRequiredNoRidesToExport =>
      'ఎక్స్‌పోర్ట్ చేయడానికి ఈ ఫోన్‌లో రైడ్‌లు లేవు.';

  @override
  String get sideloadBlockedTitle =>
      'ThrottleIQను Google Play నుంచి ఇన్‌స్టాల్ చేయండి';

  @override
  String get sideloadBlockedBody =>
      'ThrottleIQ ఈ కాపీ Google Play నుంచి ఇన్‌స్టాల్ అవ్వలేదు (ఉదాహరణకు, మీరు డౌన్‌లోడ్ చేసిన లేదా సొంతంగా బిల్డ్ చేసిన APK), కాబట్టి ఇది సర్వర్‌కు కనెక్ట్ కాలేదు. Google Play నుంచి ఇన్‌స్టాల్ చేయండి, లేదా డెమో మోడ్‌లో చూడండి.';

  @override
  String get sideloadBlockedPlayAction => 'Play Store తెరువు';

  @override
  String get sideloadBlockedTesting =>
      'మీ ఫోన్‌లో Google Play లేదా? సాయం కోసం WhatsAppలో (01327045005) మెసేజ్ చేయండి.';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsAppలో మెసేజ్ చేయి';

  @override
  String get sideloadBlockedDemoAction => 'డెమో మోడ్ చూడండి';

  @override
  String get reauthRequiredTitle => 'ఇది మీరేనని కన్ఫర్మ్ చేయండి';

  @override
  String get reauthRequiredBody =>
      'మీ భద్రత కోసం, అకౌంట్ డిలీట్ చేయడానికి మీ పాస్‌వర్డ్ కన్ఫర్మ్ చేయండి.';

  @override
  String get reauthWrongPassword => 'ఆ పాస్‌వర్డ్ తప్పు.';

  @override
  String get reauthFailed =>
      'మీరేనని కన్ఫర్మ్ చేయలేకపోయాం. అకౌంట్ డిలీట్ కాలేదు.';

  @override
  String get navGarageLabel => 'గ్యారేజ్';

  @override
  String get archiveAlsoDelete => 'ఇవి కూడా డిలీట్ చేయి (తప్పనిసరి కాదు):';

  @override
  String get archiveOptSharedRides => 'షేర్ చేసిన రైడ్‌లు';

  @override
  String get archiveOptSharedRidesHint =>
      'ఈ బైక్ రైడ్‌లను కమ్యూనిటీ ఫీడ్ నుంచి తీసేస్తుంది.';

  @override
  String get archiveOptMiles => 'లెక్కించిన దూరం';

  @override
  String get archiveOptMilesHint =>
      'ఈ బైక్ దూరం, రైడ్ కౌంటర్లను రీసెట్ చేస్తుంది. రైడ్‌లు మీ హిస్టరీలో ఉంటాయి.';

  @override
  String get archiveOptServiceLogs => 'సర్వీస్ లాగ్‌లు';

  @override
  String get archiveOptServiceLogsHint =>
      'ఈ బైక్ మెయింటెనెన్స్ హిస్టరీని డిలీట్ చేస్తుంది.';

  @override
  String get archiveOptPhotos => 'ఫోటోలు';

  @override
  String get archiveOptPhotosHint => 'బైక్ ఫోటో, సర్వీస్ రసీదులను తీసేస్తుంది.';

  @override
  String get archiveBikeConfirm => 'బైక్ ఆర్కైవ్ చేయి';

  @override
  String get bikeArchivedTitle => 'బైక్ ఆర్కైవ్ అయింది';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike ఆర్కైవ్ అయింది. ఇప్పటి నుంచి మూడు నెలల తర్వాత, $dateన బైక్, దాని రైడ్‌లు, లాగ్‌లు అన్నీ శాశ్వతంగా డిలీట్ అవుతాయి. అప్పటివరకు మీరు దాన్ని అన్‌ఆర్కైవ్ చేయవచ్చు, దాని డేటా కాపీ డౌన్‌లోడ్ చేసుకోవచ్చు, లేదా ఇప్పుడే డిలీట్ చేయవచ్చు.';
  }

  @override
  String get downloadLocalCopy => 'ఫోన్‌లోకి కాపీ డౌన్‌లోడ్ చేయి';

  @override
  String get deleteNowAction => 'ఇప్పుడే డిలీట్ చేయి';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days రోజుల్లో',
      one: '1 రోజులో',
      zero: 'ఒక రోజులోపే',
    );
    return '$_temp0 డిలీట్ అవుతుంది';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'ఎక్స్‌పోర్ట్ కాలేదు: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'షేర్ చేసిన రైడ్‌లను తీసేయలేకపోయాం, కాబట్టి బైక్ ఆర్కైవ్ కాలేదు. ఇంటర్నెట్ చూసుకుని మళ్లీ ప్రయత్నించండి.';

  @override
  String get badgeHowToEarn => 'ఎలా సాధించాలి';

  @override
  String badgeEarnedOn(String date) {
    return '$dateన సాధించారు';
  }

  @override
  String get badgeEarnedStatus => 'సాధించారు';

  @override
  String get badgeLockedStatus => 'లాక్‌లో ఉంది';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'ఇంకా $remaining $unit';
  }

  @override
  String get badgeShareAction => 'షేర్ చేయి';

  @override
  String badgeShareText(String badge) {
    return 'నేను ThrottleIQలో $badge బ్యాడ్జ్ సాధించాను.';
  }

  @override
  String get badgeViewDetails => 'వివరాల కోసం నొక్కండి';

  @override
  String tourStepCounter(int current, int total) {
    return '$totalలో $currentవ స్టెప్';
  }

  @override
  String get tourBack => 'వెనక్కి';

  @override
  String get tourNext => 'తర్వాత';

  @override
  String get tourFinish => 'రైడింగ్ మొదలుపెట్టండి';

  @override
  String get tourShowMeLive => 'ఆ స్క్రీన్ చూపించు';

  @override
  String get tourRecordTitle => 'రెడీ, సెట్, రైడ్';

  @override
  String get tourRecordSubtitle =>
      'అన్నీ మొదలయ్యేది రికార్డ్ ట్యాబ్‌లోనే: బైక్ ఎంచుకోండి, ఎలా రైడ్ చేయాలో చూసుకోండి, బయలుదేరండి.';

  @override
  String get tourRecordBikeTitle => 'మీ యాక్టివ్ బైక్';

  @override
  String get tourRecordBikeBody =>
      'పైన ఉన్న బైక్ కార్డులోని బైక్‌కే ఈ రైడ్ లెక్కలోకి వస్తుంది. బైక్ మార్చడానికి దాన్ని నొక్కండి.';

  @override
  String get tourRecordModeTitle => 'సోలో లేదా గ్రూప్';

  @override
  String get tourRecordModeBody =>
      'సోలోగా రైడ్ చేయండి, లేదా గ్రూప్ రైడ్ స్టార్ట్ చేసి ఫ్రెండ్స్‌ను పిలవండి లేదా జాయిన్ కోడ్ షేర్ చేయండి.';

  @override
  String get tourRecordStartTitle => 'నొక్కి పట్టుకుని స్టార్ట్ చేయండి';

  @override
  String get tourRecordStartBody =>
      'స్టార్ట్ రింగ్‌ను నొక్కి పట్టుకోండి, పొరపాటున తగిలితే రైడ్ స్టార్ట్ అవ్వదు.';

  @override
  String get tourCockpitTitle => 'మీ లైవ్ కాక్‌పిట్';

  @override
  String get tourCockpitSubtitle =>
      'స్టార్ట్ చేయగానే, ఒక్క చూపులో చదవగలిగే కాక్‌పిట్ స్క్రీన్ మీదికి వస్తుంది.';

  @override
  String get tourCockpitLocation => 'రికార్డ్ › రైడ్ స్టార్ట్';

  @override
  String get tourCockpitGaugesTitle => 'ఒక్క చూపులో స్పీడ్';

  @override
  String get tourCockpitGaugesBody =>
      'పెద్దగా కనిపించే లైవ్ స్పీడ్, దూరం, సగటు వేగం, హ్యాండిల్‌బార్ మౌంట్ నుంచే చదవవచ్చు. ఎప్పుడైనా పాజ్ చేయండి, కొనసాగించండి లేదా ముగించండి.';

  @override
  String get tourCockpitShareTitle => 'మీ లైవ్ లొకేషన్ షేర్ చేయండి';

  @override
  String get tourCockpitShareBody =>
      'మీ రైడ్‌ను ఫాలో అయ్యేలా ఫ్యామిలీకి లైవ్ లింక్ పంపండి. రైడ్ ముగియగానే అది ఆగిపోతుంది.';

  @override
  String get tourCockpitSafetyTitle => 'రైడ్ అలర్ట్‌లు';

  @override
  String get tourCockpitSafetyBody =>
      'ఓవర్‌స్పీడ్, సడన్ బ్రేక్, అలసట గురించి వార్నింగ్ వస్తుంది. ThrottleIQ ఇంకా యాక్సిడెంట్‌లను గుర్తించదు, మీ తరఫున ఎవరినీ సంప్రదించదు.';

  @override
  String get tourAutoTitle => 'ఆటో ట్రాకింగ్';

  @override
  String get tourAutoSubtitle =>
      'స్టార్ట్ నొక్కడం మర్చిపోయారా? ThrottleIQ మీ రైడ్‌లను గుర్తించి మీ కోసం నమోదు చేయగలదు.';

  @override
  String get tourAutoLocation => 'గ్యారేజ్ › సెట్టింగ్స్';

  @override
  String get tourAutoDetectTitle => 'ఒక్కసారి ఆన్ చేస్తే చాలు';

  @override
  String get tourAutoDetectBody =>
      'సెట్టింగ్స్‌లో \"రైడ్‌లను ఆటోమేటిక్‌గా గుర్తించు\" ఆన్ చేయండి, మీరు బయలుదేరగానే రికార్డింగ్ దానంతటదే మొదలవుతుంది.';

  @override
  String get tourAutoFilterTitle => 'చిన్న ట్రిప్‌లు వదిలేస్తుంది';

  @override
  String get tourAutoFilterBody =>
      'నడక, చాలా చిన్న ట్రిప్‌లను వదిలేస్తుంది. బస్సు లేదా కారు ట్రిప్ రికార్డ్ అయ్యే అవకాశం ఉంది: దాన్ని డిలీట్ చేస్తే దాని దూరం మీ బైక్ లెక్క నుంచి పోతుంది.';

  @override
  String get tourAutoHistoryTitle => 'గుర్తించినవి చూసుకోండి';

  @override
  String get tourAutoHistoryBody =>
      'గుర్తించిన రైడ్‌లు మీ రైడ్‌ల లిస్ట్‌లో కనిపిస్తాయి. ఒకటి తెరిచి చెక్ చేయండి లేదా డిలీట్ చేయండి.';

  @override
  String get tourRidesTitle => 'మీ రైడింగ్, అంకెల్లో';

  @override
  String get tourRidesSubtitle =>
      'రైడ్‌లు ట్యాబ్ ప్రతి ట్రిప్‌నూ ట్రెండ్‌లు, స్కోర్, బ్యాడ్జ్‌లుగా మారుస్తుంది.';

  @override
  String get tourRidesScoreTitle => 'స్కోర్, రైడర్ ర్యాంక్';

  @override
  String get tourRidesScoreBody =>
      'మీరు ఎంత స్మూత్‌గా రైడ్ చేస్తారో మీ స్కోర్ చూపిస్తుంది. మీరు వెళ్లే దూరంతో మీ ర్యాంక్ పెరుగుతుంది.';

  @override
  String get tourRidesChartsTitle => 'ట్రెండ్ చార్ట్‌లు';

  @override
  String get tourRidesChartsBody =>
      'దూరం, స్పీడ్ కాలక్రమంలో ఎలా మారాయో చూడటానికి అనలిటిక్స్ ట్యాబ్ తెరవండి. హిస్టరీలో \"అన్ని రైడ్‌లు\" తెరిచి సార్ట్ చేయండి, ఏ రైడ్ సమ్మరీ అయినా చూడండి.';

  @override
  String get tourRidesBadgesTitle => 'బ్యాడ్జ్‌లు';

  @override
  String get tourRidesBadgesBody =>
      'మీ ప్రొఫైల్ తెరవడానికి \"మీ జర్నీ\" పక్కన ఉన్న మీ ఫోటో నొక్కండి. మీ బ్యాడ్జ్‌లు అక్కడే ఉంటాయి; అన్‌లాక్ చేయడానికి ఏం కావాలో చూడటానికి ఏ బ్యాడ్జ్‌నైనా నొక్కండి.';

  @override
  String get tourGarageTitle => 'మీ గ్యారేజ్';

  @override
  String get tourGarageSubtitle =>
      'మీ బైక్‌లన్నీ ఇక్కడే, ఒక్కోదానికి సొంత రైడ్‌లు, దూరం, సర్వీస్ హిస్టరీ.';

  @override
  String get tourGarageActiveTitle => 'యాక్టివ్ బైక్ సెట్ చేయండి';

  @override
  String get tourGarageActiveBody =>
      'కొత్త రైడ్‌లు, కిలోమీటర్లు యాక్టివ్ బైక్‌కు చేరతాయి. ఎప్పుడైనా మార్చవచ్చు.';

  @override
  String get tourGarageDetailTitle => 'మీ బైక్ పేజీ';

  @override
  String get tourGarageDetailBody =>
      'మెయింటెనెన్స్ పేజీ తెరవడానికి బైక్ నొక్కండి: చెక్‌లు, పెట్రోల్, రైడ్‌లు. ఫోటో, స్పెక్స్ ⋮ మెనూ నుంచి ఎడిట్ చేయండి.';

  @override
  String get tourGarageArchiveTitle => 'పాత బైక్‌లు ఆర్కైవ్ చేయండి';

  @override
  String get tourGarageArchiveBody =>
      'బైక్ అమ్మేశారా? ఆర్కైవ్ చేయండి. అది 90 రోజులు \"ఆర్కైవ్ బైక్‌లు\"లో ఉంటుంది, అప్పటివరకు అన్‌ఆర్కైవ్ చేయవచ్చు.';

  @override
  String get tourMaintenanceTitle => 'టైమ్‌కు మెయింటెనెన్స్';

  @override
  String get tourMaintenanceSubtitle =>
      'మీరు నిజంగా నడిపిన కిలోమీటర్లను బట్టి సర్వీస్ రిమైండర్లు.';

  @override
  String get tourMaintenanceLocation => 'గ్యారేజ్ › మెయింటెనెన్స్';

  @override
  String get tourMaintenanceDueTitle => 'ఏం చేయించాలో ఒక్క చూపులో';

  @override
  String get tourMaintenanceDueBody =>
      'ఆయిల్, చైన్, బ్రేక్‌లు, ఇంకా చాలా, ప్రతిదానికీ తర్వాతి సర్వీస్ వరకు రంగులతో కౌంట్‌డౌన్.';

  @override
  String get tourMaintenanceOdoTitle => 'ఓడోమీటర్ సింక్ చేయండి';

  @override
  String get tourMaintenanceOdoBody =>
      'ప్రతి కౌంట్‌డౌన్ కరెక్ట్‌గా ఉండటానికి, అప్పుడప్పుడు మీ బైక్ అసలు ఓడోమీటర్ రీడింగ్ ఇవ్వండి.';

  @override
  String get tourMaintenanceLogTitle => 'సర్వీస్ ఎంట్రీ చేయండి';

  @override
  String get tourMaintenanceLogBody =>
      'ఏం చేయించారో రాయండి, కౌంట్‌డౌన్ మళ్లీ మొదలవుతుంది.';

  @override
  String get tourPlacesTitle => 'రైడర్ ప్లేస్‌లు';

  @override
  String get tourPlacesSubtitle =>
      'మీ దగ్గర్లోని పెట్రోల్ బంక్‌లు, మెకానిక్ షాప్‌లు, స్పేర్ పార్ట్స్, రైడర్ల అడ్డాలు, మ్యాప్‌లో లేదా లిస్ట్‌లో.';

  @override
  String get tourPlacesMapTitle => 'మ్యాప్, ఫిల్టర్లు';

  @override
  String get tourPlacesMapBody =>
      'కేటగిరీ బట్టి ఫిల్టర్ చేయండి, మ్యాప్, లిస్ట్ మధ్య మారండి, ఏ ప్లేస్‌కైనా దారి చూడండి.';

  @override
  String get tourPlacesSavedTitle => 'సేవ్ చేసిన ప్లేస్‌లు';

  @override
  String get tourPlacesSavedBody =>
      'మీరు బుక్‌మార్క్ చేసిన ప్లేస్‌లు చూడటానికి \"అన్నీ\" పక్కన ఉన్న \"సేవ్ చేసినవి\" నొక్కండి. అవి ఆఫ్‌లైన్‌లో పనిచేస్తాయి.';

  @override
  String get tourPlacesAddTitle => 'ప్లేస్ జోడించండి';

  @override
  String get tourPlacesAddBody =>
      'మంచి మెకానిక్ తెలుసా? జోడించండి, ఇతర రైడర్లకు సాయంగా ప్లేస్‌లకు రేటింగ్ ఇవ్వండి.';

  @override
  String get tourSocialTitle => 'కలిసి రైడ్ చేయండి';

  @override
  String get tourSocialSubtitle =>
      'రైడ్‌లు షేర్ చేయండి, రైడర్లను కనుక్కోండి, బైక్‌ల గురించి మాట్లాడండి, అన్నీ ఒకే చోట.';

  @override
  String get tourSocialFeedTitle => 'రైడ్ ఫీడ్, రైడర్లు';

  @override
  String get tourSocialFeedBody =>
      'షేర్ చేసిన రైడ్‌లు చూడండి, ఫాలో అవ్వడానికి రైడర్లను కనుక్కోండి, వాళ్లకు నేరుగా మెసేజ్ చేయండి.';

  @override
  String get tourSocialForumsTitle => 'ఫోరమ్‌లు';

  @override
  String get tourSocialForumsBody =>
      'మాడ్స్, సమస్యలు, మీటప్‌ల కోసం బైక్ మోడల్ ఫోరమ్‌లు.';

  @override
  String get tourSocialGroupTitle => 'గ్రూప్ రైడ్‌లు';

  @override
  String get tourSocialGroupBody =>
      'లైవ్ మ్యాప్‌పై గ్యాంగ్‌గా రైడ్ చేయండి, పుష్-టు-టాక్‌తో గ్రూప్ మొత్తంతో మాట్లాడండి.';

  @override
  String get tourProfileTitle => 'మీ రైడర్ ప్రొఫైల్';

  @override
  String get tourProfileSubtitle =>
      'మీ పబ్లిక్ పేజీ: స్టాట్స్, గ్యారేజ్, ఫాలోవర్లు, మీరు ఫాలో అయ్యేవారు.';

  @override
  String get tourProfileLocation => 'గ్యారేజ్ › ప్రొఫైల్ చూడు';

  @override
  String get tourProfileQrTitle => 'QRతో ఫాలో';

  @override
  String get tourProfileQrBody =>
      'మీ QR కోడ్ చూపిస్తే రైడింగ్ ఫ్రెండ్ ఒక్క స్కాన్‌తో మిమ్మల్ని ఫాలో అవ్వవచ్చు, లేదా వాళ్లది మీరు స్కాన్ చేయండి.';

  @override
  String get tourProfilePrivacyTitle => 'ఎవరు ఏం చూడాలో మీ ఇష్టం';

  @override
  String get tourProfilePrivacyBody =>
      'మీ ప్రొఫైల్, మీ బైక్‌లు ఎవరు చూడవచ్చో \"ప్రొఫైల్ ఎడిట్\"లో నిర్ణయించండి.';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR మెడికల్ కార్డు';

  @override
  String get tourProfileSafeQrBody =>
      'ప్రథమ సహాయం చేసేవారి కోసం మీ బ్లడ్ గ్రూప్, ఎమర్జెన్సీ కాంటాక్ట్‌లతో స్కాన్ చేయగల కార్డును సెట్టింగ్స్‌లో సెటప్ చేయండి.';

  @override
  String get tourForumsFindTitle => 'మీ బైక్ ఫోరమ్ కనుక్కోండి';

  @override
  String get tourForumsFindBody =>
      'ముందు కొత్త పోస్ట్‌లు కనిపిస్తాయి. మీ బైక్ ఫోరమ్, బ్రాండ్‌లు, టాపిక్ బోర్డ్‌ల కోసం కొంచెం కిందికి స్క్రోల్ చేయండి, లేదా బైక్, టాపిక్ పేరుతో వెతకండి.';

  @override
  String get tourForumsAskTitle => 'అడగండి, సమాధానం ఇవ్వండి';

  @override
  String get tourForumsAskBody =>
      'సమస్య గురించి అడగడానికి లేదా DIY గైడ్, గేర్ రివ్యూ షేర్ చేయడానికి \"పోస్ట్\" నొక్కండి. సమస్యను తీర్చిన సమాధానం పరిష్కారంగా మార్క్ అవుతుంది.';

  @override
  String get tourForumsBikeTitle => 'మీ బైక్ చూపించండి';

  @override
  String get tourForumsBikeBody =>
      'మీరు ఏ బైక్ నడుపుతారో ఇతరులకు కచ్చితంగా తెలిసేలా, పోస్ట్‌కు మీ బైక్ లేదా మెయింటెనెన్స్ లాగ్ అటాచ్ చేయండి.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'మీ బైక్‌లన్నీ ఇక్కడే, ఒక్కోదానికి సొంత ఓడోమీటర్, సర్వీస్ హిస్టరీ.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'మెయింటెనెన్స్ యాక్టివ్ బైక్‌తో తెరుచుకుంటుంది. ఎప్పుడైనా మార్చవచ్చు.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'మెయింటెనెన్స్ పేజీ తెరవడానికి బైక్ నొక్కండి: చెక్‌లు, పెట్రోల్. ఫోటో, స్పెక్స్ ⋮ మెనూ నుంచి ఎడిట్ చేయండి.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'మీ పబ్లిక్ పేజీ: స్టాట్స్, గ్యారేజ్.';

  @override
  String get fuelTitle => 'పెట్రోల్';

  @override
  String get fuelLogTitle => 'పెట్రోల్ లాగ్';

  @override
  String get fuelAddTitle => 'ఫిల్లింగ్ ఎంట్రీ';

  @override
  String get fuelEditTitle => 'ఫిల్లింగ్ ఎడిట్';

  @override
  String get fuelLitersLabel => 'లీటర్లు';

  @override
  String get fuelGallonsLabel => 'గ్యాలన్లు';

  @override
  String get fuelKmAgoLabel => 'ఎన్ని km క్రితం కొట్టించారు? (తప్పనిసరి కాదు)';

  @override
  String get fuelMilesAgoLabel =>
      'ఎన్ని మైళ్ల క్రితం కొట్టించారు? (తప్పనిసరి కాదు)';

  @override
  String get fuelKmAgoHint =>
      'ఎంట్రీ చేయడం మర్చిపోయారా? అప్పటి నుంచి నడిపిన km ఇవ్వండి, ఓడోమీటర్ ఆ మేరకు వెనక్కి సెట్ అవుతుంది.';

  @override
  String get fuelMilesAgoHint =>
      'ఎంట్రీ చేయడం మర్చిపోయారా? అప్పటి నుంచి నడిపిన మైళ్లు ఇవ్వండి, ఓడోమీటర్ ఆ మేరకు వెనక్కి సెట్ అవుతుంది.';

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
    return '$item: ఇంకా $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: $when దాటింది';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item ఇప్పుడే చేయించాలి';
  }

  @override
  String get widgetServiceFallback => 'సర్వీస్';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రోజులు',
      one: '1 రోజు',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'ఇంకా డేటా లేదు';

  @override
  String get widgetNoServiceData => 'ఇంకా సర్వీస్ డేటా లేదు';

  @override
  String get widgetNoBike => 'ఇంకా బైక్ లేదు';

  @override
  String get widgetNoFuelData => 'ఇంకా ఫిల్లింగ్‌లు లేవు';

  @override
  String widgetStreakDays(int count) {
    return '$count రోజుల స్ట్రీక్';
  }

  @override
  String get fuelTotalCostLabel => 'మొత్తం చెల్లించింది';

  @override
  String get fuelPricePerLiterLabel => 'లీటర్ ధర';

  @override
  String get fuelPriceHint =>
      'లీటర్లు, మొత్తం, లీటర్ ధరలో ఏవైనా రెండు ఇవ్వండి; మూడోది లెక్కిస్తాం.';

  @override
  String get fuelPriceHintGallons =>
      'గ్యాలన్లు, మొత్తం, గ్యాలన్ ధరలో ఏవైనా రెండు ఇవ్వండి; మూడోది లెక్కిస్తాం.';

  @override
  String get fuelFullTankLabel => 'ఫుల్ ట్యాంక్ చేశారు';

  @override
  String fuelFullTankHint(String unit) {
    return '$unit కోసం అవసరం. కొంచెమే కొట్టిస్తే ఆఫ్ చేయండి.';
  }

  @override
  String get fuelStationLabel => 'బంక్ (తప్పనిసరి కాదు)';

  @override
  String get fuelSave => 'ఫిల్లింగ్ సేవ్ చేయి';

  @override
  String get fuelSaved => 'ఫిల్లింగ్ సేవ్ అయింది';

  @override
  String get fuelUpdated => 'ఫిల్లింగ్ అప్‌డేట్ అయింది';

  @override
  String get fuelSaveFailed => 'ఫిల్లింగ్ సేవ్ కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get fuelDeleteTitle => 'ఈ ఫిల్లింగ్ డిలీట్ చేయాలా?';

  @override
  String get fuelDeleteBody => 'ఇది ఈ ఫోన్ నుంచి, మీ బ్యాకప్ నుంచి పోతుంది.';

  @override
  String get fuelDeleted => 'ఫిల్లింగ్ డిలీట్ అయింది';

  @override
  String get fuelMoneyRequired => 'మొత్తం లేదా లీటర్ ధర ఇవ్వండి';

  @override
  String get fuelMoneyRequiredGallons => 'మొత్తం లేదా గ్యాలన్ ధర ఇవ్వండి';

  @override
  String get fuelOdometerBelowEarlier =>
      'అంతకుముందు ఫిల్లింగ్ ఓడోమీటర్ కంటే తక్కువ';

  @override
  String get visitOdometerBelowEarlier =>
      'అంతకుముందు సర్వీస్ రీడింగ్ కంటే తక్కువ. ఓడోమీటర్ మార్చి ఉంటే, అయినా సేవ్ చేయవచ్చు.';

  @override
  String get fuelOdometerAboveLater => 'తర్వాతి ఫిల్లింగ్ ఓడోమీటర్ కంటే ఎక్కువ';

  @override
  String get fuelEmptyTitle => 'ఇంకా ఫిల్లింగ్‌లు ఎంట్రీ చేయలేదు';

  @override
  String fuelEmptyBody(String unit) {
    return 'మీ అసలు $unit, పెట్రోల్ ఖర్చు చూడటానికి ప్రతి ఫిల్లింగ్ ఎంట్రీ చేయండి.';
  }

  @override
  String get fuelPartial => 'ఫుల్ కాదు';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'సగటు $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'చివరి $unit';
  }

  @override
  String get fuelTotalSpent => 'పెట్రోల్ ఖర్చు';

  @override
  String get fuelTotalLiters => 'లీటర్లు';

  @override
  String fuelCostPerKm(String unit) {
    return 'ప్రతి $unit ఖర్చు';
  }

  @override
  String get fuelAvgPrice => 'సగటు ధర/L';

  @override
  String get fuelAvgPriceGallon => 'సగటు ధర/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫిల్లింగ్‌లు',
      one: '1 ఫిల్లింగ్',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'రెండు ఫుల్ ట్యాంక్ ఫిల్లింగ్‌ల తర్వాత $unit కనిపిస్తుంది.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'ఇంకా ఫిల్లింగ్‌లు లేవు. $unit ట్రాక్ చేయడానికి ఒకటి ఎంట్రీ చేయండి.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'సగటు $efficiency $unit · చివరి ఫిల్లింగ్ $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'చివరి ఫిల్లింగ్ $date';
  }

  @override
  String get archiveOptFuelLogs => 'పెట్రోల్ లాగ్‌లు';

  @override
  String get archiveOptFuelLogsHint =>
      'ఈ బైక్ ఫిల్లింగ్ హిస్టరీని డిలీట్ చేస్తుంది.';

  @override
  String get chartFuelSpend => 'నెలకు పెట్రోల్ ఖర్చు';

  @override
  String get chartFuelEfficiency => 'మైలేజ్';

  @override
  String get chartFuelCostPerKm => 'ప్రతి km పెట్రోల్ ఖర్చు';

  @override
  String get chartFuelGallons => 'నెలకు గ్యాలన్లు';

  @override
  String get chartFuelLiters => 'నెలకు లీటర్లు';

  @override
  String get fuelChartEmptyHint =>
      'ఇది చూడటానికి పెట్రోల్ ఫిల్లింగ్‌లు ఎంట్రీ చేయండి';

  @override
  String get analyticsColMonth => 'నెల';

  @override
  String get analyticsColFillUps => 'ఫిల్లింగ్‌లు';

  @override
  String get analyticsColDistance => 'దూరం';

  @override
  String insightPeakMonth(String value, String month) {
    return 'మీ గరిష్ఠం $monthలో $value.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ఫుల్ ట్యాంక్ దూరాలు',
      one: '1 ఫుల్ ట్యాంక్ దూరం',
    );
    return 'సగటు $value, $_temp0 ఆధారంగా.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'దీన్ని లెక్కించడానికి రెండు ఫుల్ ట్యాంక్ ఫిల్లింగ్‌లు ఎంట్రీ చేయండి.';

  @override
  String get oemGuideTitle => 'రైడ్ రికార్డింగ్ ఆగకుండా చూడండి';

  @override
  String oemGuideIntro(String brand) {
    return '$brand ఫోన్‌లు బ్యాటరీ ఆదా కోసం బ్యాక్‌గ్రౌండ్ యాప్‌లను మూసేస్తాయి, దీంతో రైడ్ మధ్యలోనే ఆగిపోవచ్చు. ఈ మూడు సెట్టింగ్స్ ఒక్కసారి మార్చండి.';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQ కోసం Autostart (Auto-launch లేదా Background start అని కూడా అంటారు) ఆన్ చేయండి.';

  @override
  String get oemGuideOpenAutostart => 'Autostart సెట్టింగ్స్ తెరువు';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQ యాప్ ఇన్ఫోలో, Batteryని \"No restrictions\" లేదా \"Allow background activity\"కి సెట్ చేయండి.';

  @override
  String get oemGuideStepLock =>
      'రీసెంట్ యాప్స్‌లో ThrottleIQను లాక్ చేయండి (కార్డును నొక్కి పట్టుకోండి లేదా కిందికి లాగండి), అప్పుడు క్లియర్ చేసినా అది మూసుకోదు.';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brand ఫోన్‌లకు స్టెప్-బై-స్టెప్ గైడ్';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brandలో రైడ్‌లు మధ్యలో ఆగుతున్నాయా?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'బ్యాటరీ ఆదా కోసం $brand ఫోన్‌లు రైడ్ మధ్యలో ThrottleIQను మూసేయవచ్చు. మూడు సెట్టింగ్స్ దాన్ని ఆపుతాయి, ఒక్క నిమిషం చాలు.';
  }

  @override
  String get oemGuideShowMe => 'చూపించు';

  @override
  String get oemGuideStepSleepingApps =>
      'Battery (Device care) → Background usage limitsలో, Sleeping apps, Deep sleeping apps నుంచి ThrottleIQను తీసేయండి.';

  @override
  String get oemGuideOpenBatterySettings => 'బ్యాటరీ సెట్టింగ్స్ తెరువు';

  @override
  String get oemGuideSettingsTitle => 'రైడ్‌లు ఆగిపోతున్నాయా?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return '$brand ఫోన్‌లలో రికార్డింగ్ ఆగకుండా ఉంచే బ్యాటరీ సెట్టింగ్స్';
  }

  @override
  String get oemGuideIntroGeneric =>
      'కొన్ని ఫోన్‌లు బ్యాటరీ ఆదా కోసం బ్యాక్‌గ్రౌండ్ యాప్‌లను మూసేస్తాయి, దీంతో రైడ్ మధ్యలోనే ఆగిపోవచ్చు. అలా జరుగుతూనే ఉంటే, ఈ మూడు సెట్టింగ్స్ ఒక్కసారి మార్చండి.';

  @override
  String get oemGuideMoreHelpGeneric => 'ఇతర ఫోన్‌లకు స్టెప్-బై-స్టెప్ గైడ్‌లు';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'మీ ఫోన్‌లో రికార్డింగ్ ఆగకుండా ఉంచే బ్యాటరీ సెట్టింగ్స్';

  @override
  String get yourThrottleIqSection => 'మీ ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'మీరు వాడేవే ఉంచుకోండి. ఏదైనా ఆఫ్ చేస్తే అది కనిపించదు, అది సేకరించేది ఆగిపోతుంది. ఏదీ డిలీట్ కాదు, కాబట్టి ఎప్పుడైనా మళ్లీ ఆన్ చేయవచ్చు.';

  @override
  String get communityFieldLabel => 'కమ్యూనిటీ';

  @override
  String get communityFullLabel => 'అన్నీ';

  @override
  String get communityFullDescription => 'రైడ్‌లు, రైడర్లు & ఫోరమ్‌లు';

  @override
  String get communityForumsLabel => 'ఫోరమ్‌లు మాత్రమే';

  @override
  String get communityForumsDescription => 'ఫీడ్, రైడర్లు ఉండవు';

  @override
  String get communityOffLabel => 'ఆఫ్';

  @override
  String get communityOffDescription => 'కమ్యూనిటీ ఉండదు';

  @override
  String get placesModuleTitle => 'ప్లేస్‌లు & రూట్‌లు';

  @override
  String get placesModuleSubtitle =>
      'పెట్రోల్, మెకానిక్‌లు, చెక్‌పోస్ట్‌లు, సేవ్ చేసిన రూట్‌లు';

  @override
  String get rideTrackingModuleTitle => 'రైడ్ ట్రాకింగ్';

  @override
  String get rideTrackingModuleSubtitle =>
      'రికార్డింగ్, రైడ్ అనలిటిక్స్, ఆటోమేటిక్ ఓడోమీటర్. మీ లొకేషన్ వాడుతుంది.';

  @override
  String get moduleKeepOnAction => 'ఆన్‌లోనే ఉంచు';

  @override
  String get moduleTurnOffAction => 'ఆఫ్ చేయి';

  @override
  String get communityForumsOnlyWarningTitle => 'రైడ్‌లు, రైడర్లను దాచాలా?';

  @override
  String get communityForumsOnlyWarningBody =>
      'ఇతరులు షేర్ చేసే రైడ్‌లు మీకు కనిపించవు, ఎవరినీ ఫాలో అవ్వలేరు, మెసేజ్ చేయలేరు, ఎవరితోనూ గ్రూప్ రైడ్ చేయలేరు. రోడ్డు మూసేస్తే తరచూ ముందుగా చెప్పేది అదే రోడ్లపై తిరిగే రైడర్లే.';

  @override
  String get communityOffWarningTitle => 'కమ్యూనిటీ ఆఫ్ చేయాలా?';

  @override
  String get communityOffWarningBody =>
      'ఫోరమ్‌లు కూడా పోతాయి, అక్కడ అచ్చం మీ బైకే ఉన్న ఓనర్లు ప్రశ్నలకు సమాధానాలు, పరిష్కారాలు చెబుతారు. మీరు ఇప్పటికే పోస్ట్ చేసినవి అలాగే ఉంటాయి.';

  @override
  String get placesOffWarningTitle => 'ప్లేస్‌లు ఆఫ్ చేయాలా?';

  @override
  String get placesOffWarningBody =>
      'రైడర్లు లేదా OpenStreetMap నుంచి జోడించిన ప్లేస్‌లు (పెట్రోల్ బంక్‌లు, మెకానిక్‌లు, పోలీస్ చెక్‌పోస్ట్‌లు, స్పీడ్ కెమెరాలు), మీరు సేవ్ చేసిన రూట్‌లు కనిపించవు.';

  @override
  String get rideTrackingOffWarningTitle => 'రైడ్ ట్రాకింగ్ ఆఫ్ చేయాలా?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ మీ లొకేషన్ వాడటం ఆపేస్తుంది. రైడ్ రికార్డింగ్, అనలిటిక్స్, ట్రిప్ గుర్తింపు ఆఫ్ అవుతాయి, సర్వీస్ రిమైండర్లు మీరు ఇచ్చే ఓడోమీటర్ రీడింగ్‌లనే వాడగలవు. మీ పాత రైడ్‌లు అలాగే ఉంటాయి.';

  @override
  String get rideTrackingOffDuringRide =>
      'రైడ్ ట్రాకింగ్ ఆఫ్ చేసే ముందు మీ రైడ్ ముగించండి.';

  @override
  String get modulesUpdatedSnack =>
      'పూర్తయింది. మీ ట్యాబ్‌లలో ఇప్పుడు మీరు వాడేవే కనిపిస్తాయి.';

  @override
  String get simpleRidesWeekTitle => 'గత 7 రోజులు';

  @override
  String get simpleRidesListTitle => 'మీ రైడ్‌లు';

  @override
  String get simpleRidesFuel => 'పెట్రోల్ ఖర్చు (అంచనా)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'గత 7 రోజుల్లో రోజూ రైడ్ చేసిన కిలోమీటర్లు: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'పెట్రోల్ సుమారు $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours గం $minutes నిమి';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes నిమి';
  }

  @override
  String get simpleRidesEmptyTitle => 'ఇంకా రైడ్‌లు లేవు';

  @override
  String get simpleRidesEmptyBody =>
      'రైడ్ స్టార్ట్ చేయండి, దాని దూరం, సమయం, పెట్రోల్ ఖర్చు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get simpleRidesStartRide => 'రైడ్ స్టార్ట్';

  @override
  String get simpleRidesNoBikeTitle => 'ముందు మీ బైక్ జోడించండి';

  @override
  String get simpleRidesNoBikeBody =>
      'రైడ్‌లు మీ బైక్‌కు సేవ్ అవుతాయి, కాబట్టి మొదలుపెట్టడానికి దాన్ని జోడించండి.';

  @override
  String get simpleRidesAddBike => 'బైక్ జోడించు';

  @override
  String get simpleRidesDistance => 'దూరం';

  @override
  String get simpleRidesTime => 'సమయం';

  @override
  String get simpleRidesTopSpeed => 'టాప్ స్పీడ్';

  @override
  String get simpleRidesAvgSpeed => 'సగటు వేగం';

  @override
  String get simpleRidesNotFound => 'ఈ రైడ్ ఈ ఫోన్‌లో లేదు.';

  @override
  String get simpleBikeChecksTitle => 'మెయింటెనెన్స్';

  @override
  String get simpleBikeCheckOk => 'ఓకే';

  @override
  String get simpleBikeCheckDone => 'చేయించాను';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count చెక్‌లు ఓకే',
      one: '1 చెక్ ఓకే',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'ఇంకా చెక్‌లు సెటప్ చేయలేదు. ఒక్కోటి చివరిగా ఎప్పుడు చేయించారో చెప్పండి, మేము గుర్తుచేస్తాం.';

  @override
  String get simpleBikeSetupAction => 'మెయింటెనెన్స్ సెటప్ చేయి';

  @override
  String get simpleBikeFuelTitle => 'పెట్రోల్ హిస్టరీ';

  @override
  String get simpleBikeFuelEmpty => 'ఇంకా ఫిల్లింగ్‌లు లేవు.';

  @override
  String get simpleBikeAddFuel => 'పెట్రోల్ ఎంట్రీ';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'దగ్గర్లో వెతకండి';

  @override
  String get simpleBikeNearbyAction =>
      'నా దగ్గర్లో బంక్‌లు, మెకానిక్‌లు వెతుకు';

  @override
  String get simpleBikeNearbyFuel => 'పెట్రోల్ బంక్‌లు';

  @override
  String get simpleBikeNearbyGarage => 'మెకానిక్‌లు';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance లోపు ఏవీ దొరకలేదు.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit దూరంలో';
  }

  @override
  String get simpleBikeNoBikeTitle => 'ముందు మీ బైక్ జోడించండి';

  @override
  String get simpleBikeNoBikeBody =>
      'దాని సర్వీస్ చెక్‌లు, పెట్రోల్, పేపర్లు ఇక్కడ కనిపిస్తాయి.';

  @override
  String get simpleBikeAddBike => 'బైక్ జోడించు';

  @override
  String get simpleModeTitle => 'సింపుల్ మోడ్';

  @override
  String get simpleModeSubtitle =>
      'ముఖ్యమైనవి మాత్రమే: పెద్ద బటన్‌లు, సులువైన అంకెలు. అన్నీ తిరిగి కావాలంటే ఎప్పుడైనా ఆఫ్ చేయండి.';

  @override
  String get simpleModeOnTitle => 'సింపుల్ మోడ్‌కు మారాలా?';

  @override
  String get simpleModeOnBody =>
      'మీకు ముఖ్యమైనవి మాత్రమే కనిపిస్తాయి. ఫోరమ్‌లు, చాట్, రైడ్ ఫీడ్, ప్లేస్‌లు, రూట్‌లు, వివరమైన స్టాట్స్ దాస్తాం, డిలీట్ చేయం. అవి తిరిగి కావాలంటే సెట్టింగ్స్‌లో ఎప్పుడైనా ఆఫ్ చేయండి.';

  @override
  String get simpleModeOnAction => 'సింపుల్‌కు మారు';

  @override
  String get simpleModeNavHome => 'హోమ్';

  @override
  String get simpleModeNavBike => 'బైక్';

  @override
  String get simpleModeOffSnack => 'పూర్తి యాప్ తిరిగి వచ్చింది.';

  @override
  String get simpleModeCommunityPeople =>
      'సింపుల్ మోడ్‌లో \"రైడర్లు\" ట్యాబ్ ఉంటుంది: రైడర్లను కనుక్కుని ఫాలో అవ్వండి. ఫోరమ్‌లు, చాట్, రైడ్ ఫీడ్ కనిపించవు.';

  @override
  String get simpleModeCommunityHidden =>
      'సింపుల్ మోడ్‌లో కమ్యూనిటీ కనిపించదు.';

  @override
  String get simpleHomeOpenRide => 'రైడ్ నడుస్తోంది: తెరువు';

  @override
  String get simpleHomeNoBike =>
      'మీ రైడ్‌లు, పెట్రోల్, సర్వీస్ ఒకే చోట చూడటానికి మీ బైక్ జోడించండి.';

  @override
  String get simpleHomeNoFuel =>
      'ఇంకా పెట్రోల్ ఎంట్రీ చేయలేదు. ఎంత ఖర్చు పెడుతున్నారో, మైలేజ్ ఎంతో చూడటానికి మీ తర్వాతి ఫిల్లింగ్ ఎంట్రీ చేయండి.';

  @override
  String get simpleHomeThisMonth => 'ఈ నెల';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit రైడ్ చేశారు';
  }

  @override
  String get simpleHomeFuelSpent => 'పెట్రోల్ ఖర్చు';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'మైలేజ్ $kmpl $unit · బాగుంది';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'మైలేజ్ $kmpl $unit · పర్వాలేదు';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'మైలేజ్ $kmpl $unit · మామూలు కంటే తక్కువ';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'మీ మామూలు మైలేజ్: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'మైలేజ్: ఇంకా సరిపడా డేటా లేదు. చూడటానికి రెండుసార్లు ఫుల్ ట్యాంక్ చేయండి.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'మైలేజ్ $kmpl $unit · అంచనాకు ఇంకో ఫుల్ ట్యాంక్ కావాలి';
  }

  @override
  String get simpleHomeHelp => 'ఎమర్జెన్సీ';

  @override
  String get simpleHomeHelpTitle => 'ఎమర్జెన్సీ';

  @override
  String get simpleHomeHelpBody =>
      'ఫ్యామిలీ కాంటాక్ట్‌కు కాల్ చేయండి, లేదా మీరు ఎక్కడున్నారో మెసేజ్ చేయండి. మీ మెసేజ్‌ల యాప్‌లో మీరే సెండ్ నొక్కేవరకు ఏదీ వెళ్లదు.';

  @override
  String get simpleHomeSendLocation => 'నా లొకేషన్ పంపు';

  @override
  String simpleHomeLocationSms(String link) {
    return 'నాకు సాయం కావాలి. నేను ఇక్కడ ఉన్నాను: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'మీ లొకేషన్ దొరకలేదు. లొకేషన్ ఆన్‌లో ఉందో చూసి, మళ్లీ ప్రయత్నించండి.';

  @override
  String get simpleHomeSmsFailed => 'మీ మెసేజ్‌ల యాప్ తెరుచుకోలేదు.';

  @override
  String get simpleHomeNoContacts => 'మీరు ఇంకా ఫ్యామిలీ కాంటాక్ట్ జోడించలేదు.';

  @override
  String get simpleHomeAddContact => 'ఫ్యామిలీ కాంటాక్ట్ జోడించు';

  @override
  String get simpleHomeContactsFailed =>
      'మీ ఫ్యామిలీ కాంటాక్ట్‌లు లోడ్ కాలేదు. ఇంటర్నెట్ చూసుకుని, మళ్లీ ప్రయత్నించండి.';

  @override
  String get manualOdometerHint =>
      'రైడ్‌లు ట్రాక్ కావడం లేదు, కాబట్టి సర్వీస్ రిమైండర్లు కరెక్ట్‌గా ఉండటానికి దీన్ని అప్పుడప్పుడు అప్‌డేట్ చేయండి.';

  @override
  String get phonePlacementLabel => 'ఫోన్';

  @override
  String get phonePlacementMount => 'మౌంట్‌పై';

  @override
  String get phonePlacementPocket => 'జేబులో';

  @override
  String get phonePlacementBag => 'బ్యాగ్‌లో';

  @override
  String get phonePlacementHint =>
      'పడిపోవడానికీ, కుదుపుకీ తేడా గుర్తించడానికి యాప్‌కు సాయపడుతుంది.';

  @override
  String impactQuestionTitle(String time) {
    return '$timeకి పడిపోయి ఉండవచ్చు';
  }

  @override
  String get impactQuestionBody =>
      'మీ ఫోన్‌కు గట్టి దెబ్బ తగిలి, తర్వాత కదలడం ఆగిపోయింది. మీరు పడిపోయారా?';

  @override
  String get impactAnswerYes => 'అవును, పడ్డాను';

  @override
  String get impactAnswerPhoneFell => 'లేదు, ఫోన్ పడింది';

  @override
  String get impactAnswerBump => 'లేదు, కుదుపు మాత్రమే';

  @override
  String get impactAnswerJump => 'లేదు, జంప్ లేదా ల్యాండింగ్';

  @override
  String get rideTerrainOffRoad => 'ఆఫ్-రోడ్';

  @override
  String get rideTerrainTooltip =>
      'ఆఫ్-రోడ్ మోడ్: జంప్ ల్యాండింగ్‌లను పడిపోయినట్లు గుర్తించదు';

  @override
  String get impactAnswerHardStop => 'లేదు, గట్టిగా బ్రేక్ వేశా';

  @override
  String get impactAnswerUnsure => 'సరిగ్గా తెలియదు';

  @override
  String get impactFollowUpTitle =>
      'మీరు బాగున్నందుకు సంతోషం. యాప్ నేర్చుకోవడానికి రెండు చిన్న ప్రశ్నలు:';

  @override
  String get impactSeverityLabel => 'ఎంత దెబ్బ తగిలింది?';

  @override
  String get impactSeverityNone => 'గాయం లేదు';

  @override
  String get impactSeverityMinor => 'చిన్న గాయం';

  @override
  String get impactSeverityMedical => 'వైద్య సహాయం అవసరమైంది';

  @override
  String get impactSurfaceLabel => 'రోడ్డు ఎలా ఉంది';

  @override
  String get surfacePaved => 'తారు రోడ్డు';

  @override
  String get surfaceBroken => 'పాడైన రోడ్డు';

  @override
  String get surfaceDirt => 'మట్టి';

  @override
  String get surfaceGravel => 'కంకర';

  @override
  String get surfaceWet => 'తడి';

  @override
  String get surfaceRailCrossing => 'రైల్వే క్రాసింగ్';

  @override
  String get surfaceSpeedBump => 'స్పీడ్ బ్రేకర్';

  @override
  String get impactSaveAnswer => 'సేవ్ చేయి';

  @override
  String get impactThanks => 'థ్యాంక్స్ — ఇది ఉపయోగపడుతుంది.';

  @override
  String get reportCrashAction => 'యాక్సిడెంట్ లేదా పడిపోవడం రిపోర్ట్ చేయి';

  @override
  String get reportCrashTitle => 'ఇది ఎప్పుడు జరిగింది?';

  @override
  String get reportCrashBody =>
      'మీరు పడిన క్షణానికి స్లైడ్ చేయండి. యాప్ గుర్తించలేకపోయిన వాటి నుంచి నేర్చుకోవడానికి ఇది సాయపడుతుంది.';

  @override
  String get reportCrashSaved => 'రిపోర్ట్ అయింది. ధన్యవాదాలు.';

  @override
  String get crashResearchTitle =>
      'యాక్సిడెంట్ గుర్తింపు మెరుగుపడటానికి సాయం చేయండి';

  @override
  String get crashResearchDesc =>
      'పడిపోవడం గురించి మీ సమాధానాలు, ఆ సమయంలోని సెన్సార్ రీడింగ్‌లు షేర్ చేస్తుంది, మీ పేరు గానీ కచ్చితమైన లొకేషన్ గానీ లేకుండా (సుమారు 1 km ఏరియా మాత్రమే). డిఫాల్ట్‌గా ఆఫ్‌లో ఉంటుంది.';

  @override
  String get editRide => 'రైడ్ ఎడిట్';

  @override
  String get seeMore => 'ఇంకా చూడు';

  @override
  String get deleteRide => 'రైడ్ డిలీట్ చేయి';

  @override
  String get deleteSharedPostBody =>
      'ఇది షేర్ చేసిన పోస్ట్‌ను మాత్రమే డిలీట్ చేస్తుంది. మీ రైడ్ డేటా మీ హిస్టరీలో ఉంటుంది.\n\nఈ రైడ్‌కు సంబంధించిన అన్నీ డిలీట్ చేయాలంటే, రైడ్‌లు → హిస్టరీ → ఆ రైడ్ → డిలీట్‌కు వెళ్లండి.';

  @override
  String get deleteRideConfirmTitle => 'ఈ రైడ్ డిలీట్ చేయాలా?';

  @override
  String get deleteRideConfirmBody =>
      'ఇది రైడ్‌ను, దాని రూట్, స్టాట్స్‌ను మీ హిస్టరీ నుంచి శాశ్వతంగా డిలీట్ చేస్తుంది. షేర్ చేసిన పోస్ట్ ఉంటే అది కూడా పోతుంది. దీన్ని వెనక్కి తీసుకోలేరు.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'మార్పులు సేవ్ కాలేదు: $e';
  }

  @override
  String get rideActionsTooltip => 'రైడ్ ఆప్షన్‌లు';

  @override
  String get copCheckpointHere => 'ఇక్కడ పోలీస్ చెక్‌పోస్ట్ ఉంది';

  @override
  String get parkingPinHere => 'పార్కింగ్ పిన్';

  @override
  String get batterySaver => 'బ్యాటరీ సేవర్';

  @override
  String get minimizeRide => 'మినిమైజ్';

  @override
  String get checkpointExpiresInDay => '24 గంటల్లో ముగుస్తుంది';

  @override
  String get checkpointPermanent => 'శాశ్వతం';

  @override
  String get checkpointSaved => 'చెక్‌పోస్ట్ సేవ్ అయింది';

  @override
  String get checkpointSaveFailed => 'చెక్‌పోస్ట్ సేవ్ కాలేదు';

  @override
  String get noGpsFixYet => 'ఇంకా GPS దొరకలేదు';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'రైడ్ రికార్డ్ అవుతోంది · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'రైడ్ పాజ్‌లో ఉంది · $distance · $duration';
  }

  @override
  String get directionsToBike => 'బైక్‌కు దారి చూపు';

  @override
  String placeReportedAt(String time) {
    return '$time రిపోర్ట్ చేశారు';
  }

  @override
  String placeExpiresInHours(int hours) {
    return '$hours గంటల్లో ముగుస్తుంది';
  }

  @override
  String get placeReportExpired => 'గడువు ముగిసింది';

  @override
  String get placesCacheTitle => 'ఆఫ్‌లైన్ ప్లేస్‌లు';

  @override
  String get placesCacheSubtitle =>
      'మీ రైడ్‌ల నుంచి ఈ ఫోన్‌లో సేవ్ అయిన పెట్రోల్ బంక్‌లు, మెకానిక్ షాప్‌లు, ఇతర ప్లేస్‌లు, డేటా లేకున్నా లోడ్ అవుతాయి.';

  @override
  String get placesCacheClear => 'క్లియర్';

  @override
  String get placesCacheCleared => 'సేవ్ అయిన ప్లేస్‌లు క్లియర్ అయ్యాయి';

  @override
  String get placesCacheClearFailed => 'సేవ్ అయిన ప్లేస్‌లు క్లియర్ కాలేదు';

  @override
  String get forumShare => 'షేర్ చేయి';

  @override
  String get forumShareToGroupsTitle => 'గ్రూప్‌లలో షేర్ చేయి';

  @override
  String forumShareAllRidersNote(int max) {
    return 'ప్రతి పోస్ట్ \"అందరు రైడర్లు\"లో కనిపిస్తుంది. మీరు $max గ్రూప్‌ల వరకు కూడా ఎంచుకోవచ్చు.';
  }

  @override
  String get allRidersGroup => 'అందరు రైడర్లు';

  @override
  String get allRidersGroupSubtitle => 'అన్ని గ్రూప్‌ల నుంచి ప్రతి పోస్ట్';

  @override
  String get noticeBoard => 'ThrottleIQ నోటీస్ బోర్డ్';

  @override
  String get noticeBoardSubtitle =>
      'ThrottleIQ టీమ్ నుంచి అధికారిక అప్‌డేట్‌లు';

  @override
  String get pinnedNotice => 'పిన్ చేసిన నోటీస్';

  @override
  String get waitingToUpload => 'అప్‌లోడ్ కావాల్సి ఉంది';

  @override
  String get forumShareYourGroups => 'మీ గ్రూప్‌లు';

  @override
  String forumShareCount(int count, int max) {
    return '$maxలో $count గ్రూప్‌లు';
  }

  @override
  String get advancedSettingsTitle => 'అడ్వాన్స్‌డ్';

  @override
  String get advancedSettingsSubtitle =>
      'యాప్ భాగాలు, ఆఫ్‌లైన్ డేటా, రీసెర్చ్, Indriyo మిర్రర్';

  @override
  String get indriyoSection => 'Indriyo మిర్రర్';

  @override
  String get indriyoDescription =>
      'రైడ్ చేస్తూ వెనుక దృశ్యం మిర్రర్‌లా చూడటానికి Indriyo వెనుక కెమెరాను పెయిర్ చేయండి. ఇది అలర్ట్‌లు ఇవ్వదు.';

  @override
  String get indriyoEnableTitle => 'Indriyo వాడు';

  @override
  String get indriyoEnableSubtitle =>
      'రైడ్ స్క్రీన్‌కు మిర్రర్ బటన్ జోడిస్తుంది';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyo కెమెరా ఆన్ చేయండి.\n2. మీ ఫోన్ Wi-Fi సెట్టింగ్స్‌లో దాని Wi-Fiకి కనెక్ట్ అవ్వండి.\n3. \"కనెక్షన్ టెస్ట్ చేయి\" నొక్కండి.';

  @override
  String get indriyoStreamUrlLabel => 'కెమెరా స్ట్రీమ్ అడ్రస్';

  @override
  String get indriyoTestConnection => 'కనెక్షన్ టెస్ట్ చేయి';

  @override
  String get indriyoTesting => 'టెస్ట్ అవుతోంది…';

  @override
  String get indriyoConnected => 'కెమెరా దొరికింది. Indriyo పెయిర్ అయింది.';

  @override
  String get indriyoNotConnected =>
      'కెమెరాకు కనెక్ట్ కాలేదు. దాని Wi-Fiలోనే ఉన్నారో, అడ్రస్ సరిగ్గా ఉందో చూసుకోండి.';

  @override
  String get indriyoInvalidUrl =>
      'http:// లేదా https:// తో మొదలయ్యే అడ్రస్ ఇవ్వండి';

  @override
  String get indriyoSimulationTitle => 'డెమో మోడ్';

  @override
  String get indriyoSimulationSubtitle =>
      'కెమెరాకు బదులు కల్పిత ట్రాఫిక్, అలర్ట్‌లు చూపిస్తుంది. మిర్రర్‌ను ట్రై చేయడానికి మాత్రమే.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'ప్రతి మైలు పెట్రోల్ ఖర్చు';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'గరిష్ఠంగా $max ఎమర్జెన్సీ కాంటాక్ట్‌లు జోడించవచ్చు. ఇంకొకటి కావాలంటే ఒకటి తీసేయండి.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, లైవ్ గ్రూప్ రైడ్, $count మంది రైడ్‌లో. తెరువు';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$name రైడ్‌లో చేరాలా?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'చేరితే, గ్రూప్ మ్యాప్ తెరిచి ఉన్నంతసేపు మీ లైవ్ లొకేషన్ $nameకు, ఈ రైడ్‌లోని మిగతా అందరికీ కనిపిస్తుంది. మీకు తెలిసిన రైడర్లతోనే చేరండి. మీ సొంత రైడ్ కూడా రికార్డ్ అవడం మొదలవుతుంది.';
  }

  @override
  String get groupRideShareLocationTitle => 'మీ లైవ్ లొకేషన్ షేర్ చేయాలా?';

  @override
  String get groupRideShareLocationBody =>
      'ఈ మ్యాప్ తెరిచి ఉన్నంతసేపు, మీరు ఎక్కడున్నారో ఆర్గనైజర్‌తో సహా ఈ రైడ్‌లోని అందరికీ కనిపిస్తుంది. మీరు షేర్ చేయకపోయినా, గ్రూప్ మీకు కనిపిస్తుంది.';

  @override
  String get groupRideNotSharingLocation =>
      'మీరు మీ లొకేషన్ షేర్ చేయడం లేదు, కాబట్టి గ్రూప్‌కు మీరు కనిపించరు. వాళ్లు మాత్రం మీకు కనిపిస్తారు.';

  @override
  String followLinkConfirmTitle(String name) {
    return '$nameను ఫాలో అవ్వాలా?';
  }

  @override
  String get followLinkConfirmBody =>
      'మీకు తెలిసిన రైడర్లనే ఫాలో అవ్వండి. వాళ్లు మిమ్మల్ని తిరిగి ఫాలో అయితే, మ్యూచువల్ ఫాలోవర్లతో మీరు షేర్ చేసే రైడ్‌లు, ప్రొఫైల్ వివరాలు వాళ్లకు కనిపిస్తాయి.';

  @override
  String get followLinkUnavailable =>
      'ఈ రైడర్ ప్రొఫైల్ లోడ్ కాలేదు, కాబట్టి ఎవరినీ ఫాలో అవ్వలేదు. ఇంటర్నెట్ చూసుకోండి, లేదా సెర్చ్‌లో వాళ్లను వెతకండి.';

  @override
  String get maintRecordsTitle => 'హిస్టరీ, ఖర్చులు & పేపర్లు';

  @override
  String get themeSection => 'థీమ్';

  @override
  String get themeDescription => 'యాప్ మొత్తానికి రంగులు, ఫాంట్, మూలల ఆకారం.';

  @override
  String get themeDarkClassicLabel => 'డార్క్ క్లాసిక్';

  @override
  String get themeNeoWhiteLabel => 'నియో వైట్';

  @override
  String get themeNeoDarkLabel => 'నియో డార్క్';

  @override
  String get themeRetroWhiteLabel => 'రెట్రో వైట్';

  @override
  String get themeWhiteEditorialLabel => 'వైట్ ఎడిటోరియల్';

  @override
  String get batchExportTitle => 'రైడ్‌లు ఒకేసారి ఎక్స్‌పోర్ట్ చేయి';

  @override
  String get batchExportSubtitle =>
      'చాలా రైడ్‌లు ఒకే GPX + ఒకే JSONగా, స్ప్రెడ్‌షీట్‌లు లేదా AI కోసం';

  @override
  String get batchExportAllBikes => 'అన్ని బైక్‌లు';

  @override
  String get batchExportAnyDate => 'ఏ తేదీ అయినా';

  @override
  String get batchExportMinKm => 'కనిష్ఠ km';

  @override
  String get batchExportMaxKm => 'గరిష్ఠ km';

  @override
  String get batchExportAction => 'ఎక్స్‌పోర్ట్';

  @override
  String get batchExportNoRides => 'ఈ ఫిల్టర్లకు సరిపోయే పూర్తయిన రైడ్‌లు లేవు';

  @override
  String get forumsFeedEmpty =>
      'ఇంకా పోస్ట్‌లు లేవు. మొదలుపెట్టడానికి \"పోస్ట్\" నొక్కండి!';

  @override
  String get boardBrands => 'బ్రాండ్‌లు';

  @override
  String get forumPostButton => 'పోస్ట్';

  @override
  String get forumPostTypeOthers => 'ఇతరాలు';

  @override
  String get forumTopicSearchHint =>
      'టాపిక్‌లు వెతకండి, ఉదా. Yamaha లేదా ఆయిల్';

  @override
  String get forumSuggested => 'సూచనలు';

  @override
  String get forumEveryPostInFeed =>
      'టాపిక్ ఉన్నా లేకున్నా, ప్రతి పోస్ట్ ఫోరమ్‌ల ఫీడ్‌లో కనిపిస్తుంది.';

  @override
  String forumTopicsLabel(int max) {
    return 'టాపిక్‌లు ($max వరకు)';
  }

  @override
  String get goalsTitle => 'ThrottleIQ నుంచి మీకు ఏం కావాలి?';

  @override
  String get goalsSubtitle =>
      'మీకు కావాల్సినవి ఎంచుకోండి. మిగతావి తర్వాత ఆన్ చేయవచ్చు.';

  @override
  String get goalTracking => 'నా రైడ్‌లు ట్రాక్ చేయి';

  @override
  String get goalTrackingDesc =>
      'ఆటోమేటిక్ రైడ్ ట్రాకింగ్, రైడ్ స్టాట్స్, ఇంకా బాగా రైడ్ చేయడానికి టిప్స్';

  @override
  String get goalMaintenance => 'మెయింటెనెన్స్ & రన్నింగ్ ఖర్చు';

  @override
  String get goalMaintenanceDesc =>
      'సర్వీస్ రిమైండర్లు, పెట్రోల్, రోజువారీ ఖర్చు';

  @override
  String get goalFamily => 'ఫ్యామిలీతో రైడ్‌లు లైవ్‌లో షేర్ చేయి';

  @override
  String get goalFamilyDesc =>
      'సెట్టింగ్స్ > అడ్వాన్స్‌డ్‌లో పాస్‌వర్డ్ పెడితే, మీరు ఎక్కడున్నారో చూపించే లింక్ వస్తుంది';

  @override
  String get goalConnect => 'రైడర్లతో కనెక్ట్ అవ్వండి';

  @override
  String get goalConnectDesc => 'రైడ్ ఫీడ్, చాట్, గ్రూప్ రైడ్‌లు';

  @override
  String get goalHelp => 'బైక్ సమస్యలకు సాయం పొందండి';

  @override
  String get goalHelpDesc => 'ఫోరమ్‌లలో అడగండి, సమాధానాలు ఇవ్వండి';

  @override
  String get goalLocal => 'లోకల్ మెకానిక్‌లు, బంక్‌లకు రేటింగ్ ఇవ్వండి';

  @override
  String get goalLocalDesc => 'మీ దగ్గర్లోని ప్లేస్‌లు చూడండి, రేటింగ్ ఇవ్వండి';

  @override
  String get goalAlwaysIncluded => 'ఎప్పుడూ ఉంటుంది';

  @override
  String get goalsFootnote =>
      'ఏదీ డిలీట్ కాదు. సెట్టింగ్స్ → అడ్వాన్స్‌డ్‌లో ఎప్పుడైనా మార్చండి.';

  @override
  String get goalsContinue => 'కొనసాగండి';

  @override
  String get goalsContinueMaintenanceOnly =>
      'మెయింటెనెన్స్‌తో మాత్రమే కొనసాగండి';

  @override
  String get offerTitle1 => 'ThrottleIQ నుంచి ఇంకా కావాలా?';

  @override
  String get offerTitle2 => 'ఇంకా కొన్నే వాడుతున్నారా?';

  @override
  String get offerBody =>
      'ఈ భాగాలు ఆఫ్‌లో ఉన్నాయి. ఆన్ చేయాలనుకున్నవి టిక్ చేయండి.';

  @override
  String get offerTurnOn => 'ఆన్ చేయి';

  @override
  String get offerNotNow => 'ఇప్పుడు కాదు';

  @override
  String get offerRemindWeek => 'వారం తర్వాత గుర్తుచేయి';

  @override
  String get offerDontAskAgain => 'మళ్లీ అడగవద్దు';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading ఇంకా కరెక్టేనా?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'గత చెక్ తర్వాత ఆటోమేటిక్‌గా గుర్తించిన ట్రిప్‌ల $delta కూడా కలిపి';
  }

  @override
  String get odometerCheckPromptHint =>
      'మెయింటెనెన్స్ కౌంట్‌డౌన్‌లు కరెక్ట్‌గా ఉండటానికి మీ బైక్ రీడింగ్ కన్ఫర్మ్ చేయండి.';

  @override
  String get odometerCheckYesRight => 'అవును, కరెక్ట్';

  @override
  String get odometerCheckFixIt => 'సరిచేయి';

  @override
  String get odometerCheckNotNow => 'ఇప్పుడు కాదు';

  @override
  String get odometerConfirmedToast => 'ఓడోమీటర్ కన్ఫర్మ్ అయింది';

  @override
  String get spendOther => 'ఇతరం (నోట్స్, చేయాల్సిన పనులు)';

  @override
  String get serviceRecordOther => 'ఇతరం';

  @override
  String get bikeNotesTitle => 'నోట్స్';

  @override
  String get bikeNotesAll => 'అన్ని నోట్స్';

  @override
  String get bikeNotesCardEmpty =>
      'ఈ బైక్ కోసం ఒక నోట్ లేదా చేయాల్సిన పని రాసుకోండి.';

  @override
  String get bikeNotesEmpty => 'ఇక్కడ ఇంకా ఏమీ లేదు.';

  @override
  String get bikeNotesNote => 'నోట్';

  @override
  String get bikeNotesTodo => 'చేయాల్సినది';

  @override
  String get bikeNotesTextHint => 'ఏం గుర్తుంచుకోవాలి?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'ఖర్చు $currencyలో (తప్పనిసరి కాదు)';
  }

  @override
  String get bikeNotesPin => 'మెయింటెనెన్స్ పేజీకి పిన్ చేయి';

  @override
  String get bikeNotesAdd => 'జోడించు';

  @override
  String get bikeNotesSave => 'సేవ్ చేయి';

  @override
  String get bikeNotesDelete => 'డిలీట్';

  @override
  String get odometerMi => 'ఓడోమీటర్ (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'ఇప్పటిది ($value)';
  }

  @override
  String get snoozeThreeDays => '3 రోజులు';

  @override
  String get snoozeOneWeek => '1 వారం';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance తర్వాత';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'సరే, $distance తర్వాత మళ్లీ వస్తుంది.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brand మాన్యువల్ నుంచి ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'అంచనా: దుమ్ము, ఆగి ఆగి ట్రాఫిక్ బట్టి ఇంటర్వెల్స్ తగ్గిస్తుంది, మాన్యువల్ నుంచి కాదు';

  @override
  String get ridesOnThisBike => 'ఈ బైక్‌పై రైడ్‌లు';

  @override
  String get setupHistoryLabel => 'ఇంకేం తెలుసు?';

  @override
  String get setupHistoryHelper =>
      'ఇప్పుడే చేయించి ఉంటే ఖాళీగా వదిలేయండి. మీకు తెలియనివి చెక్ చేసుకోవడానికి లిస్ట్‌లో ఉంటాయి.';

  @override
  String get setupHistoryDone => 'ముందే చేయించాను';

  @override
  String get setupHistoryNotFitted => 'నా బైక్‌కు లేదు';

  @override
  String get leanGaugesAction => 'లీన్ & G గేజ్‌లు';

  @override
  String get voiceCoachSubtitle => 'రైడ్ చేస్తున్నప్పుడు మాటల్లో హెచ్చరికలు';

  @override
  String get voiceCoachOverspeed => 'అతి వేగం, పై పరిమితి వద్ద';

  @override
  String get voiceCoachLean => 'వంపు కోణం';

  @override
  String get voiceCoachFatigue => 'అలసట: విరామ సమయం';

  @override
  String get voiceCoachAction => 'వాయిస్ కోచ్';

  @override
  String get lapTimerAction => 'ల్యాప్ టైమర్ (లైన్ ఇక్కడ)';

  @override
  String get leanEstimateLabel => 'లీన్ (అంచనా)';

  @override
  String get gForceLabel => 'G-ఫోర్స్';

  @override
  String get gForcePeakLabel => 'పీక్ G';

  @override
  String get lapWaiting =>
      'ల్యాప్ టైమర్: ల్యాప్ పూర్తి చేయడానికి మళ్లీ ఈ పాయింట్ దాటండి';

  @override
  String lapStatus(int count, String last, String best) {
    return 'ల్యాప్ $count · చివరి $last · బెస్ట్ $best';
  }

  @override
  String get coachOverspeed => 'ఓవర్‌స్పీడ్. వేగం తగ్గించండి.';

  @override
  String get coachTakeABreak =>
      'చాలాసేపటిగా రైడ్ చేస్తున్నారు. కాస్త బ్రేక్ తీసుకోండి.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg డిగ్రీల లీన్.';
  }

  @override
  String get leanLeftShort => 'ఎడమ';

  @override
  String get leanRightShort => 'కుడి';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'లీన్ $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'కార్నరింగ్, G-ఫోర్స్';

  @override
  String get analysisMaxLean => 'గరిష్ఠ లీన్ (అంచనా)';

  @override
  String get analysisLeanLeftRight => 'లీన్ ఎడమ / కుడి';

  @override
  String get analysisPeakLateral => 'పీక్ కార్నరింగ్';

  @override
  String get analysisPeakBrake => 'పీక్ బ్రేకింగ్';

  @override
  String get analysisPeakAccel => 'పీక్ యాక్సిలరేషన్';

  @override
  String get analysisSpeedMixTitle => 'స్పీడ్ మిక్స్ (సమయం · దూరం)';

  @override
  String get speedBandStopped => 'ఆగింది (5 km/h లోపు)';

  @override
  String get speedBandStoppedMph => 'ఆగింది (3 mph లోపు)';

  @override
  String speedBandUrban(int from, int to) {
    return 'సిటీ ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'వేగం ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'చాలా వేగం ($from+)';
  }

  @override
  String get analysisCornersTitle => 'కార్నర్స్ (అంచనా)';

  @override
  String get analysisCornersTotal => 'కార్నర్స్';

  @override
  String get analysisCornersLeftRight => 'ఎడమ / కుడి';

  @override
  String analysisCornersPerKm(String unit) {
    return 'ప్రతి $unitకి కార్నర్స్';
  }

  @override
  String get analysisLeaningShare => 'కదులుతూ లీన్‌లో ఉన్న సమయం';

  @override
  String get analysisLongestTurn => 'లాంగెస్ట్ మలుపు';

  @override
  String get analysisTrailBrake => 'లీన్‌లో ఉండగా సడన్ బ్రేక్';

  @override
  String get analysisSkillsTitle => 'రైడింగ్ స్కిల్స్ (అంచనా)';

  @override
  String get skillBraking => 'బ్రేకింగ్';

  @override
  String get skillThrottle => 'థ్రాటిల్';

  @override
  String get skillCornering => 'బ్యాలెన్స్';

  @override
  String get skillPace => 'నిలకడ';

  @override
  String get skillSpeed => 'స్పీడ్ కంట్రోల్';

  @override
  String analysisPer100Title(String unit) {
    return 'ప్రతి 100 $unitకి ఈవెంట్‌లు';
  }

  @override
  String get analysisClimbTitle => 'ఎత్తు ఎక్కడం';

  @override
  String get analysisMaxGrade => 'గరిష్ఠ ఏటవాలు';

  @override
  String get analysisClimbRate => 'ఎక్కే వేగం';

  @override
  String get analysisJamCostTitle => 'ట్రాఫిక్ జామ్ ఖర్చు (అంచనా)';

  @override
  String get analysisJamFuel => 'ఆగి ఉన్నప్పుడు కాలిన పెట్రోల్';

  @override
  String get analysisJamMoney => 'ఖర్చు';

  @override
  String get chartLeanBalance => 'ఎడమ/కుడి లీన్ బ్యాలెన్స్';

  @override
  String get chartSpeedByHour => 'మొదలైన గంటను బట్టి వేగం';

  @override
  String insightFastestHour(String fast, String slow) {
    return '$fastకి మొదలుపెడితే ఎక్కువ వేగం, $slowకి మొదలుపెడితే తక్కువ వేగం';
  }

  @override
  String get chartHarshPer100Km => 'ప్రతి 100 kmకి దూకుడు ఈవెంట్‌లు';

  @override
  String get sensorCheckAction => 'సెన్సార్లు చెక్ చేయి';

  @override
  String sensorCheckScore(int score) {
    return 'సెన్సార్ హెల్త్ $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS దొరకడం లేదు. లొకేషన్ పర్మిషన్ చూసుకుని, బయటకు వెళ్లండి.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS కచ్చితత్వం $meters మీ';
  }

  @override
  String get sensorCheckImuOk => 'మోషన్ సెన్సార్ పనిచేస్తోంది';

  @override
  String get sensorCheckImuMissing => 'మోషన్ సెన్సార్ రీడింగ్‌లు రావడం లేదు';

  @override
  String get sensorCheckBatteryOk =>
      'బ్యాటరీ సెట్టింగ్స్ బ్యాక్‌గ్రౌండ్ రికార్డింగ్‌ను అనుమతిస్తున్నాయి';

  @override
  String get sensorCheckBatteryLimited =>
      'బ్యాటరీ ఆప్టిమైజేషన్ బ్యాక్‌గ్రౌండ్ రికార్డింగ్‌ను ఆపవచ్చు';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF రిపోర్ట్';

  @override
  String get rideReportTitle => 'ThrottleIQ రైడ్ రిపోర్ట్';

  @override
  String get recordingPreciseLocationOff =>
      'కచ్చితమైన లొకేషన్ ఆఫ్‌లో ఉంది. రైడ్ రికార్డ్ చేయడానికి సెట్టింగ్స్‌లో ఆన్ చేయండి.';

  @override
  String get autoTrackingChannelName => 'రైడ్ రికార్డింగ్';

  @override
  String get autoTrackingChannelDesc =>
      'ThrottleIQ రైడ్ రికార్డ్ చేస్తున్నప్పుడు లేదా రైడ్ కోసం చూస్తున్నప్పుడు కనిపిస్తుంది.';

  @override
  String get autoTrackingWatchingNotification => 'రైడ్‌ల కోసం చూస్తోంది';

  @override
  String get indriyoNoSignal => 'కెమెరా సిగ్నల్ లేదు';

  @override
  String get indriyoMirrorOnly => 'మిర్రర్ మాత్రమే - అలర్ట్‌లు లేవు';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQ పొందండి: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$nameను ఈ రైడ్ నుంచి తీసేయాలా?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'గ్రూప్ ఎక్కడుందో వాళ్లకు ఇక కనిపించదు, కోడ్‌తో ఈ రైడ్‌లో మళ్లీ చేరలేరు.';

  @override
  String get groupRideEndForAllTitle => 'అందరికీ గ్రూప్ రైడ్ ముగించాలా?';

  @override
  String get groupRideEndForAllBody =>
      'ఈ రైడ్ స్టార్ట్ చేసింది మీరే, కాబట్టి మీరు వెళ్లిపోతే గ్రూప్ మొత్తానికి ఇది ముగుస్తుంది, రైడ్ కోడ్ పనిచేయదు. మీ సొంత రైడ్ రికార్డింగ్ నడుస్తూనే ఉంటుంది.';

  @override
  String notifFollowedYou(String name) {
    return '$name మిమ్మల్ని ఫాలో అవ్వడం మొదలుపెట్టారు';
  }

  @override
  String notifInvitedToRide(String name) {
    return 'కలిసి రైడ్ చేయడానికి $name మిమ్మల్ని పిలిచారు';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name మీ రైడ్‌లో చేరారు';
  }

  @override
  String get feedLiveBadge => 'లైవ్';

  @override
  String feedRidingCount(int count) {
    return '$count మంది రైడ్‌లో';
  }

  @override
  String get deleteReplyQuestion => 'రిప్లై డిలీట్ చేయాలా?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count రిప్లైలు',
      one: '1 రిప్లై',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'ప్లేస్ జోడించాం';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$numberకు కాల్ చేయి (ఎమర్జెన్సీ)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'నాకు సాయం కావాలి. నా చివరి లొకేషన్, $minutes నిమిషాల క్రితంది: $link';
  }

  @override
  String get privacyPolicy => 'ప్రైవసీ పాలసీ';

  @override
  String get privacyPolicySubtitle =>
      'మేము ఏం స్టోర్ చేస్తాం, ఎవరు చూస్తారు, ఎలా డిలీట్ చేయాలి';

  @override
  String get byContinuingYouAgree =>
      'కొనసాగితే మీరు కమ్యూనిటీ నియమాలు, ప్రైవసీ పాలసీకి అంగీకరించినట్లే.';

  @override
  String get forgotPassword => 'పాస్‌వర్డ్ మర్చిపోయారా?';

  @override
  String passwordResetSent(String email) {
    return '$emailకి అకౌంట్ ఉంటే, పాస్‌వర్డ్ రీసెట్ లింక్ వస్తుంది. మీ ఇన్‌బాక్స్, స్పామ్ ఫోల్డర్ చూసుకోండి.';
  }

  @override
  String get deleteAccountExplain =>
      'దీన్ని వెనక్కి తీసుకోలేరు. మళ్లీ సైన్ ఇన్ చేయమని అడగవచ్చు.\n\nఇప్పుడే డిలీట్ అయ్యేవి: మీ సైన్-ఇన్, ఈ ఫోన్‌లో ఉన్న మొత్తం డేటా, క్లౌడ్‌లోని మీ రైడ్‌లు, GPS ట్రాక్‌లు, షేర్ చేసిన రైడ్‌లు, బైక్‌లు, మెయింటెనెన్స్, పెట్రోల్ లాగ్‌లు, సేవ్ చేసిన రూట్‌లు, ఎమర్జెన్సీ కాంటాక్ట్‌లు, మెడికల్ కార్డు, ఫాలో వివరాలు, నోటిఫికేషన్‌లు, లైవ్ లింక్‌లు. మీ ప్రొఫైల్‌ను దాచేస్తాం.\n\nఇప్పుడు డిలీట్ కానివి: ఫోరమ్ పోస్ట్‌లు, రిప్లైలు, కామెంట్లు, రివ్యూలు, ప్లేస్‌లు, మెసేజ్‌లు, గ్రూప్ రైడ్‌లు, అప్‌లోడ్ చేసిన ఫోటోలు, యాక్సిడెంట్ రికార్డులు, బ్యాడ్జ్‌లు, మీ ప్రొఫైల్, యూజర్‌నేమ్ రికార్డులు. మీరు సైన్ అప్ చేసిన ఇమెయిల్ నుంచి hello@blankframe.tech కు మెయిల్ చేస్తే, వీటిని, ఇప్పుడు తొలగించలేకపోయినవి ఏవైనా ఉంటే వాటిని కూడా, 30 రోజుల్లోపు మా టీమ్ మాన్యువల్‌గా డిలీట్ చేస్తుంది.';

  @override
  String bugReportSendTo(String email) {
    return 'రిపోర్ట్‌ను $emailకు పంపండి.';
  }

  @override
  String get timeAgoJustNow => 'ఇప్పుడే';

  @override
  String timeAgoSeconds(String count) {
    return '$count సెకన్ల క్రితం';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count నిమి క్రితం';
  }

  @override
  String timeAgoHours(String count) {
    return '$count గం క్రితం';
  }

  @override
  String timeAgoDays(String count) {
    return '$count రో క్రితం';
  }

  @override
  String get thisIsEbike => 'ఇది ఈ-బైక్';

  @override
  String get checkHintFuel =>
      'ఉదా. Octane 95, Shell V-Power, 14L ట్యాంక్ కెపాసిటీ';

  @override
  String get checkHintOilChange => 'ఉదా. Motul 7100 10W-40 సింథటిక్ (1.2L)';

  @override
  String get checkHintOilFilter => 'ఉదా. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'ఉదా. ముందు: 110/70 R17 (DOT 2423), వెనుక: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'ఉదా. DID 520 X-Ring (114 లింక్‌లు), Motul చైన్ పేస్ట్';

  @override
  String get checkHintChainTension => 'ఉదా. సైడ్ స్టాండ్‌పై 25-30 mm లూజ్';

  @override
  String get checkHintBrakeFluid =>
      'ఉదా. Motul DOT 5.1 / DOT 4 హైడ్రాలిక్ ఫ్లూయిడ్';

  @override
  String get checkHintFrontPads => 'ఉదా. Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'ఉదా. Nissin OEM వెనుక ప్యాడ్‌లు / షూలు';

  @override
  String get checkHintSparkPlug => 'ఉదా. NGK CPR8EA-9, 0.8-0.9mm గ్యాప్';

  @override
  String get checkHintBattery => 'ఉదా. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'ఉదా. Motul Motocool Expert 50:50 ప్రీమిక్స్';

  @override
  String get checkHintAirFilter => 'ఉదా. BMC / K&N కడగగలిగే ఎయిర్ ఫిల్టర్';

  @override
  String get checkHintOther =>
      'ఉదా. బ్రాండ్, స్పెక్స్, పార్ట్ నంబర్లు, తయారీ తేదీలు, నోట్స్...';

  @override
  String get placeAddedOnRideMap =>
      'స్పీడ్ కెమెరా జోడించాం. ఇది రైడ్ మ్యాప్‌లో కనిపిస్తుంది.';

  @override
  String rideShareText(String link) {
    return 'ఈ రైడ్‌ను ThrottleIQలో చూడండి: $link';
  }

  @override
  String get rideCardScanHint => 'రైడ్ చూడటానికి స్కాన్ చేయండి';
}
