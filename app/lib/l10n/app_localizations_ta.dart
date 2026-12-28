// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get suggestedForYou => 'உங்களுக்கான பரிந்துரை';

  @override
  String get showMore => 'மேலும் காட்டு';

  @override
  String get settingsTitle => 'செட்டிங்ஸ்';

  @override
  String get riderFallbackName => 'ரைடர்';

  @override
  String get appearanceSection => 'தோற்றம்';

  @override
  String get languageSection => 'மொழி';

  @override
  String get languageSystemLabel => 'சிஸ்டம் டிஃபால்ட்';

  @override
  String get languageSystemDescription => 'போனில் உள்ள மொழியே';

  @override
  String get emergencyContactsSection => 'அவசரத் தொடர்புகள்';

  @override
  String get emergencyContactsDescription =>
      'உங்கள் SafeQR கார்டிலும், சிம்பிள் மோடில் உள்ள \"அவசரம்\" பட்டனிலும் பயன்படும். இப்போதைக்கு ThrottleIQ விபத்தைக் கண்டறியாது, யாருக்கும் அலர்ட் அனுப்பாது.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'இப்போதைக்கு ThrottleIQ இந்தத் தொடர்புகளுக்குத் தானாக அலர்ட் அனுப்பாது.';

  @override
  String get emergencyContactsAckTitle =>
      'இப்போதைக்கு தொடர்புகளுக்கு அலர்ட் போகாது';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ இந்தத் தொடர்பை சேமித்துவிட்டது. ஆனால் விபத்து நடந்தால் அவர்களுக்கு SMS அல்லது ஈமெயில் அனுப்ப இப்போதைக்கு முடியாது. அந்த வசதி வரும் வரை, ரைடு கிளம்பும் முன் உங்கள் ரூட்டை யாரிடமாவது சொல்லிவிடுங்கள்.';

  @override
  String get emergencyContactsAckAction => 'புரிந்தது';

  @override
  String get emergencyContactsEmpty =>
      'இன்னும் தொடர்புகள் இல்லை. நீங்கள் நம்பும் ஒருவரைச் சேருங்கள்.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'தொடர்புகளை லோட் செய்ய முடியவில்லை: $error';
  }

  @override
  String get addAction => 'சேர்';

  @override
  String get cancelAction => 'ரத்து செய்';

  @override
  String get addEmergencyContactTitle => 'அவசரத் தொடர்பைச் சேர்';

  @override
  String get contactNameField => 'பெயர்';

  @override
  String get contactPhoneField => 'போன்';

  @override
  String get contactEmailFieldOptional => 'ஈமெயில் (விருப்பம்)';

  @override
  String get signOutAction => 'சைன் அவுட்';

  @override
  String get navSocialLabel => 'சோஷியல்';

  @override
  String get navRidesLabel => 'ரைடுகள்';

  @override
  String get navRecordLabel => 'ரெக்கார்டு';

  @override
  String get navPlacesLabel => 'இடங்கள்';

  @override
  String get navProfileLabel => 'புரொஃபைல்';

  @override
  String get bikePickerSheetTitle => 'இன்று ஓட்டும் பைக்';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடுகள்',
      one: '1 ரைடு',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'மாற்று';

  @override
  String get ridesStatLabel => 'ரைடுகள்';

  @override
  String get kilometresStatLabel => 'கிலோமீட்டர்';

  @override
  String get dayStreakStatLabel => 'நாள் ஸ்ட்ரீக்';

  @override
  String get rideNotFoundMessage => 'ரைடு கிடைக்கவில்லை';

  @override
  String get niceRideGreeting => 'சூப்பர் ரைடு!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'சூப்பர் ரைடு, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'நேரம்';

  @override
  String get avgSpeedStatLabel => 'சராசரி';

  @override
  String get maxSpeedStatLabel => 'அதிகபட்சம்';

  @override
  String get movingStatLabel => 'ஓட்டத்தில்';

  @override
  String get jamStatLabel => 'ஜாமில்';

  @override
  String get scoreSmoothLabel => 'செம ஸ்மூத்';

  @override
  String get scoreSteadyLabel => 'நிதானம்';

  @override
  String get scoreAggressiveLabel => 'முரட்டு ஓட்டம்';

  @override
  String get speedBandIdleLabel => 'நிற்கிறது';

  @override
  String get speedBandNormalLabel => 'நார்மல்';

  @override
  String get speedBandBriskLabel => 'வேகம்';

  @override
  String get speedBandHardLabel => 'அதிவேகம்';

  @override
  String get speedOutlierTitle => 'இங்கே வழக்கத்தை விட வேகம்';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'இந்த ரைடின் ஒரு பகுதியில் $riderKmh km/h தொட்டீர்கள். இங்கே ரைடர்கள் வழக்கமாக சுமார் $baselineKmh km/h வேகத்தில் போவார்கள்.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'இந்த ரைடின் ஒரு பகுதியில் $riderMph mph தொட்டீர்கள். இங்கே ரைடர்கள் வழக்கமாக சுமார் $baselineMph mph வேகத்தில் போவார்கள்.';
  }

  @override
  String get ridingScoreLabel => 'ரைடிங் ஸ்கோர்';

  @override
  String get outOf100Label => '100-க்கு';

  @override
  String get hardBrakesStatLabel => 'சடன் பிரேக்';

  @override
  String get rapidAccelStatLabel => 'சடன் ஆக்ஸிலரேஷன்';

  @override
  String get highJerkStatLabel => 'பலத்த ஜெர்க்';

  @override
  String get routeSectionLabel => 'ரூட்';

  @override
  String get saveAndDoneAction => 'சேமித்து முடி';

  @override
  String get shareAction => 'ஷேர் செய்';

  @override
  String get rideReplayPlay => 'ரைடு ரீப்ளேவை ஓட்டு';

  @override
  String get rideReplayPause => 'ரைடு ரீப்ளேவை நிறுத்து';

  @override
  String get exportJsonAction => 'JSON எக்ஸ்போர்ட்';

  @override
  String get exportGpxAction => 'GPX எக்ஸ்போர்ட்';

  @override
  String get exportCsvAction => 'CSV எக்ஸ்போர்ட்';

  @override
  String get exportFailedMessage => 'எக்ஸ்போர்ட் ஆகவில்லை';

  @override
  String get telemetrySectionLabel => 'டெலிமெட்ரி';

  @override
  String get ridingPaceLabel => 'ஓடும்போது சராசரி வேகம்';

  @override
  String get movingStoppedLabel => 'ஓட்டம் / நிறுத்தம்';

  @override
  String get routeGpsDetailsLabel => 'ரூட் GPS விவரங்கள்';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count டிராக் பாயிண்டுகள்',
      one: '1 டிராக் பாயிண்ட்',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'தொடக்கம்';

  @override
  String get finishPointLabel => 'முடிவு';

  @override
  String get exploreFullRouteAction => 'முழு ரூட்டை மேப்பில் பார்';

  @override
  String get saveAsRouteAction => 'ரூட்டாக சேமி';

  @override
  String get mapExpandHintLabel => 'பெரிதாக்க மேப்பைத் தட்டுங்கள்';

  @override
  String get elevationGainLabel => 'மொத்த ஏற்றம்';

  @override
  String get elevationLossLabel => 'மொத்த இறக்கம்';

  @override
  String get elevationProfileLabel => 'உயர வரைபடம்';

  @override
  String get speedProfileLabel => 'வேக வரைபடம்';

  @override
  String get rideExportShareSubject => 'ThrottleIQ ரைடு எக்ஸ்போர்ட்';

  @override
  String get autoTrackingTileTitle => 'ரைடுகளைத் தானாகக் கண்டறி';

  @override
  String get autoTrackingTileSubtitle =>
      'ஸ்டார்ட் தட்டாமலே ரைடு பதிவாகும். நீங்கள் ஓட்டாத நேரத்தில் ஒரு நாளைக்கு சுமார் 3–5% பேட்டரி எடுக்கும்.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'ThrottleIQ ரைடுகளைக் கண்டறிய லொகேஷனை ஆன் செய்யுங்கள்.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'ரைடுகளைக் கண்டறிய லொகேஷன் அனுமதி தேவை. செட்டிங்ஸ் தட்டி, Location திறந்து, \"Always\" (Android: \"Allow all the time\") தேர்வு செய்யுங்கள். பிறகு இங்கே வந்து இதை மீண்டும் ஆன் செய்யுங்கள்.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ரைடுகளைக் கண்டறிய ThrottleIQ-க்கு பேக்கிரவுண்ட் லொகேஷன் தேவை. செட்டிங்ஸ் தட்டி, Location திறந்து, \"Always\" (Android: \"Allow all the time\") தேர்வு செய்யுங்கள். பிறகு இங்கே வந்து இதை மீண்டும் ஆன் செய்யுங்கள்.';

  @override
  String get autoTrackingStartFailedMessage =>
      'இந்த போனில் பேக்கிரவுண்ட் டிராக்கிங்கைத் தொடங்க முடியவில்லை.';

  @override
  String get bikeConfirmationTitle => 'இது எந்த பைக்?';

  @override
  String get bikeConfirmationBody =>
      'இந்த ரைடைத் தானாகக் கண்டறிந்து, உங்கள் ஆக்டிவ் பைக்கில் பதிவு செய்தோம். சர்வீஸ் ரிமைண்டர்கள் சரியாக இருக்க இதை உறுதி செய்யுங்கள்.';

  @override
  String get bikeConfirmationUpdatedMessage => 'ரைடு அப்டேட் ஆனது.';

  @override
  String get notAMotorcycleRideAction => 'இது பைக் ரைடு இல்லை';

  @override
  String get notAMotorcycleRideConfirmTitle => 'இது பைக் ரைடு இல்லையா?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'இது ரைடை நீக்கி, அதன் தூரத்தை பைக்கிலிருந்து கழித்துவிடும். அதனால் சர்வீஸ் ரிமைண்டர்கள் சரியாக இருக்கும். ஷேர் செய்த போஸ்ட் இருந்தால் அதுவும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '$bikeName-இல் பதிவானது';
  }

  @override
  String get changeBikeSheetTitle => 'பைக்கை மாற்று';

  @override
  String get rideModeSoloLabel => 'தனியாக';

  @override
  String get rideModeGroupLabel => 'குரூப்';

  @override
  String get rideModeInviteFriendsAction => 'நண்பர்களை அழை';

  @override
  String get rideModeJoinByCodeAction => 'கோடு மூலம் சேர்';

  @override
  String get joinRideByCodeTitle => 'ரைடில் சேர்';

  @override
  String get joinRideByCodeSubtitle =>
      'ரைடை உருவாக்கியவர் அனுப்பிய 6 எழுத்து கோடை டைப் செய்யுங்கள்.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'சேர்';

  @override
  String get joinRideCodeInvalidFormat => 'இது சரியான கோடு போல இல்லை.';

  @override
  String get joinRideGenericError =>
      'அந்த ரைடில் சேர முடியவில்லை. கோடைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get shareRideCodeButtonTooltip => 'ரைடு கோடை ஷேர் செய்';

  @override
  String get shareRideCodeTitle => 'இந்த ரைடின் கோடை ஷேர் செய்';

  @override
  String get shareRideCodeSubtitle =>
      'ரைடு நடக்கும் வரை, இந்தக் கோடு உள்ள யார் வேண்டுமானாலும் சேரலாம்.';

  @override
  String get shareRideCodeCopyAction => 'கோடை காப்பி செய்';

  @override
  String get shareRideCodeShareAction => 'ஷேர் செய்';

  @override
  String get shareRideCodeCopied => 'கோடு காப்பி ஆனது';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'என் ThrottleIQ ரைடு \"$rideName\"-இல் சேருங்கள். $code என்ற கோடு மூலம் உள்ளே வாங்க!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'முதலுதவி செய்பவர்கள் ஸ்கேன் செய்யக்கூடிய மருத்துவத் தகவல் கார்டு';

  @override
  String get safeQrIntro =>
      'யார் வேண்டுமானாலும் இதை போன் கேமராவில் ஸ்கேன் செய்யலாம். அவர்களுக்கு ஆப்போ அக்கவுண்டோ தேவையில்லை. முதலுதவி செய்பவரோ டிராஃபிக் போலீஸோ தெரிந்துகொள்ள வேண்டியதை நிரப்புங்கள்.';

  @override
  String get safeQrEmptyStateHint =>
      'கார்டை உருவாக்க, கீழே உங்கள் ரத்த வகையைச் சேருங்கள்';

  @override
  String get safeQrMedicalInfoSection => 'மருத்துவத் தகவல்';

  @override
  String get safeQrBloodGroupField => 'ரத்த வகை';

  @override
  String get safeQrBloodGroupHint => 'உதா. O+';

  @override
  String get safeQrAllergiesField => 'அலர்ஜி';

  @override
  String get safeQrConditionsField => 'உடல்நலப் பிரச்சனைகள்';

  @override
  String get safeQrMedicationsField => 'தற்போது எடுக்கும் மருந்துகள்';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (உங்கள் முதல் அவசரத் தொடர்பு) தானாகச் சேர்க்கப்படும்.';
  }

  @override
  String get safeQrNoContactNote =>
      'இந்தக் கார்டில் தானாகச் சேர, மேலே ஒரு அவசரத் தொடர்பைச் சேருங்கள்.';

  @override
  String get safeQrSaveAction => 'சேமி';

  @override
  String get safeQrSavedMessage => 'SafeQR தகவல் சேமிக்கப்பட்டது.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'உங்கள் அக்கவுண்டில் தனிப்பட்டதாக சேமிக்கப்படும். ஆப்பை மீண்டும் இன்ஸ்டால் செய்தாலும், புது போன் மாற்றினாலும் திரும்ப வரும். யாராவது QR-ஐ ஸ்கேன் செய்யும் வரை உங்களுக்கு மட்டுமே தெரியும்.';

  @override
  String get safeQrShareImageAction => 'QR படத்தை சேமி / ஷேர் செய்';

  @override
  String get myQrTitle => 'என் QR கோடு';

  @override
  String get myQrIntro =>
      'இந்தக் கோடை ஸ்கேன் செய்யும் ரைடர்கள் உங்களை ஃபாலோ செய்வார்கள். ThrottleIQ ஸ்கேனரிலும் எந்த போன் கேமராவிலும் வேலை செய்யும்.';

  @override
  String get myQrShareAction => 'ஷேர் செய்';

  @override
  String get myQrSaveAction => 'படத்தை சேமி';

  @override
  String myQrShareText(String link) {
    return 'ThrottleIQ-இல் என்னை ஃபாலோ செய்யுங்கள்: $link';
  }

  @override
  String get myQrSaved => 'QR கோடு உங்கள் போட்டோக்களில் சேமிக்கப்பட்டது.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ உங்கள் போட்டோக்களில் சேமிக்க முடியவில்லை. செட்டிங்ஸில் போட்டோ அனுமதி கொடுங்கள்.';

  @override
  String get myQrImageFailed => 'உங்கள் QR கோடு படத்தை உருவாக்க முடியவில்லை.';

  @override
  String get scanQrAction => 'QR ஸ்கேன் செய்';

  @override
  String get scanQrTitle => 'ரைடரின் QR-ஐ ஸ்கேன் செய்';

  @override
  String get scanQrHint =>
      'இன்னொரு ரைடரை ஃபாலோ செய்ய, அவரின் ThrottleIQ QR கோடு தெரியும்படி கேமராவைக் காட்டுங்கள்.';

  @override
  String get scanQrTorch => 'டார்ச்';

  @override
  String get scanQrCameraDenied =>
      'கேமரா அனுமதி இல்லை. QR கோடை ஸ்கேன் செய்ய செட்டிங்ஸில் அனுமதி கொடுங்கள்.';

  @override
  String get scanQrCameraError => 'கேமராவைத் தொடங்க முடியவில்லை.';

  @override
  String followLinkFollowed(String name) {
    return 'இப்போது $name-ஐ ஃபாலோ செய்கிறீர்கள்.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return '$name-ஐ ஏற்கனவே ஃபாலோ செய்கிறீர்கள்.';
  }

  @override
  String get followLinkSelf => 'இது உங்கள் சொந்த QR கோடு.';

  @override
  String get followLinkInvalid => 'இது ThrottleIQ ரைடர் கோடு இல்லை.';

  @override
  String get followLinkSignInFirst =>
      'இந்த ரைடரை ஃபாலோ செய்ய சைன் இன் செய்யுங்கள்.';

  @override
  String get followLinkFailed =>
      'இந்த ரைடரை ஃபாலோ செய்ய முடியவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get safeQrShareImageFailed => 'QR படத்தை உருவாக்க முடியவில்லை.';

  @override
  String get weatherUnavailableTooltip => 'இந்த ரைடுக்கு வானிலைத் தகவல் இல்லை';

  @override
  String get weatherUnavailableLabel => 'வானிலை கிடைக்கவில்லை';

  @override
  String get overspeedSettingTitle => 'ஓவர்ஸ்பீடு எச்சரிக்கை அளவு';

  @override
  String get overspeedSettingSubtitle =>
      'இந்த வேகத்தைத் தாண்டினால் வைப்ரேஷனும் திரையில் அலர்ட்டும் வரும்';

  @override
  String get alertFlashSettingTitle => 'அலர்ட் வரும்போது மேப் ஃப்ளாஷ் ஆகட்டும்';

  @override
  String get alertFlashSettingSubtitle =>
      'சடன் பிரேக், ஓவர்ஸ்பீடு, களைப்பு அலர்ட்டுகளில் ரைடு திரையின் நிறம் மாறும்';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOS-இல் ரைடு கண்டறிதல் தடையின்றி நடக்க, ThrottleIQ-ஐ ஆப் ஸ்விட்சரில் மூடிவிடாமல் பேக்கிரவுண்டில் வைத்திருங்கள்.';

  @override
  String get recentDetectionsTitle => 'ஆட்டோ கண்டறிதல் ஹிஸ்டரி';

  @override
  String get recentDetectionsSubtitle =>
      'ஆட்டோ டிராக்கிங் பதிவு செய்த, நிராகரித்த சமீபப் பயணங்களைப் பாருங்கள்';

  @override
  String get recentDetectionsEmpty =>
      'சமீபத்தில் தானாகக் கண்டறிந்தது எதுவும் இல்லை.';

  @override
  String get rejectionTooShort => 'பயண தூரம் மிகக் குறைவு';

  @override
  String get rejectionTooSlow => 'ரைடு என்று சொல்ல வேகம் போதவில்லை';

  @override
  String get rejectionTooFewFixes => 'போதுமான GPS சிக்னல் கிடைக்கவில்லை';

  @override
  String get rejectionNoMovement => 'வண்டி நகர்ந்தது தெரியவில்லை';

  @override
  String get rideAlertHardBraking => 'பிரேக்கை மெதுவாகப் பிடிங்க';

  @override
  String get rideAlertRapidAccel => 'த்ராட்டிலை மெதுவாகக் கொடுங்க';

  @override
  String get rideAlertOverspeed => 'வேகத்தைக் கவனியுங்க';

  @override
  String get rideAlertFatigue => 'கொஞ்சம் ஓய்வு எடுங்க';

  @override
  String get liveShareAgainAction => 'லிங்கை மீண்டும் ஷேர் செய்';

  @override
  String get liveShareStopAction => 'ஷேரிங்கை இப்போதே நிறுத்து';

  @override
  String get liveShareStopDescription =>
      'லிங்க் வேலை செய்யாது. உங்கள் ரைடு தொடர்ந்து பதிவாகும்.';

  @override
  String get email => 'ஈமெயில்';

  @override
  String get emailRequired => 'ஈமெயில் தேவை';

  @override
  String get invalidEmail => 'ஈமெயில் சரியில்லை';

  @override
  String get password => 'பாஸ்வேர்டு';

  @override
  String get showPassword => 'பாஸ்வேர்டைக் காட்டு';

  @override
  String get passwordTooShort => 'பாஸ்வேர்டு மிகச் சிறியது';

  @override
  String get signIn => 'சைன் இன்';

  @override
  String get orDivider => 'அல்லது';

  @override
  String get continueWithGoogle => 'Google மூலம் தொடர்';

  @override
  String get noAccountPrompt => 'அக்கவுண்ட் இல்லையா? ';

  @override
  String get signUp => 'சைன் அப்';

  @override
  String get welcomeBack => 'மீண்டும் வருக';

  @override
  String get signInSubtitle =>
      'ரைடுகளைத் தொடர்ந்து பதிவு செய்ய சைன் இன் செய்யுங்கள்';

  @override
  String get startRide => 'ரைடைத் தொடங்கு';

  @override
  String get autoTracking => 'ஆட்டோ டிராக்கிங்';

  @override
  String get maintenance => 'பராமரிப்பு';

  @override
  String get thatUsernameTakenTry =>
      'அந்த யூசர்நேமை வேறொருவர் எடுத்துவிட்டார். வேறு ஒன்றை முயற்சி செய்யுங்கள்.';

  @override
  String errorWithDetail(Object e) {
    return 'பிழை: $e';
  }

  @override
  String get whatShouldWeCall => 'உங்களை எப்படி அழைக்கலாம்?';

  @override
  String get addFirstBike => 'உங்கள் முதல் பைக்கைச் சேருங்கள்';

  @override
  String get nameHandleSoCommunity =>
      'மற்ற ரைடர்கள் உங்களைக் கண்டுபிடிக்க உங்கள் பெயரும் @யூசர்நேமும்.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ ஒவ்வொரு பைக்குக்கும் தனித்தனியாக ரைடுகளையும் பராமரிப்பையும் பதிவு செய்யும்.';

  @override
  String get continueAction => 'தொடர் →';

  @override
  String get addBikeTakeTour => 'பைக்கைச் சேர்த்து டூர் பார்';

  @override
  String get backArrow => '← பின்';

  @override
  String get skipNow => 'இப்போது வேண்டாம்';

  @override
  String get fullName => 'முழுப் பெயர் *';

  @override
  String get eGRahimHossain => 'உதா. ரஹீம் ஹுசைன்';

  @override
  String get nameRequired => 'பெயர் தேவை';

  @override
  String get username => 'யூசர்நேம் *';

  @override
  String get lettersNumbersUnderscore3 =>
      'எழுத்து, எண், அண்டர்ஸ்கோர் · 3–20 எழுத்துகள்';

  @override
  String get n320CharactersLetters =>
      '3-20 எழுத்துகள்: எழுத்து, எண், அண்டர்ஸ்கோர்';

  @override
  String get brand => 'பிராண்டு *';

  @override
  String get model => 'மாடல் *';

  @override
  String get year => 'வருடம்';

  @override
  String get engineCc => 'இன்ஜின் CC';

  @override
  String get exitDemo => 'டெமோவை மூடு';

  @override
  String get yourInfo => 'உங்கள் விவரம்';

  @override
  String get yourBike => 'உங்கள் பைக்';

  @override
  String get featureTour => 'ஆப் டூர்';

  @override
  String get createAccount => 'அக்கவுண்ட் உருவாக்கு';

  @override
  String get back => 'பின்';

  @override
  String get joinThrottleiq => 'ThrottleIQ-இல் சேருங்கள்';

  @override
  String get trackEveryRideRemember =>
      'ஒவ்வொரு ரைடும் பதிவு, ஒவ்வொரு மைலும் நினைவில்';

  @override
  String get n6Characters => '6+ எழுத்துகள்';

  @override
  String get min6Characters => 'குறைந்தது 6 எழுத்துகள்';

  @override
  String get confirmPassword => 'பாஸ்வேர்டை உறுதி செய்';

  @override
  String get passwordsDoNotMatch => 'பாஸ்வேர்டுகள் பொருந்தவில்லை';

  @override
  String get signUpWithGoogle => 'Google மூலம் சைன் அப்';

  @override
  String get alreadyHaveAccount => 'ஏற்கனவே அக்கவுண்ட் உள்ளதா? ';

  @override
  String get rideSmarterTrackDeeper => 'ஸ்மார்ட்டா ஓட்டுங்க. ஆழமா அலசுங்க.';

  @override
  String get skipTour => 'டூர் வேண்டாம்';

  @override
  String get addBike => 'பைக் சேர்';

  @override
  String get active => 'ஆக்டிவ்';

  @override
  String get distance => 'தூரம்';

  @override
  String get directions => 'வழி காட்டு';

  @override
  String get backTour => 'டூருக்குத் திரும்பு';

  @override
  String get next => 'அடுத்து →';

  @override
  String get closeGuide => 'கைடை மூடு';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ லைவ் ரைடு';

  @override
  String get liveSharingStopped => 'லைவ் ஷேரிங் நின்றது';

  @override
  String get discardThisRide => 'இந்த ரைடு வேண்டாமா?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$duration நேரத்தில் ஓட்டிய $distance நீக்கப்படும். இந்த ரைடு ஹிஸ்டரியில் சேமிக்கப்படாது, மீட்கவும் முடியாது.';
  }

  @override
  String get keepRecording => 'தொடர்ந்து பதிவு செய்';

  @override
  String get discard => 'நீக்கிவிடு';

  @override
  String get liveSharing => 'லைவ் ஷேரிங் ஆன்';

  @override
  String get turnShareLiveLocation => 'லைவ் லொகேஷனை ஆன் செய்து ஷேர் செய்';

  @override
  String get distanceLabel => 'தூரம்';

  @override
  String get avgSpeed => 'சராசரி வேகம்';

  @override
  String get confidence => 'நம்பகத்தன்மை';

  @override
  String get resume => 'தொடர்';

  @override
  String get pause => 'இடைநிறுத்து';

  @override
  String get endRide => 'ரைடை முடி';

  @override
  String get discardRide => 'ரைடை நீக்கிவிடு';

  @override
  String get rideKeptFromLast => 'கடந்த முறை ரைடு அப்படியே உள்ளது';

  @override
  String get resumeCarryDiscardIt =>
      'தொடர்ந்து ஓட்டலாம், அல்லது நீக்கிவிட்டுப் புதிதாகத் தொடங்கலாம்.';

  @override
  String get crashDetected => 'விபத்து கண்டறியப்பட்டது';

  @override
  String get okEmergencyContactsWill =>
      'நீங்கள் நலமா? டைமர் முடியும் முன் பதில் தராவிட்டால், இந்த ரைடு விபத்தாக இருக்கலாம் என்று சேமிக்கப்படும். ThrottleIQ உங்களுக்காக யாரையும் தொடர்புகொள்ளாது.';

  @override
  String get seconds => 'நொடிகள்';

  @override
  String get imOk => 'நான் நலம்';

  @override
  String get brakeCaps => 'பிரேக்';

  @override
  String get accelCaps => 'ஆக்ஸில்';

  @override
  String get turnOnLocation => 'லொகேஷனை ஆன் செய்';

  @override
  String get openAppSettings => 'ஆப் செட்டிங்ஸைத் திற';

  @override
  String get reportProblem => 'பிரச்சனையைப் புகாரளி';

  @override
  String get noBikeYet => 'இன்னும் பைக் இல்லை';

  @override
  String get addBikeRideThrottleiq =>
      'நீங்கள் ஓட்டும் பைக்கைச் சேருங்கள், ThrottleIQ பதிவு செய்யத் தொடங்கும்.';

  @override
  String get addABike => 'பைக்கைச் சேர்';

  @override
  String get backgroundLocation => 'பேக்கிரவுண்ட் லொகேஷன்';

  @override
  String get backgroundLocationRationale =>
      '\"ரைடுகளைத் தானாகக் கண்டறி\" ஆன் செய்திருந்தால், ஆப் மூடியிருந்தாலும் பயன்பாட்டில் இல்லாவிட்டாலும், உங்கள் ரைடுகளைக் கண்டறிந்து பதிவு செய்ய ThrottleIQ உங்கள் லொகேஷனைச் சேகரிக்கும். முதலில் அசைவை மட்டும் கவனிக்கும்; நீங்கள் வண்டியில் நகரத் தொடங்கிய பிறகே GPS-ஐ ஆன் செய்யும். அடுத்த திரை \"Allow all the time\" லொகேஷன் அனுமதியைக் கேட்கும். இதை எப்போது வேண்டுமானாலும் செட்டிங்ஸில் ஆஃப் செய்யலாம்.';

  @override
  String get notNow => 'இப்போது வேண்டாம்';

  @override
  String get continueLabel => 'தொடர்';

  @override
  String get turnOnCaps => 'ஆன் செய்';

  @override
  String get settingsCaps => 'செட்டிங்ஸ்';

  @override
  String get close => 'மூடு';

  @override
  String get fetchingRoute => 'ரூட்டை எடுக்கிறது…';

  @override
  String get routeNotAvailable => 'ரூட் கிடைக்கவில்லை';

  @override
  String get zoomIn => 'பெரிதாக்கு';

  @override
  String get zoomOut => 'சிறிதாக்கு';

  @override
  String get recenterRoute => 'ரூட்டை நடுவில் காட்டு';

  @override
  String get fullscreenMap => 'முழுத்திரை மேப்';

  @override
  String get rideRecorded => 'ரைடு பதிவானது';

  @override
  String get unknownDate => 'தேதி தெரியவில்லை';

  @override
  String get savedCaps => 'சேமித்தது';

  @override
  String get discardedCaps => 'நிராகரித்தது';

  @override
  String get briefTripNotClassified =>
      'சிறிய பயணம், ரைடாகக் கணக்கில் எடுக்கவில்லை';

  @override
  String get activeHours => 'கண்காணிக்கும் நேரம்';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return '$startMinutes முதல் $endMinutes வரை மட்டும் ரைடுகளைக் கவனிக்கும்.';
  }

  @override
  String get watchingRidesAllDay => 'நாள் முழுவதும் ரைடுகளைக் கவனிக்கும்.';

  @override
  String get fromLabel => 'முதல்';

  @override
  String get untilLabel => 'வரை';

  @override
  String get startTimeMustBe =>
      'தொடங்கும் நேரம் முடியும் நேரத்துக்கு முன்பு இருக்க வேண்டும்.';

  @override
  String get endRideQuestion => 'ரைடை முடிக்கவா?';

  @override
  String get rideWillBeSaved => 'உங்கள் ரைடு சேமிக்கப்படும்.';

  @override
  String get shareRideAfterSaving => 'சேமித்த பிறகு ரைடை ஷேர் செய்';

  @override
  String get keepRiding => 'தொடர்ந்து ஓட்டு';

  @override
  String endRideCutIdle(String time) {
    return 'பைக் நின்ற $time-க்கே முடி';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'பைக்கை விட்டு இறங்கிய கடைசி $minutes நிமிடம் சேராது.';
  }

  @override
  String get endRidePressHold => 'ரைடை முடி. அழுத்திப் பிடியுங்கள்.';

  @override
  String get keepHolding => 'அழுத்தியே வையுங்கள்…';

  @override
  String get holdEndRide => 'முடிக்க அழுத்திப் பிடி';

  @override
  String get startRidePressHold => 'ரைடைத் தொடங்கு. அழுத்திப் பிடியுங்கள்.';

  @override
  String get goCaps => 'போலாம்';

  @override
  String get holdCaps => 'அழுத்து';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ உங்கள் ரைடை பேக்கிரவுண்டில் பதிவு செய்கிறது';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ஒரு ரைடைக் கண்டறிந்து பதிவு செய்கிறது';

  @override
  String get rideRecordingActive => 'ரைடு பதிவாகிறது';

  @override
  String get rideDetected => 'ரைடு கண்டறியப்பட்டது';

  @override
  String get recordingLocationOff =>
      'லொகேஷன் ஆஃபில் உள்ளது. ரைடைத் தொடங்க லொகேஷனை ஆன் செய்யுங்கள்.';

  @override
  String get recordingPermissionDenied =>
      'உங்கள் ரைடைப் பதிவு செய்ய ThrottleIQ-க்கு லொகேஷன் அனுமதி தேவை. செட்டிங்ஸில் அனுமதி கொடுங்கள்.';

  @override
  String get addBikeBeforeRecording =>
      'ரைடைப் பதிவு செய்யும் முன் ஒரு பைக்கைச் சேருங்கள்.';

  @override
  String get recordingStartFailed =>
      'ரைடைத் தொடங்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get aRider => 'ஒரு ரைடர்';

  @override
  String get followUnnamedRider => 'இந்த ரைடர்';

  @override
  String livePositionsUnavailable(Object e) {
    return 'லைவ் லொகேஷன்கள் கிடைக்கவில்லை: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'லொகேஷன் அனுமதி ஆஃபில் உள்ளது. குரூப்புக்கு நீங்கள் தெரிய மாட்டீர்கள், ஆனால் அவர்கள் உங்களுக்குத் தெரிவார்கள்.';

  @override
  String locationUnavailable(Object e) {
    return 'லொகேஷன் கிடைக்கவில்லை: $e';
  }

  @override
  String get leaveGroupRide => 'குரூப் ரைடை விட்டு விலகவா?';

  @override
  String get othersStopSeeingPosition =>
      'மற்றவர்களுக்கு உங்கள் லொகேஷன் தெரியாது. உங்கள் சொந்த ரைடு தொடர்ந்து பதிவாகும். அதை ரைடு திரையில் முடித்துக்கொள்ளுங்கள்.';

  @override
  String get stay => 'குரூப்பில் இரு';

  @override
  String get leave => 'விலகு';

  @override
  String couldntLeave(Object e) {
    return 'விலக முடியவில்லை: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'மைக் அனுமதி ஆஃபில் உள்ளது. ஆனாலும் குரூப் பேசுவதைக் கேட்கலாம்.';

  @override
  String couldntStartRecording(Object e) {
    return 'ரெக்கார்டிங்கைத் தொடங்க முடியவில்லை: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'வாய்ஸ் நோட்டை அனுப்ப முடியவில்லை: $e';
  }

  @override
  String get groupRide => 'குரூப் ரைடு';

  @override
  String get thisGroupRideNo => 'இந்த குரூப் ரைடு இப்போது இல்லை.';

  @override
  String get recordingReleaseSend => 'ரெக்கார்டு ஆகிறது, அனுப்ப விரலை எடுங்கள்';

  @override
  String playing(Object note) {
    return '$note ஓடுகிறது…';
  }

  @override
  String get holdTalk => 'பேச அழுத்திப் பிடி';

  @override
  String get unmuteVoiceNotes => 'வாய்ஸ் நோட்டுகளை அன்மியூட் செய்';

  @override
  String get muteVoiceNotes => 'வாய்ஸ் நோட்டுகளை மியூட் செய்';

  @override
  String get nobodyThisRideYet => 'இந்த ரைடில் இன்னும் யாரும் இல்லை.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'ஓட்டுகிறார்கள்: $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'அழைத்தவர்கள்: $pendingCount பேர் வரவேண்டும்';
  }

  @override
  String get hasntJoinedYet => 'இன்னும் சேரவில்லை';

  @override
  String get groupRideNoPosition => 'லொகேஷன் இன்னும் வரவில்லை';

  @override
  String get groupRidePositionAgeUnknown => 'லொகேஷன் நேரம் தெரியவில்லை';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago பார்த்தது';
  }

  @override
  String get groupRideShowEveryone => 'எல்லோரையும் மேப்பில் காட்டு';

  @override
  String you(Object userName) {
    return '$userName (நீங்கள்)';
  }

  @override
  String get waitingFirstPosition => 'முதல் லொகேஷனுக்காகக் காத்திருக்கிறது…';

  @override
  String get deleteSharedRide => 'ஷேர் செய்த ரைடை நீக்கவா?';

  @override
  String get thisRemovesItFrom =>
      'இது எல்லோருடைய ஃபீடிலிருந்தும் நீக்கப்படும். உங்கள் போனில் உள்ள ரைடு ஹிஸ்டரி மாறாது.';

  @override
  String get sharedRideDeleteFailed =>
      'ஷேர் செய்த ரைடை நீக்க முடியவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get sharedPostNotRemoved =>
      'ரைடு நீக்கப்பட்டது, ஆனால் ஷேர் செய்த போஸ்டை நீக்க முடியவில்லை. ஆன்லைனில் இருக்கும்போது \"நான் ஷேர் செய்த ரைடுகள்\" பகுதியில் அதை நீக்குங்கள்.';

  @override
  String get delete => 'நீக்கு';

  @override
  String get mySharedRides => 'நான் ஷேர் செய்த ரைடுகள்';

  @override
  String get haventSharedAnyRides =>
      'நீங்கள் இன்னும் எந்த ரைடையும் ஷேர் செய்யவில்லை';

  @override
  String get pinToProfile => 'புரொஃபைலில் பின் செய்';

  @override
  String get unpinFromProfile => 'புரொஃபைலிலிருந்து பின்னை எடு';

  @override
  String get pinnedRidesHeading => 'பின் செய்தவை';

  @override
  String get longestRideStat => 'நீண்ட ரைடு';

  @override
  String get dayStreakStat => 'நாள் ஸ்ட்ரீக்';

  @override
  String pinLimitReached(int count) {
    return 'அதிகபட்சம் $count ரைடுகளை பின் செய்யலாம்';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'பின்களை அப்டேட் செய்ய முடியவில்லை: $error';
  }

  @override
  String get sharedRidesHeading => 'ஷேர் செய்த ரைடுகள்';

  @override
  String get noSharedRidesYet => 'ஷேர் செய்த ரைடுகள் இன்னும் இல்லை';

  @override
  String get notifications => 'நோட்டிஃபிகேஷன்கள்';

  @override
  String get noNotificationsYet => 'இன்னும் நோட்டிஃபிகேஷன்கள் இல்லை';

  @override
  String couldntJoinRide(Object e) {
    return 'ரைடில் சேர முடியவில்லை: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · சேர தட்டுங்கள்';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · பார்க்க தட்டுங்கள்';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQ-இல் உள்ள அனைவரும்';

  @override
  String get peopleWhoFollow =>
      'பிறகு உங்களை ஃபாலோ செய்பவர்களும் இதில் அடக்கம். ஃபாலோ செய்ய உங்கள் அனுமதி தேவையில்லை.';

  @override
  String get routeEndsHiddenNote =>
      'உங்கள் ரைடு தொடங்கும், முடியும் இடங்களைச் சுற்றியுள்ள பகுதியை மேப் மறைக்கும். ஆனால் மறைக்கும் பகுதி தோராயமானது, துல்லியமான எல்லை இல்லை.';

  @override
  String get ridersFollowEachOther =>
      'நீங்களும் அவர்களும் ஒருவரையொருவர் ஃபாலோ செய்யும் ரைடர்கள்';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'அதிகபட்சம் $maxRidePhotos போட்டோக்கள் சேர்க்கலாம். இன்னொன்றைச் சேர்க்க ஒன்றை நீக்குங்கள்.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'ஒரு ரைடுக்கு $maxRidePhotos போட்டோக்கள் மட்டுமே. முதல் $remaining வைத்துக்கொள்ளப்பட்டன.';
  }

  @override
  String get rideShared => 'ரைடு ஷேர் ஆனது';

  @override
  String get savedWellPostIt =>
      'சேமித்தாயிற்று. நீங்கள் ஆன்லைனுக்கு வந்ததும் போஸ்ட் செய்கிறோம்';

  @override
  String failedShareRide(Object e) {
    return 'ரைடை ஷேர் செய்ய முடியவில்லை: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'ரைடு அல்லது பைக் போட்டோக்களை $maxRidePhotos வரை சேருங்கள்';
  }

  @override
  String get shareRide => 'ரைடை ஷேர் செய்';

  @override
  String get saySomethingAboutThis => 'இந்த ரைடு பற்றி ஏதாவது சொல்லுங்கள்';

  @override
  String get sharePreviewLabel => 'இப்படித்தான் தெரியும்';

  @override
  String get photosOptional => 'போட்டோக்கள் (விருப்பம்)';

  @override
  String get whoCanSeeThis => 'இதை யார் பார்க்கலாம்';

  @override
  String get saveAsRoute => 'ரூட்டாக சேமி';

  @override
  String get routeSavedMyRoutes =>
      'ரூட் \"என் ரூட்டுகள்\" பகுதியில் சேமிக்கப்பட்டது!';

  @override
  String failedPostComment(Object e) {
    return 'கமெண்ட் போட முடியவில்லை: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'ஓட்டு பதிவாகவில்லை: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'ரூட்டை சேமிக்க முடியவில்லை: $e';
  }

  @override
  String get rideDetails => 'ரைடு விவரங்கள்';

  @override
  String get rideNotFoundRemoved =>
      'ரைடு கிடைக்கவில்லை அல்லது நீக்கப்பட்டுவிட்டது';

  @override
  String get reportRide => 'ரைடைப் புகாரளி';

  @override
  String get noGpsTrackAvailable => 'இந்த ரைடுக்கு GPS டிராக் இல்லை';

  @override
  String get speedPerformanceDetails => 'வேகம் & பெர்ஃபாமன்ஸ் விவரங்கள்';

  @override
  String get maxSpeed => 'அதிகபட்ச வேகம்';

  @override
  String get duration => 'நேரம்';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount டிராக் பாயிண்டுகள்',
      one: '1 டிராக் பாயிண்ட்',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'தொடக்கம்: ';

  @override
  String get finishColon => 'முடிவு: ';

  @override
  String get ridePhotos => 'ரைடு போட்டோக்கள்';

  @override
  String get upvote => 'அப்வோட்';

  @override
  String get downvote => 'டவுன்வோட்';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments கமெண்டுகள்',
      one: '1 கமெண்ட்',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe =>
      'இன்னும் கமெண்ட் இல்லை. முதல் கமெண்ட் நீங்கள் போடுங்கள்!';

  @override
  String get addComment => 'கமெண்ட் எழுதுங்கள்...';

  @override
  String get send => 'அனுப்பு';

  @override
  String get searchRidersForums => 'ரைடர்கள், ஃபோரம்களைத் தேடு';

  @override
  String get messages => 'மெசேஜ்கள்';

  @override
  String get feed => 'ஃபீட்';

  @override
  String get forums => 'ஃபோரம்கள்';

  @override
  String get peopleTabLabel => 'ரைடர்கள்';

  @override
  String get ridingNowSectionTitle => 'இப்போது ரைடில்';

  @override
  String get searchRidersHint => 'பெயர் அல்லது @யூசர்நேமில் ரைடர்களைத் தேடு';

  @override
  String get notFollowingAnyoneYet =>
      'நீங்கள் இன்னும் யாரையும் ஃபாலோ செய்யவில்லை. ரைடர்களைக் கண்டுபிடிக்க மேலே தேடுங்கள்.';

  @override
  String nothingFoundTryUsername(Object query) {
    return '\"$query\"-க்கு எதுவும் கிடைக்கவில்லை.\nபெயர், @யூசர்நேம், ஈமெயில் அல்லது ஃபோரம் பெயரை முயற்சி செய்யுங்கள்.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'ரைடர்களைத் தேட முடியவில்லை: $error';
  }

  @override
  String get noRidersMatchThat => 'அப்படி எந்த ரைடரும் இல்லை.';

  @override
  String couldntSearchForums(Object error) {
    return 'ஃபோரம்களைத் தேட முடியவில்லை: $error';
  }

  @override
  String get noForumsMatchThat => 'அப்படி எந்த ஃபோரமும் இல்லை.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount ஃபாலோயர்கள்',
      one: '1 ஃபாலோயர்',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount போஸ்டுகள்',
      one: '1 போஸ்ட்',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet =>
      'உங்கள் ரைடர்களிடமிருந்து இன்னும் எதுவும் இல்லை';

  @override
  String get noRidesYet => 'இன்னும் ரைடுகள் இல்லை';

  @override
  String get searchRidersAboveFollow =>
      'மேலே ரைடர்களைத் தேடி ஃபாலோ செய்யுங்கள், அவர்களின் ரைடுகள் இங்கே வரும்.';

  @override
  String get shareRideFromIts =>
      'தொடங்க, ஒரு ரைடை அதன் சுருக்கத் திரையிலிருந்து ஷேர் செய்யுங்கள்.';

  @override
  String get tryAgain => 'மீண்டும் முயற்சி செய்';

  @override
  String get youreAllCaughtUp => 'எல்லாம் பார்த்தாயிற்று';

  @override
  String get details => 'விவரங்கள்';

  @override
  String get noCommentsYet => 'இன்னும் கமெண்ட் இல்லை';

  @override
  String get following => 'ஃபாலோயிங்';

  @override
  String get follow => 'ஃபாலோ செய்';

  @override
  String get rideWithFriends => 'நண்பர்களுடன் ரைடு';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends தேர்வு';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return '$minGroupRideFriends–$maxGroupRideFriends ரைடர்களைத் தேர்வு செய்யுங்கள். உங்கள் ரைடு உடனே பதிவாகத் தொடங்கும்; அவர்கள் நோட்டிஃபிகேஷனிலிருந்து சேருவார்கள்.';
  }

  @override
  String get usernameEmail => 'பெயர், @யூசர்நேம் அல்லது ஈமெயில்';

  @override
  String get startGroupRide => 'குரூப் ரைடைத் தொடங்கு';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount பேருடன் குரூப் ரைடைத் தொடங்கு';
  }

  @override
  String get searchByUsernameEmail => 'பெயர், @யூசர்நேம் அல்லது ஈமெயிலில் தேடு';

  @override
  String get noRidersFound => 'ரைடர்கள் யாரும் கிடைக்கவில்லை';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName-இன் குரூப் ரைடு';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'குரூப் ரைடைத் தொடங்க முடியவில்லை: $e';
  }

  @override
  String get signCreateForum => 'ஃபோரம் உருவாக்க சைன் இன் செய்யுங்கள்.';

  @override
  String couldNotCreateForum(Object e) {
    return 'ஃபோரத்தை உருவாக்க முடியவில்லை: $e';
  }

  @override
  String get createForum => 'ஃபோரம் உருவாக்கு';

  @override
  String get eGSundayBreakfast => 'உதா. சண்டே பிரேக்ஃபாஸ்ட் ரைடு';

  @override
  String get descriptionOptional => 'விளக்கம் (விருப்பம்)';

  @override
  String get whatsThisForumAbout => 'இந்த ஃபோரம் எதைப் பற்றி?';

  @override
  String get youllBeAbleModerate =>
      'இங்கே போஸ்டுகளை நீங்கள் நிர்வகிக்கலாம், மற்ற ரைடர்களையும் நிர்வாகிகளாகச் சேர்க்கலாம்.';

  @override
  String get create => 'உருவாக்கு';

  @override
  String failedPostReply(Object e) {
    return 'பதில் போட முடியவில்லை: $e';
  }

  @override
  String get post => 'போஸ்ட்';

  @override
  String get postNotFound => 'போஸ்ட் கிடைக்கவில்லை';

  @override
  String get noRepliesYetBe =>
      'இன்னும் பதில் இல்லை. முதலில் நீங்கள் உதவுங்கள்.';

  @override
  String get writeReply => 'பதில் எழுதுங்கள்...';

  @override
  String get forum => 'ஃபோரம்';

  @override
  String get unfollow => 'அன்ஃபாலோ செய்';

  @override
  String get manageMaintainers => 'நிர்வாகிகளை மேனேஜ் செய்';

  @override
  String get newPost => 'புதிய போஸ்ட்';

  @override
  String get noPostsYet => 'இன்னும் போஸ்டுகள் இல்லை';

  @override
  String get beFirstAskQuestion =>
      'முதலில் நீங்கள் ஒரு கேள்வி கேளுங்கள் அல்லது ஏதாவது ஷேர் செய்யுங்கள்.';

  @override
  String get title => 'தலைப்பு';

  @override
  String get titleRequired => 'தலைப்பு தேவை';

  @override
  String get whatsGoing => 'என்ன விஷயம்?';

  @override
  String get saySomethingBeforePosting =>
      'போஸ்ட் செய்யும் முன் ஏதாவது எழுதுங்கள்';

  @override
  String get couldntRecordVoteCheck =>
      'உங்கள் ஓட்டைப் பதிவு செய்ய முடியவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get deletePostQuestion => 'போஸ்டை நீக்கவா?';

  @override
  String get thisRemovesPostIts =>
      'இது போஸ்டையும் அதன் பதில்களையும் ஃபோரத்திலிருந்து நீக்கும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String couldNotDelete(Object e) {
    return 'நீக்க முடியவில்லை: $e';
  }

  @override
  String get deletePost => 'போஸ்டை நீக்கு';

  @override
  String get reportPost => 'போஸ்டைப் புகாரளி';

  @override
  String fromUser(Object displayName) {
    return '$displayName-இடமிருந்து';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'நிர்வாகிகளை அப்டேட் செய்ய முடியவில்லை: $e';
  }

  @override
  String get maintainers => 'நிர்வாகிகள்';

  @override
  String get maintainersCanDeletePosts =>
      'நிர்வாகிகள் இந்த ஃபோரத்தில் போஸ்டுகளையும் பதில்களையும் நீக்கலாம்.';

  @override
  String get noMaintainersYet => 'இன்னும் நிர்வாகிகள் இல்லை.';

  @override
  String get remove => 'நீக்கு';

  @override
  String get addByRiderUid => 'ரைடர் UID மூலம் சேர்';

  @override
  String couldNotOpenForum(Object e) {
    return 'ஃபோரத்தைத் திறக்க முடியவில்லை: $e';
  }

  @override
  String get yourBikes => 'உங்கள் பைக்குகள்';

  @override
  String get addBikeGarageSee =>
      'ஒரு பைக்கை உங்கள் கராஜில் சேருங்கள், அதன் ஃபோரம் இங்கே தெரியும்.';

  @override
  String get riderForums => 'ரைடர் ஃபோரம்கள்';

  @override
  String get noRiderMadeForums =>
      'ரைடர்கள் உருவாக்கிய ஃபோரம் இன்னும் இல்லை. முதல் ஃபோரத்தை உருவாக்குங்கள்.';

  @override
  String get findForum => 'ஃபோரத்தைக் கண்டுபிடி';

  @override
  String get searchBrandEG => 'பிராண்டைத் தேடு, உதா. Yamaha';

  @override
  String get searchForums => 'ஃபோரம்களைத் தேடு';

  @override
  String get brands => 'பிராண்டுகள்';

  @override
  String get topics => 'டாபிக்குகள்';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount போஸ்டுகள்',
      one: '1 போஸ்ட்',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount ஃபாலோயர்கள்',
      one: '1 ஃபாலோயர்',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'நோட்டிஃபிகேஷன் செட்டிங்ஸ்';

  @override
  String get newMessage => 'புதிய மெசேஜ்';

  @override
  String get newMessageTitle => 'புதிய மெசேஜ்';

  @override
  String get noMessagesYet => 'இன்னும் மெசேஜ்கள் இல்லை';

  @override
  String get startConversation => 'பேசத் தொடங்கு';

  @override
  String get loading => 'லோட் ஆகிறது...';

  @override
  String get sayHi => 'ஹாய் சொல்லுங்க!';

  @override
  String get searchRiderByUsername =>
      'பெயர், @யூசர்நேம் அல்லது ஈமெயிலில் ரைடரைத் தேடு...';

  @override
  String noRidersFoundFor(Object text) {
    return '\"$text\"-க்கு ரைடர்கள் கிடைக்கவில்லை';
  }

  @override
  String get retry => 'மீண்டும் முயற்சி';

  @override
  String get chat => 'சாட்';

  @override
  String get cantMessageThisRider => 'இந்த ரைடருக்கு மெசேஜ் அனுப்ப முடியாது';

  @override
  String get deletedRider => 'நீக்கப்பட்ட ரைடர்';

  @override
  String get chatPeerDeleted => 'இந்த ரைடர் தன் அக்கவுண்டை நீக்கிவிட்டார்';

  @override
  String get messageDeleted => 'மெசேஜ் நீக்கப்பட்டது';

  @override
  String get messageHint => 'மெசேஜ்...';

  @override
  String get spamMisleading => 'ஸ்பேம் அல்லது தவறான தகவல்';

  @override
  String get harassmentBullying => 'தொல்லை அல்லது மிரட்டல்';

  @override
  String get hateSpeech => 'வெறுப்புப் பேச்சு';

  @override
  String get inappropriateContent => 'பொருத்தமற்ற உள்ளடக்கம்';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'புகார் அனுப்பப்பட்டது. விரைவில் பார்ப்போம்.';

  @override
  String failedSubmitReport(Object e) {
    return 'புகாரை அனுப்ப முடியவில்லை: $e';
  }

  @override
  String get report => 'புகாரளி';

  @override
  String get whyReportingThis => 'இதை ஏன் புகாரளிக்கிறீர்கள்?';

  @override
  String get reportReviewPromise =>
      'ஒவ்வொரு புகாரையும் 24 மணி நேரத்துக்குள் ஒருவர் படிப்பார். நீங்கள் புகாரளிக்கும் ரைடருக்கு உங்கள் பெயர் காட்டப்படாது.';

  @override
  String get communityRules => 'கம்யூனிட்டி விதிகள்';

  @override
  String get additionalDetailsOptional => 'கூடுதல் விவரங்கள் (விருப்பம்)';

  @override
  String get submitReport => 'புகாரை அனுப்பு';

  @override
  String get audiencePublic => 'அனைவரும்';

  @override
  String get audienceFollowers => 'ஃபாலோயர்கள்';

  @override
  String get audienceMutual => 'பரஸ்பர ஃபாலோ';

  @override
  String get selfHarm => 'சுய தீங்கு';

  @override
  String get otherReason => 'மற்றவை';

  @override
  String followMyRideLive(String url) {
    return 'என் ரைடை லைவாகப் பாருங்கள்: $url';
  }

  @override
  String get logServiceTitle => 'சர்வீஸைப் பதிவு செய்';

  @override
  String get serviceType => 'சர்வீஸ் வகை';

  @override
  String get whatDidService => 'என்ன சர்வீஸ் செய்தீர்கள்? *';

  @override
  String get eGRadiatorFlush => 'உதா. ரேடியேட்டர் ஃப்ளஷ்';

  @override
  String get nameService => 'சர்வீஸின் பெயரை எழுதுங்கள்';

  @override
  String get odometerKm => 'ஓடோமீட்டர் (km) *';

  @override
  String get requiredField => 'தேவை';

  @override
  String get invalidNumber => 'எண் சரியில்லை';

  @override
  String get odometerSyncFailed =>
      'ஓடோமீட்டரை சிங்க் செய்ய முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get visitSaveFailed =>
      'சர்வீஸ் விசிட்டை சேமிக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get costOptional => 'செலவு (விருப்பம்)';

  @override
  String get notesOptional => 'குறிப்புகள் (விருப்பம்)';

  @override
  String configuredSpec(Object specNote) {
    return 'நீங்கள் அமைத்த ஸ்பெக்: $specNote';
  }

  @override
  String get eGOctane95 =>
      'உதா. ஆக்டேன் 95, 12L ஃபில்-அப், வீட்டுக்குப் பக்கத்து பங்க்...';

  @override
  String get eGUsedMotul => 'உதா. Motul 10W40 போட்டது...';

  @override
  String insertSpec(Object specNote) {
    return 'ஸ்பெக்கைச் சேர்: $specNote';
  }

  @override
  String get saveServiceLog => 'சர்வீஸ் பதிவை சேமி';

  @override
  String get yourMotorcycle => 'உங்கள் பைக்';

  @override
  String get setupMaintenance => 'பராமரிப்பை அமை';

  @override
  String get editTrackedChecks => 'டிராக் செய்யும் செக்குகளை எடிட் செய்';

  @override
  String get skip => 'தவிர்';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeName-க்கு எதையெல்லாம் டிராக் செய்ய வேண்டும்?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'ThrottleIQ கவனிக்க வேண்டிய பாகங்களைத் தேர்வு செய்யுங்கள். ஓடோமீட்டரை வைத்து தேய்மானத்தைக் கணக்கிட்டு, சர்வீஸ் நேரம் வரும் முன் சொல்வோம்.';

  @override
  String get recommended => 'பரிந்துரை';

  @override
  String get selectAll => 'எல்லாம் தேர்வு செய்';

  @override
  String get clear => 'தேர்வை நீக்கு';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount செக்குகளை டிராக் செய்';
  }

  @override
  String get savePreferences => 'விருப்பங்களை சேமி';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCount-இல் $activeInCategory ஆக்டிவ்';
  }

  @override
  String get noActiveBike => 'ஆக்டிவ் பைக் இல்லை';

  @override
  String get addMotorcycleGarageTrack =>
      'பராமரிப்பை டிராக் செய்ய உங்கள் கராஜில் ஒரு பைக்கைச் சேருங்கள்.';

  @override
  String get syncOdo => 'ஓடோ சிங்க்';

  @override
  String get customize => 'கஸ்டமைஸ்';

  @override
  String get log => 'பதிவு செய்';

  @override
  String get resetServiceLog => 'சர்வீஸ் பதிவை ரீசெட் செய்';

  @override
  String get trackedChecks => 'டிராக் செய்யும் செக்குகள்';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount கண்காணிப்பில்';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'எல்லாம் ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'கவனிக்க ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'சரி ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'இன்னும் எந்த செக்கும் டிராக் ஆகவில்லை. தேர்வு செய்ய மேலே \"கஸ்டமைஸ்\" தட்டுங்கள்.';

  @override
  String get noChecksMatchingThis => 'இந்த ஃபில்டருக்கு எந்த செக்கும் இல்லை.';

  @override
  String get serviceHistory => 'சர்வீஸ் ஹிஸ்டரி';

  @override
  String total(Object totalCost) {
    return 'மொத்தம்: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'இன்னும் சர்வீஸ் பதிவுகள் இல்லை.';

  @override
  String get whenServiceBikeLog =>
      'பைக்கை சர்வீஸ் செய்ததும் இங்கே பதிவு செய்யுங்கள், இடைவெளி மீண்டும் முதலிலிருந்து தொடங்கும்.';

  @override
  String get switchBike => 'பைக்கை மாற்று';

  @override
  String get switchAction => 'மாற்று';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'உடனே பராமரிப்பைக் கவனிப்பது நல்லது';

  @override
  String get upcomingScheduledMaintenance => 'அடுத்து வரும் பராமரிப்பு';

  @override
  String get allSystemsNominal => 'எல்லாம் சரியாக உள்ளது';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'டிராக் செய்யும் $total பாகங்களும் நல்ல நிலையில் உள்ளன';
  }

  @override
  String get dueSoonTitle => 'விரைவில்';

  @override
  String get whatWouldLikeMaintain => 'எதையெல்லாம் பராமரிக்க வேண்டும்?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'எல்லாவற்றையும் டிராக் செய்ய வேண்டும் என்று இல்லை. $displayName-க்கு உங்களுக்கு முக்கியமானதைத் தேர்வு செய்யுங்கள், அல்லது தட்டி இடைவெளியை எடிட் செய்து ஸ்பெக் சேருங்கள் (ஆயில் பிராண்டு, டயர் தேதி/சைஸ்):';
  }

  @override
  String get essentials4 => 'முக்கியமானவை (4)';

  @override
  String get all8Items => '8 ஐட்டங்களும்';

  @override
  String get savingPreferences => 'விருப்பங்கள் சேமிக்கப்படுகின்றன...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'டிராக் செய்யத் தொடங்கு ($enabledCount)';
  }

  @override
  String get seeAll20Checks => '20+ செக்குகளும் அட்வான்ஸ்டு செட்டப்பும் பார்';

  @override
  String get dueSoon => 'விரைவில்';

  @override
  String intervalEvery(Object imperial) {
    return '$imperial-க்கு ஒருமுறை';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'கடைசியாகச் செய்தது: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'முந்தைய சர்வீஸ் பதிவு இல்லை';

  @override
  String get edit => 'எடிட்';

  @override
  String get deleteLog => 'பதிவை நீக்கு';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'இந்த $displayLabel பதிவை நிச்சயமாக நீக்கவா?';
  }

  @override
  String get trackDashboard => 'டாஷ்போர்டில் டிராக் செய்';

  @override
  String get calculateWearMonitorInterval =>
      'தேய்மானத்தைக் கணக்கிட்டு இடைவெளியைக் கவனி';

  @override
  String get serviceInterval => 'சர்வீஸ் இடைவெளி';

  @override
  String intervalDistanceKm(String unit) {
    return 'இடைவெளி தூரம் ($unit)';
  }

  @override
  String get enterPositiveNumber => 'பூஜ்யத்தை விடப் பெரிய எண்ணைப் போடுங்கள்';

  @override
  String get specificationsExtraInfo => 'ஸ்பெக் & கூடுதல் தகவல்';

  @override
  String get optionalText => 'விருப்பம்';

  @override
  String get specsOilGradeTyre => 'ஸ்பெக் (ஆயில் கிரேடு, டயர் சைஸ் & தேதி...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'சட்டென்று பார்க்க உங்கள் பராமரிப்பு கார்டில் தெரியும்.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'ஓடோமீட்டர் $newKm $unit-க்கு சிங்க் ஆனது!';
  }

  @override
  String get syncOdometer => 'ஓடோமீட்டரை சிங்க் செய்';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQ-ஐ $displayName உடன் பொருத்து';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'ஆஃப்லைனில் அல்லது போன் டிராக்கிங் இல்லாமல் ஓட்டினீர்களா? பைக்கின் டாஷ்போர்டு/ஸ்பீடோமீட்டரை போட்டோ எடுங்கள், அல்லது இப்போதைய ரீடிங்கைக் கீழே போடுங்கள்.';

  @override
  String get scanningInstrumentCluster => 'மீட்டரை ஸ்கேன் செய்கிறது...';

  @override
  String get takePhoto => 'போட்டோ எடு';

  @override
  String get fromPhotos => 'கேலரியிலிருந்து';

  @override
  String get currentAppOdometer => 'ஆப்பில் உள்ள ஓடோமீட்டர்:';

  @override
  String get physicalInstrumentClusterReading => 'பைக் மீட்டரில் உள்ள ரீடிங் *';

  @override
  String get enterValidPositiveNumber =>
      'பூஜ்யத்தை விடப் பெரிய சரியான எண்ணைப் போடுங்கள்';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit சேர்ந்தது (ஆஃப்லைன் ரைடிங் கணக்கில் வந்தது)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit குறைந்தது (அடிப்படைக் கணக்கு சரிசெய்யப்படுகிறது)';
  }

  @override
  String get confirmSyncOdometer => 'உறுதி செய்து ஓடோமீட்டரை சிங்க் செய்';

  @override
  String get resetSelectedItems => 'தேர்வு செய்தவற்றை ரீசெட் செய்யவா?';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" இன்று, பைக்கின் இப்போதைய ஓடோமீட்டரில் சர்வீஸ் ஆனதாகப் பதிவாகும்; அடுத்த சர்வீஸ் தேதி ரீசெட் ஆகும். பழைய ஹிஸ்டரி அப்படியே இருக்கும்.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount ஐட்டங்கள் இன்று, பைக்கின் இப்போதைய ஓடோமீட்டரில் சர்வீஸ் ஆனதாகப் பதிவாகும்; அவற்றின் அடுத்த சர்வீஸ் தேதிகள் ரீசெட் ஆகும். பழைய ஹிஸ்டரி அப்படியே இருக்கும்.';
  }

  @override
  String get reset => 'ரீசெட்';

  @override
  String get n1ItemResetServiced => '1 ஐட்டம் இன்று சர்வீஸ் ஆனதாக ரீசெட் ஆனது.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count ஐட்டங்கள் இன்று சர்வீஸ் ஆனதாக ரீசெட் ஆயின.';
  }

  @override
  String get resetServiceLogTitle => 'சர்வீஸ் பதிவை ரீசெட் செய்';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayName-இல் இப்போது சர்வீஸ் செய்ததை டிக் செய்யுங்கள்';
  }

  @override
  String get selectedItemsLoggedAs =>
      'தேர்வு செய்தவை இன்று, இப்போதைய ஓடோமீட்டரில் சர்வீஸ் ஆனதாகப் பதிவாகும்; அடுத்த சர்வீஸ் தேதி ரீசெட் ஆகும். எதுவும் நீக்கப்படாது.';

  @override
  String get noTrackedChecksYet =>
      'டிராக் செய்யும் செக்குகள் இன்னும் இல்லை. முதலில் \"கஸ்டமைஸ்\" பகுதியில் சிலவற்றை அமையுங்கள்.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCount-இல் $selectedCount தேர்வு';
  }

  @override
  String get selectItemsReset => 'ரீசெட் செய்ய ஐட்டங்களைத் தேர்வு செய்';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'கடைசியாகச் செய்தது $kmSinceService $unit முன்';
  }

  @override
  String get cropBikePhoto => 'பைக் போட்டோவை கிராப் செய்';

  @override
  String get bikeAdded => 'பைக் சேர்ந்தது.';

  @override
  String get setServiceIntervals => 'சர்வீஸ் இடைவெளியை அமை';

  @override
  String get editBike => 'பைக்கை எடிட் செய்';

  @override
  String get addPhoto => 'போட்டோ சேர்';

  @override
  String get crop => 'கிராப்';

  @override
  String get replace => 'மாற்று';

  @override
  String odometerReadingKm(String unit) {
    return 'ஓடோமீட்டர் ரீடிங் ($unit)';
  }

  @override
  String get bikeColor => 'பைக் கலர்';

  @override
  String get saveChanges => 'மாற்றங்களை சேமி';

  @override
  String get bikeNotFound => 'பைக் கிடைக்கவில்லை';

  @override
  String archived(Object displayName) {
    return '$displayName (ஆர்க்கைவ்)';
  }

  @override
  String get discussThisBike => 'இந்த பைக் பற்றிப் பேசு';

  @override
  String get unarchiveBike => 'ஆர்க்கைவிலிருந்து எடு';

  @override
  String get archiveDeleteBike => 'பைக்கை ஆர்க்கைவ் செய் அல்லது நீக்கு';

  @override
  String get totalDistance => 'மொத்த தூரம்';

  @override
  String get totalRides => 'மொத்த ரைடுகள்';

  @override
  String get odometer => 'ஓடோமீட்டர்';

  @override
  String get engine => 'இன்ஜின்';

  @override
  String get rideHistory => 'ரைடு ஹிஸ்டரி';

  @override
  String get importGpxAction => 'GPX இம்போர்ட்';

  @override
  String gpxImportedMessage(String distance) {
    return 'ரைடு இம்போர்ட் ஆனது: $distance. இனி இந்த பைக்கின் தூரத்தில் சேரும்.';
  }

  @override
  String get gpxImportTooLarge =>
      'இந்த ஃபைல் இம்போர்ட் செய்ய மிகப் பெரியது (அதிகபட்சம் 10 MB அல்லது 100,000 பாயிண்டுகள்).';

  @override
  String get gpxImportNotGpx => 'இது GPX ஃபைல் இல்லை.';

  @override
  String get gpxImportNoTrack =>
      'இந்த GPX ஃபைலில் இம்போர்ட் செய்ய நேரத்துடன் கூடிய டிராக் இல்லை.';

  @override
  String get gpxImportOverlapsRide =>
      'இதே நேரத்தில் உங்களுக்கு ஏற்கனவே ஒரு ரைடு உள்ளது. அதனால் இது இம்போர்ட் ஆகவில்லை.';

  @override
  String get noRidesYetThis => 'இந்த பைக்கில் இன்னும் ரைடுகள் இல்லை';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName-ஐ எடுத்துவிடவா?';
  }

  @override
  String get archivingHidesThisBike =>
      'ஆர்க்கைவ் செய்தால் இந்த பைக் உங்கள் கராஜிலும் பைக் தேர்விலும் தெரியாது. 90 நாட்களுக்குப் பிறகு பைக்கும் அதன் எல்லா ரைடுகளும் பதிவுகளும் நிரந்தரமாக நீக்கப்படும். அதுவரை ஆர்க்கைவிலிருந்து எடுக்கலாம்.';

  @override
  String get deleteBikeAllIts => 'பைக்கையும் அதன் எல்லா ரைடுகளையும் நீக்கு';

  @override
  String get archiveBikeKeepRides =>
      'பைக்கை ஆர்க்கைவ் செய் (ரைடுகள் இருக்கும்)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'இந்த பைக்கை ஆர்க்கைவ் செய்ய முடியவில்லை: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'இந்த பைக்கை நீக்க முடியவில்லை: $e';
  }

  @override
  String get bikeBackGarage => 'பைக் மீண்டும் உங்கள் கராஜில் உள்ளது';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'இந்த பைக்கை ஆர்க்கைவிலிருந்து எடுக்க முடியவில்லை: $e';
  }

  @override
  String get deleteBikeQuestion => 'பைக்கையும் அதன் எல்லா ரைடுகளையும் நீக்கவா?';

  @override
  String get usingDefaultServiceIntervals =>
      'டிஃபால்ட் சர்வீஸ் இடைவெளிகள் பயன்பாட்டில்';

  @override
  String get serviceMaintenance => 'சர்வீஸ் & பராமரிப்பு';

  @override
  String nextSummary(Object summary) {
    return 'அடுத்து: $summary';
  }

  @override
  String get intervals => 'இடைவெளிகள்';

  @override
  String get viewAll => 'எல்லாம் பார்';

  @override
  String get yourBikesTitle => 'உங்கள் பைக்குகள்';

  @override
  String get viewProfile => 'புரொஃபைலைப் பார்';

  @override
  String get myPlaces => 'என் இடங்கள்';

  @override
  String get noBikesYet => 'இன்னும் பைக்குகள் இல்லை';

  @override
  String get addFirstBikeGet => 'தொடங்க உங்கள் முதல் பைக்கைச் சேருங்கள்';

  @override
  String get setActive => 'ஆக்டிவ் ஆக்கு';

  @override
  String get totalLower => 'மொத்தம்';

  @override
  String get ridesLower => 'ரைடுகள்';

  @override
  String get lastRide => 'கடைசி ரைடு';

  @override
  String archivedBikes(Object bikesCount) {
    return 'ஆர்க்கைவ் பைக்குகள் ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount ரைடுகள் · $totalDistanceM';
  }

  @override
  String get unarchive => 'திரும்ப எடு';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'ஓய்வில் உள்ள பைக்குகள் ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'ரிமைண்டர்கள் நிறுத்தம்';

  @override
  String get hibernatedRemindersPausedLong =>
      'ஓய்வில் உள்ளது: சர்வீஸ் ரிமைண்டர்கள் நிறுத்தி வைக்கப்பட்டுள்ளன. எந்த சர்வீஸ் வந்துள்ளது என்று பார்க்க பைக்கை எழுப்புங்கள்; நாள் கணக்கில் வரும் செக்குகள் நின்ற இடத்திலிருந்து தொடரும்.';

  @override
  String get wakeBike => 'எழுப்பு';

  @override
  String get hibernateBike => 'ஓய்வில் வை';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (ஓய்வில்)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName-ஐ ஓய்வில் வைக்கவா?';
  }

  @override
  String get hibernateBikeBody =>
      'ரீபில்ட் போன்ற காரணங்களால் சில காலம் நிறுத்தி வைக்கும் பைக்குக்கு. எதுவும் நீக்கப்படாது: ரைடுகள், ஸ்டோரிகள், பதிவுகள், போட்டோக்கள் எல்லாம் இருக்கும். கராஜ் பட்டியலிலும் பைக் தேர்விலும் தெரியாது, அதன் எல்லா சர்வீஸ் ரிமைண்டர்களும் நிறுத்தி வைக்கப்படும். கராஜின் கீழே உள்ள \"ஓய்வில் உள்ள பைக்குகள்\" பகுதியிலிருந்து எப்போது வேண்டுமானாலும் எழுப்பலாம்; நாள் கணக்கில் வரும் செக்குகள் நின்ற இடத்திலிருந்து தொடரும்.';

  @override
  String get bikeHibernatedSnack =>
      'பைக் ஓய்வில் உள்ளது. ரிமைண்டர்கள் நிறுத்தி வைக்கப்பட்டன.';

  @override
  String get myFollowers => 'என் ஃபாலோயர்கள்';

  @override
  String get onlyMe => 'நான் மட்டும்';

  @override
  String get blockedUsers => 'பிளாக் செய்தவர்கள்';

  @override
  String get noBlockedUsers => 'யாரையும் பிளாக் செய்யவில்லை';

  @override
  String get errorLoadingUser => 'யூசரை லோட் செய்வதில் பிழை';

  @override
  String get unknownUser => 'தெரியாத யூசர்';

  @override
  String get unblock => 'அன்பிளாக் செய்';

  @override
  String couldNotSaveProfile(Object e) {
    return 'புரொஃபைலை சேமிக்க முடியவில்லை: $e';
  }

  @override
  String get editProfile => 'புரொஃபைலை எடிட் செய்';

  @override
  String get displayName => 'காட்டும் பெயர்';

  @override
  String get nickname => 'செல்லப் பெயர்';

  @override
  String get shownCardsFeed => 'கார்டுகளிலும் ஃபீடிலும் தெரியும்';

  @override
  String get usernameField => 'யூசர்நேம்';

  @override
  String get n320LettersNumbers =>
      '3-20 எழுத்துகள், எண்கள் அல்லது அண்டர்ஸ்கோர்';

  @override
  String get bio => 'பயோ';

  @override
  String get whoCanSeeProfile => 'என் புரொஃபைலை யார் பார்க்கலாம்';

  @override
  String get everyone => 'எல்லோரும்';

  @override
  String get mutuals => 'பரஸ்பர ஃபாலோ';

  @override
  String get whoCanSeeBikes => 'என் பைக்குகளை யார் பார்க்கலாம்';

  @override
  String get garageProfileSeparateFrom =>
      'உங்கள் புரொஃபைலில் உள்ள கராஜ். புரொஃபைலை யார் பார்க்கலாம் என்பதிலிருந்து இது தனி.';

  @override
  String get tellRidersAboutYourself =>
      'உங்களைப் பற்றி ரைடர்களுக்குச் சொல்லுங்கள்';

  @override
  String get goodBioGetsMore => 'நல்ல பயோ இருந்தால் ஃபாலோயர்கள் கூடுவார்கள்.';

  @override
  String get eGFzS =>
      'உதா. \"சென்னையில் FZ-S ரைடர். வீக்எண்ட் டூரர். காபியும் கார்னரும்.\"';

  @override
  String get saveBio => 'பயோவை சேமி';

  @override
  String get privacySafety => 'பிரைவசி & பாதுகாப்பு';

  @override
  String get manageAccountsHaveBlocked =>
      'நீங்கள் பிளாக் செய்த அக்கவுண்டுகளை நிர்வகிக்கலாம்';

  @override
  String get seeDemoFeatureTour => 'டெமோ & ஆப் டூர் பார்';

  @override
  String get replayInteractiveFeatureGuides =>
      'ஆப் கைடுகளையும் பாதுகாப்பு விளக்கத்தையும் மீண்டும் பாருங்கள்';

  @override
  String get sendBugReport => 'பக் ரிப்போர்ட் அனுப்பு';

  @override
  String get somethingBrokenLetTeam =>
      'ஏதாவது வேலை செய்யவில்லையா? டீமுக்குச் சொல்லுங்கள்';

  @override
  String get deleteAccount => 'அக்கவுண்டை நீக்கு';

  @override
  String get deleteAccountQuestion => 'அக்கவுண்டை நீக்கவா?';

  @override
  String get thisActionIrreversibleAll =>
      'இதைத் திரும்பப் பெற முடியாது. உங்கள் சைன் இன் விவரமும் இந்த போனில் சேமித்த எல்லாமும் இப்போதே நீக்கப்படும். உங்கள் கிளவுட் டேட்டா (புரொஃபைல், ரைடுகள் மற்றும் GPS டிராக்குகள், பைக்குகள், அவசரத் தொடர்புகள், போஸ்டுகள், மெசேஜ்கள்) நீங்கள் கேட்டதிலிருந்து 30 நாட்களுக்குள் மேனுவலாக நீக்கப்படும். அதைக் கேட்க, நீங்கள் சைன் அப் செய்த ஈமெயிலிலிருந்து hello@blankframe.tech-க்கு ஈமெயில் அனுப்புங்கள்.';

  @override
  String get deletePermanently => 'நிரந்தரமாக நீக்கு';

  @override
  String get deletingAccount => 'அக்கவுண்ட் நீக்கப்படுகிறது...';

  @override
  String errorDeletingAccount(Object e) {
    return 'அக்கவுண்டை நீக்குவதில் பிழை: $e';
  }

  @override
  String get syncIssues => 'சிங்க் பிரச்சனைகள்';

  @override
  String get n1UpdateCouldntBe => '1 அப்டேட்டை அனுப்ப முடியவில்லை';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count அப்டேட்டுகளை அனுப்ப முடியவில்லை';
  }

  @override
  String get rideShare => 'ரைடு ஷேர்';

  @override
  String get endingLiveShare => 'லைவ் ஷேரை முடித்தல்';

  @override
  String get maintenanceLog => 'பராமரிப்பு பதிவு';

  @override
  String get cloudUpdate => 'கிளவுட் அப்டேட்';

  @override
  String get everythingSynced => 'எல்லாம் சிங்க் ஆகியுள்ளது';

  @override
  String get synced => 'சிங்க் ஆனது';

  @override
  String get couldntSyncYetWell =>
      'இன்னும் சிங்க் ஆகவில்லை. பேக்கிரவுண்டில் தொடர்ந்து முயற்சிப்போம்.';

  @override
  String get discardThisUpdate => 'இந்த அப்டேட் வேண்டாமா?';

  @override
  String get itWontBeSent => 'இது அனுப்பப்படாது. இதைத் திரும்பப் பெற முடியாது.';

  @override
  String get signViewProfile =>
      'உங்கள் புரொஃபைலைப் பார்க்க சைன் இன் செய்யுங்கள்';

  @override
  String get userBlocked => 'யூசர் பிளாக் செய்யப்பட்டார்';

  @override
  String get reportUser => 'யூசரைப் புகாரளி';

  @override
  String get blockUser => 'யூசரை பிளாக் செய்';

  @override
  String couldntBlockRider(String error) {
    return 'இந்த ரைடரை பிளாக் செய்ய முடியவில்லை: $error';
  }

  @override
  String get publicLiveLinkTitle => 'பாஸ்வேர்டு லிங்க் (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'ஒவ்வொரு ரைடும் /r/@username-இல் ஷேர் ஆகும். கடைசி ரைடு முடிந்த இடத்தையும் வைத்திருக்கும் (போன் விழுந்துவிட்டால் உதவும்). உங்கள் பாஸ்வேர்டு உள்ளவர்கள் மட்டுமே திறக்க முடியும். டிஃபால்ட்டாக ஆஃப். ரைடின்போது ஷேர் பட்டன் அந்த ஒரு ரைடுக்கான லிங்கையே உருவாக்கும்.';

  @override
  String get publicLiveLinkPasswordTitle => 'லிங்க் பாஸ்வேர்டு';

  @override
  String get publicLiveLinkPasswordBody =>
      'உங்கள் லிங்கைத் திறப்பவர்கள் இதை டைப் செய்ய வேண்டும். குறைந்தது 12 எழுத்துகள் வையுங்கள், நம்பிக்கையானவர்களுக்கு மட்டும் கொடுங்கள். புதிய பாஸ்வேர்டு வைத்தால் பழையது வேலை செய்யாது. அடுத்த ரைடிலிருந்து லைவாகத் தெரியும்.';

  @override
  String get publicLiveLinkPasswordTooShort =>
      'குறைந்தது 12 எழுத்துகள் வையுங்கள்.';

  @override
  String get publicLiveLinkChangePassword => 'பாஸ்வேர்டை மாற்று';

  @override
  String get publicLiveLinkSave => 'சேமி';

  @override
  String get audienceAnyFollower => 'உங்களை ஃபாலோ செய்யும் எவரும்';

  @override
  String get tapEditFinishSetting => 'புரொஃபைலை முழுமையாக்க எடிட் தட்டுங்கள்';

  @override
  String get riderNotFound => 'ரைடர் கிடைக்கவில்லை';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAt முதல் நம்முடன் ஓட்டுகிறார்';
  }

  @override
  String get followersLabel => 'ஃபாலோயர்கள்';

  @override
  String get followingLabel => 'ஃபாலோயிங்';

  @override
  String get message => 'மெசேஜ்';

  @override
  String get totalDistanceLower => 'மொத்த தூரம்';

  @override
  String get ridesLogged => 'பதிவான ரைடுகள்';

  @override
  String get badges => 'பேட்ஜ்கள்';

  @override
  String get noBadgesEarnedYet => 'இன்னும் பேட்ஜ்கள் வாங்கவில்லை';

  @override
  String get myGarageLower => 'என் கராஜ்';

  @override
  String get garage => 'கராஜ்';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'என் பைக்குகளை யார் பார்க்கலாம்: இதை எடிட்டில் மாற்றுங்கள்';

  @override
  String get thisProfilePrivate => 'இந்த புரொஃபைல் பிரைவேட்';

  @override
  String get youreOffline => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get couldntLoadProfile => 'புரொஃபைலை லோட் செய்ய முடியவில்லை';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஐட்டங்களை ரீசெட் செய்',
      one: '1 ஐட்டத்தை ரீசெட் செய்',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ரைடுகள்',
      one: '1 ரைடு',
    );
    return 'இது $_temp0, அவற்றின் ரூட்டுகள், இந்த பைக்கின் பராமரிப்பு பதிவு எல்லாவற்றையும் இந்த போனிலும் கிளவுடிலும் நிரந்தரமாக நீக்கும். உறுதி செய்ய \"$expected\" என்று டைப் செய்யுங்கள்.';
  }

  @override
  String get svcTypeOilChange => 'ஆயில் சேஞ்ச்';

  @override
  String get svcTypeAirFilter => 'ஏர் ஃபில்டர்';

  @override
  String get svcTypeChain => 'செயின் லூப்';

  @override
  String get svcTypeTire => 'டயர் செக்';

  @override
  String get svcTypeRadiatorCoolant => 'ரேடியேட்டர் / கூலன்ட்';

  @override
  String get svcTypeFrontDiscPads => 'முன் டிஸ்க் பேட்';

  @override
  String get svcTypeRearDrumPads => 'பின் டிரம் பேட்';

  @override
  String get svcTypeBrakeFluid => 'பிரேக் ஃப்ளூயிட்';

  @override
  String get svcTypeSparkPlug => 'ஸ்பார்க் பிளக்';

  @override
  String get svcTypeBattery => 'பேட்டரி';

  @override
  String get svcTypeValveClearance => 'வால்வ் கிளியரன்ஸ்';

  @override
  String get svcTypeClutchCable => 'கிளட்ச் கேபிள்';

  @override
  String get svcTypeSuspension => 'சஸ்பென்ஷன்';

  @override
  String get svcTypeOilFilter => 'ஆயில் ஃபில்டர்';

  @override
  String get svcTypeChainTension => 'செயின் லூஸ் & டென்ஷன்';

  @override
  String get svcTypeBrakeRotors => 'பிரேக் ரோட்டார் / டிஸ்க்';

  @override
  String get svcTypeForkSeals => 'ஃபோர்க் ஆயில் & சீல்';

  @override
  String get svcTypeWheelBearings => 'வீல் பேரிங்';

  @override
  String get svcTypeDriveBelt => 'டிரைவ் பெல்ட்';

  @override
  String get svcTypeThrottleCables => 'த்ராட்டில் & கேபிள்';

  @override
  String get svcTypeFuel => 'பெட்ரோல்';

  @override
  String get svcTypeCustom => 'கஸ்டம்';

  @override
  String get svcDescOilChange => 'இன்ஜின் ஆயிலை வடித்து புது ஆயில் ஊற்றவும்.';

  @override
  String get svcDescOilFilter =>
      'அழுக்கு சேராமல் இருக்க ஆயில் ஃபில்டரை மாற்றவும்.';

  @override
  String get svcDescAirFilter =>
      'காற்று நன்றாகப் போக ஏர் ஃபில்டரை கிளீன் செய்யவும் அல்லது மாற்றவும்.';

  @override
  String get svcDescChain =>
      'செயினில் உள்ள அழுக்கைத் துடைத்து செயின் லூப் போடவும்.';

  @override
  String get svcDescChainTension =>
      'செயின் லூஸைப் பார்த்து பின் ஆக்ஸிலை நேராக வைக்கவும்.';

  @override
  String get svcDescTire =>
      'டயர் காற்று, ட்ரெட் தேய்மானம், ரப்பர் வெடிப்பு பார்க்கவும்.';

  @override
  String get svcDescRadiatorCoolant =>
      'ரேடியேட்டர் கூலன்டை வடித்து புதிதாக நிரப்பவும்.';

  @override
  String get svcDescFrontDiscPads =>
      'முன் பிரேக் பேட் எவ்வளவு தடிமன் மீதி உள்ளது என்று பார்க்கவும்.';

  @override
  String get svcDescRearDrumPads =>
      'பின் பிரேக் பேட் அல்லது டிரம் பிரேக் ஷூவைப் பார்க்கவும்.';

  @override
  String get svcDescBrakeFluid =>
      'பிரேக்கை பிளீட் செய்து DOT பிரேக் ஃப்ளூயிட் நிரப்பவும்.';

  @override
  String get svcDescSparkPlug =>
      'எலெக்ட்ரோடு கேப்பைப் பார்க்கவும் அல்லது ஸ்பார்க் பிளக்கை மாற்றவும்.';

  @override
  String get svcDescBattery =>
      'பேட்டரி வோல்டேஜ், கனெக்ஷன், சார்ஜ் நிலை பார்க்கவும்.';

  @override
  String get svcDescValveClearance =>
      'இன்டேக் / எக்ஸாஸ்ட் வால்வ் கிளியரன்ஸை அளந்து சரிசெய்யவும்.';

  @override
  String get svcDescClutchCable =>
      'கிளட்ச் லீவர் ஃப்ரீ-பிளே பார்த்து கேபிளுக்கு லூப் போடவும்.';

  @override
  String get svcDescThrottleCables =>
      'த்ராட்டில் பிளே, விட்டதும் திரும்புவதைப் பார்த்து கேபிளுக்கு லூப் போடவும்.';

  @override
  String get svcDescSuspension =>
      'பின் ஷாக் டேம்பிங், லிங்கேஜ் புஷ் பார்க்கவும்.';

  @override
  String get svcDescForkSeals =>
      'முன் ஃபோர்க் சீலில் ஆயில் கசிவு பார்த்து ஃபோர்க் ஆயிலை மாற்றவும்.';

  @override
  String get svcDescBrakeRotors =>
      'பிரேக் டிஸ்க் தடிமனை அளந்து வளைவு உள்ளதா பார்க்கவும்.';

  @override
  String get svcDescWheelBearings =>
      'முன், பின் வீல் பேரிங்கில் ஆட்டம்/கரகரப்பு உள்ளதா பார்க்கவும்.';

  @override
  String get svcDescDriveBelt => 'பெல்ட் லூஸ், பல் நிலை, டென்ஷன் பார்க்கவும்.';

  @override
  String get svcDescFuel =>
      'பெட்ரோல் ஃபில்-அப், டேங்க் ரேஞ்ச், பெட்ரோல் வகையை டிராக் செய்யவும்.';

  @override
  String get svcDescCustom => 'ரைடர் தானே அமைத்த பராமரிப்பு செக்.';

  @override
  String get maintCatEngine => 'இன்ஜின் & ஆயில்/ஃப்ளூயிட்';

  @override
  String get maintCatDrivetrain => 'டிரைவ் & கண்ட்ரோல்';

  @override
  String get maintCatBraking => 'பிரேக் சிஸ்டம்';

  @override
  String get maintCatChassisElectrical => 'சேஸிஸ் & எலெக்ட்ரிக்கல்';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km தாமதம்';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · இன்னும் $km km-இல்';
  }

  @override
  String get noReviewsYet => 'இன்னும் ரிவியூ இல்லை';

  @override
  String get pickLocationMapFirst =>
      'முதலில் மேப்பில் இடத்தைத் தேர்வு செய்யுங்கள்.';

  @override
  String get takeAPhoto => 'போட்டோ எடு';

  @override
  String get chooseFromGallery => 'கேலரியிலிருந்து தேர்வு செய்';

  @override
  String get couldNotOpenCamera => 'கேமரா அல்லது கேலரியைத் திறக்க முடியவில்லை.';

  @override
  String get couldntLookThatSpot =>
      'அந்த இடத்தைத் தேடிக் கண்டுபிடிக்க முடியவில்லை. நீங்களே எழுதுங்கள்.';

  @override
  String get photoDidntUploadSaving =>
      'போட்டோ அப்லோட் ஆகவில்லை. போட்டோ இல்லாமல் இடம் சேமிக்கப்படுகிறது.';

  @override
  String couldNotAddPlace(Object e) {
    return 'இடத்தைச் சேர்க்க முடியவில்லை: $e';
  }

  @override
  String get addPhotoOptional => 'போட்டோ சேர் (விருப்பம்)';

  @override
  String get shopfrontPictureMakesThis =>
      'கடை முன்பக்க போட்டோ இருந்தால் இடத்தை எளிதில் கண்டுபிடிக்கலாம்';

  @override
  String get couldntLoadThatPhoto => 'அந்த போட்டோவை லோட் செய்ய முடியவில்லை';

  @override
  String get replacePhoto => 'போட்டோவை மாற்று';

  @override
  String get removePhoto => 'போட்டோவை நீக்கு';

  @override
  String get addPlace => 'இடம் சேர்';

  @override
  String get location => 'லொகேஷன்';

  @override
  String get category => 'வகை';

  @override
  String get nameStar => 'பெயர் *';

  @override
  String get eGRahmanMotors => 'உதா. ரஹ்மான் மோட்டார்ஸ்';

  @override
  String get addressOptional => 'முகவரி (விருப்பம்)';

  @override
  String get eGBesideOmuk => 'உதா. ஓமுக் ஸ்கூல் பக்கத்தில், மிர்பூர் 10';

  @override
  String get writeItWayYoud =>
      'நண்பருக்கு வழி சொல்வது போல எழுதுங்கள்: தெரு முகவரி வேண்டாம், அடையாளம் சொல்லுங்கள். \"ஓமுக் ஸ்கூல் பக்கத்தில்\" அல்லது \"மிர்பூர் 10 ரவுண்டானா தாண்டியதும்\" என்றால் இங்கே ரொம்ப உதவும்.';

  @override
  String get lookingUp => 'தேடுகிறது…';

  @override
  String get usePinsArea => 'மேப்பில் குறித்த ஏரியாவைப் பயன்படுத்து';

  @override
  String get phoneOptional => 'போன் (விருப்பம்)';

  @override
  String get hoursOptional => 'நேரம் (விருப்பம்)';

  @override
  String get eG9am9pm => 'உதா. 9am - 9pm, அல்லது 24/7';

  @override
  String get haventAddedAnyPlaces =>
      'நீங்கள் இன்னும் எந்த இடத்தையும் சேர்க்கவில்லை';

  @override
  String verified(Object displayName) {
    return '$displayName · சரிபார்த்தது';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'இந்த இடத்துக்கு ஏற்கனவே ரிவியூ எழுதிவிட்டீர்கள்.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'ரிவியூவை அனுப்ப முடியவில்லை: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'போட்டோக்கள் அப்லோட் ஆகவில்லை ($e). உங்கள் ரிவியூ அப்படியே உள்ளது. மீண்டும் முயற்சிக்க \"ரிவியூவை அனுப்பு\" தட்டுங்கள்.';
  }

  @override
  String get place => 'இடம்';

  @override
  String get placeNotFound => 'இடம் கிடைக்கவில்லை';

  @override
  String get addReview => 'உங்கள் ரிவியூ எழுதுங்கள்';

  @override
  String get rateThisPlace => 'ரேட்டிங் கொடு';

  @override
  String get shareExperience => 'உங்கள் அனுபவத்தைச் சொல்லுங்கள்...';

  @override
  String get submitReview => 'ரிவியூவை அனுப்பு';

  @override
  String get reviews => 'ரிவியூக்கள்';

  @override
  String get noReviewsYetBe => 'இன்னும் ரிவியூ இல்லை. முதல் ஆளாக எழுதுங்கள்!';

  @override
  String get officialPoint => 'அதிகாரப்பூர்வ மையம்';

  @override
  String get n00Reviews => '★ 0 (0 ரிவியூ)';

  @override
  String get couldntOpenMapsApp =>
      'வழி காட்ட மேப்ஸ் ஆப்பைத் திறக்க முடியவில்லை';

  @override
  String get couldntOpenDialler => 'டயலரைத் திறக்க முடியவில்லை';

  @override
  String get call => 'கால் செய்';

  @override
  String get youLabel => 'நீங்கள்';

  @override
  String get recordThisRideThrottleiq =>
      'இந்த ரைடை ThrottleIQ-இல் பதிவு செய்யவா?';

  @override
  String get mapsAppGivesDirections =>
      'உங்கள் மேப்ஸ் ஆப் வழி காட்டும். அதே நேரத்தில் ThrottleIQ பேக்கிரவுண்டில் பயணத்தைப் பதிவு செய்யலாம்.';

  @override
  String get recordGo => 'பதிவு செய்து கிளம்பு';

  @override
  String get justDirections => 'வழி மட்டும் போதும்';

  @override
  String get dontAskAgain => 'இனி கேட்க வேண்டாம்';

  @override
  String get noNewPlacesFound => 'அருகில் புதிய இடங்கள் எதுவும் கிடைக்கவில்லை';

  @override
  String couldNotImportNearby(Object e) {
    return 'அருகிலுள்ள இடங்களை இம்போர்ட் செய்ய முடியவில்லை: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'அருகிலுள்ள இடங்களை OpenStreetMap-இலிருந்து இம்போர்ட் செய்';

  @override
  String get allFilter => 'எல்லாம்';

  @override
  String get browseRoutes => 'ரூட்டுகளைப் பார் →';

  @override
  String get openSettings => 'செட்டிங்ஸைத் திற';

  @override
  String get placesCommunityNote =>
      'இந்த மேப்பை உங்களைப் போன்ற ரைடர்களே உருவாக்குகிறார்கள். உங்கள் பகுதி ரைடர்கள் அதிக இடங்களைச் சேர்த்தால், இது இன்னும் பயனுள்ளதாகும். நல்ல மெக்கானிக் ஷாப் தெரியுமா? சேருங்கள்.';

  @override
  String get inviteFriendsNote =>
      'நண்பர்களுடன் ரைட் போனால் இன்னும் ஜாலி. உங்களுடன் ஓட்டுபவர்களை அழையுங்கள்.';

  @override
  String inviteFriendsMessage(String url) {
    return 'என் ரைடுகளை ThrottleIQ-ல் பதிவு செய்கிறேன். டவுன்லோட் செய்து என்னுடன் ஓட்டுங்கள்: $url';
  }

  @override
  String get noPlacesNearbyYet => 'அருகில் இன்னும் இடங்கள் இல்லை';

  @override
  String get addGarageFuelPump =>
      'மற்ற ரைடர்களுக்கு உதவ ஒரு மெக்கானிக் ஷாப், பெட்ரோல் பங்க், ஸ்பேர் பார்ட்ஸ் கடை அல்லது பைக்கர் கஃபேயைச் சேருங்கள்.';

  @override
  String get addPlaceLower => 'இடம் சேர்';

  @override
  String get placesHubTabPlaces => 'இடங்கள்';

  @override
  String get placesHubTabRoutes => 'ரூட்டுகள்';

  @override
  String get placesHubTabSaved => 'சேமித்தவை';

  @override
  String get placesSearchHint => 'பங்க், மெக்கானிக் ஷாப், பைக்கர் கஃபே தேடு…';

  @override
  String get placesClearSearch => 'தேடலை அழி';

  @override
  String get placesFiltersTooltip => 'ஃபில்டர்கள்';

  @override
  String get placesMapView => 'மேப்';

  @override
  String get placesFullMap => 'முழுத்திரை மேப்';

  @override
  String get placesExitFullMap => 'முழுத்திரையை மூடு';

  @override
  String get placesListView => 'பட்டியல்';

  @override
  String get placesLocateMe => 'என் இடத்தைக் காட்டு';

  @override
  String get placesRadiusLabel => 'தேடும் தூரம்';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'வரிசை';

  @override
  String get placesSortDistance => 'அருகில் உள்ளவை';

  @override
  String get placesSortRating => 'டாப் ரேட்டிங்';

  @override
  String get placesVerifiedOnly => 'சரிபார்த்த இடங்கள் மட்டும்';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQ டீம் சரிபார்த்தது';

  @override
  String get placesFeaturesLabel => 'வசதிகள்';

  @override
  String get placesFiltersReset => 'ரீசெட்';

  @override
  String get placesNoMatches => 'பொருந்தும் இடங்கள் இல்லை';

  @override
  String get placesNoMatchesHint =>
      'தேடும் தூரத்தை அதிகமாக்குங்கள், வேறு வகை பாருங்கள் அல்லது ஃபில்டர்களைக் குறையுங்கள்.';

  @override
  String get placesClearFilters => 'ஃபில்டர்களை அழி';

  @override
  String placesWidenRadius(String km) {
    return '$km km வரை தேடு';
  }

  @override
  String get placesSearchWider => 'இன்னும் தூரம் தேடு';

  @override
  String placesSearchingWider(String km) {
    return 'இன்னும் தூரம் தேடுகிறது: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km-க்குள் எதுவும் இல்லை.';
  }

  @override
  String get placesWideSearchCapped =>
      'தூரத் தேடலின் அளவு இப்போதைக்கு முடிந்தது. அருகிலுள்ள இடங்கள் மட்டும் தெரியும்; பிறகு முயற்சி செய்யுங்கள்.';

  @override
  String get placesWideSearchCoolDown =>
      'மீண்டும் தூரம் தேடும் முன் சில நொடிகள் பொறுங்கள்.';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQ தன் தினசரி சர்வர் அளவைத் தாண்டியிருக்கும் வரை தூரத் தேடல் வேலை செய்யாது.';

  @override
  String get placesWideSearchFailed =>
      'தூரத் தேடல் செய்ய முடியவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get placeTagOpen24h => '24/7 திறந்திருக்கும்';

  @override
  String get placeTagOctane95 => 'ஆக்டேன் 95';

  @override
  String get placeTagDigitalPayment => 'டிஜிட்டல் பேமெண்ட்';

  @override
  String get placeTagEfiDiagnostics => 'EFI செக்கப்';

  @override
  String get placeTagPunctureRepair => 'பஞ்சர் ஒட்டும் இடம்';

  @override
  String get placeTagPaddockStand => 'பேடாக் ஸ்டாண்ட்';

  @override
  String get placeTagGenuineParts => 'ஒரிஜினல் பார்ட்ஸ்';

  @override
  String get placeTagBikeParking => 'பைக் பார்க்கிங்';

  @override
  String get placeTagRestrooms => 'டாய்லெட்';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes நிமிடம்';
  }

  @override
  String get placeVerifiedBadge => 'சரிபார்த்தது';

  @override
  String get placeRiderApproved => 'ரைடர்கள் சிபாரிசு';

  @override
  String get placeRiderApprovedHint =>
      'குறைந்தது 5 ThrottleIQ ரைடர்கள் 4.5★ அல்லது அதற்கு மேல் ரேட்டிங் கொடுத்தது';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating (Google-இல் $count)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடர்கள்',
      one: '1 ரைடர்',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'சேமி';

  @override
  String get placeSavedLabel => 'சேமித்தது';

  @override
  String get placeSavedSnack =>
      'சேமித்தாயிற்று. ஆஃப்லைனிலும் \"சேமித்தவை\" டேபில் பார்க்கலாம்';

  @override
  String get placeUnsavedSnack => 'சேமித்த இடங்களிலிருந்து நீக்கப்பட்டது';

  @override
  String get placeSaveFailed => 'சேமித்த இடங்களை அப்டேட் செய்ய முடியவில்லை';

  @override
  String radarWithin(String km) {
    return '$km km-க்குள்';
  }

  @override
  String get placesScanOsmTitle => 'இங்கே மேப்பில் இன்னும் எதுவும் இல்லை';

  @override
  String get placesScanOsmBody =>
      'இந்த ஏரியாவில் உள்ள பெட்ரோல் பங்க், மெக்கானிக் ஷாப், ஸ்பேர் பார்ட்ஸ் கடைகளை OpenStreetMap என்ற இலவச கம்யூனிட்டி மேப்பிலிருந்து ThrottleIQ எடுக்கலாம். நீங்கள் தட்டினால் மட்டுமே இது நடக்கும், ஒரே இடத்தை இருமுறை சேர்க்காது.';

  @override
  String get placesScanOsm => 'OpenStreetMap ஸ்கேன் செய்';

  @override
  String get placesScanning => 'ஸ்கேன் செய்கிறது…';

  @override
  String get placesOsmDialogTitle =>
      'OpenStreetMap-இலிருந்து இம்போர்ட் செய்யவா?';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km-க்குள் OpenStreetMap-இல் உள்ள, ThrottleIQ-இல் இன்னும் இல்லாத பெட்ரோல் பங்க், மெக்கானிக் ஷாப், ஸ்பேர் பார்ட்ஸ் கடைகளைச் சேர்க்கும். ஏற்கனவே உள்ள இடங்கள் மீண்டும் சேராது.';
  }

  @override
  String get placesOsmImportAction => 'இம்போர்ட்';

  @override
  String get placesMoreActions => 'மேலும்';

  @override
  String get placesAddedByMe => 'நான் சேர்த்த இடங்கள்';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ-க்கு உங்கள் லொகேஷன் தெரியவில்லை';

  @override
  String get placesAllowLocation => 'லொகேஷனை அனுமதி';

  @override
  String get placesGpsOffTitle => 'GPS ஆஃபில் உள்ளது';

  @override
  String get placesOfflineTitle => 'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள்';

  @override
  String get placesOfflineBody =>
      'அருகிலுள்ள இடங்களுக்கு இன்டர்நெட் தேவை. நீங்கள் சேமித்த இடங்கள் ஆஃப்லைனிலும் வேலை செய்யும்.';

  @override
  String get placesOpenSaved => 'சேமித்த இடங்களைத் திற';

  @override
  String get savedPlacesEmptyTitle => 'சேமித்த இடங்கள் இன்னும் இல்லை';

  @override
  String get savedPlacesEmptyBody =>
      'ஒரு இடத்தை இங்கே வைக்க அதன் புக்மார்க்கைத் தட்டுங்கள். சிக்னல் இல்லாவிட்டாலும் சேமித்த இடங்கள் தெரியும்.';

  @override
  String get savedPlacesContributedBody =>
      'மற்ற ரைடர்களுக்காக நீங்கள் சேர்த்த இடங்களைப் பார்த்து நிர்வகிக்கலாம்.';

  @override
  String get addPlaceFeaturesLabel => 'வசதிகள் (விருப்பம்)';

  @override
  String get addPlaceFeaturesHint =>
      'அடுத்து வரும் ரைடருக்கு என்ன தெரிந்தால் உதவும்?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count இடங்கள்',
      one: '1 இடம்',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'யார் பார்க்கலாம் என்பதை அப்டேட் செய்ய முடியவில்லை: $e';
  }

  @override
  String get deleteRouteQuestion => 'ரூட்டை நீக்கவா?';

  @override
  String get thisRemovesSavedRoute =>
      'இது சேமித்த ரூட்டை நீக்கும். அது வந்த ரைடு அப்படியே இருக்கும்.';

  @override
  String get deleteRouteTitle => 'ரூட்டை நீக்கு';

  @override
  String get routeNotFound => 'ரூட் கிடைக்கவில்லை';

  @override
  String get turns => 'திருப்பங்கள்';

  @override
  String get ridden => 'ஓட்டியது';

  @override
  String get privateLabel => 'பிரைவேட்';

  @override
  String get anyRiderCanFind =>
      'எந்த ரைடரும் இந்த ரூட்டைக் கண்டுபிடித்து ஓட்டலாம்';

  @override
  String get onlyCanSeeThis => 'இந்த ரூட்டை நீங்கள் மட்டுமே பார்க்க முடியும்';

  @override
  String get startNavigation => 'நேவிகேஷன் தொடங்கு';

  @override
  String get turnByTurn => 'திருப்பத்துக்குத் திருப்பம்';

  @override
  String get derivedFromRecordedTrack =>
      'பதிவான டிராக்கிலிருந்து எடுத்தது. தூரங்கள் ரூட் வழியாக அளந்தவை.';

  @override
  String get sharedByAnotherRider => 'இன்னொரு ரைடர் ஷேர் செய்தது';

  @override
  String sharedBy(Object value) {
    return '$value ஷேர் செய்தது';
  }

  @override
  String get canRideItBut =>
      'நீங்கள் ஓட்டலாம், ஆனால் இதன் ஓனர் மட்டுமே மாற்றவோ நீக்கவோ முடியும்.';

  @override
  String get locationPermissionOffSo =>
      'லொகேஷன் அனுமதி ஆஃபில் உள்ளதால் திருப்பங்களை டிராக் செய்ய முடியவில்லை. நேவிகேட் செய்ய செட்டிங்ஸில் ஆன் செய்யுங்கள்.';

  @override
  String get locationServicesOffTurn =>
      'லொகேஷன் ஆஃபில் உள்ளது. நேவிகேட் செய்ய ஆன் செய்யுங்கள்.';

  @override
  String get thisRouteHasNo => 'இந்த ரூட்டில் பின்தொடர டிராக் இல்லை.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'ரூட்டை விட்டு விலகினீர்கள், $distanceM தூரத்தில்';
  }

  @override
  String get remaining => 'மீதி';

  @override
  String get eta => 'மீதி நேரம்';

  @override
  String get end => 'முடி';

  @override
  String get etaUnderAMinute => '<1 நிமி';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes நிமி';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours மணி $minutes நிமி';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance-இல்';
  }

  @override
  String get navArrivedStillRecording =>
      'வந்து சேர்ந்தாயிற்று, ரைடு இன்னும் பதிவாகிறது';

  @override
  String get navGuidanceStoppedStillRecording =>
      'வழிகாட்டல் ஆஃப். உங்கள் ரைடு இன்னும் பதிவாகிறது.';

  @override
  String get navStopGuidance => 'வழிகாட்டலை நிறுத்து';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns திருப்பங்கள்';
  }

  @override
  String get navRecordsRideExplainer =>
      'இந்த ரூட்டைப் பின்தொடர்ந்தால், ரெக்கார்டு பட்டன் போலவே ஒரு ரைடு பதிவாகும்.';

  @override
  String get navAttachExplainer =>
      'நீங்கள் ஏற்கனவே பதிவு செய்யும் ரைடில் வழிகாட்டல் சேர்க்கப்படும்.';

  @override
  String get navStartRideAndGuide => 'ரைடைத் தொடங்கி வழி காட்டு';

  @override
  String get navGuideOnThisRide => 'இந்த ரைடில் வழி காட்டு';

  @override
  String followedRoutePill(Object name) {
    return '$name ரூட்டில் சென்றது';
  }

  @override
  String get routes => 'ரூட்டுகள்';

  @override
  String get myRoutes => 'என் ரூட்டுகள்';

  @override
  String get discover => 'புதிய ரூட்டுகள்';

  @override
  String get noSavedRoutesYet => 'சேமித்த ரூட்டுகள் இன்னும் இல்லை';

  @override
  String get noPublicRoutesYet => 'பொது ரூட்டுகள் இன்னும் இல்லை';

  @override
  String get finishRideThenTap =>
      'ஒரு ரைடை முடித்து, ஷேர் திரையில் \"ரூட்டாக சேமி\" தட்டுங்கள்.';

  @override
  String get publicRoutesOtherRiders =>
      'மற்ற ரைடர்கள் சேமிக்கும் பொது ரூட்டுகள் இங்கே தெரியும்.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× ஓட்டியது';
  }

  @override
  String get thisRideHasNo => 'இந்த ரைடில் ரூட்டாக சேமிக்க டிராக் இல்லை.';

  @override
  String get routeSaved => 'ரூட் சேமிக்கப்பட்டது';

  @override
  String get loadingTrack => 'டிராக் லோட் ஆகிறது…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount பாயிண்டுகள்';
  }

  @override
  String get routeName => 'ரூட் பெயர்';

  @override
  String get eGDhakaMawa => 'உதா. சென்னை – மகாபலிபுரம் காலை ரைடு';

  @override
  String get giveRouteName => 'ரூட்டுக்கு ஒரு பெயர் கொடுங்கள்';

  @override
  String get roadSurfaceBestTime =>
      'ரோடு எப்படி, எப்போது ஓட்டினால் நல்லது, எங்கே நிறுத்தலாம்…';

  @override
  String get saveRoute => 'ரூட்டை சேமி';

  @override
  String get topSpeed => 'உச்ச வேகம்';

  @override
  String get bestScore => 'சிறந்த ஸ்கோர்';

  @override
  String get allRides => 'எல்லா ரைடுகளும்';

  @override
  String get noRidesYetDot => 'இன்னும் ரைடுகள் இல்லை.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCount-இல் $shownCount தெரிகிறது';
  }

  @override
  String get distanceLower => 'தூரம்';

  @override
  String get topLower => 'உச்சம்';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount சடன் பிரேக்',
      one: '1 சடன் பிரேக்',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount ஜெர்க்',
      one: '1 ஜெர்க்',
    );
    return '$_temp0 · $rapidAccelCount சடன் ஆக்ஸிலரேஷன் · $_temp1';
  }

  @override
  String get journey => 'உங்கள் பயணம்';

  @override
  String get goRideStartJourney => 'உங்கள் பயணத்தைத் தொடங்க ஒரு ரைடு போங்க.';

  @override
  String get totalKm => 'மொத்த km';

  @override
  String level(Object level, Object rank) {
    return 'லெவல் $level · $rank';
  }

  @override
  String get distanceOverTime => 'நாளடைவில் தூரம்';

  @override
  String get avgSpeedOverTime => 'நாளடைவில் சராசரி வேகம்';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCount-இல் $earnedCount வாங்கியது';
  }

  @override
  String get avgSpeedLower => 'சராசரி வேகம்';

  @override
  String get topSpeedLower => 'உச்ச வேகம்';

  @override
  String get score => 'ஸ்கோர்';

  @override
  String get recentRides => 'சமீப ரைடுகள்';

  @override
  String get rides => 'உங்கள் ரைடுகள்';

  @override
  String shown(Object showing, Object total) {
    return '$total-இல் $showing தெரிகிறது';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $badgesCount-இல் $earnedCount வாங்கியது';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'நீங்கள்: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'அடுத்து: $def, இன்னும் $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'எல்லா நிலைகளும் வாங்கியாயிற்று. இங்கே இனி துரத்த எதுவும் இல்லை.';

  @override
  String earnedThreshold(Object threshold) {
    return 'வாங்கியாயிற்று. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold நீங்கள் $threshold2 $unit-இல் $progress தொட்டுவிட்டீர்கள்.';
  }

  @override
  String get notEnoughRidesYet => 'போதுமான ரைடுகள் இன்னும் இல்லை';

  @override
  String get ridesAnalyticsTab => 'அனலிட்டிக்ஸ்';

  @override
  String get ridesHistoryTab => 'ஹிஸ்டரி';

  @override
  String riderLevel(int level) {
    return 'லெவல் $level';
  }

  @override
  String get chartDistancePerRide => 'ஒரு ரைடின் தூரம்';

  @override
  String get chartWeeklyDistance => 'வார தூரம்';

  @override
  String get chartAvgSpeed => 'சராசரி வேகம்';

  @override
  String get chartTopSpeed => 'உச்ச வேகம்';

  @override
  String get chartRideDuration => 'ரைடு நேரம்';

  @override
  String get chartMovingVsStopped => 'ஓட்டம் vs நிறுத்தம்';

  @override
  String get chartJamTime => 'டிராஃபிக்கில் மாட்டிய நேரம்';

  @override
  String get chartRidingScore => 'ரைடிங் ஸ்கோர்';

  @override
  String get chartHardBraking => 'சடன் பிரேக்';

  @override
  String get chartRapidAccel => 'சடன் ஆக்ஸிலரேஷன்';

  @override
  String get chartOverspeed => 'ரைடுக்கு ஓவர்ஸ்பீடு அலர்ட்';

  @override
  String get chartMaxLean => 'ரைடுக்கு அதிகபட்ச லீன் ஆங்கிள்';

  @override
  String get chartPeakG => 'ரைடுக்கு உச்ச கார்னரிங் g';

  @override
  String get chartElevationGain => 'ரைடுக்கு மொத்த ஏற்றம்';

  @override
  String get chartActivityCalendar => 'ரைடு போன நாட்கள்';

  @override
  String get chartHourOfDay => 'மணி வாரியாக ரைடுகள்';

  @override
  String get chartWeekday => 'கிழமை வாரியாக ரைடுகள்';

  @override
  String get chartDistanceByBike => 'பைக் வாரியாக தூரம்';

  @override
  String get chartLongestRides => 'நீண்ட ரைடுகள்';

  @override
  String get analyticsRange7d => '7 நாள்';

  @override
  String get analyticsRange30d => '30 நாள்';

  @override
  String get analyticsRange90d => '90 நாள்';

  @override
  String get analyticsRange1y => '1 வருடம்';

  @override
  String get analyticsRangeAll => 'எல்லாம்';

  @override
  String get analyticsMin => 'குறைந்தது';

  @override
  String get analyticsMax => 'அதிகம்';

  @override
  String get analyticsAvg => 'சராசரி';

  @override
  String get analyticsTotal => 'மொத்தம்';

  @override
  String get analyticsTrend => 'முந்தையதை விட';

  @override
  String get analyticsNoTrend => 'முந்தைய டேட்டா இல்லை';

  @override
  String get analyticsInsight => 'கவனித்தது';

  @override
  String get analyticsData => 'டேட்டா';

  @override
  String get analyticsDownloadData => 'டேட்டாவை டவுன்லோட் செய்';

  @override
  String get analyticsExportFailed => 'டேட்டாவை எக்ஸ்போர்ட் செய்ய முடியவில்லை';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'தேதி';

  @override
  String get analyticsColWeekOf => 'வாரத் தொடக்கம்';

  @override
  String get analyticsColHour => 'மணி';

  @override
  String get analyticsColDay => 'கிழமை';

  @override
  String get analyticsColBike => 'பைக்';

  @override
  String get analyticsColRides => 'ரைடுகள்';

  @override
  String get analyticsColMoving => 'ஓட்டம்';

  @override
  String get analyticsColStopped => 'நிறுத்தம்';

  @override
  String get analyticsColLateral => 'கார்னரிங்';

  @override
  String get analyticsColAccel => 'ஆக்ஸிலரேஷன்';

  @override
  String get analyticsColBrake => 'பிரேக்கிங்';

  @override
  String get analyticsColClimb => 'ஏற்றம்';

  @override
  String get analyticsColDescent => 'இறக்கம்';

  @override
  String get analyticsUnitMin => 'நிமி';

  @override
  String get analyticsUnitRides => 'ரைடுகள்';

  @override
  String get analyticsUnitEvents => 'முறை';

  @override
  String get analyticsUnknownBike => 'தெரியாத பைக்';

  @override
  String get yearInReviewTitle => 'வருட ரீவைண்ட்';

  @override
  String yearInReviewHeading(String year) {
    return 'இரண்டு சக்கரத்தில் என் $year';
  }

  @override
  String get yearInReviewLongestRide => 'நீண்ட ரைடு';

  @override
  String get yearInReviewFavouriteBike => 'ஃபேவரிட் பைக்';

  @override
  String get yearInReviewShareFailed =>
      'படத்தை உருவாக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get yearInReviewLoadFailed => 'உங்கள் ரைடுகளை லோட் செய்ய முடியவில்லை.';

  @override
  String get yearInReviewRideTime => 'ஓட்டிய நேரம்';

  @override
  String yearInReviewHours(String hours) {
    return '$hours மணி';
  }

  @override
  String get yearInReviewBusiestMonth => 'அதிகம் ஓட்டிய மாதம்';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$year-ஐ விட $change';
  }

  @override
  String get yearInReviewGetApp =>
      'ThrottleIQ-இல் உங்கள் ரைடுகளை இலவசமாகப் பதிவு செய்யுங்கள். Google Play-இல் பெற ஸ்கேன் செய்யுங்கள்.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'இரண்டு சக்கரத்தில் இதுவரை என் $year';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$year-இல் இதே காலத்தை விட $change';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'இரண்டு சக்கரத்தில் உங்கள் $year ரெடி. பார்த்து ஷேர் செய்ய தட்டுங்கள்.';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQ தரும் ரைடு ரீவைண்ட்';

  @override
  String get yearStoryFooter => 'Google Play-இல் இலவசம்';

  @override
  String get yearStoryDistanceKicker => 'ஓட்டிய தூரம்';

  @override
  String yearStoryEarthLaps(String laps) {
    return 'பூமியை $laps× சுற்றிய தூரம்';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return 'பூமியைச் சுற்றும் தூரத்தில் $percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'டாக்கா முதல் காக்ஸ் பஜார் வரை, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'இந்த வருட ரைடுகள்';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days வெவ்வேறு நாட்களில்',
      one: '1 நாளில்',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'நீண்ட ஸ்ட்ரீக்: தொடர்ந்து $days நாட்கள்';
  }

  @override
  String get yearStoryTimeKicker => 'சீட்டில் கழித்த மணிநேரம்';

  @override
  String get yearStoryHoursUnit => 'மணி';

  @override
  String yearStoryTimeDays(String days) {
    return 'அதாவது இரவு பகலாக $days நாட்கள்';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'சராசரி ரைடு: $minutes நிமிடம்';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'அந்த மாதம் $distance ஓட்டியது';
  }

  @override
  String get yearStoryWeekdayKicker => 'ரைடு போக ஃபேவரிட் நாள்';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'என் ரைடுகளில் $percent%';
  }

  @override
  String get yearStoryClockKicker => 'என் ரைடிங் நேரம்';

  @override
  String get yearStoryEarlyBird => 'அதிகாலை ரைடர்';

  @override
  String get yearStoryDaylight => 'பகல் குரூஸர்';

  @override
  String get yearStorySunset => 'சன்செட் பிரியர்';

  @override
  String get yearStoryNightOwl => 'நைட் ஸ்பெஷலிஸ்ட்';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'என் ரைடுகளில் $percent% விடியற்காலையில் தொடங்கியவை';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'என் ரைடுகளில் $percent% நல்ல பகல் வெளிச்சத்தில்';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'என் ரைடுகளில் $percent% சூரியன் மறையும் நேரத்தில் தொடங்கியவை';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'என் ரைடுகளில் $percent% இருட்டிய பிறகு தொடங்கியவை';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$date அன்று';
  }

  @override
  String yearStoryRoute(String name) {
    return 'ரூட்: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return 'என் சராசரி ரைடின் $times×';
  }

  @override
  String get yearStoryClimbKicker => 'ஏறிய மீட்டர்கள்';

  @override
  String get yearStoryMetresUnit => 'மீ';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× எவரெஸ்ட் உயரம்';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'எவரெஸ்ட் உயரத்தில் $percent%';
  }

  @override
  String get yearStoryLeanKicker => 'அதிகபட்ச லீன்';

  @override
  String get yearStoryLeanNote => 'GPS வைத்து போட்ட தோராயக் கணக்கு';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'என் $total ரைடுகளில் $count';
  }

  @override
  String get yearStoryGrowthKicker => 'அடுத்த லெவல்';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year-ஐ விட அதிக கிலோமீட்டர்';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$year-இல் இதே காலத்தை விட அதிக கிலோமீட்டர்';
  }

  @override
  String get yearStoryMute => 'மியூசிக்கை மியூட் செய்';

  @override
  String get yearStoryUnmute => 'மியூசிக் போடு';

  @override
  String get yearStoryNext => 'அடுத்த பக்கம்';

  @override
  String get yearStoryPrevious => 'முந்தைய பக்கம்';

  @override
  String get yearStoryReplay => 'மீண்டும் பார்';

  @override
  String get yearStoryChooseYear => 'வருடத்தைத் தேர்வு செய்';

  @override
  String get yearStoryShareSlide => 'இதை ஷேர் செய்';

  @override
  String get yearStoryVideoKicker => 'இன்னும் ஒன்று';

  @override
  String get yearStoryVideoTitle => 'உங்கள் முழு வருடமும் ஒரே வீடியோவில்';

  @override
  String yearStoryVideoBody(String seconds) {
    return 'மியூசிக்குடன் $seconds நொடிகள், Reels, Shorts, Status-க்கு ஏற்ற சைஸில்.';
  }

  @override
  String get yearStoryVideoCreate => 'வீடியோ உருவாக்கு';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'உங்கள் வீடியோ தயாராகிறது… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'இந்தத் திரையை மூடாமல் வையுங்கள்.';

  @override
  String get yearStoryVideoShare => 'வீடியோவை ஷேர் செய்';

  @override
  String get yearStoryVideoSave => 'போட்டோக்களில் சேமி';

  @override
  String get yearStoryVideoSaved =>
      'வீடியோ உங்கள் போட்டோக்களில் சேமிக்கப்பட்டது.';

  @override
  String get yearStoryVideoFailed =>
      'வீடியோவை உருவாக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get analyticsTapForDetails =>
      'விவரங்களுக்கு ஒரு சார்ட்டைத் தட்டுங்கள்';

  @override
  String get insightNotEnoughData =>
      'இந்தக் காலத்தில் போதுமான ரைடுகள் இன்னும் இல்லை.';

  @override
  String insightTrendUp(String percent) {
    return 'முந்தைய காலத்தை விட $percent% அதிகம்.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'முந்தைய காலத்தை விட $percent% குறைவு.';
  }

  @override
  String get insightTrendFlat => 'கிட்டத்தட்ட முந்தைய காலத்தைப் போலவே.';

  @override
  String insightPeakValue(String value, String date) {
    return 'உங்கள் உச்சம் $value, $date அன்று.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'நீங்கள் பெரும்பாலும் $hour அளவில் ரைடு போகிறீர்கள்.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day தான் நீங்கள் அதிகம் ஓட்டும் நாள்.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return 'உங்கள் தூரத்தில் $percent% $bike-இல் ஓட்டியது.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'தொடர்ந்து $current நாட்கள் ஓட்டியுள்ளீர்கள். உங்கள் ரெக்கார்டு $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'தொடர்ந்து அதிகமாக ஓட்டிய நாட்கள் $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'உங்கள் நீண்ட ரைடு $value, $date அன்று.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$total ரைடுகளில் $clean ரைடுகளில் ஒன்றுகூட இல்லை.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'ரைடு நேரத்தில் $percent% நின்றபடி கழித்தீர்கள்.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'உங்கள் அதிகபட்ச லீன் சுமார் $value, $date அன்று. GPS வைத்து போட்ட தோராயக் கணக்கு, எனவே ஒரு வழிகாட்டியாக மட்டும் எடுத்துக்கொள்ளுங்கள்.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடுகளில்',
      one: '1 ரைடில்',
    );
    return '$_temp0 மொத்தம் $value ஏறியுள்ளீர்கள்.';
  }

  @override
  String get cropPhoto => 'போட்டோவை கிராப் செய்';

  @override
  String get free => 'ஃப்ரீ';

  @override
  String get couldNotOpenThat => 'அந்த போட்டோவைத் திறக்க முடியவில்லை.';

  @override
  String get couldNotSaveCropped =>
      'கிராப் செய்த போட்டோவை சேமிக்க முடியவில்லை.';

  @override
  String get done => 'முடிந்தது';

  @override
  String get rotate => 'சுழற்று';

  @override
  String get pleaseDescribeProblemBefore =>
      'அனுப்பும் முன் பிரச்சனையை விவரியுங்கள்.';

  @override
  String get couldNotSendReport =>
      'ரிப்போர்ட்டை அனுப்ப முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get describeWhatHappenedUid =>
      'என்ன நடந்தது என்று எழுதுங்கள். உங்கள் UID-யும் ஆப் வெர்ஷனும் தானாகச் சேர்க்கப்படும்.';

  @override
  String get eGMessagesWouldnt =>
      'உதா. \"மெசேஜ் போகவில்லை, அனுமதி பற்றி ஒரு பிழை வந்தது.\"';

  @override
  String get sending => 'அனுப்புகிறது…';

  @override
  String get sendReport => 'ரிப்போர்ட் அனுப்பு';

  @override
  String get startCaps => 'தொடக்கம்';

  @override
  String get finishCaps => 'முடிவு';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'வேபாயிண்ட் #$selectedPointIndex / $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS பாயிண்டுகள் • வேபாயிண்டுகளைப் பார்க்க ரூட்டைத் தட்டுங்கள்';
  }

  @override
  String get saveRouteTitle => 'ரூட்டை சேமி';

  @override
  String get dragMapMovePin => 'பின்னை நகர்த்த மேப்பை இழுங்கள்';

  @override
  String get noRouteRecorded => 'ரூட் பதிவாகவில்லை';

  @override
  String get sortRecent => 'சமீபத்தியவை';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMap-இலிருந்து $count இடங்கள் இம்போர்ட் ஆயின',
      one: 'OpenStreetMap-இலிருந்து 1 இடம் இம்போர்ட் ஆனது',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'நீங்கள் ஆஃப்லைனில் உள்ளீர்கள். இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get errTimeout =>
      'ரொம்ப நேரம் எடுக்கிறது. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get errNoPermission => 'இதைப் பார்க்க உங்களுக்கு அனுமதி இல்லை.';

  @override
  String get errNotFound => 'அது கிடைக்கவில்லை. நீக்கப்பட்டிருக்கலாம்.';

  @override
  String get errTooManyRequests =>
      'இப்போது நிறைய ரைடர்கள் பயன்படுத்துவதால் ThrottleIQ டேட்டாபேஸ் ஓவர்லோடு ஆகியுள்ளது. பிறகு மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get overQuotaBar =>
      'இப்போது நிறைய ரைடர்கள் பயன்படுத்துவதால் ThrottleIQ டேட்டாபேஸ் ஓவர்லோடு ஆகியுள்ளது. உங்கள் டேட்டா இந்த போனில் பாதுகாப்பாக உள்ளது, வழக்கமாக ஒரு நாளுக்குள் தானாக அப்லோட் ஆகும்.';

  @override
  String get errNotReady =>
      'இது இன்னும் ரெடி இல்லை. சில நிமிடங்கள் கழித்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get errLoadGeneric =>
      'லோட் செய்வதில் ஏதோ தவறு நடந்தது. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get errUnknown => 'தெரியாத பிழை ஏற்பட்டது';

  @override
  String get authUserNotFound =>
      'இந்த ஈமெயிலில் அக்கவுண்ட் இல்லை. முதலில் சைன் அப் செய்யுங்கள்.';

  @override
  String get authWrongPassword =>
      'பாஸ்வேர்டு தவறு. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get authInvalidEmail => 'ஈமெயில் முகவரி சரியில்லை.';

  @override
  String get authUserDisabled => 'இந்த அக்கவுண்ட் முடக்கப்பட்டுள்ளது.';

  @override
  String get authOperationNotAllowed =>
      'ஈமெயில் மூலம் சைன் இன் செய்யும் வசதி ஆன் ஆகவில்லை.';

  @override
  String get authTooManyRequests =>
      'பலமுறை லாகின் முயற்சி செய்துவிட்டீர்கள். பிறகு மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get authInvalidCredential => 'ஈமெயில் அல்லது பாஸ்வேர்டு தவறு.';

  @override
  String get authEmailInUse => 'இந்த ஈமெயிலில் ஏற்கனவே ஒரு அக்கவுண்ட் உள்ளது.';

  @override
  String get authWeakPassword =>
      'பாஸ்வேர்டு பலவீனமாக உள்ளது. குறைந்தது 6 எழுத்துகள் வையுங்கள்.';

  @override
  String get authNetworkFailed =>
      'நெட்வொர்க் பிழை. இன்டர்நெட்டைச் சரிபாருங்கள்.';

  @override
  String get authAccountExistsDifferent =>
      'இந்த ஈமெயிலில் அக்கவுண்ட் உள்ளது, ஆனால் சைன் இன் முறை வேறு.';

  @override
  String get errNetworkFailed =>
      'நெட்வொர்க் கனெக்ஷன் கிடைக்கவில்லை. இன்டர்நெட்டைச் சரிபாருங்கள்.';

  @override
  String get errPermissionDenied =>
      'அனுமதி மறுக்கப்பட்டது. உங்கள் அக்கவுண்ட் செட்டிங்ஸைச் சரிபாருங்கள்.';

  @override
  String get errGeneric => 'ஏதோ தவறு நடந்தது. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get errLocationOff =>
      'லொகேஷன் ஆஃபில் உள்ளது. இந்த வசதியைப் பயன்படுத்த போன் செட்டிங்ஸில் GPS-ஐ ஆன் செய்யுங்கள்.';

  @override
  String get errLocationPermission =>
      'இந்த வசதிக்கு லொகேஷன் அனுமதி தேவை. செட்டிங்ஸ் → ThrottleIQ-இல் அனுமதி கொடுங்கள்.';

  @override
  String get errLocationGeneric =>
      'உங்கள் லொகேஷன் கிடைக்கவில்லை. GPS ஆனில் உள்ளதா பார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String authGeneric(String error) {
    return 'சைன் இன் பிழை: $error';
  }

  @override
  String get placeCatFuel => 'பெட்ரோல்';

  @override
  String get placeCatGarage => 'மெக்கானிக் ஷாப்';

  @override
  String get placeCatParts => 'ஸ்பேர் பார்ட்ஸ்';

  @override
  String get placeCatAiCamera => 'AI கேமரா';

  @override
  String get placeCatPolice => 'போலீஸ்';

  @override
  String get placeCatRecreation => 'பொழுதுபோக்கு';

  @override
  String get greetLateNight1 => 'நடுராத்திரி ரைடா?';

  @override
  String get greetLateNight2 => 'இந்த நேரத்தில் ரோடு உங்களுக்கே.';

  @override
  String get greetLateNight3 => 'தூக்கம் வரலையா? ஒரு ரைடு போங்க.';

  @override
  String greetLateNight4(String name) {
    return 'ரோடு காலி, $name.';
  }

  @override
  String get greetLateNight5 => 'வெளியே உங்களைத் தவிர யாருமில்லை.';

  @override
  String get greetEarlyMorning1 => 'டிராஃபிக்குக்கு முன்னாடி கிளம்புங்க.';

  @override
  String get greetEarlyMorning2 => 'கோல்ட் ஸ்டார்ட், காலி ரோடு.';

  @override
  String get greetEarlyMorning3 => 'சன்ரைஸ் ரைடோட ஃபீலே வேற.';

  @override
  String greetEarlyMorning4(String name) {
    return 'சீக்கிரமே எழுந்தாச்சா, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'இன்னைக்கு நீங்கதான் ஃபர்ஸ்ட்.';

  @override
  String greetMorning1(String name) {
    return 'காலை வணக்கம், $name.';
  }

  @override
  String get greetMorning2 => 'நீங்க ரெடின்னா நானும் ரெடி.';

  @override
  String get greetMorning3 => 'முதல்ல காபி, அப்புறம் கார்னர்.';

  @override
  String get greetMorning4 => 'ஃபுல் டேங்க், புது நாள்.';

  @override
  String greetMorning5(String name) {
    return 'எங்கே போகலாம், $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'மதிய வணக்கம், $name.';
  }

  @override
  String get greetAfternoon2 => 'ரைடு போக நல்ல நாள்.';

  @override
  String get greetAfternoon3 => 'வெயில் வந்தாச்சு. ரோடும் ரெடி.';

  @override
  String greetAfternoon4(String name) {
    return 'சுத்திட்டு வீட்டுக்குப் போகலாமா, $name?';
  }

  @override
  String get greetAfternoon5 => 'நைசா கிளம்ப சரியான நேரம்.';

  @override
  String greetEvening1(String name) {
    return 'மாலை வணக்கம், $name.';
  }

  @override
  String get greetEvening2 => 'கோல்டன் ஹவர். கிளம்புங்க.';

  @override
  String greetEvening3(String name) {
    return 'சன்செட் ரைடு போலாமா, $name?';
  }

  @override
  String get greetEvening4 => 'வேலை முடிஞ்சுது. கியரை மாட்டுங்க.';

  @override
  String get greetEvening5 => 'இந்த நாளோட பெஸ்ட் வெளிச்சம்.';

  @override
  String get greetNight1 => 'நைட் ரைடர்.';

  @override
  String get greetNight2 => 'தூங்கும் முன் இன்னொரு ரவுண்டு?';

  @override
  String greetNight3(String name) {
    return 'ரோடு அமைதியா இருக்கு, $name.';
  }

  @override
  String get greetNight4 => 'ஜில்லுனு காத்து, காலி ரோடு.';

  @override
  String greetNight5(String name) {
    return 'ஹெட்லைட்டைப் போடுங்க, $name.';
  }

  @override
  String get greetingNameFallback => 'ரைடர்';

  @override
  String get quote0Setup => 'உங்கள் ரைடு,';

  @override
  String get quote0Payoff => 'இன்னும் ஸ்மார்ட்டா.';

  @override
  String get quote1Setup => 'ரெண்டு சக்கரம்,';

  @override
  String get quote1Payoff => 'ஒரே இதயத்துடிப்பு.';

  @override
  String get quote2Setup => 'ஒவ்வொரு ரைடும்,';

  @override
  String get quote2Payoff => 'பதிவு செய்ய வேண்டிய கதை.';

  @override
  String get quote3Setup => 'த்ராட்டிலை நம்புங்க,';

  @override
  String get quote3Payoff => 'ரோட்டை மதிங்க.';

  @override
  String get quote4Setup => 'முன்னாடி இருக்கும் ரோடு,';

  @override
  String get quote4Payoff => 'அது ஒண்ணே போதுமான பிளான்.';

  @override
  String get quote5Setup => 'காத்தோட பறங்க,';

  @override
  String get quote5Payoff => 'ரோட்டை ஆளுங்க.';

  @override
  String get quote6Setup => 'ஸ்மூத்னா ஃபாஸ்ட்.';

  @override
  String get quote6Payoff => 'ஃபாஸ்ட்னா ஸ்மூத்.';

  @override
  String get quote7Setup => 'சில ரோடுகளை';

  @override
  String get quote7Payoff => 'மறக்கவே முடியாது.';

  @override
  String get quote8Setup => 'அடிவானத்தைத் துரத்துங்க,';

  @override
  String get quote8Payoff => 'ரெட்லைனை வேண்டாம்.';

  @override
  String get quote9Setup => 'ஓட்ட ஓட்டத்தான்';

  @override
  String get quote9Payoff => 'பைக் உங்களோடது ஆகும்.';

  @override
  String get quote10Setup => 'ஒவ்வொரு கியர் சேஞ்சும்';

  @override
  String get quote10Payoff => 'ஒரு முடிவு.';

  @override
  String get quote11Setup => 'தூரமா ஓட்டுங்க.';

  @override
  String get quote11Payoff => 'ஸ்மார்ட்டா ஓட்டுங்க.';

  @override
  String get quote12Setup => 'பெஸ்ட் ரைடுகள்';

  @override
  String get quote12Payoff => 'பிளான் இல்லாம தொடங்கும்.';

  @override
  String get quote13Setup => 'ரெண்டு சக்கரம்,';

  @override
  String get quote13Payoff => 'எல்லையில்லா ரோடுகள்.';

  @override
  String get quote14Setup => 'ஓடிக்கிட்டே இருப்பது';

  @override
  String get quote14Payoff => 'ஒரு வகை சுதந்திரம்.';

  @override
  String get quote15Setup => 'ரோட்டைப் படிங்க,';

  @override
  String get quote15Payoff => 'அது உங்களைப் படிக்கும் முன்.';

  @override
  String get noRatingsYet => 'இன்னும் ரேட்டிங் இல்லை';

  @override
  String get statusOverdue => 'தாமதம்';

  @override
  String get statusOk => 'சரி';

  @override
  String get crashSuspectedBadge => 'விபத்து சந்தேகம்';

  @override
  String scoreValue(int score) {
    return 'ஸ்கோர் $score';
  }

  @override
  String get activePill => 'ஆக்டிவ்';

  @override
  String get captionLabel => 'கேப்ஷன்';

  @override
  String get commentsLabel => 'கமெண்டுகள்';

  @override
  String get ridersLabel => 'ரைடர்கள்';

  @override
  String get rankNewRider => 'புதிய ரைடர்';

  @override
  String get rankWeekendRider => 'வீக்எண்ட் ரைடர்';

  @override
  String get rankSteadyCruiser => 'நிதானமான குரூஸர்';

  @override
  String get rankRoadRegular => 'ரெகுலர் ரைடர்';

  @override
  String get rankSeasonedRider => 'அனுபவ ரைடர்';

  @override
  String get rankRoadMaster => 'ரோடு மாஸ்டர்';

  @override
  String get tiersLabel => 'நிலைகள்';

  @override
  String get rankVeteran => 'வெட்டரன்';

  @override
  String get badgeFamFirstName => 'முதல் ரைடு';

  @override
  String get badgeFamFirstAbout =>
      'எல்லா ரைடர்களும் தொடங்கும் இடம்: நீங்கள் பதிவு செய்த முதல் ரைடு.';

  @override
  String get badgeFamFirstReq => 'உங்கள் முதல் ரைடைப் பதிவு செய்யுங்கள்.';

  @override
  String get badgeRungFirstRide => 'முதல் ரைடு';

  @override
  String get badgeFamRidesName => 'ரைடுகள்';

  @override
  String get badgeFamRidesAbout => 'இதுவரை நீங்கள் பதிவு செய்த மொத்த ரைடுகள்.';

  @override
  String badgeFamRidesReq(String n) {
    return '$n ரைடுகளைப் பதிவு செய்யுங்கள்.';
  }

  @override
  String get badgeRungRides10 => '10 ரைடுகள்';

  @override
  String get badgeRungRides25 => '25 ரைடுகள்';

  @override
  String get badgeRungRides50 => '50 ரைடுகள்';

  @override
  String get badgeRungRides100 => '100 ரைடுகள்';

  @override
  String get badgeRungRides250 => '250 ரைடுகள்';

  @override
  String get badgeFamDistanceName => 'தூரம்';

  @override
  String get badgeFamDistanceAbout =>
      'நீங்கள் பதிவு செய்த எல்லா ரைடுகளின் மொத்த தூரம்.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'மொத்தம் $n km ஓட்டுங்கள்.';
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
  String get badgeFamLongRideName => 'நீண்ட ரைடு';

  @override
  String get badgeFamLongRideAbout =>
      'நீங்கள் பதிவு செய்த மிக நீண்ட ஒரே ரைடின் தூரம்.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'ஒரே ரைடில் $n km ஓட்டுங்கள்.';
  }

  @override
  String get badgeRungLongRide50 => 'ஒரு நாள் ட்ரிப்';

  @override
  String get badgeRungLongRide100 => 'செஞ்சுரி';

  @override
  String get badgeRungLongRide200 => 'லாங் ரைடர்';

  @override
  String get badgeRungLongRide400 => 'டூரர்';

  @override
  String get badgeRungLongRide800 => 'அயர்ன் ரைடர்';

  @override
  String get badgeFamSaddleTimeName => 'சீட்டில் நேரம்';

  @override
  String get badgeFamSaddleTimeAbout =>
      'நீங்கள் பதிவு செய்த மிக நீண்ட ஒரே ரைடின் நேரம்.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'பதிவை முடிக்காமல் $n மணி நேரம் ஓட்டுங்கள்.';
  }

  @override
  String get badgeRungSaddle1h => 'ஒரு மணி நேரம்';

  @override
  String get badgeRungSaddle2h => 'இரண்டு மணி நேரம்';

  @override
  String get badgeRungSaddle4h => 'நான்கு மணி நேரம்';

  @override
  String get badgeRungSaddle8h => 'எட்டு மணி நேரம்';

  @override
  String get badgeFamNightName => 'நைட் ரைடர்';

  @override
  String get badgeFamNightAbout =>
      'இரவு 9 மணிக்குப் பிறகு அல்லது அதிகாலை 4 மணிக்கு முன் கிளம்பிய ரைடுகள்.';

  @override
  String badgeFamNightReq(String n) {
    return 'இரவு 9 முதல் அதிகாலை 4 மணிக்குள் $n ரைடுகளைத் தொடங்குங்கள்.';
  }

  @override
  String get badgeRungNight1 => 'இருட்டிய பிறகு';

  @override
  String get badgeRungNight5 => 'நைட் ஸ்பெஷலிஸ்ட்';

  @override
  String get badgeRungNight25 => 'நிலா ரைடர்';

  @override
  String get badgeRungNight50 => 'இரவின் ராஜ்ஜியம்';

  @override
  String get badgeFamEarlyName => 'அதிகாலை ரைடர்';

  @override
  String get badgeFamEarlyAbout =>
      'அதிகாலை 4 முதல் காலை 7 மணிக்குள் கிளம்பிய ரைடுகள்.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'அதிகாலை 4 முதல் காலை 7 மணிக்குள் $n ரைடுகளைத் தொடங்குங்கள்.';
  }

  @override
  String get badgeRungEarly1 => 'சன்ரைஸ் ரைடு';

  @override
  String get badgeRungEarly5 => 'அதிகாலை ரைடர்';

  @override
  String get badgeRungEarly25 => 'விடியல் ரோந்து';

  @override
  String get badgeFamStreakName => 'ஸ்ட்ரீக்';

  @override
  String get badgeFamStreakAbout =>
      'தொடர்ந்து அதிக நாட்கள் ரைடு பதிவு செய்த கணக்கு.';

  @override
  String badgeFamStreakReq(String n) {
    return 'தொடர்ந்து $n நாட்கள் ஓட்டுங்கள்.';
  }

  @override
  String get badgeRungStreak3 => '3 நாள் ஸ்ட்ரீக்';

  @override
  String get badgeRungStreak7 => '7 நாள் ஸ்ட்ரீக்';

  @override
  String get badgeRungStreak14 => '14 நாள் ஸ்ட்ரீக்';

  @override
  String get badgeRungStreak30 => '30 நாள் ஸ்ட்ரீக்';

  @override
  String get badgeFamSmoothName => 'ஸ்மூத்னெஸ்';

  @override
  String get badgeFamSmoothAbout =>
      'உங்கள் சராசரி ரைடிங் ஸ்கோர். சடன் பிரேக், சடன் ஆக்ஸிலரேஷன், ஜெர்க் குறைந்தால் ஸ்கோர் கூடும்.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'குறைந்தது 5 ரைடுகளில் சராசரி $n பாயிண்ட் எடுங்கள்.';
  }

  @override
  String get badgeRungSmooth80 => 'நிதானமான கை';

  @override
  String get badgeRungSmoothOperator => 'ஸ்மூத் ஆபரேட்டர்';

  @override
  String get badgeRungSmooth95 => 'பட்டு';

  @override
  String get badgeRungSmooth98 => 'அலட்டல் இல்லை';

  @override
  String get badgeUnitRides => 'ரைடுகள்';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'மணி';

  @override
  String get badgeUnitDays => 'நாட்கள்';

  @override
  String get badgeUnitPts => 'பாயிண்ட்';

  @override
  String get badgeTierBronze => 'பிரான்ஸ்';

  @override
  String get badgeTierSilver => 'சில்வர்';

  @override
  String get badgeTierGold => 'கோல்டு';

  @override
  String get badgeTierPlatinum => 'பிளாட்டினம்';

  @override
  String get badgeTierDiamond => 'டைமண்ட்';

  @override
  String get turnStart => 'தொடக்கம்';

  @override
  String get turnSlightLeft => 'லேசாக இடது';

  @override
  String get turnLeft => 'இடது பக்கம் திரும்பு';

  @override
  String get turnSharpLeft => 'ஷார்ப் இடது';

  @override
  String get turnSlightRight => 'லேசாக வலது';

  @override
  String get turnRight => 'வலது பக்கம் திரும்பு';

  @override
  String get turnSharpRight => 'ஷார்ப் வலது';

  @override
  String get turnUTurn => 'யு-டர்ன் எடுங்கள்';

  @override
  String get turnStraight => 'நேராகப் போங்கள்';

  @override
  String get turnArrive => 'வந்து சேர்ந்துவிட்டீர்கள்';

  @override
  String get compassNorth => 'வடக்கு';

  @override
  String get compassNorthEast => 'வடகிழக்கு';

  @override
  String get compassEast => 'கிழக்கு';

  @override
  String get compassSouthEast => 'தென்கிழக்கு';

  @override
  String get compassSouth => 'தெற்கு';

  @override
  String get compassSouthWest => 'தென்மேற்கு';

  @override
  String get compassWest => 'மேற்கு';

  @override
  String get compassNorthWest => 'வடமேற்கு';

  @override
  String turnHead(String direction) {
    return '$direction நோக்கிப் போங்கள்';
  }

  @override
  String get notifChannelCrash => 'விபத்து அலர்ட்டுகள்';

  @override
  String get notifChannelCrashDesc =>
      'நீங்கள் விபத்தில் சிக்கியிருக்கலாம் என்று ThrottleIQ நினைக்கும்போது காட்டும். ஆஃப் செய்ய வேண்டாம்.';

  @override
  String get notifChannelRides => 'ரைடு உறுதிப்படுத்தல்';

  @override
  String get notifChannelRidesDesc =>
      'தானாகக் கண்டறிந்த ரைடு எந்த பைக்கில் என்று கேட்கும்.';

  @override
  String get notifChannelDigest => 'வாரச் சுருக்கம்';

  @override
  String get notifChannelDigestDesc => 'உங்கள் வார ரைடிங் சுருக்கம்.';

  @override
  String get notifCrashTitle => 'விபத்து கண்டறியப்பட்டது';

  @override
  String notifCrashBody(int seconds) {
    return 'நீங்கள் நலமாக இருந்தால் $seconds நொடிக்குள் \"நான் நலம்\" தட்டுங்கள். ThrottleIQ உங்களுக்காக யாரையும் தொடர்புகொள்ளாது.';
  }

  @override
  String get notifImOk => 'நான் நலம்';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'ரைடு கண்டறியப்பட்டது: $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'இதை $bike-இல் பதிவு செய்தோம். உறுதி செய்ய அல்லது மாற்ற தட்டுங்கள்.';
  }

  @override
  String get notifRecordingStoppedTitle => 'ரைடு பதிவு நின்றது';

  @override
  String get notifRecordingStoppedBody =>
      'ரைடு நடுவில் உங்கள் போன் ThrottleIQ-ஐ நிறுத்திவிட்டது. ரைடைத் தொடர தட்டுங்கள்.';

  @override
  String get notifForgottenRideTitle => 'இன்னும் ஓட்டுகிறீர்களா?';

  @override
  String notifForgottenRideBody(String time) {
    return 'உங்கள் பைக் $time முதல் நகரவில்லை. ரைடை அந்த நேரத்திலேயே முடிக்க ThrottleIQ-ஐ திறங்கள்.';
  }

  @override
  String get notifRecordingIdleBody =>
      'உங்கள் ரைடு சிறிது நேரமாக நகரவில்லை, அதனால் பதிவு இடைநிறுத்தப்பட்டது. முடிக்க ThrottleIQ-ஐ திறங்கள்.';

  @override
  String get notifConfirm => 'உறுதி செய்';

  @override
  String get notifDigestTitle => 'இன்று ரோட்டில்';

  @override
  String get notifDigestTap => 'உங்கள் நாளைப் பார்க்க தட்டுங்கள்.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ரைடுகள்',
      one: '1 ரைடு',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடுகளின் பைக்கை உறுதி செய்ய வேண்டும்',
      one: '1 ரைடின் பைக்கை உறுதி செய்ய வேண்டும்',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats =>
      'பெயர் இல்லாமல் ஆப் பயன்பாட்டுத் தகவலை ஷேர் செய்';

  @override
  String get shareUsageStatsDesc =>
      'எந்தத் திரைகளைப் பயன்படுத்துகிறீர்கள், ரைடு தொடங்குவது போன்ற சில முக்கிய செயல்கள் மட்டும். உங்கள் லொகேஷன், ரைடுகள், மெசேஜ்கள், பெயர் ஒருபோதும் ஷேர் ஆகாது. விளம்பரமும் இல்லை.';

  @override
  String get safeQrPrintAction => 'ஸ்டிக்கர் பிரிண்ட் செய்';

  @override
  String get safeQrStickerTitle => 'அவசர மருத்துவத் தகவல்';

  @override
  String get safeQrStickerCaption =>
      'எந்த போன் கேமராவிலும் ஸ்கேன் செய்யலாம். ஆஃப்லைனிலும் வேலை செய்யும்.';

  @override
  String get safeQrPrintFailed => 'பிரிண்ட் விண்டோவைத் திறக்க முடியவில்லை.';

  @override
  String get feedSortHot => 'ஹாட்';

  @override
  String get joinRideBadCode => 'அந்தக் கோடுக்கு எந்த ரைடும் இல்லை.';

  @override
  String get joinRideAlreadyEnded => 'இந்த ரைடு ஏற்கனவே முடிந்துவிட்டது.';

  @override
  String get joinRideFull => 'இந்த ரைடில் இடமில்லை.';

  @override
  String get joinRideRemoved =>
      'ரைடை உருவாக்கியவர் உங்களை இந்த ரைடிலிருந்து நீக்கிவிட்டார்.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'ஒரே நேரத்தில் $max நண்பர்களுடன் மட்டுமே ரைடு போகலாம்.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'உடன் ஓட்ட குறைந்தது 1 ரைடரைத் தேர்வு செய்யுங்கள்.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'குறைந்தது $min ரைடர்களைத் தேர்வு செய்யுங்கள், இன்னும் $short பேர் தேவை.';
  }

  @override
  String get usernameRuleError =>
      'யூசர்நேம் 3-20 எழுத்துகள் இருக்க வேண்டும்: எழுத்து, எண் அல்லது அண்டர்ஸ்கோர்.';

  @override
  String get groupRideTalkButton => 'குரூப் டாக்';

  @override
  String get groupRideLiveBannerTitle =>
      'நீங்கள் ஒரு லைவ் குரூப் ரைடில் உள்ளீர்கள்';

  @override
  String get groupRideLiveBannerAction => 'புஷ்-டு-டாக் திற';

  @override
  String get groupRideRideStats => 'ரைடு கணக்கு';

  @override
  String get maintSettingsTitle => 'பராமரிப்பு செட்டிங்ஸ்';

  @override
  String get maintCustomizeChecks => 'செக்குகளை கஸ்டமைஸ் செய்';

  @override
  String get maintCustomizeChecksSubtitle =>
      'எதை, எவ்வளவு அடிக்கடி டிராக் செய்ய வேண்டும் என்று தேர்வு செய்யுங்கள்';

  @override
  String get maintSyncOdometer => 'ஓடோமீட்டரை சிங்க் செய்';

  @override
  String get maintSyncOdometerSubtitle =>
      'பைக்கின் உண்மையான ரீடிங்குக்கு ஆப்பைப் பொருத்துங்கள்';

  @override
  String get maintResetLogSubtitle =>
      'பல ஐட்டங்களை ஒரே நேரத்தில் சர்வீஸ் ஆனதாகக் குறிக்கலாம்';

  @override
  String get maintDistanceUnits => 'தூர அளவு';

  @override
  String get currencyTitle => 'நாணயம்';

  @override
  String get currencyHint => 'குறியீடு மட்டும் மாறும், தொகைகள் மாறாது.';

  @override
  String get maintRunningCosts => 'ஓட்டும் செலவு';

  @override
  String get maintRunningCostsEmpty =>
      'ஒவ்வொரு ரைடுக்கும் எவ்வளவு செலவு என்று பார்க்க பெட்ரோல் விலை, மைலேஜ், சர்வீஸ் செலவைப் போடுங்கள்';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost / $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'லிட்டர் விலை';

  @override
  String get maintFuelPricePerGallon => 'கேலன் விலை';

  @override
  String get maintAverageMileage => 'சராசரி மைலேஜ்';

  @override
  String get maintServiceCosts => 'சர்வீஸ் செலவு';

  @override
  String get maintServiceCostsHint =>
      'வழக்கமான செலவைப் போட ஒரு ஐட்டத்தைத் தட்டுங்கள். செலவுடன் சர்வீஸ் பதிவு செய்த பிறகு, அதன் சராசரி பயன்படுத்தப்படும்.';

  @override
  String get maintTypicalCost => 'ஒரு சர்வீஸுக்கு வழக்கமான செலவு';

  @override
  String get maintTypicalCostHelper =>
      'உண்மையான செலவைப் பதிவு செய்யும் வரை, ரைடு செலவைத் தோராயமாகக் கணக்கிட இது பயன்படும்.';

  @override
  String maintCostFromHistory(String cost) {
    return 'பதிவான சராசரி $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'வழக்கமாக $cost';
  }

  @override
  String get maintCostNotSet => 'செலவு போடவில்லை';

  @override
  String get rideCostTitle => 'ரைடு செலவு';

  @override
  String get rideCostHint =>
      'இந்த ரைடுக்கு எவ்வளவு செலவு என்று பார்க்க பெட்ரோல் விலை, மைலேஜ், சர்வீஸ் செலவைச் சேருங்கள்.';

  @override
  String get rideCostSetUp => 'அமை';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'தோராயம் · $distance km, $perKm/km வீதம்';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'தோராயம் · $distance mi, $rate வீதம்';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'உங்கள் வழக்கமான ரைடிங்கை விட பெட்ரோல் $change (இந்த ரைடின் டிராஃபிக் & வேகம்)';
  }

  @override
  String get partOrderButton => 'ஆர்டர்';

  @override
  String partOrderTitle(String part) {
    return '$part ஆர்டர் செய்';
  }

  @override
  String get partOrderTestingNotice =>
      'இந்த வசதி சோதனையில் உள்ளது. உண்மையான ஆர்டர் எதுவும் போகாது, பணமும் எடுக்கப்படாது.';

  @override
  String get partOrderCod => 'கேஷ் ஆன் டெலிவரி';

  @override
  String get partOrderName => 'உங்கள் பெயர்';

  @override
  String get partOrderPhone => 'போன் நம்பர்';

  @override
  String get partOrderAddress => 'டெலிவரி முகவரி';

  @override
  String get partOrderQuantity => 'எண்ணிக்கை';

  @override
  String get partOrderRequired => 'தேவை';

  @override
  String get partOrderPlace => 'டெமோ ஆர்டர் போடு';

  @override
  String get partOrderPlacedTitle => 'டெமோ ஆர்டர் பதிவானது';

  @override
  String get partOrderPlacedBody =>
      'இந்த வசதி சோதனையில் உள்ளது. ஆர்டர் எதுவும் போகவில்லை, பணமும் எடுக்கப்படவில்லை.';

  @override
  String get noOtherRidersYet => 'காட்ட வேறு ரைடர்கள் இன்னும் இல்லை.';

  @override
  String get loadMore => 'மேலும் லோட் செய்';

  @override
  String get loadOlderMessages => 'பழைய மெசேஜ்களை லோட் செய்';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes நிமிடம் ரைடு';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நீங்கள் பதிவு செய்யாதவை $count',
      one: 'நீங்கள் பதிவு செய்யாதது 1',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'இன்று';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடுகள்',
      one: '1 ரைடு',
      zero: 'இன்னும் ரைடுகள் இல்லை',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes நிமிடம் ரைடு · $jamMinutes நிமிடம் டிராஃபிக்கில் நின்றது';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'நீங்கள் பதிவு செய்யாத $count ரைடுகளும் அடக்கம்',
      one: 'நீங்கள் பதிவு செய்யாத 1 ரைடும் அடக்கம்',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'கண்டறிந்த ரைடுகள் உங்கள் ரைடு பட்டியலில் உள்ளன';

  @override
  String get autoDetectedBadge => 'தானாகக் கண்டறிந்தது';

  @override
  String get autoDetectedReportHint =>
      'தானாகக் கண்டறிந்த ரைடு. இதில் பிரச்சனை இருந்தால் புகாரளிக்க தட்டுங்கள்.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'சடன் பிரேக் $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'தூசி அல்லது ஈர ரோடு · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'நின்று நின்று ஓட்டம் $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'உங்கள் ரைடிங்குக்கு ஏற்றது: $km-க்கு ஒருமுறை';
  }

  @override
  String get addCustomCheck => 'சொந்த செக் சேர்';

  @override
  String get advanceWarning => 'முன்கூட்டிய எச்சரிக்கை';

  @override
  String get advanceWarningHelper =>
      '\"விரைவில்\" எப்போது தொடங்க வேண்டும். டிஃபால்ட்டுக்கு காலியாக விடுங்கள்.';

  @override
  String get allGoodNothingDue => 'எல்லாம் ஓகே, எந்த வேலையும் இல்லை';

  @override
  String allGoodUntil(String date) {
    return '~$date வரை எல்லாம் ஓகே';
  }

  @override
  String atOdometer(String km) {
    return '$km-இல்';
  }

  @override
  String get bundleBrakeService => 'பிரேக் சர்வீஸ்';

  @override
  String get bundleChainCare => 'செயின் பராமரிப்பு';

  @override
  String get bundleGeneralService => 'ஜெனரல் சர்வீஸ்';

  @override
  String get bundleOilChange => 'ஆயில் சேஞ்ச்';

  @override
  String get checkNotTracked =>
      'டிராக் ஆகவில்லை. ரிமைண்டர் வர \"செக்குகளை கஸ்டமைஸ் செய்\" பகுதியில் ஆன் செய்யுங்கள்.';

  @override
  String comingUpNextDays(int days) {
    return 'வரவிருப்பவை · அடுத்த $days நாட்கள்';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'ஒரு $unit-க்கு, எல்லாம் சேர்த்து';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'முதலில் $first → கடைசியாக $latest · சராசரி $avg';
  }

  @override
  String get countingFromBaseline => 'கணக்கு தொடங்குவது: ';

  @override
  String get customCheckName => 'செக் பெயர்';

  @override
  String get customChecksSection => 'உங்கள் சொந்த செக்குகள்';

  @override
  String daysShort(int days) {
    return '$days நாள்';
  }

  @override
  String get daysUnit => 'நாட்கள்';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'இது இந்த விசிட்டில் பதிவான $count ஐட்டங்களையும் இங்கேயும் கிளவுடிலும் நீக்கும்.',
      one: 'இது பதிவான ஐட்டத்தை இங்கேயும் கிளவுடிலும் நீக்கும்.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'விசிட்டை நீக்கவா?';

  @override
  String get doneIt => 'செய்தாச்சு';

  @override
  String dueInDays(int days) {
    return '~$days நாட்களில்';
  }

  @override
  String get dueOverdue => 'தாமதம்';

  @override
  String get dueToday => 'இன்று செய்ய வேண்டும்';

  @override
  String get dueTomorrow => 'நாளை';

  @override
  String get editInterval => 'இடைவெளியை எடிட் செய்';

  @override
  String get editVisitTitle => 'விசிட்டை எடிட் செய்';

  @override
  String everyNDays(int days) {
    return '$days நாட்களுக்கு ஒருமுறை';
  }

  @override
  String get exportFailed =>
      'சர்வீஸ் ரெக்கார்டை உருவாக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get exportNothingYet =>
      'முதலில் ஒரு சர்வீஸைப் பதிவு செய்யுங்கள். எக்ஸ்போர்ட் செய்ய இன்னும் எதுவும் இல்லை.';

  @override
  String get exportServiceRecord => 'சர்வீஸ் ரெக்கார்டை எக்ஸ்போர்ட் செய்';

  @override
  String get exportServiceRecordSubtitle =>
      'பைக் வாங்குபவருக்கோ மெக்கானிக்குக்கோ கொடுக்க, எல்லா விசிட்டும் ரசீதும் உள்ள PDF';

  @override
  String freeServiceN(int n) {
    return 'ஃப்ரீ சர்வீஸ் #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'வாரண்டியில் $count ஃப்ரீ சர்வீஸ்கள்:',
      one: 'வாரண்டியில் 1 ஃப்ரீ சர்வீஸ்:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'கேலரி';

  @override
  String groupAllGood(int count) {
    return 'எல்லாம் ஓகே · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'வரவிருப்பவை · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'கவனிக்க வேண்டும் · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'இவற்றைப் பாருங்கள் · $count';
  }

  @override
  String get intervalDaysLabel => 'அல்லது எத்தனை நாளுக்கு ஒருமுறை';

  @override
  String get intervalNeedKmOrDays =>
      'தூரம், நாட்கள் அல்லது இரண்டையும் போடுங்கள்';

  @override
  String get intervalSection => 'இடைவெளி';

  @override
  String get intervalSourceTemplate => 'உங்கள் பைக்கின் அட்டவணைப்படி';

  @override
  String get intervalSourceUser => 'நீங்கள் அமைத்தது';

  @override
  String get intervalWhicheverFirst =>
      'எது முதலில் வருகிறதோ அப்போது செய்ய வேண்டும்.';

  @override
  String get itemHistory => 'ஹிஸ்டரி';

  @override
  String lastServiceLine(String details) {
    return 'கடைசி: $details';
  }

  @override
  String get lastServicedLabel => 'கடைசியாகச் செய்தது: ';

  @override
  String limitsByDate(String date) {
    return '$date-க்குள்';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km அல்லது $date, எது முதலில் வருகிறதோ';
  }

  @override
  String get logItNow => 'இப்போதே பதிவு செய்';

  @override
  String get logVisitTitle => 'விசிட்டைப் பதிவு செய்';

  @override
  String get maintAdaptSubtitle =>
      'நின்று நின்று போகும் டிராஃபிக், சடன் பிரேக், மோசமான ரோடு இருந்தால் இடைவெளியைக் குறை';

  @override
  String get maintAdaptTitle => 'என் ரைடிங்குக்கு ஏற்ப மாற்று';

  @override
  String maintAlertDueSoon(String item) {
    return '$item: விரைவில் சர்வீஸ்';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item: தாமதம்';
  }

  @override
  String get maintDueToday => 'இன்று செய்ய வேண்டும்';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'இன்னும் $days நாட்கள்',
      one: 'இன்னும் 1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'இன்னும் $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'இன்னும் $km அல்லது $days நாட்கள், எது முதலில் வருகிறதோ';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களுக்கு முன்பே செய்திருக்க வேண்டும்',
      one: 'நேற்றே செய்திருக்க வேண்டும்',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km தாண்டிவிட்டது';
  }

  @override
  String get maintRemindersSubtitle =>
      'சர்வீஸ் நேரம் வந்தாலும், பேப்பர்கள் காலாவதி ஆகும் முன்பும் எனக்குச் சொல்';

  @override
  String get maintRemindersTitle => 'பராமரிப்பு ரிமைண்டர்கள்';

  @override
  String get maintScheduleNotSet =>
      'இன்னும் அமைக்கவில்லை. உங்கள் பைக்கின் அட்டவணையைத் தேர்வு செய்ய தட்டுங்கள்';

  @override
  String get maintScheduleTitle => 'அட்டவணை & ரோடு நிலைமை';

  @override
  String get maintUnknownStatus =>
      'இன்னும் தெரியவில்லை. கடைசியாக எப்போது செய்தது என்று போடுங்கள்';

  @override
  String get markFixed => 'சரியாகிவிட்டது';

  @override
  String get moneyTitle => 'ஓட்டும் செலவு';

  @override
  String nextDueLine(String item, String when) {
    return 'அடுத்து: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'அடுத்து: $item';
  }

  @override
  String get notSure => 'தெரியவில்லை';

  @override
  String get notifChannelMaintenance => 'பராமரிப்பு';

  @override
  String get notifChannelMaintenanceDesc =>
      'சர்வீஸ் ரிமைண்டர்களும் பேப்பர் காலாவதியும்';

  @override
  String get odometerAtThatTime => 'அப்போது ஓடோமீட்டர்';

  @override
  String get oilBrandLabel => 'போட்ட ஆயில்';

  @override
  String get oilDetails => 'இன்ஜின் ஆயில்';

  @override
  String get oilGradeFull => 'ஃபுல் சிந்தெடிக்';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'சுமார் $km $unit அல்லது $days நாட்களுக்கு ஒருமுறை மாற்றுங்கள்';
  }

  @override
  String get oilGradeMineral => 'மினரல்';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'அடுத்த ஆயில் சேஞ்ச் $km $unit அல்லது $days நாட்களுக்கு அமைக்கப்பட்டது';
  }

  @override
  String get oilGradeSemi => 'செமி-சிந்தெடிக்';

  @override
  String get oneOffJob => 'வேறு வேலை (ஒருமுறை மட்டும்)';

  @override
  String get orJoiner => ' அல்லது ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc காலாவதி ஆகிவிட்டது';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc இன்னும் $days நாட்களில் காலாவதி ஆகும்';
  }

  @override
  String get paperworkDrivingLicence => 'டிரைவிங் லைசென்ஸ்';

  @override
  String get paperworkEmpty =>
      'காலாவதி ஆகும் முன் ரிமைண்டர் வர ரோடு டாக்ஸ், இன்சூரன்ஸ், மற்ற பேப்பர்களைச் சேருங்கள்.';

  @override
  String get paperworkEmptyAbroad =>
      'காலாவதி ஆகும் முன் ரிமைண்டர் வர ரோடு டாக்ஸ், இன்சூரன்ஸ், மற்ற பேப்பர்களைச் சேருங்கள்.';

  @override
  String paperworkExpiredOn(String date) {
    return '$date அன்று காலாவதி ஆனது';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'காலாவதி $date · இன்னும் $days நாட்கள்';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'காலாவதி $date';
  }

  @override
  String get paperworkFitness => 'ஃபிட்னஸ் (FC)';

  @override
  String get paperworkInspection => 'ஃபிட்னஸ் (FC)';

  @override
  String get paperworkInsurance => 'இன்சூரன்ஸ்';

  @override
  String get paperworkPickExpiry => 'காலாவதி தேதியைத் தேர்வு செய்';

  @override
  String get paperworkRegistration => 'பதிவு (RC)';

  @override
  String get paperworkRoadTax => 'ரோடு டாக்ஸ்';

  @override
  String get paperworkTaxToken => 'ரோடு டாக்ஸ்';

  @override
  String get paperworkTitle => 'பேப்பர்கள்';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'சர்வீஸ் $maint + பெட்ரோல் $fuel';
  }

  @override
  String get pickDateOptional => 'தேதி (விருப்பம்)';

  @override
  String get precheckAllGood => 'எல்லாம் ஓகே';

  @override
  String get precheckChain => 'செயின்';

  @override
  String get precheckChainHint =>
      'சுமார் 2–3 cm லூஸ், லூப் போட்டது, எங்கும் டைட் இல்லை';

  @override
  String get precheckControls => 'கண்ட்ரோல்கள்';

  @override
  String get precheckControlsHint =>
      'பிரேக், கிளட்ச், த்ராட்டில், கேபிள்கள் ஸ்மூத்தாக வேலை செய்கின்றன';

  @override
  String get precheckInstructions =>
      'பைக்கைச் சுற்றி வந்து, சரியில்லாததைத் தட்டுங்கள். சுமார் 30 நொடிகள்.';

  @override
  String precheckIssueFlagged(String date) {
    return 'குயிக் செக்கில் குறித்தது · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களுக்கு முன் கடைசியாக செக் செய்தது',
      one: 'நேற்று கடைசியாக செக் செய்தது',
      zero: 'இன்று செக் செய்தது',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'லைட்டுகள்';

  @override
  String get precheckLightsHint =>
      'ஹெட்லைட், டெயில், பிரேக் லைட், இண்டிகேட்டர், ஹாரன்';

  @override
  String get precheckNeedsWork => 'கவனிக்க வேண்டும்';

  @override
  String get precheckNever => 'வாரம் ஒருமுறை, 30 நொடி சுற்றிப் பாருங்கள்';

  @override
  String get precheckOil => 'ஆயில் & ஃப்ளூயிட்';

  @override
  String get precheckOilHint =>
      'விண்டோவில் ஆயில் அளவு, கசிவு இல்லை, பிரேக் ஃப்ளூயிட் MIN-க்கு மேல்';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பிரச்சனைகளை சேமி',
      one: '1 பிரச்சனையை சேமி',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'ஸ்டாண்டுகள்';

  @override
  String get precheckStandsHint =>
      'சைடு, சென்டர் ஸ்டாண்ட் ஸ்பிரிங்கில் திரும்ப வருகின்றன';

  @override
  String get precheckTires => 'டயர் & வீல்';

  @override
  String get precheckTiresHint => 'காற்று, ட்ரெட், வெட்டு அல்லது வீக்கம் இல்லை';

  @override
  String get precheckTitle => 'குயிக் செக்';

  @override
  String projectedDue(String date, String when) {
    return 'கணிப்பு: $date ($when)';
  }

  @override
  String get quickPicks => 'உடனடித் தேர்வு';

  @override
  String get receiptLabel => 'ரசீது';

  @override
  String get receiptPickFailed => 'அந்த போட்டோவைச் சேர்க்க முடியவில்லை.';

  @override
  String get remindMeLater => 'பிறகு ஞாபகப்படுத்து';

  @override
  String get removeCheck => 'செக்கை நீக்கு';

  @override
  String get ridingProfileNormal => 'பெரும்பாலும் தார் ரோடு';

  @override
  String get ridingProfileNormalHelper => 'நல்ல ரோட்டில் சிட்டி, ஹைவே ரைடிங்.';

  @override
  String get ridingProfileSevere => 'தூசி, ஈரம் அல்லது உடைந்த ரோடு';

  @override
  String get ridingProfileSevereHelper =>
      'கட்டுமானத் தூசி, தண்ணீர் தேங்கிய தெரு, கரடுமுரடான கிராமத்து ரோடு. ஏர் ஃபில்டரும் செயினும் சீக்கிரம் சர்வீஸுக்கு வரும்.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'இன்னும் $days நாட்கள்',
      one: 'இன்னும் 1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'இன்னும் $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'இன்னும் $km அல்லது $days நாட்கள்';
  }

  @override
  String rowOverBy(String km) {
    return '$km தாண்டியது';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்கள் தாண்டியது',
      one: '1 நாள் தாண்டியது',
      zero: 'இன்று செய்ய வேண்டும்',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'விசிட்டை சேமி · $count ஐட்டங்கள்';
  }

  @override
  String get scheduleApproximate => 'தோராயம்';

  @override
  String get scheduleVerified => 'மேனுவலில் உள்ளது';

  @override
  String get serviceRecordColCost => 'செலவு';

  @override
  String get serviceRecordColDate => 'தேதி';

  @override
  String get serviceRecordColOdometer => 'ஓடோமீட்டர்';

  @override
  String get serviceRecordColShop => 'மெக்கானிக் ஷாப்';

  @override
  String get serviceRecordColWork => 'செய்த வேலை';

  @override
  String get serviceRecordFooter =>
      'ஓனரின் சொந்தப் பதிவுகளிலிருந்து ThrottleIQ மூலம் உருவாக்கப்பட்டது';

  @override
  String serviceRecordGenerated(String date) {
    return '$date அன்று உருவாக்கப்பட்டது';
  }

  @override
  String get serviceRecordTitle => 'சர்வீஸ் ரெக்கார்டு';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count விசிட்டுகள்',
      one: '1 விசிட்',
    );
    return '$_temp0 · மொத்தம் $total';
  }

  @override
  String get serviceVisit => 'சர்வீஸ் விசிட்';

  @override
  String get setLastDone => 'கடைசியாகச் செய்ததைப் போடு';

  @override
  String get setLastDoneHelper =>
      'தோராயமாக இருந்தால் போதும். கவுண்ட்டவுன் எங்கே தொடங்க வேண்டும் என்பதற்கு மட்டுமே.';

  @override
  String setLastDoneTitle(String item) {
    return '$item கடைசியாக எப்போது செய்தது?';
  }

  @override
  String get setupCardBody =>
      'உங்கள் பைக்கின் அட்டவணையைத் தேர்வு செய்து, கடைசியாக எப்போது ஆயில் மாற்றினீர்கள் என்று சொல்லுங்கள். அப்போது எல்லா சர்வீஸ் தேதிகளும் சரியாக வரும்.';

  @override
  String get setupCardTitle => 'பராமரிப்பை அமை';

  @override
  String get setupLastOilQuestion => 'ஆயில் கடைசியாக எப்போது மாற்றியது?';

  @override
  String get setupOilLabel => 'இன்ஜின் ஆயில்';

  @override
  String get setupOilUnknown => 'எனக்குத் தெரியாது';

  @override
  String get setupOthersSame =>
      'மற்ற எல்லா வேலைகளும் அதே சர்வீஸில் செய்யப்பட்டன';

  @override
  String get setupResetIntervals =>
      'எல்லா செக்குகளுக்கும் இந்த அட்டவணையின் இடைவெளியைப் பயன்படுத்து';

  @override
  String get setupResetIntervalsHelper =>
      'நீங்கள் எடிட் செய்த இடைவெளிகளை மாற்றிவிடும். ஆஃபில் வைத்தால் உங்கள் எடிட்டுகள் அப்படியே இருக்கும்.';

  @override
  String get setupRoadsLabel => 'உங்கள் ரோடுகள்';

  @override
  String get setupSave => 'சேமித்து என் பராமரிப்பைக் காட்டு';

  @override
  String get setupScheduleLabel => 'சர்வீஸ் அட்டவணை';

  @override
  String get setupTelemetryNote =>
      'டிராஃபிக்கும் பிரேக்கிங்கும் உங்கள் ரைடுகளிலிருந்து அளவிடப்படும். இதை செட்டிங்ஸில் ஆஃப் செய்யலாம்.';

  @override
  String get setupTitle => 'பராமரிப்பு செட்டப்';

  @override
  String get shopKindAuthorized => 'சர்வீஸ் சென்டர்';

  @override
  String get shopKindLocal => 'லோக்கல் மெக்கானிக்';

  @override
  String get shopKindSelf => 'நானே செய்தேன்';

  @override
  String get shopNameHint => 'உதா. ரஹீம் மோட்டார்ஸ், ACI 3S மிர்பூர்';

  @override
  String get shopNameLabel => 'எங்கே';

  @override
  String get showAllItems => 'எல்லா ஐட்டங்களையும் காட்டு';

  @override
  String showMoreVisits(int count) {
    return 'இன்னும் $count காட்டு';
  }

  @override
  String get showTrackedOnly => 'டிராக் செய்பவை மட்டும் காட்டு';

  @override
  String snoozedFor(int days) {
    return 'சரி, $days நாட்களில் மீண்டும் வரும்.';
  }

  @override
  String get spendOil => 'இன்ஜின் ஆயில் & ஃபில்டர்';

  @override
  String get spendParts => 'மற்ற பார்ட்ஸ் & வேலை';

  @override
  String get spendVisits => 'சர்வீஸ் (விவரம் பிரிக்காதது)';

  @override
  String get spentLast12Months => 'கடந்த 12 மாதங்களில் செலவு';

  @override
  String get statusUnknown => 'தெரியவில்லை';

  @override
  String get today => 'இன்று';

  @override
  String get undo => 'செயல்தவிர்';

  @override
  String get upNext => 'அடுத்து';

  @override
  String get visitDetails => 'விசிட் விவரங்கள்';

  @override
  String get visitPickSomething =>
      'செய்த வேலையில் குறைந்தது ஒன்றை டிக் செய்யுங்கள்.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஐட்டங்கள் பதிவாயின',
      one: '1 ஐட்டம் பதிவானது',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'மொத்த பில் (விருப்பம்)';

  @override
  String get visitUpdated => 'விசிட் அப்டேட் ஆனது';

  @override
  String get warnDaysBefore => 'எத்தனை நாள் முன்';

  @override
  String warnKmBefore(String unit) {
    return 'எத்தனை $unit முன்';
  }

  @override
  String get whatWasDone => 'என்ன வேலை செய்தது';

  @override
  String get odometerPhotoHelper =>
      'உங்கள் போட்டோவில் தெரியும் ரீடிங்கை டைப் செய்யுங்கள்.';

  @override
  String get forumPulse => 'பல்ஸ்';

  @override
  String get forumHubs => 'ஹப்கள்';

  @override
  String get pulseFilterAll => 'எல்லாம்';

  @override
  String get pulseFilterMyBikes => 'என் பைக்குகள்';

  @override
  String get pulseFilterHelp => 'உதவி & தீர்வு';

  @override
  String get pulseFilterDiy => 'DIY கைடுகள்';

  @override
  String get pulseFilterMostVoted => 'அதிக ஓட்டு';

  @override
  String get pulseFilterSaved => 'சேமித்தவை';

  @override
  String get pulseEmptyTitle => 'உங்கள் பிட் வால் அமைதியாக உள்ளது';

  @override
  String get pulseEmptyBody =>
      'சில ஹப்களை ஃபாலோ செய்யுங்கள் அல்லது கராஜில் உங்கள் பைக்கைச் சேருங்கள், அவற்றின் சமீபப் பேச்சுகள் இங்கே வரும்.';

  @override
  String get pulseExploreHubs => 'ஹப்களைப் பார்';

  @override
  String get pulseNoPostsYet =>
      'உங்கள் ஹப்களில் இன்னும் பேச்சு இல்லை. நீங்களே தொடங்குங்க!';

  @override
  String get pulseNoMatches => 'இந்த ஃபில்டருக்கு இன்னும் போஸ்டுகள் இல்லை.';

  @override
  String get pulseNoSaved =>
      'இங்கே சேமிக்க எந்த போஸ்டின் புக்மார்க்கையும் தட்டுங்கள்.';

  @override
  String get savePost => 'போஸ்டை சேமி';

  @override
  String get unsavePost => 'சேமித்ததிலிருந்து நீக்கு';

  @override
  String get searchForumsHint => 'ஃபோரம், பிராண்டு, ரைடர்களைத் தேடு';

  @override
  String get startDiscussion => 'பேச்சைத் தொடங்கு';

  @override
  String get createRiderClub => 'கிளப் உருவாக்கு';

  @override
  String get yourGarageHubs => 'உங்கள் கராஜ்';

  @override
  String get garageHubEmpty =>
      'கராஜில் உங்கள் பைக்கைச் சேருங்கள், ஓனர்களுக்கு மட்டுமான ரிப்பேர், டியூனிங் பேச்சுகள் திறக்கும்.';

  @override
  String get openGarage => 'கராஜைத் திற';

  @override
  String get askOwners => 'ஓனர்களிடம் கேள்';

  @override
  String get browseModelBoard => 'போர்டைப் பார்';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count த்ரெட்டுகள்',
      one: '1 த்ரெட்',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'பிராண்டு பேடாக்குகள்';

  @override
  String get openPaddock => 'பேடாக்கைத் திற';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ரைடர்கள்',
      one: '1 ரைடர்',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'டாபிக் போர்டுகள்';

  @override
  String get communityClubs => 'ரைடர் கிளப்புகள்';

  @override
  String get clubMaintainerBadge => 'நிர்வாகி';

  @override
  String get boardWrenchBench => 'ஸ்பேனர் பட்டறை';

  @override
  String get boardWrenchBenchBlurb => 'பராமரிப்பு, சர்வீஸ், DIY ரிப்பேர்';

  @override
  String get boardSparkPlug => 'ஸ்பார்க் பிளக் கார்னர்';

  @override
  String get boardSparkPlugBlurb => 'எலெக்ட்ரிக்கல், பேட்டரி, ECU டியூனிங்';

  @override
  String get boardApexLab => 'ஏபெக்ஸ் லேப்';

  @override
  String get boardApexLabBlurb => 'ரைடிங் திறமை, டிராக் டே, கார்னரிங்';

  @override
  String get boardTwoStroke => 'டூ-ஸ்ட்ரோக் புகை';

  @override
  String get boardTwoStrokeBlurb => 'கிளாசிக் 2T, கார்புரேட்டர், பிரீமிக்ஸ்';

  @override
  String get boardEngineRebuild => 'இன்ஜின் ரீபில்ட்';

  @override
  String get boardEngineRebuildBlurb => 'டாப் எண்ட், பாட்டம் எண்ட், மெஷினிங்';

  @override
  String get boardOilReviews => 'ஆயில் ரிவியூ';

  @override
  String get boardOilReviewsBlurb => 'இன்ஜின் ஆயில், கிரேடு, மாற்றும் இடைவெளி';

  @override
  String get boardDirtTrails => 'மண் ரோடு & டிரெயில்';

  @override
  String get boardDirtTrailsBlurb =>
      'ஆஃப்-ரோடு பைக்குகளும் டிரெயில் ரைடிங்கும்';

  @override
  String get boardMileageLab => 'மைலேஜ் லேப்';

  @override
  String get boardMileageLabBlurb => 'மைலேஜ் டிப்ஸும் உண்மையான கணக்கும்';

  @override
  String openBrandForumNamed(String brand) {
    return '\"$brand\" பிராண்டு ஃபோரத்தைத் திற';
  }

  @override
  String get forumPostTypeLabel => 'போஸ்ட் வகை';

  @override
  String get forumPostTypeTroubleshoot => 'பிரச்சனை தீர்வு';

  @override
  String get forumPostTypeDiyGuide => 'DIY கைடு';

  @override
  String get forumPostTypeGearReview => 'கியர் ரிவியூ';

  @override
  String get forumPostTypeGeneral => 'பொது';

  @override
  String get forumTagSolved => 'தீர்ந்தது';

  @override
  String get forumTagHelpNeeded => 'உதவி தேவை';

  @override
  String get forumTagGuide => 'கைடு';

  @override
  String get forumTagGear => 'கியர்';

  @override
  String get forumAttachMyBike => 'இந்த போஸ்டில் என் பைக்கைக் காட்டு';

  @override
  String get forumNoBikeToAttach =>
      'உங்கள் போஸ்டுகளில் காட்ட கராஜில் ஒரு பைக்கைச் சேருங்கள்.';

  @override
  String get forumAttachmentRide => 'ரைடு சுருக்கம்';

  @override
  String get forumAttachmentMaintenance => 'பராமரிப்பு பதிவு';

  @override
  String get forumRemoveAttachment => 'இணைப்பை நீக்கு';

  @override
  String attachmentSharedFrom(String name) {
    return '$name-இன் சொந்தப் பதிவிலிருந்து ஷேர் செய்தது.';
  }

  @override
  String get forumAcceptedSolution => 'ஏற்ற தீர்வு';

  @override
  String get forumAcceptSolution => 'தீர்வாக ஏற்றுக்கொள்';

  @override
  String get forumUnacceptSolution => 'தீர்விலிருந்து நீக்கு';

  @override
  String get forumMarkSolved => 'தீர்ந்தது என குறி';

  @override
  String get forumReopen => 'மீண்டும் திற';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'தீர்வை அப்டேட் செய்ய முடியவில்லை: $e';
  }

  @override
  String get shareToForum => 'ஃபோரத்தில் ஷேர் செய்';

  @override
  String rideAttachmentTitle(String date) {
    return '$date ரைடு';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'போட்டோ சேர் ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count போஸ்டுகள்',
      one: '1 போஸ்ட்',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'போட்டோவை அப்லோட் செய்ய முடியவில்லை: $e';
  }

  @override
  String get chatTyping => 'டைப் செய்கிறார்…';

  @override
  String get signOutFailed =>
      'சைன் அவுட் ஆகவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get deleteAccountFailed =>
      'உங்கள் அக்கவுண்டை நீக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get deleteAccountOffline =>
      'இன்டர்நெட் இல்லை. கனெக்ஷனைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get updateRequiredTitle => 'அப்டேட் தேவை';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ-இன் இந்த வெர்ஷன் இனி சர்வருடன் வேலை செய்யாது. ஆப்பைத் தொடர்ந்து பயன்படுத்த புதிய வெர்ஷனை இன்ஸ்டால் செய்யுங்கள்.';

  @override
  String get updateRequiredAction => 'புதிய வெர்ஷனைப் பெறு';

  @override
  String get updateRequiredPlayAction => 'Google Play-இல் அப்டேட் செய்';

  @override
  String get updateRequiredExportRides => 'என் ரைடுகளை எக்ஸ்போர்ட் செய்';

  @override
  String get updateRequiredNoRidesToExport =>
      'எக்ஸ்போர்ட் செய்ய இந்த போனில் ரைடுகள் இல்லை.';

  @override
  String get sideloadBlockedTitle =>
      'ThrottleIQ-ஐ Google Play-இலிருந்து இன்ஸ்டால் செய்யுங்கள்';

  @override
  String get sideloadBlockedBody =>
      'இந்த ThrottleIQ ஆப் Google Play-இலிருந்து இன்ஸ்டால் ஆகவில்லை (உதாரணமாக, நீங்கள் டவுன்லோட் செய்த அல்லது நீங்களே உருவாக்கிய APK), அதனால் சர்வருடன் இணைய முடியாது. Google Play-இலிருந்து இன்ஸ்டால் செய்யுங்கள், அல்லது டெமோ மோடில் சுற்றிப் பாருங்கள்.';

  @override
  String get sideloadBlockedPlayAction => 'Play Store திற';

  @override
  String get sideloadBlockedTesting =>
      'உங்கள் போனில் Google Play இல்லையா? உதவிக்கு WhatsApp-இல் மெசேஜ் அனுப்புங்கள் (01327045005).';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsApp-இல் மெசேஜ் அனுப்பு';

  @override
  String get sideloadBlockedDemoAction => 'டெமோ மோடைப் பார்';

  @override
  String get reauthRequiredTitle => 'நீங்கள்தானா? உறுதி செய்யுங்கள்';

  @override
  String get reauthRequiredBody =>
      'பாதுகாப்புக்காக, அக்கவுண்டை நீக்க உங்கள் பாஸ்வேர்டை உறுதி செய்யுங்கள்.';

  @override
  String get reauthWrongPassword => 'அந்த பாஸ்வேர்டு தவறு.';

  @override
  String get reauthFailed =>
      'நீங்கள் யார் என்று உறுதி செய்ய முடியவில்லை. அக்கவுண்ட் நீக்கப்படவில்லை.';

  @override
  String get navGarageLabel => 'கராஜ்';

  @override
  String get archiveAlsoDelete => 'இவற்றையும் நீக்கு (விருப்பம்):';

  @override
  String get archiveOptSharedRides => 'ஷேர் செய்த ரைடுகள்';

  @override
  String get archiveOptSharedRidesHint =>
      'இந்த பைக்கின் ரைடுகளை கம்யூனிட்டி ஃபீடிலிருந்து நீக்கும்.';

  @override
  String get archiveOptMiles => 'கணக்கிட்ட தூரம்';

  @override
  String get archiveOptMilesHint =>
      'இந்த பைக்கின் தூரம், ரைடு எண்ணிக்கையை ரீசெட் செய்யும். ரைடுகள் ஹிஸ்டரியில் இருக்கும்.';

  @override
  String get archiveOptServiceLogs => 'சர்வீஸ் பதிவுகள்';

  @override
  String get archiveOptServiceLogsHint =>
      'இந்த பைக்கின் பராமரிப்பு ஹிஸ்டரியை நீக்கும்.';

  @override
  String get archiveOptPhotos => 'போட்டோக்கள்';

  @override
  String get archiveOptPhotosHint =>
      'பைக் போட்டோவையும் சர்வீஸ் ரசீதுகளையும் நீக்கும்.';

  @override
  String get archiveBikeConfirm => 'பைக்கை ஆர்க்கைவ் செய்';

  @override
  String get bikeArchivedTitle => 'பைக் ஆர்க்கைவ் ஆனது';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike ஆர்க்கைவ் ஆனது. மூன்று மாதங்களில், $date அன்று பைக்கும் அதன் எல்லா ரைடுகளும் பதிவுகளும் நிரந்தரமாக நீக்கப்படும். அதுவரை ஆர்க்கைவிலிருந்து எடுக்கலாம், டேட்டா காப்பியை டவுன்லோட் செய்யலாம், அல்லது இப்போதே நீக்கலாம்.';
  }

  @override
  String get downloadLocalCopy => 'ஒரு காப்பியை டவுன்லோட் செய்';

  @override
  String get deleteNowAction => 'இப்போதே நீக்கு';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days நாட்களில்',
      one: '1 நாளில்',
      zero: 'ஒரு நாளுக்குள்',
    );
    return 'நீக்கப்படுவது: $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'எக்ஸ்போர்ட் செய்ய முடியவில்லை: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'ஷேர் செய்த ரைடுகளை நீக்க முடியாததால் பைக் ஆர்க்கைவ் ஆகவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get badgeHowToEarn => 'எப்படி வாங்குவது';

  @override
  String badgeEarnedOn(String date) {
    return '$date அன்று வாங்கியது';
  }

  @override
  String get badgeEarnedStatus => 'வாங்கியது';

  @override
  String get badgeLockedStatus => 'லாக்';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'இன்னும் $remaining $unit';
  }

  @override
  String get badgeShareAction => 'ஷேர் செய்';

  @override
  String badgeShareText(String badge) {
    return 'ThrottleIQ-இல் $badge பேட்ஜ் வாங்கிவிட்டேன்.';
  }

  @override
  String get badgeViewDetails => 'விவரங்களுக்கு தட்டுங்கள்';

  @override
  String tourStepCounter(int current, int total) {
    return 'படி $current / $total';
  }

  @override
  String get tourBack => 'பின்';

  @override
  String get tourNext => 'அடுத்து';

  @override
  String get tourFinish => 'ஓட்டத் தொடங்கு';

  @override
  String get tourShowMeLive => 'அந்தத் திரையைக் காட்டு';

  @override
  String get tourRecordTitle => 'ரெடி, ஸ்டெடி, ரைடு';

  @override
  String get tourRecordSubtitle =>
      'ரெக்கார்டு டேப் தான் மெயின் இடம்: பைக்கைத் தேர்வு செய்து, எப்படி ஓட்டப் போகிறீர்கள் என்று முடிவு செய்து, கிளம்புங்கள்.';

  @override
  String get tourRecordBikeTitle => 'உங்கள் ஆக்டிவ் பைக்';

  @override
  String get tourRecordBikeBody =>
      'மேலே உள்ள கார்டில் இருக்கும் பைக்கில்தான் இந்த ரைடு கணக்காகும். பைக்கை மாற்ற அதைத் தட்டுங்கள்.';

  @override
  String get tourRecordModeTitle => 'தனியாக அல்லது குரூப்';

  @override
  String get tourRecordModeBody =>
      'தனியாக ஓட்டுங்கள், அல்லது குரூப் ரைடு தொடங்கி நண்பர்களை அழையுங்கள் அல்லது கோடை ஷேர் செய்யுங்கள்.';

  @override
  String get tourRecordStartTitle => 'தொடங்க அழுத்திப் பிடி';

  @override
  String get tourRecordStartBody =>
      'ஸ்டார்ட் வளையத்தை அழுத்திப் பிடியுங்கள். தவறுதலாகத் தட்டினால் ரைடு தொடங்காது.';

  @override
  String get tourCockpitTitle => 'உங்கள் லைவ் காக்பிட்';

  @override
  String get tourCockpitSubtitle =>
      'ரைடு தொடங்கியதும், ஒரே பார்வையில் படிக்கக்கூடிய காக்பிட் திரையில் வரும்.';

  @override
  String get tourCockpitLocation => 'ரெக்கார்டு › ரைடைத் தொடங்கு';

  @override
  String get tourCockpitGaugesTitle => 'ஒரே பார்வையில் வேகம்';

  @override
  String get tourCockpitGaugesBody =>
      'ஹேண்டில்பார் மவுண்டிலிருந்தே படிக்கக்கூடிய பெரிய லைவ் வேகம், தூரம், சராசரி வேகம். எப்போது வேண்டுமானாலும் இடைநிறுத்தலாம், தொடரலாம், முடிக்கலாம்.';

  @override
  String get tourCockpitShareTitle => 'உங்கள் லைவ் லொகேஷனை ஷேர் செய்';

  @override
  String get tourCockpitShareBody =>
      'குடும்பத்துக்கு லைவ் லிங்க் அனுப்புங்கள், அவர்கள் உங்கள் ரைடைப் பார்க்கலாம். ரைடு முடிந்ததும் அது நின்றுவிடும்.';

  @override
  String get tourCockpitSafetyTitle => 'ரைடு அலர்ட்டுகள்';

  @override
  String get tourCockpitSafetyBody =>
      'ஓவர்ஸ்பீடு, சடன் பிரேக், களைப்புக்கு எச்சரிக்கை வரும். இப்போதைக்கு ThrottleIQ விபத்தைக் கண்டறியாது, உங்களுக்காக யாரையும் தொடர்புகொள்ளாது.';

  @override
  String get tourAutoTitle => 'ஆட்டோ டிராக்கிங்';

  @override
  String get tourAutoSubtitle =>
      'ஸ்டார்ட் தட்ட மறந்துவிட்டீர்களா? ThrottleIQ உங்கள் ரைடுகளைக் கவனித்துப் பதிவு செய்யலாம்.';

  @override
  String get tourAutoLocation => 'கராஜ் › செட்டிங்ஸ்';

  @override
  String get tourAutoDetectTitle => 'ஒருமுறை ஆன் செய்தால் போதும்';

  @override
  String get tourAutoDetectBody =>
      'செட்டிங்ஸில் \"ரைடுகளைத் தானாகக் கண்டறி\" ஆன் செய்யுங்கள். நீங்கள் கிளம்பியதும் பதிவு தானாகத் தொடங்கும்.';

  @override
  String get tourAutoFilterTitle => 'சிறிய பயணங்களைத் தவிர்க்கும்';

  @override
  String get tourAutoFilterBody =>
      'நடப்பதும் மிகச் சிறிய பயணங்களும் தவிர்க்கப்படும். பஸ், கார் பயணம் பதிவாகலாம்: அதை நீக்கினால் அதன் தூரம் உங்கள் பைக்கிலிருந்து கழியும்.';

  @override
  String get tourAutoHistoryTitle => 'கண்டறிந்தவற்றைச் சரிபார்';

  @override
  String get tourAutoHistoryBody =>
      'கண்டறிந்த ரைடுகள் உங்கள் ரைடு பட்டியலில் வரும். சரிபார்க்க அல்லது நீக்க ஒன்றைத் திறங்கள்.';

  @override
  String get tourRidesTitle => 'எண்களில் உங்கள் ரைடிங்';

  @override
  String get tourRidesSubtitle =>
      'ரைடுகள் டேப் ஒவ்வொரு பயணத்தையும் டிரெண்ட், ஸ்கோர், பேட்ஜ்களாக மாற்றும்.';

  @override
  String get tourRidesScoreTitle => 'ஸ்கோரும் ரைடர் ரேங்கும்';

  @override
  String get tourRidesScoreBody =>
      'எவ்வளவு ஸ்மூத்தாக ஓட்டுகிறீர்கள் என்று ஸ்கோர் காட்டும். ஓட்டும் தூரம் கூடக்கூட ரேங்க் ஏறும்.';

  @override
  String get tourRidesChartsTitle => 'டிரெண்ட் சார்ட்டுகள்';

  @override
  String get tourRidesChartsBody =>
      'நாளடைவில் தூரம், வேகத்தைப் பார்க்க அனலிட்டிக்ஸ் டேபைத் திறங்கள். ஹிஸ்டரியில் \"எல்லா ரைடுகளும்\" திறந்து வரிசைப்படுத்தலாம், எந்த ரைடின் சுருக்கத்தையும் பார்க்கலாம்.';

  @override
  String get tourRidesBadgesTitle => 'பேட்ஜ்கள்';

  @override
  String get tourRidesBadgesBody =>
      'புரொஃபைலைத் திறக்க \"உங்கள் பயணம்\" பக்கத்தில் உள்ள உங்கள் போட்டோவைத் தட்டுங்கள். பேட்ஜ்கள் அங்கே உள்ளன; எப்படி வாங்குவது என்று பார்க்க எதையும் தட்டுங்கள்.';

  @override
  String get tourGarageTitle => 'உங்கள் கராஜ்';

  @override
  String get tourGarageSubtitle =>
      'உங்கள் எல்லா பைக்குகளும், ஒவ்வொன்றுக்கும் தனி ரைடுகள், தூரம், சர்வீஸ் ஹிஸ்டரியுடன்.';

  @override
  String get tourGarageActiveTitle => 'ஆக்டிவ் பைக்கை அமை';

  @override
  String get tourGarageActiveBody =>
      'புதிய ரைடுகளும் கிலோமீட்டரும் ஆக்டிவ் பைக்கில் சேரும். எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get tourGarageDetailTitle => 'உங்கள் பைக்கின் பக்கம்';

  @override
  String get tourGarageDetailBody =>
      'ஒரு பைக்கைத் தட்டி அதன் பராமரிப்பு பக்கத்தைத் திறங்கள்: செக்குகள், பெட்ரோல், ரைடுகள். ⋮ மெனுவில் அதன் போட்டோவையும் ஸ்பெக்கையும் எடிட் செய்யலாம்.';

  @override
  String get tourGarageArchiveTitle => 'பழைய பைக்குகளை ஆர்க்கைவ் செய்';

  @override
  String get tourGarageArchiveBody =>
      'பைக்கை விற்றுவிட்டீர்களா? ஆர்க்கைவ் செய்யுங்கள். 90 நாட்கள் \"ஆர்க்கைவ் பைக்குகள்\" பகுதியில் இருக்கும், அதுவரை திரும்ப எடுக்கலாம்.';

  @override
  String get tourMaintenanceTitle => 'நேரத்துக்குப் பராமரிப்பு';

  @override
  String get tourMaintenanceSubtitle =>
      'நீங்கள் உண்மையில் ஓட்டும் கிலோமீட்டரை வைத்து சர்வீஸ் ரிமைண்டர்கள்.';

  @override
  String get tourMaintenanceLocation => 'கராஜ் › பராமரிப்பு';

  @override
  String get tourMaintenanceDueTitle => 'அடுத்த சர்வீஸ் ஒரே பார்வையில்';

  @override
  String get tourMaintenanceDueBody =>
      'ஆயில், செயின், பிரேக் மற்றும் பல, ஒவ்வொன்றுக்கும் அடுத்த சர்வீஸ் வரை கலர் கவுண்ட்டவுன்.';

  @override
  String get tourMaintenanceOdoTitle => 'ஓடோமீட்டரை சிங்க் செய்';

  @override
  String get tourMaintenanceOdoBody =>
      'எல்லா கவுண்ட்டவுனும் சரியாக இருக்க, அவ்வப்போது பைக்கின் உண்மையான ஓடோமீட்டர் ரீடிங்கைப் போடுங்கள்.';

  @override
  String get tourMaintenanceLogTitle => 'சர்வீஸைப் பதிவு செய்';

  @override
  String get tourMaintenanceLogBody =>
      'என்ன வேலை செய்தது என்று பதிவு செய்யுங்கள், கவுண்ட்டவுன் மீண்டும் தொடங்கும்.';

  @override
  String get tourPlacesTitle => 'ரைடர் இடங்கள்';

  @override
  String get tourPlacesSubtitle =>
      'அருகிலுள்ள பெட்ரோல் பங்க், மெக்கானிக் ஷாப், ஸ்பேர் பார்ட்ஸ், ரைடர்கள் கூடும் இடங்கள், மேப்பில் அல்லது பட்டியலில்.';

  @override
  String get tourPlacesMapTitle => 'மேப்பும் ஃபில்டரும்';

  @override
  String get tourPlacesMapBody =>
      'வகை வாரியாக ஃபில்டர் செய்யுங்கள், மேப்/பட்டியல் மாற்றுங்கள், எந்த இடத்துக்கும் வழி பாருங்கள்.';

  @override
  String get tourPlacesSavedTitle => 'சேமித்த இடங்கள்';

  @override
  String get tourPlacesSavedBody =>
      'நீங்கள் புக்மார்க் செய்த இடங்களைப் பார்க்க, \"எல்லாம்\" பக்கத்தில் உள்ள \"சேமித்தவை\" தட்டுங்கள். ஆஃப்லைனிலும் வேலை செய்யும்.';

  @override
  String get tourPlacesAddTitle => 'இடத்தைச் சேர்';

  @override
  String get tourPlacesAddBody =>
      'நல்ல மெக்கானிக்கைத் தெரியுமா? சேருங்கள். மற்ற ரைடர்களுக்கு உதவ இடங்களுக்கு ரேட்டிங் கொடுங்கள்.';

  @override
  String get tourSocialTitle => 'சேர்ந்து ஓட்டுங்கள்';

  @override
  String get tourSocialSubtitle =>
      'ரைடுகளை ஷேர் செய்ய, ரைடர்களைக் கண்டுபிடிக்க, பைக் பேச, எல்லாம் ஒரே இடத்தில்.';

  @override
  String get tourSocialFeedTitle => 'ரைடு ஃபீடும் ரைடர்களும்';

  @override
  String get tourSocialFeedBody =>
      'ஷேர் செய்த ரைடுகளைப் பாருங்கள், ஃபாலோ செய்ய ரைடர்களைக் கண்டுபிடியுங்கள், நேரடியாக மெசேஜ் அனுப்புங்கள்.';

  @override
  String get tourSocialForumsTitle => 'ஃபோரம்கள்';

  @override
  String get tourSocialForumsBody =>
      'மாடிஃபிகேஷன், பிரச்சனைகள், மீட்டப்புகளுக்கு பைக் மாடல் வாரியாக ஃபோரம்கள்.';

  @override
  String get tourSocialGroupTitle => 'குரூப் ரைடுகள்';

  @override
  String get tourSocialGroupBody =>
      'லைவ் மேப்பில் ஒன்றாக ஓட்டுங்கள், புஷ்-டு-டாக்கில் முழு குரூப்புடனும் பேசுங்கள்.';

  @override
  String get tourProfileTitle => 'உங்கள் ரைடர் புரொஃபைல்';

  @override
  String get tourProfileSubtitle =>
      'உங்கள் பொதுப் பக்கம்: கணக்கு, கராஜ், ஃபாலோயர்கள், நீங்கள் ஃபாலோ செய்பவர்கள்.';

  @override
  String get tourProfileLocation => 'கராஜ் › புரொஃபைலைப் பார்';

  @override
  String get tourProfileQrTitle => 'QR மூலம் ஃபாலோ';

  @override
  String get tourProfileQrBody =>
      'உங்கள் QR கோடைக் காட்டுங்கள், உடன் ஓட்டும் நண்பர் ஒரே ஸ்கேனில் ஃபாலோ செய்யலாம். அல்லது அவரின் QR-ஐ நீங்கள் ஸ்கேன் செய்யுங்கள்.';

  @override
  String get tourProfilePrivacyTitle =>
      'யார் எதைப் பார்க்கலாம் என்பது உங்கள் முடிவு';

  @override
  String get tourProfilePrivacyBody =>
      '\"புரொஃபைலை எடிட் செய்\" பகுதியில், உங்கள் புரொஃபைலையும் பைக்குகளையும் யார் பார்க்கலாம் என்று முடிவு செய்யுங்கள்.';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR மருத்துவ கார்டு';

  @override
  String get tourProfileSafeQrBody =>
      'முதலுதவி செய்பவர்களுக்காக, ரத்த வகையும் அவசரத் தொடர்புகளும் உள்ள ஸ்கேன் கார்டை செட்டிங்ஸில் அமையுங்கள்.';

  @override
  String get tourForumsFindTitle => 'உங்கள் பைக் ஃபோரத்தைக் கண்டுபிடியுங்கள்';

  @override
  String get tourForumsFindBody =>
      'சமீப போஸ்டுகள் முதலில் வரும். உங்கள் பைக் ஃபோரம், பிராண்டுகள், டாபிக் போர்டுகளுக்கு கொஞ்சம் கீழே போங்கள், அல்லது பைக் அல்லது டாபிக்கைத் தேடுங்கள்.';

  @override
  String get tourForumsAskTitle => 'கேளுங்கள், பதில் சொல்லுங்கள்';

  @override
  String get tourForumsAskBody =>
      'ஒரு பிரச்சனை பற்றிக் கேட்க, DIY கைடு அல்லது கியர் ரிவியூ ஷேர் செய்ய \"போஸ்ட்\" தட்டுங்கள். சரிசெய்த பதில் தீர்வாகக் குறிக்கப்படும்.';

  @override
  String get tourForumsBikeTitle => 'உங்கள் பைக்கைக் காட்டுங்கள்';

  @override
  String get tourForumsBikeBody =>
      'போஸ்டில் உங்கள் பைக்கையோ பராமரிப்பு பதிவையோ இணையுங்கள், நீங்கள் என்ன ஓட்டுகிறீர்கள் என்று மற்றவர்களுக்குச் சரியாகத் தெரியும்.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'உங்கள் எல்லா பைக்குகளும், ஒவ்வொன்றுக்கும் தனி ஓடோமீட்டர், சர்வீஸ் ஹிஸ்டரியுடன்.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'பராமரிப்பு ஆக்டிவ் பைக்கில் திறக்கும். எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'ஒரு பைக்கைத் தட்டி அதன் பராமரிப்பு பக்கத்தைத் திறங்கள்: செக்குகள், பெட்ரோல். ⋮ மெனுவில் அதன் போட்டோவையும் ஸ்பெக்கையும் எடிட் செய்யலாம்.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'உங்கள் பொதுப் பக்கம்: கணக்கு, கராஜ்.';

  @override
  String get fuelTitle => 'பெட்ரோல்';

  @override
  String get fuelLogTitle => 'பெட்ரோல் பதிவு';

  @override
  String get fuelAddTitle => 'ஃபில்-அப் பதிவு செய்';

  @override
  String get fuelEditTitle => 'ஃபில்-அப்பை எடிட் செய்';

  @override
  String get fuelLitersLabel => 'லிட்டர்';

  @override
  String get fuelGallonsLabel => 'கேலன்';

  @override
  String get fuelKmAgoLabel => 'எத்தனை km முன் ஃபில் செய்தீர்கள்? (விருப்பம்)';

  @override
  String get fuelMilesAgoLabel =>
      'எத்தனை மைல் முன் ஃபில் செய்தீர்கள்? (விருப்பம்)';

  @override
  String get fuelKmAgoHint =>
      'பதிவு செய்ய மறந்துவிட்டீர்களா? அதற்குப் பிறகு ஓட்டிய km போடுங்கள், ஓடோமீட்டர் அதற்கேற்ப பின்னால் வைக்கப்படும்.';

  @override
  String get fuelMilesAgoHint =>
      'பதிவு செய்ய மறந்துவிட்டீர்களா? அதற்குப் பிறகு ஓட்டிய மைல் போடுங்கள், ஓடோமீட்டர் அதற்கேற்ப பின்னால் வைக்கப்படும்.';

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
    return '$item · இன்னும் $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item · $when தாமதம்';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item · இப்போதே';
  }

  @override
  String get widgetServiceFallback => 'சர்வீஸ்';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count நாட்கள்',
      one: '1 நாள்',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'இன்னும் டேட்டா இல்லை';

  @override
  String get widgetNoServiceData => 'இன்னும் சர்வீஸ் டேட்டா இல்லை';

  @override
  String get widgetNoBike => 'இன்னும் பைக் இல்லை';

  @override
  String get widgetNoFuelData => 'இன்னும் ஃபில்-அப் இல்லை';

  @override
  String widgetStreakDays(int count) {
    return '$count நாள் ஸ்ட்ரீக்';
  }

  @override
  String get fuelTotalCostLabel => 'மொத்தம் கொடுத்தது';

  @override
  String get fuelPricePerLiterLabel => 'லிட்டர் விலை';

  @override
  String get fuelPriceHint =>
      'லிட்டர், மொத்தம் கொடுத்தது, லிட்டர் விலை: இதில் ஏதாவது இரண்டைப் போடுங்கள்; மூன்றாவது கணக்கிடப்படும்.';

  @override
  String get fuelPriceHintGallons =>
      'கேலன், மொத்தம் கொடுத்தது, கேலன் விலை: இதில் ஏதாவது இரண்டைப் போடுங்கள்; மூன்றாவது கணக்கிடப்படும்.';

  @override
  String get fuelFullTankLabel => 'ஃபுல் டேங்க் போட்டது';

  @override
  String fuelFullTankHint(String unit) {
    return '$unit கணக்கிட இது தேவை. கொஞ்சம் மட்டும் போட்டிருந்தால் ஆஃப் செய்யுங்கள்.';
  }

  @override
  String get fuelStationLabel => 'பெட்ரோல் பங்க் (விருப்பம்)';

  @override
  String get fuelSave => 'ஃபில்-அப்பை சேமி';

  @override
  String get fuelSaved => 'ஃபில்-அப் சேமிக்கப்பட்டது';

  @override
  String get fuelUpdated => 'ஃபில்-அப் அப்டேட் ஆனது';

  @override
  String get fuelSaveFailed =>
      'ஃபில்-அப்பை சேமிக்க முடியவில்லை. மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get fuelDeleteTitle => 'இந்த ஃபில்-அப்பை நீக்கவா?';

  @override
  String get fuelDeleteBody =>
      'இந்த போனிலிருந்தும் உங்கள் பேக்கப்பிலிருந்தும் நீக்கப்படும்.';

  @override
  String get fuelDeleted => 'ஃபில்-அப் நீக்கப்பட்டது';

  @override
  String get fuelMoneyRequired =>
      'மொத்தத் தொகை அல்லது லிட்டர் விலையைப் போடுங்கள்';

  @override
  String get fuelMoneyRequiredGallons =>
      'மொத்தத் தொகை அல்லது கேலன் விலையைப் போடுங்கள்';

  @override
  String get fuelOdometerBelowEarlier =>
      'முந்தைய ஃபில்-அப்பின் ஓடோமீட்டரை விடக் குறைவு';

  @override
  String get visitOdometerBelowEarlier =>
      'முந்தைய விசிட்டின் ரீடிங்கை விடக் குறைவு. ஓடோமீட்டர் மாற்றியிருந்தால், இப்படியே சேமிக்கலாம்.';

  @override
  String get fuelOdometerAboveLater =>
      'பிந்தைய ஃபில்-அப்பின் ஓடோமீட்டரை விட அதிகம்';

  @override
  String get fuelEmptyTitle => 'இன்னும் ஃபில்-அப் பதிவுகள் இல்லை';

  @override
  String fuelEmptyBody(String unit) {
    return 'உண்மையான $unit, பெட்ரோல் செலவு இரண்டையும் பார்க்க ஒவ்வொரு ஃபில்-அப்பையும் பதிவு செய்யுங்கள்.';
  }

  @override
  String get fuelPartial => 'பாதி';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'சராசரி $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'கடைசி $unit';
  }

  @override
  String get fuelTotalSpent => 'பெட்ரோல் செலவு';

  @override
  String get fuelTotalLiters => 'லிட்டர்';

  @override
  String fuelCostPerKm(String unit) {
    return '$unit-க்கு செலவு';
  }

  @override
  String get fuelAvgPrice => 'சராசரி விலை/L';

  @override
  String get fuelAvgPriceGallon => 'சராசரி விலை/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ஃபில்-அப்கள்',
      one: '1 ஃபில்-அப்',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'இரண்டு ஃபுல் டேங்க் ஃபில்-அப்களுக்குப் பிறகு $unit தெரியும்.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'இன்னும் ஃபில்-அப் இல்லை. $unit பார்க்க ஒன்றைப் பதிவு செய்யுங்கள்.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'சராசரி $efficiency $unit · கடைசி ஃபில்-அப் $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'கடைசி ஃபில்-அப் $date';
  }

  @override
  String get archiveOptFuelLogs => 'பெட்ரோல் பதிவுகள்';

  @override
  String get archiveOptFuelLogsHint =>
      'இந்த பைக்கின் ஃபில்-அப் ஹிஸ்டரியை நீக்கும்.';

  @override
  String get chartFuelSpend => 'மாத பெட்ரோல் செலவு';

  @override
  String get chartFuelEfficiency => 'மைலேஜ்';

  @override
  String get chartFuelCostPerKm => 'km-க்கு பெட்ரோல் செலவு';

  @override
  String get chartFuelGallons => 'மாத கேலன்';

  @override
  String get chartFuelLiters => 'மாத லிட்டர்';

  @override
  String get fuelChartEmptyHint =>
      'இதைப் பார்க்க ஃபில்-அப்களைப் பதிவு செய்யுங்கள்';

  @override
  String get analyticsColMonth => 'மாதம்';

  @override
  String get analyticsColFillUps => 'ஃபில்-அப்கள்';

  @override
  String get analyticsColDistance => 'தூரம்';

  @override
  String insightPeakMonth(String value, String month) {
    return 'உங்கள் உச்சம் $value, $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ஃபுல் டேங்க்குகளுக்கு இடையே $count முறை அளந்ததில்',
      one: 'ஃபுல் டேங்க்குகளுக்கு இடையே 1 முறை அளந்ததில்',
    );
    return '$_temp0 சராசரி $value.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'இதை அளக்க இரண்டு ஃபுல் டேங்க் ஃபில்-அப்களைப் பதிவு செய்யுங்கள்.';

  @override
  String get oemGuideTitle => 'ரைடு பதிவு நிற்காமல் இருக்க';

  @override
  String oemGuideIntro(String brand) {
    return 'பேட்டரியை மிச்சப்படுத்த $brand போன்கள் பேக்கிரவுண்டில் உள்ள ஆப்களை மூடும். இதனால் ரைடு பாதியில் நிற்கலாம். இந்த மூன்று செட்டிங்குகளை ஒருமுறை மாற்றுங்கள்.';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQ-க்கு Autostart ஆன் செய்யுங்கள் (Auto-launch அல்லது Background start என்றும் இருக்கும்).';

  @override
  String get oemGuideOpenAutostart => 'Autostart செட்டிங்கைத் திற';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQ-இன் App info பக்கத்தில், Battery-ஐ \"No restrictions\" அல்லது \"Allow background activity\" என்று வையுங்கள்.';

  @override
  String get oemGuideStepLock =>
      'Recent apps-இல் ThrottleIQ-ஐ லாக் செய்யுங்கள் (கார்டை அழுத்திப் பிடியுங்கள் அல்லது கீழே இழுங்கள்). அப்போது மற்ற ஆப்களை மூடினாலும் இது மூடாது.';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brand போன்களுக்கான படிப்படியான கைடு';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brand-இல் ரைடு பாதியில் நிற்கிறதா?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'பேட்டரியை மிச்சப்படுத்த $brand போன்கள் ரைடு நடுவில் ThrottleIQ-ஐ மூடலாம். மூன்று செட்டிங்குகள் அதைத் தடுக்கும், ஒரு நிமிடம் போதும்.';
  }

  @override
  String get oemGuideShowMe => 'எப்படி என்று காட்டு';

  @override
  String get oemGuideStepSleepingApps =>
      'Battery (Device care) → Background usage limits-இல், Sleeping apps மற்றும் Deep sleeping apps பட்டியலிலிருந்து ThrottleIQ-ஐ நீக்குங்கள்.';

  @override
  String get oemGuideOpenBatterySettings => 'பேட்டரி செட்டிங்கைத் திற';

  @override
  String get oemGuideSettingsTitle => 'ரைடு பதிவு அடிக்கடி நிற்கிறதா?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return '$brand போன்களில் பதிவு நிற்காமல் இருக்க பேட்டரி செட்டிங்குகள்';
  }

  @override
  String get oemGuideIntroGeneric =>
      'பேட்டரியை மிச்சப்படுத்த சில போன்கள் பேக்கிரவுண்டில் உள்ள ஆப்களை மூடும். இதனால் ரைடு பாதியில் நிற்கலாம். அடிக்கடி இப்படி நடந்தால், இந்த மூன்று செட்டிங்குகளை ஒருமுறை மாற்றுங்கள்.';

  @override
  String get oemGuideMoreHelpGeneric => 'மற்ற போன்களுக்கான படிப்படியான கைடுகள்';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'உங்கள் போனில் பதிவு நிற்காமல் இருக்க பேட்டரி செட்டிங்குகள்';

  @override
  String get yourThrottleIqSection => 'உங்கள் ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'நீங்கள் பயன்படுத்துவதை மட்டும் வைத்துக்கொள்ளுங்கள். ஒன்றை ஆஃப் செய்தால் அது மறைந்துவிடும், அது சேகரிப்பதும் நிற்கும். எதுவும் நீக்கப்படாது, எப்போது வேண்டுமானாலும் மீண்டும் ஆன் செய்யலாம்.';

  @override
  String get communityFieldLabel => 'கம்யூனிட்டி';

  @override
  String get communityFullLabel => 'எல்லாம்';

  @override
  String get communityFullDescription => 'ரைடுகள், ரைடர்கள் & ஃபோரம்கள்';

  @override
  String get communityForumsLabel => 'ஃபோரம் மட்டும்';

  @override
  String get communityForumsDescription => 'ஃபீடும் ரைடர்களும் இல்லை';

  @override
  String get communityOffLabel => 'ஆஃப்';

  @override
  String get communityOffDescription => 'கம்யூனிட்டி இல்லை';

  @override
  String get placesModuleTitle => 'இடங்கள் & ரூட்டுகள்';

  @override
  String get placesModuleSubtitle =>
      'பெட்ரோல் பங்க், மெக்கானிக், செக்போஸ்ட், சேமித்த ரூட்டுகள்';

  @override
  String get rideTrackingModuleTitle => 'ரைடு டிராக்கிங்';

  @override
  String get rideTrackingModuleSubtitle =>
      'பதிவு, ரைடு அனலிட்டிக்ஸ், தானியங்கி ஓடோமீட்டர். உங்கள் லொகேஷனைப் பயன்படுத்தும்.';

  @override
  String get moduleKeepOnAction => 'ஆனிலேயே வை';

  @override
  String get moduleTurnOffAction => 'ஆஃப் செய்';

  @override
  String get communityForumsOnlyWarningTitle =>
      'ரைடுகளையும் ரைடர்களையும் மறைக்கவா?';

  @override
  String get communityForumsOnlyWarningBody =>
      'மற்றவர்கள் ஷேர் செய்யும் ரைடுகள் தெரியாது; யாரையும் ஃபாலோ செய்யவோ, மெசேஜ் அனுப்பவோ, குரூப் ரைடு போகவோ முடியாது. ரோடு மூடியிருந்தால், அதே ரோட்டில் ஓட்டும் ரைடர்கள்தான் பெரும்பாலும் முதலில் சொல்வார்கள்.';

  @override
  String get communityOffWarningTitle => 'கம்யூனிட்டியை ஆஃப் செய்யவா?';

  @override
  String get communityOffWarningBody =>
      'ஃபோரம்களும் போய்விடும். அங்கேதான் உங்களிடம் உள்ள அதே பைக்கின் ஓனர்கள் கேள்விகளுக்குப் பதில் சொல்லி, தீர்வுகளை ஷேர் செய்கிறார்கள். நீங்கள் ஏற்கனவே போஸ்ட் செய்தவை அப்படியே இருக்கும்.';

  @override
  String get placesOffWarningTitle => 'இடங்களை ஆஃப் செய்யவா?';

  @override
  String get placesOffWarningBody =>
      'ரைடர்கள் சேர்த்த அல்லது OpenStreetMap-இலிருந்து வந்த இடங்களும் (பெட்ரோல் பங்க், மெக்கானிக், போலீஸ் செக்போஸ்ட், ஸ்பீடு கேமரா), நீங்கள் சேமித்த ரூட்டுகளும் தெரியாது.';

  @override
  String get rideTrackingOffWarningTitle => 'ரைடு டிராக்கிங்கை ஆஃப் செய்யவா?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ உங்கள் லொகேஷனைப் பயன்படுத்துவதை நிறுத்தும். ரைடு பதிவு, அனலிட்டிக்ஸ், பயணம் கண்டறிதல் ஆஃப் ஆகும். சர்வீஸ் ரிமைண்டர்கள் நீங்கள் போடும் ஓடோமீட்டர் ரீடிங்கை மட்டுமே பயன்படுத்தும். பழைய ரைடுகள் அப்படியே இருக்கும்.';

  @override
  String get rideTrackingOffDuringRide =>
      'ரைடு டிராக்கிங்கை ஆஃப் செய்யும் முன் உங்கள் ரைடை முடியுங்கள்.';

  @override
  String get modulesUpdatedSnack =>
      'முடிந்தது. இனி நீங்கள் பயன்படுத்துவது மட்டுமே டேப்களில் தெரியும்.';

  @override
  String get simpleRidesWeekTitle => 'கடைசி 7 நாட்கள்';

  @override
  String get simpleRidesListTitle => 'உங்கள் ரைடுகள்';

  @override
  String get simpleRidesFuel => 'பெட்ரோல் செலவு (தோராயம்)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'கடைசி 7 நாட்களில் தினமும் ஓட்டிய கிலோமீட்டர்: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'பெட்ரோல் சுமார் $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours மணி $minutes நிமி';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes நிமி';
  }

  @override
  String get simpleRidesEmptyTitle => 'இன்னும் ரைடுகள் இல்லை';

  @override
  String get simpleRidesEmptyBody =>
      'ஒரு ரைடைத் தொடங்குங்கள், அதன் தூரம், நேரம், பெட்ரோல் செலவு இங்கே தெரியும்.';

  @override
  String get simpleRidesStartRide => 'ரைடைத் தொடங்கு';

  @override
  String get simpleRidesNoBikeTitle => 'முதலில் உங்கள் பைக்கைச் சேருங்கள்';

  @override
  String get simpleRidesNoBikeBody =>
      'ரைடுகள் உங்கள் பைக்கில் சேமிக்கப்படும். தொடங்க பைக்கைச் சேருங்கள்.';

  @override
  String get simpleRidesAddBike => 'பைக் சேர்';

  @override
  String get simpleRidesDistance => 'தூரம்';

  @override
  String get simpleRidesTime => 'நேரம்';

  @override
  String get simpleRidesTopSpeed => 'உச்ச வேகம்';

  @override
  String get simpleRidesAvgSpeed => 'சராசரி வேகம்';

  @override
  String get simpleRidesNotFound => 'இந்த ரைடு இந்த போனில் இல்லை.';

  @override
  String get simpleBikeChecksTitle => 'பராமரிப்பு';

  @override
  String get simpleBikeCheckOk => 'சரி';

  @override
  String get simpleBikeCheckDone => 'செய்தாச்சு';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count செக்குகள் ஓகே',
      one: '1 செக் ஓகே',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'இன்னும் செக்குகள் அமைக்கவில்லை. ஒவ்வொன்றும் கடைசியாக எப்போது செய்தது என்று சொல்லுங்கள், நாங்கள் ஞாபகப்படுத்துகிறோம்.';

  @override
  String get simpleBikeSetupAction => 'பராமரிப்பை அமை';

  @override
  String get simpleBikeFuelTitle => 'பெட்ரோல் ஹிஸ்டரி';

  @override
  String get simpleBikeFuelEmpty => 'இன்னும் ஃபில்-அப் இல்லை.';

  @override
  String get simpleBikeAddFuel => 'ஃபில்-அப் பதிவு செய்';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'அருகில் தேடு';

  @override
  String get simpleBikeNearbyAction =>
      'அருகில் பெட்ரோல் பங்க், மெக்கானிக் தேடு';

  @override
  String get simpleBikeNearbyFuel => 'பெட்ரோல் பங்குகள்';

  @override
  String get simpleBikeNearbyGarage => 'மெக்கானிக்குகள்';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance-க்குள் எதுவும் இல்லை.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit தூரத்தில்';
  }

  @override
  String get simpleBikeNoBikeTitle => 'முதலில் உங்கள் பைக்கைச் சேருங்கள்';

  @override
  String get simpleBikeNoBikeBody =>
      'அதன் சர்வீஸ் செக்குகள், பெட்ரோல், பேப்பர்கள் இங்கே தெரியும்.';

  @override
  String get simpleBikeAddBike => 'பைக் சேர்';

  @override
  String get simpleModeTitle => 'சிம்பிள் மோட்';

  @override
  String get simpleModeSubtitle =>
      'அடிப்படை மட்டும்: பெரிய பட்டன்கள், எளிய எண்கள். எல்லாம் திரும்ப வேண்டும் என்றால் எப்போது வேண்டுமானாலும் ஆஃப் செய்யலாம்.';

  @override
  String get simpleModeOnTitle => 'சிம்பிள் மோடுக்கு மாறவா?';

  @override
  String get simpleModeOnBody =>
      'அடிப்படை விஷயங்கள் மட்டும் தெரியும். ஃபோரம்கள், சாட், ரைடு ஃபீட், இடங்கள், ரூட்டுகள், விரிவான கணக்குகள் மறைக்கப்படும், நீக்கப்படாது. அவற்றைத் திரும்பப் பெற செட்டிங்ஸில் எப்போது வேண்டுமானாலும் ஆஃப் செய்யுங்கள்.';

  @override
  String get simpleModeOnAction => 'சிம்பிளுக்கு மாறு';

  @override
  String get simpleModeNavHome => 'ஹோம்';

  @override
  String get simpleModeNavBike => 'பைக்';

  @override
  String get simpleModeOffSnack => 'முழு ஆப் திரும்ப வந்தது.';

  @override
  String get simpleModeCommunityPeople =>
      'சிம்பிள் மோடில் \"ரைடர்கள்\" இருக்கும்: ரைடர்களைக் கண்டுபிடித்து ஃபாலோ செய்யலாம். ஃபோரம்கள், சாட், ரைடு ஃபீட் மறைக்கப்படும்.';

  @override
  String get simpleModeCommunityHidden =>
      'சிம்பிள் மோடில் கம்யூனிட்டி மறைக்கப்பட்டுள்ளது.';

  @override
  String get simpleHomeOpenRide => 'ரைடு ஓடுகிறது: திற';

  @override
  String get simpleHomeNoBike =>
      'உங்கள் ரைடுகள், பெட்ரோல், சர்வீஸை ஒரே இடத்தில் பார்க்க உங்கள் பைக்கைச் சேருங்கள்.';

  @override
  String get simpleHomeNoFuel =>
      'இன்னும் பெட்ரோல் பதிவு இல்லை. செலவும் மைலேஜும் பார்க்க அடுத்த ஃபில்-அப்பைப் பதிவு செய்யுங்கள்.';

  @override
  String get simpleHomeThisMonth => 'இந்த மாதம்';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit ஓட்டியது';
  }

  @override
  String get simpleHomeFuelSpent => 'பெட்ரோல் செலவு';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'மைலேஜ் $kmpl $unit · நன்று';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'மைலேஜ் $kmpl $unit · பரவாயில்லை';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'மைலேஜ் $kmpl $unit · வழக்கத்தை விடக் குறைவு';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'உங்கள் வழக்கம்: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'மைலேஜ்: போதுமான டேட்டா இன்னும் இல்லை. பார்க்க இரண்டு முறை ஃபுல் டேங்க் போடுங்கள்.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'மைலேஜ் $kmpl $unit · எப்படி என்று சொல்ல இன்னும் ஒரு ஃபுல் டேங்க் தேவை';
  }

  @override
  String get simpleHomeHelp => 'அவசரம்';

  @override
  String get simpleHomeHelpTitle => 'அவசரம்';

  @override
  String get simpleHomeHelpBody =>
      'குடும்பத் தொடர்புக்கு கால் செய்யுங்கள், அல்லது நீங்கள் இருக்கும் இடத்தை மெசேஜில் அனுப்புங்கள். உங்கள் மெசேஜ் ஆப்பில் நீங்களே அனுப்பும் பட்டனை அழுத்தும் வரை எதுவும் போகாது.';

  @override
  String get simpleHomeSendLocation => 'என் லொகேஷனை அனுப்பு';

  @override
  String simpleHomeLocationSms(String link) {
    return 'எனக்கு உதவி தேவை. நான் இங்கே இருக்கிறேன்: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'உங்கள் லொகேஷன் கிடைக்கவில்லை. லொகேஷன் ஆனில் உள்ளதா பார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get simpleHomeSmsFailed => 'உங்கள் மெசேஜ் ஆப்பைத் திறக்க முடியவில்லை.';

  @override
  String get simpleHomeNoContacts =>
      'நீங்கள் இன்னும் குடும்பத் தொடர்பைச் சேர்க்கவில்லை.';

  @override
  String get simpleHomeAddContact => 'குடும்பத் தொடர்பைச் சேர்';

  @override
  String get simpleHomeContactsFailed =>
      'உங்கள் குடும்பத் தொடர்புகளை லோட் செய்ய முடியவில்லை. இன்டர்நெட்டைச் சரிபார்த்து மீண்டும் முயற்சி செய்யுங்கள்.';

  @override
  String get manualOdometerHint =>
      'ரைடுகள் பதிவாகாததால், சர்வீஸ் ரிமைண்டர்கள் சரியாக இருக்க இதை அவ்வப்போது அப்டேட் செய்யுங்கள்.';

  @override
  String get phonePlacementLabel => 'போன்';

  @override
  String get phonePlacementMount => 'மவுண்டில்';

  @override
  String get phonePlacementPocket => 'பாக்கெட்டில்';

  @override
  String get phonePlacementBag => 'பையில்';

  @override
  String get phonePlacementHint =>
      'விழுந்ததா, குலுக்கலா என்று ஆப் வேறுபடுத்த உதவும்.';

  @override
  String impactQuestionTitle(String time) {
    return '$time-க்கு விழுந்திருக்கலாம்';
  }

  @override
  String get impactQuestionBody =>
      'உங்கள் போனில் பலமாக அடி பட்டது போல் தெரிந்தது, அதன் பிறகு அது நகரவில்லை. நீங்கள் விழுந்தீர்களா?';

  @override
  String get impactAnswerYes => 'ஆமாம், விழுந்தேன்';

  @override
  String get impactAnswerPhoneFell => 'இல்லை, போன்தான் விழுந்தது';

  @override
  String get impactAnswerBump => 'இல்லை, வெறும் குலுக்கல்';

  @override
  String get impactAnswerJump => 'இல்லை, ஜம்ப் அல்லது லேண்டிங்';

  @override
  String get rideTerrainOffRoad => 'ஆஃப்-ரோடு';

  @override
  String get rideTerrainTooltip =>
      'ஆஃப்-ரோடு மோட்: ஜம்ப் லேண்டிங் விழுந்ததாகக் குறிக்கப்படாது';

  @override
  String get impactAnswerHardStop => 'இல்லை, சடன் பிரேக் போட்டேன்';

  @override
  String get impactAnswerUnsure => 'தெரியவில்லை';

  @override
  String get impactFollowUpTitle =>
      'நீங்கள் நலம் என்பதில் மகிழ்ச்சி. ஆப் கற்றுக்கொள்ள இரண்டு சிறிய கேள்விகள் உதவும்:';

  @override
  String get impactSeverityLabel => 'எவ்வளவு மோசமாக இருந்தது?';

  @override
  String get impactSeverityNone => 'காயம் இல்லை';

  @override
  String get impactSeverityMinor => 'சிறிய காயம்';

  @override
  String get impactSeverityMedical => 'மருத்துவ உதவி தேவைப்பட்டது';

  @override
  String get impactSurfaceLabel => 'ரோடு நிலைமை';

  @override
  String get surfacePaved => 'தார் ரோடு';

  @override
  String get surfaceBroken => 'உடைந்த ரோடு';

  @override
  String get surfaceDirt => 'மண்';

  @override
  String get surfaceGravel => 'ஜல்லி';

  @override
  String get surfaceWet => 'ஈரம்';

  @override
  String get surfaceRailCrossing => 'ரயில்வே கிராசிங்';

  @override
  String get surfaceSpeedBump => 'ஸ்பீடு பிரேக்கர்';

  @override
  String get impactSaveAnswer => 'சேமி';

  @override
  String get impactThanks => 'நன்றி, இது உதவும்.';

  @override
  String get reportCrashAction => 'விபத்து அல்லது விழுந்ததைப் புகாரளி';

  @override
  String get reportCrashTitle => 'எப்போது நடந்தது?';

  @override
  String get reportCrashBody =>
      'நீங்கள் விழுந்த நேரத்துக்கு நகர்த்துங்கள். ஆப் தவறவிட்டவற்றைக் கற்றுக்கொள்ள இது உதவும்.';

  @override
  String get reportCrashSaved => 'பதிவானது. நன்றி.';

  @override
  String get crashResearchTitle => 'விபத்து கண்டறிதலை மேம்படுத்த உதவு';

  @override
  String get crashResearchDesc =>
      'விழுந்தது பற்றிய உங்கள் பதில்களையும் அந்த நேரத்து சென்சார் ரீடிங்குகளையும் ஷேர் செய்யும். உங்கள் பெயரோ துல்லியமான லொகேஷனோ அதில் இருக்காது (~1 km பகுதி மட்டும் தெரியும்). டிஃபால்ட்டாக ஆஃப்.';

  @override
  String get editRide => 'ரைடை எடிட் செய்';

  @override
  String get seeMore => 'மேலும் பார்';

  @override
  String get deleteRide => 'ரைடை நீக்கு';

  @override
  String get deleteSharedPostBody =>
      'இது ஷேர் செய்த போஸ்டை மட்டுமே நீக்கும். உங்கள் ரைடு டேட்டா ஹிஸ்டரியில் இருக்கும்.\n\nஇந்த ரைடு பற்றிய எல்லாவற்றையும் நீக்க, ரைடுகள் → ஹிஸ்டரி → அந்த ரைடு → நீக்கு செல்லுங்கள்.';

  @override
  String get deleteRideConfirmTitle => 'இந்த ரைடை நீக்கவா?';

  @override
  String get deleteRideConfirmBody =>
      'இது ரைடையும், அதன் ரூட்டையும் கணக்கையும் உங்கள் ஹிஸ்டரியிலிருந்து நிரந்தரமாக நீக்கும். ஷேர் செய்த போஸ்ட் இருந்தால் அதுவும் நீக்கப்படும். இதைத் திரும்பப் பெற முடியாது.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'மாற்றங்களை சேமிக்க முடியவில்லை: $e';
  }

  @override
  String get rideActionsTooltip => 'ரைடு ஆப்ஷன்கள்';

  @override
  String get copCheckpointHere => 'இங்கே போலீஸ் செக்போஸ்ட்';

  @override
  String get parkingPinHere => 'பார்க்கிங் பின்';

  @override
  String get batterySaver => 'பேட்டரி சேவர்';

  @override
  String get minimizeRide => 'மினிமைஸ்';

  @override
  String get checkpointExpiresInDay => '24 மணி நேரத்தில் மறையும்';

  @override
  String get checkpointPermanent => 'நிரந்தரம்';

  @override
  String get checkpointSaved => 'செக்போஸ்ட் சேமிக்கப்பட்டது';

  @override
  String get checkpointSaveFailed => 'செக்போஸ்ட்டை சேமிக்க முடியவில்லை';

  @override
  String get noGpsFixYet => 'இன்னும் GPS சிக்னல் இல்லை';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'ரைடு பதிவாகிறது · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'ரைடு இடைநிறுத்தம் · $distance · $duration';
  }

  @override
  String get directionsToBike => 'பைக்குக்கு வழி';

  @override
  String placeReportedAt(String time) {
    return '$time சொல்லப்பட்டது';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'இன்னும் $hours மணி நேரத்தில் மறையும்';
  }

  @override
  String get placeReportExpired => 'காலாவதி';

  @override
  String get placesCacheTitle => 'ஆஃப்லைன் இடங்கள்';

  @override
  String get placesCacheSubtitle =>
      'உங்கள் ரைடுகளிலிருந்து இந்த போனில் சேமித்த பெட்ரோல் பங்க், மெக்கானிக் ஷாப், மற்ற இடங்கள். டேட்டா இல்லாமலும் லோட் ஆகும்.';

  @override
  String get placesCacheClear => 'அழி';

  @override
  String get placesCacheCleared => 'சேமித்த இடங்கள் அழிக்கப்பட்டன';

  @override
  String get placesCacheClearFailed => 'சேமித்த இடங்களை அழிக்க முடியவில்லை';

  @override
  String get forumShare => 'ஷேர் செய்';

  @override
  String get forumShareToGroupsTitle => 'குரூப்களில் ஷேர் செய்';

  @override
  String forumShareAllRidersNote(int max) {
    return 'ஒவ்வொரு போஸ்டும் \"எல்லா ரைடர்களும்\" குரூப்பில் வரும். மேலும் $max குரூப்கள் வரை தேர்வு செய்யலாம்.';
  }

  @override
  String get allRidersGroup => 'எல்லா ரைடர்களும்';

  @override
  String get allRidersGroupSubtitle => 'எல்லா குரூப்களின் எல்லா போஸ்டுகளும்';

  @override
  String get noticeBoard => 'ThrottleIQ நோட்டீஸ் போர்டு';

  @override
  String get noticeBoardSubtitle =>
      'ThrottleIQ டீமின் அதிகாரப்பூர்வ அப்டேட்டுகள்';

  @override
  String get pinnedNotice => 'பின் செய்த நோட்டீஸ்';

  @override
  String get waitingToUpload => 'அப்லோடுக்குக் காத்திருக்கிறது';

  @override
  String get forumShareYourGroups => 'உங்கள் குரூப்கள்';

  @override
  String forumShareCount(int count, int max) {
    return '$count / $max குரூப்கள்';
  }

  @override
  String get advancedSettingsTitle => 'அட்வான்ஸ்டு';

  @override
  String get advancedSettingsSubtitle =>
      'ஆப் பகுதிகள், ஆஃப்லைன் டேட்டா, ஆராய்ச்சி, Indriyo மிரர்';

  @override
  String get indriyoSection => 'Indriyo மிரர்';

  @override
  String get indriyoDescription =>
      'ஓட்டும்போது பின்பக்கத்தைப் பார்க்க Indriyo பின் கேமராவை இணையுங்கள். இது எந்த அலர்ட்டும் தராது.';

  @override
  String get indriyoEnableTitle => 'Indriyo பயன்படுத்து';

  @override
  String get indriyoEnableSubtitle =>
      'ரைடு திரையில் ஒரு மிரர் பட்டனைச் சேர்க்கும்';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyo கேமராவை ஆன் செய்யுங்கள்.\n2. போன் Wi-Fi செட்டிங்ஸில் அதன் Wi-Fi-உடன் இணையுங்கள்.\n3. \"கனெக்ஷனை டெஸ்ட் செய்\" தட்டுங்கள்.';

  @override
  String get indriyoStreamUrlLabel => 'கேமரா ஸ்ட்ரீம் முகவரி';

  @override
  String get indriyoTestConnection => 'கனெக்ஷனை டெஸ்ட் செய்';

  @override
  String get indriyoTesting => 'டெஸ்ட் செய்கிறது…';

  @override
  String get indriyoConnected => 'கேமரா கிடைத்தது. Indriyo இணைந்தது.';

  @override
  String get indriyoNotConnected =>
      'கேமராவுடன் இணைய முடியவில்லை. அதன் Wi-Fi-இல் உள்ளீர்களா, முகவரி சரியா என்று பாருங்கள்.';

  @override
  String get indriyoInvalidUrl =>
      'http:// அல்லது https:// என்று தொடங்கும் முகவரியைப் போடுங்கள்';

  @override
  String get indriyoSimulationTitle => 'டெமோ மோட்';

  @override
  String get indriyoSimulationSubtitle =>
      'கேமராவுக்குப் பதில் கற்பனை டிராஃபிக்கும் அலர்ட்டுகளும் காட்டும். மிரரை முயற்சி செய்து பார்க்க மட்டும்.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'மைலுக்கு பெட்ரோல் செலவு';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'அதிகபட்சம் $max அவசரத் தொடர்புகள் சேர்க்கலாம். இன்னொன்றைச் சேர்க்க ஒன்றை நீக்குங்கள்.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, லைவ் குரூப் ரைடு, $count பேர் ஓட்டுகிறார்கள். திற';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$name-இன் ரைடில் சேரவா?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'சேர்ந்தால், குரூப் மேப் திறந்திருக்கும் வரை உங்கள் லைவ் லொகேஷன் $name-க்கும் இந்த ரைடில் உள்ள மற்ற எல்லோருக்கும் தெரியும். உங்களுக்குத் தெரிந்த ரைடர்களுடன் மட்டும் சேருங்கள். உங்கள் சொந்த ரைடும் பதிவாகத் தொடங்கும்.';
  }

  @override
  String get groupRideShareLocationTitle => 'உங்கள் லைவ் லொகேஷனை ஷேர் செய்யவா?';

  @override
  String get groupRideShareLocationBody =>
      'இந்த மேப் திறந்திருக்கும் வரை, ஏற்பாடு செய்தவர் உட்பட இந்த ரைடில் உள்ள எல்லோருக்கும் நீங்கள் எங்கே இருக்கிறீர்கள் என்று தெரியும். ஷேர் செய்யாவிட்டாலும் நீங்கள் குரூப்பைப் பார்க்கலாம்.';

  @override
  String get groupRideNotSharingLocation =>
      'நீங்கள் லொகேஷனை ஷேர் செய்யவில்லை, அதனால் குரூப்புக்கு நீங்கள் தெரிய மாட்டீர்கள். அவர்கள் உங்களுக்குத் தெரிவார்கள்.';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name-ஐ ஃபாலோ செய்யவா?';
  }

  @override
  String get followLinkConfirmBody =>
      'உங்களுக்குத் தெரிந்த ரைடர்களை மட்டும் ஃபாலோ செய்யுங்கள். அவர்களும் உங்களை ஃபாலோ செய்தால், பரஸ்பரம் ஃபாலோ செய்பவர்களுடன் நீங்கள் ஷேர் செய்யும் ரைடுகளும் புரொஃபைல் விவரங்களும் அவர்களுக்குத் தெரியும்.';

  @override
  String get followLinkUnavailable =>
      'இந்த ரைடரின் புரொஃபைலை லோட் செய்ய முடியவில்லை, அதனால் யாரையும் ஃபாலோ செய்யவில்லை. இன்டர்நெட்டைச் சரிபாருங்கள், அல்லது தேடலில் அவரைக் கண்டுபிடியுங்கள்.';

  @override
  String get maintRecordsTitle => 'ஹிஸ்டரி, செலவு & பேப்பர்கள்';

  @override
  String get themeSection => 'தீம்';

  @override
  String get themeDescription => 'முழு ஆப்பின் கலர், எழுத்து, மூலை வடிவம்.';

  @override
  String get themeDarkClassicLabel => 'டார்க் கிளாசிக்';

  @override
  String get themeNeoWhiteLabel => 'நியோ ஒயிட்';

  @override
  String get themeNeoDarkLabel => 'நியோ டார்க்';

  @override
  String get themeRetroWhiteLabel => 'ரெட்ரோ ஒயிட்';

  @override
  String get themeWhiteEditorialLabel => 'ஒயிட் எடிட்டோரியல்';

  @override
  String get batchExportTitle => 'பல ரைடுகளை எக்ஸ்போர்ட் செய்';

  @override
  String get batchExportSubtitle =>
      'பல ரைடுகள் ஒரே GPX + ஒரே JSON ஆக, ஸ்ப்ரெட்ஷீட் அல்லது AI-க்கு';

  @override
  String get batchExportAllBikes => 'எல்லா பைக்குகளும்';

  @override
  String get batchExportAnyDate => 'எல்லா தேதிகளும்';

  @override
  String get batchExportMinKm => 'குறைந்தபட்ச km';

  @override
  String get batchExportMaxKm => 'அதிகபட்ச km';

  @override
  String get batchExportAction => 'எக்ஸ்போர்ட்';

  @override
  String get batchExportNoRides =>
      'இந்த ஃபில்டர்களுக்கு முடிந்த ரைடுகள் எதுவும் இல்லை';

  @override
  String get forumsFeedEmpty =>
      'இன்னும் போஸ்டுகள் இல்லை. தொடங்க \"போஸ்ட்\" தட்டுங்கள்!';

  @override
  String get boardBrands => 'பிராண்டுகள்';

  @override
  String get forumPostButton => 'போஸ்ட்';

  @override
  String get forumPostTypeOthers => 'மற்றவை';

  @override
  String get forumTopicSearchHint =>
      'டாபிக்கைத் தேடு, உதா. Yamaha அல்லது ஆயில்';

  @override
  String get forumSuggested => 'பரிந்துரை';

  @override
  String get forumEveryPostInFeed =>
      'டாபிக் இருந்தாலும் இல்லாவிட்டாலும், ஒவ்வொரு போஸ்டும் ஃபோரம் ஃபீடில் தெரியும்.';

  @override
  String forumTopicsLabel(int max) {
    return 'டாபிக்குகள் ($max வரை)';
  }

  @override
  String get goalsTitle => 'ThrottleIQ-இல் உங்களுக்கு என்ன வேண்டும்?';

  @override
  String get goalsSubtitle =>
      'தேவையானதைத் தேர்வு செய்யுங்கள். மீதியைப் பிறகு ஆன் செய்யலாம்.';

  @override
  String get goalTracking => 'என் ரைடுகளைப் பதிவு செய்';

  @override
  String get goalTrackingDesc =>
      'தானியங்கி ரைடு டிராக்கிங், ரைடு கணக்கு, இன்னும் நன்றாக ஓட்ட டிப்ஸ்';

  @override
  String get goalMaintenance => 'பராமரிப்பு & ஓட்டும் செலவு';

  @override
  String get goalMaintenanceDesc =>
      'சர்வீஸ் ரிமைண்டர், பெட்ரோல், தினசரிச் செலவு';

  @override
  String get goalFamily => 'ரைடை குடும்பத்துடன் லைவாக ஷேர் செய்';

  @override
  String get goalFamilyDesc =>
      'செட்டிங்ஸ் > அட்வான்ஸ்டு பகுதியில் பாஸ்வேர்டு வைத்தால், நீங்கள் எங்கே இருக்கிறீர்கள் என்று காட்டும் லிங்க் கிடைக்கும்';

  @override
  String get goalConnect => 'ரைடர்களுடன் இணை';

  @override
  String get goalConnectDesc => 'ரைடு ஃபீட், சாட், குரூப் ரைடுகள்';

  @override
  String get goalHelp => 'பைக் பிரச்சனைகளுக்கு உதவி';

  @override
  String get goalHelpDesc => 'ஃபோரம்களில் கேளுங்கள், பதில் சொல்லுங்கள்';

  @override
  String get goalLocal => 'லோக்கல் மெக்கானிக் ஷாப், பங்குகளுக்கு ரேட்டிங்';

  @override
  String get goalLocalDesc =>
      'அருகிலுள்ள இடங்களைப் பார்த்து ரேட்டிங் கொடுங்கள்';

  @override
  String get goalAlwaysIncluded => 'எப்போதும் உண்டு';

  @override
  String get goalsFootnote =>
      'எதுவும் நீக்கப்படாது. செட்டிங்ஸ் → அட்வான்ஸ்டு பகுதியில் எப்போது வேண்டுமானாலும் மாற்றலாம்.';

  @override
  String get goalsContinue => 'தொடர்';

  @override
  String get goalsContinueMaintenanceOnly => 'பராமரிப்பு மட்டும் வைத்து தொடர்';

  @override
  String get offerTitle1 => 'ThrottleIQ-இல் இன்னும் வேண்டுமா?';

  @override
  String get offerTitle2 => 'இன்னும் லைட்டாகத்தான் ஓட்டுகிறீர்களா?';

  @override
  String get offerBody =>
      'இந்தப் பகுதிகள் ஆஃபில் உள்ளன. ஆன் செய்ய விரும்புவதை டிக் செய்யுங்கள்.';

  @override
  String get offerTurnOn => 'ஆன் செய்';

  @override
  String get offerNotNow => 'இப்போது வேண்டாம்';

  @override
  String get offerRemindWeek => 'ஒரு வாரத்தில் ஞாபகப்படுத்து';

  @override
  String get offerDontAskAgain => 'இனி கேட்க வேண்டாம்';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading இன்னும் சரியா?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'கடந்த செக்குக்குப் பிறகு தானாகக் கண்டறிந்த பயணங்களின் $delta இதில் அடக்கம்';
  }

  @override
  String get odometerCheckPromptHint =>
      'பராமரிப்பு கவுண்ட்டவுன்கள் சரியாக இருக்க உங்கள் பைக்கின் ரீடிங்கை உறுதி செய்யுங்கள்.';

  @override
  String get odometerCheckYesRight => 'ஆமாம், சரி';

  @override
  String get odometerCheckFixIt => 'சரிசெய்';

  @override
  String get odometerCheckNotNow => 'இப்போது வேண்டாம்';

  @override
  String get odometerConfirmedToast => 'ஓடோமீட்டர் உறுதியானது';

  @override
  String get spendOther => 'மற்றவை (நோட்ஸ், செய்ய வேண்டியவை)';

  @override
  String get serviceRecordOther => 'மற்றவை';

  @override
  String get bikeNotesTitle => 'நோட்ஸ்';

  @override
  String get bikeNotesAll => 'எல்லா நோட்ஸும்';

  @override
  String get bikeNotesCardEmpty =>
      'இந்த பைக்குக்கு ஒரு நோட் அல்லது செய்ய வேண்டிய வேலையைக் குறித்து வையுங்கள்.';

  @override
  String get bikeNotesEmpty => 'இங்கே இன்னும் எதுவும் இல்லை.';

  @override
  String get bikeNotesNote => 'நோட்';

  @override
  String get bikeNotesTodo => 'செய்ய வேண்டியது';

  @override
  String get bikeNotesTextHint => 'எதை ஞாபகம் வைக்க வேண்டும்?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'செலவு $currency-இல் (விருப்பம்)';
  }

  @override
  String get bikeNotesPin => 'பராமரிப்பு பக்கத்தில் பின் செய்';

  @override
  String get bikeNotesAdd => 'சேர்';

  @override
  String get bikeNotesSave => 'சேமி';

  @override
  String get bikeNotesDelete => 'நீக்கு';

  @override
  String get odometerMi => 'ஓடோமீட்டர் (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'இப்போது ($value)';
  }

  @override
  String get snoozeThreeDays => '3 நாட்கள்';

  @override
  String get snoozeOneWeek => '1 வாரம்';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance கழித்து';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'சரி, $distance கழித்து மீண்டும் வரும்.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brand மேனுவலிலிருந்து ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'தோராயம்: தூசி, நின்று நின்று ஓட்டத்துக்கு இடைவெளியைக் குறைக்கும்; மேனுவலில் உள்ளது இல்லை';

  @override
  String get ridesOnThisBike => 'இந்த பைக்கின் ரைடுகள்';

  @override
  String get setupHistoryLabel => 'வேறு என்ன தெரியும்?';

  @override
  String get setupHistoryHelper =>
      'இப்போதுதான் செய்தது என்றால் காலியாக விடுங்கள். உங்களுக்குத் தெரியாதவை, நீங்கள் செக் செய்ய பட்டியலில் வரும்.';

  @override
  String get setupHistoryDone => 'முன்பு செய்தது';

  @override
  String get setupHistoryNotFitted => 'என் பைக்கில் இல்லை';

  @override
  String get leanGaugesAction => 'லீன் & G மீட்டர்';

  @override
  String get voiceCoachSubtitle => 'ஓட்டும்போது குரல் எச்சரிக்கைகள்';

  @override
  String get voiceCoachOverspeed => 'அதிவேகம், மேலே உள்ள வரம்பில்';

  @override
  String get voiceCoachLean => 'சாய்வுக் கோணம்';

  @override
  String get voiceCoachFatigue => 'சோர்வு: ஓய்வு எடுக்கும் நேரம்';

  @override
  String get voiceCoachAction => 'வாய்ஸ் கோச்';

  @override
  String get lapTimerAction => 'லேப் டைமர் (இங்கே கோடு)';

  @override
  String get leanEstimateLabel => 'லீன் (தோராயம்)';

  @override
  String get gForceLabel => 'G-ஃபோர்ஸ்';

  @override
  String get gForcePeakLabel => 'உச்ச G';

  @override
  String get lapWaiting =>
      'லேப் டைமர்: ஒரு லேப் முடிக்க மீண்டும் இந்த இடத்தைக் கடந்து ஓட்டுங்கள்';

  @override
  String lapStatus(int count, String last, String best) {
    return 'லேப் $count · கடைசி $last · பெஸ்ட் $best';
  }

  @override
  String get coachOverspeed => 'ஓவர்ஸ்பீடு. வேகத்தைக் குறையுங்கள்.';

  @override
  String get coachTakeABreak =>
      'நீண்ட நேரமாக ஓட்டுகிறீர்கள். கொஞ்சம் ஓய்வு எடுங்கள்.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg டிகிரி லீன்.';
  }

  @override
  String get leanLeftShort => 'இடது';

  @override
  String get leanRightShort => 'வலது';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'லீன் $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'கார்னரிங் & G-ஃபோர்ஸ்';

  @override
  String get analysisMaxLean => 'அதிகபட்ச லீன் (தோராயம்)';

  @override
  String get analysisLeanLeftRight => 'லீன் இடது / வலது';

  @override
  String get analysisPeakLateral => 'உச்ச கார்னரிங்';

  @override
  String get analysisPeakBrake => 'உச்ச பிரேக்கிங்';

  @override
  String get analysisPeakAccel => 'உச்ச ஆக்ஸிலரேஷன்';

  @override
  String get analysisSpeedMixTitle => 'வேகம் வாரியாக (நேரம் · தூரம்)';

  @override
  String get speedBandStopped => 'நிறுத்தம் (5 km/h-க்கு கீழ்)';

  @override
  String get speedBandStoppedMph => 'நிறுத்தம் (3 mph-க்கு கீழ்)';

  @override
  String speedBandUrban(int from, int to) {
    return 'சிட்டி ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'வேகம் ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'அதிவேகம் ($from+)';
  }

  @override
  String get analysisCornersTitle => 'கார்னர்கள் (தோராயம்)';

  @override
  String get analysisCornersTotal => 'கார்னர்கள்';

  @override
  String get analysisCornersLeftRight => 'இடது / வலது';

  @override
  String analysisCornersPerKm(String unit) {
    return '$unit-க்கு கார்னர்கள்';
  }

  @override
  String get analysisLeaningShare => 'ஓட்டத்தில் சாய்ந்திருந்த நேரம்';

  @override
  String get analysisLongestTurn => 'நீண்ட திருப்பம்';

  @override
  String get analysisTrailBrake => 'சாய்ந்தபடி சடன் பிரேக்';

  @override
  String get analysisSkillsTitle => 'ரைடிங் திறமை (தோராயம்)';

  @override
  String get skillBraking => 'பிரேக்கிங்';

  @override
  String get skillThrottle => 'த்ராட்டில்';

  @override
  String get skillCornering => 'பேலன்ஸ்';

  @override
  String get skillPace => 'நிதானம்';

  @override
  String get skillSpeed => 'வேகக் கட்டுப்பாடு';

  @override
  String analysisPer100Title(String unit) {
    return '100 $unit-க்கு நிகழ்வுகள்';
  }

  @override
  String get analysisClimbTitle => 'ஏற்றம்';

  @override
  String get analysisMaxGrade => 'செங்குத்தான ஏற்றம்';

  @override
  String get analysisClimbRate => 'ஏறும் வேகம்';

  @override
  String get analysisJamCostTitle => 'டிராஃபிக் ஜாம் செலவு (தோராயம்)';

  @override
  String get analysisJamFuel => 'நின்றபடி எரிந்த பெட்ரோல்';

  @override
  String get analysisJamMoney => 'செலவு';

  @override
  String get chartLeanBalance => 'இடது/வலது லீன் பேலன்ஸ்';

  @override
  String get chartSpeedByHour => 'கிளம்பும் மணி வாரியாக ஓட்ட வேகம்';

  @override
  String insightFastestHour(String fast, String slow) {
    return '$fast-க்குக் கிளம்பினால் அதிக வேகம், $slow-க்குக் கிளம்பினால் குறைந்த வேகம்';
  }

  @override
  String get chartHarshPer100Km => '100 km-க்கு முரட்டு ஓட்ட நிகழ்வுகள்';

  @override
  String get sensorCheckAction => 'சென்சார்களை செக் செய்';

  @override
  String sensorCheckScore(int score) {
    return 'சென்சார் நிலை $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS சிக்னல் இல்லை. லொகேஷன் அனுமதியைப் பார்த்துவிட்டு, திறந்த வெளிக்குப் போங்கள்.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS துல்லியம் $meters மீ';
  }

  @override
  String get sensorCheckImuOk => 'மோஷன் சென்சார் வேலை செய்கிறது';

  @override
  String get sensorCheckImuMissing => 'மோஷன் சென்சார் ரீடிங் இல்லை';

  @override
  String get sensorCheckBatteryOk =>
      'பேட்டரி செட்டிங்ஸ் பேக்கிரவுண்ட் பதிவை அனுமதிக்கிறது';

  @override
  String get sensorCheckBatteryLimited =>
      'பேட்டரி ஆப்டிமைசேஷன் பேக்கிரவுண்ட் பதிவை நிறுத்தலாம்';

  @override
  String get exportKmlAction => 'KML (Google Earth-க்கு)';

  @override
  String get exportPdfAction => 'PDF ரிப்போர்ட்';

  @override
  String get rideReportTitle => 'ThrottleIQ ரைடு ரிப்போர்ட்';

  @override
  String get recordingPreciseLocationOff =>
      'துல்லியமான லொகேஷன் ஆஃபில் உள்ளது. ரைடைப் பதிவு செய்ய செட்டிங்ஸில் ஆன் செய்யுங்கள்.';

  @override
  String get autoTrackingChannelName => 'ரைடு பதிவு';

  @override
  String get autoTrackingChannelDesc =>
      'ThrottleIQ ஒரு ரைடைப் பதிவு செய்யும்போது அல்லது ரைடுக்காகக் கவனிக்கும்போது காட்டும்.';

  @override
  String get autoTrackingWatchingNotification => 'ரைடுகளைக் கவனிக்கிறது';

  @override
  String get indriyoNoSignal => 'கேமரா சிக்னல் இல்லை';

  @override
  String get indriyoMirrorOnly => 'மிரர் மட்டும் - அலர்ட் இல்லை';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQ ஆப் பெற: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'இந்த ரைடிலிருந்து $name-ஐ நீக்கவா?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'குரூப் எங்கே இருக்கிறது என்று அவருக்குத் தெரியாது, கோடு மூலம் மீண்டும் இந்த ரைடில் சேரவும் முடியாது.';

  @override
  String get groupRideEndForAllTitle => 'எல்லோருக்கும் குரூப் ரைடை முடிக்கவா?';

  @override
  String get groupRideEndForAllBody =>
      'இந்த ரைடைத் தொடங்கியது நீங்கள். நீங்கள் விலகினால் முழு குரூப்புக்கும் ரைடு முடிந்துவிடும், ரைடு கோடும் வேலை செய்யாது. உங்கள் சொந்த ரைடு தொடர்ந்து பதிவாகும்.';

  @override
  String notifFollowedYou(String name) {
    return '$name உங்களை ஃபாலோ செய்கிறார்';
  }

  @override
  String notifInvitedToRide(String name) {
    return 'சேர்ந்து ரைடு போக $name உங்களை அழைத்திருக்கிறார்';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name உங்கள் ரைடில் சேர்ந்தார்';
  }

  @override
  String get feedLiveBadge => 'லைவ்';

  @override
  String feedRidingCount(int count) {
    return '$count பேர் ஓட்டுகிறார்கள்';
  }

  @override
  String get deleteReplyQuestion => 'பதிலை நீக்கவா?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count பதில்கள்',
      one: '1 பதில்',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'இடம் சேர்ந்தது';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$number-க்கு கால் செய் (அவசரம்)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'எனக்கு உதவி தேவை. என் கடைசியாகத் தெரிந்த லொகேஷன், $minutes நிமிடம் பழையது: $link';
  }

  @override
  String get privacyPolicy => 'பிரைவசி பாலிசி';

  @override
  String get privacyPolicySubtitle =>
      'என்ன சேமிக்கிறோம், யார் பார்க்கலாம், எப்படி நீக்குவது';

  @override
  String get byContinuingYouAgree =>
      'தொடர்வதன் மூலம் கம்யூனிட்டி விதிகளையும் பிரைவசி பாலிசியையும் ஏற்கிறீர்கள்.';

  @override
  String get forgotPassword => 'பாஸ்வேர்டு மறந்துவிட்டதா?';

  @override
  String passwordResetSent(String email) {
    return '$email-க்கு அக்கவுண்ட் இருந்தால், பாஸ்வேர்டு ரீசெட் லிங்க் வந்துகொண்டிருக்கிறது. இன்பாக்ஸையும் ஸ்பேம் ஃபோல்டரையும் பாருங்கள்.';
  }

  @override
  String get deleteAccountExplain =>
      'இதைத் திரும்பப் பெற முடியாது. உங்களை மீண்டும் சைன் இன் செய்யச் சொல்லலாம்.\n\nஇப்போது நீக்கப்படுபவை: உங்கள் சைன் இன் விவரம், இந்த போனில் உள்ள எல்லாம், கிளவுடில் உள்ள உங்கள் ரைடுகள் மற்றும் GPS டிராக்குகள், ஷேர் செய்த ரைடுகள், பைக்குகள், பராமரிப்பு மற்றும் பெட்ரோல் பதிவுகள், சேமித்த ரூட்டுகள், அவசரத் தொடர்புகள், மருத்துவ கார்டு, ஃபாலோக்கள், நோட்டிஃபிகேஷன்கள், லைவ் லிங்க்குகள். உங்கள் புரொஃபைல் மறைக்கப்படும்.\n\nஇப்போது நீக்கப்படாதவை: ஃபோரம் போஸ்டுகள் மற்றும் பதில்கள், கமெண்டுகள், ரிவியூக்கள், இடங்கள், மெசேஜ்கள், குரூப் ரைடுகள், அப்லோட் செய்த போட்டோக்கள், விபத்துப் பதிவுகள், பேட்ஜ்கள், உங்கள் புரொஃபைல் மற்றும் யூசர்நேம் பதிவுகள். நீங்கள் சைன் அப் செய்த ஈமெயிலிலிருந்து hello@blankframe.tech-க்கு ஈமெயில் அனுப்பினால், இவையும், இப்போது நீக்க முடியாத மற்றவையும் 30 நாட்களுக்குள் மேனுவலாக நீக்கப்படும்.';

  @override
  String bugReportSendTo(String email) {
    return 'ரிப்போர்ட்டை $email-க்கு அனுப்புங்கள்.';
  }

  @override
  String get timeAgoJustNow => 'இப்போதுதான்';

  @override
  String timeAgoSeconds(String count) {
    return '$count வினாடி முன்';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count நிமி முன்';
  }

  @override
  String timeAgoHours(String count) {
    return '$count மணி முன்';
  }

  @override
  String timeAgoDays(String count) {
    return '$count நாள் முன்';
  }

  @override
  String get thisIsEbike => 'இது எலெக்ட்ரிக் பைக்';

  @override
  String get checkHintFuel => 'உதா. ஆக்டேன் 95, Shell V-Power, 14L டேங்க்';

  @override
  String get checkHintOilChange => 'உதா. Motul 7100 10W-40 சிந்தெடிக் (1.2L)';

  @override
  String get checkHintOilFilter => 'உதா. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'உதா. முன்: 110/70 R17 (DOT 2423), பின்: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'உதா. DID 520 X-Ring (114 லிங்க்), Motul செயின் பேஸ்ட்';

  @override
  String get checkHintChainTension => 'உதா. சைடு ஸ்டாண்டில் 25-30 mm லூஸ்';

  @override
  String get checkHintBrakeFluid =>
      'உதா. Motul DOT 5.1 / DOT 4 பிரேக் ஃப்ளூயிட்';

  @override
  String get checkHintFrontPads => 'உதா. Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'உதா. Nissin OEM பின் பேட் / ஷூ';

  @override
  String get checkHintSparkPlug => 'உதா. NGK CPR8EA-9, 0.8-0.9mm கேப்';

  @override
  String get checkHintBattery => 'உதா. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'உதா. Motul Motocool Expert 50:50 பிரீமிக்ஸ்';

  @override
  String get checkHintAirFilter => 'உதா. BMC / K&N கழுவக்கூடிய ஏர் ஃபில்டர்';

  @override
  String get checkHintOther =>
      'உதா. பிராண்டு, ஸ்பெக், பார்ட் நம்பர், தயாரிப்பு தேதி, குறிப்புகள்...';

  @override
  String get placeAddedOnRideMap =>
      'ஸ்பீடு கேமரா சேர்ந்தது. ரைடு மேப்பில் தெரியும்.';

  @override
  String rideShareText(String link) {
    return 'இந்த ரைடை ThrottleIQ-ல் பாருங்கள்: $link';
  }

  @override
  String get rideCardScanHint => 'ரைடைப் பார்க்க ஸ்கேன் செய்யுங்கள்';
}
