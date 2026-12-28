// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Nepali (`ne`).
class AppLocalizationsNe extends AppLocalizations {
  AppLocalizationsNe([String locale = 'ne']) : super(locale);

  @override
  String get suggestedForYou => 'तपाईंका लागि सुझाव';

  @override
  String get showMore => 'थप हेर्नुहोस्';

  @override
  String get settingsTitle => 'सेटिङ';

  @override
  String get riderFallbackName => 'राइडर';

  @override
  String get appearanceSection => 'रूप';

  @override
  String get languageSection => 'भाषा';

  @override
  String get languageSystemLabel => 'सिस्टम डिफल्ट';

  @override
  String get languageSystemDescription => 'फोनकै भाषा';

  @override
  String get emergencyContactsSection => 'आपतकालीन सम्पर्क';

  @override
  String get emergencyContactsDescription =>
      'तपाईंको SafeQR कार्ड र सिम्पल मोडको आपतकालीन बटनमा प्रयोग हुन्छ। ThrottleIQ ले अहिले दुर्घटना पत्ता लगाउँदैन र कसैलाई खबर पनि गर्दैन।';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ ले अहिले यी सम्पर्कलाई आफैँ खबर गर्दैन।';

  @override
  String get emergencyContactsAckTitle => 'सम्पर्कलाई अहिले खबर जाँदैन';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ ले यो सम्पर्क सेभ गर्‍यो, तर दुर्घटनापछि उहाँलाई SMS वा इमेल पठाउन अहिले सक्दैन। त्यो सुविधा नआउन्जेल, राइडमा निस्कनुअघि आफ्नो बाटो कसैलाई भन्नुहोस्।';

  @override
  String get emergencyContactsAckAction => 'बुझेँ';

  @override
  String get emergencyContactsEmpty =>
      'कुनै सम्पर्क छैन — भरोसा लाग्ने कसैलाई थप्नुहोस्।';

  @override
  String emergencyContactsLoadError(String error) {
    return 'सम्पर्क लोड गर्न सकिएन: $error';
  }

  @override
  String get addAction => 'थप्नुहोस्';

  @override
  String get cancelAction => 'रद्द';

  @override
  String get addEmergencyContactTitle => 'आपतकालीन सम्पर्क थप्नुहोस्';

  @override
  String get contactNameField => 'नाम';

  @override
  String get contactPhoneField => 'फोन';

  @override
  String get contactEmailFieldOptional => 'इमेल (ऐच्छिक)';

  @override
  String get signOutAction => 'साइन आउट';

  @override
  String get navSocialLabel => 'सोसल';

  @override
  String get navRidesLabel => 'राइडहरू';

  @override
  String get navRecordLabel => 'रेकर्ड';

  @override
  String get navPlacesLabel => 'ठाउँहरू';

  @override
  String get navProfileLabel => 'प्रोफाइल';

  @override
  String get bikePickerSheetTitle => 'आजको बाइक';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइड',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'फेर्नुहोस्';

  @override
  String get ridesStatLabel => 'राइड';

  @override
  String get kilometresStatLabel => 'किलोमिटर';

  @override
  String get dayStreakStatLabel => 'लगातार दिन';

  @override
  String get rideNotFoundMessage => 'राइड भेटिएन';

  @override
  String get niceRideGreeting => 'दामी राइड!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'दामी राइड, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'समय';

  @override
  String get avgSpeedStatLabel => 'औसत';

  @override
  String get maxSpeedStatLabel => 'अधिकतम';

  @override
  String get movingStatLabel => 'चलेको';

  @override
  String get jamStatLabel => 'जाममा';

  @override
  String get scoreSmoothLabel => 'एकदम स्मुथ';

  @override
  String get scoreSteadyLabel => 'ठिकठाक';

  @override
  String get scoreAggressiveLabel => 'आक्रामक';

  @override
  String get speedBandIdleLabel => 'रोकिएको';

  @override
  String get speedBandNormalLabel => 'सामान्य';

  @override
  String get speedBandBriskLabel => 'छिटो';

  @override
  String get speedBandHardLabel => 'धेरै छिटो';

