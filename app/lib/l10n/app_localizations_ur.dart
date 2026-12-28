// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get suggestedForYou => 'آپ کے لیے تجاویز';

  @override
  String get showMore => 'مزید دیکھیں';

  @override
  String get settingsTitle => 'سیٹنگز';

  @override
  String get riderFallbackName => 'رائیڈر';

  @override
  String get appearanceSection => 'ظاہری شکل';

  @override
  String get languageSection => 'زبان';

  @override
  String get languageSystemLabel => 'سسٹم ڈیفالٹ';

  @override
  String get languageSystemDescription => 'فون کی زبان کے مطابق';

  @override
  String get emergencyContactsSection => 'ایمرجنسی کانٹیکٹس';

  @override
  String get emergencyContactsDescription =>
      'آپ کے SafeQR کارڈ اور سادہ موڈ کے ایمرجنسی بٹن میں استعمال ہوتے ہیں۔ ThrottleIQ ابھی نہ حادثے کا پتا لگاتا ہے، نہ کسی کو اطلاع دیتا ہے۔';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ ابھی ان کانٹیکٹس کو خود سے اطلاع نہیں دیتا۔';

  @override
  String get emergencyContactsAckTitle => 'کانٹیکٹس کو ابھی اطلاع نہیں جاتی';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ نے یہ کانٹیکٹ محفوظ کر لیا ہے، لیکن حادثے کے بعد ThrottleIQ اسے ابھی SMS یا ای میل نہیں بھیج سکتا۔ جب تک ایسا نہ ہو، رائیڈ سے پہلے کسی کو اپنا روٹ بتا دیں۔';

  @override
  String get emergencyContactsAckAction => 'سمجھ لیا';

  @override
  String get emergencyContactsEmpty =>
      'ابھی کوئی کانٹیکٹ نہیں۔ کسی بھروسے والے شخص کو شامل کریں۔';

  @override
  String emergencyContactsLoadError(String error) {
    return 'کانٹیکٹس لوڈ نہیں ہو سکے: $error';
  }

  @override
  String get addAction => 'شامل کریں';

  @override
  String get cancelAction => 'منسوخ';

  @override
  String get addEmergencyContactTitle => 'ایمرجنسی کانٹیکٹ شامل کریں';

  @override
  String get contactNameField => 'نام';

  @override
  String get contactPhoneField => 'فون';

  @override
  String get contactEmailFieldOptional => 'ای میل (اختیاری)';

  @override
  String get signOutAction => 'سائن آؤٹ';

  @override
  String get navSocialLabel => 'سوشل';

  @override
  String get navRidesLabel => 'رائیڈز';

  @override
  String get navRecordLabel => 'ریکارڈ';

  @override
  String get navPlacesLabel => 'جگہیں';

  @override
  String get navProfileLabel => 'پروفائل';

  @override
  String get bikePickerSheetTitle => 'آج کی بائیک';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈز',
      one: '1 رائیڈ',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'بدلیں';

  @override
  String get ridesStatLabel => 'رائیڈز';

  @override
  String get kilometresStatLabel => 'کلومیٹر';

  @override
  String get dayStreakStatLabel => 'دن کی اسٹریک';

  @override
  String get rideNotFoundMessage => 'رائیڈ نہیں ملی';

  @override
  String get niceRideGreeting => 'زبردست رائیڈ!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'زبردست رائیڈ، $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'دورانیہ';

  @override
  String get avgSpeedStatLabel => 'اوسط';

  @override
  String get maxSpeedStatLabel => 'ٹاپ';

  @override
  String get movingStatLabel => 'چلتے ہوئے';

  @override
  String get jamStatLabel => 'جام میں';

  @override
  String get scoreSmoothLabel => 'اسموتھ';

  @override
  String get scoreSteadyLabel => 'متوازن';

  @override
  String get scoreAggressiveLabel => 'اگریسو';

  @override
  String get speedBandIdleLabel => 'رکی ہوئی';

  @override
  String get speedBandNormalLabel => 'نارمل';

  @override
  String get speedBandBriskLabel => 'تیز';

  @override
  String get speedBandHardLabel => 'بہت تیز';

  @override
  String get speedOutlierTitle => 'یہاں معمول سے زیادہ تیز';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'اس رائیڈ کے ایک حصے میں آپ کی اسپیڈ $riderKmh km/h تک گئی۔ یہاں رائیڈرز عام طور پر $baselineKmh km/h کے آس پاس چلتے ہیں۔';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'اس رائیڈ کے ایک حصے میں آپ کی اسپیڈ $riderMph mph تک گئی۔ یہاں رائیڈرز عام طور پر $baselineMph mph کے آس پاس چلتے ہیں۔';
  }

  @override
  String get ridingScoreLabel => 'رائیڈنگ اسکور';

  @override
  String get outOf100Label => '100 میں سے';

  @override
  String get hardBrakesStatLabel => 'سخت بریک';

  @override
  String get rapidAccelStatLabel => 'تیز ایکسلریشن';

  @override
  String get highJerkStatLabel => 'زوردار جھٹکے';

  @override
  String get routeSectionLabel => 'روٹ';

  @override
  String get saveAndDoneAction => 'محفوظ کریں، ہو گیا';

  @override
  String get shareAction => 'شیئر کریں';

  @override
  String get rideReplayPlay => 'رائیڈ ری پلے چلائیں';

  @override
  String get rideReplayPause => 'رائیڈ ری پلے روکیں';

  @override
  String get exportJsonAction => 'JSON ایکسپورٹ';

  @override
  String get exportGpxAction => 'GPX ایکسپورٹ';

  @override
  String get exportCsvAction => 'CSV ایکسپورٹ';

  @override
  String get exportFailedMessage => 'ایکسپورٹ نہیں ہو سکا';

  @override
  String get telemetrySectionLabel => 'ٹیلی میٹری';

  @override
  String get ridingPaceLabel => 'چلتے ہوئے اوسط اسپیڈ';

  @override
  String get movingStoppedLabel => 'چلتے / رکے ہوئے';

  @override
  String get routeGpsDetailsLabel => 'روٹ کی GPS تفصیل';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ٹریک پوائنٹس',
      one: '1 ٹریک پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'آغاز';

  @override
  String get finishPointLabel => 'اختتام';

  @override
  String get exploreFullRouteAction => 'پورا روٹ نقشے پر دیکھیں';

  @override
  String get saveAsRouteAction => 'بطور روٹ محفوظ کریں';

  @override
  String get mapExpandHintLabel => 'بڑا کرنے کے لیے نقشے پر ٹیپ کریں';

  @override
  String get elevationGainLabel => 'کل چڑھائی';

  @override
  String get elevationLossLabel => 'کل اترائی';

  @override
  String get elevationProfileLabel => 'اونچائی کا گراف';

  @override
  String get speedProfileLabel => 'اسپیڈ کا گراف';

  @override
  String get rideExportShareSubject => 'ThrottleIQ رائیڈ ایکسپورٹ';

  @override
  String get autoTrackingTileTitle => 'رائیڈ کا خود پتا لگائیں';

  @override
  String get autoTrackingTileSubtitle =>
      'اسٹارٹ دبائے بغیر رائیڈ درج ہو جاتی ہے۔ جب آپ رائیڈ نہیں کر رہے ہوتے تو دن میں تقریباً 3–5% بیٹری لیتا ہے۔';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'لوکیشن سروسز آن کریں تاکہ ThrottleIQ رائیڈ کا پتا لگا سکے۔';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'رائیڈ کا پتا لگانے کے لیے لوکیشن کی اجازت ضروری ہے۔ سیٹنگز پر ٹیپ کریں، Location کھولیں، \"Always\" چنیں (Android: \"Allow all the time\")، پھر واپس آ کر اسے دوبارہ آن کریں۔';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'رائیڈ کا پتا لگانے کے لیے ThrottleIQ کو بیک گراؤنڈ لوکیشن چاہیے۔ سیٹنگز پر ٹیپ کریں، Location کھولیں، \"Always\" چنیں (Android: \"Allow all the time\")، پھر واپس آ کر اسے دوبارہ آن کریں۔';

  @override
  String get autoTrackingStartFailedMessage =>
      'اس فون پر بیک گراؤنڈ ٹریکنگ شروع نہیں ہو سکی۔';

  @override
  String get bikeConfirmationTitle => 'یہ کون سی بائیک تھی؟';

  @override
  String get bikeConfirmationBody =>
      'ہم نے اس رائیڈ کا خود پتا لگایا اور اسے آپ کی ایکٹو بائیک میں درج کر دیا۔ تصدیق کر دیں تاکہ سروس کے ریمائنڈر درست رہیں۔';

  @override
  String get bikeConfirmationUpdatedMessage => 'رائیڈ اپ ڈیٹ ہو گئی۔';

  @override
  String get notAMotorcycleRideAction => 'یہ بائیک کی رائیڈ نہیں';

  @override
  String get notAMotorcycleRideConfirmTitle => 'بائیک کی رائیڈ نہیں تھی؟';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'اس سے رائیڈ ڈیلیٹ ہو جائے گی اور اس کا فاصلہ بائیک سے نکال دیا جائے گا تاکہ سروس کے ریمائنڈر درست رہیں۔ اگر اس کی کوئی شیئر شدہ پوسٹ ہے تو وہ بھی ہٹ جائے گی۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String loggedToBikeLabel(String bikeName) {
    return '$bikeName میں درج';
  }

  @override
  String get changeBikeSheetTitle => 'بائیک بدلیں';

  @override
  String get rideModeSoloLabel => 'اکیلے';

  @override
  String get rideModeGroupLabel => 'گروپ';

  @override
  String get rideModeInviteFriendsAction => 'دوستوں کو بلائیں';

  @override
  String get rideModeJoinByCodeAction => 'کوڈ سے شامل ہوں';

  @override
  String get joinRideByCodeTitle => 'رائیڈ میں شامل ہوں';

  @override
  String get joinRideByCodeSubtitle =>
      '6 حروف کا وہ کوڈ لکھیں جو رائیڈ بنانے والے نے آپ کو بھیجا ہے۔';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'شامل ہوں';

  @override
  String get joinRideCodeInvalidFormat => 'یہ کوڈ درست نہیں لگتا۔';

  @override
  String get joinRideGenericError =>
      'اس رائیڈ میں شامل نہیں ہو سکے۔ کوڈ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get shareRideCodeButtonTooltip => 'رائیڈ کوڈ شیئر کریں';

  @override
  String get shareRideCodeTitle => 'اس رائیڈ کا کوڈ شیئر کریں';

  @override
  String get shareRideCodeSubtitle =>
      'جب تک رائیڈ چل رہی ہے، اس کوڈ سے کوئی بھی شامل ہو سکتا ہے۔';

  @override
  String get shareRideCodeCopyAction => 'کوڈ کاپی کریں';

  @override
  String get shareRideCodeShareAction => 'شیئر کریں';

  @override
  String get shareRideCodeCopied => 'کوڈ کاپی ہو گیا';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'میری ThrottleIQ رائیڈ \"$rideName\" میں شامل ہوں۔ کوڈ $code ڈالیں اور ساتھ آ جائیں!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'ابتدائی مدد دینے والوں کے لیے اسکین ہونے والا میڈیکل کارڈ';

  @override
  String get safeQrIntro =>
      'اسے کوئی بھی فون کے کیمرے سے اسکین کر سکتا ہے۔ انہیں کسی ایپ یا اکاؤنٹ کی ضرورت نہیں۔ وہ باتیں لکھیں جو آپ چاہتے ہیں کہ ابتدائی مدد دینے والے یا ٹریفک پولیس کو معلوم ہوں۔';

  @override
  String get safeQrEmptyStateHint =>
      'اپنا کارڈ بنانے کے لیے نیچے بلڈ گروپ لکھیں';

  @override
  String get safeQrMedicalInfoSection => 'میڈیکل معلومات';

  @override
  String get safeQrBloodGroupField => 'بلڈ گروپ';

  @override
  String get safeQrBloodGroupHint => 'مثلاً O+';

  @override
  String get safeQrAllergiesField => 'الرجی';

  @override
  String get safeQrConditionsField => 'بیماریاں';

  @override
  String get safeQrMedicationsField => 'موجودہ دوائیں';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (آپ کا پہلا ایمرجنسی کانٹیکٹ) خود بخود شامل ہے۔';
  }

  @override
  String get safeQrNoContactNote =>
      'اوپر ایمرجنسی کانٹیکٹ شامل کریں، وہ خود اس کارڈ پر آ جائے گا۔';

  @override
  String get safeQrSaveAction => 'محفوظ کریں';

  @override
  String get safeQrSavedMessage => 'SafeQR معلومات محفوظ ہو گئیں۔';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'یہ آپ کے اکاؤنٹ میں پرائیویٹ طور پر محفوظ ہوتا ہے، اس لیے ایپ دوبارہ انسٹال کرنے یا نئے فون پر واپس آ جاتا ہے۔ جب تک کوئی QR اسکین نہ کرے، اسے صرف آپ دیکھ سکتے ہیں۔';

  @override
  String get safeQrShareImageAction => 'QR تصویر محفوظ یا شیئر کریں';

  @override
  String get myQrTitle => 'میرا QR کوڈ';

  @override
  String get myQrIntro =>
      'جو رائیڈر یہ کوڈ اسکین کرے گا، آپ کو فالو کر لے گا۔ یہ ThrottleIQ کے اسکینر یا کسی بھی فون کے کیمرے سے چلتا ہے۔';

  @override
  String get myQrShareAction => 'شیئر کریں';

  @override
  String get myQrSaveAction => 'تصویر محفوظ کریں';

  @override
  String myQrShareText(String link) {
    return 'ThrottleIQ پر مجھے فالو کریں: $link';
  }

  @override
  String get myQrSaved => 'QR کوڈ آپ کی تصویروں میں محفوظ ہو گیا۔';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ آپ کی تصویروں میں محفوظ نہیں کر سکتا۔ سیٹنگز میں تصویروں کی اجازت دیں۔';

  @override
  String get myQrImageFailed => 'آپ کے QR کوڈ کی تصویر نہیں بن سکی۔';

  @override
  String get scanQrAction => 'QR اسکین کریں';

  @override
  String get scanQrTitle => 'رائیڈر کا QR اسکین کریں';

  @override
  String get scanQrHint =>
      'فالو کرنے کے لیے کیمرہ دوسرے رائیڈر کے ThrottleIQ QR کوڈ پر رکھیں۔';

  @override
  String get scanQrTorch => 'ٹارچ';

  @override
  String get scanQrCameraDenied =>
      'کیمرے کی اجازت بند ہے۔ QR کوڈ اسکین کرنے کے لیے سیٹنگز میں اجازت دیں۔';

  @override
  String get scanQrCameraError => 'کیمرہ نہیں چل سکا۔';

  @override
  String followLinkFollowed(String name) {
    return 'اب آپ $name کو فالو کر رہے ہیں۔';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'آپ پہلے سے $name کو فالو کرتے ہیں۔';
  }

  @override
  String get followLinkSelf => 'یہ تو آپ کا اپنا QR کوڈ ہے۔';

  @override
  String get followLinkInvalid => 'یہ ThrottleIQ رائیڈر کا کوڈ نہیں ہے۔';

  @override
  String get followLinkSignInFirst =>
      'اس رائیڈر کو فالو کرنے کے لیے سائن اِن کریں۔';

  @override
  String get followLinkFailed =>
      'اس رائیڈر کو فالو نہیں کر سکے۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get safeQrShareImageFailed => 'QR تصویر نہیں بن سکی۔';

  @override
  String get weatherUnavailableTooltip =>
      'اس رائیڈ کے لیے موسم کا ڈیٹا دستیاب نہیں';

  @override
  String get weatherUnavailableLabel => 'موسم دستیاب نہیں';

  @override
  String get overspeedSettingTitle => 'اوور اسپیڈ وارننگ کی حد';

  @override
  String get overspeedSettingSubtitle =>
      'اس سے زیادہ اسپیڈ پر وائبریشن اور اسکرین الرٹ';

  @override
  String get alertFlashSettingTitle => 'الرٹ پر نقشہ فلیش کریں';

  @override
  String get alertFlashSettingSubtitle =>
      'سخت بریک، اوور اسپیڈ اور تھکاوٹ پر رائیڈ اسکرین کا رنگ بدلتا ہے';

  @override
  String get iosAutoTrackingAdvisory =>
      'iOS پر رائیڈ کا پتا بغیر رکاوٹ لگتا رہے، اس کے لیے ThrottleIQ کو ایپ سوئچر سے زبردستی بند نہ کریں، بیک گراؤنڈ میں چلنے دیں۔';

  @override
  String get recentDetectionsTitle => 'آٹو ڈیٹیکشن ہسٹری';

  @override
  String get recentDetectionsSubtitle =>
      'حالیہ سفر دیکھیں جو آٹو ٹریکنگ نے ریکارڈ یا رد کیے';

  @override
  String get recentDetectionsEmpty => 'ابھی کوئی حالیہ آٹو ڈیٹیکشن نہیں۔';

  @override
  String get rejectionTooShort => 'سفر کا فاصلہ بہت کم تھا';

  @override
  String get rejectionTooSlow => 'اسپیڈ اتنی کم تھی کہ اسے رائیڈ نہیں مانا گیا';

  @override
  String get rejectionTooFewFixes => 'GPS پوائنٹس کافی نہیں ملے';

  @override
  String get rejectionNoMovement => 'گاڑی کی کوئی حرکت نہیں ملی';

  @override
  String get rideAlertHardBraking => 'بریک نرمی سے لگائیں';

  @override
  String get rideAlertRapidAccel => 'ریس آرام سے دیں';

  @override
  String get rideAlertOverspeed => 'اسپیڈ کا خیال رکھیں';

  @override
  String get rideAlertFatigue => 'تھوڑا وقفہ لے لیں';

  @override
  String get liveShareAgainAction => 'لنک دوبارہ شیئر کریں';

  @override
  String get liveShareStopAction => 'ابھی شیئرنگ بند کریں';

  @override
  String get liveShareStopDescription =>
      'لنک کام کرنا بند کر دے گا۔ آپ کی رائیڈ ریکارڈ ہوتی رہے گی۔';

  @override
  String get email => 'ای میل';

  @override
  String get emailRequired => 'ای میل ضروری ہے';

  @override
  String get invalidEmail => 'ای میل درست نہیں';

  @override
  String get password => 'پاس ورڈ';

  @override
  String get showPassword => 'پاس ورڈ دکھائیں';

  @override
  String get passwordTooShort => 'پاس ورڈ بہت چھوٹا ہے';

  @override
  String get signIn => 'سائن اِن';

  @override
  String get orDivider => 'یا';

  @override
  String get continueWithGoogle => 'Google سے جاری رکھیں';

  @override
  String get noAccountPrompt => 'اکاؤنٹ نہیں ہے؟ ';

  @override
  String get signUp => 'سائن اپ';

  @override
  String get welcomeBack => 'خوش آمدید';

  @override
  String get signInSubtitle => 'رائیڈز ٹریک کرتے رہنے کے لیے سائن اِن کریں';

  @override
  String get startRide => 'رائیڈ شروع کریں';

  @override
  String get autoTracking => 'آٹو ٹریکنگ';

  @override
  String get maintenance => 'مینٹیننس';

  @override
  String get thatUsernameTakenTry =>
      'یہ یوزر نیم لیا جا چکا ہے۔ کوئی اور آزمائیں۔';

  @override
  String errorWithDetail(Object e) {
    return 'خرابی: $e';
  }

  @override
  String get whatShouldWeCall => 'ہم آپ کو کس نام سے بلائیں؟';

  @override
  String get addFirstBike => 'اپنی پہلی بائیک شامل کریں';

  @override
  String get nameHandleSoCommunity =>
      'آپ کا نام اور @handle، تاکہ کمیونٹی آپ کو ڈھونڈ سکے۔';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ ہر بائیک کی رائیڈز اور مینٹیننس الگ رکھتا ہے۔';

  @override
  String get continueAction => 'جاری رکھیں ←';

  @override
  String get addBikeTakeTour => 'بائیک شامل کریں اور ٹور دیکھیں';

  @override
  String get backArrow => '→ واپس';

  @override
  String get skipNow => 'فی الحال چھوڑیں';

  @override
  String get fullName => 'پورا نام *';

  @override
  String get eGRahimHossain => 'مثلاً احمد علی';

  @override
  String get nameRequired => 'نام ضروری ہے';

  @override
  String get username => 'یوزر نیم *';

  @override
  String get lettersNumbersUnderscore3 =>
      'انگلش حروف، نمبر، انڈر اسکور · 3–20 حروف';

  @override
  String get n320CharactersLetters => '3-20 حروف: انگلش حروف، نمبر، انڈر اسکور';

  @override
  String get brand => 'برانڈ *';

  @override
  String get model => 'ماڈل *';

  @override
  String get year => 'سال';

  @override
  String get engineCc => 'انجن CC';

  @override
  String get exitDemo => 'ڈیمو بند کریں';

  @override
  String get yourInfo => 'آپ کی معلومات';

  @override
  String get yourBike => 'آپ کی بائیک';

  @override
  String get featureTour => 'فیچر ٹور';

  @override
  String get createAccount => 'اکاؤنٹ بنائیں';

  @override
  String get back => 'واپس';

  @override
  String get joinThrottleiq => 'ThrottleIQ جوائن کریں';

  @override
  String get trackEveryRideRemember =>
      'ہر رائیڈ ٹریک کریں، ہر کلومیٹر یاد رکھیں';

  @override
  String get n6Characters => '6 یا زیادہ حروف';

  @override
  String get min6Characters => 'کم از کم 6 حروف';

  @override
  String get confirmPassword => 'پاس ورڈ دوبارہ لکھیں';

  @override
  String get passwordsDoNotMatch => 'دونوں پاس ورڈ ایک جیسے نہیں';

  @override
  String get signUpWithGoogle => 'Google سے سائن اپ کریں';

  @override
  String get alreadyHaveAccount => 'پہلے سے اکاؤنٹ ہے؟ ';

  @override
  String get rideSmarterTrackDeeper =>
      'سمجھداری سے چلائیں۔ ہر تفصیل ٹریک کریں۔';

  @override
  String get skipTour => 'ٹور چھوڑیں';

  @override
  String get addBike => 'بائیک شامل کریں';

  @override
  String get active => 'ایکٹو';

  @override
  String get distance => 'فاصلہ';

  @override
  String get directions => 'راستہ';

  @override
  String get backTour => 'ٹور پر واپس';

  @override
  String get next => 'اگلا ←';

  @override
  String get closeGuide => 'گائیڈ بند کریں';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ لائیو رائیڈ';

  @override
  String get liveSharingStopped => 'لائیو شیئرنگ بند ہو گئی';

  @override
  String get discardThisRide => 'یہ رائیڈ ڈیلیٹ کریں؟';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$duration میں طے کیا ہوا $distance ڈیلیٹ ہو جائے گا۔ یہ رائیڈ آپ کی ہسٹری میں محفوظ نہیں ہوگی اور واپس نہیں آ سکے گی۔';
  }

  @override
  String get keepRecording => 'ریکارڈنگ جاری رکھیں';

  @override
  String get discard => 'ڈیلیٹ کریں';

  @override
  String get liveSharing => 'لائیو شیئرنگ آن ہے';

  @override
  String get turnShareLiveLocation => 'لائیو لوکیشن آن کریں اور شیئر کریں';

  @override
  String get distanceLabel => 'فاصلہ';

  @override
  String get avgSpeed => 'اوسط اسپیڈ';

  @override
  String get confidence => 'یقین';

  @override
  String get resume => 'جاری رکھیں';

  @override
  String get pause => 'روکیں';

  @override
  String get endRide => 'رائیڈ ختم کریں';

  @override
  String get discardRide => 'رائیڈ ڈیلیٹ کریں';

  @override
  String get rideKeptFromLast => 'پچھلی بار کی رائیڈ موجود ہے';

  @override
  String get resumeCarryDiscardIt =>
      'آگے بڑھنے کے لیے جاری رکھیں، یا نئی شروع کرنے کے لیے ڈیلیٹ کریں۔';

  @override
  String get crashDetected => 'حادثے کا پتا چلا';

  @override
  String get okEmergencyContactsWill =>
      'کیا آپ ٹھیک ہیں؟ اگر آپ نے ٹائمر ختم ہونے سے پہلے جواب نہ دیا تو رائیڈ ممکنہ حادثے کے طور پر محفوظ ہو جائے گی۔ ThrottleIQ آپ کی طرف سے کسی سے رابطہ نہیں کرتا۔';

  @override
  String get seconds => 'سیکنڈ';

  @override
  String get imOk => 'میں ٹھیک ہوں';

  @override
  String get brakeCaps => 'بریک';

  @override
  String get accelCaps => 'ریس';

  @override
  String get turnOnLocation => 'لوکیشن آن کریں';

  @override
  String get openAppSettings => 'ایپ سیٹنگز کھولیں';

  @override
  String get reportProblem => 'مسئلہ رپورٹ کریں';

  @override
  String get noBikeYet => 'ابھی کوئی بائیک نہیں';

  @override
  String get addBikeRideThrottleiq =>
      'جو بائیک آپ چلاتے ہیں اسے شامل کریں، پھر ThrottleIQ اسے ٹریک کرنا شروع کر دے گا۔';

  @override
  String get addABike => 'بائیک شامل کریں';

  @override
  String get backgroundLocation => 'بیک گراؤنڈ لوکیشن';

  @override
  String get backgroundLocationRationale =>
      '\"رائیڈ کا خود پتا لگائیں\" آن ہو تو ThrottleIQ آپ کی رائیڈز کا پتا لگانے اور انہیں ریکارڈ کرنے کے لیے آپ کی لوکیشن لیتا ہے، چاہے ایپ بند ہو یا استعمال میں نہ ہو۔ یہ پہلے حرکت دیکھتا ہے اور GPS صرف تب آن کرتا ہے جب آپ گاڑی میں چل رہے ہوں۔ اگلی اسکرین پر \"Allow all the time\" لوکیشن کی اجازت مانگی جائے گی۔ آپ اسے کسی بھی وقت سیٹنگز میں بند کر سکتے ہیں۔';

  @override
  String get notNow => 'ابھی نہیں';

  @override
  String get continueLabel => 'جاری رکھیں';

  @override
  String get turnOnCaps => 'آن کریں';

  @override
  String get settingsCaps => 'سیٹنگز';

  @override
  String get close => 'بند کریں';

  @override
  String get fetchingRoute => 'روٹ لایا جا رہا ہے…';

  @override
  String get routeNotAvailable => 'روٹ دستیاب نہیں';

  @override
  String get zoomIn => 'زوم اِن';

  @override
  String get zoomOut => 'زوم آؤٹ';

  @override
  String get recenterRoute => 'روٹ بیچ میں لائیں';

  @override
  String get fullscreenMap => 'فل اسکرین نقشہ';

  @override
  String get rideRecorded => 'رائیڈ ریکارڈ ہو گئی';

  @override
  String get unknownDate => 'تاریخ معلوم نہیں';

  @override
  String get savedCaps => 'محفوظ';

  @override
  String get discardedCaps => 'رد';

  @override
  String get briefTripNotClassified => 'چھوٹا سفر، رائیڈ نہیں مانا گیا';

  @override
  String get activeHours => 'ایکٹو اوقات';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'صرف $startMinutes اور $endMinutes کے بیچ رائیڈز پر نظر رکھی جا رہی ہے۔';
  }

  @override
  String get watchingRidesAllDay => 'سارا دن رائیڈز پر نظر رکھی جا رہی ہے۔';

  @override
  String get fromLabel => 'شروع';

  @override
  String get untilLabel => 'ختم';

  @override
  String get startTimeMustBe =>
      'شروع کا وقت ختم ہونے کے وقت سے پہلے ہونا چاہیے۔';

  @override
  String get endRideQuestion => 'رائیڈ ختم کریں؟';

  @override
  String get rideWillBeSaved => 'آپ کی رائیڈ محفوظ ہو جائے گی۔';

  @override
  String get shareRideAfterSaving => 'محفوظ ہونے کے بعد رائیڈ شیئر کریں';

  @override
  String get keepRiding => 'رائیڈ جاری رکھیں';

  @override
  String endRideCutIdle(String time) {
    return '$time پر ختم کریں، جب بائیک رکی تھی';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'بائیک سے اترنے کے بعد کے آخری $minutes منٹ شامل نہیں ہوں گے۔';
  }

  @override
  String get endRidePressHold => 'رائیڈ ختم کریں۔ دبا کر رکھیں۔';

  @override
  String get keepHolding => 'دبائے رکھیں…';

  @override
  String get holdEndRide => 'رائیڈ ختم کرنے کے لیے دبا کر رکھیں';

  @override
  String get startRidePressHold => 'رائیڈ شروع کریں۔ دبا کر رکھیں۔';

  @override
  String get goCaps => 'چلیں';

  @override
  String get holdCaps => 'دبائے رکھیں';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ بیک گراؤنڈ میں آپ کی رائیڈ ریکارڈ کر رہا ہے';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ کو رائیڈ کا پتا چلا ہے اور وہ اسے ریکارڈ کر رہا ہے';

  @override
  String get rideRecordingActive => 'رائیڈ ریکارڈ ہو رہی ہے';

  @override
  String get rideDetected => 'رائیڈ کا پتا چلا';

  @override
  String get recordingLocationOff =>
      'لوکیشن بند ہے۔ رائیڈ شروع کرنے کے لیے لوکیشن سروسز آن کریں۔';

  @override
  String get recordingPermissionDenied =>
      'رائیڈ ٹریک کرنے کے لیے ThrottleIQ کو لوکیشن کی اجازت چاہیے۔ سیٹنگز میں اجازت دیں۔';

  @override
  String get addBikeBeforeRecording =>
      'رائیڈ ریکارڈ کرنے سے پہلے بائیک شامل کریں۔';

  @override
  String get recordingStartFailed =>
      'رائیڈ شروع نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get aRider => 'ایک رائیڈر';

  @override
  String get followUnnamedRider => 'اس رائیڈر';

  @override
  String livePositionsUnavailable(Object e) {
    return 'لائیو پوزیشن دستیاب نہیں: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'لوکیشن کی اجازت بند ہے، اس لیے گروپ آپ کو نہیں دیکھ سکتا۔ آپ پھر بھی انہیں دیکھ سکتے ہیں۔';

  @override
  String locationUnavailable(Object e) {
    return 'لوکیشن دستیاب نہیں: $e';
  }

  @override
  String get leaveGroupRide => 'گروپ رائیڈ چھوڑ دیں؟';

  @override
  String get othersStopSeeingPosition =>
      'باقی لوگوں کو آپ کی پوزیشن نظر آنا بند ہو جائے گی۔ آپ کی اپنی رائیڈ ریکارڈ ہوتی رہے گی۔ اسے رائیڈ اسکرین سے ختم کریں۔';

  @override
  String get stay => 'گروپ میں رہیں';

  @override
  String get leave => 'چھوڑیں';

  @override
  String couldntLeave(Object e) {
    return 'گروپ نہیں چھوڑ سکے: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'مائیک کی اجازت بند ہے۔ آپ پھر بھی گروپ کو سن سکتے ہیں۔';

  @override
  String couldntStartRecording(Object e) {
    return 'ریکارڈنگ شروع نہیں ہو سکی: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'وائس نوٹ نہیں بھیجا جا سکا: $e';
  }

  @override
  String get groupRide => 'گروپ رائیڈ';

  @override
  String get thisGroupRideNo => 'یہ گروپ رائیڈ اب موجود نہیں۔';

  @override
  String get recordingReleaseSend => 'ریکارڈنگ جاری ہے، بھیجنے کے لیے چھوڑیں';

  @override
  String playing(Object note) {
    return '$note چل رہا ہے…';
  }

  @override
  String get holdTalk => 'بولنے کے لیے دبائے رکھیں';

  @override
  String get unmuteVoiceNotes => 'وائس نوٹس کی آواز کھولیں';

  @override
  String get muteVoiceNotes => 'وائس نوٹس کی آواز بند کریں';

  @override
  String get nobodyThisRideYet => 'ابھی اس رائیڈ پر کوئی نہیں۔';

  @override
  String ridingJoined(Object joinedCount) {
    return 'رائیڈ پر: $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'بلائے گئے: $pendingCount کا انتظار';
  }

  @override
  String get hasntJoinedYet => 'ابھی شامل نہیں ہوئے';

  @override
  String get groupRideNoPosition => 'ابھی پوزیشن نہیں ملی';

  @override
  String get groupRidePositionAgeUnknown => 'پوزیشن کا وقت معلوم نہیں';

  @override
  String groupRideLastSeen(String ago) {
    return '$ago دیکھے گئے';
  }

  @override
  String get groupRideShowEveryone => 'نقشے پر سب کو دکھائیں';

  @override
  String you(Object userName) {
    return '$userName (آپ)';
  }

  @override
  String get waitingFirstPosition => 'پہلی پوزیشن کا انتظار ہے…';

  @override
  String get deleteSharedRide => 'شیئر شدہ رائیڈ ڈیلیٹ کریں؟';

  @override
  String get thisRemovesItFrom =>
      'یہ سب کی فیڈ سے ہٹ جائے گی۔ آپ کے فون کی رائیڈ ہسٹری پر کوئی اثر نہیں پڑے گا۔';

  @override
  String get sharedRideDeleteFailed =>
      'شیئر شدہ رائیڈ ڈیلیٹ نہیں ہو سکی۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get sharedPostNotRemoved =>
      'رائیڈ ڈیلیٹ ہو گئی، لیکن اس کی شیئر شدہ پوسٹ نہیں ہٹ سکی۔ آن لائن ہونے پر اسے \"میری شیئر شدہ رائیڈز\" سے ڈیلیٹ کریں۔';

  @override
  String get delete => 'ڈیلیٹ کریں';

  @override
  String get mySharedRides => 'میری شیئر شدہ رائیڈز';

  @override
  String get haventSharedAnyRides => 'آپ نے ابھی کوئی رائیڈ شیئر نہیں کی';

  @override
  String get pinToProfile => 'پروفائل پر پن کریں';

  @override
  String get unpinFromProfile => 'پروفائل سے پن ہٹائیں';

  @override
  String get pinnedRidesHeading => 'پن کی ہوئی';

  @override
  String get longestRideStat => 'سب سے لمبی رائیڈ';

  @override
  String get dayStreakStat => 'دن کی اسٹریک';

  @override
  String pinLimitReached(int count) {
    return 'آپ زیادہ سے زیادہ $count رائیڈز پن کر سکتے ہیں';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'پن اپ ڈیٹ نہیں ہو سکے: $error';
  }

  @override
  String get sharedRidesHeading => 'شیئر شدہ رائیڈز';

  @override
  String get noSharedRidesYet => 'ابھی کوئی شیئر شدہ رائیڈ نہیں';

  @override
  String get notifications => 'نوٹیفکیشنز';

  @override
  String get noNotificationsYet => 'ابھی کوئی نوٹیفکیشن نہیں';

  @override
  String couldntJoinRide(Object e) {
    return 'رائیڈ میں شامل نہیں ہو سکے: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · شامل ہونے کے لیے ٹیپ کریں';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · دیکھنے کے لیے ٹیپ کریں';
  }

  @override
  String get anyoneThrottleiq => 'ThrottleIQ پر کوئی بھی';

  @override
  String get peopleWhoFollow =>
      'وہ لوگ بھی شامل ہیں جو بعد میں آپ کو فالو کریں۔ فالو کرنے کے لیے آپ کی منظوری ضروری نہیں۔';

  @override
  String get routeEndsHiddenNote =>
      'نقشہ آپ کی رائیڈ کے آغاز اور اختتام کے آس پاس کا علاقہ چھپا دیتا ہے، لیکن چھپا ہوا علاقہ اندازاً ہے، بالکل ٹھیک حد نہیں۔';

  @override
  String get ridersFollowEachOther =>
      'جو رائیڈرز اور آپ ایک دوسرے کو فالو کرتے ہیں';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'آپ زیادہ سے زیادہ $maxRidePhotos تصویریں لگا سکتے ہیں۔ نئی لگانے کے لیے ایک ہٹائیں۔';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'ہر رائیڈ پر صرف $maxRidePhotos تصویریں۔ پہلی $remaining رکھی گئی ہیں۔';
  }

  @override
  String get rideShared => 'رائیڈ شیئر ہو گئی';

  @override
  String get savedWellPostIt =>
      'محفوظ ہو گئی۔ آپ آن لائن ہوں گے تو پوسٹ کر دیں گے';

  @override
  String failedShareRide(Object e) {
    return 'رائیڈ شیئر نہیں ہو سکی: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'رائیڈ یا بائیک کی زیادہ سے زیادہ $maxRidePhotos تصویریں لگائیں';
  }

  @override
  String get shareRide => 'رائیڈ شیئر کریں';

  @override
  String get saySomethingAboutThis => 'اس رائیڈ کے بارے میں کچھ لکھیں';

  @override
  String get sharePreviewLabel => 'ایسی نظر آئے گی';

  @override
  String get photosOptional => 'تصویریں (اختیاری)';

  @override
  String get whoCanSeeThis => 'اسے کون دیکھ سکتا ہے';

  @override
  String get saveAsRoute => 'بطور روٹ محفوظ کریں';

  @override
  String get routeSavedMyRoutes => 'روٹ \"میرے روٹس\" میں محفوظ ہو گیا!';

  @override
  String failedPostComment(Object e) {
    return 'کمنٹ پوسٹ نہیں ہو سکا: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'ووٹ نہیں ہو سکا: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'روٹ محفوظ نہیں ہو سکا: $e';
  }

  @override
  String get rideDetails => 'رائیڈ کی تفصیل';

  @override
  String get rideNotFoundRemoved => 'رائیڈ نہیں ملی یا ہٹا دی گئی';

  @override
  String get reportRide => 'رائیڈ رپورٹ کریں';

  @override
  String get noGpsTrackAvailable => 'اس رائیڈ کا GPS ٹریک دستیاب نہیں';

  @override
  String get speedPerformanceDetails => 'اسپیڈ اور پرفارمنس کی تفصیل';

  @override
  String get maxSpeed => 'ٹاپ اسپیڈ';

  @override
  String get duration => 'دورانیہ';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount ٹریک پوائنٹس',
      one: '1 ٹریک پوائنٹ',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'آغاز: ';

  @override
  String get finishColon => 'اختتام: ';

  @override
  String get ridePhotos => 'رائیڈ کی تصویریں';

  @override
  String get upvote => 'اپ ووٹ';

  @override
  String get downvote => 'ڈاؤن ووٹ';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments کمنٹس',
      one: '1 کمنٹ',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'ابھی کوئی کمنٹ نہیں۔ پہلا کمنٹ آپ کریں!';

  @override
  String get addComment => 'کمنٹ لکھیں...';

  @override
  String get send => 'بھیجیں';

  @override
  String get searchRidersForums => 'رائیڈرز اور فورمز تلاش کریں';

  @override
  String get messages => 'میسجز';

  @override
  String get feed => 'فیڈ';

  @override
  String get forums => 'فورمز';

  @override
  String get peopleTabLabel => 'لوگ';

  @override
  String get ridingNowSectionTitle => 'ابھی رائیڈ پر';

  @override
  String get searchRidersHint => 'نام یا @username سے رائیڈر تلاش کریں';

  @override
  String get notFollowingAnyoneYet =>
      'آپ ابھی کسی کو فالو نہیں کرتے۔ رائیڈرز ڈھونڈنے کے لیے اوپر تلاش کریں۔';

  @override
  String nothingFoundTryUsername(Object query) {
    return '\"$query\" کے لیے کچھ نہیں ملا۔\nنام، @username، ای میل یا فورم کا نام آزمائیں۔';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'رائیڈرز تلاش نہیں ہو سکے: $error';
  }

  @override
  String get noRidersMatchThat => 'ایسا کوئی رائیڈر نہیں ملا۔';

  @override
  String couldntSearchForums(Object error) {
    return 'فورمز تلاش نہیں ہو سکے: $error';
  }

  @override
  String get noForumsMatchThat => 'ایسا کوئی فورم نہیں ملا۔';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount فالوورز',
      one: '1 فالوور',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount پوسٹس',
      one: '1 پوسٹ',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'آپ کے رائیڈرز کی طرف سے ابھی کچھ نہیں';

  @override
  String get noRidesYet => 'ابھی کوئی رائیڈ نہیں';

  @override
  String get searchRidersAboveFollow =>
      'اوپر رائیڈرز تلاش کریں اور انہیں فالو کریں، ان کی رائیڈز یہاں آئیں گی۔';

  @override
  String get shareRideFromIts =>
      'شروعات کے لیے کسی رائیڈ کی سمری اسکرین سے اسے شیئر کریں۔';

  @override
  String get tryAgain => 'دوبارہ کوشش';

  @override
  String get youreAllCaughtUp => 'آپ نے سب دیکھ لیا';

  @override
  String get details => 'تفصیل';

  @override
  String get noCommentsYet => 'ابھی کوئی کمنٹ نہیں';

  @override
  String get following => 'فالوونگ';

  @override
  String get follow => 'فالو کریں';

  @override
  String get rideWithFriends => 'دوستوں کے ساتھ رائیڈ';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends منتخب';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return '$minGroupRideFriends–$maxGroupRideFriends رائیڈرز چنیں۔ آپ کی رائیڈ فوراً ریکارڈ ہونے لگے گی؛ وہ اپنے نوٹیفکیشن سے شامل ہوں گے۔';
  }

  @override
  String get usernameEmail => 'نام، @username یا ای میل';

  @override
  String get startGroupRide => 'گروپ رائیڈ شروع کریں';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return '$selectedCount کے ساتھ گروپ رائیڈ شروع کریں';
  }

  @override
  String get searchByUsernameEmail => 'نام، @username یا ای میل سے تلاش کریں';

  @override
  String get noRidersFound => 'کوئی رائیڈر نہیں ملا';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName کی گروپ رائیڈ';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'گروپ رائیڈ شروع نہیں ہو سکی: $e';
  }

  @override
  String get signCreateForum => 'فورم بنانے کے لیے سائن اِن کریں۔';

  @override
  String couldNotCreateForum(Object e) {
    return 'فورم نہیں بن سکا: $e';
  }

  @override
  String get createForum => 'فورم بنائیں';

  @override
  String get eGSundayBreakfast => 'مثلاً اتوار ناشتہ رائیڈز';

  @override
  String get descriptionOptional => 'تفصیل (اختیاری)';

  @override
  String get whatsThisForumAbout => 'یہ فورم کس بارے میں ہے؟';

  @override
  String get youllBeAbleModerate =>
      'آپ یہاں پوسٹس کی نگرانی کر سکیں گے اور دوسرے رائیڈرز کو منتظم بنا سکیں گے۔';

  @override
  String get create => 'بنائیں';

  @override
  String failedPostReply(Object e) {
    return 'جواب پوسٹ نہیں ہو سکا: $e';
  }

  @override
  String get post => 'پوسٹ';

  @override
  String get postNotFound => 'پوسٹ نہیں ملی';

  @override
  String get noRepliesYetBe => 'ابھی کوئی جواب نہیں۔ سب سے پہلے آپ مدد کریں۔';

  @override
  String get writeReply => 'جواب لکھیں...';

  @override
  String get forum => 'فورم';

  @override
  String get unfollow => 'اَن فالو کریں';

  @override
  String get manageMaintainers => 'منتظمین سنبھالیں';

  @override
  String get newPost => 'نئی پوسٹ';

  @override
  String get noPostsYet => 'ابھی کوئی پوسٹ نہیں';

  @override
  String get beFirstAskQuestion =>
      'سب سے پہلے آپ سوال پوچھیں یا کچھ شیئر کریں۔';

  @override
  String get title => 'عنوان';

  @override
  String get titleRequired => 'عنوان ضروری ہے';

  @override
  String get whatsGoing => 'کیا چل رہا ہے؟';

  @override
  String get saySomethingBeforePosting => 'پوسٹ کرنے سے پہلے کچھ لکھیں';

  @override
  String get couldntRecordVoteCheck =>
      'آپ کا ووٹ درج نہیں ہو سکا۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get deletePostQuestion => 'پوسٹ ڈیلیٹ کریں؟';

  @override
  String get thisRemovesPostIts =>
      'اس سے پوسٹ اور اس کے جواب فورم سے ہٹ جائیں گے۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String couldNotDelete(Object e) {
    return 'ڈیلیٹ نہیں ہو سکا: $e';
  }

  @override
  String get deletePost => 'پوسٹ ڈیلیٹ کریں';

  @override
  String get reportPost => 'پوسٹ رپورٹ کریں';

  @override
  String fromUser(Object displayName) {
    return '$displayName کی طرف سے';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'منتظمین اپ ڈیٹ نہیں ہو سکے: $e';
  }

  @override
  String get maintainers => 'منتظمین';

  @override
  String get maintainersCanDeletePosts =>
      'منتظمین اس فورم میں پوسٹس اور جواب ڈیلیٹ کر سکتے ہیں۔';

  @override
  String get noMaintainersYet => 'ابھی کوئی منتظم نہیں۔';

  @override
  String get remove => 'ہٹائیں';

  @override
  String get addByRiderUid => 'رائیڈر UID سے شامل کریں';

  @override
  String couldNotOpenForum(Object e) {
    return 'فورم نہیں کھل سکا: $e';
  }

  @override
  String get yourBikes => 'آپ کی بائیکس';

  @override
  String get addBikeGarageSee =>
      'اپنے گیراج میں بائیک شامل کریں، اس کا فورم یہاں نظر آئے گا۔';

  @override
  String get riderForums => 'رائیڈرز کے فورمز';

  @override
  String get noRiderMadeForums =>
      'ابھی رائیڈرز کا بنایا کوئی فورم نہیں۔ پہلا آپ بنائیں۔';

  @override
  String get findForum => 'فورم ڈھونڈیں';

  @override
  String get searchBrandEG => 'برانڈ تلاش کریں، مثلاً Yamaha';

  @override
  String get searchForums => 'فورمز تلاش کریں';

  @override
  String get brands => 'برانڈز';

  @override
  String get topics => 'موضوعات';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount پوسٹس',
      one: '1 پوسٹ',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount فالوورز',
      one: '1 فالوور',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'نوٹیفکیشن سیٹنگز';

  @override
  String get newMessage => 'نیا میسج';

  @override
  String get newMessageTitle => 'نیا میسج';

  @override
  String get noMessagesYet => 'ابھی کوئی میسج نہیں';

  @override
  String get startConversation => 'بات چیت شروع کریں';

  @override
  String get loading => 'لوڈ ہو رہا ہے...';

  @override
  String get sayHi => 'سلام کہیں!';

  @override
  String get searchRiderByUsername =>
      'نام، @username یا ای میل سے رائیڈر تلاش کریں...';

  @override
  String noRidersFoundFor(Object text) {
    return '\"$text\" کے لیے کوئی رائیڈر نہیں ملا';
  }

  @override
  String get retry => 'دوبارہ کوشش';

  @override
  String get chat => 'چیٹ';

  @override
  String get cantMessageThisRider => 'آپ اس رائیڈر کو میسج نہیں کر سکتے';

  @override
  String get deletedRider => 'ڈیلیٹ شدہ رائیڈر';

  @override
  String get chatPeerDeleted => 'اس رائیڈر نے اپنا اکاؤنٹ ڈیلیٹ کر دیا ہے';

  @override
  String get messageDeleted => 'میسج ڈیلیٹ ہو گیا';

  @override
  String get messageHint => 'میسج...';

  @override
  String get spamMisleading => 'اسپیم یا گمراہ کن';

  @override
  String get harassmentBullying => 'ہراسانی یا دھونس';

  @override
  String get hateSpeech => 'نفرت انگیز بات';

  @override
  String get inappropriateContent => 'نامناسب مواد';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'رپورٹ جمع ہو گئی۔ ہم جلد اسے دیکھیں گے۔';

  @override
  String failedSubmitReport(Object e) {
    return 'رپورٹ جمع نہیں ہو سکی: $e';
  }

  @override
  String get report => 'رپورٹ کریں';

  @override
  String get whyReportingThis => 'آپ اسے کیوں رپورٹ کر رہے ہیں؟';

  @override
  String get reportReviewPromise =>
      'ہر رپورٹ 24 گھنٹے کے اندر کوئی انسان پڑھتا ہے۔ جس رائیڈر کی آپ رپورٹ کریں، اسے آپ کا نام نہیں دکھایا جاتا۔';

  @override
  String get communityRules => 'کمیونٹی کے اصول';

  @override
  String get additionalDetailsOptional => 'مزید تفصیل (اختیاری)';

  @override
  String get submitReport => 'رپورٹ جمع کریں';

  @override
  String get audiencePublic => 'پبلک';

  @override
  String get audienceFollowers => 'فالوورز';

  @override
  String get audienceMutual => 'باہمی';

  @override
  String get selfHarm => 'خود کو نقصان پہنچانا';

  @override
  String get otherReason => 'کچھ اور';

  @override
  String followMyRideLive(String url) {
    return 'میری رائیڈ لائیو دیکھیں: $url';
  }

  @override
  String get logServiceTitle => 'سروس درج کریں';

  @override
  String get serviceType => 'سروس کی قسم';

  @override
  String get whatDidService => 'کس چیز کی سروس کروائی؟ *';

  @override
  String get eGRadiatorFlush => 'مثلاً ریڈی ایٹر فلش';

  @override
  String get nameService => 'سروس کا نام لکھیں';

  @override
  String get odometerKm => 'میٹر ریڈنگ (km) *';

  @override
  String get requiredField => 'ضروری ہے';

  @override
  String get invalidNumber => 'نمبر درست نہیں';

  @override
  String get odometerSyncFailed =>
      'میٹر ریڈنگ سنک نہیں ہو سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get visitSaveFailed => 'وزٹ محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get costOptional => 'خرچہ (اختیاری)';

  @override
  String get notesOptional => 'نوٹس (اختیاری)';

  @override
  String configuredSpec(Object specNote) {
    return 'سیٹ کی ہوئی اسپیک: $specNote';
  }

  @override
  String get eGOctane95 =>
      'مثلاً Octane 95، 12L ڈلوایا، گھر کے پاس والا پمپ...';

  @override
  String get eGUsedMotul => 'مثلاً Motul 10W40 ڈالا...';

  @override
  String insertSpec(Object specNote) {
    return 'اسپیک ڈالیں: $specNote';
  }

  @override
  String get saveServiceLog => 'سروس لاگ محفوظ کریں';

  @override
  String get yourMotorcycle => 'آپ کی بائیک';

  @override
  String get setupMaintenance => 'مینٹیننس سیٹ اپ';

  @override
  String get editTrackedChecks => 'ٹریک والے چیک بدلیں';

  @override
  String get skip => 'چھوڑیں';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return '$bikeName کا کیا کیا ٹریک کرنا چاہیں گے؟';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'وہ پرزے چنیں جن پر ThrottleIQ نظر رکھے۔ ہم میٹر ریڈنگ سے گھساؤ کا حساب لگائیں گے اور سروس کا وقت آنے سے پہلے آپ کو بتائیں گے۔';

  @override
  String get recommended => 'تجویز کردہ';

  @override
  String get selectAll => 'سب چنیں';

  @override
  String get clear => 'سب ہٹائیں';

  @override
  String trackChecks(Object enabledCount) {
    return '$enabledCount چیک ٹریک کریں';
  }

  @override
  String get savePreferences => 'ترجیحات محفوظ کریں';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$categoryItemsCount میں سے $activeInCategory ایکٹو';
  }

  @override
  String get noActiveBike => 'کوئی ایکٹو بائیک نہیں';

  @override
  String get addMotorcycleGarageTrack =>
      'مینٹیننس ٹریک کرنے کے لیے اپنے گیراج میں بائیک شامل کریں۔';

  @override
  String get syncOdo => 'میٹر سنک';

  @override
  String get customize => 'چیک چنیں';

  @override
  String get log => 'درج کریں';

  @override
  String get resetServiceLog => 'سروس لاگ ری سیٹ کریں';

  @override
  String get trackedChecks => 'ٹریک والے چیک';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount پر نظر';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'سب ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'توجہ ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'ٹھیک ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'ابھی کوئی چیک ٹریک نہیں ہو رہا۔ شروع کرنے کے لیے اوپر \"چیک چنیں\" پر ٹیپ کریں۔';

  @override
  String get noChecksMatchingThis => 'اس فلٹر میں کوئی چیک نہیں۔';

  @override
  String get serviceHistory => 'سروس ہسٹری';

  @override
  String total(Object totalCost) {
    return 'کل: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'ابھی کوئی سروس ریکارڈ درج نہیں۔';

  @override
  String get whenServiceBikeLog =>
      'جب بائیک کی سروس کروائیں تو یہاں درج کریں تاکہ وقفے ری سیٹ ہو جائیں۔';

  @override
  String get switchBike => 'بائیک بدلیں';

  @override
  String get switchAction => 'بدلیں';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'بہتر ہے کہ مینٹیننس فوراً کروا لیں';

  @override
  String get upcomingScheduledMaintenance => 'آنے والی طے شدہ مینٹیننس';

  @override
  String get allSystemsNominal => 'سب کچھ ٹھیک ہے';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'ٹریک ہونے والے تمام $total پرزے اچھی حالت میں ہیں';
  }

  @override
  String get dueSoonTitle => 'جلد کرنا ہے';

  @override
  String get whatWouldLikeMaintain => 'آپ کس چیز کا خیال رکھنا چاہیں گے؟';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'ہر کوئی سب کچھ ٹریک نہیں کرنا چاہتا۔ $displayName کے لیے جو چیزیں آپ کے لیے اہم ہیں وہ چنیں، یا ٹیپ کر کے وقفے بدلیں اور اسپیکس لکھیں (آئل کا برانڈ، ٹائر کی تاریخ/سائز):';
  }

  @override
  String get essentials4 => 'ضروری (4)';

  @override
  String get all8Items => 'تمام 8 آئٹمز';

  @override
  String get savingPreferences => 'ترجیحات محفوظ ہو رہی ہیں...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'ٹریکنگ شروع کریں ($enabledCount آئٹمز)';
  }

  @override
  String get seeAll20Checks => 'تمام 20+ چیک اور ایڈوانسڈ سیٹ اپ دیکھیں';

  @override
  String get dueSoon => 'جلد کرنا ہے';

  @override
  String intervalEvery(Object imperial) {
    return 'ہر $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'آخری بار: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'پہلے کی کوئی سروس درج نہیں';

  @override
  String get edit => 'ایڈٹ';

  @override
  String get deleteLog => 'لاگ ڈیلیٹ کریں';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'کیا آپ واقعی $displayLabel کا یہ ریکارڈ ڈیلیٹ کرنا چاہتے ہیں؟';
  }

  @override
  String get trackDashboard => 'ڈیش بورڈ پر ٹریک کریں';

  @override
  String get calculateWearMonitorInterval =>
      'گھساؤ کا حساب اور وقفے پر نظر رکھیں';

  @override
  String get serviceInterval => 'سروس کا وقفہ';

  @override
  String intervalDistanceKm(String unit) {
    return 'وقفے کا فاصلہ ($unit)';
  }

  @override
  String get enterPositiveNumber => 'صفر سے بڑا نمبر لکھیں';

  @override
  String get specificationsExtraInfo => 'اسپیکس اور اضافی معلومات';

  @override
  String get optionalText => 'اختیاری';

  @override
  String get specsOilGradeTyre => 'اسپیکس (آئل گریڈ، ٹائر سائز اور تاریخ...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'فوری دیکھنے کے لیے آپ کے مینٹیننس کارڈ پر نظر آئے گا۔';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'میٹر ریڈنگ $newKm $unit پر سنک ہو گئی!';
  }

  @override
  String get syncOdometer => 'میٹر سنک کریں';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ThrottleIQ کو $displayName کے میٹر سے ملائیں';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'فون ٹریکنگ کے بغیر یا آف لائن بائیک چلائی؟ بائیک کے میٹر کی تصویر لیں یا نیچے موجودہ ریڈنگ لکھیں۔';

  @override
  String get scanningInstrumentCluster => 'میٹر اسکین ہو رہا ہے...';

  @override
  String get takePhoto => 'تصویر لیں';

  @override
  String get fromPhotos => 'گیلری سے';

  @override
  String get currentAppOdometer => 'ایپ میں موجودہ میٹر ریڈنگ:';

  @override
  String get physicalInstrumentClusterReading => 'بائیک کے میٹر کی ریڈنگ *';

  @override
  String get enterValidPositiveNumber => 'درست نمبر لکھیں، صفر سے بڑا';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit شامل (آف لائن رائیڈنگ کا حساب)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit کم (بنیادی ریڈنگ درست ہو رہی ہے)';
  }

  @override
  String get confirmSyncOdometer => 'تصدیق کر کے میٹر سنک کریں';

  @override
  String get resetSelectedItems => 'منتخب آئٹمز ری سیٹ کریں؟';

  @override
  String thisLogsAsServiced(Object label) {
    return 'اس سے \"$label\" بائیک کی موجودہ میٹر ریڈنگ پر آج سروس شدہ درج ہو جائے گا اور اگلی تاریخ ری سیٹ ہو جائے گی۔ پرانی ہسٹری محفوظ رہے گی۔';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'اس سے $selectedCount آئٹمز بائیک کی موجودہ میٹر ریڈنگ پر آج سروس شدہ درج ہو جائیں گے اور ان کی اگلی تاریخیں ری سیٹ ہو جائیں گی۔ پرانی ہسٹری محفوظ رہے گی۔';
  }

  @override
  String get reset => 'ری سیٹ';

  @override
  String get n1ItemResetServiced => '1 آئٹم آج کی سروس کے طور پر درج ہو گیا۔';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count آئٹمز آج کی سروس کے طور پر درج ہو گئے۔';
  }

  @override
  String get resetServiceLogTitle => 'سروس لاگ ری سیٹ کریں';

  @override
  String tickWhatJustServiced(Object displayName) {
    return '$displayName پر ابھی جس چیز کی سروس کروائی، اس پر ٹک لگائیں';
  }

  @override
  String get selectedItemsLoggedAs =>
      'منتخب آئٹمز موجودہ میٹر ریڈنگ پر آج سروس شدہ درج ہوتے ہیں اور ان کی اگلی تاریخ ری سیٹ ہو جاتی ہے۔ کچھ ڈیلیٹ نہیں ہوتا۔';

  @override
  String get noTrackedChecksYet =>
      'ابھی کوئی چیک ٹریک نہیں ہو رہا۔ پہلے \"چیک چنیں\" میں کچھ سیٹ کریں۔';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$remindersCount میں سے $selectedCount منتخب';
  }

  @override
  String get selectItemsReset => 'ری سیٹ کے لیے آئٹمز چنیں';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'آخری بار $kmSinceService $unit پہلے';
  }

  @override
  String get cropBikePhoto => 'بائیک کی تصویر کراپ کریں';

  @override
  String get bikeAdded => 'بائیک شامل ہو گئی۔';

  @override
  String get setServiceIntervals => 'سروس کے وقفے سیٹ کریں';

  @override
  String get editBike => 'بائیک ایڈٹ کریں';

  @override
  String get addPhoto => 'تصویر لگائیں';

  @override
  String get crop => 'کراپ کریں';

  @override
  String get replace => 'بدلیں';

  @override
  String odometerReadingKm(String unit) {
    return 'میٹر ریڈنگ ($unit)';
  }

  @override
  String get bikeColor => 'بائیک کا رنگ';

  @override
  String get saveChanges => 'تبدیلیاں محفوظ کریں';

  @override
  String get bikeNotFound => 'بائیک نہیں ملی';

  @override
  String archived(Object displayName) {
    return '$displayName (آرکائیو شدہ)';
  }

  @override
  String get discussThisBike => 'اس بائیک پر بات کریں';

  @override
  String get unarchiveBike => 'بائیک آرکائیو سے نکالیں';

  @override
  String get archiveDeleteBike => 'بائیک آرکائیو یا ڈیلیٹ کریں';

  @override
  String get totalDistance => 'کل فاصلہ';

  @override
  String get totalRides => 'کل رائیڈز';

  @override
  String get odometer => 'میٹر ریڈنگ';

  @override
  String get engine => 'انجن';

  @override
  String get rideHistory => 'رائیڈ ہسٹری';

  @override
  String get importGpxAction => 'GPX امپورٹ';

  @override
  String gpxImportedMessage(String distance) {
    return 'رائیڈ امپورٹ ہو گئی: $distance۔ اب یہ اس بائیک کے فاصلے میں شامل ہے۔';
  }

  @override
  String get gpxImportTooLarge =>
      'یہ فائل امپورٹ کے لیے بہت بڑی ہے (زیادہ سے زیادہ 10 MB یا 100,000 پوائنٹس)۔';

  @override
  String get gpxImportNotGpx => 'یہ GPX فائل نہیں ہے۔';

  @override
  String get gpxImportNoTrack =>
      'اس GPX فائل میں وقت والا کوئی ٹریک نہیں جو امپورٹ ہو سکے۔';

  @override
  String get gpxImportOverlapsRide =>
      'اس وقت کی ایک رائیڈ پہلے سے موجود ہے، اس لیے یہ امپورٹ نہیں کی گئی۔';

  @override
  String get noRidesYetThis => 'اس بائیک کی ابھی کوئی رائیڈ نہیں';

  @override
  String removeBikeQuestion(Object displayName) {
    return '$displayName ہٹائیں؟';
  }

  @override
  String get archivingHidesThisBike =>
      'آرکائیو کرنے سے یہ بائیک آپ کے گیراج اور بائیک چننے کی فہرستوں سے چھپ جاتی ہے۔ 90 دن بعد بائیک، اس کی تمام رائیڈز اور لاگز ہمیشہ کے لیے ڈیلیٹ ہو جاتے ہیں۔ تب تک آپ اسے آرکائیو سے نکال سکتے ہیں۔';

  @override
  String get deleteBikeAllIts => 'بائیک اور اس کی تمام رائیڈز ڈیلیٹ کریں';

  @override
  String get archiveBikeKeepRides => 'بائیک آرکائیو کریں (رائیڈز رہیں گی)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'یہ بائیک آرکائیو نہیں ہو سکی: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'یہ بائیک ڈیلیٹ نہیں ہو سکی: $e';
  }

  @override
  String get bikeBackGarage => 'بائیک آپ کے گیراج میں واپس آ گئی';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'یہ بائیک آرکائیو سے نہیں نکل سکی: $e';
  }

  @override
  String get deleteBikeQuestion => 'بائیک اور اس کی تمام رائیڈز ڈیلیٹ کریں؟';

  @override
  String get usingDefaultServiceIntervals =>
      'ڈیفالٹ سروس وقفے استعمال ہو رہے ہیں';

  @override
  String get serviceMaintenance => 'سروس اور مینٹیننس';

  @override
  String nextSummary(Object summary) {
    return 'اگلا: $summary';
  }

  @override
  String get intervals => 'وقفے';

  @override
  String get viewAll => 'سب دیکھیں';

  @override
  String get yourBikesTitle => 'آپ کی بائیکس';

  @override
  String get viewProfile => 'پروفائل دیکھیں';

  @override
  String get myPlaces => 'میری جگہیں';

  @override
  String get noBikesYet => 'ابھی کوئی بائیک نہیں';

  @override
  String get addFirstBikeGet => 'شروع کرنے کے لیے اپنی پہلی بائیک شامل کریں';

  @override
  String get setActive => 'ایکٹو کریں';

  @override
  String get totalLower => 'کل';

  @override
  String get ridesLower => 'رائیڈز';

  @override
  String get lastRide => 'آخری رائیڈ';

  @override
  String archivedBikes(Object bikesCount) {
    return 'آرکائیو شدہ بائیکس ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount رائیڈز · $totalDistanceM';
  }

  @override
  String get unarchive => 'آرکائیو سے نکالیں';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'کھڑی بائیکس ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'ریمائنڈر رکے ہوئے ہیں';

  @override
  String get hibernatedRemindersPausedLong =>
      'بائیک کھڑی ہے: سروس کے ریمائنڈر رکے ہوئے ہیں۔ کیا کیا کروانا ہے، یہ دیکھنے کے لیے بائیک دوبارہ چالو کریں؛ وقت والے چیک وہیں سے آگے چلیں گے جہاں رکے تھے۔';

  @override
  String get wakeBike => 'دوبارہ چالو کریں';

  @override
  String get hibernateBike => 'کھڑی کریں';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (کھڑی ہے)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return '$bikeName کو کھڑا کر دیں؟';
  }

  @override
  String get hibernateBikeBody =>
      'اس بائیک کے لیے جو کچھ عرصہ کھڑی رہے گی، جیسے انجن کھلا ہو یا بڑا کام چل رہا ہو۔ کچھ ڈیلیٹ نہیں ہوتا: رائیڈز، اسٹوریز، لاگز اور تصویریں رہتی ہیں۔ یہ گیراج کی فہرست اور بائیک چننے کی جگہوں سے ہٹ جاتی ہے اور اس کے سروس کے تمام ریمائنڈر رک جاتے ہیں۔ گیراج میں سب سے نیچے \"کھڑی بائیکس\" سے اسے کسی بھی وقت دوبارہ چالو کریں؛ وقت والے چیک وہیں سے آگے چلیں گے جہاں رکے تھے۔';

  @override
  String get bikeHibernatedSnack => 'بائیک کھڑی کر دی گئی۔ ریمائنڈر رک گئے۔';

  @override
  String get myFollowers => 'میرے فالوورز';

  @override
  String get onlyMe => 'صرف میں';

  @override
  String get blockedUsers => 'بلاک کیے ہوئے لوگ';

  @override
  String get noBlockedUsers => 'کوئی بلاک نہیں';

  @override
  String get errorLoadingUser => 'یوزر لوڈ نہیں ہو سکا';

  @override
  String get unknownUser => 'نامعلوم یوزر';

  @override
  String get unblock => 'اَن بلاک کریں';

  @override
  String couldNotSaveProfile(Object e) {
    return 'پروفائل محفوظ نہیں ہو سکی: $e';
  }

  @override
  String get editProfile => 'پروفائل ایڈٹ کریں';

  @override
  String get displayName => 'نظر آنے والا نام';

  @override
  String get nickname => 'نک نیم';

  @override
  String get shownCardsFeed => 'کارڈز اور فیڈ پر نظر آتا ہے';

  @override
  String get usernameField => 'یوزر نیم';

  @override
  String get n320LettersNumbers => '3-20 انگلش حروف، نمبر یا انڈر اسکور';

  @override
  String get bio => 'تعارف';

  @override
  String get whoCanSeeProfile => 'میری پروفائل کون دیکھ سکتا ہے';

  @override
  String get everyone => 'سب';

  @override
  String get mutuals => 'باہمی';

  @override
  String get whoCanSeeBikes => 'میری بائیکس کون دیکھ سکتا ہے';

  @override
  String get garageProfileSeparateFrom =>
      'آپ کی پروفائل پر آپ کا گیراج۔ پروفائل کون دیکھ سکتا ہے، اس کی سیٹنگ الگ ہے۔';

  @override
  String get tellRidersAboutYourself => 'رائیڈرز کو اپنے بارے میں بتائیں';

  @override
  String get goodBioGetsMore => 'اچھا تعارف آپ کو زیادہ فالوورز دلاتا ہے۔';

  @override
  String get eGFzS =>
      'مثلاً \"لاہور سے، CG 125 چلاتا ہوں۔ چھٹی والے دن ٹور۔ چائے اور موڑ۔\"';

  @override
  String get saveBio => 'تعارف محفوظ کریں';

  @override
  String get privacySafety => 'پرائیویسی اور حفاظت';

  @override
  String get manageAccountsHaveBlocked =>
      'جن اکاؤنٹس کو آپ نے بلاک کیا ہے انہیں سنبھالیں';

  @override
  String get seeDemoFeatureTour => 'ڈیمو اور فیچر ٹور دیکھیں';

  @override
  String get replayInteractiveFeatureGuides =>
      'فیچر گائیڈز اور حفاظتی ٹور دوبارہ چلائیں';

  @override
  String get sendBugReport => 'بگ رپورٹ بھیجیں';

  @override
  String get somethingBrokenLetTeam => 'کچھ خراب ہے؟ ٹیم کو بتائیں';

  @override
  String get deleteAccount => 'اکاؤنٹ ڈیلیٹ کریں';

  @override
  String get deleteAccountQuestion => 'اکاؤنٹ ڈیلیٹ کریں؟';

  @override
  String get thisActionIrreversibleAll =>
      'یہ واپس نہیں ہو سکتا۔ آپ کا سائن اِن اور اس فون پر محفوظ سب کچھ ابھی ڈیلیٹ ہو جائے گا۔ آپ کا کلاؤڈ ڈیٹا (پروفائل، رائیڈز اور GPS ٹریکس، بائیکس، ایمرجنسی کانٹیکٹس، پوسٹس اور میسجز) آپ کی درخواست کے 30 دن کے اندر ہاتھ سے ڈیلیٹ کیا جاتا ہے۔ درخواست کے لیے جس ای میل سے سائن اپ کیا تھا اسی سے hello@blankframe.tech پر ای میل کریں۔';

  @override
  String get deletePermanently => 'ہمیشہ کے لیے ڈیلیٹ کریں';

  @override
  String get deletingAccount => 'اکاؤنٹ ڈیلیٹ ہو رہا ہے...';

  @override
  String errorDeletingAccount(Object e) {
    return 'اکاؤنٹ ڈیلیٹ کرنے میں خرابی: $e';
  }

  @override
  String get syncIssues => 'سنک کے مسائل';

  @override
  String get n1UpdateCouldntBe => '1 اپ ڈیٹ نہیں بھیجی جا سکی';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count اپ ڈیٹس نہیں بھیجی جا سکیں';
  }

  @override
  String get rideShare => 'رائیڈ شیئر';

  @override
  String get endingLiveShare => 'لائیو شیئر ختم کرنا';

  @override
  String get maintenanceLog => 'مینٹیننس لاگ';

  @override
  String get cloudUpdate => 'کلاؤڈ اپ ڈیٹ';

  @override
  String get everythingSynced => 'سب کچھ سنک ہے';

  @override
  String get synced => 'سنک ہو گیا';

  @override
  String get couldntSyncYetWell =>
      'ابھی سنک نہیں ہو سکا۔ ہم بیک گراؤنڈ میں کوشش کرتے رہیں گے۔';

  @override
  String get discardThisUpdate => 'یہ اپ ڈیٹ رد کریں؟';

  @override
  String get itWontBeSent => 'یہ نہیں بھیجی جائے گی۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String get signViewProfile => 'اپنی پروفائل دیکھنے کے لیے سائن اِن کریں';

  @override
  String get userBlocked => 'یوزر بلاک ہو گیا';

  @override
  String get reportUser => 'یوزر رپورٹ کریں';

  @override
  String get blockUser => 'یوزر بلاک کریں';

  @override
  String couldntBlockRider(String error) {
    return 'یہ رائیڈر بلاک نہیں ہو سکا: $error';
  }

  @override
  String get publicLiveLinkTitle => 'پاس ورڈ لنک (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'ہر رائیڈ /r/@username پر شیئر ہوتی ہے، اور جہاں آپ کی آخری رائیڈ ختم ہوئی وہ جگہ اس پر رہتی ہے (فون گر جائے تو کام آتی ہے)۔ اسے صرف وہی کھول سکتے ہیں جن کے پاس آپ کا پاس ورڈ ہو۔ شروع میں بند رہتا ہے۔ رائیڈ کے دوران شیئر کا بٹن اب بھی صرف ایک رائیڈ کا لنک بناتا ہے۔';

  @override
  String get publicLiveLinkPasswordTitle => 'لنک کا پاس ورڈ';

  @override
  String get publicLiveLinkPasswordBody =>
      'جو بھی آپ کا لنک کھولے گا اسے یہ لکھنا ہوگا۔ کم از کم 12 حروف رکھیں اور صرف بھروسے والے لوگوں کو دیں۔ نیا پاس ورڈ لگانے سے پرانا بند ہو جاتا ہے۔ لائیو رائیڈ آپ کی اگلی رائیڈ سے نظر آئے گی۔';

  @override
  String get publicLiveLinkPasswordTooShort => 'کم از کم 12 حروف لکھیں۔';

  @override
  String get publicLiveLinkChangePassword => 'پاس ورڈ بدلیں';

  @override
  String get publicLiveLinkSave => 'محفوظ کریں';

  @override
  String get audienceAnyFollower => 'جو بھی آپ کو فالو کرے';

  @override
  String get tapEditFinishSetting =>
      'پروفائل مکمل کرنے کے لیے ایڈٹ پر ٹیپ کریں';

  @override
  String get riderNotFound => 'رائیڈر نہیں ملا';

  @override
  String ridingWithUsSince(Object createdAt) {
    return '$createdAt سے ہمارے ساتھ رائیڈ پر';
  }

  @override
  String get followersLabel => 'فالوورز';

  @override
  String get followingLabel => 'فالوونگ';

  @override
  String get message => 'میسج';

  @override
  String get totalDistanceLower => 'کل فاصلہ';

  @override
  String get ridesLogged => 'درج رائیڈز';

  @override
  String get badges => 'بیجز';

  @override
  String get noBadgesEarnedYet => 'ابھی کوئی بیج نہیں ملا';

  @override
  String get myGarageLower => 'میرا گیراج';

  @override
  String get garage => 'گیراج';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'میری بائیکس کون دیکھ سکتا ہے: اسے ایڈٹ میں بدلیں';

  @override
  String get thisProfilePrivate => 'یہ پروفائل پرائیویٹ ہے';

  @override
  String get youreOffline => 'آپ آف لائن ہیں';

  @override
  String get couldntLoadProfile => 'پروفائل لوڈ نہیں ہو سکی';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز ری سیٹ کریں',
      one: '1 آئٹم ری سیٹ کریں',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides رائیڈز',
      one: '1 رائیڈ',
    );
    return 'اس سے $_temp0، ان کے روٹس اور اس بائیک کا مینٹیننس لاگ اس فون اور کلاؤڈ دونوں سے ہمیشہ کے لیے ڈیلیٹ ہو جائے گا۔ تصدیق کے لیے \"$expected\" لکھیں۔';
  }

  @override
  String get svcTypeOilChange => 'آئل چینج';

  @override
  String get svcTypeAirFilter => 'ایئر فلٹر';

  @override
  String get svcTypeChain => 'چین لیوب';

  @override
  String get svcTypeTire => 'ٹائر چیک';

  @override
  String get svcTypeRadiatorCoolant => 'ریڈی ایٹر / کولنٹ';

  @override
  String get svcTypeFrontDiscPads => 'اگلے ڈسک بریک پیڈ';

  @override
  String get svcTypeRearDrumPads => 'پچھلے ڈرم بریک شو';

  @override
  String get svcTypeBrakeFluid => 'بریک آئل';

  @override
  String get svcTypeSparkPlug => 'اسپارک پلگ';

  @override
  String get svcTypeBattery => 'بیٹری';

  @override
  String get svcTypeValveClearance => 'ٹیپٹ سیٹنگ';

  @override
  String get svcTypeClutchCable => 'کلچ کیبل';

  @override
  String get svcTypeSuspension => 'سسپنشن';

  @override
  String get svcTypeOilFilter => 'آئل فلٹر';

  @override
  String get svcTypeChainTension => 'چین کا ڈھیلا پن اور ٹینشن';

  @override
  String get svcTypeBrakeRotors => 'بریک ڈسک';

  @override
  String get svcTypeForkSeals => 'شاک آئل اور سیل';

  @override
  String get svcTypeWheelBearings => 'وہیل بیئرنگ';

  @override
  String get svcTypeDriveBelt => 'ڈرائیو بیلٹ';

  @override
  String get svcTypeThrottleCables => 'ایکسلریٹر اور کیبلز';

  @override
  String get svcTypeFuel => 'پیٹرول';

  @override
  String get svcTypeCustom => 'اپنا چیک';

  @override
  String get svcDescOilChange => 'پرانا انجن آئل نکال کر نیا ڈالیں۔';

  @override
  String get svcDescOilFilter => 'آئل فلٹر بدلیں تاکہ گند جمع نہ ہو۔';

  @override
  String get svcDescAirFilter =>
      'ہوا ٹھیک سے جائے، اس کے لیے فلٹر صاف کریں یا بدلیں۔';

  @override
  String get svcDescChain => 'چین سے مٹی صاف کریں اور چین لیوب لگائیں۔';

  @override
  String get svcDescChainTension =>
      'چین کا ڈھیلا پن دیکھیں اور پچھلا ایکسل سیدھا کریں۔';

  @override
  String get svcDescTire =>
      'ٹائر کی ہوا، گڈی کا گھساؤ اور ربڑ کی دراڑیں دیکھیں۔';

  @override
  String get svcDescRadiatorCoolant => 'ریڈی ایٹر فلش کر کے نیا کولنٹ ڈالیں۔';

  @override
  String get svcDescFrontDiscPads => 'اگلے بریک پیڈ کی موٹائی دیکھیں۔';

  @override
  String get svcDescRearDrumPads => 'پچھلے بریک پیڈ یا ڈرم کے بریک شو دیکھیں۔';

  @override
  String get svcDescBrakeFluid =>
      'بریک کی ہوا نکالیں اور DOT بریک آئل پورا کریں۔';

  @override
  String get svcDescSparkPlug => 'اسپارک پلگ کا گیپ دیکھیں یا پلگ بدلیں۔';

  @override
  String get svcDescBattery => 'بیٹری کا وولٹیج، کنکشن اور چارج چیک کریں۔';

  @override
  String get svcDescValveClearance =>
      'اِن ٹیک / ایگزاسٹ والو کا گیپ ناپیں اور سیٹ کریں۔';

  @override
  String get svcDescClutchCable =>
      'کلچ لیور کی فری پلے دیکھیں اور کیبل کو تیل دیں۔';

  @override
  String get svcDescThrottleCables =>
      'ایکسلریٹر کی پلے اور واپسی دیکھیں، کیبلز کو تیل دیں۔';

  @override
  String get svcDescSuspension => 'پچھلے شاک کی ڈیمپنگ اور لنکیج کے بش دیکھیں۔';

  @override
  String get svcDescForkSeals =>
      'اگلے شاک کی سیلوں سے آئل لیک دیکھیں اور شاک آئل بدلیں۔';

  @override
  String get svcDescBrakeRotors =>
      'بریک ڈسک کی موٹائی ناپیں اور دیکھیں ٹیڑھی تو نہیں۔';

  @override
  String get svcDescWheelBearings =>
      'اگلے اور پچھلے وہیل بیئرنگ کی پلے یا کھردرا پن دیکھیں۔';

  @override
  String get svcDescDriveBelt =>
      'بیلٹ کا ڈھیلا پن، دانتوں کی حالت اور ٹینشن دیکھیں۔';

  @override
  String get svcDescFuel =>
      'کتنا پیٹرول ڈلوایا، ٹینکی کی رینج اور فیول کی قسم ٹریک کریں۔';

  @override
  String get svcDescCustom => 'رائیڈر کا اپنا بنایا ہوا مینٹیننس چیک۔';

  @override
  String get maintCatEngine => 'انجن اور آئل';

  @override
  String get maintCatDrivetrain => 'چین اور کنٹرولز';

  @override
  String get maintCatBraking => 'بریک سسٹم';

  @override
  String get maintCatChassisElectrical => 'چیسس اور الیکٹرک';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km اوپر ہو گئے';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · $km km بعد';
  }

  @override
  String get noReviewsYet => 'ابھی کوئی ریویو نہیں';

  @override
  String get pickLocationMapFirst => 'پہلے نقشے پر لوکیشن چنیں۔';

  @override
  String get takeAPhoto => 'تصویر لیں';

  @override
  String get chooseFromGallery => 'گیلری سے چنیں';

  @override
  String get couldNotOpenCamera => 'کیمرہ یا گیلری نہیں کھل سکی۔';

  @override
  String get couldntLookThatSpot => 'اس جگہ کا پتا نہیں مل سکا۔ خود لکھ دیں۔';

  @override
  String get photoDidntUploadSaving =>
      'تصویر اپ لوڈ نہیں ہوئی۔ جگہ تصویر کے بغیر محفوظ ہو رہی ہے۔';

  @override
  String couldNotAddPlace(Object e) {
    return 'جگہ شامل نہیں ہو سکی: $e';
  }

  @override
  String get addPhotoOptional => 'تصویر لگائیں (اختیاری)';

  @override
  String get shopfrontPictureMakesThis =>
      'دکان کے سامنے کی تصویر سے یہ جگہ آسانی سے پہچانی جاتی ہے';

  @override
  String get couldntLoadThatPhoto => 'وہ تصویر لوڈ نہیں ہو سکی';

  @override
  String get replacePhoto => 'تصویر بدلیں';

  @override
  String get removePhoto => 'تصویر ہٹائیں';

  @override
  String get addPlace => 'جگہ شامل کریں';

  @override
  String get location => 'لوکیشن';

  @override
  String get category => 'کیٹیگری';

  @override
  String get nameStar => 'نام *';

  @override
  String get eGRahmanMotors => 'مثلاً رحمان موٹرز';

  @override
  String get addressOptional => 'پتا (اختیاری)';

  @override
  String get eGBesideOmuk => 'مثلاً گورنمنٹ اسکول کے ساتھ، صدر';

  @override
  String get writeItWayYoud =>
      'ایسے لکھیں جیسے دوست کو بتاتے ہیں: نشانیاں، سرکاری پتا نہیں۔ یہاں \"گورنمنٹ اسکول کے ساتھ\" یا \"صدر چوک سے ذرا آگے\" کہیں زیادہ کام آتا ہے۔';

  @override
  String get lookingUp => 'ڈھونڈ رہے ہیں…';

  @override
  String get usePinsArea => 'پن والا علاقہ استعمال کریں';

  @override
  String get phoneOptional => 'فون (اختیاری)';

  @override
  String get hoursOptional => 'اوقات (اختیاری)';

  @override
  String get eG9am9pm => 'مثلاً صبح 9 - رات 9، یا 24/7';

  @override
  String get haventAddedAnyPlaces => 'آپ نے ابھی کوئی جگہ شامل نہیں کی';

  @override
  String verified(Object displayName) {
    return '$displayName · تصدیق شدہ';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'آپ اس جگہ کا ریویو پہلے ہی دے چکے ہیں۔';

  @override
  String couldNotSubmitReview(Object e) {
    return 'ریویو جمع نہیں ہو سکا: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'تصویریں اپ لوڈ نہیں ہوئیں ($e)۔ آپ کا ریویو محفوظ ہے۔ دوبارہ کوشش کے لیے \"ریویو جمع کریں\" پر ٹیپ کریں۔';
  }

  @override
  String get place => 'جگہ';

  @override
  String get placeNotFound => 'جگہ نہیں ملی';

  @override
  String get addReview => 'اپنا ریویو دیں';

  @override
  String get rateThisPlace => 'اس جگہ کو ریٹ کریں';

  @override
  String get shareExperience => 'اپنا تجربہ لکھیں...';

  @override
  String get submitReview => 'ریویو جمع کریں';

  @override
  String get reviews => 'ریویوز';

  @override
  String get noReviewsYetBe => 'ابھی کوئی ریویو نہیں۔ پہلا آپ دیں!';

  @override
  String get officialPoint => 'آفیشل پوائنٹ';

  @override
  String get n00Reviews => '★ 0 (0 ریویوز)';

  @override
  String get couldntOpenMapsApp => 'راستے کے لیے میپس ایپ نہیں کھل سکی';

  @override
  String get couldntOpenDialler => 'ڈائلر نہیں کھل سکا';

  @override
  String get call => 'کال کریں';

  @override
  String get youLabel => 'آپ';

  @override
  String get recordThisRideThrottleiq => 'یہ رائیڈ ThrottleIQ میں ریکارڈ کریں؟';

  @override
  String get mapsAppGivesDirections =>
      'راستہ آپ کی میپس ایپ بتائے گی۔ ساتھ ساتھ ThrottleIQ بیک گراؤنڈ میں سفر درج کر سکتا ہے۔';

  @override
  String get recordGo => 'ریکارڈ کریں اور چلیں';

  @override
  String get justDirections => 'صرف راستہ';

  @override
  String get dontAskAgain => 'دوبارہ نہ پوچھیں';

  @override
  String get noNewPlacesFound => 'آس پاس کوئی نئی جگہ نہیں ملی';

  @override
  String couldNotImportNearby(Object e) {
    return 'آس پاس کی جگہیں امپورٹ نہیں ہو سکیں: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'OpenStreetMap سے آس پاس کی جگہیں امپورٹ کریں';

  @override
  String get allFilter => 'سب';

  @override
  String get browseRoutes => 'روٹس دیکھیں ←';

  @override
  String get openSettings => 'سیٹنگز کھولیں';

  @override
  String get placesCommunityNote =>
      'یہ نقشہ آپ جیسے رائیڈرز بناتے ہیں۔ آپ کے آس پاس کے رائیڈرز جتنی زیادہ جگہیں شامل کریں گے، یہ اتنا ہی بہتر ہوگا۔ کوئی اچھی ورکشاپ جانتے ہیں؟ شامل کر دیں۔';

  @override
  String get inviteFriendsNote =>
      'دوستوں کے ساتھ رائیڈ کا مزہ ہی اور ہے۔ جن کے ساتھ بائیک چلاتے ہیں، انہیں بلائیں۔';

  @override
  String inviteFriendsMessage(String url) {
    return 'میری رائیڈز ThrottleIQ میں ریکارڈ ہوتی ہیں۔ ڈاؤن لوڈ کریں اور ساتھ چلیں: $url';
  }

  @override
  String get noPlacesNearbyYet => 'آس پاس ابھی کوئی جگہ نہیں';

  @override
  String get addGarageFuelPump =>
      'دوسرے رائیڈرز کی مدد کے لیے ورکشاپ، پیٹرول پمپ، پارٹس کی دکان یا بائیکر کیفے شامل کریں۔';

  @override
  String get addPlaceLower => 'جگہ شامل کریں';

  @override
  String get placesHubTabPlaces => 'جگہیں';

  @override
  String get placesHubTabRoutes => 'روٹس';

  @override
  String get placesHubTabSaved => 'محفوظ';

  @override
  String get placesSearchHint => 'پمپ، ورکشاپ، بائیکر کیفے تلاش کریں…';

  @override
  String get placesClearSearch => 'تلاش صاف کریں';

  @override
  String get placesFiltersTooltip => 'فلٹرز';

  @override
  String get placesMapView => 'نقشہ';

  @override
  String get placesFullMap => 'فل اسکرین نقشہ';

  @override
  String get placesExitFullMap => 'فل اسکرین سے نکلیں';

  @override
  String get placesListView => 'فہرست';

  @override
  String get placesLocateMe => 'مجھے بیچ میں دکھائیں';

  @override
  String get placesRadiusLabel => 'تلاش کا دائرہ';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'ترتیب';

  @override
  String get placesSortDistance => 'سب سے قریب';

  @override
  String get placesSortRating => 'بہترین ریٹنگ';

  @override
  String get placesVerifiedOnly => 'صرف تصدیق شدہ جگہیں';

  @override
  String get placesVerifiedOnlyHint => 'ThrottleIQ ٹیم نے چیک کی ہیں';

  @override
  String get placesFeaturesLabel => 'سہولیات';

  @override
  String get placesFiltersReset => 'ری سیٹ';

  @override
  String get placesNoMatches => 'ایسی کوئی جگہ نہیں ملی';

  @override
  String get placesNoMatchesHint =>
      'دائرہ بڑھائیں، دوسری کیٹیگری چنیں یا فلٹرز کم کریں۔';

  @override
  String get placesClearFilters => 'فلٹرز صاف کریں';

  @override
  String placesWidenRadius(String km) {
    return '$km km میں تلاش کریں';
  }

  @override
  String get placesSearchWider => 'دور تک تلاش کریں';

  @override
  String placesSearchingWider(String km) {
    return 'دور تک تلاش ہو رہی ہے: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return '$km km کے اندر کچھ نہیں۔';
  }

  @override
  String get placesWideSearchCapped =>
      'دور تک تلاش کی حد فی الحال پوری ہو گئی۔ صرف آس پاس کی جگہیں دکھائی جا رہی ہیں؛ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get placesWideSearchCoolDown =>
      'دوبارہ دور تک تلاش کرنے سے پہلے چند سیکنڈ رکیں۔';

  @override
  String get placesWideSearchPaused =>
      'ThrottleIQ سرور کی روزانہ حد سے اوپر ہے، اس لیے دور تک تلاش بند ہے۔';

  @override
  String get placesWideSearchFailed =>
      'دور تک تلاش نہیں ہو سکی۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get placeTagOpen24h => '24/7 کھلا';

  @override
  String get placeTagOctane95 => 'Octane 95';

  @override
  String get placeTagDigitalPayment => 'ڈیجیٹل پیمنٹ';

  @override
  String get placeTagEfiDiagnostics => 'EFI اسکیننگ';

  @override
  String get placeTagPunctureRepair => 'پنکچر';

  @override
  String get placeTagPaddockStand => 'پیڈاک اسٹینڈ';

  @override
  String get placeTagGenuineParts => 'جینوئن پارٹس';

  @override
  String get placeTagBikeParking => 'بائیک پارکنگ';

  @override
  String get placeTagRestrooms => 'واش روم';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes منٹ';
  }

  @override
  String get placeVerifiedBadge => 'تصدیق شدہ';

  @override
  String get placeRiderApproved => 'رائیڈرز کی پسند';

  @override
  String get placeRiderApprovedHint =>
      'کم از کم 5 ThrottleIQ رائیڈرز نے 4.5★ یا زیادہ ریٹنگ دی';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈرز',
      one: '1 رائیڈر',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'محفوظ کریں';

  @override
  String get placeSavedLabel => 'محفوظ';

  @override
  String get placeSavedSnack =>
      'محفوظ ہو گئی۔ \"محفوظ\" ٹیب میں ملے گی، آف لائن بھی';

  @override
  String get placeUnsavedSnack => 'محفوظ جگہوں سے ہٹا دی گئی';

  @override
  String get placeSaveFailed => 'محفوظ جگہیں اپ ڈیٹ نہیں ہو سکیں';

  @override
  String radarWithin(String km) {
    return '$km km کے اندر';
  }

  @override
  String get placesScanOsmTitle => 'یہاں ابھی نقشے پر کچھ نہیں';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ اس علاقے کے پیٹرول پمپ، ورکشاپس اور پارٹس کی دکانیں OpenStreetMap سے لا سکتا ہے، جو لوگوں کا بنایا مفت نقشہ ہے۔ یہ صرف آپ کے ٹیپ کرنے پر چلتا ہے، اور کوئی جگہ دو بار شامل نہیں کرتا۔';

  @override
  String get placesScanOsm => 'OpenStreetMap اسکین کریں';

  @override
  String get placesScanning => 'اسکین ہو رہا ہے…';

  @override
  String get placesOsmDialogTitle => 'OpenStreetMap سے امپورٹ کریں؟';

  @override
  String placesOsmDialogBody(String km) {
    return '$km km کے اندر وہ پیٹرول پمپ، ورکشاپس اور پارٹس کی دکانیں شامل کرتا ہے جو OpenStreetMap میں ہیں مگر ThrottleIQ میں ابھی نہیں۔ جو جگہیں پہلے سے یہاں ہیں وہ دوبارہ شامل نہیں ہوتیں۔';
  }

  @override
  String get placesOsmImportAction => 'امپورٹ کریں';

  @override
  String get placesMoreActions => 'مزید';

  @override
  String get placesAddedByMe => 'میری شامل کی ہوئی جگہیں';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ آپ کی لوکیشن نہیں دیکھ سکتا';

  @override
  String get placesAllowLocation => 'لوکیشن کی اجازت دیں';

  @override
  String get placesGpsOffTitle => 'GPS بند ہے';

  @override
  String get placesOfflineTitle => 'آپ آف لائن ہیں';

  @override
  String get placesOfflineBody =>
      'آس پاس کی جگہوں کے لیے انٹرنیٹ چاہیے۔ آپ کی محفوظ جگہیں آف لائن بھی چلتی ہیں۔';

  @override
  String get placesOpenSaved => 'محفوظ جگہیں کھولیں';

  @override
  String get savedPlacesEmptyTitle => 'ابھی کوئی محفوظ جگہ نہیں';

  @override
  String get savedPlacesEmptyBody =>
      'کسی جگہ کو یہاں رکھنے کے لیے اس کے بک مارک پر ٹیپ کریں۔ محفوظ جگہیں سگنل کے بغیر بھی چلتی ہیں۔';

  @override
  String get savedPlacesContributedBody =>
      'جو جگہیں آپ نے دوسرے رائیڈرز کے لیے شامل کیں، انہیں دیکھیں اور سنبھالیں۔';

  @override
  String get addPlaceFeaturesLabel => 'سہولیات (اختیاری)';

  @override
  String get addPlaceFeaturesHint => 'اگلے رائیڈر کو کیا جان کر خوشی ہوگی؟';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جگہیں',
      one: '1 جگہ',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'کون دیکھ سکتا ہے، یہ اپ ڈیٹ نہیں ہو سکا: $e';
  }

  @override
  String get deleteRouteQuestion => 'روٹ ڈیلیٹ کریں؟';

  @override
  String get thisRemovesSavedRoute =>
      'اس سے محفوظ روٹ ہٹ جائے گا۔ جس رائیڈ سے یہ بنا تھا اس پر کوئی اثر نہیں پڑے گا۔';

  @override
  String get deleteRouteTitle => 'روٹ ڈیلیٹ کریں';

  @override
  String get routeNotFound => 'روٹ نہیں ملا';

  @override
  String get turns => 'موڑ';

  @override
  String get ridden => 'چلایا گیا';

  @override
  String get privateLabel => 'پرائیویٹ';

  @override
  String get anyRiderCanFind => 'کوئی بھی رائیڈر یہ روٹ ڈھونڈ کر چلا سکتا ہے';

  @override
  String get onlyCanSeeThis => 'یہ روٹ صرف آپ دیکھ سکتے ہیں';

  @override
  String get startNavigation => 'نیویگیشن شروع کریں';

  @override
  String get turnByTurn => 'موڑ بہ موڑ';

  @override
  String get derivedFromRecordedTrack =>
      'ریکارڈ کیے ہوئے ٹریک سے بنایا گیا۔ فاصلے روٹ پر چلتے ہوئے ناپے گئے ہیں۔';

  @override
  String get sharedByAnotherRider => 'کسی دوسرے رائیڈر نے شیئر کیا';

  @override
  String sharedBy(Object value) {
    return '$value نے شیئر کیا';
  }

  @override
  String get canRideItBut =>
      'آپ اس پر رائیڈ کر سکتے ہیں، لیکن اسے بدل یا ڈیلیٹ صرف اس کا مالک کر سکتا ہے۔';

  @override
  String get locationPermissionOffSo =>
      'لوکیشن کی اجازت بند ہے، اس لیے موڑ ٹریک نہیں ہو سکتے۔ نیویگیشن کے لیے سیٹنگز میں اجازت دیں۔';

  @override
  String get locationServicesOffTurn =>
      'لوکیشن سروسز بند ہیں۔ نیویگیشن کے لیے انہیں آن کریں۔';

  @override
  String get thisRouteHasNo => 'اس روٹ میں فالو کرنے کے لیے کوئی ٹریک نہیں۔';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'روٹ سے ہٹ گئے، لائن سے $distanceM دور';
  }

  @override
  String get remaining => 'باقی';

  @override
  String get eta => 'پہنچنے میں';

  @override
  String get end => 'ختم کریں';

  @override
  String get etaUnderAMinute => '<1 منٹ';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes منٹ';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance بعد';
  }

  @override
  String get navArrivedStillRecording => 'آپ پہنچ گئے، ریکارڈنگ جاری ہے';

  @override
  String get navGuidanceStoppedStillRecording =>
      'رہنمائی بند۔ آپ کی رائیڈ ابھی ریکارڈ ہو رہی ہے۔';

  @override
  String get navStopGuidance => 'رہنمائی بند کریں';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns موڑ';
  }

  @override
  String get navRecordsRideExplainer =>
      'اس روٹ کو فالو کرنے سے رائیڈ ریکارڈ ہوتی ہے، بالکل ریکارڈ بٹن کی طرح۔';

  @override
  String get navAttachExplainer =>
      'رہنمائی اسی رائیڈ میں شامل ہو جائے گی جو آپ ابھی ریکارڈ کر رہے ہیں۔';

  @override
  String get navStartRideAndGuide => 'رائیڈ شروع کریں، راستہ بتائیں';

  @override
  String get navGuideOnThisRide => 'اس رائیڈ پر راستہ بتائیں';

  @override
  String followedRoutePill(Object name) {
    return 'فالو کیا: $name';
  }

  @override
  String get routes => 'روٹس';

  @override
  String get myRoutes => 'میرے روٹس';

  @override
  String get discover => 'ڈھونڈیں';

  @override
  String get noSavedRoutesYet => 'ابھی کوئی محفوظ روٹ نہیں';

  @override
  String get noPublicRoutesYet => 'ابھی کوئی پبلک روٹ نہیں';

  @override
  String get finishRideThenTap =>
      'رائیڈ ختم کریں، پھر شیئر اسکرین پر \"بطور روٹ محفوظ کریں\" پر ٹیپ کریں۔';

  @override
  String get publicRoutesOtherRiders =>
      'دوسرے رائیڈرز کے محفوظ کیے ہوئے پبلک روٹس یہاں نظر آئیں گے۔';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · $timesRidden× چلایا گیا';
  }

  @override
  String get thisRideHasNo =>
      'اس رائیڈ میں روٹ کے طور پر محفوظ کرنے کے لیے کوئی ٹریک نہیں۔';

  @override
  String get routeSaved => 'روٹ محفوظ ہو گیا';

  @override
  String get loadingTrack => 'ٹریک لوڈ ہو رہا ہے…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount پوائنٹس';
  }

  @override
  String get routeName => 'روٹ کا نام';

  @override
  String get eGDhakaMawa => 'مثلاً لاہور – قصور صبح کی رائیڈ';

  @override
  String get giveRouteName => 'روٹ کو نام دیں';

  @override
  String get roadSurfaceBestTime =>
      'سڑک کیسی ہے، رائیڈ کا بہترین وقت، کہاں رکیں…';

  @override
  String get saveRoute => 'روٹ محفوظ کریں';

  @override
  String get topSpeed => 'ٹاپ اسپیڈ';

  @override
  String get bestScore => 'بہترین اسکور';

  @override
  String get allRides => 'تمام رائیڈز';

  @override
  String get noRidesYetDot => 'ابھی کوئی رائیڈ نہیں۔';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$sortedCount میں سے $shownCount دکھائی جا رہی ہیں';
  }

  @override
  String get distanceLower => 'فاصلہ';

  @override
  String get topLower => 'ٹاپ';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount سخت بریک',
      one: '1 سخت بریک',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount جھٹکے',
      one: '1 جھٹکا',
    );
    return '$_temp0 · $rapidAccelCount تیز ایکسلریشن · $_temp1';
  }

  @override
  String get journey => 'آپ کا سفر';

  @override
  String get goRideStartJourney => 'اپنا سفر شروع کرنے کے لیے رائیڈ پر نکلیں۔';

  @override
  String get totalKm => 'کل km';

  @override
  String level(Object level, Object rank) {
    return 'لیول $level · $rank';
  }

  @override
  String get distanceOverTime => 'وقت کے ساتھ فاصلہ';

  @override
  String get avgSpeedOverTime => 'وقت کے ساتھ اوسط اسپیڈ';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$badgesCount میں سے $earnedCount ملے';
  }

  @override
  String get avgSpeedLower => 'اوسط اسپیڈ';

  @override
  String get topSpeedLower => 'ٹاپ اسپیڈ';

  @override
  String get score => 'اسکور';

  @override
  String get recentRides => 'حالیہ رائیڈز';

  @override
  String get rides => 'آپ کی رائیڈز';

  @override
  String shown(Object showing, Object total) {
    return '$total میں سے $showing دکھائی گئیں';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family، $badgesCount میں سے $earnedCount ملے';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'آپ: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'اگلا: $def — $progress $unit باقی';
  }

  @override
  String get everyTierEarnedNothing => 'ہر درجہ مل گیا۔ یہاں اب کچھ باقی نہیں۔';

  @override
  String earnedThreshold(Object threshold) {
    return 'مل گیا۔ $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold آپ $threshold2 $unit میں سے $progress پر ہیں۔';
  }

  @override
  String get notEnoughRidesYet => 'ابھی رائیڈز کافی نہیں';

  @override
  String get ridesAnalyticsTab => 'اینالیٹکس';

  @override
  String get ridesHistoryTab => 'ہسٹری';

  @override
  String riderLevel(int level) {
    return 'لیول $level';
  }

  @override
  String get chartDistancePerRide => 'فی رائیڈ فاصلہ';

  @override
  String get chartWeeklyDistance => 'فی ہفتہ فاصلہ';

  @override
  String get chartAvgSpeed => 'اوسط اسپیڈ';

  @override
  String get chartTopSpeed => 'ٹاپ اسپیڈ';

  @override
  String get chartRideDuration => 'رائیڈ کا دورانیہ';

  @override
  String get chartMovingVsStopped => 'چلنے اور رکنے کا وقت';

  @override
  String get chartJamTime => 'ٹریفک جام میں وقت';

  @override
  String get chartRidingScore => 'رائیڈنگ اسکور';

  @override
  String get chartHardBraking => 'سخت بریک';

  @override
  String get chartRapidAccel => 'تیز ایکسلریشن';

  @override
  String get chartOverspeed => 'فی رائیڈ اوور اسپیڈ الرٹس';

  @override
  String get chartMaxLean => 'فی رائیڈ سب سے زیادہ جھکاؤ';

  @override
  String get chartPeakG => 'فی رائیڈ موڑ پر ٹاپ g';

  @override
  String get chartElevationGain => 'فی رائیڈ چڑھائی';

  @override
  String get chartActivityCalendar => 'رائیڈ کے دن';

  @override
  String get chartHourOfDay => 'گھنٹے کے حساب سے رائیڈز';

  @override
  String get chartWeekday => 'دن کے حساب سے رائیڈز';

  @override
  String get chartDistanceByBike => 'فی بائیک فاصلہ';

  @override
  String get chartLongestRides => 'سب سے لمبی رائیڈز';

  @override
  String get analyticsRange7d => '7 دن';

  @override
  String get analyticsRange30d => '30 دن';

  @override
  String get analyticsRange90d => '90 دن';

  @override
  String get analyticsRange1y => '1 سال';

  @override
  String get analyticsRangeAll => 'سب';

  @override
  String get analyticsMin => 'کم ترین';

  @override
  String get analyticsMax => 'سب سے زیادہ';

  @override
  String get analyticsAvg => 'اوسط';

  @override
  String get analyticsTotal => 'کل';

  @override
  String get analyticsTrend => 'پچھلے کے مقابلے میں';

  @override
  String get analyticsNoTrend => 'پہلے کا ڈیٹا نہیں';

  @override
  String get analyticsInsight => 'خاص بات';

  @override
  String get analyticsData => 'ڈیٹا';

  @override
  String get analyticsDownloadData => 'ڈیٹا ڈاؤن لوڈ کریں';

  @override
  String get analyticsExportFailed => 'ڈیٹا ایکسپورٹ نہیں ہو سکا';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'تاریخ';

  @override
  String get analyticsColWeekOf => 'ہفتہ شروع';

  @override
  String get analyticsColHour => 'گھنٹہ';

  @override
  String get analyticsColDay => 'دن';

  @override
  String get analyticsColBike => 'بائیک';

  @override
  String get analyticsColRides => 'رائیڈز';

  @override
  String get analyticsColMoving => 'چلتے ہوئے';

  @override
  String get analyticsColStopped => 'رکے ہوئے';

  @override
  String get analyticsColLateral => 'موڑ';

  @override
  String get analyticsColAccel => 'ایکسلریشن';

  @override
  String get analyticsColBrake => 'بریک';

  @override
  String get analyticsColClimb => 'چڑھائی';

  @override
  String get analyticsColDescent => 'اترائی';

  @override
  String get analyticsUnitMin => 'منٹ';

  @override
  String get analyticsUnitRides => 'رائیڈز';

  @override
  String get analyticsUnitEvents => 'بار';

  @override
  String get analyticsUnknownBike => 'نامعلوم بائیک';

  @override
  String get yearInReviewTitle => 'سال کا جائزہ';

  @override
  String yearInReviewHeading(String year) {
    return 'دو پہیوں پر میرا $year';
  }

  @override
  String get yearInReviewLongestRide => 'سب سے لمبی رائیڈ';

  @override
  String get yearInReviewFavouriteBike => 'پسندیدہ بائیک';

  @override
  String get yearInReviewShareFailed => 'تصویر نہیں بن سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get yearInReviewLoadFailed => 'آپ کی رائیڈز لوڈ نہیں ہو سکیں۔';

  @override
  String get yearInReviewRideTime => 'رائیڈنگ کا وقت';

  @override
  String yearInReviewHours(String hours) {
    return '$hours گھنٹے';
  }

  @override
  String get yearInReviewBusiestMonth => 'سب سے مصروف مہینہ';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$year کے مقابلے میں $change';
  }

  @override
  String get yearInReviewGetApp =>
      'ThrottleIQ کے ساتھ اپنی رائیڈز مفت ٹریک کریں۔ Google Play سے لینے کے لیے اسکین کریں۔';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'دو پہیوں پر اب تک میرا $year';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$year میں اس وقت تک کے مقابلے میں $change';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'دو پہیوں پر آپ کا $year تیار ہے۔ دیکھنے اور شیئر کرنے کے لیے ٹیپ کریں۔';
  }

  @override
  String get yearStoryCoverSub => 'ThrottleIQ کی طرف سے رائیڈز کا خلاصہ';

  @override
  String get yearStoryFooter => 'Google Play پر مفت';

  @override
  String get yearStoryDistanceKicker => 'طے کیا ہوا فاصلہ';

  @override
  String yearStoryEarthLaps(String laps) {
    return 'زمین کے گرد $laps× چکر';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return 'زمین کے گرد چکر کا $percent%';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'ڈھاکہ سے کاکس بازار، $times بار';
  }

  @override
  String get yearStoryRidesKicker => 'اس سال کی رائیڈز';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days الگ الگ دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'سب سے لمبی اسٹریک: لگاتار $days دن';
  }

  @override
  String get yearStoryTimeKicker => 'بائیک پر گزرے گھنٹے';

  @override
  String get yearStoryHoursUnit => 'گھنٹے';

  @override
  String yearStoryTimeDays(String days) {
    return 'یعنی دن رات ملا کر $days دن';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'اوسط رائیڈ: $minutes منٹ';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'اُس مہینے $distance بائیک چلائی';
  }

  @override
  String get yearStoryWeekdayKicker => 'رائیڈ کا پسندیدہ دن';

  @override
  String yearStoryWeekdayShare(String percent) {
    return 'میری رائیڈز کا $percent%';
  }

  @override
  String get yearStoryClockKicker => 'میری رائیڈنگ گھڑی';

  @override
  String get yearStoryEarlyBird => 'صبح سویرے کا رائیڈر';

  @override
  String get yearStoryDaylight => 'دن کا رائیڈر';

  @override
  String get yearStorySunset => 'شام کا رائیڈر';

  @override
  String get yearStoryNightOwl => 'رات کا رائیڈر';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return 'میری $percent% رائیڈز صبح سویرے شروع ہوئیں';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return 'میری $percent% رائیڈز دن کی روشنی میں تھیں';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return 'میری $percent% رائیڈز غروب کے آس پاس شروع ہوئیں';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return 'میری $percent% رائیڈز اندھیرا ہونے کے بعد شروع ہوئیں';
  }

  @override
  String yearStoryOnDate(String date) {
    return '$date کو';
  }

  @override
  String yearStoryRoute(String name) {
    return 'روٹ: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return 'میری اوسط رائیڈ کا $times×';
  }

  @override
  String get yearStoryClimbKicker => 'میٹر چڑھائی';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return 'ماؤنٹ ایورسٹ کا $times×';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return 'ماؤنٹ ایورسٹ کا $percent%';
  }

  @override
  String get yearStoryLeanKicker => 'سب سے گہرا جھکاؤ';

  @override
  String get yearStoryLeanNote => 'GPS سے اندازہ';

  @override
  String yearStoryBikeShare(String count, String total) {
    return 'میری $total میں سے $count رائیڈز';
  }

  @override
  String get yearStoryGrowthKicker => 'لیول اپ';

  @override
  String yearStoryGrowthMore(String year) {
    return '$year سے زیادہ کلومیٹر';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return '$year میں اس وقت تک سے زیادہ کلومیٹر';
  }

  @override
  String get yearStoryMute => 'میوزک بند کریں';

  @override
  String get yearStoryUnmute => 'میوزک چلائیں';

  @override
  String get yearStoryNext => 'اگلا صفحہ';

  @override
  String get yearStoryPrevious => 'پچھلا صفحہ';

  @override
  String get yearStoryReplay => 'دوبارہ چلائیں';

  @override
  String get yearStoryChooseYear => 'سال چنیں';

  @override
  String get yearStoryShareSlide => 'یہ شیئر کریں';

  @override
  String get yearStoryVideoKicker => 'ایک چیز اور';

  @override
  String get yearStoryVideoTitle => 'آپ کا پورا سال، ایک ویڈیو میں';

  @override
  String yearStoryVideoBody(String seconds) {
    return 'میوزک کے ساتھ $seconds سیکنڈ، Reels، Shorts اور Status کے سائز میں۔';
  }

  @override
  String get yearStoryVideoCreate => 'ویڈیو بنائیں';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'آپ کی ویڈیو بن رہی ہے… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'یہ اسکرین کھلی رکھیں۔';

  @override
  String get yearStoryVideoShare => 'ویڈیو شیئر کریں';

  @override
  String get yearStoryVideoSave => 'تصویروں میں محفوظ کریں';

  @override
  String get yearStoryVideoSaved => 'ویڈیو آپ کی تصویروں میں محفوظ ہو گئی۔';

  @override
  String get yearStoryVideoFailed => 'ویڈیو نہیں بن سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get analyticsTapForDetails => 'تفصیل کے لیے چارٹ پر ٹیپ کریں';

  @override
  String get insightNotEnoughData => 'اس مدت میں ابھی رائیڈز کافی نہیں۔';

  @override
  String insightTrendUp(String percent) {
    return 'پچھلی مدت سے $percent% زیادہ۔';
  }

  @override
  String insightTrendDown(String percent) {
    return 'پچھلی مدت سے $percent% کم۔';
  }

  @override
  String get insightTrendFlat => 'تقریباً پچھلی مدت جتنا۔';

  @override
  String insightPeakValue(String value, String date) {
    return 'سب سے زیادہ $value رہا، $date کو۔';
  }

  @override
  String insightPeakHour(String hour) {
    return 'آپ اکثر $hour کے آس پاس رائیڈ کرتے ہیں۔';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'آپ سب سے زیادہ رائیڈ $day کو کرتے ہیں۔';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return 'آپ کے فاصلے کا $percent% $bike پر ہے۔';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'آپ نے لگاتار $current دن رائیڈ کی ہے۔ آپ کا ریکارڈ $longest ہے۔';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'لگاتار رائیڈ کے دنوں کا آپ کا ریکارڈ $longest ہے۔';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'آپ کی سب سے لمبی رائیڈ $value کی تھی، $date کو۔';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$total میں سے $clean رائیڈز میں ایسا ایک بار بھی نہیں ہوا۔';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'آپ کی رائیڈ کا $percent% وقت رکے ہوئے گزرا۔';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'آپ کا سب سے گہرا جھکاؤ تقریباً $value تھا، $date کو۔ یہ GPS سے اندازہ ہے، اس لیے اسے موٹا حساب سمجھیں۔';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈز',
      one: '1 رائیڈ',
    );
    return 'آپ نے $_temp0 میں کل $value چڑھائی کی۔';
  }

  @override
  String get cropPhoto => 'تصویر کراپ کریں';

  @override
  String get free => 'فری';

  @override
  String get couldNotOpenThat => 'وہ تصویر نہیں کھل سکی۔';

  @override
  String get couldNotSaveCropped => 'کراپ کی ہوئی تصویر محفوظ نہیں ہو سکی۔';

  @override
  String get done => 'ہو گیا';

  @override
  String get rotate => 'گھمائیں';

  @override
  String get pleaseDescribeProblemBefore => 'بھیجنے سے پہلے مسئلہ لکھیں۔';

  @override
  String get couldNotSendReport => 'رپورٹ نہیں بھیجی جا سکی۔ دوبارہ کوشش کریں۔';

  @override
  String get describeWhatHappenedUid =>
      'لکھیں کہ کیا ہوا۔ آپ کا UID اور ایپ ورژن خود شامل ہو جاتا ہے۔';

  @override
  String get eGMessagesWouldnt =>
      'مثلاً \"میسج نہیں جا رہے تھے، اجازت کی خرابی آ رہی تھی۔\"';

  @override
  String get sending => 'بھیجا جا رہا ہے…';

  @override
  String get sendReport => 'رپورٹ بھیجیں';

  @override
  String get startCaps => 'آغاز';

  @override
  String get finishCaps => 'اختتام';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return '$polylineCount میں سے وے پوائنٹ #$selectedPointIndex';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS پوائنٹس • وے پوائنٹس دیکھنے کے لیے روٹ پر ٹیپ کریں';
  }

  @override
  String get saveRouteTitle => 'روٹ محفوظ کریں';

  @override
  String get dragMapMovePin => 'پن ہلانے کے لیے نقشہ گھسیٹیں';

  @override
  String get noRouteRecorded => 'کوئی روٹ ریکارڈ نہیں ہوا';

  @override
  String get sortRecent => 'حالیہ';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'OpenStreetMap سے $count جگہیں امپورٹ ہوئیں',
      one: 'OpenStreetMap سے 1 جگہ امپورٹ ہوئی',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'آپ آف لائن ہیں۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get errTimeout =>
      'بہت دیر لگ رہی ہے۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get errNoPermission => 'آپ کو اسے دیکھنے کی اجازت نہیں۔';

  @override
  String get errNotFound => 'یہ نہیں ملا۔ ہو سکتا ہے ہٹا دیا گیا ہو۔';

  @override
  String get errTooManyRequests =>
      'اس وقت بہت زیادہ رائیڈرز ThrottleIQ استعمال کر رہے ہیں، اس لیے اس کے ڈیٹا بیس پر بوجھ زیادہ ہے۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔';

  @override
  String get overQuotaBar =>
      'اس وقت بہت زیادہ رائیڈرز ThrottleIQ استعمال کر رہے ہیں، اس لیے اس کے ڈیٹا بیس پر بوجھ زیادہ ہے۔ آپ کا ڈیٹا اس فون پر محفوظ ہے اور خود اپ لوڈ ہو جائے گا، عام طور پر ایک دن کے اندر۔';

  @override
  String get errNotReady => 'یہ ابھی تیار نہیں۔ چند منٹ بعد دوبارہ کوشش کریں۔';

  @override
  String get errLoadGeneric =>
      'اسے لوڈ کرنے میں کچھ مسئلہ ہوا۔ دوبارہ کوشش کریں۔';

  @override
  String get errUnknown => 'نامعلوم خرابی ہوئی';

  @override
  String get authUserNotFound =>
      'اس ای میل کا کوئی اکاؤنٹ نہیں ملا۔ پہلے سائن اپ کریں۔';

  @override
  String get authWrongPassword => 'پاس ورڈ غلط ہے۔ دوبارہ کوشش کریں۔';

  @override
  String get authInvalidEmail => 'ای میل ایڈریس درست نہیں۔';

  @override
  String get authUserDisabled => 'یہ اکاؤنٹ بند کر دیا گیا ہے۔';

  @override
  String get authOperationNotAllowed => 'ای میل سے سائن اِن فعال نہیں ہے۔';

  @override
  String get authTooManyRequests =>
      'لاگ اِن کی بہت زیادہ کوششیں ہو گئیں۔ بعد میں دوبارہ کوشش کریں۔';

  @override
  String get authInvalidCredential => 'ای میل یا پاس ورڈ درست نہیں۔';

  @override
  String get authEmailInUse => 'اس ای میل سے پہلے ہی ایک اکاؤنٹ موجود ہے۔';

  @override
  String get authWeakPassword => 'پاس ورڈ کمزور ہے۔ کم از کم 6 حروف لکھیں۔';

  @override
  String get authNetworkFailed => 'نیٹ ورک کی خرابی۔ اپنا انٹرنیٹ چیک کریں۔';

  @override
  String get authAccountExistsDifferent =>
      'اس ای میل سے اکاؤنٹ موجود ہے لیکن سائن اِن کا طریقہ مختلف ہے۔';

  @override
  String get errNetworkFailed =>
      'نیٹ ورک کنکشن نہیں ہو سکا۔ اپنا انٹرنیٹ چیک کریں۔';

  @override
  String get errPermissionDenied =>
      'اجازت نہیں ملی۔ اپنے اکاؤنٹ کی سیٹنگز چیک کریں۔';

  @override
  String get errGeneric => 'کچھ مسئلہ ہو گیا۔ دوبارہ کوشش کریں۔';

  @override
  String get errLocationOff =>
      'لوکیشن بند ہے۔ یہ فیچر استعمال کرنے کے لیے فون کی سیٹنگز میں GPS آن کریں۔';

  @override
  String get errLocationPermission =>
      'اس فیچر کے لیے لوکیشن کی اجازت چاہیے۔ سیٹنگز ← ThrottleIQ میں اجازت دیں۔';

  @override
  String get errLocationGeneric =>
      'آپ کی لوکیشن نہیں مل سکی۔ دیکھیں کہ GPS آن ہے اور دوبارہ کوشش کریں۔';

  @override
  String authGeneric(String error) {
    return 'سائن اِن کی خرابی: $error';
  }

  @override
  String get placeCatFuel => 'پیٹرول';

  @override
  String get placeCatGarage => 'ورکشاپ';

  @override
  String get placeCatParts => 'پارٹس';

  @override
  String get placeCatAiCamera => 'AI کیمرہ';

  @override
  String get placeCatPolice => 'پولیس ناکہ';

  @override
  String get placeCatRecreation => 'سیر و تفریح';

  @override
  String get greetLateNight1 => 'آدھی رات کی رائیڈ، ہاں؟';

  @override
  String get greetLateNight2 => 'اس وقت سڑکیں آپ کی ہیں۔';

  @override
  String get greetLateNight3 => 'نیند نہیں آ رہی؟ ایک رائیڈ لگا لیں۔';

  @override
  String greetLateNight4(String name) {
    return 'خالی سڑکیں، $name۔';
  }

  @override
  String get greetLateNight5 => 'باہر آپ کے سوا کوئی نہیں۔';

  @override
  String get greetEarlyMorning1 => 'ٹریفک سے پہلے نکل جائیں۔';

  @override
  String get greetEarlyMorning2 => 'ٹھنڈا انجن، صاف سڑکیں۔';

  @override
  String get greetEarlyMorning3 => 'صبح کی رائیڈ کی بات ہی اور ہے۔';

  @override
  String greetEarlyMorning4(String name) {
    return 'اتنی صبح اٹھ گئے، $name؟';
  }

  @override
  String get greetEarlyMorning5 => 'سب سے پہلے آپ نکلے۔';

  @override
  String greetMorning1(String name) {
    return 'صبح بخیر، $name۔';
  }

  @override
  String get greetMorning2 => 'آپ تیار تو ہم تیار۔';

  @override
  String get greetMorning3 => 'پہلے چائے، پھر موڑ۔';

  @override
  String get greetMorning4 => 'ٹینکی فل، نیا دن۔';

  @override
  String greetMorning5(String name) {
    return 'کہاں چلیں، $name؟';
  }

  @override
  String greetAfternoon1(String name) {
    return 'سلام، $name۔';
  }

  @override
  String get greetAfternoon2 => 'رائیڈ کے لیے اچھا دن ہے۔';

  @override
  String get greetAfternoon3 => 'دھوپ نکلی ہے، سڑکیں بلا رہی ہیں۔';

  @override
  String greetAfternoon4(String name) {
    return 'گھر لمبے راستے سے، $name؟';
  }

  @override
  String get greetAfternoon5 => 'چپکے سے نکلنے کا بہترین وقت۔';

  @override
  String greetEvening1(String name) {
    return 'شام بخیر، $name۔';
  }

  @override
  String get greetEvening2 => 'سنہری شام۔ نکل پڑیں۔';

  @override
  String greetEvening3(String name) {
    return 'غروب کی رائیڈ، $name؟';
  }

  @override
  String get greetEvening4 => 'کام ختم۔ ہیلمٹ پہنیں۔';

  @override
  String get greetEvening5 => 'دن کی سب سے خوبصورت روشنی۔';

  @override
  String get greetNight1 => 'رات کا رائیڈر۔';

  @override
  String get greetNight2 => 'سونے سے پہلے ایک اور؟';

  @override
  String greetNight3(String name) {
    return 'سنسان سڑکیں، $name۔';
  }

  @override
  String get greetNight4 => 'ٹھنڈی ہوا، خالی سڑکیں۔';

  @override
  String greetNight5(String name) {
    return 'ہیڈ لائٹ آن، $name۔';
  }

  @override
  String get greetingNameFallback => 'رائیڈر';

  @override
  String get quote0Setup => 'آپ کی رائیڈ،';

  @override
  String get quote0Payoff => 'اب اور اسمارٹ۔';

  @override
  String get quote1Setup => 'دو پہیے،';

  @override
  String get quote1Payoff => 'ایک دھڑکن۔';

  @override
  String get quote2Setup => 'ہر رائیڈ،';

  @override
  String get quote2Payoff => 'ایک کہانی جو لکھنے لائق ہے۔';

  @override
  String get quote3Setup => 'ریس پر بھروسہ،';

  @override
  String get quote3Payoff => 'سڑک کا احترام۔';

  @override
  String get quote4Setup => 'آگے کی سڑک';

  @override
  String get quote4Payoff => 'ہی کافی پلان ہے۔';

  @override
  String get quote5Setup => 'ہوا کے ساتھ چلیں،';

  @override
  String get quote5Payoff => 'سڑک آپ کی ہے۔';

  @override
  String get quote6Setup => 'اسموتھ ہی تیز ہے۔';

  @override
  String get quote6Payoff => 'تیز ہی اسموتھ ہے۔';

  @override
  String get quote7Setup => 'کچھ سڑکیں';

  @override
  String get quote7Payoff => 'بھولتی نہیں۔';

  @override
  String get quote8Setup => 'افق کا پیچھا کریں،';

  @override
  String get quote8Payoff => 'ریڈ لائن کا نہیں۔';

  @override
  String get quote9Setup => 'کلومیٹر چلیں تو';

  @override
  String get quote9Payoff => 'بائیک اپنی بنتی ہے۔';

  @override
  String get quote10Setup => 'ہر گیئر بدلنا';

  @override
  String get quote10Payoff => 'ایک فیصلہ ہے۔';

  @override
  String get quote11Setup => 'دور تک چلیں۔';

  @override
  String get quote11Payoff => 'سمجھداری سے چلیں۔';

  @override
  String get quote12Setup => 'بہترین رائیڈز';

  @override
  String get quote12Payoff => 'بغیر پلان کے شروع ہوتی ہیں۔';

  @override
  String get quote13Setup => 'دو پہیے،';

  @override
  String get quote13Payoff => 'بے شمار سڑکیں۔';

  @override
  String get quote14Setup => 'چلتے رہنا بھی';

  @override
  String get quote14Payoff => 'ایک آزادی ہے۔';

  @override
  String get quote15Setup => 'سڑک کو پڑھیں';

  @override
  String get quote15Payoff => 'اس سے پہلے کہ وہ آپ کو پڑھے۔';

  @override
  String get noRatingsYet => 'ابھی کوئی ریٹنگ نہیں';

  @override
  String get statusOverdue => 'وقت گزر گیا';

  @override
  String get statusOk => 'ٹھیک';

  @override
  String get crashSuspectedBadge => 'ممکنہ حادثہ';

  @override
  String scoreValue(int score) {
    return 'اسکور $score';
  }

  @override
  String get activePill => 'ایکٹو';

  @override
  String get captionLabel => 'کیپشن';

  @override
  String get commentsLabel => 'کمنٹس';

  @override
  String get ridersLabel => 'رائیڈرز';

  @override
  String get rankNewRider => 'نیا رائیڈر';

  @override
  String get rankWeekendRider => 'ویک اینڈ رائیڈر';

  @override
  String get rankSteadyCruiser => 'پرسکون کروزر';

  @override
  String get rankRoadRegular => 'سڑک کا ساتھی';

  @override
  String get rankSeasonedRider => 'تجربہ کار رائیڈر';

  @override
  String get rankRoadMaster => 'روڈ ماسٹر';

  @override
  String get tiersLabel => 'درجے';

  @override
  String get rankVeteran => 'استاد';

  @override
  String get badgeFamFirstName => 'پہلی رائیڈ';

  @override
  String get badgeFamFirstAbout =>
      'جہاں سے ہر رائیڈر شروع کرتا ہے: آپ کی پہلی ریکارڈ کی ہوئی رائیڈ۔';

  @override
  String get badgeFamFirstReq => 'اپنی پہلی رائیڈ ریکارڈ کریں۔';

  @override
  String get badgeRungFirstRide => 'پہلی رائیڈ';

  @override
  String get badgeFamRidesName => 'رائیڈز';

  @override
  String get badgeFamRidesAbout => 'اب تک آپ نے کل کتنی رائیڈز ریکارڈ کیں۔';

  @override
  String badgeFamRidesReq(String n) {
    return '$n رائیڈز ریکارڈ کریں۔';
  }

  @override
  String get badgeRungRides10 => '10 رائیڈز';

  @override
  String get badgeRungRides25 => '25 رائیڈز';

  @override
  String get badgeRungRides50 => '50 رائیڈز';

  @override
  String get badgeRungRides100 => '100 رائیڈز';

  @override
  String get badgeRungRides250 => '250 رائیڈز';

  @override
  String get badgeFamDistanceName => 'فاصلہ';

  @override
  String get badgeFamDistanceAbout =>
      'آپ کی تمام ریکارڈ کی ہوئی رائیڈز کا کل فاصلہ۔';

  @override
  String badgeFamDistanceReq(String n) {
    return 'کل $n km بائیک چلائیں۔';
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
  String get badgeFamLongRideName => 'سب سے لمبی رائیڈ';

  @override
  String get badgeFamLongRideAbout =>
      'آپ کی سب سے لمبی ریکارڈ کی ہوئی ایک رائیڈ کا فاصلہ۔';

  @override
  String badgeFamLongRideReq(String n) {
    return 'ایک رائیڈ میں $n km طے کریں۔';
  }

  @override
  String get badgeRungLongRide50 => 'دن کا مسافر';

  @override
  String get badgeRungLongRide100 => 'سنچری';

  @override
  String get badgeRungLongRide200 => 'لمبے سفر والا';

  @override
  String get badgeRungLongRide400 => 'ٹورر';

  @override
  String get badgeRungLongRide800 => 'آئرن رائیڈر';

  @override
  String get badgeFamSaddleTimeName => 'سیٹ پر وقت';

  @override
  String get badgeFamSaddleTimeAbout =>
      'آپ کی سب سے دیر تک چلنے والی ایک رائیڈ کا دورانیہ۔';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'ریکارڈنگ ختم کیے بغیر $n گھنٹے رائیڈ کریں۔';
  }

  @override
  String get badgeRungSaddle1h => 'ایک گھنٹہ';

  @override
  String get badgeRungSaddle2h => 'دو گھنٹے';

  @override
  String get badgeRungSaddle4h => 'چار گھنٹے';

  @override
  String get badgeRungSaddle8h => 'آٹھ گھنٹے';

  @override
  String get badgeFamNightName => 'نائٹ رائیڈر';

  @override
  String get badgeFamNightAbout =>
      'وہ رائیڈز جو رات 9 بجے کے بعد یا صبح 4 بجے سے پہلے شروع ہوئیں۔';

  @override
  String badgeFamNightReq(String n) {
    return 'رات 9 سے صبح 4 بجے کے بیچ $n رائیڈز شروع کریں۔';
  }

  @override
  String get badgeRungNight1 => 'اندھیرے کے بعد';

  @override
  String get badgeRungNight5 => 'رات کا رائیڈر';

  @override
  String get badgeRungNight25 => 'چاندنی رائیڈر';

  @override
  String get badgeRungNight50 => 'رات کا راہی';

  @override
  String get badgeFamEarlyName => 'صبح سویرے';

  @override
  String get badgeFamEarlyAbout =>
      'وہ رائیڈز جو صبح 4 سے 7 بجے کے بیچ شروع ہوئیں۔';

  @override
  String badgeFamEarlyReq(String n) {
    return 'صبح 4 سے 7 بجے کے بیچ $n رائیڈز شروع کریں۔';
  }

  @override
  String get badgeRungEarly1 => 'سن رائز رائیڈ';

  @override
  String get badgeRungEarly5 => 'صبح سویرے کا رائیڈر';

  @override
  String get badgeRungEarly25 => 'فجر گشت';

  @override
  String get badgeFamStreakName => 'اسٹریک';

  @override
  String get badgeFamStreakAbout =>
      'سب سے زیادہ لگاتار دن جن میں آپ نے رائیڈ ریکارڈ کی۔';

  @override
  String badgeFamStreakReq(String n) {
    return 'لگاتار $n دن رائیڈ کریں۔';
  }

  @override
  String get badgeRungStreak3 => '3 دن کی اسٹریک';

  @override
  String get badgeRungStreak7 => '7 دن کی اسٹریک';

  @override
  String get badgeRungStreak14 => '14 دن کی اسٹریک';

  @override
  String get badgeRungStreak30 => '30 دن کی اسٹریک';

  @override
  String get badgeFamSmoothName => 'اسموتھ رائیڈنگ';

  @override
  String get badgeFamSmoothAbout =>
      'آپ کا اوسط رائیڈنگ اسکور۔ سخت بریک، تیز ایکسلریشن اور جھٹکے جتنے کم، اسکور اتنا زیادہ۔';

  @override
  String badgeFamSmoothReq(String n) {
    return 'کم از کم 5 رائیڈز میں اوسطاً $n پوائنٹس لیں۔';
  }

  @override
  String get badgeRungSmooth80 => 'سدھے ہاتھ';

  @override
  String get badgeRungSmoothOperator => 'اسموتھ رائیڈر';

  @override
  String get badgeRungSmooth95 => 'ریشم';

  @override
  String get badgeRungSmooth98 => 'بالکل آسان';

  @override
  String get badgeUnitRides => 'رائیڈز';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'گھنٹے';

  @override
  String get badgeUnitDays => 'دن';

  @override
  String get badgeUnitPts => 'پوائنٹس';

  @override
  String get badgeTierBronze => 'برانز';

  @override
  String get badgeTierSilver => 'سلور';

  @override
  String get badgeTierGold => 'گولڈ';

  @override
  String get badgeTierPlatinum => 'پلاٹینم';

  @override
  String get badgeTierDiamond => 'ڈائمنڈ';

  @override
  String get turnStart => 'آغاز';

  @override
  String get turnSlightLeft => 'ہلکا سا بائیں';

  @override
  String get turnLeft => 'بائیں مڑیں';

  @override
  String get turnSharpLeft => 'تیکھا بائیں';

  @override
  String get turnSlightRight => 'ہلکا سا دائیں';

  @override
  String get turnRight => 'دائیں مڑیں';

  @override
  String get turnSharpRight => 'تیکھا دائیں';

  @override
  String get turnUTurn => 'یو ٹرن لیں';

  @override
  String get turnStraight => 'سیدھا چلتے رہیں';

  @override
  String get turnArrive => 'آپ پہنچ گئے';

  @override
  String get compassNorth => 'شمال';

  @override
  String get compassNorthEast => 'شمال مشرق';

  @override
  String get compassEast => 'مشرق';

  @override
  String get compassSouthEast => 'جنوب مشرق';

  @override
  String get compassSouth => 'جنوب';

  @override
  String get compassSouthWest => 'جنوب مغرب';

  @override
  String get compassWest => 'مغرب';

  @override
  String get compassNorthWest => 'شمال مغرب';

  @override
  String turnHead(String direction) {
    return '$direction کی طرف چلیں';
  }

  @override
  String get notifChannelCrash => 'حادثے کے الرٹس';

  @override
  String get notifChannelCrashDesc =>
      'تب نظر آتا ہے جب ThrottleIQ کو لگے کہ شاید آپ کا حادثہ ہوا ہے۔ اسے بند نہ کریں۔';

  @override
  String get notifChannelRides => 'رائیڈ کی تصدیق';

  @override
  String get notifChannelRidesDesc =>
      'پوچھتا ہے کہ آٹو ڈیٹیکٹڈ رائیڈ کس بائیک پر تھی۔';

  @override
  String get notifChannelDigest => 'ہفتہ وار خلاصہ';

  @override
  String get notifChannelDigestDesc => 'آپ کی رائیڈنگ کا ہفتہ وار خلاصہ۔';

  @override
  String get notifCrashTitle => 'حادثے کا پتا چلا';

  @override
  String notifCrashBody(int seconds) {
    return 'اگر آپ ٹھیک ہیں تو $seconds سیکنڈ کے اندر \"میں ٹھیک ہوں\" پر ٹیپ کریں۔ ThrottleIQ آپ کی طرف سے کسی سے رابطہ نہیں کرتا۔';
  }

  @override
  String get notifImOk => 'میں ٹھیک ہوں';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'رائیڈ کا پتا چلا — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'ہم نے اسے $bike میں درج کیا ہے۔ تصدیق کرنے یا بدلنے کے لیے ٹیپ کریں۔';
  }

  @override
  String get notifRecordingStoppedTitle => 'ریکارڈنگ رک گئی';

  @override
  String get notifRecordingStoppedBody =>
      'آپ کے فون نے رائیڈ کے بیچ میں ThrottleIQ کو بند کر دیا۔ رائیڈ جاری رکھنے کے لیے ٹیپ کریں۔';

  @override
  String get notifForgottenRideTitle => 'ابھی بھی رائیڈ پر ہیں؟';

  @override
  String notifForgottenRideBody(String time) {
    return 'آپ کی بائیک $time سے نہیں ہلی۔ رائیڈ وہیں ختم کرنے کے لیے ThrottleIQ کھولیں۔';
  }

  @override
  String get notifRecordingIdleBody =>
      'آپ کی رائیڈ کچھ دیر سے آگے نہیں بڑھی، اس لیے ریکارڈنگ رک گئی۔ ختم کرنے کے لیے ThrottleIQ کھولیں۔';

  @override
  String get notifConfirm => 'تصدیق کریں';

  @override
  String get notifDigestTitle => 'آج سڑک پر';

  @override
  String get notifDigestTap => 'اپنا دن دیکھنے کے لیے ٹیپ کریں۔';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides رائیڈز',
      one: '1 رائیڈ',
    );
    return '$_temp0، $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count کی بائیک کی تصدیق باقی',
      one: '1 کی بائیک کی تصدیق باقی',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'استعمال کے گمنام اعداد و شمار شیئر کریں';

  @override
  String get shareUsageStatsDesc =>
      'کون سی اسکرینیں استعمال ہوئیں اور چند اہم قدم، جیسے رائیڈ شروع کرنا۔ آپ کی لوکیشن، رائیڈز، میسجز یا نام کبھی نہیں — اور کوئی اشتہار بھی نہیں۔';

  @override
  String get safeQrPrintAction => 'اسٹیکر پرنٹ کریں';

  @override
  String get safeQrStickerTitle => 'ایمرجنسی میڈیکل معلومات';

  @override
  String get safeQrStickerCaption =>
      'کسی بھی فون کے کیمرے سے اسکین کریں۔ آف لائن چلتا ہے۔';

  @override
  String get safeQrPrintFailed => 'پرنٹ کی اسکرین نہیں کھل سکی۔';

  @override
  String get feedSortHot => 'مقبول';

  @override
  String get joinRideBadCode => 'اس کوڈ کی کوئی رائیڈ نہیں۔';

  @override
  String get joinRideAlreadyEnded => 'یہ رائیڈ ختم ہو چکی ہے۔';

  @override
  String get joinRideFull => 'اس رائیڈ میں جگہ نہیں۔';

  @override
  String get joinRideRemoved =>
      'رائیڈ بنانے والے نے آپ کو اس رائیڈ سے ہٹا دیا ہے۔';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'آپ ایک وقت میں صرف $max دوستوں کے ساتھ رائیڈ کر سکتے ہیں۔';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'ساتھ رائیڈ کے لیے کم از کم 1 رائیڈر چنیں۔';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'کم از کم $min رائیڈرز چنیں، ابھی $short اور چاہییں۔';
  }

  @override
  String get usernameRuleError =>
      'یوزر نیم 3-20 حروف کا ہو: انگلش حروف، نمبر یا انڈر اسکور۔';

  @override
  String get groupRideTalkButton => 'گروپ ٹاک';

  @override
  String get groupRideLiveBannerTitle => 'آپ لائیو گروپ رائیڈ پر ہیں';

  @override
  String get groupRideLiveBannerAction => 'پش ٹو ٹاک کھولیں';

  @override
  String get groupRideRideStats => 'رائیڈ کے اعداد';

  @override
  String get maintSettingsTitle => 'مینٹیننس سیٹنگز';

  @override
  String get maintCustomizeChecks => 'اپنے چیک سیٹ کریں';

  @override
  String get maintCustomizeChecksSubtitle =>
      'چنیں کہ کیا ٹریک کرنا ہے اور کتنے وقفے سے';

  @override
  String get maintSyncOdometer => 'میٹر سنک کریں';

  @override
  String get maintSyncOdometerSubtitle => 'ایپ کو بائیک کی اصل ریڈنگ سے ملائیں';

  @override
  String get maintResetLogSubtitle => 'کئی آئٹمز ایک ساتھ سروس شدہ درج کریں';

  @override
  String get maintDistanceUnits => 'فاصلے کی اکائی';

  @override
  String get currencyTitle => 'کرنسی';

  @override
  String get currencyHint => 'صرف علامت بدلتی ہے، رقم تبدیل نہیں ہوتی۔';

  @override
  String get maintRunningCosts => 'چلانے کا خرچہ';

  @override
  String get maintRunningCostsEmpty =>
      'پیٹرول کی قیمت، ایوریج اور سروس کے خرچے لکھیں اور دیکھیں ہر رائیڈ کتنے کی پڑتی ہے';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost فی $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'فی لیٹر قیمت';

  @override
  String get maintFuelPricePerGallon => 'فی گیلن قیمت';

  @override
  String get maintAverageMileage => 'پیٹرول ایوریج';

  @override
  String get maintServiceCosts => 'سروس کے خرچے';

  @override
  String get maintServiceCostsHint =>
      'عام خرچہ لکھنے کے لیے آئٹم پر ٹیپ کریں۔ جب آپ خرچے کے ساتھ سروس درج کریں گے تو اس کی جگہ ان کی اوسط استعمال ہوگی۔';

  @override
  String get maintTypicalCost => 'فی سروس عام خرچہ';

  @override
  String get maintTypicalCostHelper =>
      'جب تک آپ اصل خرچے درج نہ کریں، رائیڈ کے خرچے کا اندازہ اسی سے لگتا ہے۔';

  @override
  String maintCostFromHistory(String cost) {
    return 'درج اوسط $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'عام طور پر $cost';
  }

  @override
  String get maintCostNotSet => 'خرچہ نہیں لکھا';

  @override
  String get rideCostTitle => 'رائیڈ کا خرچہ';

  @override
  String get rideCostHint =>
      'پیٹرول کی قیمت، ایوریج اور سروس کے خرچے لکھیں اور دیکھیں یہ رائیڈ آپ کو کتنے کی پڑی۔';

  @override
  String get rideCostSetUp => 'سیٹ کریں';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'اندازہ · $distance km، $perKm/km کے حساب سے';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'اندازہ · $distance mi، $rate کے حساب سے';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'آپ کی عام رائیڈنگ کے مقابلے میں پیٹرول $change (اس رائیڈ کی ٹریفک اور اسپیڈ)';
  }

  @override
  String get partOrderButton => 'آرڈر';

  @override
  String partOrderTitle(String part) {
    return '$part آرڈر کریں';
  }

  @override
  String get partOrderTestingNotice =>
      'یہ فیچر آزمائش میں ہے۔ کوئی اصلی آرڈر نہیں ہوتا اور کوئی پیسے نہیں کٹتے۔';

  @override
  String get partOrderCod => 'کیش آن ڈلیوری';

  @override
  String get partOrderName => 'آپ کا نام';

  @override
  String get partOrderPhone => 'فون نمبر';

  @override
  String get partOrderAddress => 'ڈلیوری کا پتا';

  @override
  String get partOrderQuantity => 'تعداد';

  @override
  String get partOrderRequired => 'ضروری ہے';

  @override
  String get partOrderPlace => 'ڈیمو آرڈر دیں';

  @override
  String get partOrderPlacedTitle => 'ڈیمو آرڈر درج ہو گیا';

  @override
  String get partOrderPlacedBody =>
      'یہ فیچر آزمائش میں ہے۔ کوئی آرڈر نہیں ہوا اور کوئی پیسے نہیں کٹے۔';

  @override
  String get noOtherRidersYet => 'دکھانے کے لیے ابھی کوئی اور رائیڈر نہیں۔';

  @override
  String get loadMore => 'مزید لوڈ کریں';

  @override
  String get loadOlderMessages => 'پرانے میسجز لوڈ کریں';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes منٹ رائیڈنگ';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آپ نے ریکارڈ نہیں کیں',
      one: '1 آپ نے ریکارڈ نہیں کی',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'آج';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈز',
      one: '1 رائیڈ',
      zero: 'ابھی کوئی رائیڈ نہیں',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes منٹ رائیڈنگ · $jamMinutes منٹ ٹریفک میں رکے';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈز شامل ہیں جو آپ نے ریکارڈ نہیں کیں',
      one: '1 رائیڈ شامل ہے جو آپ نے ریکارڈ نہیں کی',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'جن رائیڈز کا پتا چلا وہ آپ کی رائیڈز کی فہرست میں ہیں';

  @override
  String get autoDetectedBadge => 'آٹو ڈیٹیکٹڈ';

  @override
  String get autoDetectedReportHint =>
      'آٹو ڈیٹیکٹڈ رائیڈ۔ مسئلہ رپورٹ کرنے کے لیے ٹیپ کریں۔';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'سخت بریک $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'مٹی یا پانی والی سڑکیں · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'رک رک کر چلنا $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'آپ کی رائیڈنگ کے مطابق: ہر $km';
  }

  @override
  String get addCustomCheck => 'اپنا چیک شامل کریں';

  @override
  String get advanceWarning => 'پہلے سے اطلاع';

  @override
  String get advanceWarningHelper =>
      '\"جلد کرنا ہے\" کب سے دکھے۔ ڈیفالٹ کے لیے خالی چھوڑیں۔';

  @override
  String get allGoodNothingDue => 'سب ٹھیک، ابھی کچھ نہیں کرنا';

  @override
  String allGoodUntil(String date) {
    return '~$date تک سب ٹھیک';
  }

  @override
  String atOdometer(String km) {
    return '$km پر';
  }

  @override
  String get bundleBrakeService => 'بریک سروس';

  @override
  String get bundleChainCare => 'چین کی دیکھ بھال';

  @override
  String get bundleGeneralService => 'جنرل سروس';

  @override
  String get bundleOilChange => 'آئل چینج';

  @override
  String get checkNotTracked =>
      'ٹریک نہیں ہو رہا۔ ریمائنڈر کے لیے اسے \"اپنے چیک سیٹ کریں\" میں آن کریں۔';

  @override
  String comingUpNextDays(int days) {
    return 'آنے والے · اگلے $days دن';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'فی $unit، سب ملا کر';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'پہلا $first ← تازہ $latest · اوسط $avg';
  }

  @override
  String get countingFromBaseline => 'گنتی شروع: ';

  @override
  String get customCheckName => 'چیک کا نام';

  @override
  String get customChecksSection => 'آپ کے اپنے چیک';

  @override
  String daysShort(int days) {
    return '$days دن';
  }

  @override
  String get daysUnit => 'دن';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'اس سے اس وزٹ میں درج تمام $count آئٹمز یہاں اور کلاؤڈ سے ڈیلیٹ ہو جائیں گے۔',
      one: 'اس سے درج کیا ہوا آئٹم یہاں اور کلاؤڈ سے ڈیلیٹ ہو جائے گا۔',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'وزٹ ڈیلیٹ کریں؟';

  @override
  String get doneIt => 'کروا لیا';

  @override
  String dueInDays(int days) {
    return '~$days دن میں';
  }

  @override
  String get dueOverdue => 'وقت گزر گیا';

  @override
  String get dueToday => 'آج کرنا ہے';

  @override
  String get dueTomorrow => 'کل';

  @override
  String get editInterval => 'وقفہ بدلیں';

  @override
  String get editVisitTitle => 'وزٹ ایڈٹ کریں';

  @override
  String everyNDays(int days) {
    return 'ہر $days دن';
  }

  @override
  String get exportFailed => 'سروس ریکارڈ نہیں بن سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get exportNothingYet =>
      'پہلے کوئی سروس درج کریں۔ ابھی ایکسپورٹ کے لیے کچھ نہیں۔';

  @override
  String get exportServiceRecord => 'سروس ریکارڈ ایکسپورٹ کریں';

  @override
  String get exportServiceRecordSubtitle =>
      'ہر وزٹ اور رسید کی PDF، خریدار یا آپ کے مکینک کے لیے';

  @override
  String freeServiceN(int n) {
    return 'فری سروس #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'وارنٹی میں $count فری سروسز:',
      one: 'وارنٹی میں 1 فری سروس:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'گیلری';

  @override
  String groupAllGood(int count) {
    return 'سب ٹھیک · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'آنے والے · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'توجہ چاہیے · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'یہ چیک کریں · $count';
  }

  @override
  String get intervalDaysLabel => 'یا ہر (دن)';

  @override
  String get intervalNeedKmOrDays => 'فاصلہ، دن یا دونوں لکھیں';

  @override
  String get intervalSection => 'وقفہ';

  @override
  String get intervalSourceTemplate => 'آپ کی بائیک کے شیڈول سے';

  @override
  String get intervalSourceUser => 'آپ کا سیٹ کیا ہوا';

  @override
  String get intervalWhicheverFirst => 'جو پہلے پورا ہو، تب کرنا ہے۔';

  @override
  String get itemHistory => 'ہسٹری';

  @override
  String lastServiceLine(String details) {
    return 'آخری: $details';
  }

  @override
  String get lastServicedLabel => 'آخری بار: ';

  @override
  String limitsByDate(String date) {
    return '$date تک';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km یا $date، جو پہلے ہو';
  }

  @override
  String get logItNow => 'ابھی درج کریں';

  @override
  String get logVisitTitle => 'وزٹ درج کریں';

  @override
  String get maintAdaptSubtitle =>
      'رک رک کر چلنے والی ٹریفک، سخت بریک اور خراب سڑکوں کے لیے وقفے کم کریں';

  @override
  String get maintAdaptTitle => 'میری رائیڈنگ کے مطابق کریں';

  @override
  String maintAlertDueSoon(String item) {
    return '$item: جلد کرنا ہے';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item: وقت گزر گیا';
  }

  @override
  String get maintDueToday => 'آج کرنا ہے';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن باقی',
      one: '1 دن باقی',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km باقی';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km یا $days دن باقی، جو پہلے ہو';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن پہلے کرنا تھا',
      one: 'کل کرنا تھا',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return '$km اوپر ہو گئے';
  }

  @override
  String get maintRemindersSubtitle =>
      'جب کوئی کام کرنا ہو، اور کاغذات کی میعاد ختم ہونے سے پہلے، مجھے بتائیں';

  @override
  String get maintRemindersTitle => 'مینٹیننس ریمائنڈر';

  @override
  String get maintScheduleNotSet =>
      'سیٹ نہیں۔ اپنی بائیک کا شیڈول چننے کے لیے ٹیپ کریں';

  @override
  String get maintScheduleTitle => 'شیڈول اور سڑکوں کی حالت';

  @override
  String get maintUnknownStatus => 'ابھی معلوم نہیں۔ لکھیں کہ آخری بار کب ہوا';

  @override
  String get markFixed => 'ٹھیک ہو گیا';

  @override
  String get moneyTitle => 'چلانے کا خرچہ';

  @override
  String nextDueLine(String item, String when) {
    return 'اگلا: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'اگلی باری: $item';
  }

  @override
  String get notSure => 'پکا نہیں';

  @override
  String get notifChannelMaintenance => 'مینٹیننس';

  @override
  String get notifChannelMaintenanceDesc =>
      'سروس کے ریمائنڈر اور کاغذات کی میعاد';

  @override
  String get odometerAtThatTime => 'اس وقت کی میٹر ریڈنگ';

  @override
  String get oilBrandLabel => 'کون سا آئل ڈالا';

  @override
  String get oilDetails => 'انجن آئل';

  @override
  String get oilGradeFull => 'فل سنتھیٹک';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'تقریباً ہر $km $unit یا $days دن بعد بدلیں';
  }

  @override
  String get oilGradeMineral => 'منرل';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'اگلا آئل چینج $km $unit یا $days دن پر سیٹ';
  }

  @override
  String get oilGradeSemi => 'سیمی سنتھیٹک';

  @override
  String get oneOffJob => 'کچھ اور (ایک بار کا کام)';

  @override
  String get orJoiner => ' یا ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc کی میعاد ختم ہو گئی';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc کی میعاد $days دن میں ختم ہو رہی ہے';
  }

  @override
  String get paperworkDrivingLicence => 'ڈرائیونگ لائسنس';

  @override
  String get paperworkEmpty =>
      'اپنا ٹوکن ٹیکس، انشورنس اور دوسرے کاغذات شامل کریں تاکہ میعاد ختم ہونے سے پہلے یاد دلایا جائے۔';

  @override
  String get paperworkEmptyAbroad =>
      'اپنا ٹوکن ٹیکس، انشورنس اور دوسرے کاغذات شامل کریں تاکہ میعاد ختم ہونے سے پہلے یاد دلایا جائے۔';

  @override
  String paperworkExpiredOn(String date) {
    return '$date کو میعاد ختم ہوئی';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'میعاد $date تک · $days دن باقی';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'میعاد $date تک';
  }

  @override
  String get paperworkFitness => 'فٹنس سرٹیفکیٹ';

  @override
  String get paperworkInspection => 'فٹنس سرٹیفکیٹ';

  @override
  String get paperworkInsurance => 'انشورنس';

  @override
  String get paperworkPickExpiry => 'میعاد کی تاریخ چنیں';

  @override
  String get paperworkRegistration => 'رجسٹریشن';

  @override
  String get paperworkRoadTax => 'ٹوکن ٹیکس';

  @override
  String get paperworkTaxToken => 'ٹوکن ٹیکس';

  @override
  String get paperworkTitle => 'کاغذات';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'سروس $maint + پیٹرول $fuel';
  }

  @override
  String get pickDateOptional => 'تاریخ (اختیاری)';

  @override
  String get precheckAllGood => 'سب ٹھیک';

  @override
  String get precheckChain => 'چین';

  @override
  String get precheckChainHint =>
      'تقریباً 2–3 cm ڈھیلی، لیوب لگی، کہیں سے ٹائٹ نہیں';

  @override
  String get precheckControls => 'کنٹرولز';

  @override
  String get precheckControlsHint =>
      'بریک، کلچ، ایکسلریٹر اور کیبلز ٹھیک چلتی ہیں';

  @override
  String get precheckInstructions =>
      'بائیک کے گرد چکر لگائیں اور جو چیز ٹھیک نہ ہو اس پر ٹیپ کریں۔ تقریباً 30 سیکنڈ۔';

  @override
  String precheckIssueFlagged(String date) {
    return 'فوری چیک میں نشان لگا · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'آخری بار $days دن پہلے چیک کی',
      one: 'آخری بار کل چیک کی',
      zero: 'آج چیک کی',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'لائٹس';

  @override
  String get precheckLightsHint =>
      'ہیڈ لائٹ، بیک لائٹ، بریک لائٹ، انڈیکیٹر، ہارن';

  @override
  String get precheckNeedsWork => 'توجہ چاہیے';

  @override
  String get precheckNever => '30 سیکنڈ کا چکر، ہفتے میں ایک بار';

  @override
  String get precheckOil => 'آئل اور لیکوڈ';

  @override
  String get precheckOilHint =>
      'شیشے میں آئل کا لیول، کوئی لیک نہیں، بریک آئل MIN سے اوپر';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مسئلے محفوظ کریں',
      one: '1 مسئلہ محفوظ کریں',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'اسٹینڈ';

  @override
  String get precheckStandsHint =>
      'سائیڈ اور ڈبل اسٹینڈ خود واپس اوپر جاتے ہیں';

  @override
  String get precheckTires => 'ٹائر اور وہیل';

  @override
  String get precheckTiresHint => 'ہوا، گڈی، کوئی کٹ یا ابھار نہیں';

  @override
  String get precheckTitle => 'فوری چیک';

  @override
  String projectedDue(String date, String when) {
    return 'اندازاً: $date ($when)';
  }

  @override
  String get quickPicks => 'فوری انتخاب';

  @override
  String get receiptLabel => 'رسید';

  @override
  String get receiptPickFailed => 'وہ تصویر نہیں لگ سکی۔';

  @override
  String get remindMeLater => 'بعد میں یاد دلائیں';

  @override
  String get removeCheck => 'چیک ہٹائیں';

  @override
  String get ridingProfileNormal => 'زیادہ تر پکی سڑکیں';

  @override
  String get ridingProfileNormalHelper => 'شہر اور ہائی وے کی ٹھیک ٹھاک سڑکیں۔';

  @override
  String get ridingProfileSevere => 'مٹی، پانی یا ٹوٹی سڑکیں';

  @override
  String get ridingProfileSevereHelper =>
      'تعمیراتی مٹی، پانی کھڑی گلیاں، گاؤں کی خراب سڑکیں۔ ایئر فلٹر اور چین کی باری جلدی آتی ہے۔';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن باقی',
      one: '1 دن باقی',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km باقی';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km یا $days دن باقی';
  }

  @override
  String rowOverBy(String km) {
    return '$km اوپر';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن اوپر',
      one: '1 دن اوپر',
      zero: 'آج کرنا ہے',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'وزٹ محفوظ کریں · $count آئٹمز';
  }

  @override
  String get scheduleApproximate => 'اندازاً';

  @override
  String get scheduleVerified => 'مینوئل سے';

  @override
  String get serviceRecordColCost => 'خرچہ';

  @override
  String get serviceRecordColDate => 'تاریخ';

  @override
  String get serviceRecordColOdometer => 'میٹر ریڈنگ';

  @override
  String get serviceRecordColShop => 'ورکشاپ';

  @override
  String get serviceRecordColWork => 'کیا کام ہوا';

  @override
  String get serviceRecordFooter =>
      'مالک کے اپنے ریکارڈ سے ThrottleIQ کے ذریعے بنایا گیا';

  @override
  String serviceRecordGenerated(String date) {
    return '$date کو بنایا گیا';
  }

  @override
  String get serviceRecordTitle => 'سروس ریکارڈ';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count وزٹس',
      one: '1 وزٹ',
    );
    return '$_temp0 · کل $total';
  }

  @override
  String get serviceVisit => 'سروس وزٹ';

  @override
  String get setLastDone => 'آخری بار کب ہوا';

  @override
  String get setLastDoneHelper =>
      'موٹا اندازہ بھی ٹھیک ہے۔ گنتی بس یہاں سے شروع ہوتی ہے۔';

  @override
  String setLastDoneTitle(String item) {
    return '$item آخری بار کب ہوا؟';
  }

  @override
  String get setupCardBody =>
      'اپنی بائیک کا شیڈول چنیں اور بتائیں آئل آخری بار کب بدلا، پھر ہر تاریخ اصل حساب سے آئے گی۔';

  @override
  String get setupCardTitle => 'مینٹیننس سیٹ کریں';

  @override
  String get setupLastOilQuestion => 'آئل آخری بار کب بدلا؟';

  @override
  String get setupOilLabel => 'انجن آئل';

  @override
  String get setupOilUnknown => 'مجھے نہیں معلوم';

  @override
  String get setupOthersSame => 'باقی سب کام بھی اسی سروس میں ہوئے تھے';

  @override
  String get setupResetIntervals => 'ہر چیک کے لیے اسی شیڈول کے وقفے لگائیں';

  @override
  String get setupResetIntervalsHelper =>
      'آپ کے بدلے ہوئے وقفوں کی جگہ لے لیتا ہے۔ بند رکھیں تو آپ کی تبدیلیاں رہتی ہیں۔';

  @override
  String get setupRoadsLabel => 'آپ کی سڑکیں';

  @override
  String get setupSave => 'محفوظ کریں اور میری مینٹیننس دکھائیں';

  @override
  String get setupScheduleLabel => 'سروس شیڈول';

  @override
  String get setupTelemetryNote =>
      'ٹریفک اور بریک آپ کی رائیڈز سے ناپی جاتی ہیں۔ آپ اسے سیٹنگز میں بند کر سکتے ہیں۔';

  @override
  String get setupTitle => 'مینٹیننس سیٹ اپ';

  @override
  String get shopKindAuthorized => 'سروس سینٹر';

  @override
  String get shopKindLocal => 'لوکل مکینک';

  @override
  String get shopKindSelf => 'خود کیا';

  @override
  String get shopNameHint => 'مثلاً رحیم موٹرز، Honda سروس سینٹر';

  @override
  String get shopNameLabel => 'کہاں';

  @override
  String get showAllItems => 'تمام آئٹمز دکھائیں';

  @override
  String showMoreVisits(int count) {
    return '$count مزید دکھائیں';
  }

  @override
  String get showTrackedOnly => 'صرف ٹریک والے دکھائیں';

  @override
  String snoozedFor(int days) {
    return 'ٹھیک ہے، $days دن بعد پھر آئے گا۔';
  }

  @override
  String get spendOil => 'انجن آئل اور فلٹر';

  @override
  String get spendParts => 'دوسرے پارٹس اور کام';

  @override
  String get spendVisits => 'سروس (الگ الگ نہیں)';

  @override
  String get spentLast12Months => 'پچھلے 12 مہینوں کا خرچہ';

  @override
  String get statusUnknown => 'نامعلوم';

  @override
  String get today => 'آج';

  @override
  String get undo => 'واپس لیں';

  @override
  String get upNext => 'اگلی باری';

  @override
  String get visitDetails => 'وزٹ کی تفصیل';

  @override
  String get visitPickSomething =>
      'جو کام ہوا اس میں سے کم از کم ایک پر ٹک لگائیں۔';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آئٹمز درج ہوئے',
      one: '1 آئٹم درج ہوا',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'کل بل (اختیاری)';

  @override
  String get visitUpdated => 'وزٹ اپ ڈیٹ ہو گیا';

  @override
  String get warnDaysBefore => 'کتنے دن پہلے';

  @override
  String warnKmBefore(String unit) {
    return 'کتنے $unit پہلے';
  }

  @override
  String get whatWasDone => 'کیا کام ہوا';

  @override
  String get odometerPhotoHelper => 'تصویر میں جو ریڈنگ نظر آ رہی ہے وہ لکھیں۔';

  @override
  String get forumPulse => 'تازہ';

  @override
  String get forumHubs => 'ہبز';

  @override
  String get pulseFilterAll => 'سب';

  @override
  String get pulseFilterMyBikes => 'میری بائیکس';

  @override
  String get pulseFilterHelp => 'مدد اور حل';

  @override
  String get pulseFilterDiy => 'خود مرمت گائیڈز';

  @override
  String get pulseFilterMostVoted => 'سب سے زیادہ ووٹ';

  @override
  String get pulseFilterSaved => 'محفوظ';

  @override
  String get pulseEmptyTitle => 'یہاں ابھی خاموشی ہے';

  @override
  String get pulseEmptyBody =>
      'کچھ ہبز فالو کریں یا گیراج میں اپنی بائیک شامل کریں، ان کی تازہ باتیں یہاں آئیں گی۔';

  @override
  String get pulseExploreHubs => 'ہبز دیکھیں';

  @override
  String get pulseNoPostsYet =>
      'آپ کے ہبز میں ابھی کوئی بات نہیں۔ آپ شروع کریں!';

  @override
  String get pulseNoMatches => 'اس فلٹر میں ابھی کوئی پوسٹ نہیں۔';

  @override
  String get pulseNoSaved =>
      'کسی پوسٹ کو یہاں محفوظ کرنے کے لیے اس کے بک مارک پر ٹیپ کریں۔';

  @override
  String get savePost => 'پوسٹ محفوظ کریں';

  @override
  String get unsavePost => 'محفوظ سے ہٹائیں';

  @override
  String get searchForumsHint => 'فورمز، برانڈز، رائیڈرز تلاش کریں';

  @override
  String get startDiscussion => 'بات شروع کریں';

  @override
  String get createRiderClub => 'کلب بنائیں';

  @override
  String get yourGarageHubs => 'آپ کا گیراج';

  @override
  String get garageHubEmpty =>
      'گیراج میں اپنی بائیک شامل کریں، پھر صرف مالکان کے لیے مسئلوں کے حل اور ٹیوننگ کی باتیں کھل جائیں گی۔';

  @override
  String get openGarage => 'گیراج کھولیں';

  @override
  String get askOwners => 'مالکان سے پوچھیں';

  @override
  String get browseModelBoard => 'بورڈ دیکھیں';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تھریڈز',
      one: '1 تھریڈ',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'برانڈ زون';

  @override
  String get openPaddock => 'زون کھولیں';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رائیڈرز',
      one: '1 رائیڈر',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'موضوعات کے بورڈ';

  @override
  String get communityClubs => 'رائیڈر کلب';

  @override
  String get clubMaintainerBadge => 'منتظم';

  @override
  String get boardWrenchBench => 'پانا چابی';

  @override
  String get boardWrenchBenchBlurb => 'مینٹیننس، سروس، خود مرمت';

  @override
  String get boardSparkPlug => 'اسپارک پلگ کارنر';

  @override
  String get boardSparkPlugBlurb => 'الیکٹرک، بیٹری، ECU ٹیوننگ';

  @override
  String get boardApexLab => 'ایپکس لیب';

  @override
  String get boardApexLabBlurb => 'رائیڈنگ کی مہارت، ٹریک ڈے، موڑ کاٹنا';

  @override
  String get boardTwoStroke => 'ٹو اسٹروک دھواں';

  @override
  String get boardTwoStrokeBlurb => 'کلاسک 2T، کاربوریٹر، پری مکس';

  @override
  String get boardEngineRebuild => 'انجن اوور ہال';

  @override
  String get boardEngineRebuildBlurb => 'ہیڈ، کرینک، خراد کا کام';

  @override
  String get boardOilReviews => 'آئل ریویوز';

  @override
  String get boardOilReviewsBlurb => 'انجن آئل، گریڈ، بدلنے کا وقفہ';

  @override
  String get boardDirtTrails => 'کچے راستے';

  @override
  String get boardDirtTrailsBlurb => 'آف روڈ بائیکس اور ٹریل رائیڈنگ';

  @override
  String get boardMileageLab => 'ایوریج لیب';

  @override
  String get boardMileageLabBlurb => 'پیٹرول ایوریج کے ٹوٹکے اور اصل اعداد';

  @override
  String openBrandForumNamed(String brand) {
    return '\"$brand\" برانڈ کا فورم کھولیں';
  }

  @override
  String get forumPostTypeLabel => 'پوسٹ کی قسم';

  @override
  String get forumPostTypeTroubleshoot => 'مسئلہ اور حل';

  @override
  String get forumPostTypeDiyGuide => 'خود مرمت گائیڈ';

  @override
  String get forumPostTypeGearReview => 'گیئر ریویو';

  @override
  String get forumPostTypeGeneral => 'عام';

  @override
  String get forumTagSolved => 'حل ہو گیا';

  @override
  String get forumTagHelpNeeded => 'مدد چاہیے';

  @override
  String get forumTagGuide => 'گائیڈ';

  @override
  String get forumTagGear => 'گیئر';

  @override
  String get forumAttachMyBike => 'اس پوسٹ پر میری بائیک دکھائیں';

  @override
  String get forumNoBikeToAttach =>
      'پوسٹس پر دکھانے کے لیے گیراج میں بائیک شامل کریں۔';

  @override
  String get forumAttachmentRide => 'رائیڈ کا خلاصہ';

  @override
  String get forumAttachmentMaintenance => 'مینٹیننس لاگ';

  @override
  String get forumRemoveAttachment => 'اٹیچمنٹ ہٹائیں';

  @override
  String attachmentSharedFrom(String name) {
    return '$name کے اپنے لاگ سے شیئر کیا گیا۔';
  }

  @override
  String get forumAcceptedSolution => 'منتخب حل';

  @override
  String get forumAcceptSolution => 'بطور حل چنیں';

  @override
  String get forumUnacceptSolution => 'حل سے ہٹائیں';

  @override
  String get forumMarkSolved => 'مسئلہ حل ہو گیا';

  @override
  String get forumReopen => 'دوبارہ کھولیں';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'حل اپ ڈیٹ نہیں ہو سکا: $e';
  }

  @override
  String get shareToForum => 'فورم پر شیئر کریں';

  @override
  String rideAttachmentTitle(String date) {
    return '$date کی رائیڈ';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'تصویریں لگائیں ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count پوسٹس',
      one: '1 پوسٹ',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'تصویر اپ لوڈ نہیں ہو سکی: $e';
  }

  @override
  String get chatTyping => 'لکھ رہے ہیں…';

  @override
  String get signOutFailed => 'سائن آؤٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get deleteAccountFailed =>
      'آپ کا اکاؤنٹ ڈیلیٹ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get deleteAccountOffline =>
      'کنکشن نہیں ہے۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get updateRequiredTitle => 'اپ ڈیٹ ضروری ہے';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ کا یہ ورژن اب سرور کے ساتھ نہیں چلتا۔ ایپ استعمال کرتے رہنے کے لیے تازہ ترین ورژن انسٹال کریں۔';

  @override
  String get updateRequiredAction => 'تازہ ترین ورژن لیں';

  @override
  String get updateRequiredPlayAction => 'Google Play پر اپ ڈیٹ کریں';

  @override
  String get updateRequiredExportRides => 'میری رائیڈز ایکسپورٹ کریں';

  @override
  String get updateRequiredNoRidesToExport =>
      'اس فون پر ایکسپورٹ کے لیے کوئی رائیڈ نہیں۔';

  @override
  String get sideloadBlockedTitle => 'ThrottleIQ کو Google Play سے انسٹال کریں';

  @override
  String get sideloadBlockedBody =>
      'ThrottleIQ کی یہ کاپی Google Play سے انسٹال نہیں ہوئی (مثلاً ڈاؤن لوڈ کی ہوئی یا خود بنائی ہوئی APK)، اس لیے یہ سرور سے نہیں جڑ سکتی۔ اسے Google Play سے انسٹال کریں، یا ڈیمو موڈ میں دیکھ لیں۔';

  @override
  String get sideloadBlockedPlayAction => 'Play Store کھولیں';

  @override
  String get sideloadBlockedTesting =>
      'آپ کے فون پر Google Play نہیں ہے؟ مدد کے لیے ہمیں WhatsApp پر میسج کریں (01327045005)۔';

  @override
  String get sideloadBlockedWhatsAppAction => 'WhatsApp پر میسج کریں';

  @override
  String get sideloadBlockedDemoAction => 'ڈیمو موڈ آزمائیں';

  @override
  String get reauthRequiredTitle => 'تصدیق کریں کہ یہ آپ ہیں';

  @override
  String get reauthRequiredBody =>
      'حفاظت کے لیے، اکاؤنٹ ڈیلیٹ کرنے سے پہلے اپنے پاس ورڈ کی تصدیق کریں۔';

  @override
  String get reauthWrongPassword => 'یہ پاس ورڈ غلط ہے۔';

  @override
  String get reauthFailed =>
      'آپ کی شناخت کی تصدیق نہیں ہو سکی۔ اکاؤنٹ ڈیلیٹ نہیں ہوا۔';

  @override
  String get navGarageLabel => 'گیراج';

  @override
  String get archiveAlsoDelete => 'یہ بھی ڈیلیٹ کریں (اختیاری):';

  @override
  String get archiveOptSharedRides => 'شیئر شدہ رائیڈز';

  @override
  String get archiveOptSharedRidesHint =>
      'اس بائیک کی رائیڈز کمیونٹی فیڈ سے ہٹا دیتا ہے۔';

  @override
  String get archiveOptMiles => 'حساب شدہ فاصلہ';

  @override
  String get archiveOptMilesHint =>
      'اس بائیک کا فاصلہ اور رائیڈز کی گنتی ری سیٹ کرتا ہے۔ رائیڈز آپ کی ہسٹری میں رہتی ہیں۔';

  @override
  String get archiveOptServiceLogs => 'سروس لاگز';

  @override
  String get archiveOptServiceLogsHint =>
      'اس بائیک کی مینٹیننس ہسٹری ڈیلیٹ کرتا ہے۔';

  @override
  String get archiveOptPhotos => 'تصویریں';

  @override
  String get archiveOptPhotosHint =>
      'بائیک کی تصویر اور سروس کی رسیدیں ہٹا دیتا ہے۔';

  @override
  String get archiveBikeConfirm => 'بائیک آرکائیو کریں';

  @override
  String get bikeArchivedTitle => 'بائیک آرکائیو ہو گئی';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike آرکائیو ہو گئی ہے۔ آج سے تین مہینے بعد، $date کو بائیک، اس کی تمام رائیڈز اور لاگز ہمیشہ کے لیے ڈیلیٹ ہو جائیں گے۔ تب تک آپ اسے آرکائیو سے نکال سکتے ہیں، اس کے ڈیٹا کی کاپی ڈاؤن لوڈ کر سکتے ہیں، یا ابھی ڈیلیٹ کر سکتے ہیں۔';
  }

  @override
  String get downloadLocalCopy => 'فون پر کاپی ڈاؤن لوڈ کریں';

  @override
  String get deleteNowAction => 'ابھی ڈیلیٹ کریں';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days دن',
      one: '1 دن',
      zero: 'ایک دن سے کم',
    );
    return '$_temp0 میں ڈیلیٹ ہوگی';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'ایکسپورٹ نہیں ہو سکا: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'شیئر شدہ رائیڈز نہیں ہٹ سکیں، اس لیے بائیک آرکائیو نہیں ہوئی۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get badgeHowToEarn => 'کیسے ملے گا';

  @override
  String badgeEarnedOn(String date) {
    return '$date کو ملا';
  }

  @override
  String get badgeEarnedStatus => 'مل گیا';

  @override
  String get badgeLockedStatus => 'لاک';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit باقی';
  }

  @override
  String get badgeShareAction => 'شیئر کریں';

  @override
  String badgeShareText(String badge) {
    return 'مجھے ThrottleIQ پر $badge بیج ملا۔';
  }

  @override
  String get badgeViewDetails => 'تفصیل کے لیے ٹیپ کریں';

  @override
  String tourStepCounter(int current, int total) {
    return '$total میں سے قدم $current';
  }

  @override
  String get tourBack => 'واپس';

  @override
  String get tourNext => 'اگلا';

  @override
  String get tourFinish => 'رائیڈ شروع کریں';

  @override
  String get tourShowMeLive => 'مجھے اسکرین دکھائیں';

  @override
  String get tourRecordTitle => 'تیار ہو جائیں، چلیں';

  @override
  String get tourRecordSubtitle =>
      'سب کچھ ریکارڈ ٹیب سے شروع ہوتا ہے: بائیک چنیں، رائیڈ کا طریقہ چنیں اور چل پڑیں۔';

  @override
  String get tourRecordBikeTitle => 'آپ کی ایکٹو بائیک';

  @override
  String get tourRecordBikeBody =>
      'یہ رائیڈ اسی بائیک میں گنی جاتی ہے جس کا کارڈ اوپر ہے۔ بائیک بدلنے کے لیے اس پر ٹیپ کریں۔';

  @override
  String get tourRecordModeTitle => 'اکیلے یا گروپ';

  @override
  String get tourRecordModeBody =>
      'اکیلے چلیں، یا گروپ رائیڈ شروع کر کے دوستوں کو بلائیں یا شامل ہونے کا کوڈ شیئر کریں۔';

  @override
  String get tourRecordStartTitle => 'شروع کے لیے دبا کر رکھیں';

  @override
  String get tourRecordStartBody =>
      'اسٹارٹ والا دائرہ دبا کر رکھیں، تاکہ غلطی سے ہاتھ لگنے پر رائیڈ شروع نہ ہو۔';

  @override
  String get tourCockpitTitle => 'آپ کا لائیو کاک پٹ';

  @override
  String get tourCockpitSubtitle =>
      'شروع کرتے ہی ایسا کاک پٹ کھلتا ہے جو ایک نظر میں پڑھا جاتا ہے۔';

  @override
  String get tourCockpitLocation => 'ریکارڈ › رائیڈ شروع کریں';

  @override
  String get tourCockpitGaugesTitle => 'ایک نظر میں اسپیڈ';

  @override
  String get tourCockpitGaugesBody =>
      'بڑے حروف میں لائیو اسپیڈ، فاصلہ اور اوسط اسپیڈ، جو ہینڈل پر لگے فون پر بھی پڑھے جائیں۔ جب چاہیں روکیں، جاری رکھیں یا ختم کریں۔';

  @override
  String get tourCockpitShareTitle => 'لائیو لوکیشن شیئر کریں';

  @override
  String get tourCockpitShareBody =>
      'گھر والوں کو لائیو لنک بھیجیں تاکہ وہ آپ کی رائیڈ دیکھ سکیں۔ رائیڈ ختم ہوتے ہی یہ بند ہو جاتا ہے۔';

  @override
  String get tourCockpitSafetyTitle => 'رائیڈ الرٹس';

  @override
  String get tourCockpitSafetyBody =>
      'اوور اسپیڈ، سخت بریک اور تھکاوٹ پر وارننگ ملتی ہے۔ ThrottleIQ ابھی نہ حادثے کا پتا لگاتا ہے، نہ آپ کی طرف سے کسی سے رابطہ کرتا ہے۔';

  @override
  String get tourAutoTitle => 'آٹو ٹریکنگ';

  @override
  String get tourAutoSubtitle =>
      'اسٹارٹ دبانا بھول گئے؟ ThrottleIQ آپ کی رائیڈز کا پتا لگا کر انہیں درج کر سکتا ہے۔';

  @override
  String get tourAutoLocation => 'گیراج › سیٹنگز';

  @override
  String get tourAutoDetectTitle => 'بس ایک بار آن کریں';

  @override
  String get tourAutoDetectBody =>
      'سیٹنگز میں \"رائیڈ کا خود پتا لگائیں\" آن کریں، پھر آپ چلیں گے تو ریکارڈنگ خود شروع ہوگی۔';

  @override
  String get tourAutoFilterTitle => 'چھوٹے سفر چھوڑ دیتا ہے';

  @override
  String get tourAutoFilterBody =>
      'پیدل چلنا اور بہت چھوٹے سفر چھوڑ دیے جاتے ہیں۔ بس یا کار کا سفر پھر بھی ریکارڈ ہو سکتا ہے: اسے ڈیلیٹ کریں تو اس کا فاصلہ آپ کی بائیک سے نکل جاتا ہے۔';

  @override
  String get tourAutoHistoryTitle => 'پتا لگی رائیڈز دیکھیں';

  @override
  String get tourAutoHistoryBody =>
      'جن رائیڈز کا پتا چلا وہ آپ کی رائیڈز کی فہرست میں آتی ہیں۔ چیک یا ڈیلیٹ کرنے کے لیے کھولیں۔';

  @override
  String get tourRidesTitle => 'آپ کی رائیڈنگ، نمبروں میں';

  @override
  String get tourRidesSubtitle =>
      'رائیڈز ٹیب ہر سفر کو گراف، اسکور اور بیجز میں بدل دیتا ہے۔';

  @override
  String get tourRidesScoreTitle => 'اسکور اور رائیڈر رینک';

  @override
  String get tourRidesScoreBody =>
      'اسکور بتاتا ہے کہ آپ کتنا اسموتھ چلاتے ہیں۔ رینک آپ کے طے کیے فاصلے کے ساتھ بڑھتا ہے۔';

  @override
  String get tourRidesChartsTitle => 'گراف';

  @override
  String get tourRidesChartsBody =>
      'وقت کے ساتھ فاصلہ اور اسپیڈ دیکھنے کے لیے اینالیٹکس ٹیب کھولیں۔ ہسٹری میں \"تمام رائیڈز\" کھول کر انہیں ترتیب دیں اور کسی بھی رائیڈ کا خلاصہ دیکھیں۔';

  @override
  String get tourRidesBadgesTitle => 'بیجز';

  @override
  String get tourRidesBadgesBody =>
      '\"آپ کا سفر\" کے ساتھ اپنی تصویر پر ٹیپ کر کے پروفائل کھولیں۔ آپ کے بیجز وہیں ہیں؛ کسی بیج پر ٹیپ کر کے دیکھیں کہ وہ کیسے ملے گا۔';

  @override
  String get tourGarageTitle => 'آپ کا گیراج';

  @override
  String get tourGarageSubtitle =>
      'آپ کی ہر بائیک، اپنی رائیڈز، فاصلے اور سروس ہسٹری کے ساتھ۔';

  @override
  String get tourGarageActiveTitle => 'ایکٹو بائیک سیٹ کریں';

  @override
  String get tourGarageActiveBody =>
      'نئی رائیڈز اور کلومیٹر ایکٹو بائیک میں جاتے ہیں۔ جب چاہیں بدلیں۔';

  @override
  String get tourGarageDetailTitle => 'آپ کی بائیک کا صفحہ';

  @override
  String get tourGarageDetailBody =>
      'بائیک پر ٹیپ کر کے اس کا مینٹیننس صفحہ کھولیں: چیک، پیٹرول اور رائیڈز۔ تصویر اور اسپیکس ⋮ مینو سے بدلیں۔';

  @override
  String get tourGarageArchiveTitle => 'پرانی بائیکس آرکائیو کریں';

  @override
  String get tourGarageArchiveBody =>
      'بائیک بیچ دی؟ اسے آرکائیو کریں۔ یہ 90 دن \"آرکائیو شدہ بائیکس\" میں رہتی ہے، اور تب تک آپ اسے واپس نکال سکتے ہیں۔';

  @override
  String get tourMaintenanceTitle => 'وقت پر مینٹیننس';

  @override
  String get tourMaintenanceSubtitle =>
      'سروس کے ریمائنڈر ان کلومیٹر کے حساب سے جو آپ واقعی چلاتے ہیں۔';

  @override
  String get tourMaintenanceLocation => 'گیراج › مینٹیننس';

  @override
  String get tourMaintenanceDueTitle => 'کیا کرنا ہے، ایک نظر میں';

  @override
  String get tourMaintenanceDueBody =>
      'آئل، چین، بریک اور بہت کچھ، ہر ایک کے ساتھ اگلی سروس تک رنگین گنتی۔';

  @override
  String get tourMaintenanceOdoTitle => 'میٹر سنک کریں';

  @override
  String get tourMaintenanceOdoBody =>
      'کبھی کبھی بائیک کی اصل میٹر ریڈنگ لکھ دیں تاکہ ہر گنتی درست رہے۔';

  @override
  String get tourMaintenanceLogTitle => 'سروس درج کریں';

  @override
  String get tourMaintenanceLogBody =>
      'جو کام ہوا وہ لکھیں، گنتی نئے سرے سے شروع ہو جائے گی۔';

  @override
  String get tourPlacesTitle => 'رائیڈرز کی جگہیں';

  @override
  String get tourPlacesSubtitle =>
      'آپ کے آس پاس پیٹرول، ورکشاپ، پارٹس اور بیٹھک کی جگہیں، نقشے یا فہرست میں۔';

  @override
  String get tourPlacesMapTitle => 'نقشہ اور فلٹرز';

  @override
  String get tourPlacesMapBody =>
      'کیٹیگری سے فلٹر کریں، نقشے اور فہرست میں بدلیں، اور کسی بھی جگہ کا راستہ دیکھیں۔';

  @override
  String get tourPlacesSavedTitle => 'محفوظ جگہیں';

  @override
  String get tourPlacesSavedBody =>
      '\"سب\" کے ساتھ \"محفوظ\" پر ٹیپ کر کے اپنی بک مارک کی ہوئی جگہیں دیکھیں۔ یہ آف لائن چلتی ہیں۔';

  @override
  String get tourPlacesAddTitle => 'جگہ شامل کریں';

  @override
  String get tourPlacesAddBody =>
      'کوئی اچھا مکینک جانتے ہیں؟ اسے شامل کریں، اور جگہوں کو ریٹ کر کے دوسرے رائیڈرز کی مدد کریں۔';

  @override
  String get tourSocialTitle => 'مل کر رائیڈ کریں';

  @override
  String get tourSocialSubtitle =>
      'رائیڈز شیئر کریں، رائیڈرز ڈھونڈیں اور بائیکس پر بات کریں، سب ایک جگہ۔';

  @override
  String get tourSocialFeedTitle => 'رائیڈ فیڈ اور لوگ';

  @override
  String get tourSocialFeedBody =>
      'شیئر شدہ رائیڈز دیکھیں، فالو کرنے کے لیے رائیڈرز ڈھونڈیں اور انہیں سیدھا میسج کریں۔';

  @override
  String get tourSocialForumsTitle => 'فورمز';

  @override
  String get tourSocialForumsBody =>
      'بائیک ماڈلز کے فورمز: موڈیفکیشن، مسئلے اور میٹ اپ۔';

  @override
  String get tourSocialGroupTitle => 'گروپ رائیڈز';

  @override
  String get tourSocialGroupBody =>
      'لائیو نقشے پر سب ساتھ چلیں، اور پش ٹو ٹاک سے پورے گروپ سے بات کریں۔';

  @override
  String get tourProfileTitle => 'آپ کی رائیڈر پروفائل';

  @override
  String get tourProfileSubtitle =>
      'آپ کا پبلک صفحہ: اعداد، گیراج، فالوورز اور جنہیں آپ فالو کرتے ہیں۔';

  @override
  String get tourProfileLocation => 'گیراج › پروفائل دیکھیں';

  @override
  String get tourProfileQrTitle => 'QR سے فالو کریں';

  @override
  String get tourProfileQrBody =>
      'اپنا QR کوڈ دکھائیں تاکہ ساتھی رائیڈر ایک اسکین میں آپ کو فالو کر لے، یا آپ اس کا کوڈ اسکین کریں۔';

  @override
  String get tourProfilePrivacyTitle => 'کون کیا دیکھے، آپ کی مرضی';

  @override
  String get tourProfilePrivacyBody =>
      '\"پروفائل ایڈٹ کریں\" میں طے کریں کہ آپ کی پروفائل اور بائیکس کون دیکھ سکتا ہے۔';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR میڈیکل کارڈ';

  @override
  String get tourProfileSafeQrBody =>
      'سیٹنگز میں اسکین ہونے والا کارڈ بنائیں جس میں ابتدائی مدد دینے والوں کے لیے آپ کا بلڈ گروپ اور ایمرجنسی کانٹیکٹس ہوں۔';

  @override
  String get tourForumsFindTitle => 'اپنی بائیک کا فورم ڈھونڈیں';

  @override
  String get tourForumsFindBody =>
      'تازہ پوسٹس پہلے کھلتی ہیں۔ تھوڑا نیچے اپنی بائیک کا فورم، برانڈز اور موضوعات کے بورڈ ہیں، یا بائیک یا موضوع سے تلاش کریں۔';

  @override
  String get tourForumsAskTitle => 'پوچھیں اور جواب دیں';

  @override
  String get tourForumsAskBody =>
      'مسئلہ پوچھنے، یا خود مرمت گائیڈ یا گیئر ریویو شیئر کرنے کے لیے \"پوسٹ\" پر ٹیپ کریں۔ جس جواب سے مسئلہ ٹھیک ہوا، اس پر حل کا نشان لگتا ہے۔';

  @override
  String get tourForumsBikeTitle => 'اپنی بائیک دکھائیں';

  @override
  String get tourForumsBikeBody =>
      'پوسٹ کے ساتھ اپنی بائیک یا مینٹیننس لاگ لگائیں، تاکہ سب کو پتا ہو آپ کیا چلاتے ہیں۔';

  @override
  String get tourGarageSubtitleNoTracking =>
      'آپ کی ہر بائیک، اپنی میٹر ریڈنگ اور سروس ہسٹری کے ساتھ۔';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'مینٹیننس ایکٹو بائیک پر کھلتی ہے۔ جب چاہیں بدلیں۔';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'بائیک پر ٹیپ کر کے اس کا مینٹیننس صفحہ کھولیں: چیک اور پیٹرول۔ تصویر اور اسپیکس ⋮ مینو سے بدلیں۔';

  @override
  String get tourProfileSubtitleNoSocial => 'آپ کا پبلک صفحہ: اعداد اور گیراج۔';

  @override
  String get fuelTitle => 'پیٹرول';

  @override
  String get fuelLogTitle => 'پیٹرول لاگ';

  @override
  String get fuelAddTitle => 'پیٹرول درج کریں';

  @override
  String get fuelEditTitle => 'پیٹرول کا اندراج بدلیں';

  @override
  String get fuelLitersLabel => 'لیٹر';

  @override
  String get fuelGallonsLabel => 'گیلن';

  @override
  String get fuelKmAgoLabel => 'کتنے km پہلے ڈلوایا؟ (اختیاری)';

  @override
  String get fuelMilesAgoLabel => 'کتنے میل پہلے ڈلوایا؟ (اختیاری)';

  @override
  String get fuelKmAgoHint =>
      'درج کرنا بھول گئے تھے؟ تب سے چلے ہوئے km لکھیں، میٹر ریڈنگ اتنی پیچھے ہو جائے گی۔';

  @override
  String get fuelMilesAgoHint =>
      'درج کرنا بھول گئے تھے؟ تب سے چلے ہوئے میل لکھیں، میٹر ریڈنگ اتنی پیچھے ہو جائے گی۔';

  @override
  String get unitLitre => 'L';

  @override
  String get unitGallon => 'گیلن';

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
    return '$item: $when بعد';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item: $when اوپر';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item: ابھی کرنا ہے';
  }

  @override
  String get widgetServiceFallback => 'سروس';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دن',
      one: '1 دن',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'ابھی ڈیٹا نہیں';

  @override
  String get widgetNoServiceData => 'ابھی سروس کا ڈیٹا نہیں';

  @override
  String get widgetNoBike => 'ابھی کوئی بائیک نہیں';

  @override
  String get widgetNoFuelData => 'ابھی پیٹرول درج نہیں';

  @override
  String widgetStreakDays(int count) {
    return '$count دن کی اسٹریک';
  }

  @override
  String get fuelTotalCostLabel => 'کل رقم';

  @override
  String get fuelPricePerLiterLabel => 'فی لیٹر قیمت';

  @override
  String get fuelPriceHint =>
      'لیٹر، کل رقم اور فی لیٹر قیمت میں سے کوئی دو لکھیں، تیسرا خود نکل آئے گا۔';

  @override
  String get fuelPriceHintGallons =>
      'گیلن، کل رقم اور فی گیلن قیمت میں سے کوئی دو لکھیں، تیسرا خود نکل آئے گا۔';

  @override
  String get fuelFullTankLabel => 'ٹینکی فل کروائی';

  @override
  String fuelFullTankHint(String unit) {
    return '$unit کے لیے ضروری ہے۔ تھوڑا ڈلوایا ہو تو بند کریں۔';
  }

  @override
  String get fuelStationLabel => 'پیٹرول پمپ (اختیاری)';

  @override
  String get fuelSave => 'محفوظ کریں';

  @override
  String get fuelSaved => 'پیٹرول درج ہو گیا';

  @override
  String get fuelUpdated => 'پیٹرول کا اندراج اپ ڈیٹ ہو گیا';

  @override
  String get fuelSaveFailed =>
      'پیٹرول کا اندراج محفوظ نہیں ہو سکا۔ دوبارہ کوشش کریں۔';

  @override
  String get fuelDeleteTitle => 'پیٹرول کا یہ اندراج ڈیلیٹ کریں؟';

  @override
  String get fuelDeleteBody => 'یہ اس فون اور آپ کے بیک اپ سے ہٹ جائے گا۔';

  @override
  String get fuelDeleted => 'پیٹرول کا اندراج ڈیلیٹ ہو گیا';

  @override
  String get fuelMoneyRequired => 'کل رقم یا فی لیٹر قیمت لکھیں';

  @override
  String get fuelMoneyRequiredGallons => 'کل رقم یا فی گیلن قیمت لکھیں';

  @override
  String get fuelOdometerBelowEarlier =>
      'یہ ریڈنگ پہلے ڈلوائے گئے پیٹرول کی میٹر ریڈنگ سے کم ہے';

  @override
  String get visitOdometerBelowEarlier =>
      'پہلے کے وزٹ کی ریڈنگ سے کم ہے۔ اگر میٹر بدلا گیا تھا تو آپ پھر بھی محفوظ کر سکتے ہیں۔';

  @override
  String get fuelOdometerAboveLater =>
      'یہ ریڈنگ بعد میں ڈلوائے گئے پیٹرول کی میٹر ریڈنگ سے زیادہ ہے';

  @override
  String get fuelEmptyTitle => 'ابھی پیٹرول درج نہیں کیا';

  @override
  String fuelEmptyBody(String unit) {
    return 'جب بھی پیٹرول ڈلوائیں، درج کریں اور اپنا اصل $unit اور پیٹرول کا خرچہ دیکھیں۔';
  }

  @override
  String get fuelPartial => 'تھوڑا';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'اوسط $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'آخری $unit';
  }

  @override
  String get fuelTotalSpent => 'پیٹرول کا خرچہ';

  @override
  String get fuelTotalLiters => 'لیٹر';

  @override
  String fuelCostPerKm(String unit) {
    return 'فی $unit خرچہ';
  }

  @override
  String get fuelAvgPrice => 'اوسط قیمت/L';

  @override
  String get fuelAvgPriceGallon => 'اوسط قیمت/گیلن';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بار ڈلوایا',
      one: '1 بار ڈلوایا',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit دو بار ٹینکی فل کروانے کے بعد نظر آتا ہے۔';
  }

  @override
  String fuelCardNone(String unit) {
    return 'ابھی پیٹرول درج نہیں۔ $unit دیکھنے کے لیے درج کریں۔';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'اوسط $efficiency $unit · آخری بار ڈلوایا $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'آخری بار ڈلوایا $date';
  }

  @override
  String get archiveOptFuelLogs => 'پیٹرول لاگز';

  @override
  String get archiveOptFuelLogsHint =>
      'اس بائیک کی پیٹرول ہسٹری ڈیلیٹ کرتا ہے۔';

  @override
  String get chartFuelSpend => 'ماہانہ پیٹرول کا خرچہ';

  @override
  String get chartFuelEfficiency => 'پیٹرول ایوریج';

  @override
  String get chartFuelCostPerKm => 'فی km پیٹرول کا خرچہ';

  @override
  String get chartFuelGallons => 'ماہانہ گیلن';

  @override
  String get chartFuelLiters => 'ماہانہ لیٹر';

  @override
  String get fuelChartEmptyHint => 'یہ دیکھنے کے لیے پیٹرول درج کریں';

  @override
  String get analyticsColMonth => 'مہینہ';

  @override
  String get analyticsColFillUps => 'کتنی بار ڈلوایا';

  @override
  String get analyticsColDistance => 'فاصلہ';

  @override
  String insightPeakMonth(String value, String month) {
    return 'سب سے زیادہ $value رہا، $month میں۔';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حصوں',
      one: '1 حصے',
    );
    return 'فل ٹینکی سے فل ٹینکی تک $_temp0 کی اوسط $value۔';
  }

  @override
  String get insightFuelNeedFullFills =>
      'یہ ناپنے کے لیے دو بار ٹینکی فل کروا کر درج کریں۔';

  @override
  String get oemGuideTitle => 'رائیڈ ریکارڈ ہوتی رہے';

  @override
  String oemGuideIntro(String brand) {
    return '$brand کے فون بیٹری بچانے کے لیے بیک گراؤنڈ میں ایپس بند کر دیتے ہیں، جس سے رائیڈ بیچ میں کٹ سکتی ہے۔ یہ تین سیٹنگز ایک بار بدل لیں۔';
  }

  @override
  String get oemGuideStepAutostart =>
      'ThrottleIQ کے لیے Autostart آن کریں (اسے Auto-launch یا Background start بھی کہتے ہیں)۔';

  @override
  String get oemGuideOpenAutostart => 'Autostart سیٹنگز کھولیں';

  @override
  String get oemGuideStepBattery =>
      'ThrottleIQ کی ایپ انفو میں Battery کو \"No restrictions\" یا \"Allow background activity\" پر رکھیں۔';

  @override
  String get oemGuideStepLock =>
      'حالیہ ایپس میں ThrottleIQ کو لاک کریں (اس کے کارڈ کو دبا کر رکھیں یا نیچے کھینچیں) تاکہ ایپس صاف کرنے سے یہ بند نہ ہو۔';

  @override
  String oemGuideMoreHelp(String brand) {
    return '$brand کے فون کے لیے پوری گائیڈ';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return '$brand پر رائیڈ بیچ میں کٹ جاتی ہے؟';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return '$brand کے فون بیٹری بچانے کے لیے رائیڈ کے بیچ میں ThrottleIQ بند کر سکتے ہیں۔ تین سیٹنگز اسے روک دیتی ہیں، اور بس ایک منٹ لگتا ہے۔';
  }

  @override
  String get oemGuideShowMe => 'مجھے دکھائیں';

  @override
  String get oemGuideStepSleepingApps =>
      'Battery (Device care) ← Background usage limits میں ThrottleIQ کو Sleeping apps اور Deep sleeping apps سے ہٹائیں۔';

  @override
  String get oemGuideOpenBatterySettings => 'بیٹری سیٹنگز کھولیں';

  @override
  String get oemGuideSettingsTitle => 'رائیڈ بار بار رک جاتی ہے؟';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'بیٹری کی سیٹنگز جن سے $brand کے فون ریکارڈ کرتے رہتے ہیں';
  }

  @override
  String get oemGuideIntroGeneric =>
      'کچھ فون بیٹری بچانے کے لیے بیک گراؤنڈ میں ایپس بند کر دیتے ہیں، جس سے رائیڈ بیچ میں کٹ سکتی ہے۔ اگر ایسا بار بار ہو تو یہ تین سیٹنگز ایک بار بدل لیں۔';

  @override
  String get oemGuideMoreHelpGeneric => 'دوسرے فونز کے لیے پوری گائیڈز';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'بیٹری کی سیٹنگز جن سے آپ کا فون ریکارڈ کرتا رہتا ہے';

  @override
  String get yourThrottleIqSection => 'آپ کا ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'صرف وہی رکھیں جو آپ استعمال کرتے ہیں۔ کوئی چیز بند کرنے سے وہ چھپ جاتی ہے اور جو ڈیٹا وہ لیتی ہے وہ رک جاتا ہے۔ کچھ ڈیلیٹ نہیں ہوتا، اس لیے آپ اسے کسی بھی وقت دوبارہ آن کر سکتے ہیں۔';

  @override
  String get communityFieldLabel => 'کمیونٹی';

  @override
  String get communityFullLabel => 'سب کچھ';

  @override
  String get communityFullDescription => 'رائیڈز، رائیڈرز اور فورمز';

  @override
  String get communityForumsLabel => 'صرف فورمز';

  @override
  String get communityForumsDescription => 'نہ فیڈ، نہ لوگ';

  @override
  String get communityOffLabel => 'بند';

  @override
  String get communityOffDescription => 'کوئی کمیونٹی نہیں';

  @override
  String get placesModuleTitle => 'جگہیں اور روٹس';

  @override
  String get placesModuleSubtitle => 'پیٹرول، مکینک، پولیس ناکے اور محفوظ روٹس';

  @override
  String get rideTrackingModuleTitle => 'رائیڈ ٹریکنگ';

  @override
  String get rideTrackingModuleSubtitle =>
      'ریکارڈنگ، رائیڈ اینالیٹکس اور خودکار میٹر ریڈنگ۔ آپ کی لوکیشن استعمال کرتا ہے۔';

  @override
  String get moduleKeepOnAction => 'آن رہنے دیں';

  @override
  String get moduleTurnOffAction => 'بند کریں';

  @override
  String get communityForumsOnlyWarningTitle => 'رائیڈز اور رائیڈرز چھپائیں؟';

  @override
  String get communityForumsOnlyWarningBody =>
      'دوسروں کی شیئر شدہ رائیڈز نظر نہیں آئیں گی، اور آپ کسی کو فالو یا میسج نہیں کر سکیں گے، نہ گروپ رائیڈ کر سکیں گے۔ بند سڑک کی خبر اکثر سب سے پہلے اسی سڑک کے رائیڈرز دیتے ہیں۔';

  @override
  String get communityOffWarningTitle => 'کمیونٹی بند کریں؟';

  @override
  String get communityOffWarningBody =>
      'فورمز بھی چلے جائیں گے، جہاں بالکل آپ والی بائیک کے مالکان سوالوں کے جواب دیتے اور حل بتاتے ہیں۔ جو آپ پہلے پوسٹ کر چکے ہیں وہ رہے گا۔';

  @override
  String get placesOffWarningTitle => '\"جگہیں\" بند کریں؟';

  @override
  String get placesOffWarningBody =>
      'رائیڈرز کی شامل کی ہوئی یا OpenStreetMap سے آئی جگہیں (پیٹرول پمپ، مکینک، پولیس ناکے، اسپیڈ کیمرے) اور آپ کے محفوظ روٹس نظر نہیں آئیں گے۔';

  @override
  String get rideTrackingOffWarningTitle => 'رائیڈ ٹریکنگ بند کریں؟';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ آپ کی لوکیشن استعمال کرنا بند کر دے گا۔ رائیڈ ریکارڈنگ، اینالیٹکس اور سفر کا پتا لگانا بند ہو جائے گا، اور سروس کے ریمائنڈر صرف آپ کی لکھی ہوئی میٹر ریڈنگ سے چلیں گے۔ آپ کی پرانی رائیڈز محفوظ رہیں گی۔';

  @override
  String get rideTrackingOffDuringRide =>
      'رائیڈ ٹریکنگ بند کرنے سے پہلے اپنی رائیڈ ختم کریں۔';

  @override
  String get modulesUpdatedSnack =>
      'ہو گیا۔ اب ٹیبز میں صرف وہی ہے جو آپ استعمال کرتے ہیں۔';

  @override
  String get simpleRidesWeekTitle => 'پچھلے 7 دن';

  @override
  String get simpleRidesListTitle => 'آپ کی رائیڈز';

  @override
  String get simpleRidesFuel => 'پیٹرول کا خرچہ (اندازہ)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'پچھلے 7 دن میں روزانہ چلائے گئے کلومیٹر: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'پیٹرول تقریباً $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours گھنٹے $minutes منٹ';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes منٹ';
  }

  @override
  String get simpleRidesEmptyTitle => 'ابھی کوئی رائیڈ نہیں';

  @override
  String get simpleRidesEmptyBody =>
      'رائیڈ شروع کریں، وہ فاصلے، وقت اور پیٹرول کے خرچے کے ساتھ یہاں نظر آئے گی۔';

  @override
  String get simpleRidesStartRide => 'رائیڈ شروع کریں';

  @override
  String get simpleRidesNoBikeTitle => 'پہلے اپنی بائیک شامل کریں';

  @override
  String get simpleRidesNoBikeBody =>
      'رائیڈز آپ کی بائیک میں محفوظ ہوتی ہیں، اس لیے شروع کرنے کے لیے اسے شامل کریں۔';

  @override
  String get simpleRidesAddBike => 'بائیک شامل کریں';

  @override
  String get simpleRidesDistance => 'فاصلہ';

  @override
  String get simpleRidesTime => 'وقت';

  @override
  String get simpleRidesTopSpeed => 'ٹاپ اسپیڈ';

  @override
  String get simpleRidesAvgSpeed => 'اوسط اسپیڈ';

  @override
  String get simpleRidesNotFound => 'یہ رائیڈ اس فون پر نہیں ہے۔';

  @override
  String get simpleBikeChecksTitle => 'مینٹیننس';

  @override
  String get simpleBikeCheckOk => 'ٹھیک';

  @override
  String get simpleBikeCheckDone => 'ہو گیا';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count چیک ٹھیک ہیں',
      one: '1 چیک ٹھیک ہے',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'ابھی کوئی چیک سیٹ نہیں۔ بتائیں کہ ہر کام آخری بار کب ہوا، ہم یاد دلائیں گے۔';

  @override
  String get simpleBikeSetupAction => 'مینٹیننس سیٹ کریں';

  @override
  String get simpleBikeFuelTitle => 'پیٹرول ہسٹری';

  @override
  String get simpleBikeFuelEmpty => 'ابھی پیٹرول درج نہیں۔';

  @override
  String get simpleBikeAddFuel => 'پیٹرول درج کریں';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'آس پاس ڈھونڈیں';

  @override
  String get simpleBikeNearbyAction => 'میرے قریب پیٹرول اور مکینک ڈھونڈیں';

  @override
  String get simpleBikeNearbyFuel => 'پیٹرول پمپ';

  @override
  String get simpleBikeNearbyGarage => 'مکینک';

  @override
  String simpleBikeNearbyNone(String distance) {
    return '$distance کے اندر کوئی نہیں ملا۔';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit دور';
  }

  @override
  String get simpleBikeNoBikeTitle => 'پہلے اپنی بائیک شامل کریں';

  @override
  String get simpleBikeNoBikeBody =>
      'اس کے سروس چیک، پیٹرول اور کاغذات یہاں نظر آئیں گے۔';

  @override
  String get simpleBikeAddBike => 'بائیک شامل کریں';

  @override
  String get simpleModeTitle => 'سادہ موڈ';

  @override
  String get simpleModeSubtitle =>
      'صرف ضروری چیزیں: بڑے بٹن، سیدھے نمبر۔ جب چاہیں بند کریں، سب کچھ واپس آ جائے گا۔';

  @override
  String get simpleModeOnTitle => 'سادہ موڈ آن کریں؟';

  @override
  String get simpleModeOnBody =>
      'صرف ضروری چیزیں نظر آئیں گی۔ فورمز، چیٹ، رائیڈ فیڈ، جگہیں، روٹس اور تفصیلی اعداد چھپ جائیں گے، ڈیلیٹ نہیں ہوں گے۔ انہیں واپس لانے کے لیے کسی بھی وقت سیٹنگز میں اسے بند کریں۔';

  @override
  String get simpleModeOnAction => 'سادہ موڈ آن کریں';

  @override
  String get simpleModeNavHome => 'ہوم';

  @override
  String get simpleModeNavBike => 'بائیک';

  @override
  String get simpleModeOffSnack => 'پوری ایپ واپس آ گئی۔';

  @override
  String get simpleModeCommunityPeople =>
      'سادہ موڈ میں \"لوگ\" رہتا ہے: رائیڈرز ڈھونڈیں اور فالو کریں۔ فورمز، چیٹ اور رائیڈ فیڈ چھپے ہوئے ہیں۔';

  @override
  String get simpleModeCommunityHidden => 'سادہ موڈ میں کمیونٹی چھپی ہوتی ہے۔';

  @override
  String get simpleHomeOpenRide => 'رائیڈ چل رہی ہے: کھولیں';

  @override
  String get simpleHomeNoBike =>
      'اپنی بائیک شامل کریں اور رائیڈز، پیٹرول اور سروس ایک جگہ دیکھیں۔';

  @override
  String get simpleHomeNoFuel =>
      'ابھی پیٹرول درج نہیں۔ اگلی بار ڈلوائیں تو درج کریں اور دیکھیں کتنا خرچہ ہوتا ہے اور ایوریج کیا ہے۔';

  @override
  String get simpleHomeThisMonth => 'اس مہینے';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit چلائے';
  }

  @override
  String get simpleHomeFuelSpent => 'پیٹرول پر خرچ';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'ایوریج $kmpl $unit · اچھی';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'ایوریج $kmpl $unit · ٹھیک';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'ایوریج $kmpl $unit · معمول سے کم';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'آپ کا معمول: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'ایوریج: ابھی ڈیٹا کافی نہیں۔ دیکھنے کے لیے دو بار ٹینکی فل کروائیں۔';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'ایوریج $kmpl $unit · اندازے کے لیے ایک بار اور ٹینکی فل کروائیں';
  }

  @override
  String get simpleHomeHelp => 'ایمرجنسی';

  @override
  String get simpleHomeHelpTitle => 'ایمرجنسی';

  @override
  String get simpleHomeHelpBody =>
      'گھر کے کسی فرد کو کال کریں، یا میسج میں بتائیں کہ آپ کہاں ہیں۔ جب تک آپ اپنی میسج ایپ میں بھیجنے کا بٹن نہ دبائیں، کچھ نہیں بھیجا جاتا۔';

  @override
  String get simpleHomeSendLocation => 'میری لوکیشن بھیجیں';

  @override
  String simpleHomeLocationSms(String link) {
    return 'مجھے مدد چاہیے۔ میں یہاں ہوں: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'آپ کی لوکیشن نہیں مل سکی۔ دیکھیں کہ لوکیشن آن ہے، پھر دوبارہ کوشش کریں۔';

  @override
  String get simpleHomeSmsFailed => 'آپ کی میسج ایپ نہیں کھل سکی۔';

  @override
  String get simpleHomeNoContacts =>
      'آپ نے ابھی گھر والوں کا کوئی کانٹیکٹ شامل نہیں کیا۔';

  @override
  String get simpleHomeAddContact => 'گھر والوں کا کانٹیکٹ شامل کریں';

  @override
  String get simpleHomeContactsFailed =>
      'گھر والوں کے کانٹیکٹس لوڈ نہیں ہو سکے۔ انٹرنیٹ چیک کر کے دوبارہ کوشش کریں۔';

  @override
  String get manualOdometerHint =>
      'رائیڈز ٹریک نہیں ہو رہیں، اس لیے سروس کے ریمائنڈر درست رکھنے کے لیے اسے کبھی کبھی اپ ڈیٹ کریں۔';

  @override
  String get phonePlacementLabel => 'فون';

  @override
  String get phonePlacementMount => 'ہولڈر پر';

  @override
  String get phonePlacementPocket => 'جیب میں';

  @override
  String get phonePlacementBag => 'بیگ میں';

  @override
  String get phonePlacementHint =>
      'اس سے ایپ کو گرنے اور جھٹکے میں فرق کرنے میں مدد ملتی ہے۔';

  @override
  String impactQuestionTitle(String time) {
    return '$time پر گرنے کا شبہ';
  }

  @override
  String get impactQuestionBody =>
      'آپ کے فون کو زور کا جھٹکا لگا اور پھر حرکت رک گئی۔ کیا آپ گرے تھے؟';

  @override
  String get impactAnswerYes => 'ہاں، میں گرا تھا';

  @override
  String get impactAnswerPhoneFell => 'نہیں، فون گرا تھا';

  @override
  String get impactAnswerBump => 'نہیں، بس جھٹکا تھا';

  @override
  String get impactAnswerJump => 'نہیں، جمپ یا لینڈنگ تھی';

  @override
  String get rideTerrainOffRoad => 'آف روڈ';

  @override
  String get rideTerrainTooltip =>
      'آف روڈ موڈ: جمپ کی لینڈنگ کو گرنا نہیں سمجھا جاتا';

  @override
  String get impactAnswerHardStop => 'نہیں، سخت بریک لگائی تھی';

  @override
  String get impactAnswerUnsure => 'پکا نہیں';

  @override
  String get impactFollowUpTitle =>
      'شکر ہے آپ ٹھیک ہیں۔ دو چھوٹے سوال ایپ کو سیکھنے میں مدد دیتے ہیں:';

  @override
  String get impactSeverityLabel => 'چوٹ کتنی تھی؟';

  @override
  String get impactSeverityNone => 'کوئی چوٹ نہیں';

  @override
  String get impactSeverityMinor => 'ہلکی چوٹ';

  @override
  String get impactSeverityMedical => 'علاج کی ضرورت پڑی';

  @override
  String get impactSurfaceLabel => 'سڑک کی حالت';

  @override
  String get surfacePaved => 'پکی';

  @override
  String get surfaceBroken => 'ٹوٹی سڑک';

  @override
  String get surfaceDirt => 'کچی';

  @override
  String get surfaceGravel => 'بجری';

  @override
  String get surfaceWet => 'گیلی';

  @override
  String get surfaceRailCrossing => 'ریلوے پھاٹک';

  @override
  String get surfaceSpeedBump => 'اسپیڈ بریکر';

  @override
  String get impactSaveAnswer => 'محفوظ کریں';

  @override
  String get impactThanks => 'شکریہ، اس سے مدد ملتی ہے۔';

  @override
  String get reportCrashAction => 'حادثہ یا گرنا رپورٹ کریں';

  @override
  String get reportCrashTitle => 'یہ کب ہوا؟';

  @override
  String get reportCrashBody =>
      'اس لمحے تک سلائیڈ کریں جب آپ گرے۔ اس سے ایپ ان واقعات کو سیکھتی ہے جو اس سے رہ گئے۔';

  @override
  String get reportCrashSaved => 'رپورٹ ہو گئی۔ شکریہ۔';

  @override
  String get crashResearchTitle => 'حادثے کی پہچان بہتر بنانے میں مدد کریں';

  @override
  String get crashResearchDesc =>
      'گرنے کے بارے میں آپ کے جواب اور اس وقت کی سینسر ریڈنگز شیئر کرتا ہے، آپ کے نام یا بالکل ٹھیک لوکیشن کے بغیر (صرف ~1 km کا علاقہ)۔ شروع میں بند رہتا ہے۔';

  @override
  String get editRide => 'رائیڈ ایڈٹ کریں';

  @override
  String get seeMore => 'مزید دیکھیں';

  @override
  String get deleteRide => 'رائیڈ ڈیلیٹ کریں';

  @override
  String get deleteSharedPostBody =>
      'اس سے صرف شیئر شدہ پوسٹ ڈیلیٹ ہوتی ہے۔ آپ کی رائیڈ کا ڈیٹا آپ کی ہسٹری میں رہتا ہے۔\n\nاس رائیڈ کا سب کچھ ڈیلیٹ کرنے کے لیے رائیڈز ← ہسٹری ← وہ رائیڈ ← ڈیلیٹ کریں پر جائیں۔';

  @override
  String get deleteRideConfirmTitle => 'یہ رائیڈ ڈیلیٹ کریں؟';

  @override
  String get deleteRideConfirmBody =>
      'اس سے رائیڈ، اس کا روٹ اور اعداد آپ کی ہسٹری سے ہمیشہ کے لیے ڈیلیٹ ہو جائیں گے۔ اگر اس کی کوئی شیئر شدہ پوسٹ ہے تو وہ بھی ہٹ جائے گی۔ یہ واپس نہیں ہو سکتا۔';

  @override
  String couldNotSaveChanges(Object e) {
    return 'تبدیلیاں محفوظ نہیں ہو سکیں: $e';
  }

  @override
  String get rideActionsTooltip => 'رائیڈ کے آپشن';

  @override
  String get copCheckpointHere => 'یہاں پولیس ناکہ ہے';

  @override
  String get parkingPinHere => 'پارکنگ پن';

  @override
  String get batterySaver => 'بیٹری سیور';

  @override
  String get minimizeRide => 'چھوٹا کریں';

  @override
  String get checkpointExpiresInDay => '24 گھنٹے بعد ختم';

  @override
  String get checkpointPermanent => 'مستقل';

  @override
  String get checkpointSaved => 'ناکہ محفوظ ہو گیا';

  @override
  String get checkpointSaveFailed => 'ناکہ محفوظ نہیں ہو سکا';

  @override
  String get noGpsFixYet => 'ابھی GPS نہیں ملا';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'رائیڈ ریکارڈ ہو رہی ہے · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'رائیڈ رکی ہوئی ہے · $distance · $duration';
  }

  @override
  String get directionsToBike => 'بائیک تک راستہ';

  @override
  String placeReportedAt(String time) {
    return '$time رپورٹ ہوا';
  }

  @override
  String placeExpiresInHours(int hours) {
    return '$hours گھنٹے میں ختم';
  }

  @override
  String get placeReportExpired => 'میعاد ختم';

  @override
  String get placesCacheTitle => 'آف لائن جگہیں';

  @override
  String get placesCacheSubtitle =>
      'آپ کی رائیڈز سے اس فون پر محفوظ پیٹرول پمپ، ورکشاپس اور دوسری جگہیں، تاکہ ڈیٹا کے بغیر بھی کھلیں۔';

  @override
  String get placesCacheClear => 'صاف کریں';

  @override
  String get placesCacheCleared => 'محفوظ جگہیں صاف ہو گئیں';

  @override
  String get placesCacheClearFailed => 'محفوظ جگہیں صاف نہیں ہو سکیں';

  @override
  String get forumShare => 'شیئر کریں';

  @override
  String get forumShareToGroupsTitle => 'گروپس میں شیئر کریں';

  @override
  String forumShareAllRidersNote(int max) {
    return 'ہر پوسٹ \"تمام رائیڈرز\" میں آتی ہے۔ آپ $max تک گروپس بھی چن سکتے ہیں۔';
  }

  @override
  String get allRidersGroup => 'تمام رائیڈرز';

  @override
  String get allRidersGroupSubtitle => 'ہر گروپ کی ہر پوسٹ';

  @override
  String get noticeBoard => 'ThrottleIQ نوٹس بورڈ';

  @override
  String get noticeBoardSubtitle => 'ThrottleIQ ٹیم کی آفیشل خبریں';

  @override
  String get pinnedNotice => 'پن کیا ہوا نوٹس';

  @override
  String get waitingToUpload => 'اپ لوڈ کا انتظار';

  @override
  String get forumShareYourGroups => 'آپ کے گروپس';

  @override
  String forumShareCount(int count, int max) {
    return '$max میں سے $count گروپس';
  }

  @override
  String get advancedSettingsTitle => 'ایڈوانسڈ';

  @override
  String get advancedSettingsSubtitle =>
      'ایپ کے حصے، آف لائن ڈیٹا، ریسرچ اور Indriyo شیشہ';

  @override
  String get indriyoSection => 'Indriyo شیشہ';

  @override
  String get indriyoDescription =>
      'رائیڈ کے دوران پیچھے کا منظر دیکھنے کے لیے Indriyo کا پچھلا کیمرہ جوڑیں۔ یہ کوئی الرٹ نہیں دیتا۔';

  @override
  String get indriyoEnableTitle => 'Indriyo استعمال کریں';

  @override
  String get indriyoEnableSubtitle => 'رائیڈ اسکرین پر شیشے کا بٹن لاتا ہے';

  @override
  String get indriyoPairingSteps =>
      '1. Indriyo کیمرہ آن کریں۔\n2. فون کی Wi-Fi سیٹنگز میں اس کے Wi-Fi سے جڑیں۔\n3. \"کنکشن ٹیسٹ کریں\" پر ٹیپ کریں۔';

  @override
  String get indriyoStreamUrlLabel => 'کیمرے کی اسٹریم کا ایڈریس';

  @override
  String get indriyoTestConnection => 'کنکشن ٹیسٹ کریں';

  @override
  String get indriyoTesting => 'ٹیسٹ ہو رہا ہے…';

  @override
  String get indriyoConnected => 'کیمرہ مل گیا۔ Indriyo جڑ گیا ہے۔';

  @override
  String get indriyoNotConnected =>
      'کیمرے سے رابطہ نہیں ہو سکا۔ دیکھیں کہ آپ اس کے Wi-Fi پر ہیں اور ایڈریس درست ہے۔';

  @override
  String get indriyoInvalidUrl =>
      'ایسا ایڈریس لکھیں جو http:// یا https:// سے شروع ہو';

  @override
  String get indriyoSimulationTitle => 'ڈیمو موڈ';

  @override
  String get indriyoSimulationSubtitle =>
      'کیمرے کی جگہ فرضی ٹریفک اور الرٹس دکھاتا ہے۔ صرف شیشہ آزمانے کے لیے۔';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'فی میل پیٹرول کا خرچہ';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'آپ زیادہ سے زیادہ $max ایمرجنسی کانٹیکٹس شامل کر سکتے ہیں۔ نیا شامل کرنے کے لیے ایک ہٹائیں۔';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name، لائیو گروپ رائیڈ، $count رائیڈ پر۔ کھولیں';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return '$name کی رائیڈ میں شامل ہوں؟';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'شامل ہونے پر جب تک گروپ کا نقشہ کھلا ہے، آپ کی لائیو لوکیشن $name اور اس رائیڈ کے باقی سب لوگوں کو نظر آتی ہے۔ صرف ان رائیڈرز کے ساتھ شامل ہوں جنہیں آپ جانتے ہیں۔ آپ کی اپنی رائیڈ بھی ریکارڈ ہونا شروع ہو جائے گی۔';
  }

  @override
  String get groupRideShareLocationTitle => 'اپنی لائیو لوکیشن شیئر کریں؟';

  @override
  String get groupRideShareLocationBody =>
      'جب تک یہ نقشہ کھلا ہے، رائیڈ بنانے والے سمیت اس رائیڈ پر سب دیکھ سکیں گے کہ آپ کہاں ہیں۔ شیئر نہ کریں تو بھی آپ گروپ کو دیکھ سکتے ہیں۔';

  @override
  String get groupRideNotSharingLocation =>
      'آپ اپنی لوکیشن شیئر نہیں کر رہے، اس لیے گروپ آپ کو نہیں دیکھ سکتا۔ آپ پھر بھی انہیں دیکھ سکتے ہیں۔';

  @override
  String followLinkConfirmTitle(String name) {
    return '$name کو فالو کریں؟';
  }

  @override
  String get followLinkConfirmBody =>
      'صرف ان رائیڈرز کو فالو کریں جنہیں آپ جانتے ہیں۔ اگر وہ بھی آپ کو فالو کریں تو وہ رائیڈز اور پروفائل کی وہ تفصیل دیکھ سکتے ہیں جو آپ باہمی فالوورز کے ساتھ شیئر کرتے ہیں۔';

  @override
  String get followLinkUnavailable =>
      'اس رائیڈر کی پروفائل لوڈ نہیں ہو سکی، اس لیے کسی کو فالو نہیں کیا گیا۔ انٹرنیٹ چیک کریں، یا انہیں تلاش میں ڈھونڈیں۔';

  @override
  String get maintRecordsTitle => 'ہسٹری، خرچے اور کاغذات';

  @override
  String get themeSection => 'تھیم';

  @override
  String get themeDescription => 'پوری ایپ کے رنگ، لکھائی اور کونے۔';

  @override
  String get themeDarkClassicLabel => 'ڈارک کلاسک';

  @override
  String get themeNeoWhiteLabel => 'نیو وائٹ';

  @override
  String get themeNeoDarkLabel => 'نیو ڈارک';

  @override
  String get themeRetroWhiteLabel => 'ریٹرو وائٹ';

  @override
  String get themeWhiteEditorialLabel => 'وائٹ ایڈیٹوریل';

  @override
  String get batchExportTitle => 'رائیڈز اکٹھی ایکسپورٹ کریں';

  @override
  String get batchExportSubtitle =>
      'بہت سی رائیڈز ایک GPX + ایک JSON میں، اسپریڈ شیٹ یا AI کے لیے';

  @override
  String get batchExportAllBikes => 'تمام بائیکس';

  @override
  String get batchExportAnyDate => 'کوئی بھی تاریخ';

  @override
  String get batchExportMinKm => 'کم از کم km';

  @override
  String get batchExportMaxKm => 'زیادہ سے زیادہ km';

  @override
  String get batchExportAction => 'ایکسپورٹ';

  @override
  String get batchExportNoRides => 'ان فلٹرز میں کوئی مکمل رائیڈ نہیں ملی';

  @override
  String get forumsFeedEmpty =>
      'ابھی کوئی پوسٹ نہیں۔ شروع کرنے کے لیے \"پوسٹ\" پر ٹیپ کریں!';

  @override
  String get boardBrands => 'برانڈز';

  @override
  String get forumPostButton => 'پوسٹ';

  @override
  String get forumPostTypeOthers => 'دیگر';

  @override
  String get forumTopicSearchHint => 'موضوع تلاش کریں، مثلاً Yamaha یا آئل';

  @override
  String get forumSuggested => 'تجاویز';

  @override
  String get forumEveryPostInFeed =>
      'ہر پوسٹ فورمز کی فیڈ میں آتی ہے، موضوع ہو یا نہ ہو۔';

  @override
  String forumTopicsLabel(int max) {
    return 'موضوعات ($max تک)';
  }

  @override
  String get goalsTitle => 'آپ ThrottleIQ سے کیا چاہتے ہیں؟';

  @override
  String get goalsSubtitle => 'جو چاہیے وہ چنیں۔ باقی بعد میں آن کر سکتے ہیں۔';

  @override
  String get goalTracking => 'میری رائیڈز ٹریک کریں';

  @override
  String get goalTrackingDesc =>
      'خودکار رائیڈ ٹریکنگ، رائیڈ کے اعداد اور بہتر چلانے کے مشورے';

  @override
  String get goalMaintenance => 'مینٹیننس اور چلانے کا خرچہ';

  @override
  String get goalMaintenanceDesc => 'سروس کے ریمائنڈر، پیٹرول اور روز کا خرچہ';

  @override
  String get goalFamily => 'گھر والوں کے ساتھ لائیو رائیڈ شیئر کریں';

  @override
  String get goalFamilyDesc =>
      'سیٹنگز > ایڈوانسڈ میں پاس ورڈ لگائیں اور ایسا لنک پائیں جو دکھاتا ہے آپ کہاں ہیں';

  @override
  String get goalConnect => 'رائیڈرز سے جڑیں';

  @override
  String get goalConnectDesc => 'رائیڈ فیڈ، چیٹ اور گروپ رائیڈز';

  @override
  String get goalHelp => 'بائیک کے مسئلوں میں مدد لیں';

  @override
  String get goalHelpDesc => 'فورمز میں پوچھیں اور جواب دیں';

  @override
  String get goalLocal => 'ورکشاپس اور پمپ ریٹ کریں';

  @override
  String get goalLocalDesc => 'اپنے آس پاس کی جگہیں دیکھیں اور ریٹ کریں';

  @override
  String get goalAlwaysIncluded => 'ہمیشہ شامل';

  @override
  String get goalsFootnote =>
      'کچھ ڈیلیٹ نہیں ہوتا۔ اسے کسی بھی وقت سیٹنگز ← ایڈوانسڈ میں بدلیں۔';

  @override
  String get goalsContinue => 'جاری رکھیں';

  @override
  String get goalsContinueMaintenanceOnly => 'صرف مینٹیننس کے ساتھ جاری رکھیں';

  @override
  String get offerTitle1 => 'ThrottleIQ سے اور بھی کچھ چاہیے؟';

  @override
  String get offerTitle2 => 'ابھی بھی کم فیچرز پر چل رہے ہیں؟';

  @override
  String get offerBody => 'یہ حصے بند ہیں۔ جو آن کرنا چاہیں ان پر ٹک لگائیں۔';

  @override
  String get offerTurnOn => 'آن کریں';

  @override
  String get offerNotNow => 'ابھی نہیں';

  @override
  String get offerRemindWeek => 'ایک ہفتے بعد یاد دلائیں';

  @override
  String get offerDontAskAgain => 'دوبارہ نہ پوچھیں';

  @override
  String odometerCheckQuestion(String reading) {
    return 'کیا $reading اب بھی درست ہے؟';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'پچھلے چیک کے بعد آٹو ڈیٹیکٹڈ سفر کے $delta شامل ہیں';
  }

  @override
  String get odometerCheckPromptHint =>
      'اپنی بائیک کی ریڈنگ کی تصدیق کریں تاکہ مینٹیننس کی گنتی درست رہے۔';

  @override
  String get odometerCheckYesRight => 'ہاں، درست ہے';

  @override
  String get odometerCheckFixIt => 'ٹھیک کریں';

  @override
  String get odometerCheckNotNow => 'ابھی نہیں';

  @override
  String get odometerConfirmedToast => 'میٹر ریڈنگ کی تصدیق ہو گئی';

  @override
  String get spendOther => 'دیگر (نوٹس اور کام)';

  @override
  String get serviceRecordOther => 'دیگر';

  @override
  String get bikeNotesTitle => 'نوٹس';

  @override
  String get bikeNotesAll => 'تمام نوٹس';

  @override
  String get bikeNotesCardEmpty =>
      'اس بائیک کے لیے کوئی نوٹ یا کرنے کا کام لکھ لیں۔';

  @override
  String get bikeNotesEmpty => 'یہاں ابھی کچھ نہیں۔';

  @override
  String get bikeNotesNote => 'نوٹ';

  @override
  String get bikeNotesTodo => 'کرنے کا کام';

  @override
  String get bikeNotesTextHint => 'کیا یاد رکھنا ہے؟';

  @override
  String bikeNotesCostHint(String currency) {
    return 'خرچہ $currency میں (اختیاری)';
  }

  @override
  String get bikeNotesPin => 'مینٹیننس صفحے پر پن کریں';

  @override
  String get bikeNotesAdd => 'شامل کریں';

  @override
  String get bikeNotesSave => 'محفوظ کریں';

  @override
  String get bikeNotesDelete => 'ڈیلیٹ کریں';

  @override
  String get odometerMi => 'میٹر ریڈنگ (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'موجودہ ($value)';
  }

  @override
  String get snoozeThreeDays => '3 دن';

  @override
  String get snoozeOneWeek => '1 ہفتہ';

  @override
  String snoozeAfterDistance(String distance) {
    return '$distance بعد';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'ٹھیک ہے، $distance بعد پھر آئے گا۔';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return '$brand مینوئل سے ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'اندازہ: مٹی اور رک رک کر چلنے پر وقفے کم کرتا ہے، مینوئل سے نہیں';

  @override
  String get ridesOnThisBike => 'اس بائیک کی رائیڈز';

  @override
  String get setupHistoryLabel => 'اور کیا معلوم ہے؟';

  @override
  String get setupHistoryHelper =>
      'اگر کام ابھی ہوا ہے تو خانے خالی چھوڑ دیں۔ جو معلوم نہیں، وہ آپ کے چیک کرنے کے لیے فہرست میں آ جائے گا۔';

  @override
  String get setupHistoryDone => 'پہلے ہو چکا';

  @override
  String get setupHistoryNotFitted => 'میری بائیک میں نہیں';

  @override
  String get leanGaugesAction => 'جھکاؤ اور G گیج';

  @override
  String get voiceCoachSubtitle => 'سواری کے دوران بول کر خبردار کرتا ہے';

  @override
  String get voiceCoachOverspeed => 'تیز رفتاری، اوپر دی گئی حد پر';

  @override
  String get voiceCoachLean => 'جھکاؤ کا زاویہ';

  @override
  String get voiceCoachFatigue => 'تھکاوٹ: وقفے کا وقت';

  @override
  String get voiceCoachAction => 'وائس کوچ';

  @override
  String get lapTimerAction => 'لیپ ٹائمر (لائن یہاں)';

  @override
  String get leanEstimateLabel => 'جھکاؤ (اندازہ)';

  @override
  String get gForceLabel => 'G فورس';

  @override
  String get gForcePeakLabel => 'ٹاپ G';

  @override
  String get lapWaiting =>
      'لیپ ٹائمر: لیپ پورا کرنے کے لیے اس جگہ سے دوبارہ گزریں';

  @override
  String lapStatus(int count, String last, String best) {
    return 'لیپ $count · آخری $last · بہترین $best';
  }

  @override
  String get coachOverspeed => 'اوور اسپیڈ۔ آہستہ کریں۔';

  @override
  String get coachTakeABreak =>
      'آپ کافی دیر سے رائیڈ کر رہے ہیں۔ تھوڑا وقفہ لے لیں۔';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg ڈگری جھکاؤ۔';
  }

  @override
  String get leanLeftShort => 'بائیں';

  @override
  String get leanRightShort => 'دائیں';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'جھکاؤ $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'موڑ اور G فورس';

  @override
  String get analysisMaxLean => 'سب سے زیادہ جھکاؤ (اندازہ)';

  @override
  String get analysisLeanLeftRight => 'جھکاؤ بائیں / دائیں';

  @override
  String get analysisPeakLateral => 'موڑ پر ٹاپ g';

  @override
  String get analysisPeakBrake => 'بریک پر ٹاپ g';

  @override
  String get analysisPeakAccel => 'ایکسلریشن پر ٹاپ g';

  @override
  String get analysisSpeedMixTitle => 'اسپیڈ کی تقسیم (وقت · فاصلہ)';

  @override
  String get speedBandStopped => 'رکے ہوئے (5 km/h سے کم)';

  @override
  String get speedBandStoppedMph => 'رکے ہوئے (3 mph سے کم)';

  @override
  String speedBandUrban(int from, int to) {
    return 'شہر ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'تیز ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'بہت تیز ($from+)';
  }

  @override
  String get analysisCornersTitle => 'موڑ (اندازہ)';

  @override
  String get analysisCornersTotal => 'موڑ';

  @override
  String get analysisCornersLeftRight => 'بائیں / دائیں';

  @override
  String analysisCornersPerKm(String unit) {
    return 'فی $unit موڑ';
  }

  @override
  String get analysisLeaningShare => 'چلتے ہوئے جھکاؤ میں گزرا وقت';

  @override
  String get analysisLongestTurn => 'سب سے لمبا موڑ';

  @override
  String get analysisTrailBrake => 'جھکاؤ میں سخت بریک';

  @override
  String get analysisSkillsTitle => 'رائیڈنگ کی مہارت (اندازہ)';

  @override
  String get skillBraking => 'بریک';

  @override
  String get skillThrottle => 'ریس';

  @override
  String get skillCornering => 'بیلنس';

  @override
  String get skillPace => 'یکسانیت';

  @override
  String get skillSpeed => 'اسپیڈ کی پابندی';

  @override
  String analysisPer100Title(String unit) {
    return 'فی 100 $unit واقعات';
  }

  @override
  String get analysisClimbTitle => 'چڑھائی';

  @override
  String get analysisMaxGrade => 'سب سے کھڑی چڑھائی';

  @override
  String get analysisClimbRate => 'چڑھنے کی رفتار';

  @override
  String get analysisJamCostTitle => 'ٹریفک جام کا خرچہ (اندازہ)';

  @override
  String get analysisJamFuel => 'کھڑے کھڑے جلا پیٹرول';

  @override
  String get analysisJamMoney => 'خرچہ';

  @override
  String get chartLeanBalance => 'بائیں/دائیں جھکاؤ کا توازن';

  @override
  String get chartSpeedByHour => 'شروع کے گھنٹے کے حساب سے چلتی اسپیڈ';

  @override
  String insightFastestHour(String fast, String slow) {
    return '$fast پر شروع کریں تو سب سے تیز، $slow پر سب سے آہستہ';
  }

  @override
  String get chartHarshPer100Km => 'فی 100 km سخت واقعات';

  @override
  String get sensorCheckAction => 'سینسر چیک کریں';

  @override
  String sensorCheckScore(int score) {
    return 'سینسر کی حالت $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS نہیں مل رہا۔ لوکیشن کی اجازت دیکھیں اور کھلی جگہ جائیں۔';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS $meters m تک درست';
  }

  @override
  String get sensorCheckImuOk => 'موشن سینسر چل رہا ہے';

  @override
  String get sensorCheckImuMissing => 'موشن سینسر کی ریڈنگ نہیں آ رہی';

  @override
  String get sensorCheckBatteryOk =>
      'بیٹری سیٹنگز بیک گراؤنڈ ریکارڈنگ کی اجازت دیتی ہیں';

  @override
  String get sensorCheckBatteryLimited =>
      'بیٹری آپٹیمائزیشن بیک گراؤنڈ ریکارڈنگ روک سکتی ہے';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF رپورٹ';

  @override
  String get rideReportTitle => 'ThrottleIQ رائیڈ رپورٹ';

  @override
  String get recordingPreciseLocationOff =>
      'درست (Precise) لوکیشن بند ہے۔ رائیڈ ریکارڈ کرنے کے لیے اسے سیٹنگز میں آن کریں۔';

  @override
  String get autoTrackingChannelName => 'رائیڈ ریکارڈنگ';

  @override
  String get autoTrackingChannelDesc =>
      'جب ThrottleIQ رائیڈ ریکارڈ کرے یا رائیڈ پر نظر رکھے، تب نظر آتا ہے۔';

  @override
  String get autoTrackingWatchingNotification => 'رائیڈز پر نظر ہے';

  @override
  String get indriyoNoSignal => 'کیمرے کا سگنل نہیں';

  @override
  String get indriyoMirrorOnly => 'صرف شیشہ - کوئی الرٹ نہیں';

  @override
  String statsShareGetApp(String link) {
    return 'ThrottleIQ لیں: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return '$name کو اس رائیڈ سے ہٹائیں؟';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'انہیں نظر آنا بند ہو جائے گا کہ گروپ کہاں ہے، اور وہ کوڈ سے اس رائیڈ میں دوبارہ شامل نہیں ہو سکیں گے۔';

  @override
  String get groupRideEndForAllTitle => 'گروپ رائیڈ سب کے لیے ختم کریں؟';

  @override
  String get groupRideEndForAllBody =>
      'یہ رائیڈ آپ نے شروع کی تھی، اس لیے آپ کے جانے سے یہ پورے گروپ کے لیے ختم ہو جائے گی اور رائیڈ کا کوڈ کام کرنا بند کر دے گا۔ آپ کی اپنی رائیڈ ریکارڈ ہوتی رہے گی۔';

  @override
  String notifFollowedYou(String name) {
    return '$name نے آپ کو فالو کر لیا';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name نے آپ کو ساتھ رائیڈ کے لیے بلایا ہے';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name آپ کی رائیڈ میں شامل ہو گئے';
  }

  @override
  String get feedLiveBadge => 'لائیو';

  @override
  String feedRidingCount(int count) {
    return '$count رائیڈ پر';
  }

  @override
  String get deleteReplyQuestion => 'جواب ڈیلیٹ کریں؟';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جواب',
      one: '1 جواب',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'جگہ شامل ہو گئی';

  @override
  String simpleHomeCallEmergency(String number) {
    return '$number پر کال کریں (ایمرجنسی)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'مجھے مدد چاہیے۔ میری آخری معلوم لوکیشن، $minutes منٹ پرانی: $link';
  }

  @override
  String get privacyPolicy => 'پرائیویسی پالیسی';

  @override
  String get privacyPolicySubtitle =>
      'ہم کیا محفوظ کرتے ہیں، کون دیکھتا ہے، اور اسے کیسے ڈیلیٹ کریں';

  @override
  String get byContinuingYouAgree =>
      'جاری رکھنے کا مطلب ہے کہ آپ کمیونٹی کے اصول اور پرائیویسی پالیسی مانتے ہیں۔';

  @override
  String get forgotPassword => 'پاس ورڈ بھول گئے؟';

  @override
  String passwordResetSent(String email) {
    return 'اگر $email کا اکاؤنٹ ہے تو پاس ورڈ ری سیٹ کرنے کا لنک آ رہا ہے۔ اپنا اِن باکس اور اسپیم فولڈر دیکھیں۔';
  }

  @override
  String get deleteAccountExplain =>
      'یہ واپس نہیں ہو سکتا۔ ہو سکتا ہے آپ سے دوبارہ سائن اِن کرنے کو کہا جائے۔\n\nابھی ڈیلیٹ ہوگا: آپ کا سائن اِن، اس فون پر سب کچھ، اور آپ کی کلاؤڈ رائیڈز اور GPS ٹریکس، شیئر شدہ رائیڈز، بائیکس، مینٹیننس اور پیٹرول لاگز، محفوظ روٹس، ایمرجنسی کانٹیکٹس، میڈیکل کارڈ، فالوز، نوٹیفکیشنز اور لائیو لنکس۔ آپ کی پروفائل چھپا دی جاتی ہے۔\n\nابھی ڈیلیٹ نہیں ہوگا: فورم کی پوسٹس اور جواب، کمنٹس، ریویوز، جگہیں، میسجز، گروپ رائیڈز، اپ لوڈ کی ہوئی تصویریں، حادثوں کے ریکارڈ، بیجز، اور آپ کی پروفائل اور یوزر نیم کا ریکارڈ۔ یہ سب، اور جو کچھ ابھی نہ ہٹ سکا، 30 دن کے اندر ہاتھ سے ڈیلیٹ کیا جاتا ہے، جب آپ اسی ای میل سے hello@blankframe.tech پر ای میل کریں جس سے سائن اپ کیا تھا۔';

  @override
  String bugReportSendTo(String email) {
    return 'رپورٹ $email پر بھیجیں۔';
  }

  @override
  String get timeAgoJustNow => 'ابھی ابھی';

  @override
  String timeAgoSeconds(String count) {
    return '$count سیکنڈ پہلے';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count منٹ پہلے';
  }

  @override
  String timeAgoHours(String count) {
    return '$count گھنٹے پہلے';
  }

  @override
  String timeAgoDays(String count) {
    return '$count دن پہلے';
  }

  @override
  String get thisIsEbike => 'یہ الیکٹرک بائیک ہے';

  @override
  String get checkHintFuel => 'مثلاً Octane 95، Shell V-Power، ٹینکی 14L';

  @override
  String get checkHintOilChange => 'مثلاً Motul 7100 10W-40 سنتھیٹک (1.2L)';

  @override
  String get checkHintOilFilter => 'مثلاً K&N KN-204-1، OEM 16097-0008';

  @override
  String get checkHintTire =>
      'مثلاً اگلا: 110/70 R17 (DOT 2423)، پچھلا: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain => 'مثلاً DID 520 X-Ring (114 لنک)، Motul چین پیسٹ';

  @override
  String get checkHintChainTension => 'مثلاً سائیڈ اسٹینڈ پر 25-30 mm ڈھیلی';

  @override
  String get checkHintBrakeFluid => 'مثلاً Motul DOT 5.1 / DOT 4 بریک آئل';

  @override
  String get checkHintFrontPads => 'مثلاً Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'مثلاً Nissin OEM پچھلے پیڈ / شو';

  @override
  String get checkHintSparkPlug => 'مثلاً NGK CPR8EA-9، گیپ 0.8-0.9mm';

  @override
  String get checkHintBattery => 'مثلاً Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'مثلاً Motul Motocool Expert 50:50 پری مکس';

  @override
  String get checkHintAirFilter => 'مثلاً BMC / K&N دھونے والا ایئر فلٹر';

  @override
  String get checkHintOther =>
      'مثلاً برانڈ، اسپیکس، پارٹ نمبر، بننے کی تاریخ، نوٹس...';

  @override
  String get placeAddedOnRideMap =>
      'اسپیڈ کیمرہ شامل ہو گیا۔ یہ رائیڈ کے نقشے پر نظر آتا ہے۔';

  @override
  String rideShareText(String link) {
    return 'یہ رائیڈ ThrottleIQ پر دیکھیں: $link';
  }

  @override
  String get rideCardScanHint => 'رائیڈ دیکھنے کے لیے اسکین کریں';
}
