// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get suggestedForYou => 'आपके लिए सुझाव';

  @override
  String get showMore => 'और दिखाएँ';

  @override
  String get settingsTitle => 'सेटिंग्स';

  @override
  String get riderFallbackName => 'राइडर';

  @override
  String get appearanceSection => 'दिखावट';

  @override
  String get languageSection => 'भाषा';

  @override
  String get languageSystemLabel => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get languageSystemDescription => 'फ़ोन की भाषा के हिसाब से';

  @override
  String get emergencyContactsSection => 'इमरजेंसी कॉन्टैक्ट';

  @override
  String get emergencyContactsDescription =>
      'आपके SafeQR कार्ड और सिंपल मोड के इमरजेंसी बटन में इस्तेमाल होते हैं। ThrottleIQ अभी एक्सीडेंट नहीं पहचानता और किसी को अलर्ट नहीं भेजता।';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ अभी इन कॉन्टैक्ट को अपने आप अलर्ट नहीं भेजता।';

  @override
  String get emergencyContactsAckTitle => 'कॉन्टैक्ट को अभी अलर्ट नहीं जाता';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ ने यह कॉन्टैक्ट सेव कर लिया है, लेकिन एक्सीडेंट के बाद उन्हें SMS या ईमेल अभी नहीं भेज सकता। जब तक यह सुविधा नहीं आती, राइड पर निकलने से पहले किसी को अपना रूट बता दें।';

  @override
  String get emergencyContactsAckAction => 'समझ आ गया';

  @override
  String get emergencyContactsEmpty =>
      'अभी कोई कॉन्टैक्ट नहीं — किसी भरोसेमंद को जोड़ें।';

  @override
  String emergencyContactsLoadError(String error) {
    return 'कॉन्टैक्ट लोड नहीं हुए: $error';
  }

  @override
  String get addAction => 'जोड़ें';

  @override
  String get cancelAction => 'रद्द करें';

  @override
  String get addEmergencyContactTitle => 'इमरजेंसी कॉन्टैक्ट जोड़ें';

  @override
  String get contactNameField => 'नाम';

  @override
  String get contactPhoneField => 'फ़ोन';

  @override
  String get contactEmailFieldOptional => 'ईमेल (वैकल्पिक)';

  @override
  String get signOutAction => 'साइन आउट';

  @override
  String get navSocialLabel => 'सोशल';

  @override
  String get navRidesLabel => 'राइड्स';

  @override
  String get navRecordLabel => 'रिकॉर्ड';

  @override
  String get navPlacesLabel => 'जगहें';

  @override
  String get navProfileLabel => 'प्रोफ़ाइल';

  @override
  String get bikePickerSheetTitle => 'आज की बाइक';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइड्स',
      one: '1 राइड',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'बदलें';

  @override
  String get ridesStatLabel => 'राइड्स';

  @override
  String get kilometresStatLabel => 'किलोमीटर';

  @override
  String get dayStreakStatLabel => 'लगातार दिन';

  @override
  String get rideNotFoundMessage => 'राइड नहीं मिली';

  @override
  String get niceRideGreeting => 'मस्त राइड!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'मस्त राइड, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'समय';

  @override
  String get avgSpeedStatLabel => 'औसत';

  @override
  String get maxSpeedStatLabel => 'टॉप';

  @override
  String get movingStatLabel => 'चलते हुए';

  @override
  String get jamStatLabel => 'जाम में';

  @override
  String get scoreSmoothLabel => 'एकदम मक्खन';

  @override
  String get scoreSteadyLabel => 'ठीक-ठाक';

  @override
  String get scoreAggressiveLabel => 'एग्रेसिव';

  @override
  String get speedBandIdleLabel => 'रुकी हुई';

  @override
  String get speedBandNormalLabel => 'नॉर्मल';

  @override
  String get speedBandBriskLabel => 'तेज़';

  @override
  String get speedBandHardLabel => 'बहुत तेज़';

  @override
  String get speedOutlierTitle => 'यहाँ सामान्य से ज़्यादा स्पीड';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'इस राइड के एक हिस्से में आपकी स्पीड $riderKmh km/h तक गई — यहाँ राइडर आम तौर पर $baselineKmh km/h के आसपास चलते हैं।';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'इस राइड के एक हिस्से में आपकी स्पीड $riderMph mph तक गई — यहाँ राइडर आम तौर पर $baselineMph mph के आसपास चलते हैं।';
  }

  @override
  String get ridingScoreLabel => 'राइडिंग स्कोर';

  @override
  String get outOf100Label => '100 में से';

  @override
  String get hardBrakesStatLabel => 'हार्ड ब्रेकिंग';

  @override
  String get rapidAccelStatLabel => 'तेज़ एक्सेलरेशन';

  @override
  String get highJerkStatLabel => 'तेज़ झटके';

  @override
  String get routeSectionLabel => 'रूट';

  @override
  String get saveAndDoneAction => 'सेव करें';

  @override
  String get shareAction => 'शेयर करें';

  @override
  String get rideReplayPlay => 'राइड रीप्ले चलाएँ';

  @override
  String get rideReplayPause => 'राइड रीप्ले रोकें';

  @override
  String get exportJsonAction => 'JSON एक्सपोर्ट करें';

  @override
  String get exportGpxAction => 'GPX एक्सपोर्ट करें';

  @override
  String get exportCsvAction => 'CSV एक्सपोर्ट करें';

  @override
  String get exportFailedMessage => 'एक्सपोर्ट नहीं हुआ';

  @override
  String get telemetrySectionLabel => 'टेलीमेट्री';

  @override
  String get ridingPaceLabel => 'चलते समय औसत स्पीड';

  @override
  String get movingStoppedLabel => 'चलते हुए / रुके हुए';

  @override
  String get routeGpsDetailsLabel => 'रूट का GPS डेटा';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ट्रैक पॉइंट',
      one: '1 ट्रैक पॉइंट',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'शुरुआत';

  @override
  String get finishPointLabel => 'अंत';

  @override
  String get exploreFullRouteAction => 'पूरा रूट मैप पर देखें';

  @override
  String get saveAsRouteAction => 'रूट के रूप में सेव करें';

  @override
  String get mapExpandHintLabel => 'मैप बड़ा करने के लिए टैप करें';

  @override
  String get elevationGainLabel => 'कुल चढ़ाई';

  @override
  String get elevationLossLabel => 'कुल उतराई';

  @override
  String get elevationProfileLabel => 'ऊँचाई का ग्राफ़';

  @override
  String get speedProfileLabel => 'स्पीड का ग्राफ़';

  @override
  String get rideExportShareSubject => 'ThrottleIQ राइड एक्सपोर्ट';

  @override
  String get autoTrackingTileTitle => 'राइड अपने आप पहचानें';

  @override
  String get autoTrackingTileSubtitle =>
      'स्टार्ट दबाए बिना राइड लॉग हो जाती है। जब आप राइड नहीं कर रहे होते, तब दिन में करीब 3–5% बैटरी लगती है।';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'ThrottleIQ राइड पहचान सके, इसके लिए लोकेशन सर्विस चालू करें।';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'राइड पहचानने के लिए लोकेशन की अनुमति ज़रूरी है। \"सेटिंग्स\" पर टैप करें, लोकेशन खोलें, \"हमेशा\" चुनें (Android: \"हर समय अनुमति दें\"), फिर वापस आकर इसे दोबारा चालू करें।';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'राइड पहचानने के लिए ThrottleIQ को बैकग्राउंड लोकेशन चाहिए। \"सेटिंग्स\" पर टैप करें, लोकेशन खोलें, \"हमेशा\" चुनें (Android: \"हर समय अनुमति दें\"), फिर वापस आकर इसे दोबारा चालू करें।';

  @override
  String get autoTrackingStartFailedMessage =>
      'इस फ़ोन पर बैकग्राउंड ट्रैकिंग शुरू नहीं हो सकी।';

  @override
  String get bikeConfirmationTitle => 'यह राइड किस बाइक पर थी?';

  @override
  String get bikeConfirmationBody =>
      'यह राइड हमने अपने आप पहचानी और आपकी एक्टिव बाइक में लॉग कर दी। कन्फ़र्म करें, ताकि सर्विस रिमाइंडर सही रहें।';

  @override
  String get bikeConfirmationUpdatedMessage => 'राइड अपडेट हो गई।';

  @override
  String get notAMotorcycleRideAction => 'यह बाइक राइड नहीं थी';

  @override
  String get notAMotorcycleRideConfirmTitle => 'यह बाइक राइड नहीं थी?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'इससे राइड डिलीट होगी और उसकी दूरी बाइक से घट जाएगी, ताकि सर्विस रिमाइंडर सही रहें। अगर इसकी कोई शेयर की हुई पोस्ट है, तो वह भी हटेगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '$bikeName में लॉग हुई';
  }

  @override
  String get changeBikeSheetTitle => 'बाइक बदलें';

  @override
  String get rideModeSoloLabel => 'सोलो';

  @override
  String get rideModeGroupLabel => 'ग्रुप';

  @override
  String get rideModeInviteFriendsAction => 'दोस्तों को बुलाएँ';

  @override
  String get rideModeJoinByCodeAction => 'कोड से जुड़ें';

  @override
  String get joinRideByCodeTitle => 'राइड से जुड़ें';

  @override
  String get joinRideByCodeSubtitle =>
      'राइड बनाने वाले ने जो 6 कैरेक्टर का कोड भेजा है, वह डालें।';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'जुड़ें';

  @override
  String get joinRideCodeInvalidFormat => 'यह कोड सही नहीं लग रहा।';

  @override
  String get joinRideGenericError =>
      'राइड से नहीं जुड़ सके। कोड देखकर दोबारा कोशिश करें।';

  @override
  String get shareRideCodeButtonTooltip => 'राइड का कोड शेयर करें';

  @override
  String get shareRideCodeTitle => 'इस राइड का कोड शेयर करें';

  @override
  String get shareRideCodeSubtitle =>
      'राइड चालू रहने तक इस कोड से कोई भी जुड़ सकता है।';

  @override
  String get shareRideCodeCopyAction => 'कोड कॉपी करें';

  @override
  String get shareRideCodeShareAction => 'शेयर करें';

  @override
  String get shareRideCodeCopied => 'कोड कॉपी हो गया';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'मेरी ThrottleIQ राइड \"$rideName\" में आइए — कोड $code डालें और जुड़ जाएँ!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'मेडिकल जानकारी वाला कार्ड, जिसे मौके पर मदद करने वाले स्कैन कर सकते हैं';

  @override
  String get safeQrIntro =>
      'इसे कोई भी फ़ोन के कैमरे से स्कैन कर सकता है — उन्हें न ऐप चाहिए, न अकाउंट। वही जानकारी भरें जो आप चाहते हैं कि मदद करने वाले या ट्रैफ़िक पुलिस को पता हो।';

  @override
  String get safeQrEmptyStateHint =>
      'कार्ड बनाने के लिए नीचे अपना ब्लड ग्रुप डालें';

  @override
  String get safeQrMedicalInfoSection => 'मेडिकल जानकारी';

  @override
  String get safeQrBloodGroupField => 'ब्लड ग्रुप';

  @override
  String get safeQrBloodGroupHint => 'जैसे O+';

  @override
  String get safeQrAllergiesField => 'एलर्जी';

  @override
  String get safeQrConditionsField => 'बीमारियाँ';

  @override
  String get safeQrMedicationsField => 'अभी चल रही दवाएँ';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (आपका पहला इमरजेंसी कॉन्टैक्ट) अपने आप शामिल है।';
  }

  @override
  String get safeQrNoContactNote =>
      'ऊपर इमरजेंसी कॉन्टैक्ट जोड़ें, वह इस कार्ड में अपने आप आ जाएगा।';

  @override
  String get safeQrSaveAction => 'सेव करें';

  @override
  String get safeQrSavedMessage => 'SafeQR जानकारी सेव हो गई।';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'यह आपके अकाउंट में प्राइवेट तौर पर सेव रहती है, इसलिए ऐप दोबारा इंस्टॉल करने या नए फ़ोन पर भी वापस मिल जाती है। जब तक कोई QR स्कैन नहीं करता, इसे सिर्फ़ आप देख सकते हैं।';

  @override
  String get safeQrShareImageAction => 'QR इमेज सेव या शेयर करें';

  @override
  String get myQrTitle => 'मेरा QR कोड';

  @override
  String get myQrIntro =>
      'जो राइडर यह कोड स्कैन करते हैं, वे आपको फ़ॉलो करने लगते हैं। यह ThrottleIQ के स्कैनर या किसी भी फ़ोन कैमरे से चलता है।';

  @override
  String get myQrShareAction => 'शेयर करें';

  @override
  String get myQrSaveAction => 'इमेज सेव करें';

  @override
  String myQrShareText(String link) {
    return 'मुझे ThrottleIQ पर फ़ॉलो करें: $link';
  }

  @override
  String get myQrSaved => 'QR कोड आपकी फ़ोटो में सेव हो गया।';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ आपकी फ़ोटो में सेव नहीं कर सकता। सेटिंग्स में फ़ोटो की अनुमति दें।';

  @override
  String get myQrImageFailed => 'आपके QR कोड की इमेज नहीं बन सकी।';

  @override
  String get scanQrAction => 'QR स्कैन करें';

  @override
  String get scanQrTitle => 'राइडर का QR स्कैन करें';

  @override
  String get scanQrHint =>
      'किसी राइडर को फ़ॉलो करने के लिए कैमरा उनके ThrottleIQ QR कोड पर रखें।';

  @override
  String get scanQrTorch => 'टॉर्च';

  @override
  String get scanQrCameraDenied =>
      'कैमरे की अनुमति बंद है। QR कोड स्कैन करने के लिए सेटिंग्स में अनुमति दें।';

  @override
  String get scanQrCameraError => 'कैमरा चालू नहीं हो सका।';

  @override
  String followLinkFollowed(String name) {
    return 'अब आप $name को फ़ॉलो कर रहे हैं।';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'आप $name को पहले से फ़ॉलो करते हैं।';
  }

  @override
  String get followLinkSelf => 'यह तो आपका अपना QR कोड है।';

  @override
  String get followLinkInvalid => 'यह ThrottleIQ राइडर का कोड नहीं है।';

  @override
  String get followLinkSignInFirst =>
      'इस राइडर को फ़ॉलो करने के लिए साइन इन करें।';

  @override
  String get followLinkFailed =>
      'इस राइडर को फ़ॉलो नहीं कर सके। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get safeQrShareImageFailed => 'QR इमेज नहीं बन सकी।';

  @override
  String get weatherUnavailableTooltip => 'इस राइड का मौसम डेटा उपलब्ध नहीं है';

  @override
  String get weatherUnavailableLabel => 'मौसम उपलब्ध नहीं';

  @override
  String get overspeedSettingTitle => 'ओवरस्पीड चेतावनी की लिमिट';

  @override
  String get overspeedSettingSubtitle =>
      'इस स्पीड से ऊपर जाने पर वाइब्रेशन और स्क्रीन पर अलर्ट';

  @override
  String get alertFlashSettingTitle => 'अलर्ट पर मैप फ़्लैश करें';

  @override
  String get alertFlashSettingSubtitle =>
      'हार्ड ब्रेकिंग, ओवरस्पीड और थकान पर राइड स्क्रीन का रंग बदलता है';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOS पर राइड बिना रुके पहचानी जाए, इसके लिए ThrottleIQ को बैकग्राउंड में रहने दें, ऐप स्विचर से बंद न करें।';

  @override
  String get recentDetectionsTitle => 'अपने आप पहचानी राइड्स';

  @override
  String get recentDetectionsSubtitle =>
      'ऑटो ट्रैकिंग ने हाल में जो ट्रिप रिकॉर्ड की या हटाईं, उन्हें देखें';

  @override
  String get recentDetectionsEmpty =>
      'हाल में अपने आप कोई राइड नहीं पहचानी गई।';

  @override
  String get rejectionTooShort => 'ट्रिप की दूरी बहुत कम थी';

  @override
  String get rejectionTooSlow => 'राइड मानने के लिए स्पीड बहुत कम थी';

  @override
  String get rejectionTooFewFixes => 'GPS पॉइंट काफ़ी नहीं मिले';

  @override
  String get rejectionNoMovement => 'गाड़ी चलने का पता नहीं चला';

  @override
  String get rideAlertHardBraking => 'ब्रेक आराम से';

  @override
  String get rideAlertRapidAccel => 'थ्रॉटल आराम से';

  @override
  String get rideAlertOverspeed => 'स्पीड पर ध्यान दें';

  @override
  String get rideAlertFatigue => 'थोड़ा रुककर आराम करें';

  @override
  String get liveShareAgainAction => 'लिंक फिर से शेयर करें';

  @override
  String get liveShareStopAction => 'शेयरिंग अभी बंद करें';

  @override
  String get liveShareStopDescription =>
      'लिंक काम करना बंद कर देगा। आपकी राइड रिकॉर्ड होती रहेगी।';

  @override
  String get email => 'ईमेल';

  @override
  String get emailRequired => 'ईमेल ज़रूरी है';

  @override
  String get invalidEmail => 'ईमेल सही नहीं है';

  @override
  String get password => 'पासवर्ड';

  @override
  String get showPassword => 'पासवर्ड दिखाएँ';

  @override
  String get passwordTooShort => 'पासवर्ड बहुत छोटा है';

  @override
  String get signIn => 'साइन इन करें';

  @override
  String get orDivider => 'या';

  @override
  String get continueWithGoogle => 'Google से जारी रखें';

  @override
  String get noAccountPrompt => 'अकाउंट नहीं है? ';

  @override
  String get signUp => 'साइन अप करें';

  @override
  String get welcomeBack => 'फिर से स्वागत है';

  @override
  String get signInSubtitle => 'राइड ट्रैक करते रहने के लिए साइन इन करें';

  @override
  String get startRide => 'राइड शुरू करें';

  @override
  String get autoTracking => 'ऑटो ट्रैकिंग';

  @override
  String get maintenance => 'सर्विस';

  @override
  String get thatUsernameTakenTry =>
      'यह यूज़रनेम लिया जा चुका है — दूसरा आज़माएँ।';

  @override
  String errorWithDetail(Object e) {
    return 'गड़बड़ी: $e';
  }

  @override
  String get whatShouldWeCall => 'आपको क्या कहकर बुलाएँ?';

  @override
  String get addFirstBike => 'अपनी पहली बाइक जोड़ें';

  @override
  String get nameHandleSoCommunity =>
      'आपका नाम और @handle, ताकि दूसरे राइडर आपको ढूँढ सकें।';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ हर बाइक की राइड और सर्विस अलग-अलग ट्रैक करता है।';

  @override
  String get continueAction => 'आगे बढ़ें →';

  @override
  String get addBikeTakeTour => 'बाइक जोड़ें और टूर लें';

  @override
  String get backArrow => '← वापस';

  @override
  String get skipNow => 'अभी छोड़ें';

  @override
  String get fullName => 'पूरा नाम *';

  @override
  String get eGRahimHossain => 'जैसे राहुल शर्मा';

  @override
  String get nameRequired => 'नाम ज़रूरी है';

  @override
  String get username => 'यूज़रनेम *';

  @override
  String get lettersNumbersUnderscore3 =>
      'अक्षर, नंबर, अंडरस्कोर · 3–20 कैरेक्टर';

  @override
  String get n320CharactersLetters => '3-20 कैरेक्टर: अक्षर, नंबर, अंडरस्कोर';

  @override
  String get brand => 'ब्रांड *';

  @override
  String get model => 'मॉडल *';

  @override
  String get year => 'साल';

  @override
  String get engineCc => 'इंजन CC';

  @override
  String get exitDemo => 'डेमो बंद करें';

  @override
  String get yourInfo => 'आपकी जानकारी';

  @override
  String get yourBike => 'आपकी बाइक';

  @override
  String get featureTour => 'फ़ीचर टूर';

  @override
  String get createAccount => 'अकाउंट बनाएँ';

  @override
  String get back => 'वापस';

  @override
  String get joinThrottleiq => 'ThrottleIQ से जुड़ें';

  @override
  String get trackEveryRideRemember =>
      'हर राइड ट्रैक करें, हर किलोमीटर याद रखें';

  @override
  String get n6Characters => '6+ कैरेक्टर';

  @override
  String get min6Characters => 'कम से कम 6 कैरेक्टर';

  @override
  String get confirmPassword => 'पासवर्ड दोबारा डालें';

  @override
  String get passwordsDoNotMatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get signUpWithGoogle => 'Google से साइन अप करें';

  @override
  String get alreadyHaveAccount => 'पहले से अकाउंट है? ';

  @override
  String get rideSmarterTrackDeeper =>
      'समझदारी से चलाएँ। हर राइड को गहराई से जानें।';

  @override
  String get skipTour => 'टूर छोड़ें';

  @override
  String get addBike => 'बाइक जोड़ें';

  @override
  String get active => 'एक्टिव';

  @override
  String get distance => 'दूरी';

  @override
  String get directions => 'रास्ता देखें';

  @override
  String get backTour => 'टूर पर वापस';

  @override
  String get next => 'आगे →';

  @override
  String get closeGuide => 'गाइड बंद करें';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ लाइव राइड';

  @override
  String get liveSharingStopped => 'लाइव शेयरिंग बंद हो गई';

  @override
  String get discardThisRide => 'यह राइड हटा दें?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$duration में चली $distance की राइड डिलीट हो जाएगी। यह आपकी हिस्ट्री में सेव नहीं होगी और वापस नहीं लाई जा सकेगी।';
  }

  @override
  String get keepRecording => 'रिकॉर्डिंग जारी रखें';

  @override
  String get discard => 'हटाएँ';

  @override
  String get liveSharing => 'लाइव शेयरिंग चालू है';

  @override
  String get turnShareLiveLocation => 'चालू करें और लाइव लोकेशन शेयर करें';

  @override
  String get distanceLabel => 'दूरी';

  @override
  String get avgSpeed => 'औसत स्पीड';

  @override
  String get confidence => 'कॉन्फ़िडेंस';

  @override
  String get resume => 'फिर शुरू करें';

  @override
  String get pause => 'रोकें';

  @override
  String get endRide => 'राइड खत्म करें';

  @override
  String get discardRide => 'राइड हटाएँ';

  @override
  String get rideKeptFromLast => 'पिछली बार की राइड बची हुई है';

  @override
  String get resumeCarryDiscardIt =>
      'आगे चलाने के लिए \"फिर शुरू करें\" दबाएँ, या नई शुरुआत के लिए इसे हटाएँ।';

  @override
  String get crashDetected => 'एक्सीडेंट का पता चला';

  @override
  String get okEmergencyContactsWill =>
      'क्या आप ठीक हैं? अगर टाइमर खत्म होने तक आपने जवाब नहीं दिया, तो राइड संभावित एक्सीडेंट के तौर पर सेव होगी। ThrottleIQ आपकी ओर से किसी से संपर्क नहीं करता।';

  @override
  String get seconds => 'सेकंड';

  @override
  String get imOk => 'मैं ठीक हूँ';

  @override
  String get brakeCaps => 'ब्रेक';

  @override
  String get accelCaps => 'एक्सेल';

  @override
  String get turnOnLocation => 'लोकेशन चालू करें';

  @override
  String get openAppSettings => 'ऐप सेटिंग्स खोलें';

  @override
  String get reportProblem => 'दिक्कत बताएँ';

  @override
  String get noBikeYet => 'अभी कोई बाइक नहीं';

  @override
  String get addBikeRideThrottleiq =>
      'अपनी बाइक जोड़ें, फिर ThrottleIQ उसे ट्रैक कर सकेगा।';

  @override
  String get addABike => 'बाइक जोड़ें';

  @override
  String get backgroundLocation => 'बैकग्राउंड लोकेशन';

  @override
  String get backgroundLocationRationale =>
      '\"राइड अपने आप पहचानें\" चालू होने पर, ThrottleIQ आपकी राइड पहचानने और रिकॉर्ड करने के लिए आपकी लोकेशन लेता है, तब भी जब ऐप बंद हो या इस्तेमाल में न हो। पहले यह हलचल पर नज़र रखता है और GPS तभी चालू करता है जब आप किसी गाड़ी में चल रहे हों। अगली स्क्रीन पर \"हर समय अनुमति दें\" वाली लोकेशन की अनुमति माँगी जाएगी। आप इसे सेटिंग्स में कभी भी बंद कर सकते हैं।';

  @override
  String get notNow => 'अभी नहीं';

  @override
  String get continueLabel => 'आगे बढ़ें';

  @override
  String get turnOnCaps => 'चालू करें';

  @override
  String get settingsCaps => 'सेटिंग्स';

  @override
  String get close => 'बंद करें';

  @override
  String get fetchingRoute => 'रूट लोड हो रहा है…';

  @override
  String get routeNotAvailable => 'रूट उपलब्ध नहीं है';

  @override
  String get zoomIn => 'ज़ूम इन';

  @override
  String get zoomOut => 'ज़ूम आउट';

  @override
  String get recenterRoute => 'रूट बीच में लाएँ';

  @override
  String get fullscreenMap => 'फ़ुलस्क्रीन मैप';

  @override
  String get rideRecorded => 'राइड रिकॉर्ड हुई';

  @override
  String get unknownDate => 'तारीख पता नहीं';

  @override
  String get savedCaps => 'सेव हुई';

  @override
  String get discardedCaps => 'हटाई गई';

  @override
  String get briefTripNotClassified => 'छोटी ट्रिप, राइड नहीं मानी गई';

  @override
  String get activeHours => 'एक्टिव घंटे';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'सिर्फ़ $startMinutes से $endMinutes के बीच राइड पर नज़र रहेगी।';
  }

  @override
  String get watchingRidesAllDay => 'पूरे दिन राइड पर नज़र रहेगी।';

  @override
  String get fromLabel => 'कब से';

  @override
  String get untilLabel => 'कब तक';

  @override
  String get startTimeMustBe =>
      'शुरू का समय खत्म होने के समय से पहले होना चाहिए।';

  @override
  String get endRideQuestion => 'राइड खत्म करें?';

  @override
  String get rideWillBeSaved => 'आपकी राइड सेव हो जाएगी।';

  @override
  String get shareRideAfterSaving => 'सेव होने के बाद राइड शेयर करें';

  @override
  String get keepRiding => 'राइड जारी रखें';

  @override
  String endRideCutIdle(String time) {
    return '$time पर खत्म करें, जब बाइक रुकी थी';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'आखिरी $minutes मिनट, जब आप बाइक पर नहीं थे, हट जाएँगे।';
  }

  @override
  String get endRidePressHold => 'राइड खत्म करें। दबाए रखें।';

  @override
  String get keepHolding => 'दबाए रखें…';

  @override
  String get holdEndRide => 'राइड खत्म करने के लिए दबाए रखें';

  @override
  String get startRidePressHold => 'राइड शुरू करें। दबाए रखें।';

  @override
  String get goCaps => 'चलें';

  @override
  String get holdCaps => 'दबाए रखें';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ बैकग्राउंड में आपकी राइड रिकॉर्ड कर रहा है';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ने राइड पहचानी और उसे रिकॉर्ड कर रहा है';

  @override
  String get rideRecordingActive => 'राइड रिकॉर्डिंग चालू है';

  @override
  String get rideDetected => 'राइड पहचानी गई';

  @override
  String get recordingLocationOff =>
      'लोकेशन बंद है। राइड शुरू करने के लिए लोकेशन सर्विस चालू करें।';

  @override
  String get recordingPermissionDenied =>
      'राइड ट्रैक करने के लिए ThrottleIQ को लोकेशन की अनुमति चाहिए। सेटिंग्स में अनुमति दें।';

  @override
  String get addBikeBeforeRecording =>
      'राइड रिकॉर्ड करने से पहले एक बाइक जोड़ें।';

  @override
  String get recordingStartFailed =>
      'राइड शुरू नहीं हो सकी। दोबारा कोशिश करें।';

  @override
  String get aRider => 'एक राइडर';

  @override
  String get followUnnamedRider => 'इस राइडर';

  @override
  String livePositionsUnavailable(Object e) {
    return 'लाइव लोकेशन उपलब्ध नहीं: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'लोकेशन की अनुमति बंद है — ग्रुप आपको नहीं देख सकता। आप उन्हें देख सकते हैं।';

  @override
  String locationUnavailable(Object e) {
    return 'लोकेशन उपलब्ध नहीं: $e';
  }

  @override
  String get leaveGroupRide => 'ग्रुप राइड छोड़ें?';

  @override
  String get othersStopSeeingPosition =>
      'बाकी लोगों को आपकी लोकेशन दिखनी बंद हो जाएगी। आपकी अपनी राइड रिकॉर्ड होती रहेगी — उसे राइड स्क्रीन से खत्म करें।';

  @override
  String get stay => 'ग्रुप में रहें';

  @override
  String get leave => 'छोड़ें';

  @override
  String couldntLeave(Object e) {
    return 'ग्रुप नहीं छोड़ सके: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'माइक्रोफ़ोन की अनुमति बंद है — आप ग्रुप को फिर भी सुन सकते हैं।';

  @override
  String couldntStartRecording(Object e) {
    return 'रिकॉर्डिंग शुरू नहीं हो सकी: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'वॉइस नोट नहीं भेजा जा सका: $e';
  }

  @override
  String get groupRide => 'ग्रुप राइड';

  @override
  String get thisGroupRideNo => 'यह ग्रुप राइड अब नहीं है।';

  @override
  String get recordingReleaseSend => 'रिकॉर्ड हो रहा है — भेजने के लिए छोड़ें';

  @override
  String playing(Object note) {
    return '$note चल रहा है…';
  }

  @override
  String get holdTalk => 'बोलने के लिए दबाए रखें';

  @override
  String get unmuteVoiceNotes => 'वॉइस नोट की आवाज़ चालू करें';

  @override
  String get muteVoiceNotes => 'वॉइस नोट म्यूट करें';

  @override
  String get nobodyThisRideYet => 'इस राइड पर अभी कोई नहीं है।';

  @override
  String ridingJoined(Object joinedCount) {
    return 'राइड पर — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'बुलाए गए — $pendingCount का इंतज़ार';
  }

  @override
  String get hasntJoinedYet => 'अभी नहीं जुड़े';

  @override
  String get groupRideNoPosition => 'अभी लोकेशन नहीं मिली';

  @override
  String get groupRidePositionAgeUnknown => 'लोकेशन कब की है, पता नहीं';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago दिखे';
  }

  @override
  String get groupRideShowEveryone => 'मैप पर सभी को दिखाएँ';

  @override
  String you(Object userName) {
    return '$userName (आप)';
  }

  @override
  String get waitingFirstPosition => 'पहली लोकेशन का इंतज़ार है…';

  @override
  String get deleteSharedRide => 'शेयर की हुई राइड डिलीट करें?';

  @override
  String get thisRemovesItFrom =>
      'इससे यह सबकी फ़ीड से हट जाएगी। आपके फ़ोन की राइड हिस्ट्री पर असर नहीं पड़ेगा।';

  @override
  String get sharedRideDeleteFailed =>
      'शेयर की हुई राइड डिलीट नहीं हो सकी। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get sharedPostNotRemoved =>
      'राइड डिलीट हो गई, लेकिन उसकी शेयर की हुई पोस्ट नहीं हट सकी। ऑनलाइन आने पर उसे \"मेरी शेयर की हुई राइड्स\" से डिलीट करें।';

  @override
  String get delete => 'डिलीट करें';

  @override
  String get mySharedRides => 'मेरी शेयर की हुई राइड्स';

  @override
  String get haventSharedAnyRides => 'आपने अभी तक कोई राइड शेयर नहीं की';

  @override
  String get pinToProfile => 'प्रोफ़ाइल पर पिन करें';

  @override
  String get unpinFromProfile => 'प्रोफ़ाइल से अनपिन करें';

  @override
  String get pinnedRidesHeading => 'पिन की हुई';

  @override
  String get longestRideStat => 'सबसे लंबी राइड';

  @override
  String get dayStreakStat => 'लगातार दिन';

  @override
  String pinLimitReached(int count) {
    return 'आप $count राइड तक पिन कर सकते हैं';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'पिन अपडेट नहीं हुए: $error';
  }

  @override
  String get sharedRidesHeading => 'शेयर की हुई राइड्स';

  @override
  String get noSharedRidesYet => 'अभी कोई शेयर की हुई राइड नहीं';

  @override
  String get notifications => 'नोटिफ़िकेशन';

  @override
  String get noNotificationsYet => 'अभी कोई नोटिफ़िकेशन नहीं';

  @override
  String couldntJoinRide(Object e) {
    return 'राइड से नहीं जुड़ सके: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · जुड़ने के लिए टैप करें';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · देखने के लिए टैप करें';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQ पर कोई भी';

  @override
  String get peopleWhoFollow =>
      'इसमें वे लोग भी आते हैं जो बाद में आपको फ़ॉलो करेंगे। फ़ॉलो करने के लिए आपकी मंज़ूरी नहीं लगती।';

  @override
  String get routeEndsHiddenNote =>
      'मैप आपकी राइड के शुरू और खत्म होने के आसपास का इलाका छिपा देता है, लेकिन यह इलाका अंदाज़न है, कोई सटीक सीमा नहीं।';

  @override
  String get ridersFollowEachOther =>
      'जो राइडर और आप एक-दूसरे को फ़ॉलो करते हैं';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'आप $maxRidePhotos फ़ोटो तक जोड़ सकते हैं। दूसरी जोड़ने के लिए एक हटाएँ।';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'एक राइड में सिर्फ़ $maxRidePhotos फ़ोटो — पहली $remaining रखी गईं।';
  }

  @override
  String get rideShared => 'राइड शेयर हो गई';

  @override
  String get savedWellPostIt => 'सेव हो गई — आपके ऑनलाइन आते ही पोस्ट कर देंगे';

  @override
  String failedShareRide(Object e) {
    return 'राइड शेयर नहीं हुई: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'राइड या बाइक की $maxRidePhotos फ़ोटो तक जोड़ें';
  }

  @override
  String get shareRide => 'राइड शेयर करें';

  @override
  String get saySomethingAboutThis => 'इस राइड के बारे में कुछ लिखें';

  @override
  String get sharePreviewLabel => 'ऐसी दिखेगी';

  @override
  String get photosOptional => 'फ़ोटो (वैकल्पिक)';

  @override
  String get whoCanSeeThis => 'इसे कौन देख सकता है';

  @override
  String get saveAsRoute => 'रूट के रूप में सेव करें';

  @override
  String get routeSavedMyRoutes => 'रूट \"मेरे रूट\" में सेव हो गया!';

  @override
  String failedPostComment(Object e) {
    return 'कमेंट पोस्ट नहीं हुआ: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'वोट नहीं हुआ: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'रूट सेव नहीं हो सका: $e';
  }

  @override
  String get rideDetails => 'राइड की जानकारी';

  @override
  String get rideNotFoundRemoved => 'राइड नहीं मिली या हटा दी गई है';

  @override
  String get reportRide => 'राइड रिपोर्ट करें';

  @override
  String get noGpsTrackAvailable => 'इस राइड का GPS ट्रैक उपलब्ध नहीं है';

  @override
  String get speedPerformanceDetails => 'स्पीड और परफ़ॉर्मेंस';

  @override
  String get maxSpeed => 'टॉप स्पीड';

  @override
  String get duration => 'समय';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount ट्रैक पॉइंट',
      one: '1 ट्रैक पॉइंट',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'शुरुआत: ';

  @override
  String get finishColon => 'अंत: ';

  @override
  String get ridePhotos => 'राइड की फ़ोटो';

  @override
  String get upvote => 'अपवोट';

  @override
  String get downvote => 'डाउनवोट';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments कमेंट',
      one: '1 कमेंट',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'अभी कोई कमेंट नहीं। पहला कमेंट आप करें!';

  @override
  String get addComment => 'कमेंट लिखें...';

  @override
  String get send => 'भेजें';

  @override
  String get searchRidersForums => 'राइडर और फ़ोरम खोजें';

  @override
  String get messages => 'मैसेज';

  @override
  String get feed => 'फ़ीड';

  @override
  String get forums => 'फ़ोरम';

  @override
  String get peopleTabLabel => 'राइडर्स';

  @override
  String get ridingNowSectionTitle => 'अभी राइड पर';

  @override
  String get searchRidersHint => 'नाम या @username से राइडर खोजें';

  @override
  String get notFollowingAnyoneYet =>
      'आप अभी किसी को फ़ॉलो नहीं कर रहे। राइडर ढूँढने के लिए ऊपर खोजें।';

  @override
  String nothingFoundTryUsername(Object query) {
    return '\"$query\" के लिए कुछ नहीं मिला।\nनाम, @username, ईमेल या फ़ोरम का नाम आज़माएँ।';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'राइडर नहीं खोज सके: $error';
  }

  @override
  String get noRidersMatchThat => 'ऐसा कोई राइडर नहीं मिला।';

  @override
  String couldntSearchForums(Object error) {
    return 'फ़ोरम नहीं खोज सके: $error';
  }

  @override
  String get noForumsMatchThat => 'ऐसा कोई फ़ोरम नहीं मिला।';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount फ़ॉलोअर',
      one: '1 फ़ॉलोअर',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount पोस्ट',
      one: '1 पोस्ट',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'आपके राइडर्स की ओर से अभी कुछ नहीं';

  @override
  String get noRidesYet => 'अभी कोई राइड नहीं';

  @override
  String get searchRidersAboveFollow =>
      'ऊपर राइडर खोजें और फ़ॉलो करें, फिर उनकी राइड्स यहाँ दिखेंगी।';

  @override
  String get shareRideFromIts =>
      'शुरुआत के लिए किसी राइड की समरी स्क्रीन से उसे शेयर करें।';

  @override
  String get tryAgain => 'फिर कोशिश करें';

  @override
  String get youreAllCaughtUp => 'आपने सब देख लिया';

  @override
  String get details => 'जानकारी';

  @override
  String get noCommentsYet => 'अभी कोई कमेंट नहीं';

  @override
  String get following => 'फ़ॉलोइंग';

  @override
  String get follow => 'फ़ॉलो करें';

  @override
  String get rideWithFriends => 'दोस्तों के साथ राइड';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends चुने';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return '$minGroupRideFriends–$maxGroupRideFriends राइडर चुनें। आपकी राइड तुरंत रिकॉर्ड होने लगेगी; वे अपने नोटिफ़िकेशन से जुड़ेंगे।';
  }

  @override
  String get usernameEmail => 'नाम, @username या ईमेल';

  @override
  String get startGroupRide => 'ग्रुप राइड शुरू करें';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount के साथ ग्रुप राइड शुरू करें';
  }

  @override
  String get searchByUsernameEmail => 'नाम, @username या ईमेल से खोजें';

  @override
  String get noRidersFound => 'कोई राइडर नहीं मिला';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName की ग्रुप राइड';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'ग्रुप राइड शुरू नहीं हो सकी: $e';
  }

  @override
  String get signCreateForum => 'फ़ोरम बनाने के लिए साइन इन करें।';

  @override
  String couldNotCreateForum(Object e) {
    return 'फ़ोरम नहीं बन सका: $e';
  }

  @override
  String get createForum => 'फ़ोरम बनाएँ';

  @override
  String get eGSundayBreakfast => 'जैसे संडे ब्रेकफ़ास्ट राइड';

  @override
  String get descriptionOptional => 'विवरण (वैकल्पिक)';

  @override
  String get whatsThisForumAbout => 'यह फ़ोरम किस बारे में है?';

  @override
  String get youllBeAbleModerate =>
      'आप यहाँ की पोस्ट मॉडरेट कर सकेंगे और दूसरे राइडर को मेंटेनर बना सकेंगे।';

  @override
  String get create => 'बनाएँ';

  @override
  String failedPostReply(Object e) {
    return 'जवाब पोस्ट नहीं हुआ: $e';
  }

  @override
  String get post => 'पोस्ट';

  @override
  String get postNotFound => 'पोस्ट नहीं मिली';

  @override
  String get noRepliesYetBe => 'अभी कोई जवाब नहीं — सबसे पहले आप मदद करें।';

  @override
  String get writeReply => 'जवाब लिखें...';

  @override
  String get forum => 'फ़ोरम';

  @override
  String get unfollow => 'अनफ़ॉलो करें';

  @override
  String get manageMaintainers => 'मेंटेनर मैनेज करें';

  @override
  String get newPost => 'नई पोस्ट';

  @override
  String get noPostsYet => 'अभी कोई पोस्ट नहीं';

  @override
  String get beFirstAskQuestion => 'सबसे पहले आप सवाल पूछें या कुछ शेयर करें।';

  @override
  String get title => 'टाइटल';

  @override
  String get titleRequired => 'टाइटल ज़रूरी है';

  @override
  String get whatsGoing => 'क्या चल रहा है?';

  @override
  String get saySomethingBeforePosting => 'पोस्ट करने से पहले कुछ लिखें';

  @override
  String get couldntRecordVoteCheck =>
      'आपका वोट दर्ज नहीं हुआ — इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get deletePostQuestion => 'पोस्ट डिलीट करें?';

  @override
  String get thisRemovesPostIts =>
      'इससे पोस्ट और उसके जवाब फ़ोरम से हट जाएँगे। इसे वापस नहीं लाया जा सकता।';

  @override
  String couldNotDelete(Object e) {
    return 'डिलीट नहीं हो सका: $e';
  }

  @override
  String get deletePost => 'पोस्ट डिलीट करें';

  @override
  String get reportPost => 'पोस्ट रिपोर्ट करें';

  @override
  String fromUser(Object displayName) {
    return '$displayName की ओर से';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'मेंटेनर अपडेट नहीं हुए: $e';
  }

  @override
  String get maintainers => 'मेंटेनर';

  @override
  String get maintainersCanDeletePosts =>
      'मेंटेनर इस फ़ोरम की पोस्ट और जवाब डिलीट कर सकते हैं।';

  @override
  String get noMaintainersYet => 'अभी कोई मेंटेनर नहीं।';

  @override
  String get remove => 'हटाएँ';

  @override
  String get addByRiderUid => 'राइडर UID से जोड़ें';

  @override
  String couldNotOpenForum(Object e) {
    return 'फ़ोरम नहीं खुल सका: $e';
  }

  @override
  String get yourBikes => 'आपकी बाइक्स';

  @override
  String get addBikeGarageSee =>
      'यहाँ अपनी बाइक का फ़ोरम देखने के लिए गैराज में बाइक जोड़ें।';

  @override
  String get riderForums => 'राइडर फ़ोरम';

  @override
  String get noRiderMadeForums =>
      'राइडर का बनाया कोई फ़ोरम अभी नहीं है। पहला आप बनाएँ।';

  @override
  String get findForum => 'फ़ोरम ढूँढें';

  @override
  String get searchBrandEG => 'ब्रांड खोजें, जैसे Yamaha';

  @override
  String get searchForums => 'फ़ोरम खोजें';

  @override
  String get brands => 'ब्रांड';

  @override
  String get topics => 'विषय';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount पोस्ट',
      one: '1 पोस्ट',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount फ़ॉलोअर',
      one: '1 फ़ॉलोअर',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'नोटिफ़िकेशन सेटिंग्स';

  @override
  String get newMessage => 'नया मैसेज';

  @override
  String get newMessageTitle => 'नया मैसेज';

  @override
  String get noMessagesYet => 'अभी कोई मैसेज नहीं';

  @override
  String get startConversation => 'बातचीत शुरू करें';

  @override
  String get loading => 'लोड हो रहा है...';

  @override
  String get sayHi => 'हाय बोलें!';

  @override
  String get searchRiderByUsername =>
      'नाम, @username या ईमेल से राइडर खोजें...';

  @override
  String noRidersFoundFor(Object text) {
    return '\"$text\" नाम का कोई राइडर नहीं मिला';
  }

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get chat => 'चैट';

  @override
  String get cantMessageThisRider => 'आप इस राइडर को मैसेज नहीं कर सकते';

  @override
  String get deletedRider => 'डिलीट हुआ राइडर';

  @override
  String get chatPeerDeleted => 'इस राइडर ने अपना अकाउंट डिलीट कर दिया है';

  @override
  String get messageDeleted => 'मैसेज डिलीट हो गया';

  @override
  String get messageHint => 'मैसेज...';

  @override
  String get spamMisleading => 'स्पैम या गुमराह करने वाला';

  @override
  String get harassmentBullying => 'परेशान करना या धमकाना';

  @override
  String get hateSpeech => 'नफ़रत भरी भाषा';

  @override
  String get inappropriateContent => 'आपत्तिजनक कंटेंट';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'रिपोर्ट भेज दी गई। हम इसे जल्द देखेंगे।';

  @override
  String failedSubmitReport(Object e) {
    return 'रिपोर्ट नहीं भेजी जा सकी: $e';
  }

  @override
  String get report => 'रिपोर्ट करें';

  @override
  String get whyReportingThis => 'आप इसे क्यों रिपोर्ट कर रहे हैं?';

  @override
  String get reportReviewPromise =>
      'हर रिपोर्ट को 24 घंटे के अंदर कोई इंसान पढ़ता है। जिस राइडर की रिपोर्ट करते हैं, उसे आपका नाम नहीं दिखाया जाता।';

  @override
  String get communityRules => 'कम्युनिटी के नियम';

  @override
  String get additionalDetailsOptional => 'और जानकारी (वैकल्पिक)';

  @override
  String get submitReport => 'रिपोर्ट भेजें';

  @override
  String get audiencePublic => 'सबके लिए';

  @override
  String get audienceFollowers => 'फ़ॉलोअर';

  @override
  String get audienceMutual => 'म्यूचुअल';

  @override
  String get selfHarm => 'खुद को नुकसान पहुँचाना';

  @override
  String get otherReason => 'कुछ और';

  @override
  String followMyRideLive(String url) {
    return 'मेरी राइड लाइव देखें: $url';
  }

  @override
  String get logServiceTitle => 'सर्विस लॉग करें';

  @override
  String get serviceType => 'सर्विस का प्रकार';

  @override
  String get whatDidService => 'किसकी सर्विस की? *';

  @override
  String get eGRadiatorFlush => 'जैसे रेडिएटर फ़्लश';

  @override
  String get nameService => 'सर्विस का नाम लिखें';

  @override
  String get odometerKm => 'ओडोमीटर (km) *';

  @override
  String get requiredField => 'ज़रूरी';

  @override
  String get invalidNumber => 'नंबर सही नहीं है';

  @override
  String get odometerSyncFailed =>
      'ओडोमीटर सिंक नहीं हो सका। दोबारा कोशिश करें।';

  @override
  String get visitSaveFailed =>
      'सर्विस विज़िट सेव नहीं हो सकी। दोबारा कोशिश करें।';

  @override
  String get costOptional => 'खर्च (वैकल्पिक)';

  @override
  String get notesOptional => 'नोट्स (वैकल्पिक)';

  @override
  String configuredSpec(Object specNote) {
    return 'सेट किया स्पेक: $specNote';
  }

  @override
  String get eGOctane95 => 'जैसे ऑक्टेन 95, 12L भरवाया, घर के पास वाला पंप...';

  @override
  String get eGUsedMotul => 'जैसे Motul 10W40 डाला...';

  @override
  String insertSpec(Object specNote) {
    return 'स्पेक डालें: $specNote';
  }

  @override
  String get saveServiceLog => 'सर्विस लॉग सेव करें';

  @override
  String get yourMotorcycle => 'आपकी मोटरसाइकिल';

  @override
  String get setupMaintenance => 'सर्विस सेट करें';

  @override
  String get editTrackedChecks => 'ट्रैक होने वाले चेक बदलें';

  @override
  String get skip => 'छोड़ें';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeName में क्या-क्या ट्रैक करना है?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'वे पार्ट्स चुनें जिन पर ThrottleIQ नज़र रखे। हम आपके ओडोमीटर से घिसाव का हिसाब लगाएँगे और सर्विस ड्यू होने से पहले बताएँगे।';

  @override
  String get recommended => 'सुझाए गए';

  @override
  String get selectAll => 'सब चुनें';

  @override
  String get clear => 'साफ़ करें';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount चेक ट्रैक करें';
  }

  @override
  String get savePreferences => 'पसंद सेव करें';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCount में से $activeInCategory एक्टिव';
  }

  @override
  String get noActiveBike => 'कोई एक्टिव बाइक नहीं';

  @override
  String get addMotorcycleGarageTrack =>
      'सर्विस ट्रैक करने के लिए गैराज में बाइक जोड़ें।';

  @override
  String get syncOdo => 'ओडो सिंक करें';

  @override
  String get customize => 'कस्टमाइज़';

  @override
  String get log => 'लॉग';

  @override
  String get resetServiceLog => 'सर्विस लॉग रीसेट करें';

  @override
  String get trackedChecks => 'ट्रैक हो रहे चेक';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount पर नज़र';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'सभी ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'ध्यान दें ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'ठीक ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'अभी कोई चेक ट्रैक नहीं हो रहा। चुनने के लिए ऊपर \"कस्टमाइज़\" पर टैप करें।';

  @override
  String get noChecksMatchingThis => 'इस फ़िल्टर में कोई चेक नहीं।';

  @override
  String get serviceHistory => 'सर्विस हिस्ट्री';

  @override
  String total(Object totalCost) {
    return 'कुल: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'अभी कोई सर्विस रिकॉर्ड नहीं।';

  @override
  String get whenServiceBikeLog =>
      'बाइक की सर्विस हो तो यहाँ लॉग करें, इंटरवल फिर से शुरू हो जाएगा।';

  @override
  String get switchBike => 'बाइक बदलें';

  @override
  String get switchAction => 'बदलें';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'तुरंत सर्विस कराने की सलाह है';

  @override
  String get upcomingScheduledMaintenance => 'आने वाली तय सर्विस';

  @override
  String get allSystemsNominal => 'सब कुछ बढ़िया';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'ट्रैक हो रहे सभी $total पार्ट्स ठीक हालत में';
  }

  @override
  String get dueSoonTitle => 'जल्द ड्यू';

  @override
  String get whatWouldLikeMaintain => 'किन चीज़ों की सर्विस ट्रैक करनी है?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'हर किसी को सब कुछ ट्रैक नहीं करना होता। $displayName के लिए जो ज़रूरी लगे वह चुनें, या इंटरवल बदलने और स्पेक जोड़ने के लिए टैप करें (ऑयल ब्रांड, टायर की तारीख/साइज़):';
  }

  @override
  String get essentials4 => 'सबसे ज़रूरी (4)';

  @override
  String get all8Items => 'सभी 8 आइटम';

  @override
  String get savingPreferences => 'पसंद सेव हो रही है...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'ट्रैकिंग शुरू करें ($enabledCount आइटम)';
  }

  @override
  String get seeAll20Checks => 'सभी 20+ चेक और एडवांस सेटअप देखें';

  @override
  String get dueSoon => 'जल्द ड्यू';

  @override
  String intervalEvery(Object imperial) {
    return 'हर $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'पिछली बार: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'पहले की कोई सर्विस दर्ज नहीं';

  @override
  String get edit => 'एडिट करें';

  @override
  String get deleteLog => 'लॉग डिलीट करें';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'क्या आप सच में यह $displayLabel रिकॉर्ड डिलीट करना चाहते हैं?';
  }

  @override
  String get trackDashboard => 'डैशबोर्ड पर ट्रैक करें';

  @override
  String get calculateWearMonitorInterval =>
      'घिसाव का हिसाब रखें और इंटरवल पर नज़र रखें';

  @override
  String get serviceInterval => 'सर्विस इंटरवल';

  @override
  String intervalDistanceKm(String unit) {
    return 'इंटरवल की दूरी ($unit)';
  }

  @override
  String get enterPositiveNumber => 'शून्य से बड़ा नंबर डालें';

  @override
  String get specificationsExtraInfo => 'स्पेक और बाकी जानकारी';

  @override
  String get optionalText => 'वैकल्पिक टेक्स्ट';

  @override
  String get specsOilGradeTyre => 'स्पेक (ऑयल ग्रेड, टायर साइज़ और तारीख...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'झट से देखने के लिए आपके सर्विस कार्ड पर दिखेगा।';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'ओडोमीटर $newKm $unit पर सिंक हो गया!';
  }

  @override
  String get syncOdometer => 'ओडोमीटर सिंक करें';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQ को $displayName से मिलाएँ';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'फ़ोन ट्रैकिंग के बिना बाइक चलाई? बाइक के मीटर की फ़ोटो लें या नीचे अभी की रीडिंग डालें।';

  @override
  String get scanningInstrumentCluster => 'मीटर स्कैन हो रहा है...';

  @override
  String get takePhoto => 'फ़ोटो लें';

  @override
  String get fromPhotos => 'फ़ोटो से चुनें';

  @override
  String get currentAppOdometer => 'ऐप में अभी का ओडोमीटर:';

  @override
  String get physicalInstrumentClusterReading =>
      'बाइक के मीटर की असली रीडिंग *';

  @override
  String get enterValidPositiveNumber => 'शून्य से बड़ा सही नंबर डालें';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit जुड़े (ऐप के बिना चली दूरी)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit घटे (शुरुआती रीडिंग ठीक की)';
  }

  @override
  String get confirmSyncOdometer => 'कन्फ़र्म करके ओडोमीटर सिंक करें';

  @override
  String get resetSelectedItems => 'चुने हुए आइटम रीसेट करें?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'इससे \"$label\" की सर्विस आज की तारीख और बाइक के अभी के ओडोमीटर पर लॉग होगी, और अगली ड्यू तारीख फिर से तय होगी। पुरानी हिस्ट्री बनी रहेगी।';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'इससे $selectedCount आइटम की सर्विस आज की तारीख और बाइक के अभी के ओडोमीटर पर लॉग होगी, और उनकी अगली ड्यू तारीख फिर से तय होगी। पुरानी हिस्ट्री बनी रहेगी।';
  }

  @override
  String get reset => 'रीसेट करें';

  @override
  String get n1ItemResetServiced => '1 आइटम रीसेट हुआ, सर्विस की तारीख आज।';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count आइटम रीसेट हुए, सर्विस की तारीख आज।';
  }

  @override
  String get resetServiceLogTitle => 'सर्विस लॉग रीसेट करें';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayName में अभी जिसकी सर्विस हुई, उस पर टिक करें';
  }

  @override
  String get selectedItemsLoggedAs =>
      'चुने हुए आइटम की सर्विस आज की तारीख और अभी के ओडोमीटर पर लॉग होती है, और उनकी ड्यू तारीख फिर से तय होती है। कुछ भी डिलीट नहीं होता।';

  @override
  String get noTrackedChecksYet =>
      'अभी कोई चेक ट्रैक नहीं हो रहा। पहले \"कस्टमाइज़\" में कुछ सेट करें।';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCount में से $selectedCount चुने';
  }

  @override
  String get selectItemsReset => 'रीसेट के लिए आइटम चुनें';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'पिछली बार $kmSinceService $unit पहले';
  }

  @override
  String get cropBikePhoto => 'बाइक की फ़ोटो क्रॉप करें';

  @override
  String get bikeAdded => 'बाइक जुड़ गई।';

  @override
  String get setServiceIntervals => 'सर्विस इंटरवल सेट करें';

  @override
  String get editBike => 'बाइक एडिट करें';

  @override
  String get addPhoto => 'फ़ोटो जोड़ें';

  @override
  String get crop => 'क्रॉप करें';

  @override
  String get replace => 'बदलें';

  @override
  String odometerReadingKm(String unit) {
    return 'ओडोमीटर रीडिंग ($unit)';
  }

  @override
  String get bikeColor => 'बाइक का रंग';

  @override
  String get saveChanges => 'बदलाव सेव करें';

  @override
  String get bikeNotFound => 'बाइक नहीं मिली';

  @override
  String archived(Object displayName) {
    return '$displayName (आर्काइव)';
  }

  @override
  String get discussThisBike => 'इस बाइक पर चर्चा करें';

  @override
  String get unarchiveBike => 'बाइक आर्काइव से निकालें';

  @override
  String get archiveDeleteBike => 'बाइक आर्काइव या डिलीट करें';

  @override
  String get totalDistance => 'कुल दूरी';

  @override
  String get totalRides => 'कुल राइड्स';

  @override
  String get odometer => 'ओडोमीटर';

  @override
  String get engine => 'इंजन';

  @override
  String get rideHistory => 'राइड हिस्ट्री';

  @override
  String get importGpxAction => 'GPX इंपोर्ट करें';

  @override
  String gpxImportedMessage(String distance) {
    return 'राइड इंपोर्ट हो गई: $distance। यह अब इस बाइक की दूरी में गिनी जाएगी।';
  }

  @override
  String get gpxImportTooLarge =>
      'यह फ़ाइल इंपोर्ट के लिए बहुत बड़ी है (ज़्यादा से ज़्यादा 10 MB या 100,000 पॉइंट)।';

  @override
  String get gpxImportNotGpx => 'यह GPX फ़ाइल नहीं है।';

  @override
  String get gpxImportNoTrack =>
      'इस GPX फ़ाइल में समय वाला कोई ट्रैक नहीं है जिसे इंपोर्ट किया जा सके।';

  @override
  String get gpxImportOverlapsRide =>
      'इस समय की एक राइड पहले से है, इसलिए यह इंपोर्ट नहीं हुई।';

  @override
  String get noRidesYetThis => 'इस बाइक की अभी कोई राइड नहीं';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName हटाएँ?';
  }

  @override
  String get archivingHidesThisBike =>
      'आर्काइव करने से यह बाइक आपके गैराज और बाइक चुनने वाली लिस्ट से छिप जाती है। 90 दिन बाद बाइक, उसकी सभी राइड्स और लॉग हमेशा के लिए डिलीट हो जाते हैं। तब तक आप इसे आर्काइव से निकाल सकते हैं।';

  @override
  String get deleteBikeAllIts => 'बाइक और उसकी सभी राइड्स डिलीट करें';

  @override
  String get archiveBikeKeepRides => 'बाइक आर्काइव करें (राइड्स रखें)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'यह बाइक आर्काइव नहीं हो सकी: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'यह बाइक डिलीट नहीं हो सकी: $e';
  }

  @override
  String get bikeBackGarage => 'बाइक गैराज में वापस आ गई';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'यह बाइक आर्काइव से नहीं निकल सकी: $e';
  }

  @override
  String get deleteBikeQuestion => 'बाइक और उसकी सभी राइड्स डिलीट करें?';

  @override
  String get usingDefaultServiceIntervals =>
      'डिफ़ॉल्ट सर्विस इंटरवल चल रहे हैं';

  @override
  String get serviceMaintenance => 'सर्विस और मेंटेनेंस';

  @override
  String nextSummary(Object summary) {
    return 'अगला: $summary';
  }

  @override
  String get intervals => 'इंटरवल';

  @override
  String get viewAll => 'सब देखें';

  @override
  String get yourBikesTitle => 'आपकी बाइक्स';

  @override
  String get viewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get myPlaces => 'मेरी जगहें';

  @override
  String get noBikesYet => 'अभी कोई बाइक नहीं';

  @override
  String get addFirstBikeGet => 'शुरू करने के लिए अपनी पहली बाइक जोड़ें';

  @override
  String get setActive => 'एक्टिव करें';

  @override
  String get totalLower => 'कुल';

  @override
  String get ridesLower => 'राइड्स';

  @override
  String get lastRide => 'पिछली राइड';

  @override
  String archivedBikes(Object bikesCount) {
    return 'आर्काइव की हुई बाइक्स ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount राइड्स · $totalDistanceM';
  }

  @override
  String get unarchive => 'आर्काइव से निकालें';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'हाइबरनेट की हुई बाइक्स ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'रिमाइंडर रुके हुए हैं';

  @override
  String get hibernatedRemindersPausedLong =>
      'हाइबरनेट है: सर्विस रिमाइंडर रुके हुए हैं। क्या ड्यू है, यह देखने के लिए बाइक को जगाएँ; समय वाले चेक वहीं से चलेंगे जहाँ रुके थे।';

  @override
  String get wakeBike => 'जगाएँ';

  @override
  String get hibernateBike => 'हाइबरनेट करें';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (हाइबरनेट)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName को हाइबरनेट करें?';
  }

  @override
  String get hibernateBikeBody =>
      'उस बाइक के लिए जो कुछ समय खड़ी रहेगी, जैसे रीबिल्ड के दौरान। कुछ भी डिलीट नहीं होता: राइड्स, स्टोरी, लॉग और फ़ोटो बने रहते हैं। बाइक गैराज की लिस्ट और बाइक चुनने वाली लिस्ट से हट जाती है, और उसके सभी सर्विस रिमाइंडर रुक जाते हैं। गैराज में सबसे नीचे \"हाइबरनेट की हुई बाइक्स\" से उसे कभी भी जगाएँ; समय वाले चेक वहीं से चलेंगे जहाँ रुके थे।';

  @override
  String get bikeHibernatedSnack => 'बाइक हाइबरनेट हो गई। रिमाइंडर रुक गए।';

  @override
  String get myFollowers => 'मेरे फ़ॉलोअर';

  @override
  String get onlyMe => 'सिर्फ़ मैं';

  @override
  String get blockedUsers => 'ब्लॉक किए गए यूज़र';

  @override
  String get noBlockedUsers => 'कोई ब्लॉक किया यूज़र नहीं';

  @override
  String get errorLoadingUser => 'यूज़र लोड नहीं हुआ';

  @override
  String get unknownUser => 'अनजान यूज़र';

  @override
  String get unblock => 'अनब्लॉक करें';

  @override
  String couldNotSaveProfile(Object e) {
    return 'प्रोफ़ाइल सेव नहीं हो सकी: $e';
  }

  @override
  String get editProfile => 'प्रोफ़ाइल एडिट करें';

  @override
  String get displayName => 'दिखने वाला नाम';

  @override
  String get nickname => 'निकनेम';

  @override
  String get shownCardsFeed => 'कार्ड और फ़ीड पर दिखेगा';

  @override
  String get usernameField => 'यूज़रनेम';

  @override
  String get n320LettersNumbers => '3-20 अक्षर, नंबर या अंडरस्कोर';

  @override
  String get bio => 'बायो';

  @override
  String get whoCanSeeProfile => 'मेरी प्रोफ़ाइल कौन देख सकता है';

  @override
  String get everyone => 'सभी';

  @override
  String get mutuals => 'म्यूचुअल';

  @override
  String get whoCanSeeBikes => 'मेरी बाइक्स कौन देख सकता है';

  @override
  String get garageProfileSeparateFrom =>
      'आपकी प्रोफ़ाइल पर दिखने वाला गैराज। प्रोफ़ाइल कौन देख सकता है, यह उससे अलग है।';

  @override
  String get tellRidersAboutYourself => 'राइडर्स को अपने बारे में बताएँ';

  @override
  String get goodBioGetsMore => 'अच्छे बायो से ज़्यादा फ़ॉलोअर मिलते हैं।';

  @override
  String get eGFzS =>
      'जैसे \"दिल्ली से FZ-S राइडर। वीकेंड पर टूरिंग। चाय और मोड़।\"';

  @override
  String get saveBio => 'बायो सेव करें';

  @override
  String get privacySafety => 'प्राइवेसी और सेफ़्टी';

  @override
  String get manageAccountsHaveBlocked => 'ब्लॉक किए गए अकाउंट मैनेज करें';

  @override
  String get seeDemoFeatureTour => 'डेमो और फ़ीचर टूर देखें';

  @override
  String get replayInteractiveFeatureGuides =>
      'इंटरैक्टिव फ़ीचर गाइड और सेफ़्टी की जानकारी दोबारा देखें';

  @override
  String get sendBugReport => 'बग रिपोर्ट भेजें';

  @override
  String get somethingBrokenLetTeam => 'कुछ खराब है? टीम को बताएँ';

  @override
  String get deleteAccount => 'अकाउंट डिलीट करें';

  @override
  String get deleteAccountQuestion => 'अकाउंट डिलीट करें?';

  @override
  String get thisActionIrreversibleAll =>
      'इसे वापस नहीं लाया जा सकता। आपका साइन-इन और इस फ़ोन में सेव सब कुछ अभी डिलीट हो जाएगा। आपका क्लाउड डेटा (प्रोफ़ाइल, राइड्स और GPS ट्रैक, बाइक्स, इमरजेंसी कॉन्टैक्ट, पोस्ट और मैसेज) आपके अनुरोध के 30 दिन के अंदर मैन्युअली डिलीट किया जाता है। अनुरोध के लिए, जिस ईमेल से साइन अप किया था उसी से hello@blankframe.tech पर ईमेल करें।';

  @override
  String get deletePermanently => 'हमेशा के लिए डिलीट करें';

  @override
  String get deletingAccount => 'अकाउंट डिलीट हो रहा है...';

  @override
  String errorDeletingAccount(Object e) {
    return 'अकाउंट डिलीट करने में गड़बड़ी: $e';
  }

  @override
  String get syncIssues => 'सिंक की दिक्कतें';

  @override
  String get n1UpdateCouldntBe => '1 अपडेट नहीं भेजा जा सका';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count अपडेट नहीं भेजे जा सके';
  }

  @override
  String get rideShare => 'राइड शेयर';

  @override
  String get endingLiveShare => 'लाइव शेयर बंद करना';

  @override
  String get maintenanceLog => 'सर्विस लॉग';

  @override
  String get cloudUpdate => 'क्लाउड अपडेट';

  @override
  String get everythingSynced => 'सब कुछ सिंक है';

  @override
  String get synced => 'सिंक हो गया';

  @override
  String get couldntSyncYetWell =>
      'अभी सिंक नहीं हो सका। हम बैकग्राउंड में कोशिश करते रहेंगे।';

  @override
  String get discardThisUpdate => 'यह अपडेट हटा दें?';

  @override
  String get itWontBeSent => 'यह नहीं भेजा जाएगा। इसे वापस नहीं लाया जा सकता।';

  @override
  String get signViewProfile => 'अपनी प्रोफ़ाइल देखने के लिए साइन इन करें';

  @override
  String get userBlocked => 'यूज़र ब्लॉक हो गया';

  @override
  String get reportUser => 'यूज़र को रिपोर्ट करें';

  @override
  String get blockUser => 'यूज़र को ब्लॉक करें';

  @override
  String couldntBlockRider(String error) {
    return 'इस राइडर को ब्लॉक नहीं कर सके: $error';
  }

  @override
  String get publicLiveLinkTitle => 'पासवर्ड वाला लिंक (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'हर राइड /r/@username पर शेयर होती है, और आपकी पिछली राइड जहाँ खत्म हुई थी वह जगह वहाँ बनी रहती है (फ़ोन गिर जाए तो काम आती है)। इसे सिर्फ़ वही लोग खोल सकते हैं जिनके पास आपका पासवर्ड है। यह शुरू में बंद रहता है। राइड के दौरान \"शेयर करें\" बटन से अब भी सिर्फ़ उसी राइड का लिंक बनता है।';

  @override
  String get publicLiveLinkPasswordTitle => 'लिंक का पासवर्ड';

  @override
  String get publicLiveLinkPasswordBody =>
      'आपका लिंक खोलने वाले को यह पासवर्ड डालना होगा। कम से कम 12 कैरेक्टर रखें और सिर्फ़ भरोसे वाले लोगों को बताएँ। नया पासवर्ड डालने पर पुराना बंद हो जाता है। लाइव राइड आपकी अगली राइड से दिखेगी।';

  @override
  String get publicLiveLinkPasswordTooShort => 'कम से कम 12 कैरेक्टर डालें।';

  @override
  String get publicLiveLinkChangePassword => 'पासवर्ड बदलें';

  @override
  String get publicLiveLinkSave => 'सेव करें';

  @override
  String get audienceAnyFollower => 'जो भी आपको फ़ॉलो करता है';

  @override
  String get tapEditFinishSetting =>
      'प्रोफ़ाइल पूरी करने के लिए \"एडिट करें\" पर टैप करें';

  @override
  String get riderNotFound => 'राइडर नहीं मिला';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAt से हमारे साथ';
  }

  @override
  String get followersLabel => 'फ़ॉलोअर';

  @override
  String get followingLabel => 'फ़ॉलोइंग';

  @override
  String get message => 'मैसेज करें';

  @override
  String get totalDistanceLower => 'कुल दूरी';

  @override
  String get ridesLogged => 'राइड्स लॉग हुईं';

  @override
  String get badges => 'बैज';

  @override
  String get noBadgesEarnedYet => 'अभी कोई बैज नहीं मिला';

  @override
  String get myGarageLower => 'मेरा गैराज';

  @override
  String get garage => 'गैराज';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'मेरी बाइक्स कौन देख सकता है — इसे \"एडिट करें\" में बदलें';

  @override
  String get thisProfilePrivate => 'यह प्रोफ़ाइल प्राइवेट है';

  @override
  String get youreOffline => 'आप ऑफ़लाइन हैं';

  @override
  String get couldntLoadProfile => 'प्रोफ़ाइल लोड नहीं हुई';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम रीसेट करें',
      one: '1 आइटम रीसेट करें',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides राइड्स',
      one: '1 राइड',
    );
    return 'इससे $_temp0, उनके रूट और इस बाइक का सर्विस लॉग इस फ़ोन और क्लाउड दोनों से हमेशा के लिए डिलीट हो जाएँगे। कन्फ़र्म करने के लिए \"$expected\" टाइप करें।';
  }

  @override
  String get svcTypeOilChange => 'ऑयल चेंज';

  @override
  String get svcTypeAirFilter => 'एयर फ़िल्टर';

  @override
  String get svcTypeChain => 'चेन लुब्रिकेशन';

  @override
  String get svcTypeTire => 'टायर चेक';

  @override
  String get svcTypeRadiatorCoolant => 'रेडिएटर / कूलेंट';

  @override
  String get svcTypeFrontDiscPads => 'आगे के डिस्क पैड';

  @override
  String get svcTypeRearDrumPads => 'पीछे के ड्रम पैड';

  @override
  String get svcTypeBrakeFluid => 'ब्रेक फ़्लूइड';

  @override
  String get svcTypeSparkPlug => 'स्पार्क प्लग';

  @override
  String get svcTypeBattery => 'बैटरी';

  @override
  String get svcTypeValveClearance => 'वाल्व क्लियरेंस';

  @override
  String get svcTypeClutchCable => 'क्लच केबल';

  @override
  String get svcTypeSuspension => 'सस्पेंशन';

  @override
  String get svcTypeOilFilter => 'ऑयल फ़िल्टर';

  @override
  String get svcTypeChainTension => 'चेन का ढीलापन और टेंशन';

  @override
  String get svcTypeBrakeRotors => 'ब्रेक रोटर / डिस्क';

  @override
  String get svcTypeForkSeals => 'फ़ोर्क ऑयल और सील';

  @override
  String get svcTypeWheelBearings => 'व्हील बेयरिंग';

  @override
  String get svcTypeDriveBelt => 'ड्राइव बेल्ट';

  @override
  String get svcTypeThrottleCables => 'थ्रॉटल और केबल';

  @override
  String get svcTypeFuel => 'पेट्रोल';

  @override
  String get svcTypeCustom => 'कस्टम';

  @override
  String get svcDescOilChange => 'पुराना इंजन ऑयल निकालकर नया डालें।';

  @override
  String get svcDescOilFilter => 'ऑयल फ़िल्टर बदलें, ताकि गंदगी जमा न हो।';

  @override
  String get svcDescAirFilter =>
      'हवा सही आती रहे, इसके लिए एयर फ़िल्टर साफ़ करें या बदलें।';

  @override
  String get svcDescChain => 'चेन की गंदगी साफ़ करें और चेन लुब लगाएँ।';

  @override
  String get svcDescChainTension =>
      'चेन का ढीलापन देखें और पिछला एक्सल सीध में करें।';

  @override
  String get svcDescTire =>
      'टायर की हवा, ट्रेड का घिसाव और रबर की दरारें देखें।';

  @override
  String get svcDescRadiatorCoolant => 'रेडिएटर का कूलेंट निकालकर नया भरें।';

  @override
  String get svcDescFrontDiscPads => 'आगे के ब्रेक पैड की मोटाई देखें।';

  @override
  String get svcDescRearDrumPads =>
      'पीछे के ब्रेक पैड या ड्रम ब्रेक के शू देखें।';

  @override
  String get svcDescBrakeFluid =>
      'ब्रेक ब्लीड करें और नया DOT ब्रेक फ़्लूइड भरें।';

  @override
  String get svcDescSparkPlug =>
      'इलेक्ट्रोड का गैप देखें या स्पार्क प्लग बदलें।';

  @override
  String get svcDescBattery => 'टर्मिनल वोल्टेज, कनेक्शन और चार्ज देखें।';

  @override
  String get svcDescValveClearance =>
      'इनटेक / एग्ज़ॉस्ट वाल्व का क्लियरेंस नापें और सेट करें।';

  @override
  String get svcDescClutchCable =>
      'लीवर का फ़्री-प्ले देखें और क्लच केबल को लुब करें।';

  @override
  String get svcDescThrottleCables =>
      'थ्रॉटल का प्ले और वापस लौटना देखें, केबल को लुब करें।';

  @override
  String get svcDescSuspension =>
      'पिछले शॉक की डैम्पिंग और लिंकेज के बुश देखें।';

  @override
  String get svcDescForkSeals =>
      'आगे के फ़ोर्क की सील से ऑयल का रिसाव देखें और फ़ोर्क ऑयल बदलें।';

  @override
  String get svcDescBrakeRotors =>
      'ब्रेक डिस्क की मोटाई नापें और देखें कि टेढ़ी तो नहीं।';

  @override
  String get svcDescWheelBearings =>
      'आगे-पीछे के व्हील बेयरिंग में प्ले या खुरदुरापन देखें।';

  @override
  String get svcDescDriveBelt => 'बेल्ट का ढीलापन, दाँते और टेंशन देखें।';

  @override
  String get svcDescFuel =>
      'पेट्रोल भरवाना, टैंक की रेंज और पेट्रोल का प्रकार ट्रैक करें।';

  @override
  String get svcDescCustom => 'राइडर का अपना बनाया सर्विस चेक।';

  @override
  String get maintCatEngine => 'इंजन और फ़्लूइड';

  @override
  String get maintCatDrivetrain => 'ड्राइव और कंट्रोल';

  @override
  String get maintCatBraking => 'ब्रेक सिस्टम';

  @override
  String get maintCatChassisElectrical => 'चेसिस और इलेक्ट्रिकल';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km ओवरड्यू';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · $km km में ड्यू';
  }

  @override
  String get noReviewsYet => 'अभी कोई रिव्यू नहीं';

  @override
  String get pickLocationMapFirst => 'पहले मैप पर लोकेशन चुनें।';

  @override
  String get takeAPhoto => 'फ़ोटो लें';

  @override
  String get chooseFromGallery => 'गैलरी से चुनें';

  @override
  String get couldNotOpenCamera => 'कैमरा या गैलरी नहीं खुल सकी।';

  @override
  String get couldntLookThatSpot =>
      'उस जगह का पता नहीं मिल सका — आप खुद लिख दें।';

  @override
  String get photoDidntUploadSaving =>
      'फ़ोटो अपलोड नहीं हुई — जगह बिना फ़ोटो के सेव हो रही है।';

  @override
  String couldNotAddPlace(Object e) {
    return 'जगह नहीं जुड़ सकी: $e';
  }

  @override
  String get addPhotoOptional => 'फ़ोटो जोड़ें (वैकल्पिक)';

  @override
  String get shopfrontPictureMakesThis =>
      'दुकान के सामने की फ़ोटो से जगह पहचानना आसान होता है';

  @override
  String get couldntLoadThatPhoto => 'वह फ़ोटो लोड नहीं हुई';

  @override
  String get replacePhoto => 'फ़ोटो बदलें';

  @override
  String get removePhoto => 'फ़ोटो हटाएँ';

  @override
  String get addPlace => 'जगह जोड़ें';

  @override
  String get location => 'लोकेशन';

  @override
  String get category => 'कैटेगरी';

  @override
  String get nameStar => 'नाम *';

  @override
  String get eGRahmanMotors => 'जैसे शर्मा मोटर्स';

  @override
  String get addressOptional => 'पता (वैकल्पिक)';

  @override
  String get eGBesideOmuk => 'जैसे सरकारी स्कूल के बगल में, सेक्टर 10';

  @override
  String get writeItWayYoud =>
      'वैसे लिखें जैसे दोस्त को रास्ता बताते हैं — औपचारिक पता नहीं, आसपास की पहचान। \"सरकारी स्कूल के बगल में\" या \"सेक्टर 10 के गोल चक्कर के ठीक बाद\" यहाँ ज़्यादा काम आता है।';

  @override
  String get lookingUp => 'खोज रहे हैं…';

  @override
  String get usePinsArea => 'पिन का इलाका लें';

  @override
  String get phoneOptional => 'फ़ोन (वैकल्पिक)';

  @override
  String get hoursOptional => 'समय (वैकल्पिक)';

  @override
  String get eG9am9pm => 'जैसे सुबह 9 - रात 9, या 24/7';

  @override
  String get haventAddedAnyPlaces => 'आपने अभी कोई जगह नहीं जोड़ी';

  @override
  String verified(Object displayName) {
    return '$displayName · वेरिफ़ाइड';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'आप इस जगह का रिव्यू पहले ही दे चुके हैं।';

  @override
  String couldNotSubmitReview(Object e) {
    return 'रिव्यू सबमिट नहीं हुआ: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'फ़ोटो अपलोड नहीं हुईं ($e)। आपका रिव्यू सुरक्षित है — फिर कोशिश के लिए \"रिव्यू सबमिट करें\" पर टैप करें।';
  }

  @override
  String get place => 'जगह';

  @override
  String get placeNotFound => 'जगह नहीं मिली';

  @override
  String get addReview => 'अपना रिव्यू दें';

  @override
  String get rateThisPlace => 'इस जगह को रेट करें';

  @override
  String get shareExperience => 'अपना अनुभव बताएँ...';

  @override
  String get submitReview => 'रिव्यू सबमिट करें';

  @override
  String get reviews => 'रिव्यू';

  @override
  String get noReviewsYetBe => 'अभी कोई रिव्यू नहीं — पहला आप दें!';

  @override
  String get officialPoint => 'आधिकारिक जगह';

  @override
  String get n00Reviews => '★ 0 (0 रिव्यू)';

  @override
  String get couldntOpenMapsApp => 'रास्ता देखने के लिए मैप ऐप नहीं खुल सका';

  @override
  String get couldntOpenDialler => 'डायलर नहीं खुल सका';

  @override
  String get call => 'कॉल करें';

  @override
  String get youLabel => 'आप';

  @override
  String get recordThisRideThrottleiq => 'यह राइड ThrottleIQ में रिकॉर्ड करें?';

  @override
  String get mapsAppGivesDirections =>
      'रास्ता आपका मैप ऐप बताएगा। साथ-साथ ThrottleIQ बैकग्राउंड में ट्रिप लॉग कर सकता है।';

  @override
  String get recordGo => 'रिकॉर्ड करके चलें';

  @override
  String get justDirections => 'सिर्फ़ रास्ता';

  @override
  String get dontAskAgain => 'दोबारा न पूछें';

  @override
  String get noNewPlacesFound => 'आसपास कोई नई जगह नहीं मिली';

  @override
  String couldNotImportNearby(Object e) {
    return 'आसपास की जगहें इंपोर्ट नहीं हुईं: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'OpenStreetMap से आसपास की जगहें इंपोर्ट करें';

  @override
  String get allFilter => 'सभी';

  @override
  String get browseRoutes => 'रूट देखें →';

  @override
  String get openSettings => 'सेटिंग्स खोलें';

  @override
  String get placesCommunityNote =>
      'यह मैप आप जैसे राइडर ही बनाते हैं। आपके आसपास जितने राइडर जगहें जोड़ेंगे, यह उतना बेहतर होगा। कोई अच्छा गैराज जानते हैं? जोड़ दीजिए।';

  @override
  String get inviteFriendsNote =>
      'दोस्तों के साथ राइड का मज़ा ही अलग है। जिनके साथ चलाते हैं, उन्हें बुलाइए।';

  @override
  String inviteFriendsMessage(String url) {
    return 'मेरी राइड ThrottleIQ में रिकॉर्ड होती हैं। डाउनलोड करें और साथ चलें: $url';
  }

  @override
  String get noPlacesNearbyYet => 'आसपास अभी कोई जगह नहीं';

  @override
  String get addGarageFuelPump =>
      'दूसरे राइडर की मदद के लिए गैराज, पेट्रोल पंप, पार्ट्स की दुकान या बाइकर कैफ़े जोड़ें।';

  @override
  String get addPlaceLower => 'जगह जोड़ें';

  @override
  String get placesHubTabPlaces => 'जगहें';

  @override
  String get placesHubTabRoutes => 'रूट';

  @override
  String get placesHubTabSaved => 'सेव की हुई';

  @override
  String get placesSearchHint => 'पंप, गैराज, बाइकर कैफ़े खोजें…';

  @override
  String get placesClearSearch => 'खोज साफ़ करें';

  @override
  String get placesFiltersTooltip => 'फ़िल्टर';

  @override
  String get placesMapView => 'मैप';

  @override
  String get placesFullMap => 'फ़ुलस्क्रीन मैप';

  @override
  String get placesExitFullMap => 'फ़ुलस्क्रीन से बाहर आएँ';

  @override
  String get placesListView => 'लिस्ट';

  @override
  String get placesLocateMe => 'मेरी लोकेशन पर लाएँ';

  @override
  String get placesRadiusLabel => 'कितनी दूर तक खोजें';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'क्रम';

  @override
  String get placesSortDistance => 'सबसे पास';

  @override
  String get placesSortRating => 'टॉप रेटिंग';

  @override
  String get placesVerifiedOnly => 'सिर्फ़ वेरिफ़ाइड जगहें';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQ टीम की जाँची हुई';

  @override
  String get placesFeaturesLabel => 'सुविधाएँ';

  @override
  String get placesFiltersReset => 'रीसेट करें';

  @override
  String get placesNoMatches => 'कोई जगह मेल नहीं खाती';

  @override
  String get placesNoMatchesHint =>
      'दूरी बढ़ाएँ, दूसरी कैटेगरी चुनें या फ़िल्टर कम करें।';

  @override
  String get placesClearFilters => 'फ़िल्टर हटाएँ';

  @override
  String placesWidenRadius(String km) {
    return '$km km तक खोजें';
  }

  @override
  String get placesSearchWider => 'और दूर खोजें';

  @override
  String placesSearchingWider(String km) {
    return 'और दूर खोज रहे हैं: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km के अंदर कुछ नहीं।';
  }

  @override
  String get placesWideSearchCapped =>
      'और दूर खोजने की लिमिट फ़िलहाल पूरी हो गई। सिर्फ़ आसपास की जगहें दिख रही हैं; बाद में फिर कोशिश करें।';

  @override
  String get placesWideSearchCoolDown =>
      'और दूर खोजने से पहले कुछ सेकंड रुकें।';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQ अपनी रोज़ की सर्वर लिमिट से ऊपर है, इसलिए और दूर की खोज अभी बंद है।';

  @override
  String get placesWideSearchFailed =>
      'और दूर नहीं खोज सके। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get placeTagOpen24h => '24/7 खुला';

  @override
  String get placeTagOctane95 => 'ऑक्टेन 95';

  @override
  String get placeTagDigitalPayment => 'डिजिटल पेमेंट';

  @override
  String get placeTagEfiDiagnostics => 'EFI डायग्नोस्टिक्स';

  @override
  String get placeTagPunctureRepair => 'पंचर रिपेयर';

  @override
  String get placeTagPaddockStand => 'पैडॉक स्टैंड';

  @override
  String get placeTagGenuineParts => 'असली पार्ट्स';

  @override
  String get placeTagBikeParking => 'बाइक पार्किंग';

  @override
  String get placeTagRestrooms => 'टॉयलेट';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes मिनट';
  }

  @override
  String get placeVerifiedBadge => 'वेरिफ़ाइड';

  @override
  String get placeRiderApproved => 'राइडर्स की पसंद';

  @override
  String get placeRiderApprovedHint =>
      'कम से कम 5 ThrottleIQ राइडर्स से 4.5★ या ज़्यादा रेटिंग';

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
      one: '1 राइडर',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'सेव करें';

  @override
  String get placeSavedLabel => 'सेव है';

  @override
  String get placeSavedSnack =>
      'सेव हो गई — \"सेव की हुई\" टैब में मिलेगी, ऑफ़लाइन भी';

  @override
  String get placeUnsavedSnack => 'सेव की हुई जगहों से हटा दी गई';

  @override
  String get placeSaveFailed => 'सेव की हुई जगहें अपडेट नहीं हुईं';

  @override
  String radarWithin(String km) {
    return '$km km के अंदर';
  }

  @override
  String get placesScanOsmTitle => 'यहाँ मैप पर अभी कुछ नहीं';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ इस इलाके के पेट्रोल पंप, गैराज और पार्ट्स की दुकानें OpenStreetMap से ला सकता है, जो लोगों का बनाया मुफ़्त मैप है। यह सिर्फ़ आपके टैप करने पर चलता है और कोई जगह दो बार नहीं जोड़ता।';

  @override
  String get placesScanOsm => 'OpenStreetMap स्कैन करें';

  @override
  String get placesScanning => 'स्कैन हो रहा है…';

  @override
  String get placesOsmDialogTitle => 'OpenStreetMap से इंपोर्ट करें?';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km के अंदर के वे पेट्रोल पंप, गैराज और पार्ट्स की दुकानें जोड़ता है जो OpenStreetMap में हैं पर ThrottleIQ में अभी नहीं। जो जगहें यहाँ पहले से हैं, वे दोबारा नहीं जुड़तीं।';
  }

  @override
  String get placesOsmImportAction => 'इंपोर्ट करें';

  @override
  String get placesMoreActions => 'और';

  @override
  String get placesAddedByMe => 'मेरी जोड़ी जगहें';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ आपकी लोकेशन नहीं देख सकता';

  @override
  String get placesAllowLocation => 'लोकेशन की अनुमति दें';

  @override
  String get placesGpsOffTitle => 'GPS बंद है';

  @override
  String get placesOfflineTitle => 'आप ऑफ़लाइन हैं';

  @override
  String get placesOfflineBody =>
      'आसपास की जगहों के लिए इंटरनेट चाहिए। आपकी सेव की हुई जगहें ऑफ़लाइन भी चलती हैं।';

  @override
  String get placesOpenSaved => 'सेव की हुई जगहें खोलें';

  @override
  String get savedPlacesEmptyTitle => 'अभी कोई सेव की हुई जगह नहीं';

  @override
  String get savedPlacesEmptyBody =>
      'किसी जगह को यहाँ रखने के लिए उसके बुकमार्क पर टैप करें। सेव की हुई जगहें बिना नेटवर्क भी चलती हैं।';

  @override
  String get savedPlacesContributedBody =>
      'दूसरे राइडर के लिए आपने जो जगहें जोड़ी हैं, उन्हें देखें और मैनेज करें।';

  @override
  String get addPlaceFeaturesLabel => 'सुविधाएँ (वैकल्पिक)';

  @override
  String get addPlaceFeaturesHint => 'अगले राइडर को क्या जानकर अच्छा लगेगा?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जगहें',
      one: '1 जगह',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'कौन देख सकता है, यह अपडेट नहीं हुआ: $e';
  }

  @override
  String get deleteRouteQuestion => 'रूट डिलीट करें?';

  @override
  String get thisRemovesSavedRoute =>
      'इससे सेव किया रूट हट जाएगा। जिस राइड से यह बना था, उस पर असर नहीं पड़ेगा।';

  @override
  String get deleteRouteTitle => 'रूट डिलीट करें';

  @override
  String get routeNotFound => 'रूट नहीं मिला';

  @override
  String get turns => 'मोड़';

  @override
  String get ridden => 'राइड हुई';

  @override
  String get privateLabel => 'प्राइवेट';

  @override
  String get anyRiderCanFind => 'कोई भी राइडर यह रूट ढूँढकर चला सकता है';

  @override
  String get onlyCanSeeThis => 'यह रूट सिर्फ़ आप देख सकते हैं';

  @override
  String get startNavigation => 'नेविगेशन शुरू करें';

  @override
  String get turnByTurn => 'टर्न-बाय-टर्न';

  @override
  String get derivedFromRecordedTrack =>
      'रिकॉर्ड किए गए ट्रैक से निकाला गया — दूरियाँ रूट के हिसाब से हैं।';

  @override
  String get sharedByAnotherRider => 'दूसरे राइडर ने शेयर किया';

  @override
  String sharedBy(Object value) {
    return '$value ने शेयर किया';
  }

  @override
  String get canRideItBut =>
      'आप इस पर राइड कर सकते हैं, लेकिन इसे बदल या डिलीट सिर्फ़ इसका मालिक कर सकता है।';

  @override
  String get locationPermissionOffSo =>
      'लोकेशन की अनुमति बंद है, इसलिए मोड़ ट्रैक नहीं हो सकते। नेविगेशन के लिए इसे सेटिंग्स में चालू करें।';

  @override
  String get locationServicesOffTurn =>
      'लोकेशन सर्विस बंद है। नेविगेशन के लिए इसे चालू करें।';

  @override
  String get thisRouteHasNo =>
      'इस रूट में फ़ॉलो करने के लिए कोई ट्रैक नहीं है।';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'रूट से बाहर — लाइन से $distanceM दूर';
  }

  @override
  String get remaining => 'बाकी';

  @override
  String get eta => 'पहुँचने में';

  @override
  String get end => 'खत्म करें';

  @override
  String get etaUnderAMinute => '<1 मिनट';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes मिनट';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance में';
  }

  @override
  String get navArrivedStillRecording => 'आप पहुँच गए — रिकॉर्डिंग अभी चालू है';

  @override
  String get navGuidanceStoppedStillRecording =>
      'गाइडेंस बंद है। आपकी राइड अभी रिकॉर्ड हो रही है।';

  @override
  String get navStopGuidance => 'गाइडेंस बंद करें';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns मोड़';
  }

  @override
  String get navRecordsRideExplainer =>
      'इस रूट को फ़ॉलो करने पर राइड रिकॉर्ड होती है, बिल्कुल \"रिकॉर्ड\" बटन की तरह।';

  @override
  String get navAttachExplainer =>
      'जो राइड अभी रिकॉर्ड हो रही है, गाइडेंस उसी में जुड़ जाएगी।';

  @override
  String get navStartRideAndGuide => 'राइड शुरू करें और रास्ता बताएँ';

  @override
  String get navGuideOnThisRide => 'इस राइड में रास्ता बताएँ';

  @override
  String followedRoutePill(Object name) {
    return '$name फ़ॉलो किया';
  }

  @override
  String get routes => 'रूट';

  @override
  String get myRoutes => 'मेरे रूट';

  @override
  String get discover => 'नए रूट';

  @override
  String get noSavedRoutesYet => 'अभी कोई सेव किया रूट नहीं';

  @override
  String get noPublicRoutesYet => 'अभी कोई पब्लिक रूट नहीं';

  @override
  String get finishRideThenTap =>
      'राइड खत्म करें, फिर शेयर स्क्रीन पर \"रूट के रूप में सेव करें\" पर टैप करें।';

  @override
  String get publicRoutesOtherRiders =>
      'दूसरे राइडर जो पब्लिक रूट सेव करेंगे, वे यहाँ दिखेंगे।';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden बार राइड हुई';
  }

  @override
  String get thisRideHasNo =>
      'इस राइड में रूट के रूप में सेव करने के लिए कोई ट्रैक नहीं है।';

  @override
  String get routeSaved => 'रूट सेव हो गया';

  @override
  String get loadingTrack => 'ट्रैक लोड हो रहा है…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount पॉइंट';
  }

  @override
  String get routeName => 'रूट का नाम';

  @override
  String get eGDhakaMawa => 'जैसे दिल्ली – मुरथल सुबह की राइड';

  @override
  String get giveRouteName => 'रूट को कोई नाम दें';

  @override
  String get roadSurfaceBestTime => 'सड़क कैसी है, कब जाना सही है, कहाँ रुकें…';

  @override
  String get saveRoute => 'रूट सेव करें';

  @override
  String get topSpeed => 'टॉप स्पीड';

  @override
  String get bestScore => 'सबसे अच्छा स्कोर';

  @override
  String get allRides => 'सभी राइड्स';

  @override
  String get noRidesYetDot => 'अभी कोई राइड नहीं।';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCount में से $shownCount दिख रही हैं';
  }

  @override
  String get distanceLower => 'दूरी';

  @override
  String get topLower => 'टॉप';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount हार्ड ब्रेकिंग',
      one: '1 हार्ड ब्रेकिंग',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount झटके',
      one: '1 झटका',
    );
    return '$_temp0 · $rapidAccelCount तेज़ एक्सेलरेशन · $_temp1';
  }

  @override
  String get journey => 'आपका सफ़र';

  @override
  String get goRideStartJourney => 'सफ़र शुरू करने के लिए एक राइड पर निकलें।';

  @override
  String get totalKm => 'कुल km';

  @override
  String level(Object level, Object rank) {
    return 'लेवल $level · $rank';
  }

  @override
  String get distanceOverTime => 'समय के साथ दूरी';

  @override
  String get avgSpeedOverTime => 'समय के साथ औसत स्पीड';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCount में से $earnedCount मिले';
  }

  @override
  String get avgSpeedLower => 'औसत स्पीड';

  @override
  String get topSpeedLower => 'टॉप स्पीड';

  @override
  String get score => 'स्कोर';

  @override
  String get recentRides => 'हाल की राइड्स';

  @override
  String get rides => 'आपकी राइड्स';

  @override
  String shown(Object showing, Object total) {
    return '$total में से $showing दिख रही हैं';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $badgesCount में से $earnedCount मिले';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'आप: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'अगला: $def — $progress $unit बाकी';
  }

  @override
  String get everyTierEarnedNothing =>
      'सारे टियर मिल गए। यहाँ अब कुछ बाकी नहीं।';

  @override
  String earnedThreshold(Object threshold) {
    return 'मिल गया। $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold आप $threshold2 में से $progress $unit पर हैं।';
  }

  @override
  String get notEnoughRidesYet => 'अभी राइड्स काफ़ी नहीं हैं';

  @override
  String get ridesAnalyticsTab => 'एनालिटिक्स';

  @override
  String get ridesHistoryTab => 'हिस्ट्री';

  @override
  String riderLevel(int level) {
    return 'लेवल $level';
  }

  @override
  String get chartDistancePerRide => 'हर राइड की दूरी';

  @override
  String get chartWeeklyDistance => 'हर हफ़्ते की दूरी';

  @override
  String get chartAvgSpeed => 'औसत स्पीड';

  @override
  String get chartTopSpeed => 'टॉप स्पीड';

  @override
  String get chartRideDuration => 'राइड का समय';

  @override
  String get chartMovingVsStopped => 'चलते हुए और रुके हुए';

  @override
  String get chartJamTime => 'जाम में फँसा समय';

  @override
  String get chartRidingScore => 'राइडिंग स्कोर';

  @override
  String get chartHardBraking => 'हार्ड ब्रेकिंग';

  @override
  String get chartRapidAccel => 'तेज़ एक्सेलरेशन';

  @override
  String get chartOverspeed => 'हर राइड में ओवरस्पीड अलर्ट';

  @override
  String get chartMaxLean => 'हर राइड का मैक्स लीन एंगल';

  @override
  String get chartPeakG => 'हर राइड का पीक कॉर्नरिंग g';

  @override
  String get chartElevationGain => 'हर राइड की कुल चढ़ाई';

  @override
  String get chartActivityCalendar => 'राइडिंग के दिन';

  @override
  String get chartHourOfDay => 'घंटे के हिसाब से राइड्स';

  @override
  String get chartWeekday => 'हफ़्ते के दिन के हिसाब से राइड्स';

  @override
  String get chartDistanceByBike => 'हर बाइक की दूरी';

  @override
  String get chartLongestRides => 'सबसे लंबी राइड्स';

  @override
  String get analyticsRange7d => '7 दिन';

  @override
  String get analyticsRange30d => '30 दिन';

  @override
  String get analyticsRange90d => '90 दिन';

  @override
  String get analyticsRange1y => '1 साल';

  @override
  String get analyticsRangeAll => 'सब';

  @override
  String get analyticsMin => 'सबसे कम';

  @override
  String get analyticsMax => 'सबसे ज़्यादा';

  @override
  String get analyticsAvg => 'औसत';

  @override
  String get analyticsTotal => 'कुल';

  @override
  String get analyticsTrend => 'पिछली बार से';

  @override
  String get analyticsNoTrend => 'पहले का डेटा नहीं';

  @override
  String get analyticsInsight => 'खास बात';

  @override
  String get analyticsData => 'डेटा';

  @override
  String get analyticsDownloadData => 'डेटा डाउनलोड करें';

  @override
  String get analyticsExportFailed => 'डेटा एक्सपोर्ट नहीं हो सका';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'तारीख';

  @override
  String get analyticsColWeekOf => 'हफ़्ता शुरू';

  @override
  String get analyticsColHour => 'घंटा';

  @override
  String get analyticsColDay => 'दिन';

  @override
  String get analyticsColBike => 'बाइक';

  @override
  String get analyticsColRides => 'राइड्स';

  @override
  String get analyticsColMoving => 'चलते हुए';

  @override
  String get analyticsColStopped => 'रुके हुए';

  @override
  String get analyticsColLateral => 'कॉर्नरिंग';

  @override
  String get analyticsColAccel => 'एक्सेलरेशन';

  @override
  String get analyticsColBrake => 'ब्रेकिंग';

  @override
  String get analyticsColClimb => 'चढ़ाई';

  @override
  String get analyticsColDescent => 'उतराई';

  @override
  String get analyticsUnitMin => 'मिनट';

  @override
  String get analyticsUnitRides => 'राइड्स';

  @override
  String get analyticsUnitEvents => 'बार';

  @override
  String get analyticsUnknownBike => 'अनजान बाइक';

  @override
  String get yearInReviewTitle => 'साल का सफ़र';

  @override
  String yearInReviewHeading(String year) {
    return 'दो पहियों पर मेरा $year';
  }

  @override
  String get yearInReviewLongestRide => 'सबसे लंबी राइड';

  @override
  String get yearInReviewFavouriteBike => 'पसंदीदा बाइक';

  @override
  String get yearInReviewShareFailed => 'इमेज नहीं बन सकी। फिर कोशिश करें।';

  @override
  String get yearInReviewLoadFailed => 'आपकी राइड्स लोड नहीं हुईं।';

  @override
  String get yearInReviewRideTime => 'राइडिंग का समय';

  @override
  String yearInReviewHours(String hours) {
    return '$hours घंटे';
  }

  @override
  String get yearInReviewBusiestMonth => 'सबसे बिज़ी महीना';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$year के मुकाबले $change';
  }

  @override
  String get yearInReviewGetApp =>
      'ThrottleIQ पर अपनी राइड्स मुफ़्त में ट्रैक करें। Google Play से लेने के लिए स्कैन करें।';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'दो पहियों पर अब तक मेरा $year';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$year में इस समय तक के मुकाबले $change';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'दो पहियों पर आपका $year तैयार है। देखने और शेयर करने के लिए टैप करें।';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQ की ओर से राइड्स की झलक';

  @override
  String get yearStoryFooter => 'Google Play पर मुफ़्त';

  @override
  String get yearStoryDistanceKicker => 'कुल तय दूरी';

  @override
  String yearStoryEarthLaps(String laps) {
    return 'धरती के $laps× चक्कर';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return 'धरती के एक चक्कर का $percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'ढाका से कॉक्स बाज़ार जितना, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'इस साल की राइड्स';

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
    return 'सबसे लंबा सिलसिला: लगातार $days दिन';
  }

  @override
  String get yearStoryTimeKicker => 'बाइक पर बिताए घंटे';

  @override
  String get yearStoryHoursUnit => 'घंटे';

  @override
  String yearStoryTimeDays(String days) {
    return 'यानी बिना रुके दिन-रात, पूरे $days दिन';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'औसत राइड: $minutes मिनट';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'उस महीने $distance चले';
  }

  @override
  String get yearStoryWeekdayKicker => 'राइडिंग का पसंदीदा दिन';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'मेरी $percent% राइड्स';
  }

  @override
  String get yearStoryClockKicker => 'मेरी राइडिंग घड़ी';

  @override
  String get yearStoryEarlyBird => 'सुबह का राइडर';

  @override
  String get yearStoryDaylight => 'दिन का राइडर';

  @override
  String get yearStorySunset => 'शाम का राइडर';

  @override
  String get yearStoryNightOwl => 'रात का राइडर';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'मेरी $percent% राइड्स भोर में शुरू हुईं';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'मेरी $percent% राइड्स दिन के उजाले में हुईं';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'मेरी $percent% राइड्स सूरज ढलने के आसपास शुरू हुईं';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'मेरी $percent% राइड्स अँधेरा होने के बाद शुरू हुईं';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$date को';
  }

  @override
  String yearStoryRoute(String name) {
    return 'रूट: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return 'मेरी औसत राइड का $times×';
  }

  @override
  String get yearStoryClimbKicker => 'कुल मीटर चढ़ाई';

  @override
  String get yearStoryMetresUnit => 'मी';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× माउंट एवरेस्ट';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'माउंट एवरेस्ट का $percent%';
  }

  @override
  String get yearStoryLeanKicker => 'सबसे ज़्यादा लीन';

  @override
  String get yearStoryLeanNote => 'GPS से लगाया अंदाज़ा';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'मेरी $total में से $count राइड्स';
  }

  @override
  String get yearStoryGrowthKicker => 'लेवल अप';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year से ज़्यादा किलोमीटर';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$year में इस समय तक से ज़्यादा किलोमीटर';
  }

  @override
  String get yearStoryMute => 'म्यूज़िक म्यूट करें';

  @override
  String get yearStoryUnmute => 'म्यूज़िक चलाएँ';

  @override
  String get yearStoryNext => 'अगला पेज';

  @override
  String get yearStoryPrevious => 'पिछला पेज';

  @override
  String get yearStoryReplay => 'फिर से देखें';

  @override
  String get yearStoryChooseYear => 'साल चुनें';

  @override
  String get yearStoryShareSlide => 'इसे शेयर करें';

  @override
  String get yearStoryVideoKicker => 'एक और बात';

  @override
  String get yearStoryVideoTitle => 'आपका पूरा साल, एक वीडियो में';

  @override
  String yearStoryVideoBody(String seconds) {
    return 'म्यूज़िक के साथ $seconds सेकंड, Reels, Shorts और Status के साइज़ में।';
  }

  @override
  String get yearStoryVideoCreate => 'वीडियो बनाएँ';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'आपका वीडियो बन रहा है… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'यह स्क्रीन खुली रखें।';

  @override
  String get yearStoryVideoShare => 'वीडियो शेयर करें';

  @override
  String get yearStoryVideoSave => 'फ़ोटो में सेव करें';

  @override
  String get yearStoryVideoSaved => 'वीडियो आपकी फ़ोटो में सेव हो गया।';

  @override
  String get yearStoryVideoFailed => 'वीडियो नहीं बन सका। फिर कोशिश करें।';

  @override
  String get analyticsTapForDetails => 'जानकारी के लिए किसी चार्ट पर टैप करें';

  @override
  String get insightNotEnoughData => 'इस अवधि में अभी राइड्स काफ़ी नहीं हैं।';

  @override
  String insightTrendUp(String percent) {
    return 'पिछली अवधि से $percent% ज़्यादा।';
  }

  @override
  String insightTrendDown(String percent) {
    return 'पिछली अवधि से $percent% कम।';
  }

  @override
  String get insightTrendFlat => 'लगभग पिछली अवधि जितना ही।';

  @override
  String insightPeakValue(String value, String date) {
    return 'आपका सबसे ज़्यादा $value रहा, $date को।';
  }

  @override
  String insightPeakHour(String hour) {
    return 'आप सबसे ज़्यादा $hour के आसपास राइड करते हैं।';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'आप सबसे ज़्यादा राइड $day को करते हैं।';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return 'आपकी $percent% दूरी $bike पर तय हुई।';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'आप लगातार $current दिन से राइड कर रहे हैं। आपका रिकॉर्ड $longest है।';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'आपने सबसे ज़्यादा लगातार $longest दिन राइड की है।';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'आपकी सबसे लंबी राइड $value की थी, $date को।';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$total में से $clean राइड्स में एक भी नहीं।';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'राइडिंग के समय का $percent% आप रुके रहे।';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'आपका सबसे ज़्यादा लीन करीब $value था, $date को। यह GPS से लगाया अंदाज़ा है, इसलिए इसे मोटे तौर पर ही मानें।';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइड्स',
      one: '1 राइड',
    );
    return 'आपने $_temp0 में कुल $value चढ़ाई की।';
  }

  @override
  String get cropPhoto => 'फ़ोटो क्रॉप करें';

  @override
  String get free => 'फ़्री';

  @override
  String get couldNotOpenThat => 'वह फ़ोटो नहीं खुल सकी।';

  @override
  String get couldNotSaveCropped => 'क्रॉप की हुई फ़ोटो सेव नहीं हो सकी।';

  @override
  String get done => 'हो गया';

  @override
  String get rotate => 'घुमाएँ';

  @override
  String get pleaseDescribeProblemBefore =>
      'भेजने से पहले दिक्कत के बारे में लिखें।';

  @override
  String get couldNotSendReport =>
      'रिपोर्ट नहीं भेजी जा सकी। दोबारा कोशिश करें।';

  @override
  String get describeWhatHappenedUid =>
      'क्या हुआ, यह बताएँ। आपका UID और ऐप वर्शन अपने आप शामिल होते हैं।';

  @override
  String get eGMessagesWouldnt =>
      'जैसे \"मैसेज नहीं जा रहे थे — अनुमति वाली गड़बड़ी दिखी।\"';

  @override
  String get sending => 'भेज रहे हैं…';

  @override
  String get sendReport => 'रिपोर्ट भेजें';

  @override
  String get startCaps => 'शुरुआत';

  @override
  String get finishCaps => 'अंत';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'पॉइंट #$selectedPointIndex / $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS पॉइंट • पॉइंट देखने के लिए रूट पर टैप करें';
  }

  @override
  String get saveRouteTitle => 'रूट सेव करें';

  @override
  String get dragMapMovePin => 'पिन हिलाने के लिए मैप खिसकाएँ';

  @override
  String get noRouteRecorded => 'कोई रूट रिकॉर्ड नहीं हुआ';

  @override
  String get sortRecent => 'हाल की';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMap से $count जगहें इंपोर्ट हुईं',
      one: 'OpenStreetMap से 1 जगह इंपोर्ट हुई',
    );
    return '$_temp0';
  }

  @override
  String get errOffline => 'आप ऑफ़लाइन हैं। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get errTimeout =>
      'इसमें बहुत समय लग रहा है। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get errNoPermission => 'आपको इसे देखने की अनुमति नहीं है।';

  @override
  String get errNotFound => 'यह नहीं मिला — हो सकता है इसे हटा दिया गया हो।';

  @override
  String get errTooManyRequests =>
      'अभी बहुत सारे राइडर ThrottleIQ इस्तेमाल कर रहे हैं, इसलिए इसका डेटाबेस ओवरलोड है। बाद में फिर कोशिश करें।';

  @override
  String get overQuotaBar =>
      'अभी बहुत सारे राइडर ThrottleIQ इस्तेमाल कर रहे हैं, इसलिए इसका डेटाबेस ओवरलोड है। आपका डेटा इस फ़ोन पर सुरक्षित है और अपने आप अपलोड हो जाएगा, आम तौर पर एक दिन के अंदर।';

  @override
  String get errNotReady =>
      'यह अभी तैयार नहीं है। कुछ मिनट बाद फिर कोशिश करें।';

  @override
  String get errLoadGeneric =>
      'इसे लोड करने में गड़बड़ी हुई। दोबारा कोशिश करें।';

  @override
  String get errUnknown => 'कोई अनजान गड़बड़ी हुई';

  @override
  String get authUserNotFound =>
      'इस ईमेल का कोई अकाउंट नहीं मिला। पहले साइन अप करें।';

  @override
  String get authWrongPassword => 'पासवर्ड गलत है। फिर कोशिश करें।';

  @override
  String get authInvalidEmail => 'ईमेल पता सही नहीं है।';

  @override
  String get authUserDisabled => 'यह अकाउंट बंद कर दिया गया है।';

  @override
  String get authOperationNotAllowed => 'ईमेल से साइन इन चालू नहीं है।';

  @override
  String get authTooManyRequests =>
      'लॉगिन की बहुत ज़्यादा कोशिशें हो गईं। बाद में फिर कोशिश करें।';

  @override
  String get authInvalidCredential => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get authEmailInUse => 'इस ईमेल का अकाउंट पहले से मौजूद है।';

  @override
  String get authWeakPassword => 'पासवर्ड कमज़ोर है। कम से कम 6 कैरेक्टर रखें।';

  @override
  String get authNetworkFailed => 'नेटवर्क की गड़बड़ी। अपना इंटरनेट देखें।';

  @override
  String get authAccountExistsDifferent =>
      'इस ईमेल का अकाउंट है, लेकिन साइन इन का तरीका अलग है।';

  @override
  String get errNetworkFailed =>
      'नेटवर्क कनेक्शन नहीं हुआ। अपना इंटरनेट देखें।';

  @override
  String get errPermissionDenied =>
      'अनुमति नहीं मिली। अपने अकाउंट की सेटिंग्स देखें।';

  @override
  String get errGeneric => 'कुछ गड़बड़ हुई। दोबारा कोशिश करें।';

  @override
  String get errLocationOff =>
      'लोकेशन बंद है। इस फ़ीचर के लिए फ़ोन की सेटिंग्स में GPS चालू करें।';

  @override
  String get errLocationPermission =>
      'इस फ़ीचर के लिए लोकेशन की अनुमति चाहिए। सेटिंग्स → ThrottleIQ में अनुमति दें।';

  @override
  String get errLocationGeneric =>
      'आपकी लोकेशन नहीं मिली। देखें कि GPS चालू है और दोबारा कोशिश करें।';

  @override
  String authGeneric(String error) {
    return 'साइन इन में गड़बड़ी: $error';
  }

  @override
  String get placeCatFuel => 'पेट्रोल';

  @override
  String get placeCatGarage => 'गैराज';

  @override
  String get placeCatParts => 'पार्ट्स';

  @override
  String get placeCatAiCamera => 'AI कैमरा';

  @override
  String get placeCatPolice => 'पुलिस चेकिंग';

  @override
  String get placeCatRecreation => 'घूमना-फिरना';

  @override
  String get greetLateNight1 => 'देर रात की राइड, है ना?';

  @override
  String get greetLateNight2 => 'इस वक्त सड़कें आपकी हैं।';

  @override
  String get greetLateNight3 => 'नींद नहीं आ रही? एक राइड हो जाए।';

  @override
  String greetLateNight4(String name) {
    return 'खाली सड़कें, $name।';
  }

  @override
  String get greetLateNight5 => 'बाहर बस आप ही हैं।';

  @override
  String get greetEarlyMorning1 => 'ट्रैफ़िक से पहले निकलें।';

  @override
  String get greetEarlyMorning2 => 'ठंडा इंजन, खाली सड़कें।';

  @override
  String get greetEarlyMorning3 => 'सूर्योदय की राइड की बात ही अलग है।';

  @override
  String greetEarlyMorning4(String name) {
    return 'इतनी सुबह, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'सबसे पहले सड़क पर आप।';

  @override
  String greetMorning1(String name) {
    return 'गुड मॉर्निंग, $name।';
  }

  @override
  String get greetMorning2 => 'जब आप तैयार हों।';

  @override
  String get greetMorning3 => 'पहले चाय, फिर राइड।';

  @override
  String get greetMorning4 => 'फ़ुल टैंक, नया दिन।';

  @override
  String greetMorning5(String name) {
    return 'आज किधर, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'गुड आफ़्टरनून, $name।';
  }

  @override
  String get greetAfternoon2 => 'राइड के लिए अच्छा दिन है।';

  @override
  String get greetAfternoon3 => 'धूप खिली है, सड़कें बुला रही हैं।';

  @override
  String greetAfternoon4(String name) {
    return 'लंबे रास्ते से घर, $name?';
  }

  @override
  String get greetAfternoon5 => 'चुपके से निकलने का सही वक्त।';

  @override
  String greetEvening1(String name) {
    return 'गुड इवनिंग, $name।';
  }

  @override
  String get greetEvening2 => 'सुनहरी शाम। निकल पड़ें।';

  @override
  String greetEvening3(String name) {
    return 'सूर्यास्त की राइड, $name?';
  }

  @override
  String get greetEvening4 => 'ऑफ़िस खत्म। हेलमेट पहनें।';

  @override
  String get greetEvening5 => 'दिन की सबसे प्यारी रोशनी।';

  @override
  String get greetNight1 => 'नाइट राइडर।';

  @override
  String get greetNight2 => 'सोने से पहले एक और?';

  @override
  String greetNight3(String name) {
    return 'शांत सड़कें, $name।';
  }

  @override
  String get greetNight4 => 'ठंडी हवा, खाली लेन।';

  @override
  String greetNight5(String name) {
    return 'हेडलाइट ऑन, $name।';
  }

  @override
  String get greetingNameFallback => 'राइडर';

  @override
  String get quote0Setup => 'आपकी राइड,';

  @override
  String get quote0Payoff => 'अब ज़्यादा स्मार्ट।';

  @override
  String get quote1Setup => 'दो पहिए,';

  @override
  String get quote1Payoff => 'एक धड़कन।';

  @override
  String get quote2Setup => 'हर राइड,';

  @override
  String get quote2Payoff => 'एक कहानी जो लॉग होनी चाहिए।';

  @override
  String get quote3Setup => 'थ्रॉटल पर भरोसा,';

  @override
  String get quote3Payoff => 'सड़क की इज़्ज़त।';

  @override
  String get quote4Setup => 'आगे की सड़क ही';

  @override
  String get quote4Payoff => 'आपका पूरा प्लान है।';

  @override
  String get quote5Setup => 'हवा से बातें,';

  @override
  String get quote5Payoff => 'सड़क आपकी।';

  @override
  String get quote6Setup => 'स्मूद ही तेज़ है।';

  @override
  String get quote6Payoff => 'तेज़ ही स्मूद है।';

  @override
  String get quote7Setup => 'कुछ सड़कें';

  @override
  String get quote7Payoff => 'भुलाई नहीं जातीं।';

  @override
  String get quote8Setup => 'क्षितिज का पीछा करें,';

  @override
  String get quote8Payoff => 'रेडलाइन का नहीं।';

  @override
  String get quote9Setup => 'किलोमीटर ही बनाते हैं';

  @override
  String get quote9Payoff => 'मशीन को आपका।';

  @override
  String get quote10Setup => 'हर गियर बदलना';

  @override
  String get quote10Payoff => 'एक फ़ैसला है।';

  @override
  String get quote11Setup => 'दूर तक चलें।';

  @override
  String get quote11Payoff => 'समझदारी से चलें।';

  @override
  String get quote12Setup => 'सबसे अच्छी राइड';

  @override
  String get quote12Payoff => 'बिना प्लान शुरू होती है।';

  @override
  String get quote13Setup => 'दो पहिए,';

  @override
  String get quote13Payoff => 'अनगिनत सड़कें।';

  @override
  String get quote14Setup => 'चलते रहना भी';

  @override
  String get quote14Payoff => 'एक आज़ादी है।';

  @override
  String get quote15Setup => 'सड़क को पढ़ लें,';

  @override
  String get quote15Payoff => 'इससे पहले कि वह आपको पढ़े।';

  @override
  String get noRatingsYet => 'अभी कोई रेटिंग नहीं';

  @override
  String get statusOverdue => 'ओवरड्यू';

  @override
  String get statusOk => 'ठीक';

  @override
  String get crashSuspectedBadge => 'संभावित एक्सीडेंट';

  @override
  String scoreValue(int score) {
    return 'स्कोर $score';
  }

  @override
  String get activePill => 'एक्टिव';

  @override
  String get captionLabel => 'कैप्शन';

  @override
  String get commentsLabel => 'कमेंट';

  @override
  String get ridersLabel => 'राइडर्स';

  @override
  String get rankNewRider => 'नया राइडर';

  @override
  String get rankWeekendRider => 'वीकेंड राइडर';

  @override
  String get rankSteadyCruiser => 'स्टेडी क्रूज़र';

  @override
  String get rankRoadRegular => 'रोज़ का राइडर';

  @override
  String get rankSeasonedRider => 'अनुभवी राइडर';

  @override
  String get rankRoadMaster => 'रोड मास्टर';

  @override
  String get tiersLabel => 'टियर';

  @override
  String get rankVeteran => 'उस्ताद';

  @override
  String get badgeFamFirstName => 'पहली राइड';

  @override
  String get badgeFamFirstAbout =>
      'हर राइडर यहीं से शुरू करता है — आपकी पहली रिकॉर्ड की हुई राइड।';

  @override
  String get badgeFamFirstReq => 'अपनी पहली राइड रिकॉर्ड करें।';

  @override
  String get badgeRungFirstRide => 'पहली राइड';

  @override
  String get badgeFamRidesName => 'राइड्स';

  @override
  String get badgeFamRidesAbout =>
      'आपने अब तक कुल कितनी राइड्स रिकॉर्ड की हैं।';

  @override
  String badgeFamRidesReq(String n) {
    return '$n राइड्स रिकॉर्ड करें।';
  }

  @override
  String get badgeRungRides10 => '10 राइड्स';

  @override
  String get badgeRungRides25 => '25 राइड्स';

  @override
  String get badgeRungRides50 => '50 राइड्स';

  @override
  String get badgeRungRides100 => '100 राइड्स';

  @override
  String get badgeRungRides250 => '250 राइड्स';

  @override
  String get badgeFamDistanceName => 'दूरी';

  @override
  String get badgeFamDistanceAbout =>
      'आपकी सभी रिकॉर्ड की हुई राइड्स की कुल दूरी।';

  @override
  String badgeFamDistanceReq(String n) {
    return 'कुल $n km राइड करें।';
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
  String get badgeFamLongRideName => 'सबसे लंबी राइड';

  @override
  String get badgeFamLongRideAbout =>
      'आपकी रिकॉर्ड की हुई सबसे लंबी एक राइड की दूरी।';

  @override
  String badgeFamLongRideReq(String n) {
    return 'एक ही राइड में $n km चलें।';
  }

  @override
  String get badgeRungLongRide50 => 'डे ट्रिपर';

  @override
  String get badgeRungLongRide100 => 'सेंचुरी';

  @override
  String get badgeRungLongRide200 => 'लंबी रेस का राइडर';

  @override
  String get badgeRungLongRide400 => 'टूरर';

  @override
  String get badgeRungLongRide800 => 'फ़ौलादी राइडर';

  @override
  String get badgeFamSaddleTimeName => 'बाइक पर समय';

  @override
  String get badgeFamSaddleTimeAbout =>
      'आपकी रिकॉर्ड की हुई सबसे लंबी एक राइड का समय।';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'रिकॉर्डिंग खत्म किए बिना $n घंटे राइड करें।';
  }

  @override
  String get badgeRungSaddle1h => 'एक घंटा';

  @override
  String get badgeRungSaddle2h => 'दो घंटे';

  @override
  String get badgeRungSaddle4h => 'चार घंटे';

  @override
  String get badgeRungSaddle8h => 'आठ घंटे';

  @override
  String get badgeFamNightName => 'नाइट राइडर';

  @override
  String get badgeFamNightAbout =>
      'रात 9 बजे के बाद या सुबह 4 बजे से पहले शुरू हुई राइड्स।';

  @override
  String badgeFamNightReq(String n) {
    return 'रात 9 से सुबह 4 बजे के बीच $n राइड्स शुरू करें।';
  }

  @override
  String get badgeRungNight1 => 'अँधेरे के बाद';

  @override
  String get badgeRungNight5 => 'रतजगा';

  @override
  String get badgeRungNight25 => 'चाँदनी का राइडर';

  @override
  String get badgeRungNight50 => 'निशाचर';

  @override
  String get badgeFamEarlyName => 'सुबह का राइडर';

  @override
  String get badgeFamEarlyAbout => 'सुबह 4 से 7 बजे के बीच शुरू हुई राइड्स।';

  @override
  String badgeFamEarlyReq(String n) {
    return 'सुबह 4 से 7 बजे के बीच $n राइड्स शुरू करें।';
  }

  @override
  String get badgeRungEarly1 => 'सूर्योदय राइड';

  @override
  String get badgeRungEarly5 => 'सुबह का पंछी';

  @override
  String get badgeRungEarly25 => 'भोर की गश्त';

  @override
  String get badgeFamStreakName => 'लगातार दिन';

  @override
  String get badgeFamStreakAbout =>
      'लगातार कितने दिन आपने राइड रिकॉर्ड की, सबसे लंबा सिलसिला।';

  @override
  String badgeFamStreakReq(String n) {
    return 'लगातार $n दिन राइड करें।';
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
  String get badgeFamSmoothName => 'स्मूदनेस';

  @override
  String get badgeFamSmoothAbout =>
      'आपका औसत राइडिंग स्कोर — हार्ड ब्रेकिंग, तेज़ एक्सेलरेशन और झटके जितने कम, स्कोर उतना ज़्यादा।';

  @override
  String badgeFamSmoothReq(String n) {
    return 'कम से कम 5 राइड्स में औसतन $n पॉइंट लाएँ।';
  }

  @override
  String get badgeRungSmooth80 => 'सधे हाथ';

  @override
  String get badgeRungSmoothOperator => 'एकदम मक्खन';

  @override
  String get badgeRungSmooth95 => 'रेशम';

  @override
  String get badgeRungSmooth98 => 'सहज';

  @override
  String get badgeUnitRides => 'राइड्स';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'घंटे';

  @override
  String get badgeUnitDays => 'दिन';

  @override
  String get badgeUnitPts => 'पॉइंट';

  @override
  String get badgeTierBronze => 'ब्रॉन्ज़';

  @override
  String get badgeTierSilver => 'सिल्वर';

  @override
  String get badgeTierGold => 'गोल्ड';

  @override
  String get badgeTierPlatinum => 'प्लैटिनम';

  @override
  String get badgeTierDiamond => 'डायमंड';

  @override
  String get turnStart => 'शुरू';

  @override
  String get turnSlightLeft => 'हल्का बाएँ मुड़ें';

  @override
  String get turnLeft => 'बाएँ मुड़ें';

  @override
  String get turnSharpLeft => 'तीखा बायाँ मोड़';

  @override
  String get turnSlightRight => 'हल्का दाएँ मुड़ें';

  @override
  String get turnRight => 'दाएँ मुड़ें';

  @override
  String get turnSharpRight => 'तीखा दायाँ मोड़';

  @override
  String get turnUTurn => 'यू-टर्न लें';

  @override
  String get turnStraight => 'सीधे चलते रहें';

  @override
  String get turnArrive => 'आप पहुँच गए';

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
    return '$direction की ओर चलें';
  }

  @override
  String get notifChannelCrash => 'एक्सीडेंट अलर्ट';

  @override
  String get notifChannelCrashDesc =>
      'तब दिखता है जब ThrottleIQ को लगे कि शायद आपका एक्सीडेंट हुआ है। इसे बंद न करें।';

  @override
  String get notifChannelRides => 'राइड कन्फ़र्मेशन';

  @override
  String get notifChannelRidesDesc =>
      'पूछता है कि अपने आप पहचानी गई राइड किस बाइक पर थी।';

  @override
  String get notifChannelDigest => 'हफ़्ते का सार';

  @override
  String get notifChannelDigestDesc => 'आपकी राइडिंग का हफ़्ते भर का सार।';

  @override
  String get notifCrashTitle => 'एक्सीडेंट का पता चला';

  @override
  String notifCrashBody(int seconds) {
    return 'आप ठीक हैं तो $seconds सेकंड के अंदर \"मैं ठीक हूँ\" पर टैप करें। ThrottleIQ आपकी ओर से किसी से संपर्क नहीं करता।';
  }

  @override
  String get notifImOk => 'मैं ठीक हूँ';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'राइड पहचानी गई — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'हमने इसे $bike में लॉग किया है। कन्फ़र्म करने या बदलने के लिए टैप करें।';
  }

  @override
  String get notifRecordingStoppedTitle => 'रिकॉर्डिंग रुक गई';

  @override
  String get notifRecordingStoppedBody =>
      'आपके फ़ोन ने राइड के बीच में ThrottleIQ को रोक दिया। राइड फिर शुरू करने के लिए टैप करें।';

  @override
  String get notifForgottenRideTitle => 'अभी भी राइड पर हैं?';

  @override
  String notifForgottenRideBody(String time) {
    return 'आपकी बाइक $time से नहीं हिली है। राइड वहीं खत्म करने के लिए ThrottleIQ खोलें।';
  }

  @override
  String get notifRecordingIdleBody =>
      'आपकी राइड कुछ देर से आगे नहीं बढ़ी, इसलिए रिकॉर्डिंग रुक गई। खत्म करने के लिए ThrottleIQ खोलें।';

  @override
  String get notifConfirm => 'कन्फ़र्म करें';

  @override
  String get notifDigestTitle => 'आज सड़क पर';

  @override
  String get notifDigestTap => 'अपना दिन देखने के लिए टैप करें।';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides राइड्स',
      one: '1 राइड',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count में बाइक कन्फ़र्म करनी है',
      one: '1 में बाइक कन्फ़र्म करनी है',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'इस्तेमाल के गुमनाम आँकड़े शेयर करें';

  @override
  String get shareUsageStatsDesc =>
      'कौन सी स्क्रीन इस्तेमाल होती हैं और कुछ खास काम, जैसे राइड शुरू करना। आपकी लोकेशन, राइड्स, मैसेज या नाम कभी नहीं — और कोई विज्ञापन नहीं।';

  @override
  String get safeQrPrintAction => 'स्टिकर प्रिंट करें';

  @override
  String get safeQrStickerTitle => 'इमरजेंसी मेडिकल जानकारी';

  @override
  String get safeQrStickerCaption =>
      'किसी भी फ़ोन कैमरे से स्कैन करें। ऑफ़लाइन चलता है।';

  @override
  String get safeQrPrintFailed => 'प्रिंट स्क्रीन नहीं खुल सकी।';

  @override
  String get feedSortHot => 'ट्रेंडिंग';

  @override
  String get joinRideBadCode => 'यह कोड किसी राइड से मेल नहीं खाता।';

  @override
  String get joinRideAlreadyEnded => 'यह राइड खत्म हो चुकी है।';

  @override
  String get joinRideFull => 'यह राइड फ़ुल है।';

  @override
  String get joinRideRemoved =>
      'राइड बनाने वाले ने आपको इस राइड से हटा दिया है।';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'आप एक साथ सिर्फ़ $max दोस्तों के साथ राइड कर सकते हैं।';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'साथ राइड के लिए कम से कम 1 राइडर चुनें।';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'कम से कम $min राइडर चुनें — $short और चाहिए।';
  }

  @override
  String get usernameRuleError =>
      'यूज़रनेम 3-20 कैरेक्टर का होना चाहिए: अक्षर, नंबर या अंडरस्कोर।';

  @override
  String get groupRideTalkButton => 'ग्रुप टॉक';

  @override
  String get groupRideLiveBannerTitle => 'आप लाइव ग्रुप राइड पर हैं';

  @override
  String get groupRideLiveBannerAction => 'पुश-टू-टॉक खोलें';

  @override
  String get groupRideRideStats => 'राइड के आँकड़े';

  @override
  String get maintSettingsTitle => 'सर्विस सेटिंग्स';

  @override
  String get maintCustomizeChecks => 'चेक कस्टमाइज़ करें';

  @override
  String get maintCustomizeChecksSubtitle =>
      'क्या ट्रैक करना है और कितने समय में, यह चुनें';

  @override
  String get maintSyncOdometer => 'ओडोमीटर सिंक करें';

  @override
  String get maintSyncOdometerSubtitle => 'ऐप को बाइक की असली रीडिंग से मिलाएँ';

  @override
  String get maintResetLogSubtitle => 'कई आइटम की सर्विस एक साथ मार्क करें';

  @override
  String get maintDistanceUnits => 'दूरी की यूनिट';

  @override
  String get currencyTitle => 'मुद्रा';

  @override
  String get currencyHint => 'सिर्फ़ निशान बदलता है, रकम नहीं बदलती।';

  @override
  String get maintRunningCosts => 'चलाने का खर्च';

  @override
  String get maintRunningCostsEmpty =>
      'हर राइड का खर्च देखने के लिए पेट्रोल का दाम, माइलेज और सर्विस का खर्च डालें';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost प्रति $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'प्रति लीटर दाम';

  @override
  String get maintFuelPricePerGallon => 'प्रति गैलन दाम';

  @override
  String get maintAverageMileage => 'औसत माइलेज';

  @override
  String get maintServiceCosts => 'सर्विस का खर्च';

  @override
  String get maintServiceCostsHint =>
      'किसी आइटम का आम खर्च डालने के लिए उस पर टैप करें। जब आप खर्च के साथ सर्विस लॉग करेंगे, तब उनका औसत इस्तेमाल होगा।';

  @override
  String get maintTypicalCost => 'हर सर्विस का आम खर्च';

  @override
  String get maintTypicalCostHelper =>
      'जब तक आप असली खर्च लॉग नहीं करते, राइड के खर्च का अनुमान इसी से लगता है।';

  @override
  String maintCostFromHistory(String cost) {
    return 'लॉग का औसत $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'आम तौर पर $cost';
  }

  @override
  String get maintCostNotSet => 'खर्च नहीं डाला';

  @override
  String get rideCostTitle => 'राइड का खर्च';

  @override
  String get rideCostHint =>
      'इस राइड पर कितना खर्च हुआ, यह देखने के लिए पेट्रोल का दाम, माइलेज और सर्विस का खर्च डालें।';

  @override
  String get rideCostSetUp => 'सेट करें';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'अनुमान · $distance km, $perKm/km के हिसाब से';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'अनुमान · $distance मील, $rate के हिसाब से';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'आपकी आम राइडिंग के मुकाबले पेट्रोल $change (इस राइड का ट्रैफ़िक और स्पीड)';
  }

  @override
  String get partOrderButton => 'ऑर्डर करें';

  @override
  String partOrderTitle(String part) {
    return '$part ऑर्डर करें';
  }

  @override
  String get partOrderTestingNotice =>
      'इस फ़ीचर की टेस्टिंग चल रही है। कोई असली ऑर्डर नहीं होता और कोई पैसा नहीं कटता।';

  @override
  String get partOrderCod => 'कैश ऑन डिलीवरी';

  @override
  String get partOrderName => 'आपका नाम';

  @override
  String get partOrderPhone => 'फ़ोन नंबर';

  @override
  String get partOrderAddress => 'डिलीवरी का पता';

  @override
  String get partOrderQuantity => 'संख्या';

  @override
  String get partOrderRequired => 'ज़रूरी';

  @override
  String get partOrderPlace => 'डेमो ऑर्डर करें';

  @override
  String get partOrderPlacedTitle => 'डेमो ऑर्डर दर्ज हुआ';

  @override
  String get partOrderPlacedBody =>
      'इस फ़ीचर की टेस्टिंग चल रही है। कोई ऑर्डर नहीं हुआ और कोई पैसा नहीं कटा।';

  @override
  String get noOtherRidersYet => 'दिखाने के लिए अभी कोई और राइडर नहीं।';

  @override
  String get loadMore => 'और लोड करें';

  @override
  String get loadOlderMessages => 'पुराने मैसेज लोड करें';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes मिनट राइडिंग';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आपने रिकॉर्ड नहीं कीं',
      one: '1 आपने रिकॉर्ड नहीं की',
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
      other: '$count राइड्स',
      one: '1 राइड',
      zero: 'अभी कोई राइड नहीं',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes मिनट राइडिंग · $jamMinutes मिनट जाम में रुके';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'इसमें $count राइड्स वे हैं जो आपने रिकॉर्ड नहीं कीं',
      one: 'इसमें 1 राइड वह है जो आपने रिकॉर्ड नहीं की',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'पहचानी गई राइड्स आपकी \"राइड्स\" लिस्ट में हैं';

  @override
  String get autoDetectedBadge => 'अपने आप पहचानी';

  @override
  String get autoDetectedReportHint =>
      'अपने आप पहचानी गई राइड। इसमें दिक्कत हो तो बताने के लिए टैप करें।';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'हार्ड ब्रेकिंग $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'धूल या पानी वाली सड़कें · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'रुक-रुककर चलना $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'आपकी राइडिंग के हिसाब से: हर $km';
  }

  @override
  String get addCustomCheck => 'अपना चेक जोड़ें';

  @override
  String get advanceWarning => 'पहले से चेतावनी';

  @override
  String get advanceWarningHelper =>
      '\"जल्द ड्यू\" कब से दिखे। डिफ़ॉल्ट के लिए खाली छोड़ें।';

  @override
  String get allGoodNothingDue => 'सब ठीक, कुछ ड्यू नहीं';

  @override
  String allGoodUntil(String date) {
    return '~$date तक सब ठीक';
  }

  @override
  String atOdometer(String km) {
    return '$km पर';
  }

  @override
  String get bundleBrakeService => 'ब्रेक सर्विस';

  @override
  String get bundleChainCare => 'चेन की देखभाल';

  @override
  String get bundleGeneralService => 'जनरल सर्विसिंग';

  @override
  String get bundleOilChange => 'ऑयल चेंज';

  @override
  String get checkNotTracked =>
      'ट्रैक नहीं हो रहा। रिमाइंडर पाने के लिए इसे \"चेक कस्टमाइज़ करें\" में चालू करें।';

  @override
  String comingUpNextDays(int days) {
    return 'आने वाले · अगले $days दिन';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'प्रति $unit, सब मिलाकर';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'पहला $first → ताज़ा $latest · औसत $avg';
  }

  @override
  String get countingFromBaseline => 'गिनती कब से: ';

  @override
  String get customCheckName => 'चेक का नाम';

  @override
  String get customChecksSection => 'आपके अपने चेक';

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
          'इससे इस विज़िट में लॉग किए सभी $count आइटम यहाँ और क्लाउड दोनों से डिलीट हो जाएँगे।',
      one: 'इससे लॉग किया आइटम यहाँ और क्लाउड दोनों से डिलीट हो जाएगा।',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'विज़िट डिलीट करें?';

  @override
  String get doneIt => 'हो गया';

  @override
  String dueInDays(int days) {
    return '~$days दिन में';
  }

  @override
  String get dueOverdue => 'ओवरड्यू';

  @override
  String get dueToday => 'आज ड्यू';

  @override
  String get dueTomorrow => 'कल';

  @override
  String get editInterval => 'इंटरवल बदलें';

  @override
  String get editVisitTitle => 'विज़िट एडिट करें';

  @override
  String everyNDays(int days) {
    return 'हर $days दिन';
  }

  @override
  String get exportFailed => 'सर्विस रिकॉर्ड नहीं बन सका। फिर कोशिश करें।';

  @override
  String get exportNothingYet =>
      'पहले कोई सर्विस लॉग करें। अभी एक्सपोर्ट करने के लिए कुछ नहीं है।';

  @override
  String get exportServiceRecord => 'सर्विस रिकॉर्ड एक्सपोर्ट करें';

  @override
  String get exportServiceRecordSubtitle =>
      'हर विज़िट और रसीद की PDF, खरीदार या आपके मैकेनिक के लिए';

  @override
  String freeServiceN(int n) {
    return 'फ़्री सर्विस #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'वारंटी में $count फ़्री सर्विस:',
      one: 'वारंटी में 1 फ़्री सर्विस:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'गैलरी';

  @override
  String groupAllGood(int count) {
    return 'सब ठीक · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'आने वाले · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'ध्यान दें · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'इन्हें देखें · $count';
  }

  @override
  String get intervalDaysLabel => 'या हर कितने दिन में';

  @override
  String get intervalNeedKmOrDays => 'दूरी, दिनों की संख्या, या दोनों डालें';

  @override
  String get intervalSection => 'इंटरवल';

  @override
  String get intervalSourceTemplate => 'आपकी बाइक के शेड्यूल से';

  @override
  String get intervalSourceUser => 'आपका सेट किया हुआ';

  @override
  String get intervalWhicheverFirst => 'जो पहले आए, तब ड्यू।';

  @override
  String get itemHistory => 'हिस्ट्री';

  @override
  String lastServiceLine(String details) {
    return 'पिछली बार: $details';
  }

  @override
  String get lastServicedLabel => 'पिछली बार हुआ: ';

  @override
  String limitsByDate(String date) {
    return '$date तक';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km या $date, जो पहले आए';
  }

  @override
  String get logItNow => 'अभी लॉग करें';

  @override
  String get logVisitTitle => 'विज़िट लॉग करें';

  @override
  String get maintAdaptSubtitle =>
      'रुक-रुककर चलते ट्रैफ़िक, हार्ड ब्रेकिंग और खराब सड़कों के हिसाब से इंटरवल घटाएँ';

  @override
  String get maintAdaptTitle => 'मेरी राइडिंग के हिसाब से ढालें';

  @override
  String maintAlertDueSoon(String item) {
    return '$item जल्द ड्यू है';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item ओवरड्यू है';
  }

  @override
  String get maintDueToday => 'आज ड्यू';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '1 दिन बाकी',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km बाकी';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km या $days दिन बाकी, जो पहले आए';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन पहले ड्यू था',
      one: 'कल ड्यू था',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km ऊपर हो गया';
  }

  @override
  String get maintRemindersSubtitle =>
      'कुछ ड्यू हो या कागज़ात की तारीख खत्म होने वाली हो, तो मुझे बताएँ';

  @override
  String get maintRemindersTitle => 'सर्विस रिमाइंडर';

  @override
  String get maintScheduleNotSet =>
      'सेट नहीं है। अपनी बाइक का शेड्यूल चुनने के लिए टैप करें';

  @override
  String get maintScheduleTitle => 'शेड्यूल और सड़क की हालत';

  @override
  String get maintUnknownStatus => 'अभी पता नहीं। पिछली बार कब हुआ, यह डालें';

  @override
  String get markFixed => 'ठीक हो गया';

  @override
  String get moneyTitle => 'चलाने का खर्च';

  @override
  String nextDueLine(String item, String when) {
    return 'अगला: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'अब अगला: $item';
  }

  @override
  String get notSure => 'पक्का नहीं';

  @override
  String get notifChannelMaintenance => 'सर्विस';

  @override
  String get notifChannelMaintenanceDesc =>
      'सर्विस रिमाइंडर और कागज़ात की एक्सपायरी';

  @override
  String get odometerAtThatTime => 'उस समय का ओडोमीटर';

  @override
  String get oilBrandLabel => 'कौन सा ऑयल डाला';

  @override
  String get oilDetails => 'इंजन ऑयल';

  @override
  String get oilGradeFull => 'फ़ुल सिंथेटिक';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'करीब हर $km $unit या $days दिन में बदलें';
  }

  @override
  String get oilGradeMineral => 'मिनरल';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'अगला ऑयल चेंज $km $unit या $days दिन पर सेट हुआ';
  }

  @override
  String get oilGradeSemi => 'सेमी-सिंथेटिक';

  @override
  String get oneOffJob => 'कुछ और (एक बार का काम)';

  @override
  String get orJoiner => ' या ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc एक्सपायर हो गया';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc $days दिन में एक्सपायर होगा';
  }

  @override
  String get paperworkDrivingLicence => 'ड्राइविंग लाइसेंस';

  @override
  String get paperworkEmpty =>
      'रोड टैक्स, इंश्योरेंस और बाकी कागज़ात जोड़ें, ताकि एक्सपायर होने से पहले याद दिलाया जा सके।';

  @override
  String get paperworkEmptyAbroad =>
      'रोड टैक्स, इंश्योरेंस और बाकी कागज़ात जोड़ें, ताकि एक्सपायर होने से पहले याद दिलाया जा सके।';

  @override
  String paperworkExpiredOn(String date) {
    return '$date को एक्सपायर हुआ';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return '$date को एक्सपायर · $days दिन बाकी';
  }

  @override
  String paperworkExpiryValue(String date) {
    return '$date को एक्सपायर';
  }

  @override
  String get paperworkFitness => 'फ़िटनेस सर्टिफ़िकेट';

  @override
  String get paperworkInspection => 'फ़िटनेस सर्टिफ़िकेट';

  @override
  String get paperworkInsurance => 'इंश्योरेंस';

  @override
  String get paperworkPickExpiry => 'एक्सपायरी की तारीख चुनें';

  @override
  String get paperworkRegistration => 'रजिस्ट्रेशन (RC)';

  @override
  String get paperworkRoadTax => 'रोड टैक्स';

  @override
  String get paperworkTaxToken => 'रोड टैक्स';

  @override
  String get paperworkTitle => 'कागज़ात';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'सर्विसिंग $maint + पेट्रोल $fuel';
  }

  @override
  String get pickDateOptional => 'तारीख (वैकल्पिक)';

  @override
  String get precheckAllGood => 'सब ठीक';

  @override
  String get precheckChain => 'चेन';

  @override
  String get precheckChainHint =>
      'करीब 2–3 cm ढीली, लुब की हुई, कहीं से टाइट नहीं';

  @override
  String get precheckControls => 'कंट्रोल';

  @override
  String get precheckControlsHint =>
      'ब्रेक, क्लच, थ्रॉटल और केबल आराम से चलते हैं';

  @override
  String get precheckInstructions =>
      'बाइक के चारों ओर घूमकर देखें और जो ठीक न हो उस पर टैप करें। करीब 30 सेकंड लगेंगे।';

  @override
  String precheckIssueFlagged(String date) {
    return 'झटपट चेक में मार्क हुआ · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'पिछला चेक $days दिन पहले',
      one: 'पिछला चेक कल',
      zero: 'आज चेक किया',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'लाइट';

  @override
  String get precheckLightsHint =>
      'हेडलाइट, टेल लाइट, ब्रेक लाइट, इंडिकेटर, हॉर्न';

  @override
  String get precheckNeedsWork => 'ध्यान दें';

  @override
  String get precheckNever =>
      'हफ़्ते में एक बार, 30 सेकंड बाइक के चारों ओर देखें';

  @override
  String get precheckOil => 'ऑयल और फ़्लूइड';

  @override
  String get precheckOilHint =>
      'विंडो में ऑयल का लेवल, कोई रिसाव नहीं, ब्रेक फ़्लूइड MIN से ऊपर';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिक्कतें सेव करें',
      one: '1 दिक्कत सेव करें',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'स्टैंड';

  @override
  String get precheckStandsHint =>
      'साइड और सेंटर स्टैंड अपने आप वापस ऊपर आते हैं';

  @override
  String get precheckTires => 'टायर और पहिए';

  @override
  String get precheckTiresHint => 'हवा, ट्रेड, कोई कट या उभार नहीं';

  @override
  String get precheckTitle => 'झटपट चेक';

  @override
  String projectedDue(String date, String when) {
    return 'अनुमान: $date ($when)';
  }

  @override
  String get quickPicks => 'झटपट चुनें';

  @override
  String get receiptLabel => 'रसीद';

  @override
  String get receiptPickFailed => 'वह फ़ोटो नहीं जुड़ सकी।';

  @override
  String get remindMeLater => 'बाद में याद दिलाएँ';

  @override
  String get removeCheck => 'चेक हटाएँ';

  @override
  String get ridingProfileNormal => 'ज़्यादातर पक्की सड़कें';

  @override
  String get ridingProfileNormalHelper =>
      'ठीक-ठाक सड़कों पर शहर और हाईवे की राइडिंग।';

  @override
  String get ridingProfileSevere => 'धूल, पानी या टूटी सड़कें';

  @override
  String get ridingProfileSevereHelper =>
      'कंस्ट्रक्शन की धूल, पानी भरी गलियाँ, गाँव की खराब सड़कें। एयर फ़िल्टर और चेन जल्दी ड्यू होते हैं।';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन बाकी',
      one: '1 दिन बाकी',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km बाकी';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km या $days दिन बाकी';
  }

  @override
  String rowOverBy(String km) {
    return '$km ऊपर';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन ऊपर',
      one: '1 दिन ऊपर',
      zero: 'आज ड्यू',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'विज़िट सेव करें · $count आइटम';
  }

  @override
  String get scheduleApproximate => 'अंदाज़न';

  @override
  String get scheduleVerified => 'मैनुअल से';

  @override
  String get serviceRecordColCost => 'खर्च';

  @override
  String get serviceRecordColDate => 'तारीख';

  @override
  String get serviceRecordColOdometer => 'ओडोमीटर';

  @override
  String get serviceRecordColShop => 'गैराज';

  @override
  String get serviceRecordColWork => 'क्या काम हुआ';

  @override
  String get serviceRecordFooter =>
      'मालिक के अपने रिकॉर्ड से ThrottleIQ में बना';

  @override
  String serviceRecordGenerated(String date) {
    return '$date को बना';
  }

  @override
  String get serviceRecordTitle => 'सर्विस रिकॉर्ड';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count विज़िट',
      one: '1 विज़िट',
    );
    return '$_temp0 · कुल $total';
  }

  @override
  String get serviceVisit => 'सर्विस विज़िट';

  @override
  String get setLastDone => 'पिछली तारीख डालें';

  @override
  String get setLastDoneHelper =>
      'मोटा-मोटा भी चलेगा। गिनती बस यहीं से शुरू होती है।';

  @override
  String setLastDoneTitle(String item) {
    return '$item पिछली बार कब हुआ था?';
  }

  @override
  String get setupCardBody =>
      'अपनी बाइक का शेड्यूल चुनें और बताएँ कि ऑयल पिछली बार कब बदला था, फिर हर ड्यू तारीख आपकी बाइक के हिसाब से दिखेगी।';

  @override
  String get setupCardTitle => 'सर्विस सेट करें';

  @override
  String get setupLastOilQuestion => 'ऑयल पिछली बार कब बदला था?';

  @override
  String get setupOilLabel => 'इंजन ऑयल';

  @override
  String get setupOilUnknown => 'मुझे नहीं पता';

  @override
  String get setupOthersSame => 'बाकी सब भी उसी सर्विस में हुआ था';

  @override
  String get setupResetIntervals => 'हर चेक के लिए इसी शेड्यूल के इंटरवल लें';

  @override
  String get setupResetIntervalsHelper =>
      'आपके बदले हुए इंटरवल की जगह ये आ जाएँगे। बंद रखने पर आपके बदलाव बने रहेंगे।';

  @override
  String get setupRoadsLabel => 'आपकी सड़कें';

  @override
  String get setupSave => 'सेव करें और मेरी सर्विस दिखाएँ';

  @override
  String get setupScheduleLabel => 'सर्विस शेड्यूल';

  @override
  String get setupTelemetryNote =>
      'ट्रैफ़िक और ब्रेकिंग आपकी राइड्स से नापी जाती है। इसे सेटिंग्स में बंद कर सकते हैं।';

  @override
  String get setupTitle => 'सर्विस सेटअप';

  @override
  String get shopKindAuthorized => 'सर्विस सेंटर';

  @override
  String get shopKindLocal => 'लोकल मैकेनिक';

  @override
  String get shopKindSelf => 'खुद किया';

  @override
  String get shopNameHint => 'जैसे शर्मा मोटर्स, करोल बाग';

  @override
  String get shopNameLabel => 'कहाँ';

  @override
  String get showAllItems => 'सभी आइटम दिखाएँ';

  @override
  String showMoreVisits(int count) {
    return '$count और दिखाएँ';
  }

  @override
  String get showTrackedOnly => 'सिर्फ़ ट्रैक हो रहे दिखाएँ';

  @override
  String snoozedFor(int days) {
    return 'ठीक है, $days दिन बाद फिर दिखेगा।';
  }

  @override
  String get spendOil => 'इंजन ऑयल और फ़िल्टर';

  @override
  String get spendParts => 'बाकी पार्ट्स और काम';

  @override
  String get spendVisits => 'सर्विसिंग (अलग-अलग हिसाब नहीं)';

  @override
  String get spentLast12Months => 'पिछले 12 महीनों में खर्च';

  @override
  String get statusUnknown => 'पता नहीं';

  @override
  String get today => 'आज';

  @override
  String get undo => 'वापस लें';

  @override
  String get upNext => 'अब अगला';

  @override
  String get visitDetails => 'विज़िट की जानकारी';

  @override
  String get visitPickSomething =>
      'जो काम हुआ, उनमें से कम से कम एक पर टिक करें।';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम लॉग हुए',
      one: '1 आइटम लॉग हुआ',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'कुल बिल (वैकल्पिक)';

  @override
  String get visitUpdated => 'विज़िट अपडेट हो गई';

  @override
  String get warnDaysBefore => 'कितने दिन पहले';

  @override
  String warnKmBefore(String unit) {
    return 'कितने $unit पहले';
  }

  @override
  String get whatWasDone => 'क्या-क्या हुआ';

  @override
  String get odometerPhotoHelper =>
      'आपकी फ़ोटो में जो रीडिंग दिख रही है, वह डालें।';

  @override
  String get forumPulse => 'ताज़ा';

  @override
  String get forumHubs => 'हब';

  @override
  String get pulseFilterAll => 'सभी';

  @override
  String get pulseFilterMyBikes => 'मेरी बाइक्स';

  @override
  String get pulseFilterHelp => 'मदद और समाधान';

  @override
  String get pulseFilterDiy => 'DIY गाइड';

  @override
  String get pulseFilterMostVoted => 'सबसे ज़्यादा वोट';

  @override
  String get pulseFilterSaved => 'सेव की हुई';

  @override
  String get pulseEmptyTitle => 'यहाँ अभी शांति है';

  @override
  String get pulseEmptyBody =>
      'कुछ हब फ़ॉलो करें या गैराज में अपनी बाइक जोड़ें, उनकी ताज़ा चर्चाएँ यहाँ आएँगी।';

  @override
  String get pulseExploreHubs => 'हब देखें';

  @override
  String get pulseNoPostsYet => 'आपके हब में अभी कोई चर्चा नहीं। एक शुरू करें!';

  @override
  String get pulseNoMatches => 'इस फ़िल्टर में अभी कोई पोस्ट नहीं।';

  @override
  String get pulseNoSaved =>
      'किसी पोस्ट को यहाँ सेव करने के लिए उसके बुकमार्क पर टैप करें।';

  @override
  String get savePost => 'पोस्ट सेव करें';

  @override
  String get unsavePost => 'सेव की हुई से हटाएँ';

  @override
  String get searchForumsHint => 'फ़ोरम, ब्रांड, राइडर खोजें';

  @override
  String get startDiscussion => 'चर्चा शुरू करें';

  @override
  String get createRiderClub => 'क्लब बनाएँ';

  @override
  String get yourGarageHubs => 'आपका गैराज';

  @override
  String get garageHubEmpty =>
      'गैराज में अपनी बाइक जोड़ें, फिर सिर्फ़ मालिकों वाली ट्रबलशूटिंग और ट्यूनिंग की चर्चाएँ खुल जाएँगी।';

  @override
  String get openGarage => 'गैराज खोलें';

  @override
  String get askOwners => 'मालिकों से पूछें';

  @override
  String get browseModelBoard => 'बोर्ड देखें';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count थ्रेड',
      one: '1 थ्रेड',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'ब्रांड पैडॉक';

  @override
  String get openPaddock => 'पैडॉक खोलें';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count राइडर',
      one: '1 राइडर',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'विषय बोर्ड';

  @override
  String get communityClubs => 'राइडर क्लब';

  @override
  String get clubMaintainerBadge => 'मेंटेनर';

  @override
  String get boardWrenchBench => 'पाना-पेचकस अड्डा';

  @override
  String get boardWrenchBenchBlurb => 'मेंटेनेंस, सर्विसिंग, घर पर मरम्मत';

  @override
  String get boardSparkPlug => 'स्पार्क प्लग कॉर्नर';

  @override
  String get boardSparkPlugBlurb => 'इलेक्ट्रिकल, बैटरी, ECU ट्यूनिंग';

  @override
  String get boardApexLab => 'एपेक्स लैब';

  @override
  String get boardApexLabBlurb => 'राइडिंग स्किल, ट्रैक डे, कॉर्नरिंग';

  @override
  String get boardTwoStroke => 'टू-स्ट्रोक का धुआँ';

  @override
  String get boardTwoStrokeBlurb => 'क्लासिक 2T, कार्ब, प्रीमिक्स';

  @override
  String get boardEngineRebuild => 'इंजन रीबिल्ड';

  @override
  String get boardEngineRebuildBlurb => 'टॉप एंड, बॉटम एंड, मशीनिंग';

  @override
  String get boardOilReviews => 'ऑयल रिव्यू';

  @override
  String get boardOilReviewsBlurb => 'इंजन ऑयल, ग्रेड, बदलने का इंटरवल';

  @override
  String get boardDirtTrails => 'कच्चे रास्ते और ट्रेल';

  @override
  String get boardDirtTrailsBlurb => 'ऑफ़-रोड बाइक और ट्रेल राइडिंग';

  @override
  String get boardMileageLab => 'माइलेज लैब';

  @override
  String get boardMileageLabBlurb => 'माइलेज के टिप्स और असली आँकड़े';

  @override
  String openBrandForumNamed(String brand) {
    return '\"$brand\" ब्रांड का फ़ोरम खोलें';
  }

  @override
  String get forumPostTypeLabel => 'पोस्ट का प्रकार';

  @override
  String get forumPostTypeTroubleshoot => 'दिक्कत का हल';

  @override
  String get forumPostTypeDiyGuide => 'DIY गाइड';

  @override
  String get forumPostTypeGearReview => 'गियर रिव्यू';

  @override
  String get forumPostTypeGeneral => 'जनरल';

  @override
  String get forumTagSolved => 'हल हो गया';

  @override
  String get forumTagHelpNeeded => 'मदद चाहिए';

  @override
  String get forumTagGuide => 'गाइड';

  @override
  String get forumTagGear => 'गियर';

  @override
  String get forumAttachMyBike => 'इस पोस्ट पर मेरी बाइक दिखाएँ';

  @override
  String get forumNoBikeToAttach =>
      'अपनी पोस्ट पर बाइक दिखाने के लिए गैराज में बाइक जोड़ें।';

  @override
  String get forumAttachmentRide => 'राइड का सार';

  @override
  String get forumAttachmentMaintenance => 'सर्विस लॉग';

  @override
  String get forumRemoveAttachment => 'अटैचमेंट हटाएँ';

  @override
  String attachmentSharedFrom(String name) {
    return '$name के अपने लॉग से शेयर किया गया।';
  }

  @override
  String get forumAcceptedSolution => 'चुना गया समाधान';

  @override
  String get forumAcceptSolution => 'समाधान चुनें';

  @override
  String get forumUnacceptSolution => 'समाधान से हटाएँ';

  @override
  String get forumMarkSolved => 'हल हुआ मार्क करें';

  @override
  String get forumReopen => 'फिर से खोलें';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'समाधान अपडेट नहीं हुआ: $e';
  }

  @override
  String get shareToForum => 'फ़ोरम पर शेयर करें';

  @override
  String rideAttachmentTitle(String date) {
    return '$date की राइड';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'फ़ोटो जोड़ें ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count पोस्ट',
      one: '1 पोस्ट',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'फ़ोटो अपलोड नहीं हो सकीं: $e';
  }

  @override
  String get chatTyping => 'टाइप कर रहे हैं…';

  @override
  String get signOutFailed => 'साइन आउट नहीं हो सका। दोबारा कोशिश करें।';

  @override
  String get deleteAccountFailed =>
      'आपका अकाउंट डिलीट नहीं हो सका। दोबारा कोशिश करें।';

  @override
  String get deleteAccountOffline =>
      'कनेक्शन नहीं है। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get updateRequiredTitle => 'अपडेट ज़रूरी है';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ का यह वर्शन अब सर्वर के साथ काम नहीं करता। ऐप इस्तेमाल करते रहने के लिए नया वर्शन इंस्टॉल करें।';

  @override
  String get updateRequiredAction => 'नया वर्शन लें';

  @override
  String get updateRequiredPlayAction => 'Google Play पर अपडेट करें';

  @override
  String get updateRequiredExportRides => 'मेरी राइड्स एक्सपोर्ट करें';

  @override
  String get updateRequiredNoRidesToExport =>
      'इस फ़ोन पर एक्सपोर्ट करने के लिए कोई राइड नहीं है।';

  @override
  String get sideloadBlockedTitle =>
      'ThrottleIQ को Google Play से इंस्टॉल करें';

  @override
  String get sideloadBlockedBody =>
      'ThrottleIQ की यह कॉपी Google Play से इंस्टॉल नहीं हुई (जैसे, आपकी डाउनलोड की या खुद बनाई APK), इसलिए यह सर्वर से नहीं जुड़ सकती। इसे Google Play से इंस्टॉल करें, या डेमो मोड में देख लें।';

  @override
  String get sideloadBlockedPlayAction => 'Play Store खोलें';

  @override
  String get sideloadBlockedTesting =>
      'आपके फ़ोन पर Google Play नहीं है? मदद के लिए हमें WhatsApp (01327045005) पर मैसेज करें।';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsApp पर मैसेज करें';

  @override
  String get sideloadBlockedDemoAction => 'डेमो मोड देखें';

  @override
  String get reauthRequiredTitle => 'पुष्टि करें कि यह आप ही हैं';

  @override
  String get reauthRequiredBody =>
      'आपकी सुरक्षा के लिए, अकाउंट डिलीट करने से पहले अपना पासवर्ड डालकर पुष्टि करें।';

  @override
  String get reauthWrongPassword => 'यह पासवर्ड गलत है।';

  @override
  String get reauthFailed =>
      'आपकी पहचान की पुष्टि नहीं हो सकी। अकाउंट डिलीट नहीं हुआ।';

  @override
  String get navGarageLabel => 'गैराज';

  @override
  String get archiveAlsoDelete => 'यह भी डिलीट करें (वैकल्पिक):';

  @override
  String get archiveOptSharedRides => 'शेयर की हुई राइड्स';

  @override
  String get archiveOptSharedRidesHint =>
      'इस बाइक की राइड्स कम्युनिटी फ़ीड से हट जाएँगी।';

  @override
  String get archiveOptMiles => 'ऐप की गिनी दूरी';

  @override
  String get archiveOptMilesHint =>
      'इस बाइक की दूरी और राइड की गिनती रीसेट हो जाएगी। राइड्स आपकी हिस्ट्री में रहेंगी।';

  @override
  String get archiveOptServiceLogs => 'सर्विस लॉग';

  @override
  String get archiveOptServiceLogsHint =>
      'इस बाइक की सर्विस हिस्ट्री डिलीट हो जाएगी।';

  @override
  String get archiveOptPhotos => 'फ़ोटो';

  @override
  String get archiveOptPhotosHint =>
      'बाइक की फ़ोटो और सर्विस की रसीदें हट जाएँगी।';

  @override
  String get archiveBikeConfirm => 'बाइक आर्काइव करें';

  @override
  String get bikeArchivedTitle => 'बाइक आर्काइव हो गई';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike आर्काइव हो गई है। आज से तीन महीने बाद, $date को यह बाइक, इसकी सभी राइड्स और लॉग हमेशा के लिए डिलीट हो जाएँगे। तब तक आप इसे आर्काइव से निकाल सकते हैं, इसके डेटा की कॉपी डाउनलोड कर सकते हैं, या इसे अभी डिलीट कर सकते हैं।';
  }

  @override
  String get downloadLocalCopy => 'फ़ोन पर कॉपी डाउनलोड करें';

  @override
  String get deleteNowAction => 'अभी डिलीट करें';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन',
      one: '1 दिन',
      zero: 'एक दिन से कम',
    );
    return '$_temp0 में डिलीट होगी';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'एक्सपोर्ट नहीं हो सका: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'शेयर की हुई राइड्स नहीं हट सकीं, इसलिए बाइक आर्काइव नहीं हुई। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get badgeHowToEarn => 'यह कैसे मिलेगा';

  @override
  String badgeEarnedOn(String date) {
    return '$date को मिला';
  }

  @override
  String get badgeEarnedStatus => 'मिल गया';

  @override
  String get badgeLockedStatus => 'लॉक है';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit बाकी';
  }

  @override
  String get badgeShareAction => 'शेयर करें';

  @override
  String badgeShareText(String badge) {
    return 'मुझे ThrottleIQ पर $badge बैज मिला है।';
  }

  @override
  String get badgeViewDetails => 'जानकारी के लिए टैप करें';

  @override
  String tourStepCounter(int current, int total) {
    return 'स्टेप $current / $total';
  }

  @override
  String get tourBack => 'वापस';

  @override
  String get tourNext => 'आगे';

  @override
  String get tourFinish => 'राइड पर चलें';

  @override
  String get tourShowMeLive => 'मुझे स्क्रीन दिखाएँ';

  @override
  String get tourRecordTitle => 'रेडी, सेट, राइड';

  @override
  String get tourRecordSubtitle =>
      'सब कुछ \"रिकॉर्ड\" टैब से शुरू होता है: बाइक चुनें, कैसे राइड करनी है यह चुनें, और निकल पड़ें।';

  @override
  String get tourRecordBikeTitle => 'आपकी एक्टिव बाइक';

  @override
  String get tourRecordBikeBody =>
      'यह राइड ऊपर वाले कार्ड की बाइक में गिनी जाएगी। बाइक बदलने के लिए उस पर टैप करें।';

  @override
  String get tourRecordModeTitle => 'सोलो या ग्रुप';

  @override
  String get tourRecordModeBody =>
      'अकेले राइड करें, या ग्रुप राइड शुरू करके दोस्तों को बुलाएँ या जुड़ने का कोड शेयर करें।';

  @override
  String get tourRecordStartTitle => 'दबाकर शुरू करें';

  @override
  String get tourRecordStartBody =>
      'स्टार्ट रिंग को दबाए रखें, ताकि गलती से टैप होने पर राइड शुरू न हो।';

  @override
  String get tourCockpitTitle => 'आपका लाइव कॉकपिट';

  @override
  String get tourCockpitSubtitle =>
      'राइड शुरू होते ही स्क्रीन पर कॉकपिट आ जाता है, जिसे एक नज़र में पढ़ सकते हैं।';

  @override
  String get tourCockpitLocation => 'रिकॉर्ड › राइड शुरू करें';

  @override
  String get tourCockpitGaugesTitle => 'एक नज़र में स्पीड';

  @override
  String get tourCockpitGaugesBody =>
      'बड़े अक्षरों में लाइव स्पीड, दूरी और औसत स्पीड, जो हैंडलबार माउंट से भी पढ़ी जा सके। कभी भी रोकें, फिर शुरू करें या खत्म करें।';

  @override
  String get tourCockpitShareTitle => 'अपनी लाइव लोकेशन शेयर करें';

  @override
  String get tourCockpitShareBody =>
      'घरवालों को लाइव लिंक भेजें, ताकि वे आपकी राइड देख सकें। राइड खत्म होते ही यह बंद हो जाता है।';

  @override
  String get tourCockpitSafetyTitle => 'राइड अलर्ट';

  @override
  String get tourCockpitSafetyBody =>
      'ओवरस्पीड, हार्ड ब्रेकिंग और थकान पर चेतावनी पाएँ। ThrottleIQ अभी एक्सीडेंट नहीं पहचानता और आपकी ओर से किसी से संपर्क नहीं करता।';

  @override
  String get tourAutoTitle => 'ऑटो ट्रैकिंग';

  @override
  String get tourAutoSubtitle =>
      'स्टार्ट दबाना भूल गए? ThrottleIQ आपकी राइड पहचानकर उसे लॉग कर सकता है।';

  @override
  String get tourAutoLocation => 'गैराज › सेटिंग्स';

  @override
  String get tourAutoDetectTitle => 'बस एक बार चालू करें';

  @override
  String get tourAutoDetectBody =>
      'सेटिंग्स में \"राइड अपने आप पहचानें\" चालू करें, फिर राइड पर निकलते ही रिकॉर्डिंग अपने आप शुरू हो जाती है।';

  @override
  String get tourAutoFilterTitle => 'छोटी ट्रिप छोड़ देता है';

  @override
  String get tourAutoFilterBody =>
      'पैदल चलना और बहुत छोटी ट्रिप छोड़ दी जाती हैं। बस या कार की ट्रिप फिर भी रिकॉर्ड हो सकती है: उसे डिलीट करें, उसकी दूरी बाइक से घट जाएगी।';

  @override
  String get tourAutoHistoryTitle => 'पहचानी राइड्स देखें';

  @override
  String get tourAutoHistoryBody =>
      'पहचानी गई राइड्स आपकी \"राइड्स\" लिस्ट में दिखती हैं। देखने या डिलीट करने के लिए उसे खोलें।';

  @override
  String get tourRidesTitle => 'आपकी राइडिंग, आँकड़ों में';

  @override
  String get tourRidesSubtitle =>
      '\"राइड्स\" टैब हर ट्रिप को ट्रेंड, स्कोर और बैज में बदल देता है।';

  @override
  String get tourRidesScoreTitle => 'स्कोर और राइडर रैंक';

  @override
  String get tourRidesScoreBody =>
      'स्कोर बताता है कि आप कितना स्मूद चलाते हैं। जितनी दूरी तय करेंगे, रैंक उतनी बढ़ेगी।';

  @override
  String get tourRidesChartsTitle => 'ट्रेंड चार्ट';

  @override
  String get tourRidesChartsBody =>
      'समय के साथ दूरी और स्पीड देखने के लिए \"एनालिटिक्स\" टैब खोलें। \"हिस्ट्री\" में \"सभी राइड्स\" खोलकर उन्हें क्रम में लगाएँ और किसी भी राइड का सार देखें।';

  @override
  String get tourRidesBadgesTitle => 'बैज';

  @override
  String get tourRidesBadgesBody =>
      'अपनी प्रोफ़ाइल खोलने के लिए \"आपका सफ़र\" के बगल में अपनी फ़ोटो पर टैप करें। आपके बैज वहीं हैं; कोई बैज कैसे मिलेगा, यह देखने के लिए उस पर टैप करें।';

  @override
  String get tourGarageTitle => 'आपका गैराज';

  @override
  String get tourGarageSubtitle =>
      'आपकी हर बाइक, सबकी अपनी राइड्स, दूरी और सर्विस हिस्ट्री के साथ।';

  @override
  String get tourGarageActiveTitle => 'एक्टिव बाइक चुनें';

  @override
  String get tourGarageActiveBody =>
      'नई राइड्स और किलोमीटर एक्टिव बाइक में जुड़ते हैं। इसे कभी भी बदलें।';

  @override
  String get tourGarageDetailTitle => 'आपकी बाइक का पेज';

  @override
  String get tourGarageDetailBody =>
      'बाइक पर टैप करके उसका सर्विस पेज खोलें: चेक, पेट्रोल और राइड्स। फ़ोटो और स्पेक ⋮ मेन्यू से एडिट करें।';

  @override
  String get tourGarageArchiveTitle => 'पुरानी बाइक आर्काइव करें';

  @override
  String get tourGarageArchiveBody =>
      'बाइक बेच दी? उसे आर्काइव करें। वह 90 दिन तक \"आर्काइव की हुई बाइक्स\" में रहती है, और तब तक आप उसे आर्काइव से निकाल सकते हैं।';

  @override
  String get tourMaintenanceTitle => 'समय पर सर्विस';

  @override
  String get tourMaintenanceSubtitle =>
      'आप जितने किलोमीटर सच में चलाते हैं, उसी हिसाब से सर्विस रिमाइंडर।';

  @override
  String get tourMaintenanceLocation => 'गैराज › सर्विस';

  @override
  String get tourMaintenanceDueTitle => 'क्या ड्यू है, एक नज़र में';

  @override
  String get tourMaintenanceDueBody =>
      'ऑयल, चेन, ब्रेक वगैरह, हर एक की अगली सर्विस तक की गिनती, रंगों से साफ़।';

  @override
  String get tourMaintenanceOdoTitle => 'ओडोमीटर सिंक करें';

  @override
  String get tourMaintenanceOdoBody =>
      'हर गिनती सही रहे, इसके लिए कभी-कभी बाइक के ओडोमीटर की असली रीडिंग डालें।';

  @override
  String get tourMaintenanceLogTitle => 'सर्विस लॉग करें';

  @override
  String get tourMaintenanceLogBody =>
      'जो काम हुआ उसे दर्ज करें, गिनती फिर से शुरू हो जाएगी।';

  @override
  String get tourPlacesTitle => 'राइडर्स की जगहें';

  @override
  String get tourPlacesSubtitle =>
      'आपके आसपास पेट्रोल पंप, गैराज, पार्ट्स और बैठने के अड्डे, मैप पर या लिस्ट में।';

  @override
  String get tourPlacesMapTitle => 'मैप और फ़िल्टर';

  @override
  String get tourPlacesMapBody =>
      'कैटेगरी से फ़िल्टर करें, मैप और लिस्ट के बीच बदलें, और किसी भी जगह का रास्ता देखें।';

  @override
  String get tourPlacesSavedTitle => 'सेव की हुई जगहें';

  @override
  String get tourPlacesSavedBody =>
      'बुकमार्क की हुई जगहें देखने के लिए \"सभी\" के बगल में \"सेव की हुई\" पर टैप करें। ये ऑफ़लाइन भी चलती हैं।';

  @override
  String get tourPlacesAddTitle => 'जगह जोड़ें';

  @override
  String get tourPlacesAddBody =>
      'कोई अच्छा मैकेनिक जानते हैं? उसे जोड़ें, और दूसरे राइडर की मदद के लिए जगहों को रेट करें।';

  @override
  String get tourSocialTitle => 'साथ में राइड';

  @override
  String get tourSocialSubtitle =>
      'राइड शेयर करें, राइडर ढूँढें और बाइक की बातें करें, सब एक जगह।';

  @override
  String get tourSocialFeedTitle => 'राइड फ़ीड और राइडर्स';

  @override
  String get tourSocialFeedBody =>
      'शेयर की हुई राइड्स देखें, फ़ॉलो करने के लिए राइडर ढूँढें, और उन्हें सीधे मैसेज करें।';

  @override
  String get tourSocialForumsTitle => 'फ़ोरम';

  @override
  String get tourSocialForumsBody =>
      'मॉडिफ़िकेशन, दिक्कतों और मीटअप के लिए बाइक मॉडल के फ़ोरम।';

  @override
  String get tourSocialGroupTitle => 'ग्रुप राइड';

  @override
  String get tourSocialGroupBody =>
      'लाइव मैप पर पूरे ग्रुप के साथ चलें, और पुश-टू-टॉक से सबसे बात करें।';

  @override
  String get tourProfileTitle => 'आपकी राइडर प्रोफ़ाइल';

  @override
  String get tourProfileSubtitle =>
      'आपका पब्लिक पेज: आँकड़े, गैराज, फ़ॉलोअर और आप किसे फ़ॉलो करते हैं।';

  @override
  String get tourProfileLocation => 'गैराज › प्रोफ़ाइल देखें';

  @override
  String get tourProfileQrTitle => 'QR से फ़ॉलो';

  @override
  String get tourProfileQrBody =>
      'अपना QR कोड दिखाएँ, ताकि साथी राइडर एक स्कैन में आपको फ़ॉलो कर सके, या उनका स्कैन करें।';

  @override
  String get tourProfilePrivacyTitle => 'कौन क्या देखे, आप तय करें';

  @override
  String get tourProfilePrivacyBody =>
      '\"प्रोफ़ाइल एडिट करें\" में तय करें कि आपकी प्रोफ़ाइल और बाइक्स कौन देख सकता है।';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR मेडिकल कार्ड';

  @override
  String get tourProfileSafeQrBody =>
      'मौके पर मदद करने वालों के लिए, सेटिंग्स में अपने ब्लड ग्रुप और इमरजेंसी कॉन्टैक्ट वाला स्कैन होने वाला कार्ड बनाएँ।';

  @override
  String get tourForumsFindTitle => 'अपनी बाइक का फ़ोरम ढूँढें';

  @override
  String get tourForumsFindBody =>
      'सबसे पहले हाल की पोस्ट खुलती हैं। अपनी बाइक का फ़ोरम, ब्रांड और विषय बोर्ड देखने के लिए थोड़ा स्क्रॉल करें, या बाइक या विषय से खोजें।';

  @override
  String get tourForumsAskTitle => 'पूछें और बताएँ';

  @override
  String get tourForumsAskBody =>
      'किसी दिक्कत के बारे में पूछने या DIY गाइड या गियर रिव्यू शेयर करने के लिए \"पोस्ट\" पर टैप करें। जिस जवाब से दिक्कत दूर हुई, वह समाधान के तौर पर मार्क होता है।';

  @override
  String get tourForumsBikeTitle => 'अपनी बाइक दिखाएँ';

  @override
  String get tourForumsBikeBody =>
      'पोस्ट के साथ अपनी बाइक या सर्विस लॉग जोड़ें, ताकि सबको ठीक-ठीक पता हो कि आप क्या चलाते हैं।';

  @override
  String get tourGarageSubtitleNoTracking =>
      'आपकी हर बाइक, सबके अपने ओडोमीटर और सर्विस हिस्ट्री के साथ।';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'सर्विस पेज एक्टिव बाइक पर खुलता है। इसे कभी भी बदलें।';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'बाइक पर टैप करके उसका सर्विस पेज खोलें: चेक और पेट्रोल। फ़ोटो और स्पेक ⋮ मेन्यू से एडिट करें।';

  @override
  String get tourProfileSubtitleNoSocial => 'आपका पब्लिक पेज: आँकड़े और गैराज।';

  @override
  String get fuelTitle => 'पेट्रोल';

  @override
  String get fuelLogTitle => 'पेट्रोल लॉग';

  @override
  String get fuelAddTitle => 'पेट्रोल लॉग करें';

  @override
  String get fuelEditTitle => 'एंट्री एडिट करें';

  @override
  String get fuelLitersLabel => 'लीटर';

  @override
  String get fuelGallonsLabel => 'गैलन';

  @override
  String get fuelKmAgoLabel => 'कितने km पहले भरवाया? (वैकल्पिक)';

  @override
  String get fuelMilesAgoLabel => 'कितने मील पहले भरवाया? (वैकल्पिक)';

  @override
  String get fuelKmAgoHint =>
      'लॉग करना भूल गए? उसके बाद चले km डालें, ओडोमीटर उतना पीछे सेट हो जाएगा।';

  @override
  String get fuelMilesAgoHint =>
      'लॉग करना भूल गए? उसके बाद चले मील डालें, ओडोमीटर उतना पीछे सेट हो जाएगा।';

  @override
  String get unitLitre => 'L';

  @override
  String get unitGallon => 'गैलन';

  @override
  String get unitKmPerLitre => 'km/L';

  @override
  String get unitMpg => 'mpg';

  @override
  String get unitMi => 'मील';

  @override
  String get unitMph => 'mph';

  @override
  String widgetServiceIn(String item, String when) {
    return '$item $when में';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item $when ओवरड्यू';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item अभी ड्यू';
  }

  @override
  String get widgetServiceFallback => 'सर्विस';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'अभी डेटा नहीं';

  @override
  String get widgetNoServiceData => 'अभी सर्विस डेटा नहीं';

  @override
  String get widgetNoBike => 'अभी कोई बाइक नहीं';

  @override
  String get widgetNoFuelData => 'पेट्रोल लॉग खाली है';

  @override
  String widgetStreakDays(int count) {
    return 'लगातार $count दिन';
  }

  @override
  String get fuelTotalCostLabel => 'कुल पैसे दिए';

  @override
  String get fuelPricePerLiterLabel => 'प्रति लीटर दाम';

  @override
  String get fuelPriceHint =>
      'लीटर, कुल पैसे और प्रति लीटर दाम में से कोई दो भरें; तीसरा अपने आप निकल आएगा।';

  @override
  String get fuelPriceHintGallons =>
      'गैलन, कुल पैसे और प्रति गैलन दाम में से कोई दो भरें; तीसरा अपने आप निकल आएगा।';

  @override
  String get fuelFullTankLabel => 'टैंक फ़ुल करवाया';

  @override
  String fuelFullTankHint(String unit) {
    return '$unit निकालने के लिए ज़रूरी। थोड़ा ही भरवाया हो तो बंद करें।';
  }

  @override
  String get fuelStationLabel => 'पेट्रोल पंप (वैकल्पिक)';

  @override
  String get fuelSave => 'एंट्री सेव करें';

  @override
  String get fuelSaved => 'पेट्रोल एंट्री सेव हो गई';

  @override
  String get fuelUpdated => 'पेट्रोल एंट्री अपडेट हो गई';

  @override
  String get fuelSaveFailed =>
      'पेट्रोल एंट्री सेव नहीं हो सकी। दोबारा कोशिश करें।';

  @override
  String get fuelDeleteTitle => 'यह पेट्रोल एंट्री डिलीट करें?';

  @override
  String get fuelDeleteBody => 'यह इस फ़ोन और आपके बैकअप से हट जाएगी।';

  @override
  String get fuelDeleted => 'पेट्रोल एंट्री डिलीट हो गई';

  @override
  String get fuelMoneyRequired => 'कुल पैसे या प्रति लीटर दाम डालें';

  @override
  String get fuelMoneyRequiredGallons => 'कुल पैसे या प्रति गैलन दाम डालें';

  @override
  String get fuelOdometerBelowEarlier =>
      'पहले की पेट्रोल एंट्री के ओडोमीटर से कम है';

  @override
  String get visitOdometerBelowEarlier =>
      'पहले की विज़िट की रीडिंग से कम है। अगर ओडोमीटर बदला गया है, तो आप फिर भी सेव कर सकते हैं।';

  @override
  String get fuelOdometerAboveLater =>
      'बाद की पेट्रोल एंट्री के ओडोमीटर से ज़्यादा है';

  @override
  String get fuelEmptyTitle => 'अभी कोई पेट्रोल एंट्री नहीं';

  @override
  String fuelEmptyBody(String unit) {
    return 'असली $unit और पेट्रोल का खर्च देखने के लिए हर बार पेट्रोल भरवाने पर लॉग करें।';
  }

  @override
  String get fuelPartial => 'फ़ुल नहीं';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'औसत $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'पिछला $unit';
  }

  @override
  String get fuelTotalSpent => 'पेट्रोल का खर्च';

  @override
  String get fuelTotalLiters => 'लीटर';

  @override
  String fuelCostPerKm(String unit) {
    return 'प्रति $unit खर्च';
  }

  @override
  String get fuelAvgPrice => 'औसत दाम/L';

  @override
  String get fuelAvgPriceGallon => 'औसत दाम/गैलन';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार भरवाया',
      one: '1 बार भरवाया',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'दो बार टैंक फ़ुल करवाने के बाद $unit दिखेगा।';
  }

  @override
  String fuelCardNone(String unit) {
    return 'अभी कोई पेट्रोल एंट्री नहीं। $unit ट्रैक करने के लिए एक लॉग करें।';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'औसत $efficiency $unit · पिछली बार $date को भरवाया';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'पिछली बार $date को भरवाया';
  }

  @override
  String get archiveOptFuelLogs => 'पेट्रोल लॉग';

  @override
  String get archiveOptFuelLogsHint =>
      'इस बाइक की पेट्रोल हिस्ट्री डिलीट हो जाएगी।';

  @override
  String get chartFuelSpend => 'हर महीने पेट्रोल का खर्च';

  @override
  String get chartFuelEfficiency => 'माइलेज';

  @override
  String get chartFuelCostPerKm => 'प्रति km पेट्रोल का खर्च';

  @override
  String get chartFuelGallons => 'हर महीने गैलन';

  @override
  String get chartFuelLiters => 'हर महीने लीटर';

  @override
  String get fuelChartEmptyHint => 'इसे देखने के लिए पेट्रोल लॉग करें';

  @override
  String get analyticsColMonth => 'महीना';

  @override
  String get analyticsColFillUps => 'पेट्रोल भरवाया';

  @override
  String get analyticsColDistance => 'दूरी';

  @override
  String insightPeakMonth(String value, String month) {
    return 'आपका सबसे ज़्यादा $value रहा, $month में।';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार',
      one: '1 बार',
    );
    return 'फ़ुल टैंक से फ़ुल टैंक तक $_temp0 का औसत $value।';
  }

  @override
  String get insightFuelNeedFullFills =>
      'इसे नापने के लिए दो बार फ़ुल टैंक भरवाकर लॉग करें।';

  @override
  String get oemGuideTitle => 'राइड की रिकॉर्डिंग चालू रखें';

  @override
  String oemGuideIntro(String brand) {
    return '$brand फ़ोन बैटरी बचाने के लिए बैकग्राउंड में ऐप बंद कर देते हैं, जिससे राइड बीच में कट सकती है। ये तीन सेटिंग्स बस एक बार बदलें।';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQ के लिए ऑटोस्टार्ट (Autostart, Auto-launch या Background start) चालू करें।';

  @override
  String get oemGuideOpenAutostart => 'ऑटोस्टार्ट सेटिंग्स खोलें';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQ की ऐप जानकारी में बैटरी को \"कोई प्रतिबंध नहीं\" (No restrictions) या \"बैकग्राउंड गतिविधि की अनुमति दें\" (Allow background activity) पर सेट करें।';

  @override
  String get oemGuideStepLock =>
      'हाल के ऐप्स में ThrottleIQ को लॉक करें (उसके कार्ड को देर तक दबाएँ या नीचे खींचें), ताकि ऐप्स साफ़ करने पर यह बंद न हो।';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brand फ़ोन के लिए स्टेप-बाय-स्टेप गाइड';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brand पर राइड बीच में कट जाती है?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return '$brand फ़ोन बैटरी बचाने के लिए राइड के बीच में ThrottleIQ बंद कर सकते हैं। तीन सेटिंग्स से यह रुक जाता है, और एक मिनट लगता है।';
  }

  @override
  String get oemGuideShowMe => 'मुझे दिखाएँ';

  @override
  String get oemGuideStepSleepingApps =>
      'बैटरी (डिवाइस केयर) → बैकग्राउंड उपयोग सीमाएँ (Background usage limits) में जाकर ThrottleIQ को Sleeping apps और Deep sleeping apps से हटाएँ।';

  @override
  String get oemGuideOpenBatterySettings => 'बैटरी सेटिंग्स खोलें';

  @override
  String get oemGuideSettingsTitle => 'राइड बार-बार रुक जाती है?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return '$brand फ़ोन पर रिकॉर्डिंग चालू रखने वाली बैटरी सेटिंग्स';
  }

  @override
  String get oemGuideIntroGeneric =>
      'कुछ फ़ोन बैटरी बचाने के लिए बैकग्राउंड में ऐप बंद कर देते हैं, जिससे राइड बीच में कट सकती है। अगर ऐसा बार-बार हो, तो ये तीन सेटिंग्स बस एक बार बदलें।';

  @override
  String get oemGuideMoreHelpGeneric =>
      'दूसरे फ़ोन के लिए स्टेप-बाय-स्टेप गाइड';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'आपके फ़ोन पर रिकॉर्डिंग चालू रखने वाली बैटरी सेटिंग्स';

  @override
  String get yourThrottleIqSection => 'आपका ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'वही रखें जो आप इस्तेमाल करते हैं। किसी चीज़ को बंद करने पर वह छिप जाती है और डेटा लेना बंद कर देती है। कुछ भी डिलीट नहीं होता, इसलिए आप उसे कभी भी फिर चालू कर सकते हैं।';

  @override
  String get communityFieldLabel => 'कम्युनिटी';

  @override
  String get communityFullLabel => 'सब कुछ';

  @override
  String get communityFullDescription => 'राइड्स, राइडर और फ़ोरम';

  @override
  String get communityForumsLabel => 'सिर्फ़ फ़ोरम';

  @override
  String get communityForumsDescription => 'न फ़ीड, न राइडर्स';

  @override
  String get communityOffLabel => 'बंद';

  @override
  String get communityOffDescription => 'कोई कम्युनिटी नहीं';

  @override
  String get placesModuleTitle => 'जगहें और रूट';

  @override
  String get placesModuleSubtitle =>
      'पेट्रोल, मैकेनिक, पुलिस चेकिंग और सेव किए रूट';

  @override
  String get rideTrackingModuleTitle => 'राइड ट्रैकिंग';

  @override
  String get rideTrackingModuleSubtitle =>
      'रिकॉर्डिंग, राइड एनालिटिक्स और ऑटोमैटिक ओडोमीटर। आपकी लोकेशन इस्तेमाल करता है।';

  @override
  String get moduleKeepOnAction => 'चालू रखें';

  @override
  String get moduleTurnOffAction => 'बंद करें';

  @override
  String get communityForumsOnlyWarningTitle => 'राइड्स और राइडर छिपाएँ?';

  @override
  String get communityForumsOnlyWarningBody =>
      'आपको दूसरों की शेयर की हुई राइड्स नहीं दिखेंगी, और आप किसी को फ़ॉलो या मैसेज नहीं कर सकेंगे, न ग्रुप राइड कर सकेंगे। सड़क बंद होने की खबर अक्सर सबसे पहले उसी रास्ते के राइडर देते हैं।';

  @override
  String get communityOffWarningTitle => 'कम्युनिटी बंद करें?';

  @override
  String get communityOffWarningBody =>
      'आपको फ़ोरम भी नहीं दिखेंगे, जहाँ बिल्कुल आपकी वाली बाइक के मालिक सवालों के जवाब देते हैं और समाधान शेयर करते हैं। आपने जो पहले पोस्ट किया है, वह बना रहेगा।';

  @override
  String get placesOffWarningTitle => '\"जगहें\" बंद करें?';

  @override
  String get placesOffWarningBody =>
      'आपको राइडर्स की जोड़ी या OpenStreetMap से आई जगहें (पेट्रोल पंप, मैकेनिक, पुलिस चेकिंग, स्पीड कैमरे) और अपने सेव किए रूट नहीं दिखेंगे।';

  @override
  String get rideTrackingOffWarningTitle => 'राइड ट्रैकिंग बंद करें?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ आपकी लोकेशन का इस्तेमाल बंद कर देगा। राइड रिकॉर्डिंग, एनालिटिक्स और ट्रिप की पहचान बंद हो जाएँगी, और सर्विस रिमाइंडर सिर्फ़ आपकी डाली ओडोमीटर रीडिंग से चलेंगे। आपकी पुरानी राइड्स बनी रहेंगी।';

  @override
  String get rideTrackingOffDuringRide =>
      'राइड ट्रैकिंग बंद करने से पहले अपनी राइड खत्म करें।';

  @override
  String get modulesUpdatedSnack =>
      'हो गया। अब आपके टैब में वही दिखता है जो आप इस्तेमाल करते हैं।';

  @override
  String get simpleRidesWeekTitle => 'पिछले 7 दिन';

  @override
  String get simpleRidesListTitle => 'आपकी राइड्स';

  @override
  String get simpleRidesFuel => 'पेट्रोल का खर्च (अनुमान)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'पिछले 7 दिनों में हर दिन चले किलोमीटर: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'पेट्रोल करीब $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours घंटे $minutes मिनट';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String get simpleRidesEmptyTitle => 'अभी कोई राइड नहीं';

  @override
  String get simpleRidesEmptyBody =>
      'राइड शुरू करें, वह दूरी, समय और पेट्रोल के खर्च के साथ यहाँ दिखेगी।';

  @override
  String get simpleRidesStartRide => 'राइड शुरू करें';

  @override
  String get simpleRidesNoBikeTitle => 'पहले अपनी बाइक जोड़ें';

  @override
  String get simpleRidesNoBikeBody =>
      'राइड्स आपकी बाइक में सेव होती हैं, इसलिए शुरू करने के लिए उसे जोड़ें।';

  @override
  String get simpleRidesAddBike => 'बाइक जोड़ें';

  @override
  String get simpleRidesDistance => 'दूरी';

  @override
  String get simpleRidesTime => 'समय';

  @override
  String get simpleRidesTopSpeed => 'टॉप स्पीड';

  @override
  String get simpleRidesAvgSpeed => 'औसत स्पीड';

  @override
  String get simpleRidesNotFound => 'यह राइड इस फ़ोन पर नहीं है।';

  @override
  String get simpleBikeChecksTitle => 'सर्विस';

  @override
  String get simpleBikeCheckOk => 'ठीक';

  @override
  String get simpleBikeCheckDone => 'हो गया';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चेक ठीक हैं',
      one: '1 चेक ठीक है',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'अभी कोई चेक सेट नहीं है। बताएँ कि हर एक पिछली बार कब हुआ था, हम याद दिलाएँगे।';

  @override
  String get simpleBikeSetupAction => 'सर्विस सेट करें';

  @override
  String get simpleBikeFuelTitle => 'पेट्रोल हिस्ट्री';

  @override
  String get simpleBikeFuelEmpty => 'अभी कोई पेट्रोल एंट्री नहीं।';

  @override
  String get simpleBikeAddFuel => 'पेट्रोल लॉग करें';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'आसपास ढूँढें';

  @override
  String get simpleBikeNearbyAction =>
      'मेरे आसपास पेट्रोल पंप और मैकेनिक ढूँढें';

  @override
  String get simpleBikeNearbyFuel => 'पेट्रोल पंप';

  @override
  String get simpleBikeNearbyGarage => 'मैकेनिक';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance के अंदर कोई नहीं मिला।';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit दूर';
  }

  @override
  String get simpleBikeNoBikeTitle => 'पहले अपनी बाइक जोड़ें';

  @override
  String get simpleBikeNoBikeBody =>
      'इसके सर्विस चेक, पेट्रोल और कागज़ात यहाँ दिखेंगे।';

  @override
  String get simpleBikeAddBike => 'बाइक जोड़ें';

  @override
  String get simpleModeTitle => 'सिंपल मोड';

  @override
  String get simpleModeSubtitle =>
      'बस ज़रूरी चीज़ें: बड़े बटन, सीधे-सादे नंबर। सब कुछ वापस पाने के लिए इसे कभी भी बंद करें।';

  @override
  String get simpleModeOnTitle => 'सिंपल मोड चालू करें?';

  @override
  String get simpleModeOnBody =>
      'आपको बस ज़रूरी चीज़ें दिखेंगी। फ़ोरम, चैट, राइड फ़ीड, जगहें, रूट और डिटेल वाले आँकड़े छिप जाते हैं, डिलीट नहीं होते। इन्हें वापस पाने के लिए सेटिंग्स में इसे कभी भी बंद करें।';

  @override
  String get simpleModeOnAction => 'सिंपल मोड पर जाएँ';

  @override
  String get simpleModeNavHome => 'होम';

  @override
  String get simpleModeNavBike => 'बाइक';

  @override
  String get simpleModeOffSnack => 'पूरा ऐप वापस आ गया।';

  @override
  String get simpleModeCommunityPeople =>
      'सिंपल मोड में \"राइडर्स\" रहता है: राइडर ढूँढें और फ़ॉलो करें। फ़ोरम, चैट और राइड फ़ीड छिपे रहते हैं।';

  @override
  String get simpleModeCommunityHidden =>
      'सिंपल मोड में कम्युनिटी छिपी रहती है।';

  @override
  String get simpleHomeOpenRide => 'राइड चल रही है: खोलें';

  @override
  String get simpleHomeNoBike =>
      'अपनी राइड्स, पेट्रोल और सर्विस एक जगह देखने के लिए बाइक जोड़ें।';

  @override
  String get simpleHomeNoFuel =>
      'अभी कोई पेट्रोल एंट्री नहीं। खर्च और माइलेज देखने के लिए अगली बार पेट्रोल भरवाकर यहाँ लॉग करें।';

  @override
  String get simpleHomeThisMonth => 'इस महीने';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit चले';
  }

  @override
  String get simpleHomeFuelSpent => 'पेट्रोल पर खर्च';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · अच्छा';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · ठीक-ठाक';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · सामान्य से कम';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'आपका सामान्य माइलेज: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'माइलेज: अभी डेटा काफ़ी नहीं। इसे देखने के लिए दो बार टैंक फ़ुल करवाएँ।';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'माइलेज $kmpl $unit · सही अंदाज़े के लिए एक फ़ुल टैंक और';
  }

  @override
  String get simpleHomeHelp => 'इमरजेंसी';

  @override
  String get simpleHomeHelpTitle => 'इमरजेंसी';

  @override
  String get simpleHomeHelpBody =>
      'परिवार के किसी कॉन्टैक्ट को कॉल करें, या मैसेज से बताएँ कि आप कहाँ हैं। जब तक आप अपने मैसेज ऐप में \"भेजें\" नहीं दबाते, कुछ नहीं भेजा जाता।';

  @override
  String get simpleHomeSendLocation => 'मेरी लोकेशन भेजें';

  @override
  String simpleHomeLocationSms(String link) {
    return 'मुझे मदद चाहिए। मैं यहाँ हूँ: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'आपकी लोकेशन नहीं मिली। देखें कि लोकेशन चालू है, फिर दोबारा कोशिश करें।';

  @override
  String get simpleHomeSmsFailed => 'आपका मैसेज ऐप नहीं खुल सका।';

  @override
  String get simpleHomeNoContacts =>
      'आपने अभी परिवार का कोई कॉन्टैक्ट नहीं जोड़ा।';

  @override
  String get simpleHomeAddContact => 'परिवार का कॉन्टैक्ट जोड़ें';

  @override
  String get simpleHomeContactsFailed =>
      'परिवार के कॉन्टैक्ट लोड नहीं हुए। इंटरनेट देखकर दोबारा कोशिश करें।';

  @override
  String get manualOdometerHint =>
      'राइड्स ट्रैक नहीं हो रहीं, इसलिए सर्विस रिमाइंडर सही रखने के लिए इसे कभी-कभी अपडेट करें।';

  @override
  String get phonePlacementLabel => 'फ़ोन';

  @override
  String get phonePlacementMount => 'माउंट पर';

  @override
  String get phonePlacementPocket => 'जेब में';

  @override
  String get phonePlacementBag => 'बैग में';

  @override
  String get phonePlacementHint =>
      'इससे ऐप को गिरने और झटके में फ़र्क समझने में मदद मिलती है।';

  @override
  String impactQuestionTitle(String time) {
    return '$time पर शायद आप गिरे';
  }

  @override
  String get impactQuestionBody =>
      'आपके फ़ोन को ज़ोर का झटका लगा और फिर वह रुक गया। क्या आप गिरे थे?';

  @override
  String get impactAnswerYes => 'हाँ, गिरे थे';

  @override
  String get impactAnswerPhoneFell => 'नहीं, मेरा फ़ोन गिरा था';

  @override
  String get impactAnswerBump => 'नहीं, बस एक झटका था';

  @override
  String get impactAnswerJump => 'नहीं, जंप या लैंडिंग थी';

  @override
  String get rideTerrainOffRoad => 'ऑफ़-रोड';

  @override
  String get rideTerrainTooltip =>
      'ऑफ़-रोड मोड: जंप की लैंडिंग को गिरना नहीं माना जाता';

  @override
  String get impactAnswerHardStop => 'नहीं, मैंने ज़ोर से ब्रेक लगाया';

  @override
  String get impactAnswerUnsure => 'पक्का नहीं';

  @override
  String get impactFollowUpTitle =>
      'अच्छा है कि आप ठीक हैं। दो छोटे सवाल, जिनसे ऐप सीखता है:';

  @override
  String get impactSeverityLabel => 'कितनी चोट लगी?';

  @override
  String get impactSeverityNone => 'कोई चोट नहीं';

  @override
  String get impactSeverityMinor => 'हल्की चोट';

  @override
  String get impactSeverityMedical => 'इलाज की ज़रूरत पड़ी';

  @override
  String get impactSurfaceLabel => 'सड़क कैसी थी';

  @override
  String get surfacePaved => 'पक्की';

  @override
  String get surfaceBroken => 'टूटी सड़क';

  @override
  String get surfaceDirt => 'कच्ची';

  @override
  String get surfaceGravel => 'बजरी';

  @override
  String get surfaceWet => 'गीली';

  @override
  String get surfaceRailCrossing => 'रेलवे फाटक';

  @override
  String get surfaceSpeedBump => 'स्पीड ब्रेकर';

  @override
  String get impactSaveAnswer => 'सेव करें';

  @override
  String get impactThanks => 'शुक्रिया — इससे मदद मिलती है।';

  @override
  String get reportCrashAction => 'एक्सीडेंट या गिरने की रिपोर्ट करें';

  @override
  String get reportCrashTitle => 'यह कब हुआ?';

  @override
  String get reportCrashBody =>
      'स्लाइडर को उस पल पर लाएँ जब आप गिरे थे। इससे ऐप उन मौकों से सीखता है जो उसने नहीं पकड़े।';

  @override
  String get reportCrashSaved => 'रिपोर्ट हो गई। शुक्रिया।';

  @override
  String get crashResearchTitle =>
      'एक्सीडेंट की पहचान बेहतर बनाने में मदद करें';

  @override
  String get crashResearchDesc =>
      'गिरने के बारे में आपके जवाब और उस समय की सेंसर रीडिंग शेयर करता है, आपके नाम या सटीक लोकेशन के बिना (सिर्फ़ करीब 1 km का इलाका)। यह शुरू में बंद रहता है।';

  @override
  String get editRide => 'राइड एडिट करें';

  @override
  String get seeMore => 'और देखें';

  @override
  String get deleteRide => 'राइड डिलीट करें';

  @override
  String get deleteSharedPostBody =>
      'इससे सिर्फ़ शेयर की हुई पोस्ट डिलीट होती है। आपकी राइड का डेटा हिस्ट्री में रहता है।\n\nइस राइड का सब कुछ डिलीट करने के लिए राइड्स → हिस्ट्री → वह राइड → \"डिलीट करें\" पर जाएँ।';

  @override
  String get deleteRideConfirmTitle => 'यह राइड डिलीट करें?';

  @override
  String get deleteRideConfirmBody =>
      'इससे राइड, उसका रूट और आँकड़े आपकी हिस्ट्री से हमेशा के लिए डिलीट हो जाएँगे। अगर इसकी कोई शेयर की हुई पोस्ट है, तो वह भी हटेगी। इसे वापस नहीं लाया जा सकता।';

  @override
  String couldNotSaveChanges(Object e) {
    return 'बदलाव सेव नहीं हो सके: $e';
  }

  @override
  String get rideActionsTooltip => 'राइड के विकल्प';

  @override
  String get copCheckpointHere => 'यहाँ पुलिस चेकिंग है';

  @override
  String get parkingPinHere => 'पार्किंग पिन';

  @override
  String get batterySaver => 'बैटरी सेवर';

  @override
  String get minimizeRide => 'छोटा करें';

  @override
  String get checkpointExpiresInDay => '24 घंटे में हटेगी';

  @override
  String get checkpointPermanent => 'हमेशा के लिए';

  @override
  String get checkpointSaved => 'पुलिस चेकिंग सेव हो गई';

  @override
  String get checkpointSaveFailed => 'पुलिस चेकिंग सेव नहीं हो सकी';

  @override
  String get noGpsFixYet => 'अभी GPS नहीं मिला';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'राइड रिकॉर्ड हो रही है · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'राइड रुकी है · $distance · $duration';
  }

  @override
  String get directionsToBike => 'बाइक तक का रास्ता';

  @override
  String placeReportedAt(String time) {
    return '$time रिपोर्ट हुई';
  }

  @override
  String placeExpiresInHours(int hours) {
    return '$hours घंटे में हटेगी';
  }

  @override
  String get placeReportExpired => 'समय खत्म';

  @override
  String get placesCacheTitle => 'ऑफ़लाइन जगहें';

  @override
  String get placesCacheSubtitle =>
      'आपकी राइड्स के दौरान इस फ़ोन पर सेव हुए पेट्रोल पंप, गैराज और दूसरी जगहें, ताकि वे बिना डेटा के भी लोड हों।';

  @override
  String get placesCacheClear => 'साफ़ करें';

  @override
  String get placesCacheCleared => 'ऑफ़लाइन जगहें साफ़ हो गईं';

  @override
  String get placesCacheClearFailed => 'ऑफ़लाइन जगहें साफ़ नहीं हो सकीं';

  @override
  String get forumShare => 'शेयर करें';

  @override
  String get forumShareToGroupsTitle => 'ग्रुप में शेयर करें';

  @override
  String forumShareAllRidersNote(int max) {
    return 'हर पोस्ट \"सभी राइडर\" में दिखती है। आप $max ग्रुप तक और चुन सकते हैं।';
  }

  @override
  String get allRidersGroup => 'सभी राइडर';

  @override
  String get allRidersGroupSubtitle => 'हर ग्रुप की हर पोस्ट';

  @override
  String get noticeBoard => 'ThrottleIQ नोटिस बोर्ड';

  @override
  String get noticeBoardSubtitle => 'ThrottleIQ टीम की आधिकारिक खबरें';

  @override
  String get pinnedNotice => 'पिन किया नोटिस';

  @override
  String get waitingToUpload => 'अपलोड का इंतज़ार';

  @override
  String get forumShareYourGroups => 'आपके ग्रुप';

  @override
  String forumShareCount(int count, int max) {
    return '$max में से $count ग्रुप';
  }

  @override
  String get advancedSettingsTitle => 'एडवांस';

  @override
  String get advancedSettingsSubtitle =>
      'ऐप के हिस्से, ऑफ़लाइन डेटा, रिसर्च और Indriyo मिरर';

  @override
  String get indriyoSection => 'Indriyo मिरर';

  @override
  String get indriyoDescription =>
      'राइड के दौरान पीछे का नज़ारा मिरर की तरह देखने के लिए Indriyo रियर कैमरा पेयर करें। यह कोई अलर्ट नहीं देता।';

  @override
  String get indriyoEnableTitle => 'Indriyo इस्तेमाल करें';

  @override
  String get indriyoEnableSubtitle => 'राइड स्क्रीन पर मिरर बटन जोड़ता है';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyo कैमरा चालू करें।\n2. फ़ोन की Wi-Fi सेटिंग्स में जाकर उसके Wi-Fi से जुड़ें।\n3. \"कनेक्शन जाँचें\" पर टैप करें।';

  @override
  String get indriyoStreamUrlLabel => 'कैमरा स्ट्रीम का पता';

  @override
  String get indriyoTestConnection => 'कनेक्शन जाँचें';

  @override
  String get indriyoTesting => 'जाँच हो रही है…';

  @override
  String get indriyoConnected => 'कैमरा मिल गया। Indriyo पेयर हो गया।';

  @override
  String get indriyoNotConnected =>
      'कैमरे से कनेक्ट नहीं हो सका। देखें कि आप उसके Wi-Fi पर हैं और पता सही है।';

  @override
  String get indriyoInvalidUrl =>
      'ऐसा पता डालें जो http:// या https:// से शुरू हो';

  @override
  String get indriyoSimulationTitle => 'डेमो मोड';

  @override
  String get indriyoSimulationSubtitle =>
      'कैमरे की जगह नकली ट्रैफ़िक और अलर्ट दिखाता है। सिर्फ़ मिरर आज़माने के लिए।';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'मील';

  @override
  String get chartFuelCostPerMile => 'प्रति मील पेट्रोल का खर्च';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'आप $max इमरजेंसी कॉन्टैक्ट तक जोड़ सकते हैं। दूसरा जोड़ने के लिए एक हटाएँ।';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, लाइव ग्रुप राइड, $count राइड पर। खोलें';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$name की राइड से जुड़ें?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'जुड़ने पर, जब तक ग्रुप मैप खुला है, आपकी लाइव लोकेशन $name और इस राइड के बाकी सभी लोगों के साथ शेयर होती है। सिर्फ़ उन्हीं राइडर से जुड़ें जिन्हें आप जानते हैं। आपकी अपनी राइड भी रिकॉर्ड होने लगेगी।';
  }

  @override
  String get groupRideShareLocationTitle => 'अपनी लाइव लोकेशन शेयर करें?';

  @override
  String get groupRideShareLocationBody =>
      'जब तक यह मैप खुला है, इस राइड के सभी लोग, और इसे बनाने वाला भी, देख सकेंगे कि आप कहाँ हैं। शेयर न करने पर भी आप ग्रुप को देख सकते हैं।';

  @override
  String get groupRideNotSharingLocation =>
      'आप अपनी लोकेशन शेयर नहीं कर रहे, इसलिए ग्रुप आपको नहीं देख सकता। आप उन्हें देख सकते हैं।';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name को फ़ॉलो करें?';
  }

  @override
  String get followLinkConfirmBody =>
      'सिर्फ़ उन्हीं राइडर को फ़ॉलो करें जिन्हें आप जानते हैं। अगर वे भी आपको फ़ॉलो करते हैं, तो वे आपकी वे राइड्स और प्रोफ़ाइल की जानकारी देख सकते हैं जो आप म्यूचुअल फ़ॉलोअर के साथ शेयर करते हैं।';

  @override
  String get followLinkUnavailable =>
      'इस राइडर की प्रोफ़ाइल लोड नहीं हुई, इसलिए किसी को फ़ॉलो नहीं किया गया। इंटरनेट देखें, या उन्हें खोज में ढूँढें।';

  @override
  String get maintRecordsTitle => 'हिस्ट्री, खर्च और कागज़ात';

  @override
  String get themeSection => 'थीम';

  @override
  String get themeDescription => 'पूरे ऐप के रंग, फ़ॉन्ट और कोने।';

  @override
  String get themeDarkClassicLabel => 'डार्क क्लासिक';

  @override
  String get themeNeoWhiteLabel => 'नियो व्हाइट';

  @override
  String get themeNeoDarkLabel => 'नियो डार्क';

  @override
  String get themeRetroWhiteLabel => 'रेट्रो व्हाइट';

  @override
  String get themeWhiteEditorialLabel => 'व्हाइट एडिटोरियल';

  @override
  String get batchExportTitle => 'एक साथ कई राइड्स एक्सपोर्ट';

  @override
  String get batchExportSubtitle =>
      'कई राइड्स एक GPX + एक JSON में, स्प्रेडशीट या AI के लिए';

  @override
  String get batchExportAllBikes => 'सभी बाइक्स';

  @override
  String get batchExportAnyDate => 'कोई भी तारीख';

  @override
  String get batchExportMinKm => 'कम से कम km';

  @override
  String get batchExportMaxKm => 'ज़्यादा से ज़्यादा km';

  @override
  String get batchExportAction => 'एक्सपोर्ट करें';

  @override
  String get batchExportNoRides => 'इन फ़िल्टर में कोई पूरी हुई राइड नहीं मिली';

  @override
  String get forumsFeedEmpty =>
      'अभी कोई पोस्ट नहीं। शुरू करने के लिए \"पोस्ट\" पर टैप करें!';

  @override
  String get boardBrands => 'ब्रांड';

  @override
  String get forumPostButton => 'पोस्ट';

  @override
  String get forumPostTypeOthers => 'कुछ और';

  @override
  String get forumTopicSearchHint => 'विषय खोजें, जैसे Yamaha या ऑयल';

  @override
  String get forumSuggested => 'सुझाव';

  @override
  String get forumEveryPostInFeed =>
      'विषय हो या न हो, हर पोस्ट फ़ोरम फ़ीड में दिखती है।';

  @override
  String forumTopicsLabel(int max) {
    return 'विषय ($max तक)';
  }

  @override
  String get goalsTitle => 'आप ThrottleIQ से क्या चाहते हैं?';

  @override
  String get goalsSubtitle =>
      'जो चाहिए वह चुनें। बाकी बाद में चालू कर सकते हैं।';

  @override
  String get goalTracking => 'मेरी राइड्स ट्रैक करें';

  @override
  String get goalTrackingDesc =>
      'ऑटोमैटिक राइड ट्रैकिंग, राइड के आँकड़े और बेहतर चलाने के टिप्स';

  @override
  String get goalMaintenance => 'सर्विस और चलाने का खर्च';

  @override
  String get goalMaintenanceDesc => 'सर्विस रिमाइंडर, पेट्रोल और रोज़ का खर्च';

  @override
  String get goalFamily => 'परिवार के साथ राइड लाइव शेयर करें';

  @override
  String get goalFamilyDesc =>
      'सेटिंग्स > एडवांस में पासवर्ड सेट करें और ऐसा लिंक पाएँ जो दिखाता है कि आप कहाँ हैं';

  @override
  String get goalConnect => 'राइडर्स से जुड़ें';

  @override
  String get goalConnectDesc => 'राइड फ़ीड, चैट और ग्रुप राइड';

  @override
  String get goalHelp => 'बाइक की दिक्कतों में मदद पाएँ';

  @override
  String get goalHelpDesc => 'फ़ोरम में पूछें और जवाब दें';

  @override
  String get goalLocal => 'आसपास के गैराज और पंप को रेट करें';

  @override
  String get goalLocalDesc => 'अपने पास की जगहें देखें और रेट करें';

  @override
  String get goalAlwaysIncluded => 'हमेशा शामिल';

  @override
  String get goalsFootnote =>
      'कुछ भी डिलीट नहीं होता। इसे कभी भी सेटिंग्स → एडवांस में बदलें।';

  @override
  String get goalsContinue => 'आगे बढ़ें';

  @override
  String get goalsContinueMaintenanceOnly => 'सिर्फ़ सर्विस के साथ आगे बढ़ें';

  @override
  String get offerTitle1 => 'ThrottleIQ से और कुछ चाहिए?';

  @override
  String get offerTitle2 => 'अब भी कम फ़ीचर से काम चल रहा है?';

  @override
  String get offerBody =>
      'ये हिस्से बंद हैं। जो चालू करना चाहें, उन पर टिक करें।';

  @override
  String get offerTurnOn => 'चालू करें';

  @override
  String get offerNotNow => 'अभी नहीं';

  @override
  String get offerRemindWeek => 'एक हफ़्ते बाद याद दिलाएँ';

  @override
  String get offerDontAskAgain => 'दोबारा न पूछें';

  @override
  String odometerCheckQuestion(String reading) {
    return 'क्या $reading अब भी सही है?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'इसमें पिछले चेक के बाद अपने आप पहचानी ट्रिप के $delta शामिल हैं';
  }

  @override
  String get odometerCheckPromptHint =>
      'बाइक की रीडिंग कन्फ़र्म करें, ताकि सर्विस की गिनती सही रहे।';

  @override
  String get odometerCheckYesRight => 'हाँ, सही है';

  @override
  String get odometerCheckFixIt => 'ठीक करें';

  @override
  String get odometerCheckNotNow => 'अभी नहीं';

  @override
  String get odometerConfirmedToast => 'ओडोमीटर कन्फ़र्म हो गया';

  @override
  String get spendOther => 'बाकी (नोट्स और काम)';

  @override
  String get serviceRecordOther => 'बाकी';

  @override
  String get bikeNotesTitle => 'नोट्स';

  @override
  String get bikeNotesAll => 'सभी नोट्स';

  @override
  String get bikeNotesCardEmpty => 'इस बाइक के लिए कोई नोट या काम लिख लें।';

  @override
  String get bikeNotesEmpty => 'यहाँ अभी कुछ नहीं।';

  @override
  String get bikeNotesNote => 'नोट';

  @override
  String get bikeNotesTodo => 'करना है';

  @override
  String get bikeNotesTextHint => 'आप क्या याद रखना चाहते हैं?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'खर्च $currency में (वैकल्पिक)';
  }

  @override
  String get bikeNotesPin => 'सर्विस पेज पर पिन करें';

  @override
  String get bikeNotesAdd => 'जोड़ें';

  @override
  String get bikeNotesSave => 'सेव करें';

  @override
  String get bikeNotesDelete => 'डिलीट करें';

  @override
  String get odometerMi => 'ओडोमीटर (मील) *';

  @override
  String odometerCurrentChip(String value) {
    return 'अभी का ($value)';
  }

  @override
  String get snoozeThreeDays => '3 दिन';

  @override
  String get snoozeOneWeek => '1 हफ़्ता';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance बाद';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'ठीक है, $distance बाद फिर दिखेगा।';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brand मैनुअल से ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'अनुमान: धूल और रुक-रुककर चलने पर इंटरवल घटाता है, यह मैनुअल से नहीं है';

  @override
  String get ridesOnThisBike => 'इस बाइक की राइड्स';

  @override
  String get setupHistoryLabel => 'आपको और क्या पता है?';

  @override
  String get setupHistoryHelper =>
      'अगर अभी-अभी हुआ है तो खाली छोड़ दें। जो नहीं पता, वह जाँचने के लिए लिस्ट में आ जाएगा।';

  @override
  String get setupHistoryDone => 'पहले हो चुका';

  @override
  String get setupHistoryNotFitted => 'मेरी बाइक में नहीं है';

  @override
  String get leanGaugesAction => 'लीन और G गेज';

  @override
  String get voiceCoachSubtitle => 'राइड के दौरान बोलकर चेतावनी';

  @override
  String get voiceCoachOverspeed => 'तेज़ गति, ऊपर दी गई सीमा पर';

  @override
  String get voiceCoachLean => 'झुकाव का कोण';

  @override
  String get voiceCoachFatigue => 'थकान: ब्रेक का समय';

  @override
  String get voiceCoachAction => 'वॉइस कोच';

  @override
  String get lapTimerAction => 'लैप टाइमर (लाइन यहाँ)';

  @override
  String get leanEstimateLabel => 'लीन (अनुमान)';

  @override
  String get gForceLabel => 'G-फ़ोर्स';

  @override
  String get gForcePeakLabel => 'पीक G';

  @override
  String get lapWaiting =>
      'लैप टाइमर: लैप पूरा करने के लिए वापस इसी जगह से गुज़रें';

  @override
  String lapStatus(int count, String last, String best) {
    return 'लैप $count · पिछला $last · बेस्ट $best';
  }

  @override
  String get coachOverspeed => 'ओवरस्पीड। स्पीड कम करें।';

  @override
  String get coachTakeABreak =>
      'आप काफ़ी देर से चला रहे हैं। थोड़ा रुककर आराम करें।';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg डिग्री लीन।';
  }

  @override
  String get leanLeftShort => 'बाएँ';

  @override
  String get leanRightShort => 'दाएँ';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'लीन $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'कॉर्नरिंग और G-फ़ोर्स';

  @override
  String get analysisMaxLean => 'मैक्स लीन (अनुमान)';

  @override
  String get analysisLeanLeftRight => 'लीन बाएँ / दाएँ';

  @override
  String get analysisPeakLateral => 'पीक कॉर्नरिंग';

  @override
  String get analysisPeakBrake => 'पीक ब्रेकिंग';

  @override
  String get analysisPeakAccel => 'पीक एक्सेलरेशन';

  @override
  String get analysisSpeedMixTitle => 'स्पीड का हिसाब (समय · दूरी)';

  @override
  String get speedBandStopped => 'रुके हुए (5 km/h से कम)';

  @override
  String get speedBandStoppedMph => 'रुके हुए (3 mph से कम)';

  @override
  String speedBandUrban(int from, int to) {
    return 'शहर ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'तेज़ ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'बहुत तेज़ ($from+)';
  }

  @override
  String get analysisCornersTitle => 'मोड़ (अनुमान)';

  @override
  String get analysisCornersTotal => 'मोड़';

  @override
  String get analysisCornersLeftRight => 'बाएँ / दाएँ';

  @override
  String analysisCornersPerKm(String unit) {
    return 'प्रति $unit मोड़';
  }

  @override
  String get analysisLeaningShare => 'चलते समय का कितना हिस्सा लीन में';

  @override
  String get analysisLongestTurn => 'सबसे लंबा मोड़';

  @override
  String get analysisTrailBrake => 'लीन के दौरान हार्ड ब्रेकिंग';

  @override
  String get analysisSkillsTitle => 'राइडिंग स्किल (अनुमान)';

  @override
  String get skillBraking => 'ब्रेकिंग';

  @override
  String get skillThrottle => 'थ्रॉटल';

  @override
  String get skillCornering => 'बैलेंस';

  @override
  String get skillPace => 'एक जैसी रफ़्तार';

  @override
  String get skillSpeed => 'स्पीड पर कंट्रोल';

  @override
  String analysisPer100Title(String unit) {
    return 'प्रति 100 $unit घटनाएँ';
  }

  @override
  String get analysisClimbTitle => 'चढ़ाई';

  @override
  String get analysisMaxGrade => 'सबसे खड़ी चढ़ाई';

  @override
  String get analysisClimbRate => 'चढ़ने की रफ़्तार';

  @override
  String get analysisJamCostTitle => 'जाम का खर्च (अनुमान)';

  @override
  String get analysisJamFuel => 'खड़े-खड़े जला पेट्रोल';

  @override
  String get analysisJamMoney => 'खर्च';

  @override
  String get chartLeanBalance => 'बाएँ/दाएँ लीन का बैलेंस';

  @override
  String get chartSpeedByHour => 'शुरू के घंटे के हिसाब से चलने की स्पीड';

  @override
  String insightFastestHour(String fast, String slow) {
    return '$fast पर निकलें तो सबसे तेज़, $slow पर सबसे धीमे';
  }

  @override
  String get chartHarshPer100Km => 'प्रति 100 km रफ़ राइडिंग';

  @override
  String get sensorCheckAction => 'सेंसर जाँचें';

  @override
  String sensorCheckScore(int score) {
    return 'सेंसर की हालत $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS नहीं मिला। लोकेशन की अनुमति देखें और खुले में जाएँ।';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS $meters मी तक सटीक';
  }

  @override
  String get sensorCheckImuOk => 'मोशन सेंसर चल रहा है';

  @override
  String get sensorCheckImuMissing => 'मोशन सेंसर की रीडिंग नहीं मिल रही';

  @override
  String get sensorCheckBatteryOk =>
      'बैटरी सेटिंग्स बैकग्राउंड रिकॉर्डिंग की अनुमति देती हैं';

  @override
  String get sensorCheckBatteryLimited =>
      'बैटरी ऑप्टिमाइज़ेशन बैकग्राउंड रिकॉर्डिंग रोक सकता है';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF रिपोर्ट';

  @override
  String get rideReportTitle => 'ThrottleIQ राइड रिपोर्ट';

  @override
  String get recordingPreciseLocationOff =>
      'सटीक लोकेशन बंद है। राइड रिकॉर्ड करने के लिए इसे सेटिंग्स में चालू करें।';

  @override
  String get autoTrackingChannelName => 'राइड रिकॉर्डिंग';

  @override
  String get autoTrackingChannelDesc =>
      'तब दिखता है जब ThrottleIQ राइड रिकॉर्ड कर रहा हो या राइड पर नज़र रख रहा हो।';

  @override
  String get autoTrackingWatchingNotification => 'राइड पर नज़र है';

  @override
  String get indriyoNoSignal => 'कैमरे का सिग्नल नहीं';

  @override
  String get indriyoMirrorOnly => 'सिर्फ़ मिरर - कोई अलर्ट नहीं';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQ लें: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$name को इस राइड से हटाएँ?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'उन्हें यह दिखना बंद हो जाएगा कि ग्रुप कहाँ है, और वे कोड से इस राइड में दोबारा नहीं जुड़ सकेंगे।';

  @override
  String get groupRideEndForAllTitle => 'सबके लिए ग्रुप राइड खत्म करें?';

  @override
  String get groupRideEndForAllBody =>
      'यह राइड आपने शुरू की थी, इसलिए आपके छोड़ने पर यह पूरे ग्रुप के लिए खत्म हो जाएगी और राइड का कोड काम करना बंद कर देगा। आपकी अपनी राइड रिकॉर्ड होती रहेगी।';

  @override
  String notifFollowedYou(String name) {
    return '$name ने आपको फ़ॉलो करना शुरू किया';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name ने आपको साथ राइड पर बुलाया है';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name आपकी राइड से जुड़ गए';
  }

  @override
  String get feedLiveBadge => 'लाइव';

  @override
  String feedRidingCount(int count) {
    return '$count राइड पर';
  }

  @override
  String get deleteReplyQuestion => 'जवाब डिलीट करें?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count जवाब',
      one: '1 जवाब',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'जगह जुड़ गई';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$number पर कॉल करें (इमरजेंसी)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'मुझे मदद चाहिए। मेरी आखिरी मालूम लोकेशन, $minutes मिनट पुरानी: $link';
  }

  @override
  String get privacyPolicy => 'प्राइवेसी पॉलिसी';

  @override
  String get privacyPolicySubtitle =>
      'हम क्या सेव करते हैं, उसे कौन देखता है, और उसे डिलीट कैसे करें';

  @override
  String get byContinuingYouAgree =>
      'आगे बढ़ने पर आप कम्युनिटी के नियम और प्राइवेसी पॉलिसी से सहमत होते हैं।';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String passwordResetSent(String email) {
    return 'अगर $email का अकाउंट है, तो पासवर्ड रीसेट करने का लिंक भेजा जा रहा है। अपना इनबॉक्स और स्पैम फ़ोल्डर देखें।';
  }

  @override
  String get deleteAccountExplain =>
      'इसे वापस नहीं लाया जा सकता। आपसे फिर से साइन इन करने को कहा जा सकता है।\n\nअभी डिलीट होगा: आपका साइन-इन, इस फ़ोन पर मौजूद सब कुछ, और क्लाउड पर आपकी राइड्स और GPS ट्रैक, शेयर की हुई राइड्स, बाइक्स, सर्विस और पेट्रोल लॉग, सेव किए रूट, इमरजेंसी कॉन्टैक्ट, मेडिकल कार्ड, फ़ॉलो, नोटिफ़िकेशन और लाइव लिंक। आपकी प्रोफ़ाइल छिप जाएगी।\n\nअभी डिलीट नहीं होगा: फ़ोरम की पोस्ट और जवाब, कमेंट, रिव्यू, जगहें, मैसेज, ग्रुप राइड, अपलोड की हुई फ़ोटो, एक्सीडेंट के रिकॉर्ड, बैज, और आपकी प्रोफ़ाइल और यूज़रनेम के रिकॉर्ड। जिस ईमेल से साइन अप किया था, उसी से hello@blankframe.tech पर ईमेल करें: ये, और जो कुछ अभी नहीं हट सका, उसके 30 दिन के अंदर मैन्युअली डिलीट किए जाते हैं।';

  @override
  String bugReportSendTo(String email) {
    return 'रिपोर्ट $email पर भेजें।';
  }

  @override
  String get timeAgoJustNow => 'अभी-अभी';

  @override
  String timeAgoSeconds(String count) {
    return '$count सेकंड पहले';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count मिनट पहले';
  }

  @override
  String timeAgoHours(String count) {
    return '$count घंटे पहले';
  }

  @override
  String timeAgoDays(String count) {
    return '$count दिन पहले';
  }

  @override
  String get thisIsEbike => 'यह ई-बाइक है';

  @override
  String get checkHintFuel => 'जैसे ऑक्टेन 95, Shell V-Power, टैंक 14L';

  @override
  String get checkHintOilChange => 'जैसे Motul 7100 10W-40 सिंथेटिक (1.2L)';

  @override
  String get checkHintOilFilter => 'जैसे K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'जैसे आगे: 110/70 R17 (DOT 2423), पीछे: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'जैसे DID 520 X-Ring (114 लिंक), Motul चेन पेस्ट';

  @override
  String get checkHintChainTension => 'जैसे साइड स्टैंड पर 25-30 mm ढीली';

  @override
  String get checkHintBrakeFluid => 'जैसे Motul DOT 5.1 / DOT 4 ब्रेक फ़्लूइड';

  @override
  String get checkHintFrontPads => 'जैसे Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'जैसे Nissin OEM पीछे के पैड / शू';

  @override
  String get checkHintSparkPlug => 'जैसे NGK CPR8EA-9, गैप 0.8-0.9mm';

  @override
  String get checkHintBattery => 'जैसे Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'जैसे Motul Motocool Expert 50:50 प्रीमिक्स';

  @override
  String get checkHintAirFilter => 'जैसे BMC / K&N धोने लायक एयर फ़िल्टर';

  @override
  String get checkHintOther =>
      'जैसे ब्रांड, स्पेक, पार्ट नंबर, बनने की तारीख, नोट्स...';

  @override
  String get placeAddedOnRideMap =>
      'स्पीड कैमरा जुड़ गया। यह राइड मैप पर दिखता है।';

  @override
  String rideShareText(String link) {
    return 'यह राइड ThrottleIQ पर देखें: $link';
  }

  @override
  String get rideCardScanHint => 'राइड देखने के लिए स्कैन करें';
}