  @override
  String get speedOutlierTitle => 'यहाँको सामान्यभन्दा छिटो';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'यो राइडको केही भागमा तपाईं $riderKmh km/h पुग्नुभयो — यहाँ राइडरहरू प्रायः $baselineKmh km/h तिर चलाउँछन्।';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'यो राइडको केही भागमा तपाईं $riderMph mph पुग्नुभयो — यहाँ राइडरहरू प्रायः $baselineMph mph तिर चलाउँछन्।';
  }

  @override
  String get ridingScoreLabel => 'राइडिङ स्कोर';

  @override
  String get outOf100Label => '100 मा';

  @override
  String get hardBrakesStatLabel => 'हार्ड ब्रेक';

  @override
  String get rapidAccelStatLabel => 'एकाएक एक्सिलरेसन';

  @override
  String get highJerkStatLabel => 'ठूलो झट्का';

  @override
  String get routeSectionLabel => 'रुट';

  @override
  String get saveAndDoneAction => 'सेभ गरेर सक्ने';

  @override
  String get shareAction => 'सेयर';

  @override
  String get rideReplayPlay => 'राइड रिप्ले चलाउनुहोस्';

  @override
  String get rideReplayPause => 'राइड रिप्ले रोक्नुहोस्';

  @override
  String get exportJsonAction => 'JSON एक्सपोर्ट';

  @override
  String get exportGpxAction => 'GPX एक्सपोर्ट';

  @override
  String get exportCsvAction => 'CSV एक्सपोर्ट';

  @override
  String get exportFailedMessage => 'एक्सपोर्ट भएन';

  @override
  String get telemetrySectionLabel => 'टेलिमेट्री';

  @override
  String get ridingPaceLabel => 'चल्दाको औसत स्पिड';

  @override
  String get movingStoppedLabel => 'चलेको / रोकिएको';

  @override
  String get routeGpsDetailsLabel => 'रुटको GPS विवरण';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्र्याक पोइन्ट',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'सुरु';

  @override
  String get finishPointLabel => 'अन्त्य';

  @override
  String get exploreFullRouteAction => 'पूरा रुट म्यापमा हेर्नुहोस्';

  @override
  String get saveAsRouteAction => 'रुटमा सेभ गर्नुहोस्';

  @override
  String get mapExpandHintLabel => 'ठूलो पार्न म्याप थिच्नुहोस्';

  @override
  String get elevationGainLabel => 'कुल उकालो';

  @override
  String get elevationLossLabel => 'कुल ओरालो';

  @override
  String get elevationProfileLabel => 'उचाइ प्रोफाइल';

  @override
  String get speedProfileLabel => 'स्पिड प्रोफाइल';

  @override
  String get rideExportShareSubject => 'ThrottleIQ राइड एक्सपोर्ट';

  @override
  String get autoTrackingTileTitle => 'राइड आफैँ पत्ता लगाउने';

  @override
  String get autoTrackingTileSubtitle =>
      'सुरु नथिचे पनि राइड रेकर्ड हुन्छ। बाइक नचलाएको बेला दिनको करिब 3–5% ब्याट्री खान्छ।';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'ThrottleIQ ले राइड पत्ता लगाउन लोकेसन सेवा अन गर्नुहोस्।';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'राइड पत्ता लगाउन लोकेसन अनुमति चाहिन्छ। \"सेटिङ\" थिच्नुहोस्, Location खोल्नुहोस्, \"Always\" (Android मा \"Allow all the time\") छान्नुहोस्, अनि फर्केर यो फेरि अन गर्नुहोस्।';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'राइड पत्ता लगाउन ThrottleIQ लाई ब्याकग्राउन्ड लोकेसन चाहिन्छ। \"सेटिङ\" थिच्नुहोस्, Location खोल्नुहोस्, \"Always\" (Android मा \"Allow all the time\") छान्नुहोस्, अनि फर्केर यो फेरि अन गर्नुहोस्।';

  @override
  String get autoTrackingStartFailedMessage =>
      'यो फोनमा ब्याकग्राउन्ड ट्र्याकिङ सुरु गर्न सकिएन।';

  @override
  String get bikeConfirmationTitle => 'यो कुन बाइक थियो?';

  @override
  String get bikeConfirmationBody =>
      'हामीले यो राइड आफैँ पत्ता लगाएर तपाईंको एक्टिभ बाइकमा राख्यौँ। सर्भिस रिमाइन्डर सही रहन पक्का गरिदिनुहोस्।';

  @override
  String get bikeConfirmationUpdatedMessage => 'राइड अपडेट भयो।';

  @override
  String get notAMotorcycleRideAction => 'बाइकको राइड होइन';

  @override
  String get notAMotorcycleRideConfirmTitle => 'बाइकको राइड होइन?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'यसले राइड मेटाउँछ र त्यसको दूरी बाइकबाट घटाउँछ, जसले सर्भिस रिमाइन्डर सही रहन्छ। सेयर गरेको पोस्ट भए त्यो पनि हट्छ। यो फिर्ता गर्न मिल्दैन।';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '$bikeName मा राखियो';
  }

  @override
  String get changeBikeSheetTitle => 'बाइक फेर्नुहोस्';

  @override
  String get rideModeSoloLabel => 'एक्लै';

  @override
  String get rideModeGroupLabel => 'ग्रुप';

  @override
  String get rideModeInviteFriendsAction => 'साथी बोलाउनुहोस्';

  @override
  String get rideModeJoinByCodeAction => 'कोडबाट जोडिनुहोस्';

  @override
  String get joinRideByCodeTitle => 'राइडमा जोडिनुहोस्';

  @override
  String get joinRideByCodeSubtitle =>
      'राइड बनाउनेले दिएको 6 अक्षरको कोड हाल्नुहोस्।';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'जोडिनुहोस्';

  @override
  String get joinRideCodeInvalidFormat => 'यो कोड मिलेको जस्तो छैन।';

  @override
  String get joinRideGenericError =>
      'त्यो राइडमा जोडिन सकिएन। कोड जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get shareRideCodeButtonTooltip => 'राइडको कोड सेयर गर्नुहोस्';

  @override
  String get shareRideCodeTitle => 'यो राइडको कोड सेयर गर्नुहोस्';

  @override
  String get shareRideCodeSubtitle =>
      'राइड चलिरहेसम्म यो कोड भएको जोसुकै जोडिन सक्छ।';

  @override
  String get shareRideCodeCopyAction => 'कोड कपी';

  @override
  String get shareRideCodeShareAction => 'सेयर';

  @override
  String get shareRideCodeCopied => 'कोड क्लिपबोर्डमा कपी भयो';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'मेरो ThrottleIQ राइड \"$rideName\" मा आउनुहोस् — जोडिन $code कोड हाल्नुहोस्!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'उद्धार गर्न आउनेले स्क्यान गर्न मिल्ने मेडिकल जानकारी कार्ड';

  @override
  String get safeQrIntro =>
      'यो जसले पनि फोनको क्यामेराले स्क्यान गर्न सक्छ — उसलाई एप वा अकाउन्ट चाहिँदैन। उद्धार गर्न आउने वा ट्राफिक प्रहरीले थाहा पाउनुपर्ने कुरा भर्नुहोस्।';

  @override
  String get safeQrEmptyStateHint =>
      'कार्ड बनाउन तल आफ्नो रक्त समूह हाल्नुहोस्';

  @override
  String get safeQrMedicalInfoSection => 'मेडिकल जानकारी';

  @override
  String get safeQrBloodGroupField => 'रक्त समूह';

  @override
  String get safeQrBloodGroupHint => 'जस्तै O+';

  @override
  String get safeQrAllergiesField => 'एलर्जी';

  @override
  String get safeQrConditionsField => 'स्वास्थ्य समस्या';

  @override
  String get safeQrMedicationsField => 'हाल खाइरहेको औषधि';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (तपाईंको पहिलो आपतकालीन सम्पर्क) आफैँ राखिन्छ।';
  }

  @override
  String get safeQrNoContactNote =>
      'यो कार्डमा आफैँ राखिनका लागि माथि आपतकालीन सम्पर्क थप्नुहोस्।';

  @override
  String get safeQrSaveAction => 'सेभ';

  @override
  String get safeQrSavedMessage => 'SafeQR जानकारी सेभ भयो।';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'तपाईंको अकाउन्टमा गोप्य रूपमा सेभ हुन्छ, त्यसैले एप फेरि हाल्दा वा नयाँ फोनमा पनि फर्किन्छ। कसैले QR स्क्यान नगरेसम्म तपाईंले मात्र देख्नुहुन्छ।';

  @override
  String get safeQrShareImageAction => 'QR फोटो सेभ वा सेयर गर्नुहोस्';

  @override
  String get myQrTitle => 'मेरो QR कोड';

  @override
  String get myQrIntro =>
      'यो कोड स्क्यान गर्ने राइडरले तपाईंलाई फलो गर्छन्। ThrottleIQ को स्क्यानर वा जुनसुकै फोनको क्यामेराले काम गर्छ।';

  @override
  String get myQrShareAction => 'सेयर';

  @override
  String get myQrSaveAction => 'फोटो सेभ';

  @override
  String myQrShareText(String link) {
    return 'मलाई ThrottleIQ मा फलो गर्नुहोस्: $link';
  }

  @override
  String get myQrSaved => 'QR कोड तपाईंको फोटोमा सेभ भयो।';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ ले तपाईंको फोटोमा सेभ गर्न सक्दैन। सेटिङमा गएर फोटोको अनुमति दिनुहोस्।';

  @override
  String get myQrImageFailed => 'तपाईंको QR कोडको फोटो बनाउन सकिएन।';

  @override
  String get scanQrAction => 'QR स्क्यान';

  @override
  String get scanQrTitle => 'राइडरको QR स्क्यान गर्नुहोस्';

  @override
  String get scanQrHint =>
      'फलो गर्न अर्को राइडरको ThrottleIQ QR कोडमा क्यामेरा तेर्स्याउनुहोस्।';

  @override
  String get scanQrTorch => 'टर्च';

  @override
  String get scanQrCameraDenied =>
      'क्यामेराको अनुमति बन्द छ। QR कोड स्क्यान गर्न सेटिङमा अनुमति दिनुहोस्।';

  @override
  String get scanQrCameraError => 'क्यामेरा खुलेन।';

  @override
  String followLinkFollowed(String name) {
    return 'अब तपाईं $name लाई फलो गर्दै हुनुहुन्छ।';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'तपाईं $name लाई पहिल्यै फलो गर्नुहुन्छ।';
  }

  @override
  String get followLinkSelf => 'यो त तपाईंकै QR कोड हो।';

  @override
  String get followLinkInvalid => 'यो ThrottleIQ राइडर कोड होइन।';

  @override
  String get followLinkSignInFirst => 'यो राइडरलाई फलो गर्न साइन इन गर्नुहोस्।';

  @override
  String get followLinkFailed =>
      'यो राइडरलाई फलो गर्न सकिएन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get safeQrShareImageFailed => 'QR फोटो बनाउन सकिएन।';

  @override
  String get weatherUnavailableTooltip => 'यो राइडको मौसम जानकारी छैन';

  @override
  String get weatherUnavailableLabel => 'मौसम जानकारी छैन';

  @override
  String get overspeedSettingTitle => 'ओभरस्पिड चेतावनी लिमिट';

  @override
  String get overspeedSettingSubtitle =>
      'यो स्पिड नाघेपछि फोन थर्किन्छ र स्क्रिनमा चेतावनी आउँछ';

  @override
  String get alertFlashSettingTitle => 'अलर्टमा म्याप फ्ल्यास गर्ने';

  @override
  String get alertFlashSettingSubtitle =>
      'हार्ड ब्रेक, ओभरस्पिड र थकानमा राइड स्क्रिनको रङ फेरिन्छ';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOS मा राइड नछुटी पत्ता लगाउन, एप स्विचरबाट ThrottleIQ लाई जबरजस्ती बन्द नगरी ब्याकग्राउन्डमै राख्नुहोस्।';

  @override
  String get recentDetectionsTitle => 'अटो-डिटेक्सन हिस्ट्री';

  @override
  String get recentDetectionsSubtitle =>
      'अटो ट्र्याकिङले भर्खर रेकर्ड गरेका वा हटाएका यात्रा हेर्नुहोस्';

  @override
  String get recentDetectionsEmpty => 'भर्खरको कुनै अटो-डिटेक्सन छैन।';

  @override
  String get rejectionTooShort => 'यात्राको दूरी धेरै छोटो थियो';

  @override
  String get rejectionTooSlow => 'राइड मान्न स्पिड धेरै कम थियो';

  @override
  String get rejectionTooFewFixes => 'पर्याप्त GPS पोइन्ट आएन';

  @override
  String get rejectionNoMovement => 'गाडी चलेको भेटिएन';

  @override
  String get rideAlertHardBraking => 'ब्रेक बिस्तारै';

  @override
  String get rideAlertRapidAccel => 'थ्रोटल स्मुथ';

  @override
  String get rideAlertOverspeed => 'स्पिडमा ध्यान दिनुहोस्';

  @override
  String get rideAlertFatigue => 'एकछिन आराम गर्ने बेला भयो';

  @override
  String get liveShareAgainAction => 'लिंक फेरि सेयर गर्नुहोस्';

  @override
  String get liveShareStopAction => 'सेयर अहिले नै रोक्नुहोस्';

  @override
  String get liveShareStopDescription =>
      'लिंकले काम गर्न छोड्छ। राइड रेकर्ड भइरहन्छ।';

  @override
  String get email => 'इमेल';

  @override
  String get emailRequired => 'इमेल चाहिन्छ';

  @override
  String get invalidEmail => 'इमेल मिलेन';

  @override
  String get password => 'पासवर्ड';

  @override
  String get showPassword => 'पासवर्ड देखाउनुहोस्';

  @override
  String get passwordTooShort => 'पासवर्ड धेरै छोटो भयो';

  @override
  String get signIn => 'साइन इन';

  @override
  String get orDivider => 'वा';

  @override
  String get continueWithGoogle => 'Google बाट जारी राख्नुहोस्';

  @override
  String get noAccountPrompt => 'अकाउन्ट छैन? ';

  @override
  String get signUp => 'साइन अप';

  @override
  String get welcomeBack => 'फेरि स्वागत छ';

  @override
  String get signInSubtitle => 'आफ्ना राइड ट्र्याक गरिरहन साइन इन गर्नुहोस्';

  @override
  String get startRide => 'राइड सुरु गर्नुहोस्';

  @override
  String get autoTracking => 'अटो ट्र्याकिङ';

  @override
  String get maintenance => 'मेन्टेनेन्स';

  @override
  String get thatUsernameTakenTry =>
      'यो युजरनेम अरूले लिइसक्यो — अर्को हेर्नुहोस्।';

  @override
  String errorWithDetail(Object e) {
    return 'त्रुटि: $e';
  }

  @override
  String get whatShouldWeCall => 'तपाईंलाई के भनेर बोलाऔँ?';

  @override
  String get addFirstBike => 'आफ्नो पहिलो बाइक थप्नुहोस्';

  @override
  String get nameHandleSoCommunity =>
      'राइडरहरूले भेट्टाउन सक्ने गरी आफ्नो नाम र @handle।';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ ले हरेक बाइकको राइड र मेन्टेनेन्स छुट्टै ट्र्याक गर्छ।';

  @override
  String get continueAction => 'अगाडि बढ्नुहोस् →';

  @override
  String get addBikeTakeTour => 'बाइक थपेर टुर हेर्नुहोस्';

  @override
  String get backArrow => '← पछाडि';

  @override
  String get skipNow => 'अहिले छोड्नुहोस्';

  @override
  String get fullName => 'पूरा नाम *';

  @override
  String get eGRahimHossain => 'जस्तै रमेश श्रेष्ठ';

  @override
  String get nameRequired => 'नाम चाहिन्छ';

  @override
  String get username => 'युजरनेम *';

  @override
  String get lettersNumbersUnderscore3 =>
      'अक्षर, अंक, अन्डरस्कोर · 3–20 क्यारेक्टर';

  @override
  String get n320CharactersLetters => '3-20 क्यारेक्टर: अक्षर, अंक, अन्डरस्कोर';

  @override
  String get brand => 'ब्रान्ड *';

  @override
  String get model => 'मोडल *';

  @override
  String get year => 'वर्ष';

  @override
  String get engineCc => 'इन्जिन CC';

  @override
  String get exitDemo => 'डेमोबाट बाहिर';

  @override
  String get yourInfo => 'तपाईंको जानकारी';

  @override
  String get yourBike => 'तपाईंको बाइक';

  @override
  String get featureTour => 'फिचर टुर';

  @override
  String get createAccount => 'अकाउन्ट बनाउनुहोस्';

  @override
  String get back => 'पछाडि';

  @override
  String get joinThrottleiq => 'ThrottleIQ मा आउनुहोस्';

  @override
  String get trackEveryRideRemember => 'हरेक राइड ट्र्याक, हरेक किलोमिटर याद';

  @override
  String get n6Characters => '6+ क्यारेक्टर';

  @override
  String get min6Characters => 'कम्तीमा 6 क्यारेक्टर';

  @override
  String get confirmPassword => 'पासवर्ड पक्का गर्नुहोस्';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मिलेन';

  @override
  String get signUpWithGoogle => 'Google बाट साइन अप';

  @override
  String get alreadyHaveAccount => 'पहिल्यै अकाउन्ट छ? ';

  @override
  String get rideSmarterTrackDeeper => 'स्मार्ट राइड। गहिरो ट्र्याकिङ।';

  @override
  String get skipTour => 'टुर छोड्नुहोस्';

  @override
  String get addBike => 'बाइक थप्नुहोस्';

  @override
  String get active => 'एक्टिभ';

  @override
  String get distance => 'दूरी';

  @override
  String get directions => 'बाटो हेर्नुहोस्';

  @override
  String get backTour => 'टुरमा फर्कनुहोस्';

  @override
  String get next => 'अर्को →';

  @override
  String get closeGuide => 'गाइड बन्द गर्नुहोस्';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ लाइभ राइड';

  @override
  String get liveSharingStopped => 'लाइभ सेयर रोकियो';

  @override
  String get discardThisRide => 'यो राइड हटाउने?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$duration मा गरेको $distance मेटिनेछ। यो राइड तपाईंको हिस्ट्रीमा सेभ हुँदैन र फिर्ता ल्याउन मिल्दैन।';
  }

  @override
  String get keepRecording => 'रेकर्ड गरिरहने';

  @override
  String get discard => 'हटाउनुहोस्';

  @override
  String get liveSharing => 'लाइभ सेयर अन छ';

  @override
  String get turnShareLiveLocation => 'लाइभ लोकेसन अन गरेर सेयर गर्नुहोस्';

  @override
  String get distanceLabel => 'दूरी';

  @override
  String get avgSpeed => 'औसत स्पिड';

  @override
  String get confidence => 'भरपर्दोपन';

  @override
  String get resume => 'फेरि सुरु';

  @override
  String get pause => 'रोक्नुहोस्';

  @override
  String get endRide => 'राइड सक्नुहोस्';

  @override
  String get discardRide => 'राइड हटाउनुहोस्';

  @override
  String get rideKeptFromLast => 'अघिल्लो पटकको राइड बाँकी छ';

  @override
  String get resumeCarryDiscardIt =>
      'त्यही अगाडि बढाउन \"फेरि सुरु\" थिच्नुहोस्, वा नयाँ सुरु गर्न त्यसलाई हटाउनुहोस्।';

  @override
  String get crashDetected => 'दुर्घटना पत्ता लाग्यो';

  @override
  String get okEmergencyContactsWill =>
      'तपाईं ठिक हुनुहुन्छ? समय सकिनुअघि जवाफ नदिए, यो राइड सम्भावित दुर्घटनाका रूपमा सेभ हुन्छ। ThrottleIQ ले तपाईंका लागि कसैलाई सम्पर्क गर्दैन।';

  @override
  String get seconds => 'सेकेन्ड';

  @override
  String get imOk => 'म ठिक छु';

  @override
  String get brakeCaps => 'ब्रेक';

  @override
  String get accelCaps => 'एक्सिल';

  @override
  String get turnOnLocation => 'लोकेसन अन गर्नुहोस्';

  @override
  String get openAppSettings => 'एपको सेटिङ खोल्नुहोस्';

  @override
  String get reportProblem => 'समस्या रिपोर्ट गर्नुहोस्';

  @override
  String get noBikeYet => 'अहिले बाइक छैन';

  @override
  String get addBikeRideThrottleiq =>
      'आफूले चलाउने बाइक थप्नुहोस्, अनि ThrottleIQ ले ट्र्याक गर्न थाल्छ।';

  @override
  String get addABike => 'बाइक थप्नुहोस्';

  @override
  String get backgroundLocation => 'ब्याकग्राउन्ड लोकेसन';

  @override
  String get backgroundLocationRationale =>
      '\"राइड आफैँ पत्ता लगाउने\" अन हुँदा, एप बन्द भए वा नचलाएको बेला पनि राइड पत्ता लगाएर रेकर्ड गर्न ThrottleIQ ले तपाईंको लोकेसन लिन्छ। यसले पहिले हलचल हेर्छ र तपाईं गाडीमा हिँडेपछि मात्र GPS अन गर्छ। अर्को स्क्रिनले \"Allow all the time\" लोकेसन अनुमति माग्छ। यो जुनसुकै बेला सेटिङबाट बन्द गर्न सक्नुहुन्छ।';

  @override
  String get notNow => 'अहिले होइन';

  @override
  String get continueLabel => 'अगाडि बढ्नुहोस्';

  @override
  String get turnOnCaps => 'अन गर्नुहोस्';

  @override
  String get settingsCaps => 'सेटिङ';

  @override
  String get close => 'बन्द गर्नुहोस्';

  @override
  String get fetchingRoute => 'रुट ल्याउँदै…';

  @override
  String get routeNotAvailable => 'रुट उपलब्ध छैन';

  @override
  String get zoomIn => 'जुम इन';

  @override
  String get zoomOut => 'जुम आउट';

  @override
  String get recenterRoute => 'रुट बीचमा ल्याउनुहोस्';

  @override
  String get fullscreenMap => 'फुलस्क्रिन म्याप';

  @override
  String get rideRecorded => 'राइड रेकर्ड भयो';

  @override
  String get unknownDate => 'मिति थाहा छैन';

  @override
  String get savedCaps => 'सेभ भयो';

  @override
  String get discardedCaps => 'हटाइयो';

  @override
  String get briefTripNotClassified => 'छोटो यात्रा, राइड मानिएन';

  @override
  String get activeHours => 'सक्रिय समय';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return '$startMinutes देखि $endMinutes सम्म मात्र राइड हेर्छ।';
  }

  @override
  String get watchingRidesAllDay => 'दिनभरि राइड हेरिरहन्छ।';

  @override
  String get fromLabel => 'देखि';

  @override
  String get untilLabel => 'सम्म';

  @override
  String get startTimeMustBe => 'सुरु हुने समय सकिने समयभन्दा अगाडि हुनुपर्छ।';

  @override
  String get endRideQuestion => 'राइड सक्ने?';

  @override
  String get rideWillBeSaved => 'तपाईंको राइड सेभ हुनेछ।';

  @override
  String get shareRideAfterSaving => 'सेभ गरेपछि राइड सेयर गर्ने';

  @override
  String get keepRiding => 'चलाइरहने';

  @override
  String endRideCutIdle(String time) {
    return 'बाइक रोकिएको बेला, $time मा सक्ने';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'बाइकबाट ओर्लेको अन्तिम $minutes मिनेट हटाउँछ।';
  }

  @override
  String get endRidePressHold => 'राइड सक्नुहोस्। थिचिराख्नुहोस्।';

  @override
  String get keepHolding => 'थिचिराख्नुहोस्…';

  @override
  String get holdEndRide => 'राइड सक्न थिचिराख्नुहोस्';

  @override
  String get startRidePressHold => 'राइड सुरु गर्नुहोस्। थिचिराख्नुहोस्।';

  @override
  String get goCaps => 'जाऔँ';

  @override
  String get holdCaps => 'होल्ड';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ ले ब्याकग्राउन्डमा तपाईंको राइड रेकर्ड गर्दै छ';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ले राइड पत्ता लगायो र रेकर्ड गर्दै छ';

  @override
  String get rideRecordingActive => 'राइड रेकर्ड हुँदै छ';

  @override
  String get rideDetected => 'राइड पत्ता लाग्यो';

  @override
  String get recordingLocationOff =>
      'लोकेसन बन्द छ। राइड सुरु गर्न लोकेसन सेवा अन गर्नुहोस्।';

  @override
  String get recordingPermissionDenied =>
      'राइड ट्र्याक गर्न ThrottleIQ लाई लोकेसन अनुमति चाहिन्छ। सेटिङमा गएर अनुमति दिनुहोस्।';

  @override
  String get addBikeBeforeRecording => 'राइड रेकर्ड गर्नुअघि बाइक थप्नुहोस्।';

  @override
  String get recordingStartFailed =>
      'राइड सुरु गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get aRider => 'एक जना राइडर';

  @override
  String get followUnnamedRider => 'यो राइडर';

  @override
  String livePositionsUnavailable(Object e) {
    return 'लाइभ लोकेसन उपलब्ध छैन: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'लोकेसन अनुमति बन्द छ — ग्रुपले तपाईंलाई देख्दैन। तपाईंले भने उनीहरूलाई देख्न सक्नुहुन्छ।';

  @override
  String locationUnavailable(Object e) {
    return 'लोकेसन उपलब्ध छैन: $e';
  }

  @override
  String get leaveGroupRide => 'ग्रुप राइड छोड्ने?';

  @override
  String get othersStopSeeingPosition =>
      'अरूले तपाईं कहाँ हुनुहुन्छ देख्न छोड्छन्। तपाईंको आफ्नै राइड रेकर्ड भइरहन्छ — त्यो राइड स्क्रिनबाट सक्नुहोस्।';

  @override
  String get stay => 'नछोड्ने';

  @override
  String get leave => 'छोड्ने';

  @override
  String couldntLeave(Object e) {
    return 'छोड्न सकिएन: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'माइक्रोफोनको अनुमति बन्द छ — ग्रुपको आवाज भने सुन्न सक्नुहुन्छ।';

  @override
  String couldntStartRecording(Object e) {
    return 'रेकर्डिङ सुरु गर्न सकिएन: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'भ्वाइस नोट पठाउन सकिएन: $e';
  }

  @override
  String get groupRide => 'ग्रुप राइड';

  @override
  String get thisGroupRideNo => 'यो ग्रुप राइड अब छैन।';

  @override
  String get recordingReleaseSend => 'रेकर्ड हुँदै छ — औँला उठाएपछि पठाइन्छ';

  @override
  String playing(Object note) {
    return '$note बज्दै छ…';
  }

  @override
  String get holdTalk => 'बोल्न थिचिराख्नुहोस्';

  @override
  String get unmuteVoiceNotes => 'भ्वाइस नोट अनम्युट गर्नुहोस्';

  @override
  String get muteVoiceNotes => 'भ्वाइस नोट म्युट गर्नुहोस्';

  @override
  String get nobodyThisRideYet => 'यो राइडमा अहिलेसम्म कोही छैन।';

  @override
  String ridingJoined(Object joinedCount) {
    return 'राइडमा — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'बोलाइएका — $pendingCount बाँकी';
  }

  @override
  String get hasntJoinedYet => 'अझै जोडिएको छैन';

  @override
  String get groupRideNoPosition => 'लोकेसन अझै आएको छैन';

  @override
  String get groupRidePositionAgeUnknown => 'लोकेसन कहिलेको हो, थाहा छैन';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago देखिएको';
  }

  @override
  String get groupRideShowEveryone => 'म्यापमा सबैलाई देखाउनुहोस्';

  @override
  String you(Object userName) {
    return '$userName (तपाईं)';
  }

  @override
  String get waitingFirstPosition => 'पहिलो लोकेसन पर्खिँदै…';

  @override
  String get deleteSharedRide => 'सेयर गरेको राइड मेटाउने?';

  @override
  String get thisRemovesItFrom =>
      'यो सबैको फिडबाट हट्छ। तपाईंको फोनको राइड हिस्ट्रीमा केही फरक पर्दैन।';

  @override
  String get sharedRideDeleteFailed =>
      'सेयर गरेको राइड मेटाउन सकिएन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get sharedPostNotRemoved =>
      'राइड मेटियो, तर त्यसको सेयर पोस्ट हटाउन सकिएन। अनलाइन भएपछि \"मैले सेयर गरेका राइड\" बाट मेटाउनुहोस्।';

  @override
  String get delete => 'मेटाउनुहोस्';

  @override
  String get mySharedRides => 'मैले सेयर गरेका राइड';

  @override
  String get haventSharedAnyRides =>
      'तपाईंले अहिलेसम्म कुनै राइड सेयर गर्नुभएको छैन';

  @override
  String get pinToProfile => 'प्रोफाइलमा पिन गर्नुहोस्';

  @override
  String get unpinFromProfile => 'प्रोफाइलबाट अनपिन गर्नुहोस्';

  @override
  String get pinnedRidesHeading => 'पिन गरिएका';

  @override
  String get longestRideStat => 'सबैभन्दा लामो राइड';

  @override
  String get dayStreakStat => 'लगातार दिन';

  @override
  String pinLimitReached(int count) {
    return 'बढीमा $count राइड पिन गर्न सकिन्छ';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'पिन अपडेट गर्न सकिएन: $error';
  }

  @override
  String get sharedRidesHeading => 'सेयर गरेका राइड';

  @override
  String get noSharedRidesYet => 'अहिलेसम्म सेयर गरेको राइड छैन';

  @override
  String get notifications => 'नोटिफिकेसन';

  @override
  String get noNotificationsYet => 'अहिले कुनै नोटिफिकेसन छैन';

  @override
  String couldntJoinRide(Object e) {
    return 'राइडमा जोडिन सकिएन: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · जोडिन थिच्नुहोस्';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · हेर्न थिच्नुहोस्';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQ मा भएका सबै';

  @override
  String get peopleWhoFollow =>
      'तपाईंलाई पछि फलो गर्नेहरू पनि यसमा पर्छन्। फलो गर्न तपाईंको स्वीकृति चाहिँदैन।';

  @override
  String get routeEndsHiddenNote =>
      'राइड सुरु र अन्त्य भएको ठाउँ वरपरको भाग म्यापमा लुकाइन्छ, तर लुकाइएको भाग अनुमानित हो, ठ्याक्कै सीमा होइन।';

  @override
  String get ridersFollowEachOther => 'एकअर्कालाई फलो गर्ने राइडर';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'बढीमा $maxRidePhotos फोटो थप्न सकिन्छ। अर्को थप्न एउटा हटाउनुहोस्।';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'एउटा राइडमा $maxRidePhotos फोटो मात्र — पहिला $remaining वटा राखियो।';
  }

  @override
  String get rideShared => 'राइड सेयर भयो';

  @override
  String get savedWellPostIt => 'सेभ भयो — तपाईं अनलाइन भएपछि पोस्ट गर्छौँ';

  @override
  String failedShareRide(Object e) {
    return 'राइड सेयर गर्न सकिएन: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'राइड वा बाइकका बढीमा $maxRidePhotos फोटो थप्नुहोस्';
  }

  @override
  String get shareRide => 'राइड सेयर';

  @override
  String get saySomethingAboutThis => 'यो राइडबारे केही लेख्नुहोस्';

  @override
  String get sharePreviewLabel => 'यस्तो देखिन्छ';

  @override
  String get photosOptional => 'फोटो (ऐच्छिक)';

  @override
  String get whoCanSeeThis => 'यो कसले देख्न सक्छ';

  @override
  String get saveAsRoute => 'रुटमा सेभ गर्नुहोस्';

  @override
  String get routeSavedMyRoutes => 'रुट \"मेरा रुट\" मा सेभ भयो!';

  @override
  String failedPostComment(Object e) {
    return 'कमेन्ट पोस्ट गर्न सकिएन: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'भोट गर्न सकिएन: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'रुट सेभ गर्न सकिएन: $e';
  }

  @override
  String get rideDetails => 'राइडको विवरण';

  @override
  String get rideNotFoundRemoved => 'राइड भेटिएन वा हटाइयो';

  @override
  String get reportRide => 'राइड रिपोर्ट';

  @override
  String get noGpsTrackAvailable => 'यो राइडको GPS ट्र्याक छैन';

  @override
  String get speedPerformanceDetails => 'स्पिड र पर्फर्मेन्स विवरण';

  @override
  String get maxSpeed => 'अधिकतम स्पिड';

  @override
  String get duration => 'समय';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount ट्र्याक पोइन्ट',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'सुरु: ';

  @override
  String get finishColon => 'अन्त्य: ';

  @override
  String get ridePhotos => 'राइडका फोटो';

  @override
  String get upvote => 'अपभोट';

  @override
  String get downvote => 'डाउनभोट';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments कमेन्ट',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe =>
      'अहिले कमेन्ट छैन। पहिलो कमेन्ट तपाईं नै गर्नुहोस्!';

  @override
  String get addComment => 'कमेन्ट लेख्नुहोस्...';

  @override
  String get send => 'पठाउनुहोस्';

  @override
  String get searchRidersForums => 'राइडर र फोरम खोज्नुहोस्';

  @override
  String get messages => 'म्यासेज';

  @override
  String get feed => 'फिड';

  @override
  String get forums => 'फोरम';

  @override
  String get peopleTabLabel => 'राइडरहरू';

  @override
  String get ridingNowSectionTitle => 'अहिले राइडमा';

  @override
  String get searchRidersHint => 'नाम वा @username बाट राइडर खोज्नुहोस्';

  @override
  String get notFollowingAnyoneYet =>
      'तपाईंले अहिलेसम्म कसैलाई फलो गर्नुभएको छैन। माथि राइडर खोज्नुहोस्।';

  @override
  String nothingFoundTryUsername(Object query) {
    return '\"$query\" का लागि केही भेटिएन।\nनाम, @username, इमेल वा फोरमको नाम हालेर हेर्नुहोस्।';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'राइडर खोज्न सकिएन: $error';
  }

  @override
  String get noRidersMatchThat => 'त्यस्तो राइडर भेटिएन।';

  @override
  String couldntSearchForums(Object error) {
    return 'फोरम खोज्न सकिएन: $error';
  }

  @override
  String get noForumsMatchThat => 'त्यस्तो फोरम भेटिएन।';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount फलोअर',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount पोस्ट',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'तपाईंका राइडरबाट अहिले केही छैन';

  @override
  String get noRidesYet => 'अहिलेसम्म राइड छैन';

  @override
  String get searchRidersAboveFollow =>
      'यहाँ पोस्ट देख्न माथि राइडर खोजेर फलो गर्नुहोस्।';

  @override
  String get shareRideFromIts =>
      'सुरुवात गर्न राइडको समरी स्क्रिनबाट एउटा राइड सेयर गर्नुहोस्।';

  @override
  String get tryAgain => 'फेरि प्रयास';

  @override
  String get youreAllCaughtUp => 'सबै हेरिसक्नुभयो';

  @override
  String get details => 'विवरण';

  @override
  String get noCommentsYet => 'अहिले कमेन्ट छैन';

  @override
  String get following => 'फलो गरेको';

  @override
  String get follow => 'फलो';

  @override
  String get rideWithFriends => 'साथीसँग राइड';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends छानियो';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return '$minGroupRideFriends–$maxGroupRideFriends राइडर छान्नुहोस्। तपाईंको राइड तुरुन्तै रेकर्ड हुन थाल्छ; उनीहरू आफ्नो नोटिफिकेसनबाट जोडिन्छन्।';
  }

  @override
  String get usernameEmail => 'नाम, @username वा इमेल';

  @override
  String get startGroupRide => 'ग्रुप राइड सुरु गर्नुहोस्';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount जनासँग ग्रुप राइड सुरु गर्नुहोस्';
  }

  @override
  String get searchByUsernameEmail => 'नाम, @username वा इमेलबाट खोज्नुहोस्';

  @override
  String get noRidersFound => 'राइडर भेटिएन';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName को ग्रुप राइड';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'ग्रुप राइड सुरु गर्न सकिएन: $e';
  }

  @override
  String get signCreateForum => 'फोरम बनाउन साइन इन गर्नुहोस्।';

  @override
  String couldNotCreateForum(Object e) {
    return 'फोरम बनाउन सकिएन: $e';
  }

  @override
  String get createForum => 'फोरम बनाउनुहोस्';

  @override
  String get eGSundayBreakfast => 'जस्तै शनिबार बिहानको राइड';

  @override
  String get descriptionOptional => 'विवरण (ऐच्छिक)';

  @override
  String get whatsThisForumAbout => 'यो फोरम के बारेमा हो?';

  @override
  String get youllBeAbleModerate =>
      'यहाँका पोस्ट मोडरेट गर्न र अरू राइडरलाई मेन्टेनर बनाउन सक्नुहुनेछ।';

  @override
  String get create => 'बनाउनुहोस्';

  @override
  String failedPostReply(Object e) {
    return 'जवाफ पोस्ट गर्न सकिएन: $e';
  }

  @override
  String get post => 'पोस्ट';

  @override
  String get postNotFound => 'पोस्ट भेटिएन';

  @override
  String get noRepliesYetBe =>
      'अहिले जवाफ छैन — पहिलो मद्दत तपाईं नै गर्नुहोस्।';

  @override
  String get writeReply => 'जवाफ लेख्नुहोस्...';

  @override
  String get forum => 'फोरम';

  @override
  String get unfollow => 'अनफलो';

  @override
  String get manageMaintainers => 'मेन्टेनर मिलाउनुहोस्';

  @override
  String get newPost => 'नयाँ पोस्ट';

  @override
  String get noPostsYet => 'अहिले पोस्ट छैन';

  @override
  String get beFirstAskQuestion => 'पहिलो प्रश्न वा कुरा तपाईं नै राख्नुहोस्।';

  @override
  String get title => 'शीर्षक';

  @override
  String get titleRequired => 'शीर्षक चाहिन्छ';

  @override
  String get whatsGoing => 'के भइरहेको छ?';

  @override
  String get saySomethingBeforePosting => 'पोस्ट गर्नुअघि केही लेख्नुहोस्';

  @override
  String get couldntRecordVoteCheck =>
      'भोट रेकर्ड गर्न सकिएन — इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get deletePostQuestion => 'पोस्ट मेटाउने?';

  @override
  String get thisRemovesPostIts =>
      'यसले पोस्ट र त्यसका जवाफ फोरमबाट हटाउँछ। यो फिर्ता गर्न मिल्दैन।';

  @override
  String couldNotDelete(Object e) {
    return 'मेटाउन सकिएन: $e';
  }

  @override
  String get deletePost => 'पोस्ट मेटाउनुहोस्';

  @override
  String get reportPost => 'पोस्ट रिपोर्ट';

  @override
  String fromUser(Object displayName) {
    return '$displayName बाट';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'मेन्टेनर अपडेट गर्न सकिएन: $e';
  }

  @override
  String get maintainers => 'मेन्टेनर';

  @override
  String get maintainersCanDeletePosts =>
      'मेन्टेनरले यो फोरमका पोस्ट र जवाफ मेटाउन सक्छन्।';

  @override
  String get noMaintainersYet => 'अहिले मेन्टेनर छैन।';

  @override
  String get remove => 'हटाउनुहोस्';

  @override
  String get addByRiderUid => 'राइडर UID हालेर थप्नुहोस्';

  @override
  String couldNotOpenForum(Object e) {
    return 'फोरम खोल्न सकिएन: $e';
  }

  @override
  String get yourBikes => 'तपाईंका बाइक';

  @override
  String get addBikeGarageSee =>
      'यहाँ आफ्नो बाइकको फोरम हेर्न ग्यारेजमा बाइक थप्नुहोस्।';

  @override
  String get riderForums => 'राइडर फोरम';

  @override
  String get noRiderMadeForums =>
      'राइडरले बनाएको फोरम अहिले छैन। पहिलो तपाईं नै बनाउनुहोस्।';

  @override
  String get findForum => 'फोरम खोज्नुहोस्';

  @override
  String get searchBrandEG => 'ब्रान्ड खोज्नुहोस्, जस्तै Yamaha';

  @override
  String get searchForums => 'फोरम खोज्नुहोस्';

  @override
  String get brands => 'ब्रान्ड';

  @override
  String get topics => 'विषय';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount पोस्ट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount फलोअर',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'नोटिफिकेसन सेटिङ';

  @override
  String get newMessage => 'नयाँ म्यासेज';

  @override
  String get newMessageTitle => 'नयाँ म्यासेज';

  @override
  String get noMessagesYet => 'अहिले म्यासेज छैन';

  @override
  String get startConversation => 'कुराकानी सुरु गर्नुहोस्';

  @override
  String get loading => 'लोड हुँदै...';

  @override
  String get sayHi => 'नमस्ते भनौँ!';

  @override
  String get searchRiderByUsername =>
      'नाम, @username वा इमेलबाट राइडर खोज्नुहोस्...';

  @override
  String noRidersFoundFor(Object text) {
    return '\"$text\" नामको राइडर भेटिएन';
  }

  @override
  String get retry => 'फेरि प्रयास';

  @override
  String get chat => 'च्याट';

  @override
  String get cantMessageThisRider => 'यो राइडरलाई म्यासेज पठाउन मिल्दैन';

  @override
  String get deletedRider => 'मेटिएको राइडर';

  @override
  String get chatPeerDeleted => 'यो राइडरले आफ्नो अकाउन्ट मेटाए';

  @override
  String get messageDeleted => 'म्यासेज मेटियो';

  @override
  String get messageHint => 'म्यासेज...';

  @override
  String get spamMisleading => 'स्प्याम वा भ्रामक';

  @override
  String get harassmentBullying => 'दुर्व्यवहार वा हेपाइ';

  @override
  String get hateSpeech => 'घृणा फैलाउने कुरा';

  @override
  String get inappropriateContent => 'अनुचित सामग्री';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'रिपोर्ट पठाइयो। हामी छिट्टै हेर्नेछौँ।';

  @override
  String failedSubmitReport(Object e) {
    return 'रिपोर्ट पठाउन सकिएन: $e';
  }

  @override
  String get report => 'रिपोर्ट';

  @override
  String get whyReportingThis => 'यो किन रिपोर्ट गर्दै हुनुहुन्छ?';

  @override
  String get reportReviewPromise =>
      'हरेक रिपोर्ट 24 घण्टाभित्र मान्छेले नै पढ्छ। रिपोर्ट गरिएको राइडरलाई तपाईंको नाम देखाइँदैन।';

  @override
  String get communityRules => 'कम्युनिटीका नियम';

  @override
  String get additionalDetailsOptional => 'थप विवरण (ऐच्छिक)';

  @override
  String get submitReport => 'रिपोर्ट पठाउनुहोस्';

  @override
  String get audiencePublic => 'सार्वजनिक';

  @override
  String get audienceFollowers => 'फलोअर';

  @override
  String get audienceMutual => 'आपसी फलोअर';

  @override
  String get selfHarm => 'आफैँलाई हानि';

  @override
  String get otherReason => 'अन्य';

  @override
  String followMyRideLive(String url) {
    return 'मेरो राइड लाइभ हेर्नुहोस्: $url';
  }

  @override
  String get logServiceTitle => 'सर्भिस लेख्नुहोस्';

  @override
  String get serviceType => 'सर्भिसको प्रकार';

  @override
  String get whatDidService => 'के सर्भिस गर्नुभयो? *';

  @override
  String get eGRadiatorFlush => 'जस्तै रेडिएटर फ्लस';

  @override
  String get nameService => 'सर्भिसको नाम लेख्नुहोस्';

  @override
  String get odometerKm => 'ओडोमिटर (km) *';

  @override
  String get requiredField => 'भर्नुपर्छ';

  @override
  String get invalidNumber => 'नम्बर मिलेन';

  @override
  String get odometerSyncFailed =>
      'ओडोमिटर मिलाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get visitSaveFailed => 'सर्भिस सेभ गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get costOptional => 'खर्च (ऐच्छिक)';

  @override
  String get notesOptional => 'नोट (ऐच्छिक)';

  @override
  String configuredSpec(Object specNote) {
    return 'राखिएको स्पेक: $specNote';
  }

  @override
  String get eGOctane95 => 'जस्तै अक्टेन 95, 12L पेट्रोल, घर नजिकको पम्प...';

  @override
  String get eGUsedMotul => 'जस्तै Motul 10W40 हालेको...';

  @override
  String insertSpec(Object specNote) {
    return 'स्पेक हाल्नुहोस्: $specNote';
  }

  @override
  String get saveServiceLog => 'सर्भिस सेभ गर्नुहोस्';

  @override
  String get yourMotorcycle => 'तपाईंको मोटरसाइकल';

  @override
  String get setupMaintenance => 'मेन्टेनेन्स सेटअप';

  @override
  String get editTrackedChecks => 'ट्र्याक गर्ने चेक फेर्नुहोस्';

  @override
  String get skip => 'छोड्नुहोस्';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeName को के-के ट्र्याक गर्ने?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'ThrottleIQ ले हेरोस् भन्ने पार्ट छान्नुहोस्। हामी ओडोमिटरका आधारमा घिसाइ हिसाब गर्छौँ र सर्भिसको बेला हुनुअघि खबर गर्छौँ।';

  @override
  String get recommended => 'सिफारिस';

  @override
  String get selectAll => 'सबै छान्नुहोस्';

  @override
  String get clear => 'हटाउनुहोस्';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount चेक ट्र्याक गर्नुहोस्';
  }

  @override
  String get savePreferences => 'सेटिङ सेभ गर्नुहोस्';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCount मध्ये $activeInCategory अन';
  }

  @override
  String get noActiveBike => 'एक्टिभ बाइक छैन';

  @override
  String get addMotorcycleGarageTrack =>
      'मेन्टेनेन्स ट्र्याक गर्न ग्यारेजमा मोटरसाइकल थप्नुहोस्।';

  @override
  String get syncOdo => 'ओडो मिलाउने';

  @override
  String get customize => 'कस्टमाइज';

  @override
  String get log => 'लेख्नुहोस्';

  @override
  String get resetServiceLog => 'सर्भिस लग रिसेट गर्नुहोस्';

  @override
  String get trackedChecks => 'ट्र्याक गरिएका चेक';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount वटा हेरिँदै';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'सबै ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'ध्यान दिने ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'ठिक ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'अहिले कुनै चेक ट्र्याक भएको छैन। छान्न माथि \"कस्टमाइज\" थिच्नुहोस्।';

  @override
  String get noChecksMatchingThis => 'यो फिल्टरमा कुनै चेक छैन।';

  @override
  String get serviceHistory => 'सर्भिस हिस्ट्री';

  @override
  String total(Object totalCost) {
    return 'जम्मा: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'अहिले कुनै सर्भिस रेकर्ड छैन।';

  @override
  String get whenServiceBikeLog =>
      'बाइक सर्भिस गरेपछि यहाँ लेख्नुहोस्, अनि अन्तराल रिसेट हुन्छ।';

  @override
  String get switchBike => 'बाइक फेर्नुहोस्';

  @override
  String get switchAction => 'फेर्नुहोस्';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'अहिले नै मेन्टेनेन्समा ध्यान दिनुपर्छ';

  @override
  String get upcomingScheduledMaintenance => 'आउँदो मेन्टेनेन्स';

  @override
  String get allSystemsNominal => 'सबै ठिक छ';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'ट्र्याक गरिएका $total वटै पार्ट राम्रो अवस्थामा';
  }

  @override
  String get dueSoonTitle => 'चाँडै गर्ने';

  @override
  String get whatWouldLikeMaintain => 'के-के मेन्टेन गर्ने?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'सबैलाई सबै कुरा ट्र्याक गर्नु पर्दैन। $displayName का लागि आफूलाई चाहिने मात्र छान्नुहोस्, वा थिचेर अन्तराल फेर्नुहोस् र स्पेक थप्नुहोस् (आयलको ब्रान्ड, टायरको मिति/साइज):';
  }

  @override
  String get essentials4 => 'अत्यावश्यक (4)';

  @override
  String get all8Items => 'सबै 8 वटा';

  @override
  String get savingPreferences => 'सेटिङ सेभ हुँदै...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'ट्र्याक सुरु ($enabledCount वटा)';
  }

  @override
  String get seeAll20Checks => 'सबै 20+ चेक र एडभान्स सेटअप हेर्नुहोस्';

  @override
  String get dueSoon => 'चाँडै गर्ने';

  @override
  String intervalEvery(Object imperial) {
    return 'हरेक $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'अघिल्लो पटक: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'पहिलेको सर्भिस रेकर्ड छैन';

  @override
  String get edit => 'सम्पादन';

  @override
  String get deleteLog => 'लग मेटाउनुहोस्';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'यो $displayLabel रेकर्ड साँच्चै मेटाउने?';
  }

  @override
  String get trackDashboard => 'ड्यासबोर्डमा ट्र्याक गर्ने';

  @override
  String get calculateWearMonitorInterval =>
      'घिसाइ हिसाब गर्ने र अन्तराल हेर्ने';

  @override
  String get serviceInterval => 'सर्भिस अन्तराल';

  @override
  String intervalDistanceKm(String unit) {
    return 'अन्तरालको दूरी ($unit)';
  }

  @override
  String get enterPositiveNumber => '0 भन्दा ठूलो नम्बर हाल्नुहोस्';

  @override
  String get specificationsExtraInfo => 'स्पेक र थप जानकारी';

  @override
  String get optionalText => 'ऐच्छिक';

  @override
  String get specsOilGradeTyre => 'स्पेक (आयल ग्रेड, टायर साइज र मिति...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'सजिलै हेर्न तपाईंको मेन्टेनेन्स कार्डमा देखिन्छ।';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'ओडोमिटर $newKm $unit मा मिलाइयो!';
  }

  @override
  String get syncOdometer => 'ओडोमिटर मिलाउनुहोस्';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQ लाई $displayName सँग मिलाउनुहोस्';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'अफलाइन वा फोनले ट्र्याक नगरी चलाउनुभयो? बाइकको ड्यासबोर्ड/मिटरको फोटो खिच्नुहोस् वा अहिलेको रिडिङ तल हाल्नुहोस्।';

  @override
  String get scanningInstrumentCluster => 'मिटर स्क्यान हुँदै...';

  @override
  String get takePhoto => 'फोटो खिच्नुहोस्';

  @override
  String get fromPhotos => 'फोटोबाट';

  @override
  String get currentAppOdometer => 'एपको अहिलेको ओडोमिटर:';

  @override
  String get physicalInstrumentClusterReading =>
      'बाइकको मिटरमा देखिएको रिडिङ *';

  @override
  String get enterValidPositiveNumber => '0 भन्दा ठूलो सही नम्बर हाल्नुहोस्';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit थपियो (अफलाइन राइडसमेत)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit घट्यो (आधार मिलाउँदै)';
  }

  @override
  String get confirmSyncOdometer => 'पक्का गरेर ओडोमिटर मिलाउनुहोस्';

  @override
  String get resetSelectedItems => 'छानिएका चेक रिसेट गर्ने?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'यसले \"$label\" लाई बाइकको अहिलेको ओडोमिटरमा आजै सर्भिस गरेको भनेर लेख्छ र अर्को मिति रिसेट गर्छ। पुरानो हिस्ट्री रहन्छ।';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'यसले $selectedCount वटालाई बाइकको अहिलेको ओडोमिटरमा आजै सर्भिस गरेको भनेर लेख्छ र अर्को मिति रिसेट गर्छ। पुरानो हिस्ट्री रहन्छ।';
  }

  @override
  String get reset => 'रिसेट';

  @override
  String get n1ItemResetServiced => '1 वटा आज सर्भिस गरेको भनेर रिसेट भयो।';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count वटा आज सर्भिस गरेको भनेर रिसेट भयो।';
  }

  @override
  String get resetServiceLogTitle => 'सर्भिस लग रिसेट';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayName मा भर्खर सर्भिस गरेका कुरामा टिक लगाउनुहोस्';
  }

  @override
  String get selectedItemsLoggedAs =>
      'छानिएका कुरा अहिलेको ओडोमिटरमा आजै सर्भिस गरेको भनेर लेखिन्छ र अर्को मिति रिसेट हुन्छ। केही मेटिँदैन।';

  @override
  String get noTrackedChecksYet =>
      'अहिले ट्र्याक गरिएको चेक छैन। पहिले \"कस्टमाइज\" मा गएर सेटअप गर्नुहोस्।';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCount मध्ये $selectedCount छानियो';
  }

  @override
  String get selectItemsReset => 'रिसेट गर्ने कुरा छान्नुहोस्';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return '$kmSinceService $unit अघि गरेको';
  }

  @override
  String get cropBikePhoto => 'बाइकको फोटो क्रप';

  @override
  String get bikeAdded => 'बाइक थपियो।';

  @override
  String get setServiceIntervals => 'सर्भिस अन्तराल राख्नुहोस्';

  @override
  String get editBike => 'बाइक सम्पादन';

  @override
  String get addPhoto => 'फोटो थप्नुहोस्';

  @override
  String get crop => 'क्रप';

  @override
  String get replace => 'फेर्नुहोस्';

  @override
  String odometerReadingKm(String unit) {
    return 'ओडोमिटर रिडिङ ($unit)';
  }

  @override
  String get bikeColor => 'बाइकको रङ';

  @override
  String get saveChanges => 'परिवर्तन सेभ';

  @override
  String get bikeNotFound => 'बाइक भेटिएन';

  @override
  String archived(Object displayName) {
    return '$displayName (आर्काइभ)';
  }

  @override
  String get discussThisBike => 'यो बाइकबारे छलफल गर्नुहोस्';

  @override
  String get unarchiveBike => 'आर्काइभबाट फर्काउनुहोस्';

  @override
  String get archiveDeleteBike => 'बाइक आर्काइभ गर्ने वा मेटाउने';

  @override
  String get totalDistance => 'कुल दूरी';

  @override
  String get totalRides => 'कुल राइड';

  @override
  String get odometer => 'ओडोमिटर';

  @override
  String get engine => 'इन्जिन';

  @override
  String get rideHistory => 'राइड हिस्ट्री';

  @override
  String get importGpxAction => 'GPX इम्पोर्ट';

  @override
  String gpxImportedMessage(String distance) {
    return 'राइड इम्पोर्ट भयो: $distance। अब यो बाइकको दूरीमा गनिन्छ।';
  }

  @override
  String get gpxImportTooLarge =>
      'यो फाइल इम्पोर्ट गर्न धेरै ठूलो छ (बढीमा 10 MB वा 100,000 पोइन्ट)।';

  @override
  String get gpxImportNotGpx => 'यो GPX फाइल होइन।';

  @override
  String get gpxImportNoTrack =>
      'यो GPX फाइलमा समयसहितको इम्पोर्ट गर्न मिल्ने ट्र्याक छैन।';

  @override
  String get gpxImportOverlapsRide =>
      'यो समयमा तपाईंको अर्को राइड पहिल्यै छ, त्यसैले यो इम्पोर्ट गरिएन।';

  @override
  String get noRidesYetThis => 'यो बाइकको अहिले राइड छैन';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName हटाउने?';
  }

  @override
  String get archivingHidesThisBike =>
      'आर्काइभ गरेपछि यो बाइक ग्यारेज र बाइक छान्ने सूचीमा देखिँदैन। 90 दिनपछि बाइक, यसका सबै राइड र लग सधैँका लागि मेटिन्छन्। त्यतिन्जेल फर्काउन सक्नुहुन्छ।';

  @override
  String get deleteBikeAllIts => 'बाइक र यसका सबै राइड मेटाउनुहोस्';

  @override
  String get archiveBikeKeepRides => 'बाइक आर्काइभ गर्नुहोस् (राइड राख्ने)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'यो बाइक आर्काइभ गर्न सकिएन: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'यो बाइक मेटाउन सकिएन: $e';
  }

  @override
  String get bikeBackGarage => 'बाइक फेरि ग्यारेजमा आयो';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'यो बाइक आर्काइभबाट फर्काउन सकिएन: $e';
  }

  @override
  String get deleteBikeQuestion => 'बाइक र यसका सबै राइड मेटाउने?';

  @override
  String get usingDefaultServiceIntervals =>
      'डिफल्ट सर्भिस अन्तराल प्रयोग हुँदै छ';

  @override
  String get serviceMaintenance => 'सर्भिस र मेन्टेनेन्स';

  @override
  String nextSummary(Object summary) {
    return 'अर्को: $summary';
  }

  @override
  String get intervals => 'अन्तराल';

  @override
  String get viewAll => 'सबै हेर्नुहोस्';

  @override
  String get yourBikesTitle => 'तपाईंका बाइक';

  @override
  String get viewProfile => 'प्रोफाइल हेर्नुहोस्';

  @override
  String get myPlaces => 'मेरा ठाउँ';

  @override
  String get noBikesYet => 'अहिले बाइक छैन';

  @override
  String get addFirstBikeGet => 'सुरु गर्न पहिलो बाइक थप्नुहोस्';

  @override
  String get setActive => 'एक्टिभ बनाउनुहोस्';

  @override
  String get totalLower => 'कुल';

  @override
  String get ridesLower => 'राइड';

  @override
  String get lastRide => 'अघिल्लो राइड';

  @override
  String archivedBikes(Object bikesCount) {
    return 'आर्काइभ गरेका बाइक ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount राइड · $totalDistanceM';
  }

  @override
  String get unarchive => 'फर्काउनुहोस्';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'थन्क्याएका बाइक ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'रिमाइन्डर रोकिएको छ';

  @override
  String get hibernatedRemindersPausedLong =>
      'बाइक थन्क्याइएको छ: सर्भिस रिमाइन्डर रोकिएका छन्। के गर्न बाँकी छ हेर्न बाइक निकाल्नुहोस्; समयमा आधारित चेक जहाँ रोकिएका थिए त्यहीँबाट चल्छन्।';

  @override
  String get wakeBike => 'फेरि निकाल्नुहोस्';

  @override
  String get hibernateBike => 'थन्क्याउनुहोस्';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (थन्क्याएको)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName थन्क्याउने?';
  }

  @override
  String get hibernateBikeBody =>
      'केही समय नचल्ने बाइकका लागि, जस्तै ठूलो मर्मत हुँदै गर्दा। केही मेटिँदैन: राइड, स्टोरी, लग र फोटो सबै रहन्छन्। बाइक ग्यारेजको सूची र बाइक छान्ने ठाउँबाट हट्छ, र यसका सबै सर्भिस रिमाइन्डर रोकिन्छन्। ग्यारेजको तल \"थन्क्याएका बाइक\" बाट जुनसुकै बेला फेरि निकाल्न सक्नुहुन्छ; समयमा आधारित चेक जहाँ रोकिएका थिए त्यहीँबाट चल्छन्।';

  @override
  String get bikeHibernatedSnack => 'बाइक थन्क्याइयो। रिमाइन्डर रोकियो।';

  @override
  String get myFollowers => 'मेरा फलोअर';

  @override
  String get onlyMe => 'म मात्र';

  @override
  String get blockedUsers => 'ब्लक गरिएका युजर';

  @override
  String get noBlockedUsers => 'ब्लक गरिएको युजर छैन';

  @override
  String get errorLoadingUser => 'युजर लोड गर्न सकिएन';

  @override
  String get unknownUser => 'अज्ञात युजर';

  @override
  String get unblock => 'अनब्लक';

  @override
  String couldNotSaveProfile(Object e) {
    return 'प्रोफाइल सेभ गर्न सकिएन: $e';
  }

  @override
  String get editProfile => 'प्रोफाइल सम्पादन';

  @override
  String get displayName => 'देखिने नाम';

  @override
  String get nickname => 'निकनेम';

  @override
  String get shownCardsFeed => 'कार्ड र फिडमा देखिन्छ';

  @override
  String get usernameField => 'युजरनेम';

  @override
  String get n320LettersNumbers => '3-20 अक्षर, अंक वा अन्डरस्कोर';

  @override
  String get bio => 'बायो';

  @override
  String get whoCanSeeProfile => 'मेरो प्रोफाइल कसले देख्न सक्छ';

  @override
  String get everyone => 'सबैले';

  @override
  String get mutuals => 'आपसी फलोअर';

  @override
  String get whoCanSeeBikes => 'मेरा बाइक कसले देख्न सक्छ';

  @override
  String get garageProfileSeparateFrom =>
      'तपाईंको प्रोफाइलमा देखिने ग्यारेज। प्रोफाइल कसले देख्छ भन्नेभन्दा यो अलग हो।';

  @override
  String get tellRidersAboutYourself => 'राइडरहरूलाई आफ्नो बारेमा भन्नुहोस्';

  @override
  String get goodBioGetsMore => 'राम्रो बायोले धेरै फलोअर ल्याउँछ।';

  @override
  String get eGFzS =>
      'जस्तै \"काठमाडौंको FZ-S राइडर। शनिबार टुर। कफी र घुम्ती।\"';

  @override
  String get saveBio => 'बायो सेभ';

  @override
  String get privacySafety => 'गोपनीयता र सुरक्षा';

  @override
  String get manageAccountsHaveBlocked =>
      'तपाईंले ब्लक गरेका अकाउन्ट मिलाउनुहोस्';

  @override
  String get seeDemoFeatureTour => 'डेमो र फिचर टुर हेर्नुहोस्';

  @override
  String get replayInteractiveFeatureGuides =>
      'फिचर गाइड र सुरक्षा जानकारी फेरि हेर्नुहोस्';

  @override
  String get sendBugReport => 'बग रिपोर्ट पठाउनुहोस्';

  @override
  String get somethingBrokenLetTeam => 'केही बिग्रियो? टिमलाई भन्नुहोस्';

  @override
  String get deleteAccount => 'अकाउन्ट मेटाउनुहोस्';

  @override
  String get deleteAccountQuestion => 'अकाउन्ट मेटाउने?';

  @override
  String get thisActionIrreversibleAll =>
      'यो फिर्ता गर्न मिल्दैन। तपाईंको साइन इन र यो फोनमा भएको सबै कुरा अहिले नै मेटिन्छ। तपाईंको क्लाउड डाटा (प्रोफाइल, राइड र GPS ट्र्याक, बाइक, आपतकालीन सम्पर्क, पोस्ट र म्यासेज) तपाईंले अनुरोध गरेको 30 दिनभित्र मान्छेले नै मेटाउँछन्। अनुरोध गर्न, साइन अप गर्दाको इमेलबाट hello@blankframe.tech मा इमेल पठाउनुहोस्।';

  @override
  String get deletePermanently => 'सधैँका लागि मेटाउनुहोस्';

  @override
  String get deletingAccount => 'अकाउन्ट मेटिँदै...';

  @override
  String errorDeletingAccount(Object e) {
    return 'अकाउन्ट मेटाउन सकिएन: $e';
  }

  @override
  String get syncIssues => 'सिंक समस्या';

  @override
  String get n1UpdateCouldntBe => '1 अपडेट पठाउन सकिएन';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count अपडेट पठाउन सकिएन';
  }

  @override
  String get rideShare => 'राइड सेयर';

  @override
  String get endingLiveShare => 'लाइभ सेयर रोक्ने काम';

  @override
  String get maintenanceLog => 'मेन्टेनेन्स लग';

  @override
  String get cloudUpdate => 'क्लाउड अपडेट';

  @override
  String get everythingSynced => 'सबै सिंक भइसक्यो';

  @override
  String get synced => 'सिंक भयो';

  @override
  String get couldntSyncYetWell =>
      'अहिले सिंक भएन। हामी ब्याकग्राउन्डमा प्रयास गरिरहन्छौँ।';

  @override
  String get discardThisUpdate => 'यो अपडेट हटाउने?';

  @override
  String get itWontBeSent => 'यो पठाइँदैन। यो फिर्ता गर्न मिल्दैन।';

  @override
  String get signViewProfile => 'आफ्नो प्रोफाइल हेर्न साइन इन गर्नुहोस्';

  @override
  String get userBlocked => 'युजर ब्लक भयो';

  @override
  String get reportUser => 'युजर रिपोर्ट';

  @override
  String get blockUser => 'युजर ब्लक';

  @override
  String couldntBlockRider(String error) {
    return 'यो राइडरलाई ब्लक गर्न सकिएन: $error';
  }

  @override
  String get publicLiveLinkTitle => 'पासवर्ड लिंक (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'हरेक राइड /r/@username मा सेयर हुन्छ, र अघिल्लो राइड सकिएको ठाउँ पनि राख्छ (फोन खसेमा काम लाग्छ)। तपाईंको पासवर्ड हुनेले मात्र खोल्न सक्छन्। सुरुमा बन्द हुन्छ। राइडमा सेयर बटनले भने एउटै राइडको लिंक बनाउँछ।';

  @override
  String get publicLiveLinkPasswordTitle => 'लिंकको पासवर्ड';

  @override
  String get publicLiveLinkPasswordBody =>
      'तपाईंको लिंक खोल्नेले यो हाल्नुपर्छ। कम्तीमा 12 क्यारेक्टर राख्नुहोस् र भरोसा लाग्नेलाई मात्र दिनुहोस्। नयाँ पासवर्डले पुरानोलाई बन्द गर्छ। लाइभ राइड अर्को राइडदेखि देखिन्छ।';

  @override
  String get publicLiveLinkPasswordTooShort =>
      'कम्तीमा 12 क्यारेक्टर राख्नुहोस्।';

  @override
  String get publicLiveLinkChangePassword => 'पासवर्ड फेर्नुहोस्';

  @override
  String get publicLiveLinkSave => 'सेभ';

  @override
  String get audienceAnyFollower => 'तपाईंलाई फलो गर्ने जोसुकै';

  @override
  String get tapEditFinishSetting =>
      'प्रोफाइल पूरा गर्न \"सम्पादन\" थिच्नुहोस्';

  @override
  String get riderNotFound => 'राइडर भेटिएन';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAt देखि हामीसँग राइडमा';
  }

  @override
  String get followersLabel => 'फलोअर';

  @override
  String get followingLabel => 'फलो गरेको';

  @override
  String get message => 'म्यासेज';

  @override
  String get totalDistanceLower => 'कुल दूरी';

  @override
  String get ridesLogged => 'रेकर्ड भएका राइड';

  @override
  String get badges => 'पदक';

  @override
  String get noBadgesEarnedYet => 'अहिले कुनै पदक छैन';

  @override
  String get myGarageLower => 'मेरो ग्यारेज';

  @override
  String get garage => 'ग्यारेज';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'मेरा बाइक कसले देख्न सक्छ — यो \"सम्पादन\" मा गएर फेर्नुहोस्';

  @override
  String get thisProfilePrivate => 'यो प्रोफाइल निजी छ';

  @override
  String get youreOffline => 'तपाईं अफलाइन हुनुहुन्छ';

  @override
  String get couldntLoadProfile => 'प्रोफाइल लोड गर्न सकिएन';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा रिसेट गर्नुहोस्',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides राइड',
    );
    return 'यसले $_temp0, तिनका रुट र यो बाइकको मेन्टेनेन्स लग यो फोन र क्लाउड दुवैबाट सधैँका लागि मेटाउँछ। पक्का गर्न \"$expected\" टाइप गर्नुहोस्।';
  }

  @override
  String get svcTypeOilChange => 'आयल चेन्ज';

  @override
  String get svcTypeAirFilter => 'एयर फिल्टर';

  @override
  String get svcTypeChain => 'चेन लुब';

  @override
  String get svcTypeTire => 'टायर चेक';

  @override
  String get svcTypeRadiatorCoolant => 'रेडिएटर / कुलेन्ट';

  @override
  String get svcTypeFrontDiscPads => 'अगाडिको डिस्क प्याड';

  @override
  String get svcTypeRearDrumPads => 'पछाडिको ड्रम प्याड';

  @override
  String get svcTypeBrakeFluid => 'ब्रेक आयल';

  @override
  String get svcTypeSparkPlug => 'स्पार्क प्लग';

  @override
  String get svcTypeBattery => 'ब्याट्री';

  @override
  String get svcTypeValveClearance => 'भल्भ क्लियरेन्स';

  @override
  String get svcTypeClutchCable => 'क्लच केबल';

  @override
  String get svcTypeSuspension => 'सस्पेन्सन';

  @override
  String get svcTypeOilFilter => 'आयल फिल्टर';

  @override
  String get svcTypeChainTension => 'चेनको ढिलाइ र टेन्सन';

  @override
  String get svcTypeBrakeRotors => 'ब्रेक डिस्क';

  @override
  String get svcTypeForkSeals => 'फोर्क आयल र सिल';

  @override
  String get svcTypeWheelBearings => 'पाङ्ग्राको बेयरिङ';

  @override
  String get svcTypeDriveBelt => 'ड्राइभ बेल्ट';

  @override
  String get svcTypeThrottleCables => 'थ्रोटल र केबल';

  @override
  String get svcTypeFuel => 'पेट्रोल';

  @override
  String get svcTypeCustom => 'आफ्नै';

  @override
  String get svcDescOilChange => 'इन्जिनको पुरानो आयल निकालेर नयाँ हाल्ने।';

  @override
  String get svcDescOilFilter => 'फोहोर नजम्न आयल फिल्टर फेर्ने।';

  @override
  String get svcDescAirFilter =>
      'हावा राम्रोसँग जान एयर फिल्टर सफा गर्ने वा फेर्ने।';

  @override
  String get svcDescChain => 'चेनको मैला सफा गरेर चेन लुब लगाउने।';

  @override
  String get svcDescChainTension =>
      'चेनको ढिलाइ जाँच्ने र पछाडिको एक्सल मिलाउने।';

  @override
  String get svcDescTire => 'टायरको हावा, ग्रिपको खियाइ र चिरा जाँच्ने।';

  @override
  String get svcDescRadiatorCoolant =>
      'रेडिएटरको पुरानो कुलेन्ट फ्लस गरेर नयाँ भर्ने।';

  @override
  String get svcDescFrontDiscPads => 'अगाडिको ब्रेक प्याडको मोटाइ जाँच्ने।';

  @override
  String get svcDescRearDrumPads =>
      'पछाडिको ब्रेक प्याड वा ड्रम ब्रेक सु जाँच्ने।';

  @override
  String get svcDescBrakeFluid => 'DOT ब्रेक आयल ब्लिड गरेर भर्ने।';

  @override
  String get svcDescSparkPlug => 'प्लगको ग्याप जाँच्ने वा स्पार्क प्लग फेर्ने।';

  @override
  String get svcDescBattery => 'टर्मिनलको भोल्टेज, जडान र चार्ज जाँच्ने।';

  @override
  String get svcDescValveClearance =>
      'इनटेक / एग्जस्ट भल्भको क्लियरेन्स नापेर मिलाउने।';

  @override
  String get svcDescClutchCable =>
      'क्लच लिभरको फ्री प्ले जाँच्ने र केबलमा लुब लगाउने।';

  @override
  String get svcDescThrottleCables =>
      'थ्रोटलको प्ले र फर्काइ जाँच्ने, केबलमा लुब लगाउने।';

  @override
  String get svcDescSuspension =>
      'पछाडिको सकको ड्याम्पिङ र लिंकेजको बुस जाँच्ने।';

  @override
  String get svcDescForkSeals =>
      'अगाडिको फोर्क सिलबाट आयल चुहिएको जाँच्ने र फोर्क आयल फेर्ने।';

  @override
  String get svcDescBrakeRotors =>
      'ब्रेक डिस्कको मोटाइ नाप्ने र बाङ्गिएको जाँच्ने।';

  @override
  String get svcDescWheelBearings =>
      'अगाडि र पछाडिको पाङ्ग्राको बेयरिङ हल्लिएको/खस्रो भएको जाँच्ने।';

  @override
  String get svcDescDriveBelt => 'बेल्टको लचक, दाँत र टेन्सन जाँच्ने।';

  @override
  String get svcDescFuel =>
      'पेट्रोल भराइ, ट्याङ्कीको रेन्ज र पेट्रोलको प्रकार ट्र्याक गर्ने।';

  @override
  String get svcDescCustom => 'राइडर आफैँले बनाएको मेन्टेनेन्स चेक।';

  @override
  String get maintCatEngine => 'इन्जिन र आयल/फ्लुइड';

  @override
  String get maintCatDrivetrain => 'ड्राइभ र कन्ट्रोल';

  @override
  String get maintCatBraking => 'ब्रेक सिस्टम';

  @override
  String get maintCatChassisElectrical => 'च्यासिस र इलेक्ट्रिकल';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km ढिलो भयो';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · $km km पछि गर्नुपर्ने';
  }

  @override
  String get noReviewsYet => 'अहिले रिभ्यु छैन';

  @override
  String get pickLocationMapFirst => 'पहिले म्यापमा ठाउँ छान्नुहोस्।';

  @override
  String get takeAPhoto => 'फोटो खिच्नुहोस्';

  @override
  String get chooseFromGallery => 'ग्यालरीबाट छान्नुहोस्';

  @override
  String get couldNotOpenCamera => 'क्यामेरा वा ग्यालरी खोल्न सकिएन।';

  @override
  String get couldntLookThatSpot =>
      'त्यो ठाउँ खोज्न सकिएन — आफैँ लेखिदिनुहोस्।';

  @override
  String get photoDidntUploadSaving =>
      'फोटो अपलोड भएन — फोटोबिनै ठाउँ सेभ हुँदै छ।';

  @override
  String couldNotAddPlace(Object e) {
    return 'ठाउँ थप्न सकिएन: $e';
  }

  @override
  String get addPhotoOptional => 'फोटो थप्नुहोस् (ऐच्छिक)';

  @override
  String get shopfrontPictureMakesThis =>
      'पसल अगाडिको फोटोले यो ठाउँ चिन्न सजिलो हुन्छ';

  @override
  String get couldntLoadThatPhoto => 'त्यो फोटो लोड गर्न सकिएन';

  @override
  String get replacePhoto => 'फोटो फेर्नुहोस्';

  @override
  String get removePhoto => 'फोटो हटाउनुहोस्';

  @override
  String get addPlace => 'ठाउँ थप्नुहोस्';

  @override
  String get location => 'लोकेसन';

  @override
  String get category => 'प्रकार';

  @override
  String get nameStar => 'नाम *';

  @override
  String get eGRahmanMotors => 'जस्तै श्रेष्ठ मोटर्स';

  @override
  String get addressOptional => 'ठेगाना (ऐच्छिक)';

  @override
  String get eGBesideOmuk => 'जस्तै नयाँ बानेश्वर, स्कुल छेउ';

  @override
  String get writeItWayYoud =>
      'साथीलाई भनेजस्तै लेख्नुहोस् — औपचारिक ठेगाना होइन, चिनिने ठाउँ। \"स्कुलको छेउमा\" वा \"बानेश्वर चोक कटेपछि\" लेख्दा धेरै सजिलो हुन्छ।';

  @override
  String get lookingUp => 'खोज्दै…';

  @override
  String get usePinsArea => 'पिनको ठाउँ राख्नुहोस्';

  @override
  String get phoneOptional => 'फोन (ऐच्छिक)';

  @override
  String get hoursOptional => 'खुल्ने समय (ऐच्छिक)';

  @override
  String get eG9am9pm => 'जस्तै 9am - 9pm, वा 24/7';

  @override
  String get haventAddedAnyPlaces =>
      'तपाईंले अहिलेसम्म कुनै ठाउँ थप्नुभएको छैन';

  @override
  String verified(Object displayName) {
    return '$displayName · प्रमाणित';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'तपाईंले यो ठाउँको रिभ्यु पहिल्यै दिइसक्नुभयो।';

  @override
  String couldNotSubmitReview(Object e) {
    return 'रिभ्यु पठाउन सकिएन: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'फोटो अपलोड भएन ($e)। तपाईंको रिभ्यु यहीँ छ — फेरि प्रयास गर्न \"रिभ्यु पठाउनुहोस्\" थिच्नुहोस्।';
  }

  @override
  String get place => 'ठाउँ';

  @override
  String get placeNotFound => 'ठाउँ भेटिएन';

  @override
  String get addReview => 'आफ्नो रिभ्यु थप्नुहोस्';

  @override
  String get rateThisPlace => 'यो ठाउँलाई रेटिङ दिनुहोस्';

  @override
  String get shareExperience => 'आफ्नो अनुभव लेख्नुहोस्...';

  @override
  String get submitReview => 'रिभ्यु पठाउनुहोस्';

  @override
  String get reviews => 'रिभ्यु';

  @override
  String get noReviewsYetBe => 'अहिले रिभ्यु छैन — पहिलो तपाईं नै दिनुहोस्!';

  @override
  String get officialPoint => 'आधिकारिक पोइन्ट';

  @override
  String get n00Reviews => '★ 0 (0 रिभ्यु)';

  @override
  String get couldntOpenMapsApp => 'बाटो देखाउने म्याप एप खोल्न सकिएन';

  @override
  String get couldntOpenDialler => 'फोन डायलर खोल्न सकिएन';

  @override
  String get call => 'कल';

  @override
  String get youLabel => 'तपाईं';

  @override
  String get recordThisRideThrottleiq => 'यो राइड ThrottleIQ मा रेकर्ड गर्ने?';

  @override
  String get mapsAppGivesDirections =>
      'बाटो तपाईंको म्याप एपले देखाउँछ। त्यही बेला ThrottleIQ ले ब्याकग्राउन्डमा यात्रा रेकर्ड गर्न सक्छ।';

  @override
  String get recordGo => 'रेकर्ड गरेर जाने';

  @override
  String get justDirections => 'बाटो मात्र';

  @override
  String get dontAskAgain => 'फेरि नसोध्नुहोस्';

  @override
  String get noNewPlacesFound => 'वरपर नयाँ ठाउँ भेटिएन';

  @override
  String couldNotImportNearby(Object e) {
    return 'वरपरका ठाउँ इम्पोर्ट गर्न सकिएन: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'OpenStreetMap बाट वरपरका ठाउँ इम्पोर्ट गर्नुहोस्';

  @override
  String get allFilter => 'सबै';

  @override
  String get browseRoutes => 'रुट हेर्नुहोस् →';

  @override
  String get openSettings => 'सेटिङ खोल्नुहोस्';

  @override
  String get placesCommunityNote =>
      'यो म्याप तपाईंजस्तै राइडरले बनाएका हुन्। वरपरका राइडरले जति धेरै ठाउँ थप्छन्, यो त्यति राम्रो हुन्छ। राम्रो वर्कशप थाहा छ? थपिदिनुहोस्।';

  @override
  String get inviteFriendsNote =>
      'साथीहरूसँग राइड झन् रमाइलो हुन्छ। सँगै चलाउने साथीलाई बोलाउनुहोस्।';

  @override
  String inviteFriendsMessage(String url) {
    return 'म ThrottleIQ मा राइड रेकर्ड गर्छु। डाउनलोड गर्नुहोस्, सँगै चलाऔं: $url';
  }

  @override
  String get noPlacesNearbyYet => 'वरपर अहिले कुनै ठाउँ छैन';

  @override
  String get addGarageFuelPump =>
      'अरू राइडरलाई सघाउन वर्कशप, पेट्रोल पम्प, पार्ट्स पसल वा बाइकर क्याफे थप्नुहोस्।';

  @override
  String get addPlaceLower => 'ठाउँ थप्नुहोस्';

  @override
  String get placesHubTabPlaces => 'ठाउँहरू';

  @override
  String get placesHubTabRoutes => 'रुट';

  @override
  String get placesHubTabSaved => 'सेभ गरेका';

  @override
  String get placesSearchHint => 'पम्प, वर्कशप, बाइकर क्याफे खोज्नुहोस्…';

  @override
  String get placesClearSearch => 'खोजी हटाउनुहोस्';

  @override
  String get placesFiltersTooltip => 'फिल्टर';

  @override
  String get placesMapView => 'म्याप';

  @override
  String get placesFullMap => 'फुलस्क्रिन म्याप';

  @override
  String get placesExitFullMap => 'फुलस्क्रिनबाट बाहिर';

  @override
  String get placesListView => 'सूची';

  @override
  String get placesLocateMe => 'म भएको ठाउँ';

  @override
  String get placesRadiusLabel => 'खोज्ने दूरी';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'क्रम';

  @override
  String get placesSortDistance => 'सबैभन्दा नजिक';

  @override
  String get placesSortRating => 'राम्रो रेटिङ';

  @override
  String get placesVerifiedOnly => 'प्रमाणित ठाउँ मात्र';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQ टिमले जाँचेको';

  @override
  String get placesFeaturesLabel => 'सुविधा';

  @override
  String get placesFiltersReset => 'रिसेट';

  @override
  String get placesNoMatches => 'मिल्ने ठाउँ छैन';

  @override
  String get placesNoMatchesHint =>
      'दूरी बढाउनुहोस्, अर्को प्रकार छान्नुहोस् वा फिल्टर घटाउनुहोस्।';

  @override
  String get placesClearFilters => 'फिल्टर हटाउनुहोस्';

  @override
  String placesWidenRadius(String km) {
    return '$km km सम्म खोज्नुहोस्';
  }

  @override
  String get placesSearchWider => 'अझ टाढा खोज्नुहोस्';

  @override
  String placesSearchingWider(String km) {
    return 'अझ टाढा खोज्दै: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km भित्र केही छैन।';
  }

  @override
  String get placesWideSearchCapped =>
      'टाढा खोज्ने लिमिट अहिलेलाई पुग्यो। वरपरका ठाउँ मात्र देखाइएको छ; पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get placesWideSearchCoolDown =>
      'फेरि टाढा खोज्नुअघि केही सेकेन्ड पर्खनुहोस्।';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQ को दैनिक सर्भर लिमिट नाघेकाले टाढा खोज्ने सुविधा अहिले बन्द छ।';

  @override
  String get placesWideSearchFailed =>
      'टाढा खोज्न सकिएन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get placeTagOpen24h => '24/7 खुला';

  @override
  String get placeTagOctane95 => 'अक्टेन 95';

  @override
  String get placeTagDigitalPayment => 'डिजिटल पेमेन्ट';

  @override
  String get placeTagEfiDiagnostics => 'EFI डायग्नोसिस';

  @override
  String get placeTagPunctureRepair => 'पन्चर टाल्ने';

  @override
  String get placeTagPaddockStand => 'प्याडक स्ट्यान्ड';

  @override
  String get placeTagGenuineParts => 'जेनुइन पार्ट्स';

  @override
  String get placeTagBikeParking => 'बाइक पार्किङ';

  @override
  String get placeTagRestrooms => 'शौचालय';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes मिनेट';
  }

  @override
  String get placeVerifiedBadge => 'प्रमाणित';

  @override
  String get placeRiderApproved => 'राइडरले रुचाएको';

  @override
  String get placeRiderApprovedHint =>
      'कम्तीमा 5 ThrottleIQ राइडरबाट 4.5★ वा बढी रेटिङ';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइडर',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'सेभ';

  @override
  String get placeSavedLabel => 'सेभ भयो';

  @override
  String get placeSavedSnack =>
      'सेभ भयो — \"सेभ गरेका\" ट्याबमा अफलाइन पनि भेटिन्छ';

  @override
  String get placeUnsavedSnack => 'सेभ गरेका ठाउँबाट हटाइयो';

  @override
  String get placeSaveFailed => 'सेभ गरेका ठाउँ अपडेट गर्न सकिएन';

  @override
  String radarWithin(String km) {
    return '$km km भित्र';
  }

  @override
  String get placesScanOsmTitle => 'यहाँ म्यापमा अहिले केही छैन';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ ले यो ठाउँका पेट्रोल पम्प, वर्कशप र पार्ट्स पसल OpenStreetMap भन्ने फ्री कम्युनिटी म्यापबाट ल्याउन सक्छ। तपाईंले थिचेपछि मात्र चल्छ, र एउटै ठाउँ दुई पटक थप्दैन।';

  @override
  String get placesScanOsm => 'OpenStreetMap स्क्यान गर्नुहोस्';

  @override
  String get placesScanning => 'स्क्यान हुँदै…';

  @override
  String get placesOsmDialogTitle => 'OpenStreetMap बाट इम्पोर्ट गर्ने?';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km भित्रका, OpenStreetMap मा भएका तर ThrottleIQ मा अहिले नभएका पेट्रोल पम्प, वर्कशप र पार्ट्स पसल थप्छ। यहाँ भइसकेका ठाउँ दोहोरिँदैनन्।';
  }

  @override
  String get placesOsmImportAction => 'इम्पोर्ट';

  @override
  String get placesMoreActions => 'थप';

  @override
  String get placesAddedByMe => 'मैले थपेका ठाउँ';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ ले तपाईंको लोकेसन देख्न सक्दैन';

  @override
  String get placesAllowLocation => 'लोकेसन अनुमति दिनुहोस्';

  @override
  String get placesGpsOffTitle => 'GPS बन्द छ';

  @override
  String get placesOfflineTitle => 'तपाईं अफलाइन हुनुहुन्छ';

  @override
  String get placesOfflineBody =>
      'वरपरका ठाउँ हेर्न इन्टरनेट चाहिन्छ। सेभ गरेका ठाउँ अफलाइन पनि चल्छन्।';

  @override
  String get placesOpenSaved => 'सेभ गरेका ठाउँ खोल्नुहोस्';

  @override
  String get savedPlacesEmptyTitle => 'अहिले सेभ गरेको ठाउँ छैन';

  @override
  String get savedPlacesEmptyBody =>
      'यहाँ राख्न कुनै पनि ठाउँको बुकमार्क थिच्नुहोस्। सेभ गरेका ठाउँ नेटवर्क नहुँदा पनि चल्छन्।';

  @override
  String get savedPlacesContributedBody =>
      'अरू राइडरका लागि तपाईंले थपेका ठाउँ हेर्नुहोस् र मिलाउनुहोस्।';

  @override
  String get addPlaceFeaturesLabel => 'सुविधा (ऐच्छिक)';

  @override
  String get addPlaceFeaturesHint => 'अर्को राइडरलाई के थाहा पाउँदा काम लाग्छ?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ठाउँ',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'कसले देख्ने भन्ने अपडेट गर्न सकिएन: $e';
  }

  @override
  String get deleteRouteQuestion => 'रुट मेटाउने?';

  @override
  String get thisRemovesSavedRoute =>
      'यसले सेभ गरेको रुट हटाउँछ। त्यो रुट आएको राइडमा केही फरक पर्दैन।';

  @override
  String get deleteRouteTitle => 'रुट मेटाउनुहोस्';

  @override
  String get routeNotFound => 'रुट भेटिएन';

  @override
  String get turns => 'मोड';

  @override
  String get ridden => 'चलाएको';

  @override
  String get privateLabel => 'निजी';

  @override
  String get anyRiderCanFind => 'जुनसुकै राइडरले यो रुट भेट्न र चलाउन सक्छ';

  @override
  String get onlyCanSeeThis => 'यो रुट तपाईंले मात्र देख्न सक्नुहुन्छ';

  @override
  String get startNavigation => 'नेभिगेसन सुरु गर्नुहोस्';

  @override
  String get turnByTurn => 'मोडैपिच्छेको बाटो';

  @override
  String get derivedFromRecordedTrack =>
      'रेकर्ड गरिएको ट्र्याकबाट बनाइएको — दूरी रुटअनुसार हो।';

  @override
  String get sharedByAnotherRider => 'अर्को राइडरले सेयर गरेको';

  @override
  String sharedBy(Object value) {
    return '$value ले सेयर गरेको';
  }

  @override
  String get canRideItBut =>
      'यो रुट चलाउन सक्नुहुन्छ, तर फेर्न वा मेटाउन यसको मालिकले मात्र सक्छन्।';

  @override
  String get locationPermissionOffSo =>
      'लोकेसन अनुमति बन्द छ, त्यसैले मोड ट्र्याक गर्न सकिँदैन। नेभिगेसन चलाउन सेटिङमा अन गर्नुहोस्।';

  @override
  String get locationServicesOffTurn =>
      'लोकेसन सेवा बन्द छ। नेभिगेसन चलाउन अन गर्नुहोस्।';

  @override
  String get thisRouteHasNo => 'यो रुटमा पछ्याउने ट्र्याक छैन।';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'रुटबाहिर — लाइनबाट $distanceM टाढा';
  }

  @override
  String get remaining => 'बाँकी';

  @override
  String get eta => 'लाग्ने समय';

  @override
  String get end => 'अन्त्य';

  @override
  String get etaUnderAMinute => '<1 मिनेट';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes मिनेट';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours घ $minutes मि';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance पछि';
  }

  @override
  String get navArrivedStillRecording => 'तपाईं पुग्नुभयो — अझै रेकर्ड हुँदै छ';

  @override
  String get navGuidanceStoppedStillRecording =>
      'बाटो देखाउन बन्द भयो। राइड अझै रेकर्ड हुँदै छ।';

  @override
  String get navStopGuidance => 'बाटो देखाउन रोक्नुहोस्';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns मोड';
  }

  @override
  String get navRecordsRideExplainer =>
      'यो रुट पछ्याउँदा \"रेकर्ड\" बटनले जस्तै राइड रेकर्ड हुन्छ।';

  @override
  String get navAttachExplainer =>
      'तपाईंले अहिले रेकर्ड गरिरहेको राइडमै बाटो देखाइनेछ।';

  @override
  String get navStartRideAndGuide => 'राइड सुरु गरेर बाटो देखाउनुहोस्';

  @override
  String get navGuideOnThisRide => 'यही राइडमा बाटो देखाउनुहोस्';

  @override
  String followedRoutePill(Object name) {
    return '$name पछ्याएको';
  }

  @override
  String get routes => 'रुट';

  @override
  String get myRoutes => 'मेरा रुट';

  @override
  String get discover => 'खोजी';

  @override
  String get noSavedRoutesYet => 'अहिले सेभ गरेको रुट छैन';

  @override
  String get noPublicRoutesYet => 'अहिले सार्वजनिक रुट छैन';

  @override
  String get finishRideThenTap =>
      'राइड सक्नुहोस्, अनि सेयर स्क्रिनमा \"रुटमा सेभ गर्नुहोस्\" थिच्नुहोस्।';

  @override
  String get publicRoutesOtherRiders =>
      'अरू राइडरले सेभ गरेका सार्वजनिक रुट यहाँ देखिन्छन्।';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× चलाएको';
  }

  @override
  String get thisRideHasNo => 'यो राइडमा रुटको रूपमा सेभ गर्ने ट्र्याक छैन।';

  @override
  String get routeSaved => 'रुट सेभ भयो';

  @override
  String get loadingTrack => 'ट्र्याक लोड हुँदै…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount पोइन्ट';
  }

  @override
  String get routeName => 'रुटको नाम';

  @override
  String get eGDhakaMawa => 'जस्तै काठमाडौं – नगरकोट बिहानको राइड';

  @override
  String get giveRouteName => 'रुटको नाम राख्नुहोस्';

  @override
  String get roadSurfaceBestTime =>
      'बाटोको अवस्था, चलाउने राम्रो समय, कहाँ रोकिने…';

  @override
  String get saveRoute => 'रुट सेभ गर्नुहोस्';

  @override
  String get topSpeed => 'टप स्पिड';

  @override
  String get bestScore => 'उत्कृष्ट स्कोर';

  @override
  String get allRides => 'सबै राइड';

  @override
  String get noRidesYetDot => 'अहिले राइड छैन।';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCount मध्ये $shownCount देखाइँदै';
  }

  @override
  String get distanceLower => 'दूरी';

  @override
  String get topLower => 'टप';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount हार्ड ब्रेक',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount झट्का',
    );
    return '$_temp0 · $rapidAccelCount एकाएक एक्सिलरेसन · $_temp1';
  }

  @override
  String get journey => 'तपाईंको यात्रा';

  @override
  String get goRideStartJourney =>
      'आफ्नो यात्रा सुरु गर्न एउटा राइडमा निस्कनुहोस्।';

  @override
  String get totalKm => 'कुल km';

  @override
  String level(Object level, Object rank) {
    return 'लेभल $level · $rank';
  }

  @override
  String get distanceOverTime => 'समयअनुसार दूरी';

  @override
  String get avgSpeedOverTime => 'समयअनुसार औसत स्पिड';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCount मध्ये $earnedCount पाइयो';
  }

  @override
  String get avgSpeedLower => 'औसत स्पिड';

  @override
  String get topSpeedLower => 'टप स्पिड';

  @override
  String get score => 'स्कोर';

  @override
  String get recentRides => 'भर्खरका राइड';

  @override
  String get rides => 'तपाईंका राइड';

  @override
  String shown(Object showing, Object total) {
    return '$total मध्ये $showing देखाइयो';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $badgesCount मध्ये $earnedCount पाइयो';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'तपाईं: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'अर्को: $def — $progress $unit बाँकी';
  }

  @override
  String get everyTierEarnedNothing =>
      'सबै तह पूरा भयो। यहाँ अब केही बाँकी छैन।';

  @override
  String earnedThreshold(Object threshold) {
    return 'पाइयो। $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold तपाईं $threshold2 $unit मध्ये $progress मा हुनुहुन्छ।';
  }

  @override
  String get notEnoughRidesYet => 'अहिले पर्याप्त राइड छैन';

  @override
  String get ridesAnalyticsTab => 'एनालिटिक्स';

  @override
  String get ridesHistoryTab => 'हिस्ट्री';

  @override
  String riderLevel(int level) {
    return 'लेभल $level';
  }

  @override
  String get chartDistancePerRide => 'प्रति राइड दूरी';

  @override
  String get chartWeeklyDistance => 'प्रति हप्ता दूरी';

  @override
  String get chartAvgSpeed => 'औसत स्पिड';

  @override
  String get chartTopSpeed => 'टप स्पिड';

  @override
  String get chartRideDuration => 'राइडको समय';

  @override
  String get chartMovingVsStopped => 'चलेको र रोकिएको';

  @override
  String get chartJamTime => 'जाममा परेको समय';

  @override
  String get chartRidingScore => 'राइडिङ स्कोर';

  @override
  String get chartHardBraking => 'हार्ड ब्रेक';

  @override
  String get chartRapidAccel => 'एकाएक एक्सिलरेसन';

  @override
  String get chartOverspeed => 'प्रति राइड ओभरस्पिड अलर्ट';

  @override
  String get chartMaxLean => 'प्रति राइड अधिकतम लिन एङ्गल';

  @override
  String get chartPeakG => 'प्रति राइड घुम्तीको अधिकतम g';

  @override
  String get chartElevationGain => 'प्रति राइड कुल उकालो';

  @override
  String get chartActivityCalendar => 'राइड गरेका दिन';

  @override
  String get chartHourOfDay => 'कति बजे राइड';

  @override
  String get chartWeekday => 'कुन बार राइड';

  @override
  String get chartDistanceByBike => 'प्रति बाइक दूरी';

  @override
  String get chartLongestRides => 'सबैभन्दा लामा राइड';

  @override
  String get analyticsRange7d => '7 दिन';

  @override
  String get analyticsRange30d => '30 दिन';

  @override
  String get analyticsRange90d => '90 दिन';

  @override
  String get analyticsRange1y => '1 वर्ष';

  @override
  String get analyticsRangeAll => 'सबै';

  @override
  String get analyticsMin => 'न्यूनतम';

  @override
  String get analyticsMax => 'अधिकतम';

  @override
  String get analyticsAvg => 'औसत';

  @override
  String get analyticsTotal => 'जम्मा';

  @override
  String get analyticsTrend => 'अघिल्लोको तुलनामा';

  @override
  String get analyticsNoTrend => 'पहिलेको डाटा छैन';

  @override
  String get analyticsInsight => 'के देखियो';

  @override
  String get analyticsData => 'डाटा';

  @override
  String get analyticsDownloadData => 'डाटा डाउनलोड';

  @override
  String get analyticsExportFailed => 'डाटा एक्सपोर्ट गर्न सकिएन';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'मिति';

  @override
  String get analyticsColWeekOf => 'हप्ता सुरु';

  @override
  String get analyticsColHour => 'घण्टा';

  @override
  String get analyticsColDay => 'बार';

  @override
  String get analyticsColBike => 'बाइक';

  @override
  String get analyticsColRides => 'राइड';

  @override
  String get analyticsColMoving => 'चलेको';

  @override
  String get analyticsColStopped => 'रोकिएको';

  @override
  String get analyticsColLateral => 'घुम्ती';

  @override
  String get analyticsColAccel => 'एक्सिलरेसन';

  @override
  String get analyticsColBrake => 'ब्रेक';

  @override
  String get analyticsColClimb => 'उकालो';

  @override
  String get analyticsColDescent => 'ओरालो';

  @override
  String get analyticsUnitMin => 'मिनेट';

  @override
  String get analyticsUnitRides => 'राइड';

  @override
  String get analyticsUnitEvents => 'घटना';

  @override
  String get analyticsUnknownBike => 'अज्ञात बाइक';

  @override
  String get yearInReviewTitle => 'वर्षभरिको झलक';

  @override
  String yearInReviewHeading(String year) {
    return 'दुई पाङ्ग्रामा मेरो $year';
  }

  @override
  String get yearInReviewLongestRide => 'सबैभन्दा लामो राइड';

  @override
  String get yearInReviewFavouriteBike => 'मनपर्ने बाइक';

  @override
  String get yearInReviewShareFailed =>
      'फोटो बनाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get yearInReviewLoadFailed => 'तपाईंका राइड लोड गर्न सकिएन।';

  @override
  String get yearInReviewRideTime => 'राइड गरेको समय';

  @override
  String yearInReviewHours(String hours) {
    return '$hours घण्टा';
  }

  @override
  String get yearInReviewBusiestMonth => 'सबैभन्दा व्यस्त महिना';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$year को तुलनामा $change';
  }

  @override
  String get yearInReviewGetApp =>
      'ThrottleIQ मा आफ्ना राइड फ्रीमा ट्र्याक गर्नुहोस्। Google Play मा पाउन स्क्यान गर्नुहोस्।';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'दुई पाङ्ग्रामा मेरो $year, अहिलेसम्म';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$year को यही समयको तुलनामा $change';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'दुई पाङ्ग्रामा तपाईंको $year तयार छ। हेर्न र सेयर गर्न थिच्नुहोस्।';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQ को राइड झलक';

  @override
  String get yearStoryFooter => 'Google Play मा फ्री';

  @override
  String get yearStoryDistanceKicker => 'चलाएको दूरी';

  @override
  String yearStoryEarthLaps(String laps) {
    return 'पृथ्वीको $laps फन्को';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return 'पृथ्वीको एक फन्कोको $percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'ढाका – कक्सबजार, $times पटक';
  }

  @override
  String get yearStoryRidesKicker => 'यो वर्षका राइड';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days अलग-अलग दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'सबैभन्दा लामो सिलसिला: लगातार $days दिन';
  }

  @override
  String get yearStoryTimeKicker => 'बाइकमा बिताएका घण्टा';

  @override
  String get yearStoryHoursUnit => 'घण्टा';

  @override
  String yearStoryTimeDays(String days) {
    return 'दिनरात जोड्दा $days दिन';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'औसत राइड: $minutes मिनेट';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'त्यो महिना $distance चलाएको';
  }

  @override
  String get yearStoryWeekdayKicker => 'राइडको मनपर्ने बार';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'मेरा राइडको $percent%';
  }

  @override
  String get yearStoryClockKicker => 'मेरो राइडिङ घडी';

  @override
  String get yearStoryEarlyBird => 'बिहानीको राइडर';

  @override
  String get yearStoryDaylight => 'दिउँसोको राइडर';

  @override
  String get yearStorySunset => 'साँझको राइडर';

  @override
  String get yearStoryNightOwl => 'रातको राइडर';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'मेरा $percent% राइड झिसमिसेमै सुरु भए';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'मेरा $percent% राइड दिउँसै भए';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'मेरा $percent% राइड घाम अस्ताउने बेला सुरु भए';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'मेरा $percent% राइड अँध्यारो भएपछि सुरु भए';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$date मा';
  }

  @override
  String yearStoryRoute(String name) {
    return 'रुट: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return 'मेरो औसत राइडको $times×';
  }

  @override
  String get yearStoryClimbKicker => 'चढेको मिटर';

  @override
  String get yearStoryMetresUnit => 'मिटर';

  @override
  String yearStoryEverestTimes(String times) {
    return 'सगरमाथाको $times×';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'सगरमाथाको $percent%';
  }

  @override
  String get yearStoryLeanKicker => 'सबैभन्दा ठूलो लिन एङ्गल';

  @override
  String get yearStoryLeanNote => 'GPS बाट अनुमानित';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'मेरा $total राइडमध्ये $count';
  }

  @override
  String get yearStoryGrowthKicker => 'लेभल बढ्यो';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year भन्दा बढी किलोमिटर';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$year को यही समयभन्दा बढी किलोमिटर';
  }

  @override
  String get yearStoryMute => 'म्युजिक म्युट';

  @override
  String get yearStoryUnmute => 'म्युजिक अन';

  @override
  String get yearStoryNext => 'अर्को पेज';

  @override
  String get yearStoryPrevious => 'अघिल्लो पेज';

  @override
  String get yearStoryReplay => 'फेरि हेर्ने';

  @override
  String get yearStoryChooseYear => 'वर्ष छान्नुहोस्';

  @override
  String get yearStoryShareSlide => 'यो सेयर गर्नुहोस्';

  @override
  String get yearStoryVideoKicker => 'अनि एउटा कुरा';

  @override
  String get yearStoryVideoTitle => 'तपाईंको पूरै वर्ष, एउटै भिडियोमा';

  @override
  String yearStoryVideoBody(String seconds) {
    return 'म्युजिकसहित $seconds सेकेन्ड, Reels, Shorts र Status मा मिल्ने साइजमा।';
  }

  @override
  String get yearStoryVideoCreate => 'भिडियो बनाउनुहोस्';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'तपाईंको भिडियो बन्दै छ… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'यो स्क्रिन खुलै राख्नुहोस्।';

  @override
  String get yearStoryVideoShare => 'भिडियो सेयर';

  @override
  String get yearStoryVideoSave => 'फोटोमा सेभ गर्नुहोस्';

  @override
  String get yearStoryVideoSaved => 'भिडियो तपाईंको फोटोमा सेभ भयो।';

  @override
  String get yearStoryVideoFailed =>
      'भिडियो बनाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get analyticsTapForDetails => 'विवरण हेर्न चार्ट थिच्नुहोस्';

  @override
  String get insightNotEnoughData => 'यो अवधिमा अहिले पर्याप्त राइड छैन।';

  @override
  String insightTrendUp(String percent) {
    return 'अघिल्लो अवधिभन्दा $percent% बढी।';
  }

  @override
  String insightTrendDown(String percent) {
    return 'अघिल्लो अवधिभन्दा $percent% कम।';
  }

  @override
  String get insightTrendFlat => 'अघिल्लो अवधिजस्तै छ।';

  @override
  String insightPeakValue(String value, String date) {
    return 'सबैभन्दा बढी $date मा $value थियो।';
  }

  @override
  String insightPeakHour(String hour) {
    return 'तपाईं प्रायः $hour तिर राइड गर्नुहुन्छ।';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'तपाईं सबैभन्दा धेरै $day राइड गर्नुहुन्छ।';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return 'तपाईंको दूरीको $percent% $bike ले पूरा गरेको हो।';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'तपाईंले लगातार $current दिन राइड गर्नुभयो। तपाईंको रेकर्ड $longest हो।';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'तपाईंले सबैभन्दा धेरै लगातार $longest दिन राइड गर्नुभएको छ।';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'तपाईंको सबैभन्दा लामो राइड $date मा $value थियो।';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$total मध्ये $clean राइडमा एउटा पनि भएन।';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'राइडिङ समयको $percent% तपाईं रोकिनुभयो।';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'तपाईंको सबैभन्दा ठूलो लिन एङ्गल $date मा करिब $value थियो। GPS बाट अनुमान गरिएको हो, त्यसैले मोटामोटी मात्र मान्नुहोस्।';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइड',
    );
    return '$_temp0 मा तपाईं जम्मा $value उकालो चढ्नुभयो।';
  }

  @override
  String get cropPhoto => 'फोटो क्रप';

  @override
  String get free => 'फ्री';

  @override
  String get couldNotOpenThat => 'त्यो फोटो खोल्न सकिएन।';

  @override
  String get couldNotSaveCropped => 'क्रप गरेको फोटो सेभ गर्न सकिएन।';

  @override
  String get done => 'भयो';

  @override
  String get rotate => 'घुमाउनुहोस्';

  @override
  String get pleaseDescribeProblemBefore =>
      'पठाउनुअघि समस्या के हो लेख्नुहोस्।';

  @override
  String get couldNotSendReport =>
      'रिपोर्ट पठाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get describeWhatHappenedUid =>
      'के भयो लेख्नुहोस्। तपाईंको UID र एपको भर्सन आफैँ जोडिन्छ।';

  @override
  String get eGMessagesWouldnt =>
      'जस्तै \"म्यासेज गएन — अनुमतिको त्रुटि देखायो।\"';

  @override
  String get sending => 'पठाउँदै…';

  @override
  String get sendReport => 'रिपोर्ट पठाउनुहोस्';

  @override
  String get startCaps => 'सुरु';

  @override
  String get finishCaps => 'अन्त्य';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return '$polylineCount मध्ये #$selectedPointIndex नम्बरको पोइन्ट';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS पोइन्ट • पोइन्ट हेर्न रुट थिच्नुहोस्';
  }

  @override
  String get saveRouteTitle => 'रुट सेभ गर्नुहोस्';

  @override
  String get dragMapMovePin => 'पिन सार्न म्याप तान्नुहोस्';

  @override
  String get noRouteRecorded => 'रुट रेकर्ड भएको छैन';

  @override
  String get sortRecent => 'भर्खरका';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMap बाट $count ठाउँ इम्पोर्ट भयो',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'तपाईं अफलाइन हुनुहुन्छ। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get errTimeout =>
      'धेरै समय लाग्यो। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get errNoPermission => 'यो हेर्ने अनुमति तपाईंलाई छैन।';

  @override
  String get errNotFound => 'त्यो भेटिएन — हटाइएको हुन सक्छ।';

  @override
  String get errTooManyRequests =>
      'अहिले धेरै राइडरले चलाइरहेकाले ThrottleIQ को डाटाबेसमा लोड बढी छ। पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get overQuotaBar =>
      'अहिले धेरै राइडरले चलाइरहेकाले ThrottleIQ को डाटाबेसमा लोड बढी छ। तपाईंको डाटा यो फोनमा सुरक्षित छ र आफैँ अपलोड हुन्छ, प्रायः एक दिनभित्र।';

  @override
  String get errNotReady =>
      'यो अझै तयार छैन। केही मिनेटपछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get errLoadGeneric =>
      'यो लोड गर्दा केही गडबड भयो। फेरि प्रयास गर्नुहोस्।';

  @override
  String get errUnknown => 'अज्ञात त्रुटि भयो';

  @override
  String get authUserNotFound =>
      'यो इमेलको अकाउन्ट भेटिएन। पहिले साइन अप गर्नुहोस्।';

  @override
  String get authWrongPassword => 'पासवर्ड मिलेन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get authInvalidEmail => 'इमेल ठेगाना मिलेन।';

  @override
  String get authUserDisabled => 'यो अकाउन्ट बन्द गरिएको छ।';

  @override
  String get authOperationNotAllowed => 'इमेलबाट साइन इन गर्ने सुविधा अन छैन।';

  @override
  String get authTooManyRequests =>
      'धेरै पटक साइन इन प्रयास भयो। पछि फेरि प्रयास गर्नुहोस्।';

  @override
  String get authInvalidCredential => 'इमेल वा पासवर्ड मिलेन।';

  @override
  String get authEmailInUse => 'यो इमेलको अकाउन्ट पहिल्यै छ।';

  @override
  String get authWeakPassword =>
      'पासवर्ड कमजोर छ। कम्तीमा 6 क्यारेक्टर राख्नुहोस्।';

  @override
  String get authNetworkFailed => 'नेटवर्क त्रुटि। इन्टरनेट जाँच्नुहोस्।';

  @override
  String get authAccountExistsDifferent =>
      'यो इमेलको अकाउन्ट छ, तर साइन इन गर्ने तरिका अर्कै छ।';

  @override
  String get errNetworkFailed => 'नेटवर्क जोडिएन। इन्टरनेट जाँच्नुहोस्।';

  @override
  String get errPermissionDenied =>
      'अनुमति मिलेन। आफ्नो अकाउन्टको सेटिङ जाँच्नुहोस्।';

  @override
  String get errGeneric => 'केही गडबड भयो। फेरि प्रयास गर्नुहोस्।';

  @override
  String get errLocationOff =>
      'लोकेसन बन्द छ। यो फिचर चलाउन फोनको सेटिङमा GPS अन गर्नुहोस्।';

  @override
  String get errLocationPermission =>
      'यो फिचरलाई लोकेसन अनुमति चाहिन्छ। सेटिङ → ThrottleIQ मा गएर अनुमति दिनुहोस्।';

  @override
  String get errLocationGeneric =>
      'तपाईंको लोकेसन पाउन सकिएन। GPS अन छ कि छैन हेरेर फेरि प्रयास गर्नुहोस्।';

  @override
  String authGeneric(String error) {
    return 'साइन इन त्रुटि: $error';
  }

  @override
  String get placeCatFuel => 'पेट्रोल';

  @override
  String get placeCatGarage => 'वर्कशप';

  @override
  String get placeCatParts => 'पार्ट्स';

  @override
  String get placeCatAiCamera => 'AI क्यामेरा';

  @override
  String get placeCatPolice => 'प्रहरी';

  @override
  String get placeCatRecreation => 'घुमघाम';

  @override
  String get greetLateNight1 => 'राति अबेरको राइड, है?';

  @override
  String get greetLateNight2 => 'यति बेला त बाटो तपाईंकै हो।';

  @override
  String get greetLateNight3 => 'निद्रा लागेन? एक राइड लगाऔँ।';

  @override
  String greetLateNight4(String name) {
    return 'बाटो खाली छ, $name।';
  }

  @override
  String get greetLateNight5 => 'बाहिर तपाईं मात्र हुनुहुन्छ।';

  @override
  String get greetEarlyMorning1 => 'जाम लाग्नुअघि निस्कौँ।';

  @override
  String get greetEarlyMorning2 => 'चिसो स्टार्ट, खाली बाटो।';

  @override
  String get greetEarlyMorning3 => 'सूर्योदयको राइडको मज्जै अर्कै।';

  @override
  String greetEarlyMorning4(String name) {
    return 'बिहानै उठ्नुभयो, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'आज सबैभन्दा पहिले तपाईं।';

  @override
  String greetMorning1(String name) {
    return 'शुभ बिहानी, $name।';
  }

  @override
  String get greetMorning2 => 'तपाईं तयार भए जाऔँ।';

  @override
  String get greetMorning3 => 'पहिले कफी, अनि घुम्ती।';

  @override
  String get greetMorning4 => 'फुल ट्याङ्की, नयाँ दिन।';

  @override
  String greetMorning5(String name) {
    return 'आज कता, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'नमस्ते, $name।';
  }

  @override
  String get greetAfternoon2 => 'राइडका लागि गजबको दिन।';

  @override
  String get greetAfternoon3 => 'घाम लाग्यो। बाटोले बोलायो।';

  @override
  String greetAfternoon4(String name) {
    return 'घर फर्कँदा लामो बाटो, $name?';
  }

  @override
  String get greetAfternoon5 => 'सुटुक्क निस्कने बेला यही हो।';

  @override
  String greetEvening1(String name) {
    return 'शुभ साँझ, $name।';
  }

  @override
  String get greetEvening2 => 'घाम ढल्कियो। जाऔँ।';

  @override
  String greetEvening3(String name) {
    return 'साँझको राइड, $name?';
  }

  @override
  String get greetEvening4 => 'काम सकियो। गियर लगाऔँ।';

  @override
  String get greetEvening5 => 'दिनको सबैभन्दा राम्रो उज्यालो।';

  @override
  String get greetNight1 => 'रातको राइडर।';

  @override
  String get greetNight2 => 'सुत्नुअघि अर्को एक राइड?';

  @override
  String greetNight3(String name) {
    return 'बाटो शान्त छ, $name।';
  }

  @override
  String get greetNight4 => 'चिसो हावा, खाली लेन।';

  @override
  String greetNight5(String name) {
    return 'हेडलाइट अन, $name।';
  }

  @override
  String get greetingNameFallback => 'राइडर';

  @override
  String get quote0Setup => 'तपाईंको राइड,';

  @override
  String get quote0Payoff => 'अझ स्मार्ट।';

  @override
  String get quote1Setup => 'दुई पाङ्ग्रा,';

  @override
  String get quote1Payoff => 'एउटै धड्कन।';

  @override
  String get quote2Setup => 'हरेक राइड,';

  @override
  String get quote2Payoff => 'लेखिराख्न लायक कथा।';

  @override
  String get quote3Setup => 'थ्रोटलमा भरोसा,';

  @override
  String get quote3Payoff => 'बाटोको सम्मान।';

  @override
  String get quote4Setup => 'अगाडिको बाटो नै';

  @override
  String get quote4Payoff => 'चाहिने एउटै प्लान हो।';

  @override
  String get quote5Setup => 'हावासँगै चलाऔँ,';

  @override
  String get quote5Payoff => 'बाटो आफ्नै बनाऔँ।';

  @override
  String get quote6Setup => 'स्मुथ नै छिटो हो।';

  @override
  String get quote6Payoff => 'छिटो नै स्मुथ हो।';

  @override
  String get quote7Setup => 'कुनै कुनै बाटो';

  @override
  String get quote7Payoff => 'कहिल्यै बिर्सिँदैन।';

  @override
  String get quote8Setup => 'क्षितिज पछ्याऔँ,';

  @override
  String get quote8Payoff => 'रेडलाइन होइन।';

  @override
  String get quote9Setup => 'किलोमिटरले नै';

  @override
  String get quote9Payoff => 'बाइक आफ्नो बनाउँछ।';

  @override
  String get quote10Setup => 'हरेक गियर चेन्ज';

  @override
  String get quote10Payoff => 'एउटा निर्णय हो।';

  @override
  String get quote11Setup => 'टाढा चलाऔँ।';

  @override
  String get quote11Payoff => 'बुद्धि पुर्‍याएर चलाऔँ।';

  @override
  String get quote12Setup => 'गजबका राइड';

  @override
  String get quote12Payoff => 'प्लानबिनै सुरु हुन्छन्।';

  @override
  String get quote13Setup => 'दुई पाङ्ग्रा,';

  @override
  String get quote13Payoff => 'अनन्त बाटो।';

  @override
  String get quote14Setup => 'गति पनि';

  @override
  String get quote14Payoff => 'एक किसिमको स्वतन्त्रता हो।';

  @override
  String get quote15Setup => 'बाटोलाई पढौँ,';

  @override
  String get quote15Payoff => 'बाटोले हामीलाई पढ्नुअघि।';

  @override
  String get noRatingsYet => 'अहिले रेटिङ छैन';

  @override
  String get statusOverdue => 'ढिलो भयो';

  @override
  String get statusOk => 'ठिक';

  @override
  String get crashSuspectedBadge => 'सम्भावित दुर्घटना';

  @override
  String scoreValue(int score) {
    return 'स्कोर $score';
  }

  @override
  String get activePill => 'एक्टिभ';

  @override
  String get captionLabel => 'क्याप्सन';

  @override
  String get commentsLabel => 'कमेन्ट';

  @override
  String get ridersLabel => 'राइडर';

  @override
  String get rankNewRider => 'नयाँ राइडर';

  @override
  String get rankWeekendRider => 'शनिबारे राइडर';

  @override
  String get rankSteadyCruiser => 'स्टेडी क्रुजर';

  @override
  String get rankRoadRegular => 'नियमित राइडर';

  @override
  String get rankSeasonedRider => 'अनुभवी राइडर';

  @override
  String get rankRoadMaster => 'बाटोको मास्टर';

  @override
  String get tiersLabel => 'तह';

  @override
  String get rankVeteran => 'भेट्रान';

  @override
  String get badgeFamFirstName => 'पहिलो राइड';

  @override
  String get badgeFamFirstAbout =>
      'हरेक राइडरको सुरुवात — तपाईंको पहिलो रेकर्ड गरेको राइड।';

  @override
  String get badgeFamFirstReq => 'पहिलो राइड रेकर्ड गर्नुहोस्।';

  @override
  String get badgeRungFirstRide => 'पहिलो राइड';

  @override
  String get badgeFamRidesName => 'राइड';

  @override
  String get badgeFamRidesAbout =>
      'तपाईंले अहिलेसम्म कति राइड रेकर्ड गर्नुभयो।';

  @override
  String badgeFamRidesReq(String n) {
    return '$n राइड रेकर्ड गर्नुहोस्।';
  }

  @override
  String get badgeRungRides10 => '10 राइड';

  @override
  String get badgeRungRides25 => '25 राइड';

  @override
  String get badgeRungRides50 => '50 राइड';

  @override
  String get badgeRungRides100 => '100 राइड';

  @override
  String get badgeRungRides250 => '250 राइड';

  @override
  String get badgeFamDistanceName => 'दूरी';

  @override
  String get badgeFamDistanceAbout => 'रेकर्ड गरेका सबै राइडको कुल दूरी।';

  @override
  String badgeFamDistanceReq(String n) {
    return 'जम्मा $n km चलाउनुहोस्।';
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
  String get badgeFamLongRideName => 'सबैभन्दा लामो राइड';

  @override
  String get badgeFamLongRideAbout =>
      'रेकर्ड गरेको तपाईंको सबैभन्दा लामो एउटा राइडको दूरी।';

  @override
  String badgeFamLongRideReq(String n) {
    return 'एकै राइडमा $n km चलाउनुहोस्।';
  }

  @override
  String get badgeRungLongRide50 => 'दिनभरको राइडर';

  @override
  String get badgeRungLongRide100 => 'सेन्चुरी';

  @override
  String get badgeRungLongRide200 => 'लामो बाटोको राइडर';

  @override
  String get badgeRungLongRide400 => 'टुरर';

  @override
  String get badgeRungLongRide800 => 'फलामे राइडर';

  @override
  String get badgeFamSaddleTimeName => 'बाइकमा बिताएको समय';

  @override
  String get badgeFamSaddleTimeAbout =>
      'रेकर्ड गरेको तपाईंको सबैभन्दा लामो एउटा राइडको समय।';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'रेकर्डिङ बन्द नगरी $n घण्टा राइड गर्नुहोस्।';
  }

  @override
  String get badgeRungSaddle1h => 'एक घण्टा';

  @override
  String get badgeRungSaddle2h => 'दुई घण्टा';

  @override
  String get badgeRungSaddle4h => 'चार घण्टा';

  @override
  String get badgeRungSaddle8h => 'आठ घण्टा';

  @override
  String get badgeFamNightName => 'नाइट राइडर';

  @override
  String get badgeFamNightAbout =>
      'राति 9 बजेपछि वा बिहान 4 बजेअघि सुरु भएका राइड।';

  @override
  String badgeFamNightReq(String n) {
    return 'राति 9 देखि बिहान 4 बजेभित्र $n राइड सुरु गर्नुहोस्।';
  }

  @override
  String get badgeRungNight1 => 'अँध्यारोपछि';

  @override
  String get badgeRungNight5 => 'रातको राइडर';

  @override
  String get badgeRungNight25 => 'जुनेली राइडर';

  @override
  String get badgeRungNight50 => 'रातभरको साथी';

  @override
  String get badgeFamEarlyName => 'बिहानीको राइडर';

  @override
  String get badgeFamEarlyAbout => 'बिहान 4 देखि 7 बजेभित्र सुरु भएका राइड।';

  @override
  String badgeFamEarlyReq(String n) {
    return 'बिहान 4 देखि 7 बजेभित्र $n राइड सुरु गर्नुहोस्।';
  }

  @override
  String get badgeRungEarly1 => 'सूर्योदय राइड';

  @override
  String get badgeRungEarly5 => 'बिहानीको राइडर';

  @override
  String get badgeRungEarly25 => 'झिसमिसे गस्ती';

  @override
  String get badgeFamStreakName => 'लगातार राइड';

  @override
  String get badgeFamStreakAbout =>
      'राइड रेकर्ड भएका सबैभन्दा धेरै लगातार दिन।';

  @override
  String badgeFamStreakReq(String n) {
    return 'लगातार $n दिन राइड गर्नुहोस्।';
  }

  @override
  String get badgeRungStreak3 => 'लगातार 3 दिन';

  @override
  String get badgeRungStreak7 => 'लगातार 7 दिन';

  @override
  String get badgeRungStreak14 => 'लगातार 14 दिन';

  @override
  String get badgeRungStreak30 => 'लगातार 30 दिन';

  @override
  String get badgeFamSmoothName => 'स्मुथनेस';

  @override
  String get badgeFamSmoothAbout =>
      'तपाईंको औसत राइडिङ स्कोर — हार्ड ब्रेक, एकाएक एक्सिलरेसन र झट्का कम भए स्कोर बढी आउँछ।';

  @override
  String badgeFamSmoothReq(String n) {
    return 'कम्तीमा 5 राइडमा औसत $n पोइन्ट ल्याउनुहोस्।';
  }

  @override
  String get badgeRungSmooth80 => 'स्थिर हात';

  @override
  String get badgeRungSmoothOperator => 'स्मुथ अपरेटर';

  @override
  String get badgeRungSmooth95 => 'रेसमजस्तै';

  @override
  String get badgeRungSmooth98 => 'सहजै';

  @override
  String get badgeUnitRides => 'राइड';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'घण्टा';

  @override
  String get badgeUnitDays => 'दिन';

  @override
  String get badgeUnitPts => 'पोइन्ट';

  @override
  String get badgeTierBronze => 'ब्रोन्ज';

  @override
  String get badgeTierSilver => 'सिल्भर';

  @override
  String get badgeTierGold => 'गोल्ड';

  @override
  String get badgeTierPlatinum => 'प्लाटिनम';

  @override
  String get badgeTierDiamond => 'डायमन्ड';

  @override
  String get turnStart => 'सुरु';

  @override
  String get turnSlightLeft => 'हल्का बायाँ';

  @override
  String get turnLeft => 'बायाँ मोड्नुहोस्';

  @override
  String get turnSharpLeft => 'तीखो बायाँ';

  @override
  String get turnSlightRight => 'हल्का दायाँ';

  @override
  String get turnRight => 'दायाँ मोड्नुहोस्';

  @override
  String get turnSharpRight => 'तीखो दायाँ';

  @override
  String get turnUTurn => 'यू-टर्न गर्नुहोस्';

  @override
  String get turnStraight => 'सीधै जानुहोस्';

  @override
  String get turnArrive => 'तपाईं पुग्नुभयो';

  @override
  String get compassNorth => 'उत्तर';

  @override
  String get compassNorthEast => 'उत्तर-पूर्व';

  @override
  String get compassEast => 'पूर्व';

  @override
  String get compassSouthEast => 'दक्षिण-पूर्व';

  @override
  String get compassSouth => 'दक्षिण';

  @override
  String get compassSouthWest => 'दक्षिण-पश्चिम';

  @override
  String get compassWest => 'पश्चिम';

  @override
  String get compassNorthWest => 'उत्तर-पश्चिम';

  @override
  String turnHead(String direction) {
    return '$direction तिर लाग्नुहोस्';
  }

  @override
  String get notifChannelCrash => 'दुर्घटना अलर्ट';

  @override
  String get notifChannelCrashDesc =>
      'तपाईं दुर्घटनामा पर्नुभएको हुन सक्छ भन्ने ThrottleIQ लाई लागेमा देखिन्छ। बन्द नगर्नुहोस्।';

  @override
  String get notifChannelRides => 'राइड पक्का गर्ने';

  @override
  String get notifChannelRidesDesc =>
      'आफैँ पत्ता लागेको राइड कुन बाइकको थियो भनेर सोध्छ।';

  @override
  String get notifChannelDigest => 'साप्ताहिक सारांश';

  @override
  String get notifChannelDigestDesc => 'तपाईंको हप्ताभरिको राइडिङ सारांश।';

  @override
  String get notifCrashTitle => 'दुर्घटना पत्ता लाग्यो';

  @override
  String notifCrashBody(int seconds) {
    return 'तपाईं ठिक हुनुहुन्छ भने $seconds सेकेन्डभित्र \"म ठिक छु\" थिच्नुहोस्। ThrottleIQ ले तपाईंका लागि कसैलाई सम्पर्क गर्दैन।';
  }

  @override
  String get notifImOk => 'म ठिक छु';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'राइड पत्ता लाग्यो — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'यो $bike मा राख्यौँ। पक्का गर्न वा फेर्न थिच्नुहोस्।';
  }

  @override
  String get notifRecordingStoppedTitle => 'रेकर्डिङ रोकियो';

  @override
  String get notifRecordingStoppedBody =>
      'राइडको बीचमै फोनले ThrottleIQ रोकिदियो। राइड फेरि सुरु गर्न थिच्नुहोस्।';

  @override
  String get notifForgottenRideTitle => 'अझै राइडमै हुनुहुन्छ?';

  @override
  String notifForgottenRideBody(String time) {
    return '$time देखि तपाईंको बाइक चलेको छैन। त्यहीँ राइड सक्न ThrottleIQ खोल्नुहोस्।';
  }

  @override
  String get notifRecordingIdleBody =>
      'तपाईंको राइड केही बेरदेखि नचलेकाले रेकर्डिङ रोकियो। राइड सक्न ThrottleIQ खोल्नुहोस्।';

  @override
  String get notifConfirm => 'पक्का';

  @override
  String get notifDigestTitle => 'आजको राइड';

  @override
  String get notifDigestTap => 'आजको दिन हेर्न थिच्नुहोस्।';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides राइड',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइडको बाइक पक्का गर्न बाँकी',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'नाम नखुल्ने प्रयोग तथ्यांक सेयर गर्ने';

  @override
  String get shareUsageStatsDesc =>
      'कुन स्क्रिन चलाइयो र राइड सुरु गर्ने जस्ता केही मुख्य कदम मात्र। तपाईंको लोकेसन, राइड, म्यासेज वा नाम कहिल्यै होइन — र विज्ञापन पनि छैन।';

  @override
  String get safeQrPrintAction => 'स्टिकर प्रिन्ट';

  @override
  String get safeQrStickerTitle => 'आपतकालीन मेडिकल जानकारी';

  @override
  String get safeQrStickerCaption =>
      'जुनसुकै फोनको क्यामेराले स्क्यान गर्नुहोस्। अफलाइन पनि चल्छ।';

  @override
  String get safeQrPrintFailed => 'प्रिन्ट विन्डो खोल्न सकिएन।';

  @override
  String get feedSortHot => 'चर्चित';

  @override
  String get joinRideBadCode => 'यो कोडको कुनै राइड छैन।';

  @override
  String get joinRideAlreadyEnded => 'यो राइड सकिइसक्यो।';

  @override
  String get joinRideFull => 'यो राइड भरियो।';

  @override
  String get joinRideRemoved => 'राइड बनाउनेले तपाईंलाई यो राइडबाट हटाउनुभयो।';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'एकै पटक $max साथीसँग मात्र राइड गर्न सकिन्छ।';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'सँगै राइड गर्न कम्तीमा 1 राइडर छान्नुहोस्।';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'कम्तीमा $min राइडर छान्नुहोस् — अझै $short चाहिन्छ।';
  }

  @override
  String get usernameRuleError =>
      'युजरनेम 3-20 क्यारेक्टरको हुनुपर्छ: अक्षर, अंक वा अन्डरस्कोर।';

  @override
  String get groupRideTalkButton => 'ग्रुप टक';

  @override
  String get groupRideLiveBannerTitle => 'तपाईं लाइभ ग्रुप राइडमा हुनुहुन्छ';

  @override
  String get groupRideLiveBannerAction => 'पुस-टु-टक खोल्नुहोस्';

  @override
  String get groupRideRideStats => 'राइडको तथ्यांक';

  @override
  String get maintSettingsTitle => 'मेन्टेनेन्स सेटिङ';

  @override
  String get maintCustomizeChecks => 'चेक मिलाउनुहोस्';

  @override
  String get maintCustomizeChecksSubtitle =>
      'के ट्र्याक गर्ने र कति-कतिमा, छान्नुहोस्';

  @override
  String get maintSyncOdometer => 'ओडोमिटर मिलाउनुहोस्';

  @override
  String get maintSyncOdometerSubtitle =>
      'एपलाई बाइकको असली रिडिङसँग मिलाउनुहोस्';

  @override
  String get maintResetLogSubtitle =>
      'धेरै कुरा एकैचोटि सर्भिस गरेको भनेर चिनो लगाउनुहोस्';

  @override
  String get maintDistanceUnits => 'दूरीको एकाइ';

  @override
  String get currencyTitle => 'मुद्रा';

  @override
  String get currencyHint => 'चिन्ह मात्र बदलिन्छ, रकम बदलिँदैन।';

  @override
  String get maintRunningCosts => 'चलाउने खर्च';

  @override
  String get maintRunningCostsEmpty =>
      'हरेक राइडको खर्च हेर्न पेट्रोलको भाउ, माइलेज र सर्भिस खर्च हाल्नुहोस्';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost प्रति $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'प्रति लिटर मूल्य';

  @override
  String get maintFuelPricePerGallon => 'प्रति ग्यालन मूल्य';

  @override
  String get maintAverageMileage => 'औसत माइलेज';

  @override
  String get maintServiceCosts => 'सर्भिस खर्च';

  @override
  String get maintServiceCostsHint =>
      'सामान्यतया लाग्ने खर्च राख्न कुनै एक थिच्नुहोस्। खर्चसहित सर्भिस लेख्न थालेपछि त्यसको औसत प्रयोग हुन्छ।';

  @override
  String get maintTypicalCost => 'प्रति सर्भिस सामान्य खर्च';

  @override
  String get maintTypicalCostHelper =>
      'असली खर्च नलेखुन्जेल राइडको खर्च अनुमान गर्न प्रयोग हुन्छ।';

  @override
  String maintCostFromHistory(String cost) {
    return 'लेखिएको औसत $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'सामान्य $cost';
  }

  @override
  String get maintCostNotSet => 'खर्च राखिएको छैन';

  @override
  String get rideCostTitle => 'राइडको खर्च';

  @override
  String get rideCostHint =>
      'यो राइडमा कति खर्च भयो हेर्न पेट्रोलको भाउ, माइलेज र सर्भिस खर्च हाल्नुहोस्।';

  @override
  String get rideCostSetUp => 'सेटअप';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'अनुमान · $distance km, $perKm/km का दरले';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'अनुमान · $distance माइल, $rate का दरले';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'सधैँको राइडको तुलनामा पेट्रोल $change (यो राइडको ट्राफिक र स्पिडअनुसार)';
  }

  @override
  String get partOrderButton => 'अर्डर';

  @override
  String partOrderTitle(String part) {
    return '$part अर्डर';
  }

  @override
  String get partOrderTestingNotice =>
      'यो फिचर परीक्षणमा छ। असली अर्डर जाँदैन र पैसा काटिँदैन।';

  @override
  String get partOrderCod => 'क्यास अन डेलिभरी';

  @override
  String get partOrderName => 'तपाईंको नाम';

  @override
  String get partOrderPhone => 'फोन नम्बर';

  @override
  String get partOrderAddress => 'डेलिभरी ठेगाना';

  @override
  String get partOrderQuantity => 'कति वटा';

  @override
  String get partOrderRequired => 'भर्नुपर्छ';

  @override
  String get partOrderPlace => 'डेमो अर्डर गर्नुहोस्';

  @override
  String get partOrderPlacedTitle => 'डेमो अर्डर रेकर्ड भयो';

  @override
  String get partOrderPlacedBody =>
      'यो फिचर परीक्षणमा छ। कुनै अर्डर गएन र पैसा काटिएन।';

  @override
  String get noOtherRidersYet => 'देखाउने अरू राइडर अहिले छैन।';

  @override
  String get loadMore => 'थप लोड';

  @override
  String get loadOlderMessages => 'पुराना म्यासेज लोड गर्नुहोस्';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes मिनेट राइड';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तपाईंले रेकर्ड नगरेका $count',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'आज';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइड',
      zero: 'अहिले राइड छैन',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes मिनेट राइड · $jamMinutes मिनेट जाममा रोकिएको';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'तपाईंले रेकर्ड नगरेका $count राइडसमेत',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'पत्ता लागेका राइड तपाईंको राइड सूचीमा छन्';

  @override
  String get autoDetectedBadge => 'आफैँ पत्ता लागेको';

  @override
  String get autoDetectedReportHint =>
      'आफैँ पत्ता लागेको राइड। समस्या रिपोर्ट गर्न थिच्नुहोस्।';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'हार्ड ब्रेक $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'धुलो वा पानी भएको बाटो · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'रोकिँदै-चल्दै $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'तपाईंको राइडिङअनुसार: हरेक $km';
  }

  @override
  String get addCustomCheck => 'आफ्नै चेक थप्नुहोस्';

  @override
  String get advanceWarning => 'अग्रिम सूचना';

  @override
  String get advanceWarningHelper =>
      '\"चाँडै गर्ने\" कहिलेदेखि देखाउने। डिफल्ट राख्न खाली छोड्नुहोस्।';

  @override
  String get allGoodNothingDue => 'सबै ठिक, केही गर्नु छैन';

  @override
  String allGoodUntil(String date) {
    return '~$date सम्म सबै ठिक';
  }

  @override
  String atOdometer(String km) {
    return '$km मा';
  }

  @override
  String get bundleBrakeService => 'ब्रेक सर्भिस';

  @override
  String get bundleChainCare => 'चेनको हेरचाह';

  @override
  String get bundleGeneralService => 'जनरल सर्भिसिङ';

  @override
  String get bundleOilChange => 'आयल चेन्ज';

  @override
  String get checkNotTracked =>
      'ट्र्याक भएको छैन। रिमाइन्डर पाउन \"चेक मिलाउनुहोस्\" मा अन गर्नुहोस्।';

  @override
  String comingUpNextDays(int days) {
    return 'अब आउने · अर्को $days दिन';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'प्रति $unit, सबै जोडेर';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'पहिलो $first → पछिल्लो $latest · औसत $avg';
  }

  @override
  String get countingFromBaseline => 'यहाँदेखि गनिँदै: ';

  @override
  String get customCheckName => 'चेकको नाम';

  @override
  String get customChecksSection => 'तपाईंका आफ्नै चेक';

  @override
  String daysShort(int days) {
    return '$days दिन';
  }

  @override
  String get daysUnit => 'दिन';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'यसले यो सर्भिसमा लेखिएका $count वटै कुरा यहाँ र क्लाउडबाट मेटाउँछ।',
      one: 'यसले लेखिएको कुरा यहाँ र क्लाउडबाट मेटाउँछ।',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'सर्भिस मेटाउने?';

  @override
  String get doneIt => 'गरिसकेँ';

  @override
  String dueInDays(int days) {
    return '~$days दिनमा';
  }

  @override
  String get dueOverdue => 'ढिलो भयो';

  @override
  String get dueToday => 'आज गर्नुपर्ने';

  @override
  String get dueTomorrow => 'भोलि';

  @override
  String get editInterval => 'अन्तराल सम्पादन';

  @override
  String get editVisitTitle => 'सर्भिस सम्पादन';

  @override
  String everyNDays(int days) {
    return 'हरेक $days दिनमा';
  }

  @override
  String get exportFailed =>
      'सर्भिस रेकर्ड बनाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get exportNothingYet =>
      'पहिले एउटा सर्भिस लेख्नुहोस्। अहिले एक्सपोर्ट गर्ने केही छैन।';

  @override
  String get exportServiceRecord => 'सर्भिस रेकर्ड एक्सपोर्ट';

  @override
  String get exportServiceRecordSubtitle =>
      'हरेक सर्भिस र रसिदको PDF, किन्ने मान्छे वा मेकानिकका लागि';

  @override
  String freeServiceN(int n) {
    return 'फ्री सर्भिस #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'वारेन्टीमा $count फ्री सर्भिस:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'ग्यालरी';

  @override
  String groupAllGood(int count) {
    return 'सबै ठिक · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'अब आउने · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'ध्यान दिनुपर्ने · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'यी जाँच्नुहोस् · $count';
  }

  @override
  String get intervalDaysLabel => 'वा हरेक (दिन)';

  @override
  String get intervalNeedKmOrDays => 'दूरी, दिन वा दुवै हाल्नुहोस्';

  @override
  String get intervalSection => 'अन्तराल';

  @override
  String get intervalSourceTemplate => 'तपाईंको बाइकको तालिकाबाट';

  @override
  String get intervalSourceUser => 'तपाईंले राखेको';

  @override
  String get intervalWhicheverFirst => 'जुन पहिले आउँछ त्यही बेला गर्नुपर्छ।';

  @override
  String get itemHistory => 'हिस्ट्री';

  @override
  String lastServiceLine(String details) {
    return 'अघिल्लो: $details';
  }

  @override
  String get lastServicedLabel => 'अघिल्लो पटक: ';

  @override
  String limitsByDate(String date) {
    return '$date सम्म';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km वा $date, जुन पहिले आउँछ';
  }

  @override
  String get logItNow => 'अहिले लेख्नुहोस्';

  @override
  String get logVisitTitle => 'सर्भिस लेख्नुहोस्';

  @override
  String get maintAdaptSubtitle =>
      'जाम, हार्ड ब्रेक र खराब बाटोअनुसार अन्तराल छोट्याउने';

  @override
  String get maintAdaptTitle => 'मेरो राइडिङअनुसार मिलाउने';

  @override
  String maintAlertDueSoon(String item) {
    return '$item चाँडै गर्नुपर्ने';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item ढिलो भयो';
  }

  @override
  String get maintDueToday => 'आज गर्नुपर्ने';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाँकी',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km बाँकी';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km वा $days दिन बाँकी, जुन पहिले आउँछ';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन अघि गर्नुपर्ने थियो',
      one: 'हिजो गर्नुपर्ने थियो',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km बढी भयो';
  }

  @override
  String get maintRemindersSubtitle =>
      'केही गर्ने बेला हुँदा र कागजपत्रको म्याद सकिनुअघि खबर गर्ने';

  @override
  String get maintRemindersTitle => 'मेन्टेनेन्स रिमाइन्डर';

  @override
  String get maintScheduleNotSet =>
      'सेटअप भएको छैन। बाइकको तालिका छान्न थिच्नुहोस्';

  @override
  String get maintScheduleTitle => 'तालिका र बाटोको अवस्था';

  @override
  String get maintUnknownStatus =>
      'अहिले थाहा छैन। अघिल्लो पटक कहिले गरेको, राख्नुहोस्';

  @override
  String get markFixed => 'बन्यो';

  @override
  String get moneyTitle => 'चलाउने खर्च';

  @override
  String nextDueLine(String item, String when) {
    return 'अर्को: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'अब आउने: $item';
  }

  @override
  String get notSure => 'थाहा छैन';

  @override
  String get notifChannelMaintenance => 'मेन्टेनेन्स';

  @override
  String get notifChannelMaintenanceDesc =>
      'सर्भिस रिमाइन्डर र कागजपत्रको म्याद';

  @override
  String get odometerAtThatTime => 'त्यति बेलाको ओडोमिटर';

  @override
  String get oilBrandLabel => 'हालेको आयल';

  @override
  String get oilDetails => 'इन्जिन आयल';

  @override
  String get oilGradeFull => 'फुल सिन्थेटिक';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'करिब हरेक $km $unit वा $days दिनमा फेर्नुहोस्';
  }

  @override
  String get oilGradeMineral => 'मिनरल';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'अर्को आयल चेन्ज $km $unit वा $days दिनमा राखियो';
  }

  @override
  String get oilGradeSemi => 'सेमी-सिन्थेटिक';

  @override
  String get oneOffJob => 'अरू केही (एक पटकको)';

  @override
  String get orJoiner => ' वा ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc को म्याद सकियो';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc को म्याद $days दिनमा सकिन्छ';
  }

  @override
  String get paperworkDrivingLicence => 'लाइसेन्स';

  @override
  String get paperworkEmpty =>
      'म्याद सकिनुअघि रिमाइन्डर पाउन सवारी कर, बीमा र अरू कागजपत्र थप्नुहोस्।';

  @override
  String get paperworkEmptyAbroad =>
      'म्याद सकिनुअघि रिमाइन्डर पाउन सवारी कर, बीमा र अरू कागजपत्र थप्नुहोस्।';

  @override
  String paperworkExpiredOn(String date) {
    return '$date मा म्याद सकियो';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return '$date मा म्याद सकिन्छ · $days दिन बाँकी';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'म्याद $date सम्म';
  }

  @override
  String get paperworkFitness => 'जाँचपास';

  @override
  String get paperworkInspection => 'जाँचपास';

  @override
  String get paperworkInsurance => 'बीमा';

  @override
  String get paperworkPickExpiry => 'म्याद सकिने मिति छान्नुहोस्';

  @override
  String get paperworkRegistration => 'ब्लुबुक (दर्ता)';

  @override
  String get paperworkRoadTax => 'सवारी कर';

  @override
  String get paperworkTaxToken => 'सवारी कर';

  @override
  String get paperworkTitle => 'कागजपत्र';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'सर्भिस $maint + पेट्रोल $fuel';
  }

  @override
  String get pickDateOptional => 'मिति (ऐच्छिक)';

  @override
  String get precheckAllGood => 'सबै ठिक';

  @override
  String get precheckChain => 'चेन';

  @override
  String get precheckChainHint =>
      'करिब 2–3 cm ढिलो, लुब लागेको, कतै टाइट नभएको';

  @override
  String get precheckControls => 'कन्ट्रोल';

  @override
  String get precheckControlsHint => 'ब्रेक, क्लच, थ्रोटल र केबल सजिलै चल्ने';

  @override
  String get precheckInstructions =>
      'बाइकको वरिपरि घुमेर हेर्नुहोस् र ठिक नभएको कुरा थिच्नुहोस्। करिब 30 सेकेन्ड लाग्छ।';

  @override
  String precheckIssueFlagged(String date) {
    return 'छिटो जाँचमा भेटिएको · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन अघि जाँचिएको',
      one: 'हिजो जाँचिएको',
      zero: 'आज जाँचियो',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'लाइट';

  @override
  String get precheckLightsHint =>
      'हेडलाइट, टेल लाइट, ब्रेक लाइट, साइड लाइट, हर्न';

  @override
  String get precheckNeedsWork => 'ध्यान दिनुपर्ने';

  @override
  String get precheckNever => 'हप्तामा एक पटक, 30 सेकेन्डको जाँच';

  @override
  String get precheckOil => 'आयल र फ्लुइड';

  @override
  String get precheckOilHint =>
      'आयल लेभल ग्लासमा देखिने, कतै नचुहिएको, ब्रेक आयल MIN भन्दा माथि';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समस्या सेभ गर्नुहोस्',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'स्ट्यान्ड';

  @override
  String get precheckStandsHint => 'साइड र डबल स्ट्यान्ड आफैँ फर्कने';

  @override
  String get precheckTires => 'टायर र पाङ्ग्रा';

  @override
  String get precheckTiresHint => 'हावा, ग्रिप, काटिएको वा फुलेको नभएको';

  @override
  String get precheckTitle => 'छिटो जाँच';

  @override
  String projectedDue(String date, String when) {
    return 'अनुमानित: $date ($when)';
  }

  @override
  String get quickPicks => 'छिटो छनोट';

  @override
  String get receiptLabel => 'रसिद';

  @override
  String get receiptPickFailed => 'त्यो फोटो थप्न सकिएन।';

  @override
  String get remindMeLater => 'पछि सम्झाउनुहोस्';

  @override
  String get removeCheck => 'चेक हटाउनुहोस्';

  @override
  String get ridingProfileNormal => 'धेरैजसो पिच बाटो';

  @override
  String get ridingProfileNormalHelper => 'सहर र राजमार्गको ठिकै बाटोमा राइड।';

  @override
  String get ridingProfileSevere => 'धुलो, पानी वा भत्किएको बाटो';

  @override
  String get ridingProfileSevereHelper =>
      'निर्माणको धुलो, पानी जमेको सडक, गाउँको कच्ची बाटो। एयर फिल्टर र चेन चाँडै गर्नुपर्छ।';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाँकी',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km बाँकी';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km वा $days दिन बाँकी';
  }

  @override
  String rowOverBy(String km) {
    return '$km बढी';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन ढिलो',
      zero: 'आज गर्नुपर्ने',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'सर्भिस सेभ गर्नुहोस् · $count वटा';
  }

  @override
  String get scheduleApproximate => 'अनुमानित';

  @override
  String get scheduleVerified => 'म्यानुअलबाट';

  @override
  String get serviceRecordColCost => 'खर्च';

  @override
  String get serviceRecordColDate => 'मिति';

  @override
  String get serviceRecordColOdometer => 'ओडोमिटर';

  @override
  String get serviceRecordColShop => 'वर्कशप';

  @override
  String get serviceRecordColWork => 'गरेको काम';

  @override
  String get serviceRecordFooter =>
      'मालिकको आफ्नै रेकर्डबाट ThrottleIQ ले बनाएको';

  @override
  String serviceRecordGenerated(String date) {
    return '$date मा बनाइएको';
  }

  @override
  String get serviceRecordTitle => 'सर्भिस रेकर्ड';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सर्भिस',
    );
    return '$_temp0 · जम्मा $total';
  }

  @override
  String get serviceVisit => 'सर्भिस';

  @override
  String get setLastDone => 'अघिल्लो पटक राख्नुहोस्';

  @override
  String get setLastDoneHelper =>
      'मोटामोटी भए पुग्छ। यो गन्ती सुरु हुने ठाउँ मात्र हो।';

  @override
  String setLastDoneTitle(String item) {
    return '$item अघिल्लो पटक कहिले गरेको?';
  }

  @override
  String get setupCardBody =>
      'बाइकको तालिका छान्नुहोस् र आयल अघिल्लो पटक कहिले फेरेको भन्नुहोस्, अनि सबै मिति तपाईंकै बाइकअनुसार हुन्छन्।';

  @override
  String get setupCardTitle => 'मेन्टेनेन्स सेटअप गर्नुहोस्';

  @override
  String get setupLastOilQuestion => 'आयल अघिल्लो पटक कहिले फेर्नुभयो?';

  @override
  String get setupOilLabel => 'इन्जिन आयल';

  @override
  String get setupOilUnknown => 'थाहा छैन';

  @override
  String get setupOthersSame => 'अरू सबै पनि त्यही सर्भिसमा गरेको';

  @override
  String get setupResetIntervals => 'हरेक चेकमा यही तालिकाको अन्तराल राख्ने';

  @override
  String get setupResetIntervalsHelper =>
      'तपाईंले फेरेका अन्तरालको ठाउँमा यही बस्छ। बन्द गरे तपाईंकै रहन्छ।';

  @override
  String get setupRoadsLabel => 'तपाईंको बाटो';

  @override
  String get setupSave => 'सेभ गरेर मेरो मेन्टेनेन्स देखाउनुहोस्';

  @override
  String get setupScheduleLabel => 'सर्भिस तालिका';

  @override
  String get setupTelemetryNote =>
      'जाम र ब्रेक तपाईंका राइडबाट नापिन्छ। यो सेटिङमा बन्द गर्न सक्नुहुन्छ।';

  @override
  String get setupTitle => 'मेन्टेनेन्स सेटअप';

  @override
  String get shopKindAuthorized => 'सर्भिस सेन्टर';

  @override
  String get shopKindLocal => 'लोकल मेकानिक';

  @override
  String get shopKindSelf => 'आफैँ गरेको';

  @override
  String get shopNameHint =>
      'जस्तै श्रेष्ठ मोटर्स, Yamaha सर्भिस सेन्टर बालाजु';

  @override
  String get shopNameLabel => 'कहाँ';

  @override
  String get showAllItems => 'सबै देखाउनुहोस्';

  @override
  String showMoreVisits(int count) {
    return 'थप $count देखाउनुहोस्';
  }

  @override
  String get showTrackedOnly => 'ट्र्याक गरिएका मात्र';

  @override
  String snoozedFor(int days) {
    return 'ठिक छ, $days दिनपछि फेरि देखिन्छ।';
  }

  @override
  String get spendOil => 'इन्जिन आयल र फिल्टर';

  @override
  String get spendParts => 'अरू पार्ट र काम';

  @override
  String get spendVisits => 'सर्भिसिङ (छुट्टै नलेखिएको)';

  @override
  String get spentLast12Months => 'पछिल्लो 12 महिनाको खर्च';

  @override
  String get statusUnknown => 'थाहा छैन';

  @override
  String get today => 'आज';

  @override
  String get undo => 'अनडु';

  @override
  String get upNext => 'अब आउने';

  @override
  String get visitDetails => 'सर्भिस विवरण';

  @override
  String get visitPickSomething => 'गरिएको कम्तीमा एउटा कुरामा टिक लगाउनुहोस्।';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वटा लेखियो',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'जम्मा बिल (ऐच्छिक)';

  @override
  String get visitUpdated => 'सर्भिस अपडेट भयो';

  @override
  String get warnDaysBefore => 'कति दिन अघि';

  @override
  String warnKmBefore(String unit) {
    return 'कति $unit अघि';
  }

  @override
  String get whatWasDone => 'के-के गरियो';

  @override
  String get odometerPhotoHelper => 'फोटोमा देखिएको रिडिङ टाइप गर्नुहोस्।';

  @override
  String get forumPulse => 'पल्स';

  @override
  String get forumHubs => 'हब';

  @override
  String get pulseFilterAll => 'सबै';

  @override
  String get pulseFilterMyBikes => 'मेरा बाइक';

  @override
  String get pulseFilterHelp => 'मद्दत र समाधान';

  @override
  String get pulseFilterDiy => 'DIY गाइड';

  @override
  String get pulseFilterMostVoted => 'धेरै भोट';

  @override
  String get pulseFilterSaved => 'सेभ गरेका';

  @override
  String get pulseEmptyTitle => 'तपाईंको पिट वाल सुनसान छ';

  @override
  String get pulseEmptyBody =>
      'केही हब फलो गर्नुहोस् वा ग्यारेजमा बाइक थप्नुहोस्, अनि तिनका नयाँ छलफल यहाँ आउँछन्।';

  @override
  String get pulseExploreHubs => 'हब हेर्नुहोस्';

  @override
  String get pulseNoPostsYet =>
      'तपाईंका हबमा अहिले छलफल छैन। तपाईं नै सुरु गर्नुहोस्!';

  @override
  String get pulseNoMatches => 'यो फिल्टरमा मिल्ने पोस्ट अहिले छैन।';

  @override
  String get pulseNoSaved =>
      'यहाँ सेभ गर्न कुनै पनि पोस्टको बुकमार्क थिच्नुहोस्।';

  @override
  String get savePost => 'पोस्ट सेभ';

  @override
  String get unsavePost => 'सेभबाट हटाउनुहोस्';

  @override
  String get searchForumsHint => 'फोरम, ब्रान्ड, राइडर खोज्नुहोस्';

  @override
  String get startDiscussion => 'छलफल सुरु गर्नुहोस्';

  @override
  String get createRiderClub => 'क्लब बनाउनुहोस्';

  @override
  String get yourGarageHubs => 'तपाईंको ग्यारेज';

  @override
  String get garageHubEmpty =>
      'त्यही बाइक हुनेका लागि मात्र भएका समस्या र ट्युनिङका छलफल खोल्न ग्यारेजमा आफ्नो बाइक थप्नुहोस्।';

  @override
  String get openGarage => 'ग्यारेज खोल्नुहोस्';

  @override
  String get askOwners => 'चलाउनेलाई सोध्ने';

  @override
  String get browseModelBoard => 'बोर्ड हेर्नुहोस्';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count थ्रेड',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'ब्रान्ड प्याडक';

  @override
  String get openPaddock => 'प्याडक खोल्नुहोस्';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइडर',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'विषय बोर्ड';

  @override
  String get communityClubs => 'राइडर क्लब';

  @override
  String get clubMaintainerBadge => 'मेन्टेनर';

  @override
  String get boardWrenchBench => 'रेन्च बेन्च';

  @override
  String get boardWrenchBenchBlurb => 'मेन्टेनेन्स, सर्भिसिङ, आफैँ बनाउने';

  @override
  String get boardSparkPlug => 'स्पार्क प्लग कर्नर';

  @override
  String get boardSparkPlugBlurb => 'इलेक्ट्रिकल, ब्याट्री, ECU ट्युनिङ';

  @override
  String get boardApexLab => 'एपेक्स ल्याब';

  @override
  String get boardApexLabBlurb => 'राइडिङ सीप, ट्र्याक डे, घुम्ती';

  @override
  String get boardTwoStroke => 'टु-स्ट्रोकको धुवाँ';

  @override
  String get boardTwoStrokeBlurb => 'क्लासिक 2T, कार्ब, प्रिमिक्स';

  @override
  String get boardEngineRebuild => 'इन्जिन रिबिल्ड';

  @override
  String get boardEngineRebuildBlurb => 'टप एन्ड, बटम एन्ड, मेसिनिङ';

  @override
  String get boardOilReviews => 'आयल रिभ्यु';

  @override
  String get boardOilReviewsBlurb => 'इन्जिन आयल, ग्रेड, फेर्ने अन्तराल';

  @override
  String get boardDirtTrails => 'डर्ट र ट्रेल';

  @override
  String get boardDirtTrailsBlurb => 'अफ-रोड बाइक र ट्रेल राइडिङ';

  @override
  String get boardMileageLab => 'माइलेज ल्याब';

  @override
  String get boardMileageLabBlurb => 'माइलेजका टिप्स र असली आँकडा';

  @override
  String openBrandForumNamed(String brand) {
    return '\"$brand\" को ब्रान्ड फोरम खोल्नुहोस्';
  }

  @override
  String get forumPostTypeLabel => 'पोस्टको प्रकार';

  @override
  String get forumPostTypeTroubleshoot => 'समस्या';

  @override
  String get forumPostTypeDiyGuide => 'DIY गाइड';

  @override
  String get forumPostTypeGearReview => 'गियर रिभ्यु';

  @override
  String get forumPostTypeGeneral => 'सामान्य';

  @override
  String get forumTagSolved => 'समाधान भयो';

  @override
  String get forumTagHelpNeeded => 'मद्दत चाहियो';

  @override
  String get forumTagGuide => 'गाइड';

  @override
  String get forumTagGear => 'गियर';

  @override
  String get forumAttachMyBike => 'यो पोस्टमा मेरो बाइक देखाउने';

  @override
  String get forumNoBikeToAttach => 'पोस्टमा देखाउन ग्यारेजमा बाइक थप्नुहोस्।';

  @override
  String get forumAttachmentRide => 'राइड समरी';

  @override
  String get forumAttachmentMaintenance => 'मेन्टेनेन्स लग';

  @override
  String get forumRemoveAttachment => 'एट्याचमेन्ट हटाउनुहोस्';

  @override
  String attachmentSharedFrom(String name) {
    return '$name को आफ्नै लगबाट सेयर गरिएको।';
  }

  @override
  String get forumAcceptedSolution => 'स्वीकृत समाधान';

  @override
  String get forumAcceptSolution => 'समाधान मान्नुहोस्';

  @override
  String get forumUnacceptSolution => 'समाधानबाट हटाउनुहोस्';

  @override
  String get forumMarkSolved => 'समाधान भयो';

  @override
  String get forumReopen => 'फेरि खोल्ने';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'समाधान अपडेट गर्न सकिएन: $e';
  }

  @override
  String get shareToForum => 'फोरममा सेयर गर्नुहोस्';

  @override
  String rideAttachmentTitle(String date) {
    return '$date को राइड';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'फोटो थप्नुहोस् ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोस्ट',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'फोटो अपलोड गर्न सकिएन: $e';
  }

  @override
  String get chatTyping => 'टाइप गर्दै…';

  @override
  String get signOutFailed => 'साइन आउट गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get deleteAccountFailed =>
      'अकाउन्ट मेटाउन सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get deleteAccountOffline =>
      'इन्टरनेट छैन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get updateRequiredTitle => 'अपडेट गर्नुपर्छ';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ को यो भर्सन अब सर्भरसँग चल्दैन। एप चलाइरहन नयाँ भर्सन हाल्नुहोस्।';

  @override
  String get updateRequiredAction => 'नयाँ भर्सन लिनुहोस्';

  @override
  String get updateRequiredPlayAction => 'Google Play मा अपडेट गर्नुहोस्';

  @override
  String get updateRequiredExportRides => 'मेरा राइड एक्सपोर्ट';

  @override
  String get updateRequiredNoRidesToExport =>
      'यो फोनमा एक्सपोर्ट गर्ने राइड छैन।';

  @override
  String get sideloadBlockedTitle =>
      'ThrottleIQ लाई Google Play बाट हाल्नुहोस्';

  @override
  String get sideloadBlockedBody =>
      'यो ThrottleIQ Google Play बाट हालिएको होइन (जस्तै आफैँले डाउनलोड गरेको वा बनाएको APK), त्यसैले सर्भरसँग जोडिन सक्दैन। Google Play बाट हाल्नुहोस्, वा डेमो मोडमा हेर्नुहोस्।';

  @override
  String get sideloadBlockedPlayAction => 'Play Store खोल्नुहोस्';

  @override
  String get sideloadBlockedTesting =>
      'फोनमा Google Play छैन? मद्दतका लागि WhatsApp मा म्यासेज गर्नुहोस् (01327045005)।';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsApp मा म्यासेज गर्नुहोस्';

  @override
  String get sideloadBlockedDemoAction => 'डेमो मोड हेर्नुहोस्';

  @override
  String get reauthRequiredTitle => 'तपाईं नै हो भनेर पक्का गर्नुहोस्';

  @override
  String get reauthRequiredBody =>
      'सुरक्षाका लागि, अकाउन्ट मेटाउन आफ्नो पासवर्ड हाल्नुहोस्।';

  @override
  String get reauthWrongPassword => 'त्यो पासवर्ड मिलेन।';

  @override
  String get reauthFailed =>
      'तपाईं नै हो भनेर पक्का गर्न सकिएन। अकाउन्ट मेटिएको छैन।';

  @override
  String get navGarageLabel => 'ग्यारेज';

  @override
  String get archiveAlsoDelete => 'यी पनि मेटाउने (ऐच्छिक):';

  @override
  String get archiveOptSharedRides => 'सेयर गरेका राइड';

  @override
  String get archiveOptSharedRidesHint =>
      'यो बाइकका राइड कम्युनिटी फिडबाट हटाउँछ।';

  @override
  String get archiveOptMiles => 'हिसाब गरिएको दूरी';

  @override
  String get archiveOptMilesHint =>
      'यो बाइकको दूरी र राइडको गन्ती रिसेट गर्छ। राइड हिस्ट्रीमा रहन्छन्।';

  @override
  String get archiveOptServiceLogs => 'सर्भिस लग';

  @override
  String get archiveOptServiceLogsHint =>
      'यो बाइकको मेन्टेनेन्स हिस्ट्री मेटाउँछ।';

  @override
  String get archiveOptPhotos => 'फोटो';

  @override
  String get archiveOptPhotosHint => 'बाइकको फोटो र सर्भिसका रसिद हटाउँछ।';

  @override
  String get archiveBikeConfirm => 'बाइक आर्काइभ';

  @override
  String get bikeArchivedTitle => 'बाइक आर्काइभ भयो';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike आर्काइभ भयो। आजबाट तीन महिनापछि, $date मा बाइक, यसका सबै राइड र लग सधैँका लागि मेटिनेछन्। त्यतिन्जेल आर्काइभबाट फर्काउन, डाटाको कपी डाउनलोड गर्न वा अहिले नै मेटाउन सक्नुहुन्छ।';
  }

  @override
  String get downloadLocalCopy => 'फोनमा कपी डाउनलोड';

  @override
  String get deleteNowAction => 'अहिले मेटाउनुहोस्';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिनमा',
      zero: 'एक दिनभन्दा कममा',
    );
    return '$_temp0 मेटिन्छ';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'एक्सपोर्ट गर्न सकिएन: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'सेयर गरेका राइड हटाउन सकिएन, त्यसैले बाइक आर्काइभ गरिएन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get badgeHowToEarn => 'कसरी पाउने';

  @override
  String badgeEarnedOn(String date) {
    return '$date मा पाइयो';
  }

  @override
  String get badgeEarnedStatus => 'पाइयो';

  @override
  String get badgeLockedStatus => 'लक छ';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit बाँकी';
  }

  @override
  String get badgeShareAction => 'सेयर';

  @override
  String badgeShareText(String badge) {
    return 'मैले ThrottleIQ मा $badge पदक पाएँ।';
  }

  @override
  String get badgeViewDetails => 'विवरण हेर्न थिच्नुहोस्';

  @override
  String tourStepCounter(int current, int total) {
    return '$total मध्ये स्टेप $current';
  }

  @override
  String get tourBack => 'पछाडि';

  @override
  String get tourNext => 'अर्को';

  @override
  String get tourFinish => 'राइड सुरु गरौँ';

  @override
  String get tourShowMeLive => 'स्क्रिन देखाउनुहोस्';

  @override
  String get tourRecordTitle => 'तयार, अनि राइड';

  @override
  String get tourRecordSubtitle =>
      '\"रेकर्ड\" ट्याब नै मुख्य ठाउँ हो: बाइक छान्नुहोस्, कसरी चलाउने रोज्नुहोस्, अनि जानुहोस्।';

  @override
  String get tourRecordBikeTitle => 'तपाईंको एक्टिभ बाइक';

  @override
  String get tourRecordBikeBody =>
      'माथिको कार्डमा भएको बाइकमै यो राइड गनिन्छ। बाइक फेर्न त्यही थिच्नुहोस्।';

  @override
  String get tourRecordModeTitle => 'एक्लै वा ग्रुपमा';

  @override
  String get tourRecordModeBody =>
      'एक्लै चलाउनुहोस्, वा ग्रुप राइड सुरु गरेर साथी बोलाउनुहोस् वा कोड सेयर गर्नुहोस्।';

  @override
  String get tourRecordStartTitle => 'सुरु गर्न थिचिराख्नुहोस्';

  @override
  String get tourRecordStartBody =>
      'स्टार्ट रिङ थिचिराख्नुहोस्। झुक्किएर छोइँदा राइड सुरु हुँदैन।';

  @override
  String get tourCockpitTitle => 'तपाईंको लाइभ ककपिट';

  @override
  String get tourCockpitSubtitle =>
      'राइड सुरु भएपछि एकै नजरमा पढ्न मिल्ने ककपिट स्क्रिनमा आउँछ।';

  @override
  String get tourCockpitLocation => 'रेकर्ड › राइड सुरु';

  @override
  String get tourCockpitGaugesTitle => 'एकै नजरमा स्पिड';

  @override
  String get tourCockpitGaugesBody =>
      'ठूला अक्षरमा लाइभ स्पिड, दूरी र औसत स्पिड, ह्यान्डलको माउन्टबाटै पढ्न मिल्ने। जुनसुकै बेला रोक्नुहोस्, फेरि सुरु गर्नुहोस् वा सक्नुहोस्।';

  @override
  String get tourCockpitShareTitle => 'लाइभ लोकेसन सेयर गर्नुहोस्';

  @override
  String get tourCockpitShareBody =>
      'परिवारलाई लाइभ लिंक पठाउनुहोस्, उहाँहरूले तपाईंको राइड हेर्न सक्नुहुन्छ। राइड सकिएपछि यो रोकिन्छ।';

  @override
  String get tourCockpitSafetyTitle => 'राइड अलर्ट';

  @override
  String get tourCockpitSafetyBody =>
      'ओभरस्पिड, हार्ड ब्रेक र थकानमा चेतावनी पाउनुहोस्। ThrottleIQ ले अहिले दुर्घटना पत्ता लगाउँदैन र तपाईंका लागि कसैलाई सम्पर्क पनि गर्दैन।';

  @override
  String get tourAutoTitle => 'अटो ट्र्याकिङ';

  @override
  String get tourAutoSubtitle =>
      'सुरु थिच्न बिर्सनुभयो? ThrottleIQ ले राइड आफैँ चिनेर रेकर्ड गर्न सक्छ।';

  @override
  String get tourAutoLocation => 'ग्यारेज › सेटिङ';

  @override
  String get tourAutoDetectTitle => 'एक पटक अन गरे पुग्छ';

  @override
  String get tourAutoDetectBody =>
      'सेटिङमा \"राइड आफैँ पत्ता लगाउने\" अन गर्नुहोस्, अनि तपाईं हिँड्नेबित्तिकै रेकर्डिङ आफैँ सुरु हुन्छ।';

  @override
  String get tourAutoFilterTitle => 'छोटा यात्रा छोड्छ';

  @override
  String get tourAutoFilterBody =>
      'पैदल र धेरै छोटा यात्रा छोडिन्छन्। बस वा कारको यात्रा भने रेकर्ड हुन सक्छ: त्यो मेटाउनुहोस्, दूरी बाइकबाट घट्छ।';

  @override
  String get tourAutoHistoryTitle => 'पत्ता लागेका राइड हेर्नुहोस्';

  @override
  String get tourAutoHistoryBody =>
      'पत्ता लागेका राइड तपाईंको राइड सूचीमा आउँछन्। जाँच्न वा मेटाउन खोल्नुहोस्।';

  @override
  String get tourRidesTitle => 'तपाईंको राइडिङ, अंकमा';

  @override
  String get tourRidesSubtitle =>
      '\"राइडहरू\" ट्याबले हरेक यात्रालाई ट्रेन्ड, स्कोर र पदकमा बदल्छ।';

  @override
  String get tourRidesScoreTitle => 'स्कोर र राइडर र्‍याङ्क';

  @override
  String get tourRidesScoreBody =>
      'तपाईं कति स्मुथ चलाउनुहुन्छ भन्ने स्कोरले देखाउँछ। र्‍याङ्क भने चलाएको दूरीसँगै बढ्छ।';

  @override
  String get tourRidesChartsTitle => 'ट्रेन्ड चार्ट';

  @override
  String get tourRidesChartsBody =>
      'समयअनुसार दूरी र स्पिड हेर्न एनालिटिक्स ट्याब खोल्नुहोस्। हिस्ट्रीमा \"सबै राइड\" खोलेर क्रम मिलाउनुहोस् र जुनसुकै राइडको समरी हेर्नुहोस्।';

  @override
  String get tourRidesBadgesTitle => 'पदक';

  @override
  String get tourRidesBadgesBody =>
      'प्रोफाइल खोल्न \"तपाईंको यात्रा\" छेउको आफ्नो फोटो थिच्नुहोस्। पदक त्यहीँ छन्; कसरी खुल्छ हेर्न कुनै पदक थिच्नुहोस्।';

  @override
  String get tourGarageTitle => 'तपाईंको ग्यारेज';

  @override
  String get tourGarageSubtitle =>
      'तपाईंका सबै बाइक, हरेकको आफ्नै राइड, दूरी र सर्भिस हिस्ट्रीसहित।';

  @override
  String get tourGarageActiveTitle => 'एक्टिभ बाइक राख्नुहोस्';

  @override
  String get tourGarageActiveBody =>
      'नयाँ राइड र किलोमिटर एक्टिभ बाइकमा जान्छन्। जुनसुकै बेला फेर्नुहोस्।';

  @override
  String get tourGarageDetailTitle => 'तपाईंको बाइकको पेज';

  @override
  String get tourGarageDetailBody =>
      'मेन्टेनेन्स पेज खोल्न बाइक थिच्नुहोस्: चेक, पेट्रोल र राइड। फोटो र स्पेक ⋮ मेनुबाट फेर्नुहोस्।';

  @override
  String get tourGarageArchiveTitle => 'पुराना बाइक आर्काइभ गर्नुहोस्';

  @override
  String get tourGarageArchiveBody =>
      'बाइक बेच्नुभयो? आर्काइभ गर्नुहोस्। यो \"आर्काइभ गरेका बाइक\" मा 90 दिन रहन्छ, त्यतिन्जेल फर्काउन सक्नुहुन्छ।';

  @override
  String get tourMaintenanceTitle => 'समयमै मेन्टेनेन्स';

  @override
  String get tourMaintenanceSubtitle =>
      'तपाईंले साँच्चै चलाएको किलोमिटरमा आधारित सर्भिस रिमाइन्डर।';

  @override
  String get tourMaintenanceLocation => 'ग्यारेज › मेन्टेनेन्स';

  @override
  String get tourMaintenanceDueTitle => 'के गर्न बाँकी, एकै नजरमा';

  @override
  String get tourMaintenanceDueBody =>
      'आयल, चेन, ब्रेक र अरू, हरेकको अर्को सर्भिससम्मको काउन्टडाउन, रङले छुट्याइएको।';

  @override
  String get tourMaintenanceOdoTitle => 'ओडोमिटर मिलाउनुहोस्';

  @override
  String get tourMaintenanceOdoBody =>
      'काउन्टडाउन सही राख्न बेला-बेला बाइकको असली ओडोमिटर रिडिङ हाल्नुहोस्।';

  @override
  String get tourMaintenanceLogTitle => 'सर्भिस लेख्नुहोस्';

  @override
  String get tourMaintenanceLogBody =>
      'के गरियो लेख्नुहोस्, अनि काउन्टडाउन फेरि सुरुदेखि चल्छ।';

  @override
  String get tourPlacesTitle => 'राइडरका ठाउँ';

  @override
  String get tourPlacesSubtitle =>
      'वरपरका पेट्रोल पम्प, वर्कशप, पार्ट्स पसल र भेटघाटका ठाउँ, म्याप वा सूचीमा।';

  @override
  String get tourPlacesMapTitle => 'म्याप र फिल्टर';

  @override
  String get tourPlacesMapBody =>
      'प्रकारले छान्नुहोस्, म्याप र सूची फेर्नुहोस्, र जुनसुकै ठाउँको बाटो हेर्नुहोस्।';

  @override
  String get tourPlacesSavedTitle => 'सेभ गरेका ठाउँ';

  @override
  String get tourPlacesSavedBody =>
      'बुकमार्क गरेका ठाउँ हेर्न \"सबै\" छेउको \"सेभ गरेका\" थिच्नुहोस्। अफलाइन पनि चल्छन्।';

  @override
  String get tourPlacesAddTitle => 'ठाउँ थप्नुहोस्';

  @override
  String get tourPlacesAddBody =>
      'राम्रो मेकानिक चिन्नुहुन्छ? थप्नुहोस्, र अरू राइडरलाई सघाउन ठाउँलाई रेटिङ दिनुहोस्।';

  @override
  String get tourSocialTitle => 'सँगै राइड गरौँ';

  @override
  String get tourSocialSubtitle =>
      'राइड सेयर गर्नुहोस्, राइडर भेट्नुहोस् र बाइकका कुरा गर्नुहोस्, सबै एकै ठाउँमा।';

  @override
  String get tourSocialFeedTitle => 'राइड फिड र राइडरहरू';

  @override
  String get tourSocialFeedBody =>
      'सेयर गरिएका राइड हेर्नुहोस्, फलो गर्ने राइडर खोज्नुहोस्, र सीधै म्यासेज पठाउनुहोस्।';

  @override
  String get tourSocialForumsTitle => 'फोरम';

  @override
  String get tourSocialForumsBody =>
      'मोडिफिकेसन, समस्या र भेटघाटका लागि बाइक मोडलअनुसारका फोरम।';

  @override
  String get tourSocialGroupTitle => 'ग्रुप राइड';

  @override
  String get tourSocialGroupBody =>
      'लाइभ म्यापमा सबै सँगै राइड गर्नुहोस्, पूरै ग्रुपसँग पुस-टु-टकमा बोल्नुहोस्।';

  @override
  String get tourProfileTitle => 'तपाईंको राइडर प्रोफाइल';

  @override
  String get tourProfileSubtitle =>
      'तपाईंको सार्वजनिक पेज: तथ्यांक, ग्यारेज, फलोअर र तपाईंले फलो गरेका।';

  @override
  String get tourProfileLocation => 'ग्यारेज › प्रोफाइल हेर्नुहोस्';

  @override
  String get tourProfileQrTitle => 'QR बाट फलो';

  @override
  String get tourProfileQrBody =>
      'साथीले एकै स्क्यानमा फलो गर्न सकून् भनेर आफ्नो QR कोड देखाउनुहोस्, वा उनीहरूको स्क्यान गर्नुहोस्।';

  @override
  String get tourProfilePrivacyTitle => 'कसले के देख्ने, तपाईं नै छान्नुहोस्';

  @override
  String get tourProfilePrivacyBody =>
      'तपाईंको प्रोफाइल र बाइक कसले देख्न सक्छ भन्ने \"प्रोफाइल सम्पादन\" मा गएर छान्नुहोस्।';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR मेडिकल कार्ड';

  @override
  String get tourProfileSafeQrBody =>
      'उद्धार गर्न आउनेका लागि रक्त समूह र आपतकालीन सम्पर्क भएको स्क्यान गर्न मिल्ने कार्ड सेटिङमा बनाउनुहोस्।';

  @override
  String get tourForumsFindTitle => 'आफ्नो बाइकको फोरम खोज्नुहोस्';

  @override
  String get tourForumsFindBody =>
      'सुरुमा भर्खरका पोस्ट खुल्छन्। आफ्नो बाइकको फोरम, ब्रान्ड र विषय बोर्डका लागि अलि तल सार्नुहोस्, वा बाइक वा विषयले खोज्नुहोस्।';

  @override
  String get tourForumsAskTitle => 'सोध्नुहोस् र जवाफ दिनुहोस्';

  @override
  String get tourForumsAskBody =>
      'समस्या सोध्न वा DIY गाइड वा गियर रिभ्यु सेयर गर्न \"पोस्ट\" थिच्नुहोस्। समस्या सुल्झाउने जवाफलाई समाधान भनेर चिनो लगाइन्छ।';

  @override
  String get tourForumsBikeTitle => 'आफ्नो बाइक देखाउनुहोस्';

  @override
  String get tourForumsBikeBody =>
      'पोस्टमा आफ्नो बाइक वा मेन्टेनेन्स लग जोड्नुहोस्, अनि तपाईं के चलाउनुहुन्छ अरूले ठ्याक्कै थाहा पाउँछन्।';

  @override
  String get tourGarageSubtitleNoTracking =>
      'तपाईंका सबै बाइक, हरेकको आफ्नै ओडोमिटर र सर्भिस हिस्ट्रीसहित।';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'मेन्टेनेन्स एक्टिभ बाइकमा खुल्छ। जुनसुकै बेला फेर्नुहोस्।';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'मेन्टेनेन्स पेज खोल्न बाइक थिच्नुहोस्: चेक र पेट्रोल। फोटो र स्पेक ⋮ मेनुबाट फेर्नुहोस्।';

  @override
  String get tourProfileSubtitleNoSocial =>
      'तपाईंको सार्वजनिक पेज: तथ्यांक र ग्यारेज।';

  @override
  String get fuelTitle => 'पेट्रोल';

  @override
  String get fuelLogTitle => 'पेट्रोल हिसाब';

  @override
  String get fuelAddTitle => 'पेट्रोल भराइ लेख्नुहोस्';

  @override
  String get fuelEditTitle => 'पेट्रोल भराइ सम्पादन';

  @override
  String get fuelLitersLabel => 'लिटर';

  @override
  String get fuelGallonsLabel => 'ग्यालन';

  @override
  String get fuelKmAgoLabel => 'कति km अघि भरेको? (ऐच्छिक)';

  @override
  String get fuelMilesAgoLabel => 'कति माइल अघि भरेको? (ऐच्छिक)';

  @override
  String get fuelKmAgoHint =>
      'लेख्न बिर्सनुभयो? त्यसपछि चलाएको km हाल्नुहोस्, ओडोमिटर त्यति नै पछाडि सारिन्छ।';

  @override
  String get fuelMilesAgoHint =>
      'लेख्न बिर्सनुभयो? त्यसपछि चलाएको माइल हाल्नुहोस्, ओडोमिटर त्यति नै पछाडि सारिन्छ।';

  @override
  String get unitLitre => 'L';

  @override
  String get unitGallon => 'ग्यालन';

  @override
  String get unitKmPerLitre => 'km/L';

  @override
  String get unitMpg => 'mpg';

  @override
  String get unitMi => 'माइल';

  @override
  String get unitMph => 'mph';

  @override
  String widgetServiceIn(String item, String when) {
    return '$item: $when बाँकी';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: $when ढिलो';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item: अहिले गर्नुपर्ने';
  }

  @override
  String get widgetServiceFallback => 'सर्भिस';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'अहिले डाटा छैन';

  @override
  String get widgetNoServiceData => 'अहिले सर्भिस डाटा छैन';

  @override
  String get widgetNoBike => 'अहिले बाइक छैन';

  @override
  String get widgetNoFuelData => 'पेट्रोल हिसाब छैन';

  @override
  String widgetStreakDays(int count) {
    return 'लगातार $count दिन';
  }

  @override
  String get fuelTotalCostLabel => 'जम्मा तिरेको';

  @override
  String get fuelPricePerLiterLabel => 'प्रति लिटर मूल्य';

  @override
  String get fuelPriceHint =>
      'लिटर, जम्मा तिरेको र प्रति लिटर मूल्यमध्ये कुनै दुई भर्नुहोस्; तेस्रो आफैँ निस्कन्छ।';

  @override
  String get fuelPriceHintGallons =>
      'ग्यालन, जम्मा तिरेको र प्रति ग्यालन मूल्यमध्ये कुनै दुई भर्नुहोस्; तेस्रो आफैँ निस्कन्छ।';

  @override
  String get fuelFullTankLabel => 'फुल ट्याङ्की भरेको';

  @override
  String fuelFullTankHint(String unit) {
    return '$unit निकाल्न चाहिन्छ। थोरै मात्र हालेको भए बन्द गर्नुहोस्।';
  }

  @override
  String get fuelStationLabel => 'पम्प (ऐच्छिक)';

  @override
  String get fuelSave => 'भराइ सेभ गर्नुहोस्';

  @override
  String get fuelSaved => 'पेट्रोल भराइ सेभ भयो';

  @override
  String get fuelUpdated => 'पेट्रोल भराइ अपडेट भयो';

  @override
  String get fuelSaveFailed =>
      'पेट्रोल भराइ सेभ गर्न सकिएन। फेरि प्रयास गर्नुहोस्।';

  @override
  String get fuelDeleteTitle => 'यो पेट्रोल भराइ मेटाउने?';

  @override
  String get fuelDeleteBody => 'यो फोन र तपाईंको ब्याकअपबाट हटाइनेछ।';

  @override
  String get fuelDeleted => 'पेट्रोल भराइ मेटियो';

  @override
  String get fuelMoneyRequired => 'जम्मा वा प्रति लिटर मूल्य हाल्नुहोस्';

  @override
  String get fuelMoneyRequiredGallons =>
      'जम्मा वा प्रति ग्यालन मूल्य हाल्नुहोस्';

  @override
  String get fuelOdometerBelowEarlier =>
      'पहिलेको पेट्रोल भराइको ओडोमिटरभन्दा कम छ';

  @override
  String get visitOdometerBelowEarlier =>
      'पहिलेको सर्भिसको रिडिङभन्दा कम छ। ओडोमिटर फेरिएको हो भने सेभ गर्न मिल्छ।';

  @override
  String get fuelOdometerAboveLater =>
      'पछिको पेट्रोल भराइको ओडोमिटरभन्दा बढी छ';

  @override
  String get fuelEmptyTitle => 'अहिले पेट्रोल भराइ लेखिएको छैन';

  @override
  String fuelEmptyBody(String unit) {
    return 'असली $unit र पेट्रोल खर्च हेर्न हरेक भराइ लेख्नुहोस्।';
  }

  @override
  String get fuelPartial => 'फुल होइन';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'औसत $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'पछिल्लो $unit';
  }

  @override
  String get fuelTotalSpent => 'पेट्रोल खर्च';

  @override
  String get fuelTotalLiters => 'लिटर';

  @override
  String fuelCostPerKm(String unit) {
    return 'प्रति $unit खर्च';
  }

  @override
  String get fuelAvgPrice => 'औसत मूल्य/L';

  @override
  String get fuelAvgPriceGallon => 'औसत मूल्य/ग्यालन';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पटक पेट्रोल भराइ',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'दुई पटक फुल ट्याङ्की भरेपछि $unit देखिन्छ।';
  }

  @override
  String fuelCardNone(String unit) {
    return 'अहिले पेट्रोल भराइ छैन। $unit ट्र्याक गर्न एउटा लेख्नुहोस्।';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'औसत $efficiency $unit · अघिल्लो भराइ $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'अघिल्लो भराइ $date';
  }

  @override
  String get archiveOptFuelLogs => 'पेट्रोल हिसाब';

  @override
  String get archiveOptFuelLogsHint =>
      'यो बाइकको पेट्रोल भराइको हिस्ट्री मेटाउँछ।';

  @override
  String get chartFuelSpend => 'प्रति महिना पेट्रोल खर्च';

  @override
  String get chartFuelEfficiency => 'माइलेज';

  @override
  String get chartFuelCostPerKm => 'प्रति km पेट्रोल खर्च';

  @override
  String get chartFuelGallons => 'प्रति महिना ग्यालन';

  @override
  String get chartFuelLiters => 'प्रति महिना लिटर';

  @override
  String get fuelChartEmptyHint => 'यो हेर्न पेट्रोल भराइ लेख्नुहोस्';

  @override
  String get analyticsColMonth => 'महिना';

  @override
  String get analyticsColFillUps => 'पेट्रोल भराइ';

  @override
  String get analyticsColDistance => 'दूरी';

  @override
  String insightPeakMonth(String value, String month) {
    return 'सबैभन्दा बढी $month मा $value थियो।';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फुल ट्याङ्की',
    );
    return '$_temp0को औसत $value।';
  }

  @override
  String get insightFuelNeedFullFills =>
      'यो नाप्न दुई पटक फुल ट्याङ्की भरेको लेख्नुहोस्।';

  @override
  String get oemGuideTitle => 'राइड रेकर्ड नरोकियोस्';

  @override
  String oemGuideIntro(String brand) {
    return '$brand का फोनले ब्याट्री जोगाउन ब्याकग्राउन्डका एप बन्द गर्छन्, जसले राइड बीचमै काटिन सक्छ। यी तीन सेटिङ एक पटक फेर्नुहोस्।';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQ का लागि Autostart (Auto-launch वा Background start पनि भनिन्छ) अन गर्नुहोस्।';

  @override
  String get oemGuideOpenAutostart => 'Autostart सेटिङ खोल्नुहोस्';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQ को एप जानकारीमा Battery लाई \"No restrictions\" वा \"Allow background activity\" मा राख्नुहोस्।';

  @override
  String get oemGuideStepLock =>
      'भर्खरका एपमा ThrottleIQ लाई लक गर्नुहोस् (कार्ड थिचिराख्नुहोस् वा तल तान्नुहोस्), अनि एप सफा गर्दा यो बन्द हुँदैन।';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brand फोनका लागि स्टेप-बाइ-स्टेप गाइड';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brand मा राइड बीचमै काटियो?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return '$brand का फोनले ब्याट्री जोगाउन राइडको बीचमै ThrottleIQ बन्द गर्न सक्छन्। तीन सेटिङले त्यो रोक्छ, एक मिनेट लाग्छ।';
  }

  @override
  String get oemGuideShowMe => 'देखाउनुहोस्';

  @override
  String get oemGuideStepSleepingApps =>
      'Battery (Device care) → Background usage limits मा गएर ThrottleIQ लाई Sleeping apps र Deep sleeping apps बाट हटाउनुहोस्।';

  @override
  String get oemGuideOpenBatterySettings => 'ब्याट्री सेटिङ खोल्नुहोस्';

  @override
  String get oemGuideSettingsTitle => 'राइड रोकिइरहन्छ?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return '$brand फोनमा रेकर्डिङ चलिरहने ब्याट्री सेटिङ';
  }

  @override
  String get oemGuideIntroGeneric =>
      'केही फोनले ब्याट्री जोगाउन ब्याकग्राउन्डका एप बन्द गर्छन्, जसले राइड बीचमै काटिन सक्छ। त्यस्तो भइरहे यी तीन सेटिङ एक पटक फेर्नुहोस्।';

  @override
  String get oemGuideMoreHelpGeneric => 'अरू फोनका लागि स्टेप-बाइ-स्टेप गाइड';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'फोनमा रेकर्डिङ चलिरहने ब्याट्री सेटिङ';

  @override
  String get yourThrottleIqSection => 'तपाईंको ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'चलाउने कुरा मात्र राख्नुहोस्। कुनै कुरा बन्द गर्दा त्यो लुक्छ र त्यसले जम्मा गर्ने डाटा पनि रोकिन्छ। केही मेटिँदैन, त्यसैले जुनसुकै बेला फेरि अन गर्न सक्नुहुन्छ।';

  @override
  String get communityFieldLabel => 'कम्युनिटी';

  @override
  String get communityFullLabel => 'सबै';

  @override
  String get communityFullDescription => 'राइड, राइडर र फोरम';

  @override
  String get communityForumsLabel => 'फोरम मात्र';

  @override
  String get communityForumsDescription => 'फिड वा राइडरहरू छैन';

  @override
  String get communityOffLabel => 'बन्द';

  @override
  String get communityOffDescription => 'कम्युनिटी छैन';

  @override
  String get placesModuleTitle => 'ठाउँ र रुट';

  @override
  String get placesModuleSubtitle =>
      'पेट्रोल पम्प, मेकानिक, चेकपोस्ट र सेभ गरेका रुट';

  @override
  String get rideTrackingModuleTitle => 'राइड ट्र्याकिङ';

  @override
  String get rideTrackingModuleSubtitle =>
      'रेकर्डिङ, राइड एनालिटिक्स र आफैँ चल्ने ओडोमिटर। तपाईंको लोकेसन प्रयोग गर्छ।';

  @override
  String get moduleKeepOnAction => 'अनै राख्नुहोस्';

  @override
  String get moduleTurnOffAction => 'बन्द गर्नुहोस्';

  @override
  String get communityForumsOnlyWarningTitle => 'राइड र राइडर लुकाउने?';

  @override
  String get communityForumsOnlyWarningBody =>
      'अरूले सेयर गरेका राइड देख्नुहुन्न, र कसैलाई फलो, म्यासेज वा ग्रुप राइड गर्न सक्नुहुन्न। बाटो बन्द भएको खबर प्रायः त्यही बाटोका राइडरले सबैभन्दा पहिले दिन्छन्।';

  @override
  String get communityOffWarningTitle => 'कम्युनिटी बन्द गर्ने?';

  @override
  String get communityOffWarningBody =>
      'फोरम पनि हट्छ, जहाँ तपाईंकै बाइक चलाउनेहरूले प्रश्नको जवाफ दिन्छन् र समाधान सेयर गर्छन्। तपाईंले पहिले पोस्ट गरेका कुरा भने रहन्छन्।';

  @override
  String get placesOffWarningTitle => '\"ठाउँहरू\" बन्द गर्ने?';

  @override
  String get placesOffWarningBody =>
      'राइडरले थपेका वा OpenStreetMap का ठाउँ (पेट्रोल पम्प, मेकानिक, प्रहरी चेकपोस्ट, स्पिड क्यामेरा) र तपाईंले सेभ गरेका रुट देख्नुहुन्न।';

  @override
  String get rideTrackingOffWarningTitle => 'राइड ट्र्याकिङ बन्द गर्ने?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ ले तपाईंको लोकेसन प्रयोग गर्न छोड्छ। राइड रेकर्डिङ, एनालिटिक्स र यात्रा पत्ता लगाउने सुविधा बन्द हुन्छ, र सर्भिस रिमाइन्डरले तपाईंले हालेको ओडोमिटर रिडिङ मात्र प्रयोग गर्न सक्छ। पुराना राइड रहन्छन्।';

  @override
  String get rideTrackingOffDuringRide =>
      'राइड ट्र्याकिङ बन्द गर्नुअघि राइड सक्नुहोस्।';

  @override
  String get modulesUpdatedSnack =>
      'भयो। अब ट्याबमा तपाईंले चलाउने कुरा मात्र देखिन्छन्।';

  @override
  String get simpleRidesWeekTitle => 'पछिल्लो 7 दिन';

  @override
  String get simpleRidesListTitle => 'तपाईंका राइड';

  @override
  String get simpleRidesFuel => 'पेट्रोल खर्च (अनुमान)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'पछिल्लो 7 दिन, हरेक दिन चलाएको किलोमिटर: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'पेट्रोल करिब $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours घण्टा $minutes मिनेट';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes मिनेट';
  }

  @override
  String get simpleRidesEmptyTitle => 'अहिले राइड छैन';

  @override
  String get simpleRidesEmptyBody =>
      'राइड सुरु गर्नुहोस्, अनि दूरी, समय र पेट्रोल खर्चसहित यहाँ देखिन्छ।';

  @override
  String get simpleRidesStartRide => 'राइड सुरु';

  @override
  String get simpleRidesNoBikeTitle => 'पहिले आफ्नो बाइक थप्नुहोस्';

  @override
  String get simpleRidesNoBikeBody =>
      'राइड बाइकमै सेभ हुन्छ, त्यसैले सुरु गर्न बाइक थप्नुहोस्।';

  @override
  String get simpleRidesAddBike => 'बाइक थप्नुहोस्';

  @override
  String get simpleRidesDistance => 'दूरी';

  @override
  String get simpleRidesTime => 'समय';

  @override
  String get simpleRidesTopSpeed => 'टप स्पिड';

  @override
  String get simpleRidesAvgSpeed => 'औसत स्पिड';

  @override
  String get simpleRidesNotFound => 'यो राइड यो फोनमा छैन।';

  @override
  String get simpleBikeChecksTitle => 'मेन्टेनेन्स';

  @override
  String get simpleBikeCheckOk => 'ठिक';

  @override
  String get simpleBikeCheckDone => 'गरेँ';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक ठिक छ',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'अहिले कुनै चेक सेटअप छैन। हरेक काम अघिल्लो पटक कहिले गरेको भन्नुहोस्, हामी सम्झाउँछौँ।';

  @override
  String get simpleBikeSetupAction => 'मेन्टेनेन्स सेटअप गर्नुहोस्';

  @override
  String get simpleBikeFuelTitle => 'पेट्रोल हिस्ट्री';

  @override
  String get simpleBikeFuelEmpty => 'अहिले पेट्रोल भराइ छैन।';

  @override
  String get simpleBikeAddFuel => 'पेट्रोल भराइ लेख्नुहोस्';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'वरपर खोज्नुहोस्';

  @override
  String get simpleBikeNearbyAction => 'नजिकको पम्प र मेकानिक खोज्नुहोस्';

  @override
  String get simpleBikeNearbyFuel => 'पेट्रोल पम्प';

  @override
  String get simpleBikeNearbyGarage => 'मेकानिक';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance भित्र भेटिएन।';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit टाढा';
  }

  @override
  String get simpleBikeNoBikeTitle => 'पहिले आफ्नो बाइक थप्नुहोस्';

  @override
  String get simpleBikeNoBikeBody =>
      'यसको सर्भिस चेक, पेट्रोल र कागजपत्र यहाँ देखिन्छ।';

  @override
  String get simpleBikeAddBike => 'बाइक थप्नुहोस्';

  @override
  String get simpleModeTitle => 'सिम्पल मोड';

  @override
  String get simpleModeSubtitle =>
      'चाहिने कुरा मात्र: ठूला बटन, सजिला अंक। सबै फर्काउन जुनसुकै बेला बन्द गर्नुहोस्।';

  @override
  String get simpleModeOnTitle => 'सिम्पल मोडमा जाने?';

  @override
  String get simpleModeOnBody =>
      'चाहिने कुरा मात्र देखिन्छ। फोरम, च्याट, राइड फिड, \"ठाउँहरू\", रुट र विस्तृत तथ्यांक लुक्छन्, मेटिँदैनन्। फर्काउन जुनसुकै बेला सेटिङबाट बन्द गर्नुहोस्।';

  @override
  String get simpleModeOnAction => 'सिम्पल मोडमा जाने';

  @override
  String get simpleModeNavHome => 'होम';

  @override
  String get simpleModeNavBike => 'बाइक';

  @override
  String get simpleModeOffSnack => 'पूरा एप फर्कियो।';

  @override
  String get simpleModeCommunityPeople =>
      'सिम्पल मोडमा \"राइडरहरू\" रहन्छ: राइडर खोज्नुहोस् र फलो गर्नुहोस्। फोरम, च्याट र राइड फिड लुक्छन्।';

  @override
  String get simpleModeCommunityHidden => 'सिम्पल मोडमा कम्युनिटी लुक्छ।';

  @override
  String get simpleHomeOpenRide => 'राइड चल्दै छ: खोल्नुहोस्';

  @override
  String get simpleHomeNoBike =>
      'राइड, पेट्रोल र सर्भिस एकै ठाउँमा हेर्न आफ्नो बाइक थप्नुहोस्।';

  @override
  String get simpleHomeNoFuel =>
      'अहिले पेट्रोल हिसाब छैन। खर्च र माइलेज हेर्न अर्को पटक पेट्रोल हालेपछि लेख्नुहोस्।';

  @override
  String get simpleHomeThisMonth => 'यो महिना';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit चलाएको';
  }

  @override
  String get simpleHomeFuelSpent => 'पेट्रोलमा खर्च';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · राम्रो';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · ठिकै';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · सधैँभन्दा कम';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'तपाईंको सधैँको: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'माइलेज: अहिले पर्याप्त डाटा छैन। हेर्न दुई पटक फुल ट्याङ्की भर्नुहोस्।';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · कस्तो छ भन्न अझै एक फुल ट्याङ्की चाहिन्छ';
  }

  @override
  String get simpleHomeHelp => 'आपतकालीन';

  @override
  String get simpleHomeHelpTitle => 'आपतकालीन';

  @override
  String get simpleHomeHelpBody =>
      'परिवारको सम्पर्कलाई फोन गर्नुहोस्, वा तपाईं कहाँ हुनुहुन्छ म्यासेज गर्नुहोस्। तपाईंले म्यासेज एपमा पठाउने बटन नथिचेसम्म केही पठाइँदैन।';

  @override
  String get simpleHomeSendLocation => 'मेरो लोकेसन पठाउनुहोस्';

  @override
  String simpleHomeLocationSms(String link) {
    return 'मलाई मद्दत चाहियो। म यहाँ छु: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'तपाईंको लोकेसन पाउन सकिएन। लोकेसन अन छ कि छैन हेर्नुहोस्, अनि फेरि प्रयास गर्नुहोस्।';

  @override
  String get simpleHomeSmsFailed => 'म्यासेज एप खोल्न सकिएन।';

  @override
  String get simpleHomeNoContacts =>
      'तपाईंले अहिलेसम्म परिवारको सम्पर्क थप्नुभएको छैन।';

  @override
  String get simpleHomeAddContact => 'परिवारको सम्पर्क थप्नुहोस्';

  @override
  String get simpleHomeContactsFailed =>
      'परिवारको सम्पर्क लोड गर्न सकिएन। इन्टरनेट जाँचेर फेरि प्रयास गर्नुहोस्।';

  @override
  String get manualOdometerHint =>
      'राइड ट्र्याक हुँदैन, त्यसैले सर्भिस रिमाइन्डर सही राख्न बेला-बेला यो अपडेट गर्नुहोस्।';

  @override
  String get phonePlacementLabel => 'फोन';

  @override
  String get phonePlacementMount => 'माउन्टमा';

  @override
  String get phonePlacementPocket => 'खल्तीमा';

  @override
  String get phonePlacementBag => 'झोलामा';

  @override
  String get phonePlacementHint =>
      'लडेको हो कि खाल्डोको झट्का हो, एपलाई छुट्याउन सघाउँछ।';

  @override
  String impactQuestionTitle(String time) {
    return '$time मा लडेको हुन सक्छ';
  }

  @override
  String get impactQuestionBody =>
      'फोनले ठूलो झट्का थाहा पायो, अनि हलचल रोकियो। तपाईं लड्नुभयो?';

  @override
  String get impactAnswerYes => 'हो, म लडेँ';

  @override
  String get impactAnswerPhoneFell => 'होइन, फोन खसेको';

  @override
  String get impactAnswerBump => 'होइन, सानो झट्का मात्र';

  @override
  String get impactAnswerJump => 'होइन, जम्प वा ल्यान्डिङ';

  @override
  String get rideTerrainOffRoad => 'अफ-रोड';

  @override
  String get rideTerrainTooltip =>
      'अफ-रोड मोड: जम्पको ल्यान्डिङलाई लडेको मानिँदैन';

  @override
  String get impactAnswerHardStop => 'होइन, जोडले ब्रेक लगाएको';

  @override
  String get impactAnswerUnsure => 'थाहा छैन';

  @override
  String get impactFollowUpTitle =>
      'तपाईं ठिक हुनुहुन्छ, खुसी लाग्यो। दुई छोटा प्रश्नले एपलाई सिक्न सघाउँछ:';

  @override
  String get impactSeverityLabel => 'कत्तिको चोट लाग्यो?';

  @override
  String get impactSeverityNone => 'चोट लागेन';

  @override
  String get impactSeverityMinor => 'सामान्य चोट';

  @override
  String get impactSeverityMedical => 'उपचार चाहियो';

  @override
  String get impactSurfaceLabel => 'बाटोको सतह';

  @override
  String get surfacePaved => 'पिच';

  @override
  String get surfaceBroken => 'भत्किएको बाटो';

  @override
  String get surfaceDirt => 'कच्ची';

  @override
  String get surfaceGravel => 'गिट्टी';

  @override
  String get surfaceWet => 'भिजेको';

  @override
  String get surfaceRailCrossing => 'रेल क्रसिङ';

  @override
  String get surfaceSpeedBump => 'स्पिड ब्रेकर';

  @override
  String get impactSaveAnswer => 'सेभ';

  @override
  String get impactThanks => 'धन्यवाद — यसले सघाउँछ।';

  @override
  String get reportCrashAction => 'दुर्घटना वा लडेको रिपोर्ट गर्नुहोस्';

  @override
  String get reportCrashTitle => 'यो कति बेला भयो?';

  @override
  String get reportCrashBody =>
      'लडेको बेलासम्म स्लाइड गर्नुहोस्। एपले थाहा नपाएको लडेको घटना सिक्न यसले सघाउँछ।';

  @override
  String get reportCrashSaved => 'रिपोर्ट भयो। धन्यवाद।';

  @override
  String get crashResearchTitle =>
      'दुर्घटना पत्ता लगाउने सुविधा सुधार्न सघाउनुहोस्';

  @override
  String get crashResearchDesc =>
      'लडेकोबारे तपाईंका जवाफ र त्यति बेलाको सेन्सर रिडिङ सेयर गर्छ, तपाईंको नाम वा ठ्याक्कै लोकेसनबिना (~1 km को क्षेत्र मात्र)। सुरुमा बन्द हुन्छ।';

  @override
  String get editRide => 'राइड सम्पादन';

  @override
  String get seeMore => 'थप हेर्नुहोस्';

  @override
  String get deleteRide => 'राइड मेटाउनुहोस्';

  @override
  String get deleteSharedPostBody =>
      'यसले सेयर गरेको पोस्ट मात्र मेटाउँछ। राइडको डाटा तपाईंको हिस्ट्रीमा रहन्छ।\n\nयो राइडको सबै कुरा मेटाउन राइडहरू → हिस्ट्री → त्यो राइड → मेटाउनुहोस् मा जानुहोस्।';

  @override
  String get deleteRideConfirmTitle => 'यो राइड मेटाउने?';

  @override
  String get deleteRideConfirmBody =>
      'यसले राइड, त्यसको रुट र तथ्यांक तपाईंको हिस्ट्रीबाट सधैँका लागि मेटाउँछ। सेयर गरेको पोस्ट भए त्यो पनि हट्छ। यो फिर्ता गर्न मिल्दैन।';

  @override
  String couldNotSaveChanges(Object e) {
    return 'परिवर्तन सेभ गर्न सकिएन: $e';
  }

  @override
  String get rideActionsTooltip => 'राइडका विकल्प';

  @override
  String get copCheckpointHere => 'यहाँ प्रहरी चेकपोस्ट';

  @override
  String get parkingPinHere => 'पार्किङ पिन';

  @override
  String get batterySaver => 'ब्याट्री सेभर';

  @override
  String get minimizeRide => 'सानो पार्ने';

  @override
  String get checkpointExpiresInDay => '24 घण्टामा सकिने';

  @override
  String get checkpointPermanent => 'स्थायी';

  @override
  String get checkpointSaved => 'चेकपोस्ट सेभ भयो';

  @override
  String get checkpointSaveFailed => 'चेकपोस्ट सेभ गर्न सकिएन';

  @override
  String get noGpsFixYet => 'अहिले GPS सिग्नल छैन';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'राइड रेकर्ड हुँदै · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'राइड रोकिएको · $distance · $duration';
  }

  @override
  String get directionsToBike => 'बाइकसम्मको बाटो';

  @override
  String placeReportedAt(String time) {
    return '$time रिपोर्ट गरिएको';
  }

  @override
  String placeExpiresInHours(int hours) {
    return '$hours घण्टामा सकिन्छ';
  }

  @override
  String get placeReportExpired => 'म्याद सकियो';

  @override
  String get placesCacheTitle => 'अफलाइन ठाउँ';

  @override
  String get placesCacheSubtitle =>
      'तपाईंका राइडबाट यो फोनमा सेभ भएका पेट्रोल पम्प, वर्कशप र अरू ठाउँ, जसले गर्दा डाटाबिनै खुल्छन्।';

  @override
  String get placesCacheClear => 'हटाउनुहोस्';

  @override
  String get placesCacheCleared => 'सेभ भएका ठाउँ हटाइयो';

  @override
  String get placesCacheClearFailed => 'सेभ भएका ठाउँ हटाउन सकिएन';

  @override
  String get forumShare => 'सेयर';

  @override
  String get forumShareToGroupsTitle => 'ग्रुपमा सेयर गर्नुहोस्';

  @override
  String forumShareAllRidersNote(int max) {
    return 'हरेक पोस्ट \"सबै राइडर\" मा देखिन्छ। थप $max वटासम्म ग्रुप छान्न सक्नुहुन्छ।';
  }

  @override
  String get allRidersGroup => 'सबै राइडर';

  @override
  String get allRidersGroupSubtitle => 'सबै ग्रुपका सबै पोस्ट';

  @override
  String get noticeBoard => 'ThrottleIQ सूचना पाटी';

  @override
  String get noticeBoardSubtitle => 'ThrottleIQ टिमबाट आधिकारिक जानकारी';

  @override
  String get pinnedNotice => 'पिन गरिएको सूचना';

  @override
  String get waitingToUpload => 'अपलोड हुन बाँकी';

  @override
  String get forumShareYourGroups => 'तपाईंका ग्रुप';

  @override
  String forumShareCount(int count, int max) {
    return '$max मध्ये $count ग्रुप';
  }

  @override
  String get advancedSettingsTitle => 'एडभान्स';

  @override
  String get advancedSettingsSubtitle =>
      'एपका भाग, अफलाइन डाटा, अनुसन्धान र Indriyo मिरर';

  @override
  String get indriyoSection => 'Indriyo मिरर';

  @override
  String get indriyoDescription =>
      'राइडमा पछाडिको दृश्य हेर्न Indriyo रियर क्यामेरा जोड्नुहोस्। यसले कुनै अलर्ट दिँदैन।';

  @override
  String get indriyoEnableTitle => 'Indriyo चलाउने';

  @override
  String get indriyoEnableSubtitle => 'राइड स्क्रिनमा मिरर बटन थप्छ';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyo क्यामेरा अन गर्नुहोस्।\n2. फोनको Wi-Fi सेटिङबाट यसको Wi-Fi मा जोडिनुहोस्।\n3. \"कनेक्सन जाँच्नुहोस्\" थिच्नुहोस्।';

  @override
  String get indriyoStreamUrlLabel => 'क्यामेरा स्ट्रिमको ठेगाना';

  @override
  String get indriyoTestConnection => 'कनेक्सन जाँच्नुहोस्';

  @override
  String get indriyoTesting => 'जाँच्दै…';

  @override
  String get indriyoConnected => 'क्यामेरा भेटियो। Indriyo जोडियो।';

  @override
  String get indriyoNotConnected =>
      'क्यामेरासँग जोडिन सकिएन। तपाईं त्यसकै Wi-Fi मा हुनुहुन्छ र ठेगाना ठिक छ कि छैन हेर्नुहोस्।';

  @override
  String get indriyoInvalidUrl =>
      'http:// वा https:// बाट सुरु हुने ठेगाना हाल्नुहोस्';

  @override
  String get indriyoSimulationTitle => 'डेमो मोड';

  @override
  String get indriyoSimulationSubtitle =>
      'क्यामेराको सट्टा नक्कली ट्राफिक र अलर्ट देखाउँछ। मिरर कस्तो छ हेर्न मात्र हो।';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'माइल';

  @override
  String get chartFuelCostPerMile => 'प्रति माइल पेट्रोल खर्च';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'बढीमा $max आपतकालीन सम्पर्क थप्न सकिन्छ। अर्को थप्न एउटा हटाउनुहोस्।';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, लाइभ ग्रुप राइड, $count जना राइडमा। खोल्नुहोस्';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$name को राइडमा जोडिने?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'जोडिएपछि ग्रुप म्याप खुला रहेसम्म तपाईंको लाइभ लोकेसन $name र यो राइडका अरू सबैसँग सेयर हुन्छ। चिनेका राइडरसँग मात्र जोडिनुहोस्। तपाईंको आफ्नै राइड पनि रेकर्ड हुन थाल्छ।';
  }

  @override
  String get groupRideShareLocationTitle => 'आफ्नो लाइभ लोकेसन सेयर गर्ने?';

  @override
  String get groupRideShareLocationBody =>
      'यो म्याप खुला रहेसम्म आयोजकसहित यो राइडका सबैले तपाईं कहाँ हुनुहुन्छ देख्छन्। सेयर नगरे पनि तपाईंले ग्रुपलाई देख्न सक्नुहुन्छ।';

  @override
  String get groupRideNotSharingLocation =>
      'तपाईंले लोकेसन सेयर गर्नुभएको छैन, त्यसैले ग्रुपले तपाईंलाई देख्दैन। तपाईंले भने उनीहरूलाई देख्न सक्नुहुन्छ।';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name लाई फलो गर्ने?';
  }

  @override
  String get followLinkConfirmBody =>
      'चिनेका राइडरलाई मात्र फलो गर्नुहोस्। उनीहरूले पनि तपाईंलाई फलो गरे, तपाईंले आपसी फलोअरसँग सेयर गरेका राइड र प्रोफाइल विवरण देख्न सक्छन्।';

  @override
  String get followLinkUnavailable =>
      'यो राइडरको प्रोफाइल लोड गर्न सकिएन, त्यसैले कसैलाई फलो गरिएन। इन्टरनेट जाँच्नुहोस्, वा खोजेर भेट्टाउनुहोस्।';

  @override
  String get maintRecordsTitle => 'हिस्ट्री, खर्च र कागजपत्र';

  @override
  String get themeSection => 'थिम';

  @override
  String get themeDescription => 'पूरै एपको रङ, अक्षर र कुनाको बनावट।';

  @override
  String get themeDarkClassicLabel => 'डार्क क्लासिक';

  @override
  String get themeNeoWhiteLabel => 'नियो ह्वाइट';

  @override
  String get themeNeoDarkLabel => 'नियो डार्क';

  @override
  String get themeRetroWhiteLabel => 'रेट्रो ह्वाइट';

  @override
  String get themeWhiteEditorialLabel => 'ह्वाइट एडिटोरियल';

  @override
  String get batchExportTitle => 'धेरै राइड एकैचोटि एक्सपोर्ट';

  @override
  String get batchExportSubtitle =>
      'धेरै राइड एउटै GPX + एउटै JSON मा, स्प्रेडसिट वा AI का लागि';

  @override
  String get batchExportAllBikes => 'सबै बाइक';

  @override
  String get batchExportAnyDate => 'जुनसुकै मिति';

  @override
  String get batchExportMinKm => 'न्यूनतम km';

  @override
  String get batchExportMaxKm => 'अधिकतम km';

  @override
  String get batchExportAction => 'एक्सपोर्ट';

  @override
  String get batchExportNoRides => 'यी फिल्टरमा मिल्ने सकिएको राइड छैन';

  @override
  String get forumsFeedEmpty =>
      'अहिले पोस्ट छैन। सुरु गर्न \"पोस्ट\" थिच्नुहोस्!';

  @override
  String get boardBrands => 'ब्रान्ड';

  @override
  String get forumPostButton => 'पोस्ट';

  @override
  String get forumPostTypeOthers => 'अन्य';

  @override
  String get forumTopicSearchHint => 'विषय खोज्नुहोस्, जस्तै Yamaha वा आयल';

  @override
  String get forumSuggested => 'सुझाव';

  @override
  String get forumEveryPostInFeed =>
      'विषय राखे पनि नराखे पनि हरेक पोस्ट फोरम फिडमा देखिन्छ।';

  @override
  String forumTopicsLabel(int max) {
    return 'विषय (बढीमा $max)';
  }

  @override
  String get goalsTitle => 'ThrottleIQ बाट के चाहनुहुन्छ?';

  @override
  String get goalsSubtitle =>
      'चाहिने कुरा छान्नुहोस्। बाँकी पछि अन गर्न सक्नुहुन्छ।';

  @override
  String get goalTracking => 'मेरा राइड ट्र्याक गर्ने';

  @override
  String get goalTrackingDesc =>
      'अटो राइड ट्र्याकिङ, राइडको तथ्यांक र अझ राम्रो चलाउने टिप्स';

  @override
  String get goalMaintenance => 'मेन्टेनेन्स र चलाउने खर्च';

  @override
  String get goalMaintenanceDesc => 'सर्भिस रिमाइन्डर, पेट्रोल र दैनिक खर्च';

  @override
  String get goalFamily => 'परिवारसँग राइड लाइभ सेयर गर्ने';

  @override
  String get goalFamilyDesc =>
      'सेटिङ > एडभान्समा पासवर्ड राखेपछि तपाईं कहाँ हुनुहुन्छ देखाउने लिंक पाइन्छ';

  @override
  String get goalConnect => 'राइडरहरूसँग जोडिने';

  @override
  String get goalConnectDesc => 'राइड फिड, च्याट र ग्रुप राइड';

  @override
  String get goalHelp => 'बाइकको समस्यामा मद्दत पाउने';

  @override
  String get goalHelpDesc => 'फोरममा सोध्ने र जवाफ दिने';

  @override
  String get goalLocal => 'लोकल वर्कशप र पम्पलाई रेटिङ दिने';

  @override
  String get goalLocalDesc => 'वरपरका ठाउँ हेर्ने र रेटिङ दिने';

  @override
  String get goalAlwaysIncluded => 'सधैँ अन';

  @override
  String get goalsFootnote =>
      'केही मेटिँदैन। यो जुनसुकै बेला सेटिङ → एडभान्स मा फेर्नुहोस्।';

  @override
  String get goalsContinue => 'अगाडि बढ्नुहोस्';

  @override
  String get goalsContinueMaintenanceOnly => 'मेन्टेनेन्स मात्र लिएर बढ्नुहोस्';

  @override
  String get offerTitle1 => 'ThrottleIQ मा अझै धेरै चाहिन्छ?';

  @override
  String get offerTitle2 => 'अझै थोरै फिचर मात्र चलाउँदै?';

  @override
  String get offerBody => 'यी भाग बन्द छन्। अन गर्न चाहेकोमा टिक लगाउनुहोस्।';

  @override
  String get offerTurnOn => 'अन गर्नुहोस्';

  @override
  String get offerNotNow => 'अहिले होइन';

  @override
  String get offerRemindWeek => 'एक हप्तापछि सम्झाउनुहोस्';

  @override
  String get offerDontAskAgain => 'फेरि नसोध्नुहोस्';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading अझै ठिक छ?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'अघिल्लो जाँचपछि आफैँ पत्ता लागेका यात्राको $delta समेत';
  }

  @override
  String get odometerCheckPromptHint =>
      'मेन्टेनेन्सको काउन्टडाउन सही राख्न बाइकको रिडिङ पक्का गर्नुहोस्।';

  @override
  String get odometerCheckYesRight => 'हो, ठिक छ';

  @override
  String get odometerCheckFixIt => 'मिलाउनुहोस्';

  @override
  String get odometerCheckNotNow => 'अहिले होइन';

  @override
  String get odometerConfirmedToast => 'ओडोमिटर पक्का भयो';

  @override
  String get spendOther => 'अन्य (नोट र गर्ने काम)';

  @override
  String get serviceRecordOther => 'अन्य';

  @override
  String get bikeNotesTitle => 'नोट';

  @override
  String get bikeNotesAll => 'सबै नोट';

  @override
  String get bikeNotesCardEmpty => 'यो बाइकको नोट वा गर्ने काम टिप्नुहोस्।';

  @override
  String get bikeNotesEmpty => 'यहाँ अहिले केही छैन।';

  @override
  String get bikeNotesNote => 'नोट';

  @override
  String get bikeNotesTodo => 'गर्ने काम';

  @override
  String get bikeNotesTextHint => 'के सम्झिराख्ने?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'खर्च $currency मा (ऐच्छिक)';
  }

  @override
  String get bikeNotesPin => 'मेन्टेनेन्स पेजमा पिन गर्ने';

  @override
  String get bikeNotesAdd => 'थप्नुहोस्';

  @override
  String get bikeNotesSave => 'सेभ';

  @override
  String get bikeNotesDelete => 'मेटाउनुहोस्';

  @override
  String get odometerMi => 'ओडोमिटर (माइल) *';

  @override
  String odometerCurrentChip(String value) {
    return 'अहिलेको ($value)';
  }

  @override
  String get snoozeThreeDays => '3 दिन';

  @override
  String get snoozeOneWeek => '1 हप्ता';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance पछि';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'ठिक छ, $distance पछि फेरि देखिन्छ।';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brand को म्यानुअलबाट ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'अनुमान: धुलो र जामअनुसार अन्तराल छोट्याउँछ, म्यानुअलबाट होइन';

  @override
  String get ridesOnThisBike => 'यो बाइकका राइड';

  @override
  String get setupHistoryLabel => 'अरू के थाहा छ?';

  @override
  String get setupHistoryHelper =>
      'भर्खरै गरेको हो भने खाली छोड्नुहोस्। थाहा नभएका कुरा जाँच्नका लागि सूचीमा राखिन्छ।';

  @override
  String get setupHistoryDone => 'पहिले गरेको';

  @override
  String get setupHistoryNotFitted => 'मेरो बाइकमा छैन';

  @override
  String get leanGaugesAction => 'लिन एङ्गल र G गेज';

  @override
  String get voiceCoachSubtitle => 'राइड गर्दा बोलेर चेतावनी';

  @override
  String get voiceCoachOverspeed => 'बढी गति, माथिको सीमामा';

  @override
  String get voiceCoachLean => 'ढल्काइको कोण';

  @override
  String get voiceCoachFatigue => 'थकान: विश्रामको समय';

  @override
  String get voiceCoachAction => 'भ्वाइस कोच';

  @override
  String get lapTimerAction => 'ल्याप टाइमर (लाइन यहीँ)';

  @override
  String get leanEstimateLabel => 'लिन एङ्गल (अनुमान)';

  @override
  String get gForceLabel => 'G-फोर्स';

  @override
  String get gForcePeakLabel => 'अधिकतम G';

  @override
  String get lapWaiting =>
      'ल्याप टाइमर: ल्याप पूरा गर्न यही ठाउँ फेरि पार गर्नुहोस्';

  @override
  String lapStatus(int count, String last, String best) {
    return 'ल्याप $count · पछिल्लो $last · उत्कृष्ट $best';
  }

  @override
  String get coachOverspeed => 'ओभरस्पिड। बिस्तारै चलाउनुहोस्।';

  @override
  String get coachTakeABreak =>
      'राइड गरेको धेरै बेर भयो। एकछिन आराम गर्नुहोस्।';

  @override
  String coachLeanMilestone(int deg) {
    return 'लिन एङ्गल $deg डिग्री।';
  }

  @override
  String get leanLeftShort => 'बायाँ';

  @override
  String get leanRightShort => 'दायाँ';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'लिन एङ्गल $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'घुम्ती र G-फोर्स';

  @override
  String get analysisMaxLean => 'अधिकतम लिन एङ्गल (अनुमान)';

  @override
  String get analysisLeanLeftRight => 'लिन एङ्गल बायाँ / दायाँ';

  @override
  String get analysisPeakLateral => 'घुम्तीमा अधिकतम';

  @override
  String get analysisPeakBrake => 'ब्रेकमा अधिकतम';

  @override
  String get analysisPeakAccel => 'एक्सिलरेसनमा अधिकतम';

  @override
  String get analysisSpeedMixTitle => 'स्पिडको बाँडफाँट (समय · दूरी)';

  @override
  String get speedBandStopped => 'रोकिएको (5 km/h भन्दा कम)';

  @override
  String get speedBandStoppedMph => 'रोकिएको (3 mph भन्दा कम)';

  @override
  String speedBandUrban(int from, int to) {
    return 'सहर ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'छिटो ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'धेरै छिटो ($from+)';
  }

  @override
  String get analysisCornersTitle => 'घुम्ती (अनुमान)';

  @override
  String get analysisCornersTotal => 'घुम्ती';

  @override
  String get analysisCornersLeftRight => 'बायाँ / दायाँ';

  @override
  String analysisCornersPerKm(String unit) {
    return 'प्रति $unit घुम्ती';
  }

  @override
  String get analysisLeaningShare => 'चल्दा ढल्किएर बितेको समय';

  @override
  String get analysisLongestTurn => 'सबैभन्दा लामो घुम्ती';

  @override
  String get analysisTrailBrake => 'ढल्किएको बेला हार्ड ब्रेक';

  @override
  String get analysisSkillsTitle => 'राइडिङ सीप (अनुमान)';

  @override
  String get skillBraking => 'ब्रेक';

  @override
  String get skillThrottle => 'थ्रोटल';

  @override
  String get skillCornering => 'सन्तुलन';

  @override
  String get skillPace => 'एकनास';

  @override
  String get skillSpeed => 'स्पिड अनुशासन';

  @override
  String analysisPer100Title(String unit) {
    return 'प्रति 100 $unit घटना';
  }

  @override
  String get analysisClimbTitle => 'उकालो';

  @override
  String get analysisMaxGrade => 'सबैभन्दा ठाडो उकालो';

  @override
  String get analysisClimbRate => 'उकालो चढ्ने दर';

  @override
  String get analysisJamCostTitle => 'जामको खर्च (अनुमान)';

  @override
  String get analysisJamFuel => 'रोकिँदा खाएको पेट्रोल';

  @override
  String get analysisJamMoney => 'खर्च';

  @override
  String get chartLeanBalance => 'लिन एङ्गलको बायाँ/दायाँ सन्तुलन';

  @override
  String get chartSpeedByHour => 'सुरु गरेको समयअनुसार चल्दाको स्पिड';

  @override
  String insightFastestHour(String fast, String slow) {
    return '$fast मा सुरु गर्दा सबैभन्दा छिटो, $slow मा सबैभन्दा ढिलो';
  }

  @override
  String get chartHarshPer100Km => 'प्रति 100 km कडा राइडिङ घटना';

  @override
  String get sensorCheckAction => 'सेन्सर जाँच्नुहोस्';

  @override
  String sensorCheckScore(int score) {
    return 'सेन्सरको अवस्था $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS सिग्नल छैन। लोकेसन अनुमति जाँच्नुहोस् र बाहिर खुला ठाउँमा जानुहोस्।';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS $meters मिटरसम्म सही';
  }

  @override
  String get sensorCheckImuOk => 'मोसन सेन्सर चल्दै छ';

  @override
  String get sensorCheckImuMissing => 'मोसन सेन्सरको रिडिङ आएन';

  @override
  String get sensorCheckBatteryOk =>
      'ब्याट्री सेटिङले ब्याकग्राउन्ड रेकर्डिङ दिन्छ';

  @override
  String get sensorCheckBatteryLimited =>
      'ब्याट्री अप्टिमाइजेसनले ब्याकग्राउन्ड रेकर्डिङ रोक्न सक्छ';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF रिपोर्ट';

  @override
  String get rideReportTitle => 'ThrottleIQ राइड रिपोर्ट';

  @override
  String get recordingPreciseLocationOff =>
      'Precise लोकेसन बन्द छ। राइड रेकर्ड गर्न सेटिङमा अन गर्नुहोस्।';

  @override
  String get autoTrackingChannelName => 'राइड रेकर्डिङ';

  @override
  String get autoTrackingChannelDesc =>
      'ThrottleIQ ले राइड रेकर्ड गर्दा वा राइड हेरिरहँदा देखिन्छ।';

  @override
  String get autoTrackingWatchingNotification => 'राइड हेरिरहेको छ';

  @override
  String get indriyoNoSignal => 'क्यामेरा सिग्नल छैन';

  @override
  String get indriyoMirrorOnly => 'मिरर मात्र - अलर्ट छैन';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQ यहाँ पाइन्छ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$name लाई यो राइडबाट हटाउने?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'उनीहरूले ग्रुप कहाँ छ देख्न छोड्छन्, र कोडबाट यो राइडमा फेरि जोडिन सक्दैनन्।';

  @override
  String get groupRideEndForAllTitle => 'सबैका लागि ग्रुप राइड सक्ने?';

  @override
  String get groupRideEndForAllBody =>
      'यो राइड तपाईंले सुरु गर्नुभएको हो, त्यसैले तपाईंले छोडे पूरै ग्रुपको राइड सकिन्छ र कोडले काम गर्न छोड्छ। तपाईंको आफ्नै राइड भने रेकर्ड भइरहन्छ।';

  @override
  String notifFollowedYou(String name) {
    return '$name ले तपाईंलाई फलो गर्न थाल्नुभयो';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name ले तपाईंलाई सँगै राइड गर्न बोलाउनुभयो';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name तपाईंको राइडमा जोडिनुभयो';
  }

  @override
  String get feedLiveBadge => 'लाइभ';

  @override
  String feedRidingCount(int count) {
    return '$count जना राइडमा';
  }

  @override
  String get deleteReplyQuestion => 'जवाफ मेटाउने?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाफ',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'ठाउँ थपियो';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$number मा कल गर्नुहोस् (आपतकालीन)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'मलाई मद्दत चाहियो। मेरो अन्तिम थाहा भएको लोकेसन, $minutes मिनेट पुरानो: $link';
  }

  @override
  String get privacyPolicy => 'गोपनीयता नीति';

  @override
  String get privacyPolicySubtitle =>
      'हामी के राख्छौँ, कसले देख्छ र कसरी मेटाउने';

  @override
  String get byContinuingYouAgree =>
      'अगाडि बढ्नुको अर्थ तपाईं कम्युनिटीका नियम र गोपनीयता नीतिमा सहमत हुनुहुन्छ।';

  @override
  String get forgotPassword => 'पासवर्ड बिर्सनुभयो?';

  @override
  String passwordResetSent(String email) {
    return '$email को अकाउन्ट छ भने, पासवर्ड रिसेट लिंक आउँदै छ। इनबक्स र स्प्याम फोल्डर हेर्नुहोस्।';
  }

  @override
  String get deleteAccountExplain =>
      'यो फिर्ता गर्न मिल्दैन। फेरि साइन इन गर्न भनिन सक्छ।\n\nअहिले मेटिने: तपाईंको साइन इन, यो फोनमा भएको सबै कुरा, र क्लाउडका राइड र GPS ट्र्याक, सेयर गरेका राइड, बाइक, मेन्टेनेन्स र पेट्रोल हिसाब, सेभ गरेका रुट, आपतकालीन सम्पर्क, मेडिकल कार्ड, फलो, नोटिफिकेसन र लाइभ लिंक। तपाईंको प्रोफाइल लुकाइन्छ।\n\nअहिले नमेटिने: फोरमका पोस्ट र जवाफ, कमेन्ट, रिभ्यु, ठाउँ, म्यासेज, ग्रुप राइड, अपलोड गरेका फोटो, दुर्घटनाका रेकर्ड, पदक, र प्रोफाइल र युजरनेमका रेकर्ड। यी र अहिले हटाउन नसकिएका कुरा, साइन अप गर्दाको इमेलबाट hello@blankframe.tech मा इमेल पठाउनुभयो भने 30 दिनभित्र मान्छेले नै मेटाउँछन्।';

  @override
  String bugReportSendTo(String email) {
    return 'रिपोर्ट $email मा पठाउनुहोस्।';
  }

  @override
  String get timeAgoJustNow => 'भर्खरै';

  @override
  String timeAgoSeconds(String count) {
    return '$count सेकेन्ड अघि';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count मिनेट अघि';
  }

  @override
  String timeAgoHours(String count) {
    return '$count घण्टा अघि';
  }

  @override
  String timeAgoDays(String count) {
    return '$count दिन अघि';
  }

  @override
  String get thisIsEbike => 'यो इलेक्ट्रिक बाइक हो';

  @override
  String get checkHintFuel => 'जस्तै अक्टेन 95, Shell V-Power, 14L ट्याङ्की';

  @override
  String get checkHintOilChange => 'जस्तै Motul 7100 10W-40 सिन्थेटिक (1.2L)';

  @override
  String get checkHintOilFilter => 'जस्तै K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'जस्तै अगाडि: 110/70 R17 (DOT 2423), पछाडि: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'जस्तै DID 520 X-Ring (114 लिंक), Motul चेन पेस्ट';

  @override
  String get checkHintChainTension => 'जस्तै साइड स्ट्यान्डमा 25-30 mm ढिलाइ';

  @override
  String get checkHintBrakeFluid => 'जस्तै Motul DOT 5.1 / DOT 4 ब्रेक आयल';

  @override
  String get checkHintFrontPads => 'जस्तै Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'जस्तै Nissin OEM पछाडिको प्याड / सु';

  @override
  String get checkHintSparkPlug => 'जस्तै NGK CPR8EA-9, 0.8-0.9mm ग्याप';

  @override
  String get checkHintBattery => 'जस्तै Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'जस्तै Motul Motocool Expert 50:50 प्रिमिक्स';

  @override
  String get checkHintAirFilter => 'जस्तै BMC / K&N धुन मिल्ने एयर फिल्टर';

  @override
  String get checkHintOther =>
      'जस्तै ब्रान्ड, स्पेक, पार्ट नम्बर, बनेको मिति, नोट...';

  @override
  String get placeAddedOnRideMap =>
      'स्पिड क्यामेरा थपियो। राइडको म्यापमा देखिन्छ।';

  @override
  String rideShareText(String link) {
    return 'यो राइड ThrottleIQ मा हेर्नुहोस्: $link';
  }

  @override
  String get rideCardScanHint => 'राइड हेर्न स्क्यान गर्नुहोस्';
}
