// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get suggestedForYou => 'แนะนำสำหรับคุณ';

  @override
  String get showMore => 'ดูเพิ่มเติม';

  @override
  String get settingsTitle => 'ตั้งค่า';

  @override
  String get riderFallbackName => 'ไบค์เกอร์';

  @override
  String get appearanceSection => 'รูปลักษณ์';

  @override
  String get languageSection => 'ภาษา';

  @override
  String get languageSystemLabel => 'ตามระบบ';

  @override
  String get languageSystemDescription => 'ใช้ภาษาเดียวกับโทรศัพท์';

  @override
  String get emergencyContactsSection => 'ผู้ติดต่อฉุกเฉิน';

  @override
  String get emergencyContactsDescription =>
      'ใช้ในการ์ด SafeQR และปุ่มฉุกเฉินในโหมดเรียบง่าย ตอนนี้ ThrottleIQ ยังตรวจจับอุบัติเหตุหรือแจ้งเตือนใครไม่ได้';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ ยังไม่แจ้งเตือนผู้ติดต่อเหล่านี้โดยอัตโนมัติ';

  @override
  String get emergencyContactsAckTitle => 'ผู้ติดต่อจะยังไม่ได้รับการแจ้งเตือน';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ บันทึกผู้ติดต่อนี้แล้ว แต่ยังส่ง SMS หรืออีเมลหาเขาหลังเกิดอุบัติเหตุไม่ได้ ระหว่างนี้ บอกเส้นทางให้ใครสักคนรู้ก่อนออกไปขี่';

  @override
  String get emergencyContactsAckAction => 'เข้าใจแล้ว';

  @override
  String get emergencyContactsEmpty =>
      'ยังไม่มีผู้ติดต่อ เพิ่มคนที่คุณไว้ใจได้เลย';

  @override
  String emergencyContactsLoadError(String error) {
    return 'โหลดผู้ติดต่อไม่ได้: $error';
  }

  @override
  String get addAction => 'เพิ่ม';

  @override
  String get cancelAction => 'ยกเลิก';

  @override
  String get addEmergencyContactTitle => 'เพิ่มผู้ติดต่อฉุกเฉิน';

  @override
  String get contactNameField => 'ชื่อ';

  @override
  String get contactPhoneField => 'เบอร์โทร';

  @override
  String get contactEmailFieldOptional => 'อีเมล (ไม่บังคับ)';

  @override
  String get signOutAction => 'ออกจากระบบ';

  @override
  String get navSocialLabel => 'โซเชียล';

  @override
  String get navRidesLabel => 'ทริป';

  @override
  String get navRecordLabel => 'บันทึกทริป';

  @override
  String get navPlacesLabel => 'สถานที่';

  @override
  String get navProfileLabel => 'โปรไฟล์';

  @override
  String get bikePickerSheetTitle => 'วันนี้ขี่คันไหน';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ทริป',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'เปลี่ยน';

  @override
  String get ridesStatLabel => 'ทริป';

  @override
  String get kilometresStatLabel => 'กิโลเมตร';

  @override
  String get dayStreakStatLabel => 'วันต่อเนื่อง';

  @override
  String get rideNotFoundMessage => 'ไม่พบทริปนี้';

  @override
  String get niceRideGreeting => 'ขี่ดีมาก!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'ขี่ดีมาก $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'เวลารวม';

  @override
  String get avgSpeedStatLabel => 'เฉลี่ย';

  @override
  String get maxSpeedStatLabel => 'สูงสุด';

  @override
  String get movingStatLabel => 'รถวิ่ง';

  @override
  String get jamStatLabel => 'รถติด';

  @override
  String get scoreSmoothLabel => 'นุ่มนวล';

  @override
  String get scoreSteadyLabel => 'นิ่งดี';

  @override
  String get scoreAggressiveLabel => 'ขี่ดุ';

  @override
  String get speedBandIdleLabel => 'คลาน';

  @override
  String get speedBandNormalLabel => 'ปกติ';

  @override
  String get speedBandBriskLabel => 'เร็ว';

  @override
  String get speedBandHardLabel => 'เร็วมาก';

  @override
  String get speedOutlierTitle => 'เร็วกว่าปกติของถนนช่วงนี้';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'บางช่วงของทริปนี้คุณขี่ถึง $riderKmh km/h คนที่ขี่ช่วงนี้มักอยู่ราว ๆ $baselineKmh km/h';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'บางช่วงของทริปนี้คุณขี่ถึง $riderMph ไมล์/ชม. คนที่ขี่ช่วงนี้มักอยู่ราว ๆ $baselineMph ไมล์/ชม.';
  }

  @override
  String get ridingScoreLabel => 'คะแนนการขับขี่';

  @override
  String get outOf100Label => 'เต็ม 100';

  @override
  String get hardBrakesStatLabel => 'เบรกกะทันหัน';

  @override
  String get rapidAccelStatLabel => 'เร่งกะทันหัน';

  @override
  String get highJerkStatLabel => 'กระชากแรง';

  @override
  String get routeSectionLabel => 'เส้นทาง';

  @override
  String get saveAndDoneAction => 'บันทึกแล้วปิด';

  @override
  String get shareAction => 'แชร์';

  @override
  String get rideReplayPlay => 'เล่นภาพย้อนทริป';

  @override
  String get rideReplayPause => 'หยุดภาพย้อนทริปชั่วคราว';

  @override
  String get exportJsonAction => 'ส่งออก JSON';

  @override
  String get exportGpxAction => 'ส่งออก GPX';

  @override
  String get exportCsvAction => 'ส่งออก CSV';

  @override
  String get exportFailedMessage => 'ส่งออกไม่สำเร็จ';

  @override
  String get telemetrySectionLabel => 'ข้อมูลเทเลเมทรี';

  @override
  String get ridingPaceLabel => 'ความเร็วเฉลี่ยขณะวิ่ง';

  @override
  String get movingStoppedLabel => 'วิ่ง / จอด';

  @override
  String get routeGpsDetailsLabel => 'รายละเอียด GPS ของเส้นทาง';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count จุดพิกัด',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'จุดเริ่ม';

  @override
  String get finishPointLabel => 'จุดสิ้นสุด';

  @override
  String get exploreFullRouteAction => 'ดูเส้นทางเต็มบนแผนที่';

  @override
  String get saveAsRouteAction => 'บันทึกเป็นเส้นทาง';

  @override
  String get mapExpandHintLabel => 'แตะแผนที่เพื่อขยาย';

  @override
  String get elevationGainLabel => 'ไต่ขึ้นรวม';

  @override
  String get elevationLossLabel => 'ไต่ลงรวม';

  @override
  String get elevationProfileLabel => 'กราฟความสูง';

  @override
  String get speedProfileLabel => 'กราฟความเร็ว';

  @override
  String get rideExportShareSubject => 'ไฟล์ทริปจาก ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'ตรวจจับทริปอัตโนมัติ';

  @override
  String get autoTrackingTileSubtitle =>
      'บันทึกทริปให้โดยไม่ต้องกดเริ่ม ใช้แบตประมาณ 3–5% ต่อวันในช่วงที่ไม่ได้ขี่';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'เปิดบริการตำแหน่งเพื่อให้ ThrottleIQ ตรวจจับทริปได้';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'ต้องมีสิทธิ์เข้าถึงตำแหน่งจึงจะตรวจจับทริปได้ แตะ \"ตั้งค่า\" เปิด \"ตำแหน่ง\" เลือก \"ตลอดเวลา\" (Android: \"อนุญาตตลอดเวลา\") แล้วกลับมาเปิดใหม่อีกครั้ง';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ ต้องใช้ตำแหน่งในเบื้องหลังเพื่อตรวจจับทริป แตะ \"ตั้งค่า\" เปิด \"ตำแหน่ง\" เลือก \"ตลอดเวลา\" (Android: \"อนุญาตตลอดเวลา\") แล้วกลับมาเปิดใหม่อีกครั้ง';

  @override
  String get autoTrackingStartFailedMessage =>
      'เริ่มติดตามในเบื้องหลังบนเครื่องนี้ไม่ได้';

  @override
  String get bikeConfirmationTitle => 'ทริปนี้ขี่คันไหน';

  @override
  String get bikeConfirmationBody =>
      'เราตรวจจับทริปนี้อัตโนมัติและบันทึกไว้กับรถที่ใช้อยู่ ช่วยยืนยันเพื่อให้การเตือนเซอร์วิสตรงกับความจริง';

  @override
  String get bikeConfirmationUpdatedMessage => 'อัปเดตทริปแล้ว';

  @override
  String get notAMotorcycleRideAction => 'ไม่ได้ขี่มอเตอร์ไซค์';

  @override
  String get notAMotorcycleRideConfirmTitle =>
      'ทริปนี้ไม่ได้ขี่มอเตอร์ไซค์ใช่ไหม';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'ทริปนี้จะถูกลบและระยะทางจะถูกหักออกจากรถ เพื่อให้การเตือนเซอร์วิสยังแม่นยำ ถ้าแชร์ไว้ โพสต์ก็จะถูกลบด้วย และกู้คืนไม่ได้';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'บันทึกไว้กับ $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'เปลี่ยนรถ';

  @override
  String get rideModeSoloLabel => 'เดี่ยว';

  @override
  String get rideModeGroupLabel => 'กลุ่ม';

  @override
  String get rideModeInviteFriendsAction => 'ชวนเพื่อน';

  @override
  String get rideModeJoinByCodeAction => 'เข้าร่วมด้วยโค้ด';

  @override
  String get joinRideByCodeTitle => 'เข้าร่วมทริป';

  @override
  String get joinRideByCodeSubtitle => 'ใส่โค้ด 6 ตัวที่คนสร้างทริปแชร์ให้คุณ';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'เข้าร่วม';

  @override
  String get joinRideCodeInvalidFormat => 'โค้ดนี้ดูไม่ถูกต้อง';

  @override
  String get joinRideGenericError =>
      'เข้าร่วมทริปนั้นไม่ได้ เช็กโค้ดแล้วลองอีกครั้ง';

  @override
  String get shareRideCodeButtonTooltip => 'แชร์โค้ดทริป';

  @override
  String get shareRideCodeTitle => 'แชร์โค้ดของทริปนี้';

  @override
  String get shareRideCodeSubtitle =>
      'ใครมีโค้ดนี้ก็เข้าร่วมได้ตลอดที่ทริปยังดำเนินอยู่';

  @override
  String get shareRideCodeCopyAction => 'คัดลอกโค้ด';

  @override
  String get shareRideCodeShareAction => 'แชร์';

  @override
  String get shareRideCodeCopied => 'คัดลอกโค้ดแล้ว';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'มาร่วมทริป \"$rideName\" ของฉันบน ThrottleIQ ใช้โค้ด $code เข้าร่วมได้เลย!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'การ์ดข้อมูลการแพทย์แบบสแกนได้ สำหรับเจ้าหน้าที่กู้ภัย';

  @override
  String get safeQrIntro =>
      'ใครก็สแกนได้ด้วยกล้องโทรศัพท์ ไม่ต้องมีแอปหรือบัญชี กรอกข้อมูลที่คุณอยากให้เจ้าหน้าที่กู้ภัยหรือตำรวจจราจรรู้';

  @override
  String get safeQrEmptyStateHint => 'ใส่กรุ๊ปเลือดด้านล่างเพื่อสร้างการ์ด';

  @override
  String get safeQrMedicalInfoSection => 'ข้อมูลการแพทย์';

  @override
  String get safeQrBloodGroupField => 'กรุ๊ปเลือด';

  @override
  String get safeQrBloodGroupHint => 'เช่น O+';

  @override
  String get safeQrAllergiesField => 'อาการแพ้';

  @override
  String get safeQrConditionsField => 'โรคประจำตัว';

  @override
  String get safeQrMedicationsField => 'ยาที่ใช้อยู่';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (ผู้ติดต่อฉุกเฉินคนแรกของคุณ) จะถูกใส่ในการ์ดโดยอัตโนมัติ';
  }

  @override
  String get safeQrNoContactNote =>
      'เพิ่มผู้ติดต่อฉุกเฉินด้านบน แล้วระบบจะใส่ในการ์ดนี้ให้อัตโนมัติ';

  @override
  String get safeQrSaveAction => 'บันทึก';

  @override
  String get safeQrSavedMessage => 'บันทึกข้อมูล SafeQR แล้ว';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'เก็บไว้เป็นส่วนตัวในบัญชีของคุณ ติดตั้งแอปใหม่หรือเปลี่ยนเครื่องข้อมูลก็กลับมา มีแค่คุณที่เห็นข้อมูลนี้ จนกว่าจะมีคนสแกน QR';

  @override
  String get safeQrShareImageAction => 'บันทึกหรือแชร์ภาพ QR';

  @override
  String get myQrTitle => 'QR ของฉัน';

  @override
  String get myQrIntro =>
      'ใครสแกนโค้ดนี้จะติดตามคุณ ใช้ตัวสแกนของ ThrottleIQ หรือกล้องโทรศัพท์ก็ได้';

  @override
  String get myQrShareAction => 'แชร์';

  @override
  String get myQrSaveAction => 'บันทึกภาพ';

  @override
  String myQrShareText(String link) {
    return 'ติดตามฉันบน ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'บันทึก QR ลงในรูปภาพแล้ว';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ บันทึกลงในรูปภาพไม่ได้ อนุญาตการเข้าถึงรูปภาพในการตั้งค่า';

  @override
  String get myQrImageFailed => 'สร้างภาพ QR ของคุณไม่ได้';

  @override
  String get scanQrAction => 'สแกน QR';

  @override
  String get scanQrTitle => 'สแกน QR ของเพื่อนไบค์เกอร์';

  @override
  String get scanQrHint =>
      'ส่องกล้องไปที่ QR ThrottleIQ ของไบค์เกอร์คนอื่นเพื่อติดตาม';

  @override
  String get scanQrTorch => 'ไฟฉาย';

  @override
  String get scanQrCameraDenied =>
      'ยังไม่ได้อนุญาตให้ใช้กล้อง เปิดในการตั้งค่าเพื่อสแกน QR';

  @override
  String get scanQrCameraError => 'เปิดกล้องไม่ได้';

  @override
  String followLinkFollowed(String name) {
    return 'ติดตาม $name แล้ว';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'คุณติดตาม $name อยู่แล้ว';
  }

  @override
  String get followLinkSelf => 'นี่คือ QR ของคุณเอง';

  @override
  String get followLinkInvalid => 'นี่ไม่ใช่โค้ดไบค์เกอร์ของ ThrottleIQ';

  @override
  String get followLinkSignInFirst =>
      'เข้าสู่ระบบเพื่อติดตามไบค์เกอร์คนนี้ให้เสร็จ';

  @override
  String get followLinkFailed =>
      'ติดตามไบค์เกอร์คนนี้ไม่ได้ เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get safeQrShareImageFailed => 'สร้างภาพ QR ไม่ได้';

  @override
  String get weatherUnavailableTooltip => 'ไม่มีข้อมูลสภาพอากาศสำหรับทริปนี้';

  @override
  String get weatherUnavailableLabel => 'ไม่มีข้อมูลอากาศ';

  @override
  String get overspeedSettingTitle => 'เตือนเมื่อความเร็วเกิน';

  @override
  String get overspeedSettingSubtitle =>
      'สั่นและแสดงเตือนบนจอเมื่อเกินความเร็วนี้';

  @override
  String get alertFlashSettingTitle => 'กะพริบแผนที่เมื่อมีการเตือน';

  @override
  String get alertFlashSettingSubtitle =>
      'เปลี่ยนสีหน้าจอขับขี่เมื่อเบรกกะทันหัน ความเร็วเกิน หรือเหนื่อยล้า';

  @override
  String get iosAutoTrackingAdvisory =>
      'บน iOS ถ้าอยากให้ตรวจจับทริปได้ต่อเนื่อง ให้ปล่อย ThrottleIQ ทำงานอยู่เบื้องหลัง อย่าปัดปิดแอปจากตัวสลับแอป';

  @override
  String get recentDetectionsTitle => 'ประวัติการตรวจจับอัตโนมัติ';

  @override
  String get recentDetectionsSubtitle =>
      'ดูการเดินทางล่าสุดที่ระบบอัตโนมัติบันทึกไว้หรือทิ้งไป';

  @override
  String get recentDetectionsEmpty => 'ยังไม่มีการตรวจจับอัตโนมัติช่วงนี้';

  @override
  String get rejectionTooShort => 'ระยะทางสั้นเกินไป';

  @override
  String get rejectionTooSlow => 'ความเร็วต่ำเกินกว่าจะนับเป็นทริป';

  @override
  String get rejectionTooFewFixes => 'จับพิกัด GPS ได้ไม่พอ';

  @override
  String get rejectionNoMovement => 'ไม่พบการเคลื่อนที่ของรถ';

  @override
  String get rideAlertHardBraking => 'เบรกเบา ๆ หน่อย';

  @override
  String get rideAlertRapidAccel => 'ค่อย ๆ บิดคันเร่ง';

  @override
  String get rideAlertOverspeed => 'ระวังความเร็ว';

  @override
  String get rideAlertFatigue => 'ได้เวลาแวะพักแล้ว';

  @override
  String get liveShareAgainAction => 'แชร์ลิงก์อีกครั้ง';

  @override
  String get liveShareStopAction => 'หยุดแชร์ตอนนี้';

  @override
  String get liveShareStopDescription =>
      'ลิงก์จะใช้ไม่ได้ แต่ทริปของคุณยังบันทึกต่อ';

  @override
  String get email => 'อีเมล';

  @override
  String get emailRequired => 'ต้องใส่อีเมล';

  @override
  String get invalidEmail => 'อีเมลไม่ถูกต้อง';

  @override
  String get password => 'รหัสผ่าน';

  @override
  String get showPassword => 'แสดงรหัสผ่าน';

  @override
  String get passwordTooShort => 'รหัสผ่านสั้นเกินไป';

  @override
  String get signIn => 'เข้าสู่ระบบ';

  @override
  String get orDivider => 'หรือ';

  @override
  String get continueWithGoogle => 'ไปต่อด้วย Google';

  @override
  String get noAccountPrompt => 'ยังไม่มีบัญชีใช่ไหม ';

  @override
  String get signUp => 'สมัคร';

  @override
  String get welcomeBack => 'ยินดีต้อนรับกลับมา';

  @override
  String get signInSubtitle => 'เข้าสู่ระบบเพื่อบันทึกทริปต่อ';

  @override
  String get startRide => 'เริ่มทริป';

  @override
  String get autoTracking => 'ติดตามอัตโนมัติ';

  @override
  String get maintenance => 'บำรุงรักษา';

  @override
  String get thatUsernameTakenTry => 'ชื่อผู้ใช้นี้มีคนใช้แล้ว ลองชื่ออื่น';

  @override
  String errorWithDetail(Object e) {
    return 'ข้อผิดพลาด: $e';
  }

  @override
  String get whatShouldWeCall => 'ให้เราเรียกคุณว่าอะไร';

  @override
  String get addFirstBike => 'เพิ่มรถคันแรกของคุณ';

  @override
  String get nameHandleSoCommunity =>
      'ชื่อและ @ชื่อผู้ใช้ เพื่อให้คนในชุมชนหาคุณเจอ';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ เก็บทริปและการบำรุงรักษาแยกตามรถแต่ละคัน';

  @override
  String get continueAction => 'ต่อไป →';

  @override
  String get addBikeTakeTour => 'เพิ่มรถแล้วเริ่มทัวร์';

  @override
  String get backArrow => '← กลับ';

  @override
  String get skipNow => 'ข้ามไปก่อน';

  @override
  String get fullName => 'ชื่อ-นามสกุล *';

  @override
  String get eGRahimHossain => 'เช่น สมชาย ใจดี';

  @override
  String get nameRequired => 'ต้องใส่ชื่อ';

  @override
  String get username => 'ชื่อผู้ใช้ *';

  @override
  String get lettersNumbersUnderscore3 => 'ตัวอักษร ตัวเลข ขีดล่าง · 3–20 ตัว';

  @override
  String get n320CharactersLetters => '3-20 ตัว: ตัวอักษร ตัวเลข ขีดล่าง';

  @override
  String get brand => 'ยี่ห้อ *';

  @override
  String get model => 'รุ่น *';

  @override
  String get year => 'ปี';

  @override
  String get engineCc => 'ซีซีเครื่อง';

  @override
  String get exitDemo => 'ออกจากเดโม';

  @override
  String get yourInfo => 'ข้อมูลของคุณ';

  @override
  String get yourBike => 'รถของคุณ';

  @override
  String get featureTour => 'ทัวร์ฟีเจอร์';

  @override
  String get createAccount => 'สร้างบัญชี';

  @override
  String get back => 'กลับ';

  @override
  String get joinThrottleiq => 'เข้าร่วม ThrottleIQ';

  @override
  String get trackEveryRideRemember => 'เก็บทุกทริป จำได้ทุกกิโล';

  @override
  String get n6Characters => '6 ตัวขึ้นไป';

  @override
  String get min6Characters => 'อย่างน้อย 6 ตัว';

  @override
  String get confirmPassword => 'ยืนยันรหัสผ่าน';

  @override
  String get passwordsDoNotMatch => 'รหัสผ่านไม่ตรงกัน';

  @override
  String get signUpWithGoogle => 'สมัครด้วย Google';

  @override
  String get alreadyHaveAccount => 'มีบัญชีอยู่แล้วใช่ไหม ';

  @override
  String get rideSmarterTrackDeeper => 'ขี่ฉลาดขึ้น เก็บข้อมูลลึกขึ้น';

  @override
  String get skipTour => 'ข้ามทัวร์';

  @override
  String get addBike => 'เพิ่มรถ';

  @override
  String get active => 'ใช้อยู่';

  @override
  String get distance => 'ระยะทาง';

  @override
  String get directions => 'นำทาง';

  @override
  String get backTour => 'กลับไปที่ทัวร์';

  @override
  String get next => 'ถัดไป →';

  @override
  String get closeGuide => 'ปิดคำแนะนำ';

  @override
  String get throttleiqLiveRide => 'ทริปสดของ ThrottleIQ';

  @override
  String get liveSharingStopped => 'หยุดแชร์ตำแหน่งสดแล้ว';

  @override
  String get discardThisRide => 'ทิ้งทริปนี้ไหม';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance ในเวลา $duration จะถูกลบ ทริปนี้จะไม่ถูกบันทึกในประวัติและกู้คืนไม่ได้';
  }

  @override
  String get keepRecording => 'บันทึกต่อ';

  @override
  String get discard => 'ทิ้ง';

  @override
  String get liveSharing => 'กำลังแชร์ตำแหน่งสด';

  @override
  String get turnShareLiveLocation => 'เปิดและแชร์ตำแหน่งสด';

  @override
  String get distanceLabel => 'ระยะทาง';

  @override
  String get avgSpeed => 'ความเร็วเฉลี่ย';

  @override
  String get confidence => 'ความมั่นใจ';

  @override
  String get resume => 'ไปต่อ';

  @override
  String get pause => 'พัก';

  @override
  String get endRide => 'จบทริป';

  @override
  String get discardRide => 'ทิ้งทริป';

  @override
  String get rideKeptFromLast => 'มีทริปค้างจากครั้งก่อน';

  @override
  String get resumeCarryDiscardIt =>
      'กดไปต่อเพื่อบันทึกทริปเดิม หรือทิ้งแล้วเริ่มใหม่';

  @override
  String get crashDetected => 'ตรวจพบอุบัติเหตุ';

  @override
  String get okEmergencyContactsWill =>
      'คุณโอเคไหม ถ้าไม่ตอบก่อนหมดเวลา ทริปนี้จะถูกบันทึกว่าอาจเกิดอุบัติเหตุ ThrottleIQ จะไม่ติดต่อใครแทนคุณ';

  @override
  String get seconds => 'วินาที';

  @override
  String get imOk => 'ฉันโอเค';

  @override
  String get brakeCaps => 'เบรก';

  @override
  String get accelCaps => 'เร่ง';

  @override
  String get turnOnLocation => 'เปิดตำแหน่ง';

  @override
  String get openAppSettings => 'เปิดการตั้งค่าแอป';

  @override
  String get reportProblem => 'แจ้งปัญหา';

  @override
  String get noBikeYet => 'ยังไม่มีรถ';

  @override
  String get addBikeRideThrottleiq =>
      'เพิ่มรถที่คุณขี่ แล้ว ThrottleIQ จะเริ่มเก็บข้อมูลให้ได้';

  @override
  String get addABike => 'เพิ่มรถ';

  @override
  String get backgroundLocation => 'ตำแหน่งในเบื้องหลัง';

  @override
  String get backgroundLocationRationale =>
      'เมื่อเปิด \"ตรวจจับทริปอัตโนมัติ\" ThrottleIQ จะเก็บข้อมูลตำแหน่งของคุณเพื่อตรวจจับและบันทึกทริป แม้ในขณะที่ปิดแอปหรือไม่ได้ใช้งานแอปอยู่ แอปจะตรวจการเคลื่อนไหวก่อน และเปิด GPS เฉพาะเมื่อคุณกำลังเดินทางด้วยรถ หน้าจอถัดไปจะขอสิทธิ์เข้าถึงตำแหน่งแบบ \"อนุญาตตลอดเวลา\" คุณปิดได้ทุกเมื่อในการตั้งค่า';

  @override
  String get notNow => 'ไว้ทีหลัง';

  @override
  String get continueLabel => 'ต่อไป';

  @override
  String get turnOnCaps => 'เปิด';

  @override
  String get settingsCaps => 'ตั้งค่า';

  @override
  String get close => 'ปิด';

  @override
  String get fetchingRoute => 'กำลังโหลดเส้นทาง…';

  @override
  String get routeNotAvailable => 'ไม่มีข้อมูลเส้นทาง';

  @override
  String get zoomIn => 'ซูมเข้า';

  @override
  String get zoomOut => 'ซูมออก';

  @override
  String get recenterRoute => 'กลับมาที่เส้นทาง';

  @override
  String get fullscreenMap => 'แผนที่เต็มจอ';

  @override
  String get rideRecorded => 'บันทึกทริปแล้ว';

  @override
  String get unknownDate => 'ไม่ทราบวันที่';

  @override
  String get savedCaps => 'บันทึกแล้ว';

  @override
  String get discardedCaps => 'ทิ้งแล้ว';

  @override
  String get briefTripNotClassified => 'เดินทางสั้น ๆ ไม่นับเป็นทริป';

  @override
  String get activeHours => 'ช่วงเวลาตรวจจับ';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'ตรวจจับทริปเฉพาะช่วง $startMinutes ถึง $endMinutes';
  }

  @override
  String get watchingRidesAllDay => 'ตรวจจับทริปตลอดทั้งวัน';

  @override
  String get fromLabel => 'ตั้งแต่';

  @override
  String get untilLabel => 'ถึง';

  @override
  String get startTimeMustBe => 'เวลาเริ่มต้องมาก่อนเวลาสิ้นสุด';

  @override
  String get endRideQuestion => 'จบทริปไหม';

  @override
  String get rideWillBeSaved => 'ทริปของคุณจะถูกบันทึก';

  @override
  String get shareRideAfterSaving => 'แชร์ทริปหลังบันทึก';

  @override
  String get keepRiding => 'ขี่ต่อ';

  @override
  String endRideCutIdle(String time) {
    return 'จบที่ $time ตอนที่รถหยุด';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'ตัด $minutes นาทีสุดท้ายที่ไม่ได้อยู่บนรถออก';
  }

  @override
  String get endRidePressHold => 'จบทริป กดค้างไว้';

  @override
  String get keepHolding => 'กดค้างต่อไป…';

  @override
  String get holdEndRide => 'กดค้างเพื่อจบทริป';

  @override
  String get startRidePressHold => 'เริ่มทริป กดค้างไว้';

  @override
  String get goCaps => 'ไป';

  @override
  String get holdCaps => 'กดค้าง';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ กำลังบันทึกทริปของคุณในเบื้องหลัง';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ ตรวจพบทริปและกำลังบันทึกอยู่';

  @override
  String get rideRecordingActive => 'กำลังบันทึกทริป';

  @override
  String get rideDetected => 'ตรวจพบทริป';

  @override
  String get recordingLocationOff =>
      'ตำแหน่งปิดอยู่ เปิดบริการตำแหน่งเพื่อเริ่มทริป';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ ต้องได้สิทธิ์เข้าถึงตำแหน่งเพื่อบันทึกทริปของคุณ อนุญาตได้ในการตั้งค่า';

  @override
  String get addBikeBeforeRecording => 'เพิ่มรถก่อนบันทึกทริป';

  @override
  String get recordingStartFailed => 'เริ่มทริปไม่ได้ ลองอีกครั้ง';

  @override
  String get aRider => 'ไบค์เกอร์คนหนึ่ง';

  @override
  String get followUnnamedRider => 'ไบค์เกอร์คนนี้';

  @override
  String livePositionsUnavailable(Object e) {
    return 'ดูตำแหน่งสดไม่ได้: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'ไม่ได้ให้สิทธิ์เข้าถึงตำแหน่ง คนในกลุ่มจึงมองไม่เห็นคุณ แต่คุณยังเห็นพวกเขา';

  @override
  String locationUnavailable(Object e) {
    return 'หาตำแหน่งไม่ได้: $e';
  }

  @override
  String get leaveGroupRide => 'ออกจากทริปกลุ่มไหม';

  @override
  String get othersStopSeeingPosition =>
      'คนอื่นจะไม่เห็นตำแหน่งของคุณอีก แต่การบันทึกทริปของคุณยังทำงานอยู่ ไปจบได้ที่หน้าทริป';

  @override
  String get stay => 'อยู่ต่อ';

  @override
  String get leave => 'ออก';

  @override
  String couldntLeave(Object e) {
    return 'ออกไม่ได้: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'ไม่ได้ให้สิทธิ์ใช้ไมโครโฟน แต่คุณยังได้ยินเสียงกลุ่ม';

  @override
  String couldntStartRecording(Object e) {
    return 'เริ่มอัดเสียงไม่ได้: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'ส่งข้อความเสียงไม่ได้: $e';
  }

  @override
  String get groupRide => 'ทริปกลุ่ม';

  @override
  String get thisGroupRideNo => 'ทริปกลุ่มนี้ไม่มีอยู่แล้ว';

  @override
  String get recordingReleaseSend => 'กำลังอัด ปล่อยเพื่อส่ง';

  @override
  String playing(Object note) {
    return 'กำลังเล่น $note…';
  }

  @override
  String get holdTalk => 'กดค้างเพื่อพูด';

  @override
  String get unmuteVoiceNotes => 'เปิดเสียงข้อความเสียง';

  @override
  String get muteVoiceNotes => 'ปิดเสียงข้อความเสียง';

  @override
  String get nobodyThisRideYet => 'ยังไม่มีใครอยู่ในทริปนี้';

  @override
  String ridingJoined(Object joinedCount) {
    return 'กำลังขี่ $joinedCount คน';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'ชวนแล้ว รอตอบรับ $pendingCount คน';
  }

  @override
  String get hasntJoinedYet => 'ยังไม่ได้เข้าร่วม';

  @override
  String get groupRideNoPosition => 'ยังไม่มีตำแหน่ง';

  @override
  String get groupRidePositionAgeUnknown => 'ไม่ทราบเวลาของตำแหน่ง';

  @override
  String groupRideLastSeen(String ago) {
    return 'เห็นล่าสุด $ago';
  }

  @override
  String get groupRideShowEveryone => 'ดูทุกคนบนแผนที่';

  @override
  String you(Object userName) {
    return '$userName (คุณ)';
  }

  @override
  String get waitingFirstPosition => 'กำลังรอตำแหน่งแรก…';

  @override
  String get deleteSharedRide => 'ลบทริปที่แชร์ไหม';

  @override
  String get thisRemovesItFrom =>
      'ทริปนี้จะหายไปจากฟีดของทุกคน แต่ประวัติทริปในเครื่องของคุณยังอยู่เหมือนเดิม';

  @override
  String get sharedRideDeleteFailed =>
      'ลบทริปที่แชร์ไม่ได้ เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get sharedPostNotRemoved =>
      'ลบทริปแล้ว แต่ลบโพสต์ที่แชร์ไว้ไม่ได้ ไปลบใน \"ทริปที่ฉันแชร์\" เมื่อออนไลน์';

  @override
  String get delete => 'ลบ';

  @override
  String get mySharedRides => 'ทริปที่ฉันแชร์';

  @override
  String get haventSharedAnyRides => 'คุณยังไม่ได้แชร์ทริปไหน';

  @override
  String get pinToProfile => 'ปักหมุดในโปรไฟล์';

  @override
  String get unpinFromProfile => 'เลิกปักหมุดจากโปรไฟล์';

  @override
  String get pinnedRidesHeading => 'ปักหมุดไว้';

  @override
  String get longestRideStat => 'ทริปยาวสุด';

  @override
  String get dayStreakStat => 'วันขี่ต่อเนื่อง';

  @override
  String pinLimitReached(int count) {
    return 'ปักหมุดได้สูงสุด $count ทริป';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'อัปเดตหมุดไม่ได้: $error';
  }

  @override
  String get sharedRidesHeading => 'ทริปที่แชร์';

  @override
  String get noSharedRidesYet => 'ยังไม่มีทริปที่แชร์';

  @override
  String get notifications => 'การแจ้งเตือน';

  @override
  String get noNotificationsYet => 'ยังไม่มีการแจ้งเตือน';

  @override
  String couldntJoinRide(Object e) {
    return 'เข้าร่วมทริปไม่ได้: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · แตะเพื่อเข้าร่วม';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · แตะเพื่อดู';
  }

  @override
  String get anyoneThrottleiq => 'ทุกคนบน ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'รวมคนที่มาติดตามคุณภายหลังด้วย การติดตามไม่ต้องรอคุณอนุมัติ';

  @override
  String get routeEndsHiddenNote =>
      'แผนที่ซ่อนบริเวณรอบจุดเริ่มและจุดจบทริปของคุณ แต่เป็นพื้นที่โดยประมาณ ไม่ใช่ขอบเขตที่แน่นอน';

  @override
  String get ridersFollowEachOther => 'คนที่ติดตามกันและกัน';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'เพิ่มรูปได้สูงสุด $maxRidePhotos รูป ลบออกหนึ่งรูปก่อนจึงจะเพิ่มได้';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'ใส่ได้แค่ $maxRidePhotos รูปต่อทริป เก็บ $remaining รูปแรกไว้';
  }

  @override
  String get rideShared => 'แชร์ทริปแล้ว';

  @override
  String get savedWellPostIt => 'บันทึกแล้ว จะโพสต์ให้เมื่อคุณกลับมาออนไลน์';

  @override
  String failedShareRide(Object e) {
    return 'แชร์ทริปไม่ได้: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'เพิ่มรูปทริปหรือรูปรถได้สูงสุด $maxRidePhotos รูป';
  }

  @override
  String get shareRide => 'แชร์ทริป';

  @override
  String get saySomethingAboutThis => 'เล่าอะไรเกี่ยวกับทริปนี้หน่อย';

  @override
  String get sharePreviewLabel => 'ตัวอย่างโพสต์';

  @override
  String get photosOptional => 'รูปภาพ (ไม่บังคับ)';

  @override
  String get whoCanSeeThis => 'ใครเห็นได้บ้าง';

  @override
  String get saveAsRoute => 'บันทึกเป็นเส้นทาง';

  @override
  String get routeSavedMyRoutes => 'บันทึกลงใน \"เส้นทางของฉัน\" แล้ว!';

  @override
  String failedPostComment(Object e) {
    return 'ส่งความคิดเห็นไม่ได้: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'โหวตไม่สำเร็จ: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'บันทึกเส้นทางไม่ได้: $e';
  }

  @override
  String get rideDetails => 'รายละเอียดทริป';

  @override
  String get rideNotFoundRemoved => 'ไม่พบทริปนี้หรือถูกลบไปแล้ว';

  @override
  String get reportRide => 'รายงานทริป';

  @override
  String get noGpsTrackAvailable => 'ทริปนี้ไม่มีเส้นทาง GPS';

  @override
  String get speedPerformanceDetails => 'รายละเอียดความเร็วและสมรรถนะ';

  @override
  String get maxSpeed => 'ความเร็วสูงสุด';

  @override
  String get duration => 'เวลารวม';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount จุดพิกัด',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'จุดเริ่ม: ';

  @override
  String get finishColon => 'จุดสิ้นสุด: ';

  @override
  String get ridePhotos => 'รูปทริป';

  @override
  String get upvote => 'โหวตขึ้น';

  @override
  String get downvote => 'โหวตลง';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments ความคิดเห็น',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'ยังไม่มีความคิดเห็น มาคอมเมนต์เป็นคนแรกกัน!';

  @override
  String get addComment => 'เพิ่มความคิดเห็น...';

  @override
  String get send => 'ส่ง';

  @override
  String get searchRidersForums => 'ค้นหาไบค์เกอร์และฟอรัม';

  @override
  String get messages => 'ข้อความ';

  @override
  String get feed => 'ฟีด';

  @override
  String get forums => 'ฟอรัม';

  @override
  String get peopleTabLabel => 'ผู้คน';

  @override
  String get ridingNowSectionTitle => 'กำลังขี่อยู่';

  @override
  String get searchRidersHint => 'ค้นหาไบค์เกอร์ด้วยชื่อหรือ @ชื่อผู้ใช้';

  @override
  String get notFollowingAnyoneYet =>
      'คุณยังไม่ได้ติดตามใคร ค้นหาด้านบนเพื่อหาเพื่อนไบค์เกอร์';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'ไม่พบอะไรสำหรับ \"$query\"\nลอง ชื่อ @ชื่อผู้ใช้ อีเมล หรือชื่อฟอรัม';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'ค้นหาไบค์เกอร์ไม่ได้: $error';
  }

  @override
  String get noRidersMatchThat => 'ไม่มีไบค์เกอร์ที่ตรงกัน';

  @override
  String couldntSearchForums(Object error) {
    return 'ค้นหาฟอรัมไม่ได้: $error';
  }

  @override
  String get noForumsMatchThat => 'ไม่มีฟอรัมที่ตรงกัน';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: 'ผู้ติดตาม $followerCount คน',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount โพสต์',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'คนที่คุณติดตามยังไม่มีอะไรใหม่';

  @override
  String get noRidesYet => 'ยังไม่มีทริป';

  @override
  String get searchRidersAboveFollow =>
      'ค้นหาไบค์เกอร์ด้านบนแล้วกดติดตาม เพื่อให้ฟีดนี้มีอะไรดู';

  @override
  String get shareRideFromIts => 'แชร์ทริปจากหน้าสรุปทริปเพื่อเริ่มต้น';

  @override
  String get tryAgain => 'ลองอีกครั้ง';

  @override
  String get youreAllCaughtUp => 'คุณดูครบหมดแล้ว';

  @override
  String get details => 'รายละเอียด';

  @override
  String get noCommentsYet => 'ยังไม่มีความคิดเห็น';

  @override
  String get following => 'กำลังติดตาม';

  @override
  String get follow => 'ติดตาม';

  @override
  String get rideWithFriends => 'ขี่กับเพื่อน';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return 'เลือกแล้ว $selectedCount/$maxGroupRideFriends';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'เลือก $minGroupRideFriends–$maxGroupRideFriends คน ทริปของคุณจะเริ่มบันทึกทันที ส่วนเพื่อนเข้าร่วมได้จากการแจ้งเตือน';
  }

  @override
  String get usernameEmail => 'ชื่อ @ชื่อผู้ใช้ หรืออีเมล';

  @override
  String get startGroupRide => 'เริ่มทริปกลุ่ม';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'เริ่มทริปกลุ่มกับ $selectedCount คน';
  }

  @override
  String get searchByUsernameEmail => 'ค้นหาด้วย ชื่อ @ชื่อผู้ใช้ หรืออีเมล';

  @override
  String get noRidersFound => 'ไม่พบไบค์เกอร์';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'ทริปกลุ่มของ $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'เริ่มทริปกลุ่มไม่ได้: $e';
  }

  @override
  String get signCreateForum => 'เข้าสู่ระบบเพื่อสร้างฟอรัม';

  @override
  String couldNotCreateForum(Object e) {
    return 'สร้างฟอรัมไม่ได้: $e';
  }

  @override
  String get createForum => 'สร้างฟอรัม';

  @override
  String get eGSundayBreakfast => 'เช่น ทริปมื้อเช้าวันอาทิตย์';

  @override
  String get descriptionOptional => 'คำอธิบาย (ไม่บังคับ)';

  @override
  String get whatsThisForumAbout => 'ฟอรัมนี้เกี่ยวกับอะไร';

  @override
  String get youllBeAbleModerate =>
      'คุณจะดูแลโพสต์ในนี้และเพิ่มไบค์เกอร์คนอื่นเป็นผู้ดูแลได้';

  @override
  String get create => 'สร้าง';

  @override
  String failedPostReply(Object e) {
    return 'ส่งคำตอบไม่ได้: $e';
  }

  @override
  String get post => 'โพสต์';

  @override
  String get postNotFound => 'ไม่พบโพสต์';

  @override
  String get noRepliesYetBe => 'ยังไม่มีคำตอบ มาช่วยเป็นคนแรกกัน';

  @override
  String get writeReply => 'เขียนคำตอบ...';

  @override
  String get forum => 'ฟอรัม';

  @override
  String get unfollow => 'เลิกติดตาม';

  @override
  String get manageMaintainers => 'จัดการผู้ดูแล';

  @override
  String get newPost => 'โพสต์ใหม่';

  @override
  String get noPostsYet => 'ยังไม่มีโพสต์';

  @override
  String get beFirstAskQuestion => 'มาถามหรือแชร์อะไรสักอย่างเป็นคนแรกกัน';

  @override
  String get title => 'หัวข้อ';

  @override
  String get titleRequired => 'ต้องใส่หัวข้อ';

  @override
  String get whatsGoing => 'มีเรื่องอะไรมาเล่า';

  @override
  String get saySomethingBeforePosting => 'เขียนอะไรสักหน่อยก่อนโพสต์';

  @override
  String get couldntRecordVoteCheck =>
      'บันทึกโหวตของคุณไม่ได้ เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get deletePostQuestion => 'ลบโพสต์ไหม';

  @override
  String get thisRemovesPostIts =>
      'โพสต์นี้และคำตอบทั้งหมดจะถูกลบออกจากฟอรัม และกู้คืนไม่ได้';

  @override
  String couldNotDelete(Object e) {
    return 'ลบไม่ได้: $e';
  }

  @override
  String get deletePost => 'ลบโพสต์';

  @override
  String get reportPost => 'รายงานโพสต์';

  @override
  String fromUser(Object displayName) {
    return 'จาก $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'อัปเดตผู้ดูแลไม่ได้: $e';
  }

  @override
  String get maintainers => 'ผู้ดูแล';

  @override
  String get maintainersCanDeletePosts => 'ผู้ดูแลลบโพสต์และคำตอบในฟอรัมนี้ได้';

  @override
  String get noMaintainersYet => 'ยังไม่มีผู้ดูแล';

  @override
  String get remove => 'เอาออก';

  @override
  String get addByRiderUid => 'เพิ่มด้วย UID ของไบค์เกอร์';

  @override
  String couldNotOpenForum(Object e) {
    return 'เปิดฟอรัมไม่ได้: $e';
  }

  @override
  String get yourBikes => 'รถของคุณ';

  @override
  String get addBikeGarageSee => 'เพิ่มรถในโรงรถเพื่อดูฟอรัมของรุ่นนั้นที่นี่';

  @override
  String get riderForums => 'ฟอรัมของไบค์เกอร์';

  @override
  String get noRiderMadeForums =>
      'ยังไม่มีฟอรัมที่ไบค์เกอร์สร้าง มาสร้างเป็นคนแรกกัน';

  @override
  String get findForum => 'หาฟอรัม';

  @override
  String get searchBrandEG => 'ค้นหายี่ห้อ เช่น Yamaha';

  @override
  String get searchForums => 'ค้นหาฟอรัม';

  @override
  String get brands => 'ยี่ห้อ';

  @override
  String get topics => 'หัวข้อ';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount โพสต์',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: 'ผู้ติดตาม $followerCount คน',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'ตั้งค่าการแจ้งเตือน';

  @override
  String get newMessage => 'ข้อความใหม่';

  @override
  String get newMessageTitle => 'ข้อความใหม่';

  @override
  String get noMessagesYet => 'ยังไม่มีข้อความ';

  @override
  String get startConversation => 'เริ่มแชต';

  @override
  String get loading => 'กำลังโหลด...';

  @override
  String get sayHi => 'ทักทายเลย!';

  @override
  String get searchRiderByUsername =>
      'ค้นหาไบค์เกอร์ด้วย ชื่อ @ชื่อผู้ใช้ หรืออีเมล...';

  @override
  String noRidersFoundFor(Object text) {
    return 'ไม่พบไบค์เกอร์สำหรับ \"$text\"';
  }

  @override
  String get retry => 'ลองใหม่';

  @override
  String get chat => 'แชต';

  @override
  String get cantMessageThisRider => 'คุณส่งข้อความหาไบค์เกอร์คนนี้ไม่ได้';

  @override
  String get deletedRider => 'ไบค์เกอร์ที่ลบบัญชีแล้ว';

  @override
  String get chatPeerDeleted => 'ไบค์เกอร์คนนี้ลบบัญชีไปแล้ว';

  @override
  String get messageDeleted => 'ข้อความถูกลบ';

  @override
  String get messageHint => 'ข้อความ...';

  @override
  String get spamMisleading => 'สแปมหรือทำให้เข้าใจผิด';

  @override
  String get harassmentBullying => 'คุกคามหรือกลั่นแกล้ง';

  @override
  String get hateSpeech => 'ถ้อยคำสร้างความเกลียดชัง';

  @override
  String get inappropriateContent => 'เนื้อหาไม่เหมาะสม';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'ส่งรายงานแล้ว เราจะตรวจสอบในเร็ว ๆ นี้';

  @override
  String failedSubmitReport(Object e) {
    return 'ส่งรายงานไม่ได้: $e';
  }

  @override
  String get report => 'รายงาน';

  @override
  String get whyReportingThis => 'ทำไมคุณถึงรายงานเรื่องนี้';

  @override
  String get reportReviewPromise =>
      'มีคนอ่านทุกรายงานภายใน 24 ชั่วโมง ไบค์เกอร์ที่คุณรายงานจะไม่เห็นชื่อคุณ';

  @override
  String get communityRules => 'กฎของชุมชน';

  @override
  String get additionalDetailsOptional => 'รายละเอียดเพิ่มเติม (ไม่บังคับ)';

  @override
  String get submitReport => 'ส่งรายงาน';

  @override
  String get audiencePublic => 'สาธารณะ';

  @override
  String get audienceFollowers => 'ผู้ติดตาม';

  @override
  String get audienceMutual => 'ติดตามกัน';

  @override
  String get selfHarm => 'การทำร้ายตัวเอง';

  @override
  String get otherReason => 'อื่น ๆ';

  @override
  String followMyRideLive(String url) {
    return 'ติดตามทริปสดของฉัน: $url';
  }

  @override
  String get logServiceTitle => 'บันทึกเซอร์วิส';

  @override
  String get serviceType => 'ประเภทเซอร์วิส';

  @override
  String get whatDidService => 'ทำอะไรไปบ้าง *';

  @override
  String get eGRadiatorFlush => 'เช่น ล้างหม้อน้ำ';

  @override
  String get nameService => 'ใส่ชื่อเซอร์วิส';

  @override
  String get odometerKm => 'เลขไมล์ (km) *';

  @override
  String get requiredField => 'จำเป็น';

  @override
  String get invalidNumber => 'ตัวเลขไม่ถูกต้อง';

  @override
  String get odometerSyncFailed => 'ซิงก์เลขไมล์ไม่ได้ ลองอีกครั้ง';

  @override
  String get visitSaveFailed => 'บันทึกการเข้าเซอร์วิสไม่ได้ ลองอีกครั้ง';

  @override
  String get costOptional => 'ค่าใช้จ่าย (ไม่บังคับ)';

  @override
  String get notesOptional => 'โน้ต (ไม่บังคับ)';

  @override
  String configuredSpec(Object specNote) {
    return 'สเปกที่ตั้งไว้: $specNote';
  }

  @override
  String get eGOctane95 => 'เช่น แก๊สโซฮอล์ 95 เติม 12 ลิตร ปั๊มแถวบ้าน...';

  @override
  String get eGUsedMotul => 'เช่น ใช้ Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'ใส่สเปก: $specNote';
  }

  @override
  String get saveServiceLog => 'บันทึกประวัติเซอร์วิส';

  @override
  String get yourMotorcycle => 'มอเตอร์ไซค์ของคุณ';

  @override
  String get setupMaintenance => 'ตั้งค่าการบำรุงรักษา';

  @override
  String get editTrackedChecks => 'แก้ไขรายการเช็ก';

  @override
  String get skip => 'ข้าม';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'อยากติดตามอะไรของ $bikeName บ้าง';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'เลือกชิ้นส่วนที่อยากให้ ThrottleIQ คอยดู เราจะคำนวณการสึกหรอจากเลขไมล์ และเตือนก่อนถึงกำหนดเซอร์วิส';

  @override
  String get recommended => 'แนะนำ';

  @override
  String get selectAll => 'เลือกทั้งหมด';

  @override
  String get clear => 'ล้าง';

  @override
  String trackChecks(Object enabledCount) {
    return 'ติดตาม $enabledCount รายการ';
  }

  @override
  String get savePreferences => 'บันทึกการตั้งค่า';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return 'เปิดอยู่ $activeInCategory จาก $categoryItemsCount';
  }

  @override
  String get noActiveBike => 'ยังไม่มีรถที่ใช้อยู่';

  @override
  String get addMotorcycleGarageTrack =>
      'เพิ่มมอเตอร์ไซค์ในโรงรถเพื่อติดตามการบำรุงรักษา';

  @override
  String get syncOdo => 'ซิงก์ไมล์';

  @override
  String get customize => 'ปรับแต่ง';

  @override
  String get log => 'บันทึก';

  @override
  String get resetServiceLog => 'รีเซ็ตประวัติเซอร์วิส';

  @override
  String get trackedChecks => 'รายการเช็ก';

  @override
  String monitored(Object remindersCount) {
    return 'ติดตาม $remindersCount รายการ';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'ทั้งหมด ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'ต้องดูแล ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'โอเค ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'ยังไม่ได้ติดตามรายการไหน แตะ \"ปรับแต่ง\" ด้านบนเพื่อเลือกรายการเช็ก';

  @override
  String get noChecksMatchingThis => 'ไม่มีรายการที่ตรงกับตัวกรองนี้';

  @override
  String get serviceHistory => 'ประวัติเซอร์วิส';

  @override
  String total(Object totalCost) {
    return 'รวม: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'ยังไม่มีบันทึกเซอร์วิส';

  @override
  String get whenServiceBikeLog =>
      'เซอร์วิสรถเมื่อไร มาบันทึกที่นี่เพื่อเริ่มนับรอบใหม่';

  @override
  String get switchBike => 'สลับรถ';

  @override
  String get switchAction => 'สลับ';

  @override
  String get immediateMaintenanceAttentionRecommended => 'แนะนำให้ดูแลรถทันที';

  @override
  String get upcomingScheduledMaintenance => 'เซอร์วิสตามกำหนดที่กำลังจะถึง';

  @override
  String get allSystemsNominal => 'ทุกอย่างปกติดี';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'ชิ้นส่วนที่ติดตามทั้ง $total รายการอยู่ในสภาพดี';
  }

  @override
  String get dueSoonTitle => 'ใกล้ถึงกำหนด';

  @override
  String get whatWouldLikeMaintain => 'อยากดูแลอะไรบ้าง';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'ไม่จำเป็นต้องติดตามทุกอย่าง เลือกเฉพาะที่คุณสนใจสำหรับ $displayName หรือแตะเพื่อแก้รอบเซอร์วิสและใส่สเปก (ยี่ห้อน้ำมันเครื่อง วันที่/ขนาดยาง):';
  }

  @override
  String get essentials4 => 'รายการจำเป็น (4)';

  @override
  String get all8Items => 'ครบทั้ง 8 รายการ';

  @override
  String get savingPreferences => 'กำลังบันทึกการตั้งค่า...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'เริ่มติดตาม ($enabledCount รายการ)';
  }

  @override
  String get seeAll20Checks => 'ดูรายการเช็กทั้ง 20+ และตั้งค่าขั้นสูง';

  @override
  String get dueSoon => 'ใกล้ถึงกำหนด';

  @override
  String intervalEvery(Object imperial) {
    return 'ทุก $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'ทำล่าสุด: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'ยังไม่มีบันทึกเซอร์วิสก่อนหน้า';

  @override
  String get edit => 'แก้ไข';

  @override
  String get deleteLog => 'ลบบันทึก';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'แน่ใจไหมว่าจะลบบันทึก $displayLabel นี้';
  }

  @override
  String get trackDashboard => 'แสดงบนแดชบอร์ด';

  @override
  String get calculateWearMonitorInterval => 'คำนวณการสึกหรอและติดตามรอบ';

  @override
  String get serviceInterval => 'รอบเซอร์วิส';

  @override
  String intervalDistanceKm(String unit) {
    return 'ระยะของรอบ ($unit)';
  }

  @override
  String get enterPositiveNumber => 'ใส่ตัวเลขที่มากกว่า 0';

  @override
  String get specificationsExtraInfo => 'สเปกและข้อมูลเพิ่มเติม';

  @override
  String get optionalText => 'ข้อความ (ไม่บังคับ)';

  @override
  String get specsOilGradeTyre =>
      'สเปก (เกรดน้ำมันเครื่อง ขนาดและวันที่ยาง...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'แสดงบนการ์ดบำรุงรักษาให้ดูได้ทันที';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'ซิงก์เลขไมล์เป็น $newKm $unit แล้ว!';
  }

  @override
  String get syncOdometer => 'ซิงก์เลขไมล์';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'ปรับ ThrottleIQ ให้ตรงกับ $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'ขี่ตอนออฟไลน์หรือไม่ได้ใช้โทรศัพท์บันทึกใช่ไหม ถ่ายรูปหน้าปัดรถ หรือใส่เลขไมล์ปัจจุบันด้านล่าง';

  @override
  String get scanningInstrumentCluster => 'กำลังอ่านหน้าปัด...';

  @override
  String get takePhoto => 'ถ่ายรูป';

  @override
  String get fromPhotos => 'จากรูปภาพ';

  @override
  String get currentAppOdometer => 'เลขไมล์ในแอปตอนนี้:';

  @override
  String get physicalInstrumentClusterReading => 'เลขไมล์จริงบนหน้าปัด *';

  @override
  String get enterValidPositiveNumber => 'ใส่ตัวเลขที่ถูกต้องและมากกว่า 0';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return 'เพิ่ม +$delta $unit (รวมระยะที่ขี่โดยไม่ได้บันทึกแล้ว)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return 'ลดลง $delta $unit (ปรับค่าเริ่มต้นให้ตรง)';
  }

  @override
  String get confirmSyncOdometer => 'ยืนยันและซิงก์เลขไมล์';

  @override
  String get resetSelectedItems => 'รีเซ็ตรายการที่เลือกไหม';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" จะถูกบันทึกว่าเซอร์วิสวันนี้ที่เลขไมล์ปัจจุบัน และเริ่มนับกำหนดใหม่ ประวัติเดิมยังอยู่';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount รายการจะถูกบันทึกว่าเซอร์วิสวันนี้ที่เลขไมล์ปัจจุบัน และเริ่มนับกำหนดใหม่ ประวัติเดิมยังอยู่';
  }

  @override
  String get reset => 'รีเซ็ต';

  @override
  String get n1ItemResetServiced => 'รีเซ็ต 1 รายการแล้ว นับว่าเซอร์วิสวันนี้';

  @override
  String itemsResetServicedToday(Object count) {
    return 'รีเซ็ต $count รายการแล้ว นับว่าเซอร์วิสวันนี้';
  }

  @override
  String get resetServiceLogTitle => 'รีเซ็ตประวัติเซอร์วิส';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'ติ๊กสิ่งที่เพิ่งเซอร์วิสบน $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'รายการที่เลือกจะถูกบันทึกว่าเซอร์วิสวันนี้ที่เลขไมล์ปัจจุบัน และเริ่มนับกำหนดใหม่ ไม่มีอะไรถูกลบ';

  @override
  String get noTrackedChecksYet =>
      'ยังไม่มีรายการเช็ก ไปตั้งใน \"ปรับแต่ง\" ก่อน';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return 'เลือกแล้ว $selectedCount จาก $remindersCount';
  }

  @override
  String get selectItemsReset => 'เลือกรายการที่จะรีเซ็ต';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'ทำล่าสุดเมื่อ $kmSinceService $unit ก่อน';
  }

  @override
  String get cropBikePhoto => 'ครอปรูปรถ';

  @override
  String get bikeAdded => 'เพิ่มรถแล้ว';

  @override
  String get setServiceIntervals => 'ตั้งรอบเซอร์วิส';

  @override
  String get editBike => 'แก้ไขรถ';

  @override
  String get addPhoto => 'เพิ่มรูป';

  @override
  String get crop => 'ครอป';

  @override
  String get replace => 'เปลี่ยนรูป';

  @override
  String odometerReadingKm(String unit) {
    return 'เลขไมล์ ($unit)';
  }

  @override
  String get bikeColor => 'สีรถ';

  @override
  String get saveChanges => 'บันทึกการแก้ไข';

  @override
  String get bikeNotFound => 'ไม่พบรถ';

  @override
  String archived(Object displayName) {
    return '$displayName (อยู่ในคลัง)';
  }

  @override
  String get discussThisBike => 'คุยเรื่องรถรุ่นนี้';

  @override
  String get unarchiveBike => 'นำรถออกจากคลัง';

  @override
  String get archiveDeleteBike => 'เก็บเข้าคลังหรือลบรถ';

  @override
  String get totalDistance => 'ระยะทางรวม';

  @override
  String get totalRides => 'ทริปทั้งหมด';

  @override
  String get odometer => 'เลขไมล์';

  @override
  String get engine => 'เครื่องยนต์';

  @override
  String get rideHistory => 'ประวัติทริป';

  @override
  String get importGpxAction => 'นำเข้า GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'นำเข้าทริปแล้ว: $distance ระยะนี้นับรวมในระยะทางของรถคันนี้แล้ว';
  }

  @override
  String get gpxImportTooLarge =>
      'ไฟล์นี้ใหญ่เกินไป (ไม่เกิน 10 MB หรือ 100,000 จุด)';

  @override
  String get gpxImportNotGpx => 'นี่ไม่ใช่ไฟล์ GPX';

  @override
  String get gpxImportNoTrack =>
      'ไฟล์ GPX นี้ไม่มีเส้นทางที่มีเวลากำกับให้นำเข้า';

  @override
  String get gpxImportOverlapsRide =>
      'คุณมีทริปในช่วงเวลานี้อยู่แล้ว ทริปนี้จึงไม่ถูกนำเข้า';

  @override
  String get noRidesYetThis => 'รถคันนี้ยังไม่มีทริป';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'เอา $displayName ออกไหม';
  }

  @override
  String get archivingHidesThisBike =>
      'การเก็บเข้าคลังจะซ่อนรถคันนี้จากโรงรถและตัวเลือกรถ หลังจาก 90 วัน รถพร้อมทริปและบันทึกทั้งหมดของรถจะถูกลบถาวร ก่อนถึงตอนนั้นคุณนำออกจากคลังได้';

  @override
  String get deleteBikeAllIts => 'ลบรถและทริปทั้งหมดของรถ';

  @override
  String get archiveBikeKeepRides => 'เก็บรถเข้าคลัง (เก็บทริปไว้)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'เก็บรถคันนี้เข้าคลังไม่ได้: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'ลบรถคันนี้ไม่ได้: $e';
  }

  @override
  String get bikeBackGarage => 'รถกลับเข้าโรงรถแล้ว';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'นำรถคันนี้ออกจากคลังไม่ได้: $e';
  }

  @override
  String get deleteBikeQuestion => 'ลบรถและทริปทั้งหมดของรถไหม';

  @override
  String get usingDefaultServiceIntervals => 'ใช้รอบเซอร์วิสมาตรฐานอยู่';

  @override
  String get serviceMaintenance => 'เซอร์วิสและบำรุงรักษา';

  @override
  String nextSummary(Object summary) {
    return 'ถัดไป: $summary';
  }

  @override
  String get intervals => 'รอบ';

  @override
  String get viewAll => 'ดูทั้งหมด';

  @override
  String get yourBikesTitle => 'รถของคุณ';

  @override
  String get viewProfile => 'ดูโปรไฟล์';

  @override
  String get myPlaces => 'สถานที่ของฉัน';

  @override
  String get noBikesYet => 'ยังไม่มีรถ';

  @override
  String get addFirstBikeGet => 'เพิ่มรถคันแรกเพื่อเริ่มต้น';

  @override
  String get setActive => 'ตั้งเป็นคันที่ใช้';

  @override
  String get totalLower => 'รวม';

  @override
  String get ridesLower => 'ทริป';

  @override
  String get lastRide => 'ทริปล่าสุด';

  @override
  String archivedBikes(Object bikesCount) {
    return 'รถในคลัง ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount ทริป · $totalDistanceM';
  }

  @override
  String get unarchive => 'นำออกจากคลัง';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'รถจอดยาว ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'หยุดเตือนชั่วคราว';

  @override
  String get hibernatedRemindersPausedLong =>
      'จอดยาวอยู่: หยุดเตือนเซอร์วิสชั่วคราว แตะ \"กลับมาใช้\" เพื่อดูว่ามีอะไรถึงกำหนด รายการที่นับตามเวลาจะนับต่อจากจุดที่หยุดไว้';

  @override
  String get wakeBike => 'กลับมาใช้';

  @override
  String get hibernateBike => 'จอดยาว';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (จอดยาว)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'ตั้ง $bikeName เป็นจอดยาวไหม';
  }

  @override
  String get hibernateBikeBody =>
      'สำหรับรถที่จอดทิ้งไว้สักพัก เช่น ระหว่างทำรถ ไม่มีอะไรถูกลบ ทริป สตอรี่ บันทึก และรูปยังอยู่ครบ รถจะหายจากรายการในโรงรถและตัวเลือกรถ และหยุดเตือนเซอร์วิสทั้งหมดชั่วคราว กลับมาใช้ได้ทุกเมื่อจาก \"รถจอดยาว\" ด้านล่างสุดของโรงรถ รายการที่นับตามเวลาจะนับต่อจากจุดที่หยุดไว้';

  @override
  String get bikeHibernatedSnack => 'ตั้งเป็นจอดยาวแล้ว หยุดเตือนชั่วคราว';

  @override
  String get myFollowers => 'ผู้ติดตามของฉัน';

  @override
  String get onlyMe => 'เฉพาะฉัน';

  @override
  String get blockedUsers => 'ผู้ใช้ที่บล็อก';

  @override
  String get noBlockedUsers => 'ไม่มีผู้ใช้ที่บล็อก';

  @override
  String get errorLoadingUser => 'โหลดผู้ใช้ไม่ได้';

  @override
  String get unknownUser => 'ผู้ใช้ไม่ทราบชื่อ';

  @override
  String get unblock => 'เลิกบล็อก';

  @override
  String couldNotSaveProfile(Object e) {
    return 'บันทึกโปรไฟล์ไม่ได้: $e';
  }

  @override
  String get editProfile => 'แก้ไขโปรไฟล์';

  @override
  String get displayName => 'ชื่อที่แสดง';

  @override
  String get nickname => 'ชื่อเล่น';

  @override
  String get shownCardsFeed => 'แสดงบนการ์ดและฟีด';

  @override
  String get usernameField => 'ชื่อผู้ใช้';

  @override
  String get n320LettersNumbers => 'ตัวอักษร ตัวเลข หรือขีดล่าง 3-20 ตัว';

  @override
  String get bio => 'แนะนำตัว';

  @override
  String get whoCanSeeProfile => 'ใครดูโปรไฟล์ของฉันได้';

  @override
  String get everyone => 'ทุกคน';

  @override
  String get mutuals => 'ติดตามกัน';

  @override
  String get whoCanSeeBikes => 'ใครดูรถของฉันได้';

  @override
  String get garageProfileSeparateFrom =>
      'โรงรถบนโปรไฟล์ของคุณ ตั้งแยกจากคนที่ดูโปรไฟล์ได้';

  @override
  String get tellRidersAboutYourself => 'เล่าเรื่องของคุณให้ไบค์เกอร์คนอื่นรู้';

  @override
  String get goodBioGetsMore => 'แนะนำตัวดี ๆ มีคนติดตามมากขึ้น';

  @override
  String get eGFzS =>
      'เช่น \"ขี่ FZ-S อยู่กรุงเทพฯ ออกทริปทุกเสาร์อาทิตย์ ชอบกาแฟกับทางโค้ง\"';

  @override
  String get saveBio => 'บันทึกคำแนะนำตัว';

  @override
  String get privacySafety => 'ความเป็นส่วนตัวและความปลอดภัย';

  @override
  String get manageAccountsHaveBlocked => 'จัดการบัญชีที่คุณบล็อกไว้';

  @override
  String get seeDemoFeatureTour => 'ดูเดโมและทัวร์ฟีเจอร์';

  @override
  String get replayInteractiveFeatureGuides =>
      'เล่นคำแนะนำฟีเจอร์และเรื่องความปลอดภัยอีกครั้ง';

  @override
  String get sendBugReport => 'ส่งรายงานบั๊ก';

  @override
  String get somethingBrokenLetTeam => 'มีอะไรพังใช่ไหม บอกทีมงานได้เลย';

  @override
  String get deleteAccount => 'ลบบัญชี';

  @override
  String get deleteAccountQuestion => 'ลบบัญชีไหม';

  @override
  String get thisActionIrreversibleAll =>
      'การลบนี้กู้คืนไม่ได้ ข้อมูลเข้าสู่ระบบและทุกอย่างที่เก็บในโทรศัพท์นี้จะถูกลบทันที ส่วนข้อมูลบนคลาวด์ (โปรไฟล์ ทริปและเส้นทาง GPS รถ ผู้ติดต่อฉุกเฉิน โพสต์และข้อความ) ทีมงานจะลบให้ภายใน 30 วันนับจากวันที่คุณขอ หากต้องการขอลบ ให้ส่งอีเมลไปที่ hello@blankframe.tech จากอีเมลที่คุณใช้สมัคร';

  @override
  String get deletePermanently => 'ลบถาวร';

  @override
  String get deletingAccount => 'กำลังลบบัญชี...';

  @override
  String errorDeletingAccount(Object e) {
    return 'ลบบัญชีไม่ได้: $e';
  }

  @override
  String get syncIssues => 'ปัญหาการซิงก์';

  @override
  String get n1UpdateCouldntBe => 'ส่งอัปเดตไม่ได้ 1 รายการ';

  @override
  String updatesCouldntBeSent(Object count) {
    return 'ส่งอัปเดตไม่ได้ $count รายการ';
  }

  @override
  String get rideShare => 'แชร์ทริป';

  @override
  String get endingLiveShare => 'จบการแชร์ตำแหน่งสด';

  @override
  String get maintenanceLog => 'บันทึกการบำรุงรักษา';

  @override
  String get cloudUpdate => 'อัปเดตบนคลาวด์';

  @override
  String get everythingSynced => 'ซิงก์ครบทุกอย่างแล้ว';

  @override
  String get synced => 'ซิงก์แล้ว';

  @override
  String get couldntSyncYetWell => 'ยังซิงก์ไม่ได้ เราจะลองต่อในเบื้องหลัง';

  @override
  String get discardThisUpdate => 'ทิ้งอัปเดตนี้ไหม';

  @override
  String get itWontBeSent => 'อัปเดตนี้จะไม่ถูกส่ง และกู้คืนไม่ได้';

  @override
  String get signViewProfile => 'เข้าสู่ระบบเพื่อดูโปรไฟล์ของคุณ';

  @override
  String get userBlocked => 'บล็อกผู้ใช้แล้ว';

  @override
  String get reportUser => 'รายงานผู้ใช้';

  @override
  String get blockUser => 'บล็อกผู้ใช้';

  @override
  String couldntBlockRider(String error) {
    return 'บล็อกไบค์เกอร์คนนี้ไม่ได้: $error';
  }

  @override
  String get publicLiveLinkTitle => 'ลิงก์แบบมีรหัสผ่าน (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'ทุกทริปจะแชร์ไปที่ /r/@username และลิงก์จะเก็บจุดที่ทริปล่าสุดจบไว้ (มีประโยชน์เวลาโทรศัพท์ตก) เปิดได้เฉพาะคนที่มีรหัสผ่านของคุณ ค่าเริ่มต้นคือปิด ส่วนปุ่มแชร์ระหว่างทริปยังสร้างลิงก์สำหรับทริปเดียวเหมือนเดิม';

  @override
  String get publicLiveLinkPasswordTitle => 'รหัสผ่านของลิงก์';

  @override
  String get publicLiveLinkPasswordBody =>
      'ใครเปิดลิงก์ของคุณต้องใส่รหัสนี้ ใช้อย่างน้อย 12 ตัวอักษร และบอกเฉพาะคนที่คุณไว้ใจ เมื่อตั้งรหัสใหม่ รหัสเก่าจะใช้ไม่ได้ จะเห็นทริปแบบสดตั้งแต่ทริปหน้าเป็นต้นไป';

  @override
  String get publicLiveLinkPasswordTooShort => 'ใช้อย่างน้อย 12 ตัวอักษร';

  @override
  String get publicLiveLinkChangePassword => 'เปลี่ยนรหัสผ่าน';

  @override
  String get publicLiveLinkSave => 'บันทึก';

  @override
  String get audienceAnyFollower => 'ทุกคนที่ติดตามคุณ';

  @override
  String get tapEditFinishSetting =>
      'แตะ \"แก้ไข\" เพื่อตั้งค่าโปรไฟล์ให้เสร็จ';

  @override
  String get riderNotFound => 'ไม่พบไบค์เกอร์';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'ร่วมทางกับเราตั้งแต่ $createdAt';
  }

  @override
  String get followersLabel => 'ผู้ติดตาม';

  @override
  String get followingLabel => 'กำลังติดตาม';

  @override
  String get message => 'ข้อความ';

  @override
  String get totalDistanceLower => 'ระยะทางรวม';

  @override
  String get ridesLogged => 'ทริปที่บันทึก';

  @override
  String get badges => 'เหรียญ';

  @override
  String get noBadgesEarnedYet => 'ยังไม่ได้เหรียญ';

  @override
  String get myGarageLower => 'โรงรถของฉัน';

  @override
  String get garage => 'โรงรถ';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'ใครดูรถของฉันได้ เปลี่ยนได้ใน \"แก้ไข\"';

  @override
  String get thisProfilePrivate => 'โปรไฟล์นี้เป็นส่วนตัว';

  @override
  String get youreOffline => 'คุณออฟไลน์อยู่';

  @override
  String get couldntLoadProfile => 'โหลดโปรไฟล์ไม่ได้';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รีเซ็ต $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ทริป',
    );
    return 'การลบนี้จะลบ $_temp0 พร้อมเส้นทาง และบันทึกการบำรุงรักษาของรถคันนี้อย่างถาวร ทั้งในโทรศัพท์เครื่องนี้และบนคลาวด์ พิมพ์ \"$expected\" เพื่อยืนยัน';
  }

  @override
  String get svcTypeOilChange => 'เปลี่ยนน้ำมันเครื่อง';

  @override
  String get svcTypeAirFilter => 'กรองอากาศ';

  @override
  String get svcTypeChain => 'หล่อลื่นโซ่';

  @override
  String get svcTypeTire => 'เช็กยาง';

  @override
  String get svcTypeRadiatorCoolant => 'หม้อน้ำ / น้ำยาหล่อเย็น';

  @override
  String get svcTypeFrontDiscPads => 'ผ้าดิสก์เบรกหน้า';

  @override
  String get svcTypeRearDrumPads => 'ผ้าดรัมเบรกหลัง';

  @override
  String get svcTypeBrakeFluid => 'น้ำมันเบรก';

  @override
  String get svcTypeSparkPlug => 'หัวเทียน';

  @override
  String get svcTypeBattery => 'แบตเตอรี่';

  @override
  String get svcTypeValveClearance => 'ระยะห่างวาล์ว';

  @override
  String get svcTypeClutchCable => 'สายคลัตช์';

  @override
  String get svcTypeSuspension => 'โช้ค';

  @override
  String get svcTypeOilFilter => 'กรองน้ำมันเครื่อง';

  @override
  String get svcTypeChainTension => 'ความตึงโซ่';

  @override
  String get svcTypeBrakeRotors => 'จานเบรก';

  @override
  String get svcTypeForkSeals => 'น้ำมันและซีลโช้คหน้า';

  @override
  String get svcTypeWheelBearings => 'ลูกปืนล้อ';

  @override
  String get svcTypeDriveBelt => 'สายพาน';

  @override
  String get svcTypeThrottleCables => 'คันเร่งและสายคันเร่ง';

  @override
  String get svcTypeFuel => 'น้ำมัน';

  @override
  String get svcTypeCustom => 'กำหนดเอง';

  @override
  String get svcDescOilChange => 'ถ่ายน้ำมันเครื่องเก่าแล้วเติมของใหม่';

  @override
  String get svcDescOilFilter =>
      'เปลี่ยนไส้กรองน้ำมันเครื่อง ไม่ให้สิ่งสกปรกสะสม';

  @override
  String get svcDescAirFilter => 'ทำความสะอาดหรือเปลี่ยนไส้กรอง ให้อากาศไหลดี';

  @override
  String get svcDescChain => 'ล้างคราบสกปรกแล้วหล่อลื่นโซ่';

  @override
  String get svcDescChainTension => 'เช็กความหย่อนโซ่และตั้งแนวล้อหลัง';

  @override
  String get svcDescTire => 'เช็กลมยาง ดอกยาง และรอยแตกลายงา';

  @override
  String get svcDescRadiatorCoolant => 'ล้างระบบและเติมน้ำยาหล่อเย็นใหม่';

  @override
  String get svcDescFrontDiscPads => 'เช็กความหนาผ้าเบรกหน้า';

  @override
  String get svcDescRearDrumPads => 'เช็กผ้าเบรกหลังหรือผ้าดรัมเบรก';

  @override
  String get svcDescBrakeFluid => 'ไล่ลมและเติมน้ำมันเบรก DOT';

  @override
  String get svcDescSparkPlug => 'เช็กระยะเขี้ยวหรือเปลี่ยนหัวเทียน';

  @override
  String get svcDescBattery => 'เช็กแรงดัน ขั้วต่อ และระดับไฟแบต';

  @override
  String get svcDescValveClearance => 'วัดและตั้งระยะห่างวาล์วไอดี / ไอเสีย';

  @override
  String get svcDescClutchCable => 'เช็กระยะฟรีก้านคลัตช์และหล่อลื่นสาย';

  @override
  String get svcDescThrottleCables =>
      'เช็กระยะฟรีคันเร่ง การดีดกลับ และหล่อลื่นสาย';

  @override
  String get svcDescSuspension => 'เช็กความหนืดโช้คหลังและบูชจุดหมุน';

  @override
  String get svcDescForkSeals =>
      'เช็กซีลโช้คหน้าว่ามีน้ำมันซึมไหม และเปลี่ยนน้ำมันโช้ค';

  @override
  String get svcDescBrakeRotors => 'วัดความหนาจานเบรกและเช็กว่าจานคดไหม';

  @override
  String get svcDescWheelBearings =>
      'เช็กลูกปืนล้อหน้าและหลังว่าหลวมหรือฝืดไหม';

  @override
  String get svcDescDriveBelt => 'เช็กความหย่อน ฟันสายพาน และความตึง';

  @override
  String get svcDescFuel => 'บันทึกการเติมน้ำมัน ระยะต่อถัง และชนิดน้ำมัน';

  @override
  String get svcDescCustom => 'รายการบำรุงรักษาที่ไบค์เกอร์ตั้งเอง';

  @override
  String get maintCatEngine => 'เครื่องยนต์และของเหลว';

  @override
  String get maintCatDrivetrain => 'ระบบส่งกำลังและควบคุม';

  @override
  String get maintCatBraking => 'ระบบเบรก';

  @override
  String get maintCatChassisElectrical => 'ตัวถังและไฟฟ้า';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · เลยกำหนด $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · ครบกำหนดในอีก $km km';
  }

  @override
  String get noReviewsYet => 'ยังไม่มีรีวิว';

  @override
  String get pickLocationMapFirst => 'เลือกตำแหน่งบนแผนที่ก่อน';

  @override
  String get takeAPhoto => 'ถ่ายรูป';

  @override
  String get chooseFromGallery => 'เลือกจากแกลเลอรี';

  @override
  String get couldNotOpenCamera => 'เปิดกล้องหรือแกลเลอรีไม่ได้';

  @override
  String get couldntLookThatSpot => 'หาข้อมูลจุดนั้นไม่ได้ เขียนบอกเองได้เลย';

  @override
  String get photoDidntUploadSaving =>
      'อัปโหลดรูปไม่สำเร็จ กำลังบันทึกสถานที่โดยไม่มีรูป';

  @override
  String couldNotAddPlace(Object e) {
    return 'เพิ่มสถานที่ไม่ได้: $e';
  }

  @override
  String get addPhotoOptional => 'เพิ่มรูป (ไม่บังคับ)';

  @override
  String get shopfrontPictureMakesThis => 'มีรูปหน้าร้าน คนอื่นจะหาเจอง่าย';

  @override
  String get couldntLoadThatPhoto => 'โหลดรูปนั้นไม่ได้';

  @override
  String get replacePhoto => 'เปลี่ยนรูป';

  @override
  String get removePhoto => 'ลบรูป';

  @override
  String get addPlace => 'เพิ่มสถานที่';

  @override
  String get location => 'ตำแหน่ง';

  @override
  String get category => 'หมวดหมู่';

  @override
  String get nameStar => 'ชื่อ *';

  @override
  String get eGRahmanMotors => 'เช่น สมชายยนต์';

  @override
  String get addressOptional => 'ที่อยู่ (ไม่บังคับ)';

  @override
  String get eGBesideOmuk => 'เช่น ข้างโรงเรียนวัดใหม่ ลาดพร้าว 10';

  @override
  String get writeItWayYoud =>
      'เขียนแบบที่บอกทางเพื่อน ใช้จุดสังเกต ไม่ต้องเป็นที่อยู่ทางการ อย่าง \"ข้างโรงเรียนวัดใหม่\" หรือ \"เลยวงเวียนไปนิดเดียว\" ช่วยได้มากกว่าเยอะ';

  @override
  String get lookingUp => 'กำลังค้นหา…';

  @override
  String get usePinsArea => 'ใช้บริเวณที่ปักหมุด';

  @override
  String get phoneOptional => 'เบอร์โทร (ไม่บังคับ)';

  @override
  String get hoursOptional => 'เวลาเปิด (ไม่บังคับ)';

  @override
  String get eG9am9pm => 'เช่น 9:00 - 21:00 หรือ 24 ชม.';

  @override
  String get haventAddedAnyPlaces => 'คุณยังไม่ได้เพิ่มสถานที่';

  @override
  String verified(Object displayName) {
    return '$displayName · ยืนยันแล้ว';
  }

  @override
  String get youveAlreadyReviewedThis => 'คุณรีวิวสถานที่นี้ไปแล้ว';

  @override
  String couldNotSubmitReview(Object e) {
    return 'ส่งรีวิวไม่ได้: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'อัปโหลดรูปไม่สำเร็จ ($e) รีวิวของคุณยังอยู่ แตะ \"ส่งรีวิว\" เพื่อลองอีกครั้ง';
  }

  @override
  String get place => 'สถานที่';

  @override
  String get placeNotFound => 'ไม่พบสถานที่';

  @override
  String get addReview => 'เขียนรีวิวของคุณ';

  @override
  String get rateThisPlace => 'ให้คะแนนสถานที่นี้';

  @override
  String get shareExperience => 'เล่าประสบการณ์ของคุณ...';

  @override
  String get submitReview => 'ส่งรีวิว';

  @override
  String get reviews => 'รีวิว';

  @override
  String get noReviewsYetBe => 'ยังไม่มีรีวิว มาเป็นคนแรกกัน!';

  @override
  String get officialPoint => 'จุดบริการทางการ';

  @override
  String get n00Reviews => '★ 0 (0 รีวิว)';

  @override
  String get couldntOpenMapsApp => 'เปิดแอปแผนที่เพื่อนำทางไม่ได้';

  @override
  String get couldntOpenDialler => 'เปิดแป้นโทรไม่ได้';

  @override
  String get call => 'โทร';

  @override
  String get youLabel => 'คุณ';

  @override
  String get recordThisRideThrottleiq => 'บันทึกทริปนี้ใน ThrottleIQ ไหม';

  @override
  String get mapsAppGivesDirections =>
      'แอปแผนที่จะเป็นตัวนำทาง ส่วน ThrottleIQ บันทึกทริปในเบื้องหลังไปพร้อมกันได้';

  @override
  String get recordGo => 'บันทึกแล้วไป';

  @override
  String get justDirections => 'นำทางอย่างเดียว';

  @override
  String get dontAskAgain => 'ไม่ต้องถามอีก';

  @override
  String get noNewPlacesFound => 'ไม่พบสถานที่ใหม่ในบริเวณนี้';

  @override
  String couldNotImportNearby(Object e) {
    return 'นำเข้าสถานที่ใกล้เคียงไม่ได้: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'นำเข้าสถานที่ใกล้เคียงจาก OpenStreetMap';

  @override
  String get allFilter => 'ทั้งหมด';

  @override
  String get browseRoutes => 'ดูเส้นทาง →';

  @override
  String get openSettings => 'เปิดการตั้งค่า';

  @override
  String get placesCommunityNote =>
      'แผนที่นี้สร้างโดยไบค์เกอร์อย่างคุณ ยิ่งคนแถวนี้เพิ่มสถานที่มาก แผนที่ก็ยิ่งดี รู้จักอู่ดีๆ ไหม เพิ่มเลย';

  @override
  String get inviteFriendsNote =>
      'ขี่กับเพื่อนสนุกกว่า ชวนคนที่ขี่ด้วยกันมาเลย';

  @override
  String inviteFriendsMessage(String url) {
    return 'ฉันบันทึกทริปด้วย ThrottleIQ โหลดแล้วมาขี่ด้วยกัน: $url';
  }

  @override
  String get noPlacesNearbyYet => 'ยังไม่มีสถานที่ใกล้เคียง';

  @override
  String get addGarageFuelPump =>
      'เพิ่มอู่ ปั๊มน้ำมัน ร้านอะไหล่ หรือคาเฟ่ไบค์เกอร์ เพื่อช่วยเพื่อนร่วมทาง';

  @override
  String get addPlaceLower => 'เพิ่มสถานที่';

  @override
  String get placesHubTabPlaces => 'สถานที่';

  @override
  String get placesHubTabRoutes => 'เส้นทาง';

  @override
  String get placesHubTabSaved => 'ที่บันทึกไว้';

  @override
  String get placesSearchHint => 'ค้นหาปั๊ม อู่ คาเฟ่ไบค์เกอร์…';

  @override
  String get placesClearSearch => 'ล้างการค้นหา';

  @override
  String get placesFiltersTooltip => 'ตัวกรอง';

  @override
  String get placesMapView => 'แผนที่';

  @override
  String get placesFullMap => 'แผนที่เต็มจอ';

  @override
  String get placesExitFullMap => 'ออกจากเต็มจอ';

  @override
  String get placesListView => 'รายการ';

  @override
  String get placesLocateMe => 'กลับมาที่ฉัน';

  @override
  String get placesRadiusLabel => 'รัศมีค้นหา';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'เรียงตาม';

  @override
  String get placesSortDistance => 'ใกล้สุด';

  @override
  String get placesSortRating => 'คะแนนสูงสุด';

  @override
  String get placesVerifiedOnly => 'เฉพาะที่ยืนยันแล้ว';

  @override
  String get placesVerifiedOnlyHint => 'ตรวจสอบโดยทีม ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'จุดเด่น';

  @override
  String get placesFiltersReset => 'รีเซ็ต';

  @override
  String get placesNoMatches => 'ไม่มีสถานที่ที่ตรงกัน';

  @override
  String get placesNoMatchesHint =>
      'ลองขยายรัศมี เปลี่ยนหมวดหมู่ หรือลดตัวกรอง';

  @override
  String get placesClearFilters => 'ล้างตัวกรอง';

  @override
  String placesWidenRadius(String km) {
    return 'ค้นหาในระยะ $km km';
  }

  @override
  String get placesSearchWider => 'ค้นหาให้ไกลขึ้น';

  @override
  String placesSearchingWider(String km) {
    return 'กำลังค้นหาไกลขึ้น: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'ไม่พบอะไรในระยะ $km km';
  }

  @override
  String get placesWideSearchCapped =>
      'ตอนนี้ค้นหาไกลขึ้นครบโควตาแล้ว แสดงเฉพาะสถานที่ใกล้เคียง ลองใหม่ภายหลัง';

  @override
  String get placesWideSearchCoolDown => 'รอสักครู่ก่อนค้นหาให้ไกลขึ้นอีกครั้ง';

  @override
  String get placesWideSearchPaused =>
      'ปิดการค้นหาไกลขึ้นไว้ เพราะ ThrottleIQ ใช้เซิร์ฟเวอร์เกินโควตาของวันนี้แล้ว';

  @override
  String get placesWideSearchFailed =>
      'ค้นหาให้ไกลขึ้นไม่ได้ เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get placeTagOpen24h => 'เปิด 24 ชม.';

  @override
  String get placeTagOctane95 => 'ออกเทน 95';

  @override
  String get placeTagDigitalPayment => 'จ่ายแบบดิจิทัล';

  @override
  String get placeTagEfiDiagnostics => 'เช็กระบบหัวฉีด';

  @override
  String get placeTagPunctureRepair => 'ปะยาง';

  @override
  String get placeTagPaddockStand => 'สแตนด์ยกรถ';

  @override
  String get placeTagGenuineParts => 'อะไหล่แท้';

  @override
  String get placeTagBikeParking => 'ที่จอดมอเตอร์ไซค์';

  @override
  String get placeTagRestrooms => 'ห้องน้ำ';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes นาที';
  }

  @override
  String get placeVerifiedBadge => 'ยืนยันแล้ว';

  @override
  String get placeRiderApproved => 'ไบค์เกอร์แนะนำ';

  @override
  String get placeRiderApprovedHint =>
      'ได้ 4.5★ ขึ้นไปจากไบค์เกอร์ ThrottleIQ อย่างน้อย 5 คน';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'บันทึก';

  @override
  String get placeSavedLabel => 'บันทึกแล้ว';

  @override
  String get placeSavedSnack =>
      'บันทึกแล้ว ดูได้ในแท็บ \"ที่บันทึกไว้\" แม้ตอนออฟไลน์';

  @override
  String get placeUnsavedSnack => 'เอาออกจากที่บันทึกไว้แล้ว';

  @override
  String get placeSaveFailed => 'อัปเดตสถานที่ที่บันทึกไว้ไม่ได้';

  @override
  String radarWithin(String km) {
    return 'ในระยะ $km km';
  }

  @override
  String get placesScanOsmTitle => 'ยังไม่มีสถานที่บนแผนที่แถวนี้';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ ดึงข้อมูลปั๊มน้ำมัน อู่ และร้านอะไหล่ในบริเวณนี้จาก OpenStreetMap แผนที่ฟรีของชุมชนได้ จะทำงานเฉพาะเมื่อคุณแตะ และไม่เพิ่มสถานที่ซ้ำ';

  @override
  String get placesScanOsm => 'สแกน OpenStreetMap';

  @override
  String get placesScanning => 'กำลังสแกน…';

  @override
  String get placesOsmDialogTitle => 'นำเข้าจาก OpenStreetMap ไหม';

  @override
  String placesOsmDialogBody(String km) {
    return 'เพิ่มปั๊มน้ำมัน อู่ และร้านอะไหล่ในระยะ $km km ที่มีใน OpenStreetMap แต่ยังไม่มีใน ThrottleIQ สถานที่ที่มีอยู่แล้วจะไม่ซ้ำ';
  }

  @override
  String get placesOsmImportAction => 'นำเข้า';

  @override
  String get placesMoreActions => 'เพิ่มเติม';

  @override
  String get placesAddedByMe => 'ที่ฉันเพิ่ม';

  @override
  String get placesLocationDeniedTitle => 'ThrottleIQ มองไม่เห็นตำแหน่งของคุณ';

  @override
  String get placesAllowLocation => 'อนุญาตตำแหน่ง';

  @override
  String get placesGpsOffTitle => 'GPS ปิดอยู่';

  @override
  String get placesOfflineTitle => 'คุณออฟไลน์อยู่';

  @override
  String get placesOfflineBody =>
      'ดูสถานที่ใกล้เคียงต้องต่อเน็ต แต่ที่บันทึกไว้ยังใช้ได้ตอนออฟไลน์';

  @override
  String get placesOpenSaved => 'เปิดที่บันทึกไว้';

  @override
  String get savedPlacesEmptyTitle => 'ยังไม่มีสถานที่ที่บันทึกไว้';

  @override
  String get savedPlacesEmptyBody =>
      'แตะที่คั่นบนสถานที่ไหนก็ได้เพื่อเก็บไว้ที่นี่ สถานที่ที่บันทึกไว้ใช้ได้แม้ไม่มีสัญญาณ';

  @override
  String get savedPlacesContributedBody =>
      'ดูและจัดการสถานที่ที่คุณเพิ่มไว้ให้ไบค์เกอร์คนอื่น';

  @override
  String get addPlaceFeaturesLabel => 'จุดเด่น (ไม่บังคับ)';

  @override
  String get addPlaceFeaturesHint => 'คนที่มาทีหลังจะดีใจที่ได้รู้เรื่องอะไร';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count แห่ง',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'อัปเดตการมองเห็นไม่ได้: $e';
  }

  @override
  String get deleteRouteQuestion => 'ลบเส้นทางไหม';

  @override
  String get thisRemovesSavedRoute =>
      'เส้นทางที่บันทึกไว้จะถูกลบ แต่ทริปต้นทางยังอยู่เหมือนเดิม';

  @override
  String get deleteRouteTitle => 'ลบเส้นทาง';

  @override
  String get routeNotFound => 'ไม่พบเส้นทาง';

  @override
  String get turns => 'จุดเลี้ยว';

  @override
  String get ridden => 'ขี่แล้ว';

  @override
  String get privateLabel => 'ส่วนตัว';

  @override
  String get anyRiderCanFind => 'ไบค์เกอร์ทุกคนค้นหาและขี่เส้นทางนี้ได้';

  @override
  String get onlyCanSeeThis => 'มีแค่คุณที่เห็นเส้นทางนี้';

  @override
  String get startNavigation => 'เริ่มนำทาง';

  @override
  String get turnByTurn => 'นำทางทีละเลี้ยว';

  @override
  String get derivedFromRecordedTrack =>
      'คำนวณจากเส้นทางที่บันทึกไว้ ระยะทางวัดตามแนวเส้นทาง';

  @override
  String get sharedByAnotherRider => 'แชร์โดยไบค์เกอร์คนอื่น';

  @override
  String sharedBy(Object value) {
    return 'แชร์โดย $value';
  }

  @override
  String get canRideItBut =>
      'คุณขี่เส้นทางนี้ได้ แต่แก้ไขหรือลบได้เฉพาะเจ้าของ';

  @override
  String get locationPermissionOffSo =>
      'ไม่ได้ให้สิทธิ์เข้าถึงตำแหน่ง จึงติดตามจุดเลี้ยวไม่ได้ เปิดในการตั้งค่าเพื่อนำทาง';

  @override
  String get locationServicesOffTurn => 'บริการตำแหน่งปิดอยู่ เปิดเพื่อนำทาง';

  @override
  String get thisRouteHasNo => 'เส้นทางนี้ไม่มีแนวให้ขี่ตาม';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'ออกนอกเส้นทาง ห่างจากแนว $distanceM';
  }

  @override
  String get remaining => 'เหลืออีก';

  @override
  String get eta => 'ถึงใน';

  @override
  String get end => 'จบ';

  @override
  String get etaUnderAMinute => '<1 นาที';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes นาที';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours ชม. $minutes น.';
  }

  @override
  String navInDistance(Object distance) {
    return 'ในอีก $distance';
  }

  @override
  String get navArrivedStillRecording => 'ถึงแล้ว ยังบันทึกทริปอยู่';

  @override
  String get navGuidanceStoppedStillRecording =>
      'ปิดการนำทางแล้ว ทริปของคุณยังบันทึกอยู่';

  @override
  String get navStopGuidance => 'หยุดนำทาง';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns จุดเลี้ยว';
  }

  @override
  String get navRecordsRideExplainer =>
      'การขี่ตามเส้นทางนี้จะบันทึกเป็นทริป เหมือนกดปุ่มบันทึกทริป';

  @override
  String get navAttachExplainer =>
      'การนำทางจะถูกเพิ่มในทริปที่คุณกำลังบันทึกอยู่';

  @override
  String get navStartRideAndGuide => 'เริ่มทริปและนำทาง';

  @override
  String get navGuideOnThisRide => 'นำทางในทริปนี้';

  @override
  String followedRoutePill(Object name) {
    return 'ขี่ตาม $name';
  }

  @override
  String get routes => 'เส้นทาง';

  @override
  String get myRoutes => 'เส้นทางของฉัน';

  @override
  String get discover => 'สำรวจ';

  @override
  String get noSavedRoutesYet => 'ยังไม่มีเส้นทางที่บันทึกไว้';

  @override
  String get noPublicRoutesYet => 'ยังไม่มีเส้นทางสาธารณะ';

  @override
  String get finishRideThenTap =>
      'จบทริปแล้วแตะ \"บันทึกเป็นเส้นทาง\" ในหน้าแชร์';

  @override
  String get publicRoutesOtherRiders =>
      'เส้นทางสาธารณะที่ไบค์เกอร์คนอื่นบันทึกจะแสดงที่นี่';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · ขี่แล้ว $timesRidden ครั้ง';
  }

  @override
  String get thisRideHasNo => 'ทริปนี้ไม่มีแนวเส้นทางให้บันทึก';

  @override
  String get routeSaved => 'บันทึกเส้นทางแล้ว';

  @override
  String get loadingTrack => 'กำลังโหลดเส้นทาง…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount จุด';
  }

  @override
  String get routeName => 'ชื่อเส้นทาง';

  @override
  String get eGDhakaMawa => 'เช่น กรุงเทพฯ – เขาใหญ่ รอบเช้า';

  @override
  String get giveRouteName => 'ตั้งชื่อเส้นทาง';

  @override
  String get roadSurfaceBestTime => 'สภาพถนน ช่วงเวลาที่น่าขี่ จุดแวะพัก…';

  @override
  String get saveRoute => 'บันทึกเส้นทาง';

  @override
  String get topSpeed => 'ความเร็วสูงสุด';

  @override
  String get bestScore => 'คะแนนดีสุด';

  @override
  String get allRides => 'ทริปทั้งหมด';

  @override
  String get noRidesYetDot => 'ยังไม่มีทริป';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'แสดง $shownCount จาก $sortedCount';
  }

  @override
  String get distanceLower => 'ระยะทาง';

  @override
  String get topLower => 'สูงสุด';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: 'เบรกกะทันหัน $hardBrakeCount',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: 'กระชาก $highJerkCount',
    );
    return '$_temp0 · เร่งกะทันหัน $rapidAccelCount · $_temp1';
  }

  @override
  String get journey => 'การเดินทางของคุณ';

  @override
  String get goRideStartJourney => 'ออกไปขี่เพื่อเริ่มการเดินทางของคุณ';

  @override
  String get totalKm => 'km รวม';

  @override
  String level(Object level, Object rank) {
    return 'เลเวล $level · $rank';
  }

  @override
  String get distanceOverTime => 'ระยะทางตามช่วงเวลา';

  @override
  String get avgSpeedOverTime => 'ความเร็วเฉลี่ยตามช่วงเวลา';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return 'ได้แล้ว $earnedCount จาก $badgesCount';
  }

  @override
  String get avgSpeedLower => 'ความเร็วเฉลี่ย';

  @override
  String get topSpeedLower => 'ความเร็วสูงสุด';

  @override
  String get score => 'คะแนน';

  @override
  String get recentRides => 'ทริปล่าสุด';

  @override
  String get rides => 'ทริปของคุณ';

  @override
  String shown(Object showing, Object total) {
    return 'แสดง $showing จาก $total';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family ได้แล้ว $earnedCount จาก $badgesCount';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'คุณ: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'ถัดไป: $def ขาดอีก $progress $unit';
  }

  @override
  String get everyTierEarnedNothing => 'ได้ครบทุกขั้นแล้ว ไม่มีอะไรให้ล่าต่อ';

  @override
  String earnedThreshold(Object threshold) {
    return 'ได้แล้ว $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold ตอนนี้คุณอยู่ที่ $progress จาก $threshold2 $unit';
  }

  @override
  String get notEnoughRidesYet => 'ทริปยังไม่พอ';

  @override
  String get ridesAnalyticsTab => 'วิเคราะห์';

  @override
  String get ridesHistoryTab => 'ประวัติ';

  @override
  String riderLevel(int level) {
    return 'เลเวล $level';
  }

  @override
  String get chartDistancePerRide => 'ระยะทางต่อทริป';

  @override
  String get chartWeeklyDistance => 'ระยะทางต่อสัปดาห์';

  @override
  String get chartAvgSpeed => 'ความเร็วเฉลี่ย';

  @override
  String get chartTopSpeed => 'ความเร็วสูงสุด';

  @override
  String get chartRideDuration => 'เวลาต่อทริป';

  @override
  String get chartMovingVsStopped => 'รถวิ่งกับรถจอด';

  @override
  String get chartJamTime => 'เวลาที่รถติด';

  @override
  String get chartRidingScore => 'คะแนนการขับขี่';

  @override
  String get chartHardBraking => 'เบรกกะทันหัน';

  @override
  String get chartRapidAccel => 'เร่งกะทันหัน';

  @override
  String get chartOverspeed => 'เตือนความเร็วเกินต่อทริป';

  @override
  String get chartMaxLean => 'มุมเอียงสูงสุดต่อทริป';

  @override
  String get chartPeakG => 'ค่า g สูงสุดในโค้งต่อทริป';

  @override
  String get chartElevationGain => 'ระยะไต่ขึ้นต่อทริป';

  @override
  String get chartActivityCalendar => 'วันที่ขี่';

  @override
  String get chartHourOfDay => 'ทริปตามชั่วโมง';

  @override
  String get chartWeekday => 'ทริปตามวันในสัปดาห์';

  @override
  String get chartDistanceByBike => 'ระยะทางต่อคัน';

  @override
  String get chartLongestRides => 'ทริปยาวสุด';

  @override
  String get analyticsRange7d => '7 วัน';

  @override
  String get analyticsRange30d => '30 วัน';

  @override
  String get analyticsRange90d => '90 วัน';

  @override
  String get analyticsRange1y => '1 ปี';

  @override
  String get analyticsRangeAll => 'ทั้งหมด';

  @override
  String get analyticsMin => 'ต่ำสุด';

  @override
  String get analyticsMax => 'สูงสุด';

  @override
  String get analyticsAvg => 'เฉลี่ย';

  @override
  String get analyticsTotal => 'รวม';

  @override
  String get analyticsTrend => 'เทียบช่วงก่อน';

  @override
  String get analyticsNoTrend => 'ไม่มีข้อมูลก่อนหน้า';

  @override
  String get analyticsInsight => 'ข้อสังเกต';

  @override
  String get analyticsData => 'ข้อมูล';

  @override
  String get analyticsDownloadData => 'ดาวน์โหลดข้อมูล';

  @override
  String get analyticsExportFailed => 'ส่งออกข้อมูลไม่ได้';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'วันที่';

  @override
  String get analyticsColWeekOf => 'สัปดาห์ที่เริ่ม';

  @override
  String get analyticsColHour => 'ชั่วโมง';

  @override
  String get analyticsColDay => 'วัน';

  @override
  String get analyticsColBike => 'รถ';

  @override
  String get analyticsColRides => 'ทริป';

  @override
  String get analyticsColMoving => 'รถวิ่ง';

  @override
  String get analyticsColStopped => 'รถจอด';

  @override
  String get analyticsColLateral => 'เข้าโค้ง';

  @override
  String get analyticsColAccel => 'เร่ง';

  @override
  String get analyticsColBrake => 'เบรก';

  @override
  String get analyticsColClimb => 'ไต่ขึ้น';

  @override
  String get analyticsColDescent => 'ไต่ลง';

  @override
  String get analyticsUnitMin => 'นาที';

  @override
  String get analyticsUnitRides => 'ทริป';

  @override
  String get analyticsUnitEvents => 'ครั้ง';

  @override
  String get analyticsUnknownBike => 'รถไม่ทราบชื่อ';

  @override
  String get yearInReviewTitle => 'สรุปทั้งปี';

  @override
  String yearInReviewHeading(String year) {
    return 'ปี $year บนสองล้อของฉัน';
  }

  @override
  String get yearInReviewLongestRide => 'ทริปยาวสุด';

  @override
  String get yearInReviewFavouriteBike => 'รถคันโปรด';

  @override
  String get yearInReviewShareFailed => 'สร้างภาพไม่ได้ ลองอีกครั้ง';

  @override
  String get yearInReviewLoadFailed => 'โหลดทริปของคุณไม่ได้';

  @override
  String get yearInReviewRideTime => 'เวลาขี่';

  @override
  String yearInReviewHours(String hours) {
    return '$hours ชม.';
  }

  @override
  String get yearInReviewBusiestMonth => 'เดือนที่ขี่มากสุด';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change เทียบกับปี $year';
  }

  @override
  String get yearInReviewGetApp =>
      'บันทึกทริปฟรีด้วย ThrottleIQ สแกนเพื่อโหลดจาก Google Play';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'ปี $year บนสองล้อของฉันจนถึงตอนนี้';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change เทียบกับช่วงเดียวกันของปี $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'ปี $year บนสองล้อของคุณพร้อมแล้ว แตะเพื่อดูและแชร์';
  }

  @override
  String get yearStoryCoverSub => 'สรุปการขี่โดย ThrottleIQ';

  @override
  String get yearStoryFooter => 'ฟรีบน Google Play';

  @override
  String get yearStoryDistanceKicker => 'ระยะทางที่ขี่';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps รอบโลก';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% ของรอบโลก';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'เท่ากับขี่จากธากาไปค็อกซ์บาซาร์ $times เที่ยว';
  }

  @override
  String get yearStoryRidesKicker => 'ทริปปีนี้';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ขี่ใน $days วัน',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'ขี่ต่อเนื่องนานสุด: $days วันติด';
  }

  @override
  String get yearStoryTimeKicker => 'ชั่วโมงบนอานรถ';

  @override
  String get yearStoryHoursUnit => 'ชม.';

  @override
  String yearStoryTimeDays(String days) {
    return 'เท่ากับ $days วันเต็มแบบไม่หยุด';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'เฉลี่ยทริปละ $minutes นาที';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'เดือนนั้นขี่ไป $distance';
  }

  @override
  String get yearStoryWeekdayKicker => 'วันโปรดที่ออกไปขี่';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% ของทริปของฉัน';
  }

  @override
  String get yearStoryClockKicker => 'เวลาขี่ของฉัน';

  @override
  String get yearStoryEarlyBird => 'สายเช้าตรู่';

  @override
  String get yearStoryDaylight => 'สายกลางวัน';

  @override
  String get yearStorySunset => 'สายล่าแสงเย็น';

  @override
  String get yearStoryNightOwl => 'สายขี่กลางคืน';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% ของทริปของฉันเริ่มตอนรุ่งเช้า';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% ของทริปของฉันอยู่ในช่วงกลางวัน';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% ของทริปของฉันเริ่มช่วงพระอาทิตย์ตก';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% ของทริปของฉันเริ่มหลังฟ้ามืด';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'เมื่อ $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'เส้นทาง: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times เท่าของทริปเฉลี่ยของฉัน';
  }

  @override
  String get yearStoryClimbKicker => 'ความสูงที่ไต่';

  @override
  String get yearStoryMetresUnit => 'ม.';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times เท่าของเอเวอเรสต์';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% ของเอเวอเรสต์';
  }

  @override
  String get yearStoryLeanKicker => 'เอียงลึกสุด';

  @override
  String get yearStoryLeanNote => 'ประมาณจาก GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count จาก $total ทริปของฉัน';
  }

  @override
  String get yearStoryGrowthKicker => 'ขี่มากขึ้น';

  @override
  String yearStoryGrowthMore(String year) {
    return 'กิโลเมตรมากกว่าปี $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'กิโลเมตรมากกว่าช่วงเดียวกันของปี $year';
  }

  @override
  String get yearStoryMute => 'ปิดเพลง';

  @override
  String get yearStoryUnmute => 'เล่นเพลง';

  @override
  String get yearStoryNext => 'หน้าถัดไป';

  @override
  String get yearStoryPrevious => 'หน้าก่อนหน้า';

  @override
  String get yearStoryReplay => 'เล่นอีกครั้ง';

  @override
  String get yearStoryChooseYear => 'เลือกปี';

  @override
  String get yearStoryShareSlide => 'แชร์หน้านี้';

  @override
  String get yearStoryVideoKicker => 'อีกอย่างหนึ่ง';

  @override
  String get yearStoryVideoTitle => 'ทั้งปีของคุณในวิดีโอเดียว';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds วินาทีพร้อมเพลง ขนาดพอดีสำหรับ Reels, Shorts และ Status';
  }

  @override
  String get yearStoryVideoCreate => 'สร้างวิดีโอ';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'กำลังสร้างวิดีโอ… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'เปิดหน้าจอนี้ค้างไว้';

  @override
  String get yearStoryVideoShare => 'แชร์วิดีโอ';

  @override
  String get yearStoryVideoSave => 'บันทึกลงในรูปภาพ';

  @override
  String get yearStoryVideoSaved => 'บันทึกวิดีโอลงในรูปภาพแล้ว';

  @override
  String get yearStoryVideoFailed => 'สร้างวิดีโอไม่ได้ ลองอีกครั้ง';

  @override
  String get analyticsTapForDetails => 'แตะกราฟเพื่อดูรายละเอียด';

  @override
  String get insightNotEnoughData => 'ช่วงนี้ยังมีทริปไม่พอ';

  @override
  String insightTrendUp(String percent) {
    return 'เพิ่มขึ้น $percent% จากช่วงก่อน';
  }

  @override
  String insightTrendDown(String percent) {
    return 'ลดลง $percent% จากช่วงก่อน';
  }

  @override
  String get insightTrendFlat => 'พอ ๆ กับช่วงก่อน';

  @override
  String insightPeakValue(String value, String date) {
    return 'ค่าสูงสุดของคุณคือ $value เมื่อ $date';
  }

  @override
  String insightPeakHour(String hour) {
    return 'คุณออกขี่บ่อยที่สุดช่วง $hour';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'คุณขี่มากที่สุดใน$day';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike คิดเป็น $percent% ของระยะทางทั้งหมดของคุณ';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'คุณขี่ต่อเนื่องมา $current วันแล้ว สถิติของคุณคือ $longest วัน';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'คุณขี่ต่อเนื่องนานสุด $longest วัน';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'ทริปยาวสุดของคุณคือ $value เมื่อ $date';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean จาก $total ทริปไม่มีเลย';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'รถจอดอยู่ $percent% ของเวลาขี่ทั้งหมด';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'คุณเอียงลึกสุดประมาณ $value เมื่อ $date ค่านี้ประมาณจาก GPS ใช้ดูเป็นแนวทางเท่านั้น';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ทริป',
    );
    return 'คุณไต่ขึ้นรวม $value จาก $_temp0';
  }

  @override
  String get cropPhoto => 'ครอปรูป';

  @override
  String get free => 'อิสระ';

  @override
  String get couldNotOpenThat => 'เปิดรูปนั้นไม่ได้';

  @override
  String get couldNotSaveCropped => 'บันทึกรูปที่ครอปไม่ได้';

  @override
  String get done => 'เสร็จ';

  @override
  String get rotate => 'หมุน';

  @override
  String get pleaseDescribeProblemBefore => 'อธิบายปัญหาก่อนส่ง';

  @override
  String get couldNotSendReport => 'ส่งรายงานไม่ได้ ลองอีกครั้ง';

  @override
  String get describeWhatHappenedUid =>
      'เล่าว่าเกิดอะไรขึ้น ระบบจะแนบ UID และเวอร์ชันแอปของคุณให้อัตโนมัติ';

  @override
  String get eGMessagesWouldnt =>
      'เช่น \"ส่งข้อความไม่ได้ ขึ้นข้อผิดพลาดเรื่องสิทธิ์\"';

  @override
  String get sending => 'กำลังส่ง…';

  @override
  String get sendReport => 'ส่งรายงาน';

  @override
  String get startCaps => 'เริ่ม';

  @override
  String get finishCaps => 'เส้นชัย';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'จุดที่ $selectedPointIndex จาก $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount จุด GPS • แตะเส้นทางเพื่อดูแต่ละจุด';
  }

  @override
  String get saveRouteTitle => 'บันทึกเส้นทาง';

  @override
  String get dragMapMovePin => 'ลากแผนที่เพื่อย้ายหมุด';

  @override
  String get noRouteRecorded => 'ไม่มีเส้นทางที่บันทึกไว้';

  @override
  String get sortRecent => 'ล่าสุด';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'นำเข้า $count แห่งจาก OpenStreetMap แล้ว',
    );
    return '$_temp0';
  }

  @override
  String get errOffline => 'คุณออฟไลน์อยู่ เช็กอินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String get errTimeout => 'ใช้เวลานานเกินไป เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get errNoPermission => 'คุณไม่มีสิทธิ์ดูสิ่งนี้';

  @override
  String get errNotFound => 'หาไม่พบ อาจถูกลบไปแล้ว';

  @override
  String get errTooManyRequests =>
      'ฐานข้อมูลของ ThrottleIQ ทำงานหนักเกินไป เพราะตอนนี้มีไบค์เกอร์ใช้งานมากเกินไป ลองใหม่ภายหลัง';

  @override
  String get overQuotaBar =>
      'ฐานข้อมูลของ ThrottleIQ ทำงานหนักเกินไป เพราะตอนนี้มีไบค์เกอร์ใช้งานมากเกินไป ข้อมูลของคุณปลอดภัยอยู่ในโทรศัพท์นี้ และจะอัปโหลดให้อัตโนมัติ ปกติภายในหนึ่งวัน';

  @override
  String get errNotReady => 'ส่วนนี้ยังไม่พร้อม ลองอีกครั้งในไม่กี่นาที';

  @override
  String get errLoadGeneric => 'โหลดข้อมูลนี้มีปัญหา ลองอีกครั้ง';

  @override
  String get errUnknown => 'เกิดข้อผิดพลาดที่ไม่ทราบสาเหตุ';

  @override
  String get authUserNotFound => 'ไม่พบบัญชีที่ใช้อีเมลนี้ สมัครก่อน';

  @override
  String get authWrongPassword => 'รหัสผ่านไม่ถูกต้อง ลองอีกครั้ง';

  @override
  String get authInvalidEmail => 'อีเมลไม่ถูกต้อง';

  @override
  String get authUserDisabled => 'บัญชีนี้ถูกปิดใช้งาน';

  @override
  String get authOperationNotAllowed => 'ยังไม่ได้เปิดให้เข้าสู่ระบบด้วยอีเมล';

  @override
  String get authTooManyRequests =>
      'พยายามเข้าสู่ระบบหลายครั้งเกินไป ลองใหม่ภายหลัง';

  @override
  String get authInvalidCredential => 'อีเมลหรือรหัสผ่านไม่ถูกต้อง';

  @override
  String get authEmailInUse => 'มีบัญชีที่ใช้อีเมลนี้อยู่แล้ว';

  @override
  String get authWeakPassword => 'รหัสผ่านเดาง่ายเกินไป ใช้อย่างน้อย 6 ตัว';

  @override
  String get authNetworkFailed => 'เครือข่ายมีปัญหา เช็กอินเทอร์เน็ตของคุณ';

  @override
  String get authAccountExistsDifferent =>
      'อีเมลนี้มีบัญชีอยู่แล้ว แต่ใช้วิธีเข้าสู่ระบบแบบอื่น';

  @override
  String get errNetworkFailed =>
      'เชื่อมต่อเครือข่ายไม่ได้ เช็กอินเทอร์เน็ตของคุณ';

  @override
  String get errPermissionDenied =>
      'ไม่มีสิทธิ์เข้าถึง เช็กการตั้งค่าบัญชีของคุณ';

  @override
  String get errGeneric => 'มีบางอย่างผิดพลาด ลองอีกครั้ง';

  @override
  String get errLocationOff =>
      'ตำแหน่งปิดอยู่ เปิด GPS ในการตั้งค่าเครื่องเพื่อใช้ฟีเจอร์นี้';

  @override
  String get errLocationPermission =>
      'ฟีเจอร์นี้ต้องใช้สิทธิ์เข้าถึงตำแหน่ง อนุญาตได้ใน ตั้งค่า → ThrottleIQ';

  @override
  String get errLocationGeneric =>
      'หาตำแหน่งของคุณไม่ได้ เช็กว่าเปิด GPS แล้วลองอีกครั้ง';

  @override
  String authGeneric(String error) {
    return 'การยืนยันตัวตนผิดพลาด: $error';
  }

  @override
  String get placeCatFuel => 'น้ำมัน';

  @override
  String get placeCatGarage => 'อู่';

  @override
  String get placeCatParts => 'อะไหล่';

  @override
  String get placeCatAiCamera => 'กล้อง AI';

  @override
  String get placeCatPolice => 'ตำรวจ / ด่าน';

  @override
  String get placeCatRecreation => 'ที่เที่ยว';

  @override
  String get greetLateNight1 => 'ออกขี่ดึกเลยนะ';

  @override
  String get greetLateNight2 => 'เวลานี้ถนนเป็นของคุณ';

  @override
  String get greetLateNight3 => 'นอนไม่หลับเหรอ ไปขี่รถสักหน่อย';

  @override
  String greetLateNight4(String name) {
    return 'ถนนโล่งเลย $name';
  }

  @override
  String get greetLateNight5 => 'ข้างนอกมีแค่คุณ';

  @override
  String get greetEarlyMorning1 => 'ออกก่อนรถติด';

  @override
  String get greetEarlyMorning2 => 'อากาศเย็น ถนนโล่ง';

  @override
  String get greetEarlyMorning3 => 'ขี่รับพระอาทิตย์ขึ้น มันคนละฟีล';

  @override
  String greetEarlyMorning4(String name) {
    return 'ตื่นเช้าจัง $name';
  }

  @override
  String get greetEarlyMorning5 => 'ออกเป็นคันแรก';

  @override
  String greetMorning1(String name) {
    return 'อรุณสวัสดิ์ $name';
  }

  @override
  String get greetMorning2 => 'พร้อมเมื่อไรก็ไป';

  @override
  String get greetMorning3 => 'กาแฟก่อน แล้วค่อยไปหาโค้ง';

  @override
  String get greetMorning4 => 'น้ำมันเต็มถัง วันใหม่สดใส';

  @override
  String greetMorning5(String name) {
    return 'ไปไหนดี $name';
  }

  @override
  String greetAfternoon1(String name) {
    return 'สวัสดีตอนบ่าย $name';
  }

  @override
  String get greetAfternoon2 => 'วันนี้น่าขี่';

  @override
  String get greetAfternoon3 => 'แดดออกแล้ว ถนนก็รออยู่';

  @override
  String greetAfternoon4(String name) {
    return 'กลับบ้านทางอ้อมไหม $name';
  }

  @override
  String get greetAfternoon5 => 'จังหวะดีที่จะแวบไปขี่';

  @override
  String greetEvening1(String name) {
    return 'สวัสดีตอนเย็น $name';
  }

  @override
  String get greetEvening2 => 'แสงกำลังสวย ออกไปเลย';

  @override
  String greetEvening3(String name) {
    return 'ขี่ดูพระอาทิตย์ตกไหม $name';
  }

  @override
  String get greetEvening4 => 'เลิกงาน ใส่ชุดขี่';

  @override
  String get greetEvening5 => 'แสงสวยที่สุดของวัน';

  @override
  String get greetNight1 => 'สายขี่กลางคืน';

  @override
  String get greetNight2 => 'อีกรอบก่อนนอนไหม';

  @override
  String greetNight3(String name) {
    return 'ถนนเงียบดี $name';
  }

  @override
  String get greetNight4 => 'อากาศเย็น เลนโล่ง';

  @override
  String greetNight5(String name) {
    return 'เปิดไฟหน้าด้วยนะ $name';
  }

  @override
  String get greetingNameFallback => 'ไบค์เกอร์';

  @override
  String get quote0Setup => 'ทริปของคุณ';

  @override
  String get quote0Payoff => 'ฉลาดขึ้น';

  @override
  String get quote1Setup => 'สองล้อ';

  @override
  String get quote1Payoff => 'หนึ่งจังหวะหัวใจ';

  @override
  String get quote2Setup => 'ทุกทริป';

  @override
  String get quote2Payoff => 'มีเรื่องราวให้จดจำ';

  @override
  String get quote3Setup => 'เชื่อใจคันเร่ง';

  @override
  String get quote3Payoff => 'เคารพถนน';

  @override
  String get quote4Setup => 'ถนนข้างหน้า';

  @override
  String get quote4Payoff => 'คือแผนเดียวที่ต้องมี';

  @override
  String get quote5Setup => 'ขี่ไปกับลม';

  @override
  String get quote5Payoff => 'ให้ถนนเป็นของคุณ';

  @override
  String get quote6Setup => 'นุ่มคือเร็ว';

  @override
  String get quote6Payoff => 'เร็วคือนุ่ม';

  @override
  String get quote7Setup => 'ถนนบางสาย';

  @override
  String get quote7Payoff => 'ขี่แล้วไม่มีวันลืม';

  @override
  String get quote8Setup => 'ไล่ตามขอบฟ้า';

  @override
  String get quote8Payoff => 'ไม่ใช่เรดไลน์';

  @override
  String get quote9Setup => 'ทุกกิโลที่ขี่';

  @override
  String get quote9Payoff => 'ทำให้รถเป็นของคุณ';

  @override
  String get quote10Setup => 'ทุกครั้งที่เปลี่ยนเกียร์';

  @override
  String get quote10Payoff => 'คือการตัดสินใจ';

  @override
  String get quote11Setup => 'ขี่ให้ไกล';

  @override
  String get quote11Payoff => 'ขี่ให้ฉลาด';

  @override
  String get quote12Setup => 'ทริปที่ดีที่สุด';

  @override
  String get quote12Payoff => 'เริ่มจากไม่มีแผน';

  @override
  String get quote13Setup => 'สองล้อ';

  @override
  String get quote13Payoff => 'ถนนไม่มีที่สิ้นสุด';

  @override
  String get quote14Setup => 'การได้ไปต่อ';

  @override
  String get quote14Payoff => 'คืออิสระอย่างหนึ่ง';

  @override
  String get quote15Setup => 'อ่านถนนให้ออก';

  @override
  String get quote15Payoff => 'ก่อนถนนจะอ่านคุณ';

  @override
  String get noRatingsYet => 'ยังไม่มีคะแนน';

  @override
  String get statusOverdue => 'เลยกำหนด';

  @override
  String get statusOk => 'โอเค';

  @override
  String get crashSuspectedBadge => 'อาจเกิดอุบัติเหตุ';

  @override
  String scoreValue(int score) {
    return 'คะแนน $score';
  }

  @override
  String get activePill => 'ใช้อยู่';

  @override
  String get captionLabel => 'แคปชัน';

  @override
  String get commentsLabel => 'ความคิดเห็น';

  @override
  String get ridersLabel => 'ไบค์เกอร์';

  @override
  String get rankNewRider => 'มือใหม่';

  @override
  String get rankWeekendRider => 'สายวันหยุด';

  @override
  String get rankSteadyCruiser => 'สายขี่นิ่ง';

  @override
  String get rankRoadRegular => 'ขาประจำถนน';

  @override
  String get rankSeasonedRider => 'มือเก๋า';

  @override
  String get rankRoadMaster => 'เซียนถนน';

  @override
  String get tiersLabel => 'ขั้น';

  @override
  String get rankVeteran => 'รุ่นเก๋า';

  @override
  String get badgeFamFirstName => 'ทริปแรก';

  @override
  String get badgeFamFirstAbout =>
      'จุดเริ่มต้นของไบค์เกอร์ทุกคน ทริปแรกที่คุณบันทึก';

  @override
  String get badgeFamFirstReq => 'บันทึกทริปแรกของคุณ';

  @override
  String get badgeRungFirstRide => 'ทริปแรก';

  @override
  String get badgeFamRidesName => 'ทริป';

  @override
  String get badgeFamRidesAbout => 'จำนวนทริปทั้งหมดที่คุณเคยบันทึก';

  @override
  String badgeFamRidesReq(String n) {
    return 'บันทึกให้ครบ $n ทริป';
  }

  @override
  String get badgeRungRides10 => '10 ทริป';

  @override
  String get badgeRungRides25 => '25 ทริป';

  @override
  String get badgeRungRides50 => '50 ทริป';

  @override
  String get badgeRungRides100 => '100 ทริป';

  @override
  String get badgeRungRides250 => '250 ทริป';

  @override
  String get badgeFamDistanceName => 'ระยะทาง';

  @override
  String get badgeFamDistanceAbout => 'ระยะทางรวมจากทุกทริปที่คุณบันทึก';

  @override
  String badgeFamDistanceReq(String n) {
    return 'ขี่รวมให้ครบ $n km';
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
  String get badgeFamLongRideName => 'ทริปยาวสุด';

  @override
  String get badgeFamLongRideAbout => 'ระยะทางของทริปที่ยาวที่สุดที่คุณบันทึก';

  @override
  String badgeFamLongRideReq(String n) {
    return 'ขี่ $n km ในทริปเดียว';
  }

  @override
  String get badgeRungLongRide50 => 'ไปเช้าเย็นกลับ';

  @override
  String get badgeRungLongRide100 => 'ครบร้อย';

  @override
  String get badgeRungLongRide200 => 'สายยาว';

  @override
  String get badgeRungLongRide400 => 'สายทัวริ่ง';

  @override
  String get badgeRungLongRide800 => 'สายอึด';

  @override
  String get badgeFamSaddleTimeName => 'เวลาบนอานรถ';

  @override
  String get badgeFamSaddleTimeAbout => 'เวลาของทริปที่นานที่สุดที่คุณบันทึก';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'ขี่ $n ชั่วโมงโดยไม่จบการบันทึก';
  }

  @override
  String get badgeRungSaddle1h => 'หนึ่งชั่วโมง';

  @override
  String get badgeRungSaddle2h => 'สองชั่วโมง';

  @override
  String get badgeRungSaddle4h => 'สี่ชั่วโมง';

  @override
  String get badgeRungSaddle8h => 'แปดชั่วโมง';

  @override
  String get badgeFamNightName => 'สายขี่กลางคืน';

  @override
  String get badgeFamNightAbout => 'ทริปที่ออกหลัง 21:00 หรือก่อน 04:00';

  @override
  String badgeFamNightReq(String n) {
    return 'เริ่ม $n ทริประหว่าง 21:00 ถึง 04:00';
  }

  @override
  String get badgeRungNight1 => 'หลังฟ้ามืด';

  @override
  String get badgeRungNight5 => 'นกฮูกราตรี';

  @override
  String get badgeRungNight25 => 'ใต้แสงจันทร์';

  @override
  String get badgeRungNight50 => 'เจ้าแห่งราตรี';

  @override
  String get badgeFamEarlyName => 'สายเช้าตรู่';

  @override
  String get badgeFamEarlyAbout => 'ทริปที่ออกระหว่าง 04:00 ถึง 07:00';

  @override
  String badgeFamEarlyReq(String n) {
    return 'เริ่ม $n ทริประหว่าง 04:00 ถึง 07:00';
  }

  @override
  String get badgeRungEarly1 => 'รับพระอาทิตย์ขึ้น';

  @override
  String get badgeRungEarly5 => 'สายเช้าตรู่';

  @override
  String get badgeRungEarly25 => 'หน่วยรุ่งอรุณ';

  @override
  String get badgeFamStreakName => 'ขี่ต่อเนื่อง';

  @override
  String get badgeFamStreakAbout =>
      'จำนวนวันติดต่อกันมากที่สุดที่คุณบันทึกทริป';

  @override
  String badgeFamStreakReq(String n) {
    return 'ขี่ $n วันติดต่อกัน';
  }

  @override
  String get badgeRungStreak3 => 'ต่อเนื่อง 3 วัน';

  @override
  String get badgeRungStreak7 => 'ต่อเนื่อง 7 วัน';

  @override
  String get badgeRungStreak14 => 'ต่อเนื่อง 14 วัน';

  @override
  String get badgeRungStreak30 => 'ต่อเนื่อง 30 วัน';

  @override
  String get badgeFamSmoothName => 'ความนุ่มนวล';

  @override
  String get badgeFamSmoothAbout =>
      'คะแนนการขับขี่เฉลี่ยของคุณ ยิ่งเบรกกะทันหัน เร่งกะทันหัน และกระชากน้อย คะแนนยิ่งสูง';

  @override
  String badgeFamSmoothReq(String n) {
    return 'เฉลี่ย $n คะแนน จากอย่างน้อย 5 ทริป';
  }

  @override
  String get badgeRungSmooth80 => 'มือนิ่ง';

  @override
  String get badgeRungSmoothOperator => 'นุ่มนวล';

  @override
  String get badgeRungSmooth95 => 'นุ่มดั่งไหม';

  @override
  String get badgeRungSmooth98 => 'ลื่นไหล';

  @override
  String get badgeUnitRides => 'ทริป';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'ชม.';

  @override
  String get badgeUnitDays => 'วัน';

  @override
  String get badgeUnitPts => 'คะแนน';

  @override
  String get badgeTierBronze => 'ทองแดง';

  @override
  String get badgeTierSilver => 'เงิน';

  @override
  String get badgeTierGold => 'ทอง';

  @override
  String get badgeTierPlatinum => 'แพลทินัม';

  @override
  String get badgeTierDiamond => 'เพชร';

  @override
  String get turnStart => 'เริ่ม';

  @override
  String get turnSlightLeft => 'เบี่ยงซ้าย';

  @override
  String get turnLeft => 'เลี้ยวซ้าย';

  @override
  String get turnSharpLeft => 'เลี้ยวซ้ายหักศอก';

  @override
  String get turnSlightRight => 'เบี่ยงขวา';

  @override
  String get turnRight => 'เลี้ยวขวา';

  @override
  String get turnSharpRight => 'เลี้ยวขวาหักศอก';

  @override
  String get turnUTurn => 'กลับรถ';

  @override
  String get turnStraight => 'ตรงไป';

  @override
  String get turnArrive => 'ถึงที่หมายแล้ว';

  @override
  String get compassNorth => 'ทิศเหนือ';

  @override
  String get compassNorthEast => 'ทิศตะวันออกเฉียงเหนือ';

  @override
  String get compassEast => 'ทิศตะวันออก';

  @override
  String get compassSouthEast => 'ทิศตะวันออกเฉียงใต้';

  @override
  String get compassSouth => 'ทิศใต้';

  @override
  String get compassSouthWest => 'ทิศตะวันตกเฉียงใต้';

  @override
  String get compassWest => 'ทิศตะวันตก';

  @override
  String get compassNorthWest => 'ทิศตะวันตกเฉียงเหนือ';

  @override
  String turnHead(String direction) {
    return 'มุ่งหน้าไป$direction';
  }

  @override
  String get notifChannelCrash => 'แจ้งเตือนอุบัติเหตุ';

  @override
  String get notifChannelCrashDesc =>
      'แสดงเมื่อ ThrottleIQ คิดว่าคุณอาจเกิดอุบัติเหตุ อย่าปิด';

  @override
  String get notifChannelRides => 'ยืนยันทริป';

  @override
  String get notifChannelRidesDesc => 'ถามว่าทริปที่ตรวจจับอัตโนมัติขี่คันไหน';

  @override
  String get notifChannelDigest => 'สรุปประจำสัปดาห์';

  @override
  String get notifChannelDigestDesc => 'สรุปการขี่ประจำสัปดาห์ของคุณ';

  @override
  String get notifCrashTitle => 'ตรวจพบอุบัติเหตุ';

  @override
  String notifCrashBody(int seconds) {
    return 'ถ้าคุณไม่เป็นอะไร แตะ \"ฉันโอเค\" ภายใน $seconds วินาที ThrottleIQ จะไม่ติดต่อใครแทนคุณ';
  }

  @override
  String get notifImOk => 'ฉันโอเค';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'ตรวจพบทริป $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'เราบันทึกทริปนี้ไว้กับ $bike แตะเพื่อยืนยันหรือเปลี่ยน';
  }

  @override
  String get notifRecordingStoppedTitle => 'หยุดบันทึกแล้ว';

  @override
  String get notifRecordingStoppedBody =>
      'โทรศัพท์หยุดการทำงานของ ThrottleIQ กลางทริป แตะเพื่อบันทึกทริปต่อ';

  @override
  String get notifForgottenRideTitle => 'ยังขี่อยู่ไหม';

  @override
  String notifForgottenRideBody(String time) {
    return 'รถของคุณไม่ขยับตั้งแต่ $time เปิด ThrottleIQ เพื่อจบทริปที่เวลานั้น';
  }

  @override
  String get notifRecordingIdleBody =>
      'รถไม่ขยับมาสักพัก การบันทึกจึงหยุดชั่วคราว เปิด ThrottleIQ เพื่อจบทริป';

  @override
  String get notifConfirm => 'ยืนยัน';

  @override
  String get notifDigestTitle => 'วันนี้บนถนน';

  @override
  String get notifDigestTap => 'แตะเพื่อดูวันของคุณ';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ทริป',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'มี $count ทริปที่ต้องยืนยันรถ',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'แชร์สถิติการใช้งานแบบไม่ระบุตัวตน';

  @override
  String get shareUsageStatsDesc =>
      'เก็บแค่ว่าใช้หน้าจอไหนและขั้นตอนหลักบางอย่าง เช่น การเริ่มทริป ไม่รวมตำแหน่ง ทริป ข้อความ หรือชื่อของคุณเด็ดขาด และไม่มีโฆษณา';

  @override
  String get safeQrPrintAction => 'พิมพ์สติกเกอร์';

  @override
  String get safeQrStickerTitle => 'ข้อมูลการแพทย์ฉุกเฉิน';

  @override
  String get safeQrStickerCaption =>
      'สแกนด้วยกล้องโทรศัพท์เครื่องไหนก็ได้ ใช้ได้แม้ออฟไลน์';

  @override
  String get safeQrPrintFailed => 'เปิดหน้าพิมพ์ไม่ได้';

  @override
  String get feedSortHot => 'ยอดฮิต';

  @override
  String get joinRideBadCode => 'ไม่มีทริปที่ตรงกับโค้ดนี้';

  @override
  String get joinRideAlreadyEnded => 'ทริปนี้จบไปแล้ว';

  @override
  String get joinRideFull => 'ทริปนี้เต็มแล้ว';

  @override
  String get joinRideRemoved => 'คนสร้างทริปเอาคุณออกจากทริปนี้แล้ว';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'ขี่กับเพื่อนได้พร้อมกันไม่เกิน $max คน';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'เลือกไบค์เกอร์อย่างน้อย 1 คนที่จะขี่ด้วย';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'เลือกไบค์เกอร์อย่างน้อย $min คน ขาดอีก $short คน';
  }

  @override
  String get usernameRuleError =>
      'ชื่อผู้ใช้ต้องมี 3-20 ตัว: ตัวอักษร ตัวเลข หรือขีดล่าง';

  @override
  String get groupRideTalkButton => 'คุยในกลุ่ม';

  @override
  String get groupRideLiveBannerTitle => 'คุณอยู่ในทริปกลุ่มที่กำลังขี่';

  @override
  String get groupRideLiveBannerAction => 'เปิดหน้ากดเพื่อพูด';

  @override
  String get groupRideRideStats => 'สถิติทริป';

  @override
  String get maintSettingsTitle => 'ตั้งค่าบำรุงรักษา';

  @override
  String get maintCustomizeChecks => 'ปรับแต่งรายการเช็ก';

  @override
  String get maintCustomizeChecksSubtitle =>
      'เลือกว่าจะติดตามอะไรและบ่อยแค่ไหน';

  @override
  String get maintSyncOdometer => 'ซิงก์เลขไมล์';

  @override
  String get maintSyncOdometerSubtitle => 'ปรับแอปให้ตรงกับเลขไมล์จริงของรถ';

  @override
  String get maintResetLogSubtitle =>
      'ทำเครื่องหมายว่าเซอร์วิสแล้วหลายรายการพร้อมกัน';

  @override
  String get maintDistanceUnits => 'หน่วยระยะทาง';

  @override
  String get currencyTitle => 'สกุลเงิน';

  @override
  String get currencyHint => 'เปลี่ยนเฉพาะสัญลักษณ์ ไม่ได้แปลงจำนวนเงิน';

  @override
  String get maintRunningCosts => 'ค่าใช้จ่ายในการขี่';

  @override
  String get maintRunningCostsEmpty =>
      'ใส่ราคาน้ำมัน อัตราสิ้นเปลือง และค่าเซอร์วิส เพื่อดูว่าแต่ละทริปใช้เงินเท่าไร';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost ต่อ $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'ราคาต่อลิตร';

  @override
  String get maintFuelPricePerGallon => 'ราคาต่อแกลลอน';

  @override
  String get maintAverageMileage => 'อัตราสิ้นเปลืองเฉลี่ย';

  @override
  String get maintServiceCosts => 'ค่าเซอร์วิส';

  @override
  String get maintServiceCostsHint =>
      'แตะรายการเพื่อใส่ค่าใช้จ่ายโดยทั่วไป เมื่อคุณบันทึกเซอร์วิสพร้อมค่าใช้จ่ายแล้ว ระบบจะใช้ค่าเฉลี่ยของบันทึกแทน';

  @override
  String get maintTypicalCost => 'ค่าใช้จ่ายทั่วไปต่อครั้ง';

  @override
  String get maintTypicalCostHelper =>
      'ใช้ประมาณค่าใช้จ่ายของทริปจนกว่าคุณจะบันทึกค่าใช้จ่ายจริง';

  @override
  String maintCostFromHistory(String cost) {
    return 'เฉลี่ย $cost จากบันทึก';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'ทั่วไป $cost';
  }

  @override
  String get maintCostNotSet => 'ยังไม่ได้ใส่ราคา';

  @override
  String get rideCostTitle => 'ค่าใช้จ่ายของทริป';

  @override
  String get rideCostHint =>
      'ใส่ราคาน้ำมัน อัตราสิ้นเปลือง และค่าเซอร์วิส เพื่อดูว่าทริปนี้ใช้เงินไปเท่าไร';

  @override
  String get rideCostSetUp => 'ตั้งค่า';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'ประมาณการ · $distance km ที่ $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'ประมาณการ · $distance ไมล์ ที่ $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'น้ำมัน $change เทียบกับที่คุณขี่ปกติ (ตามการจราจรและความเร็วของทริปนี้)';
  }

  @override
  String get partOrderButton => 'สั่งซื้อ';

  @override
  String partOrderTitle(String part) {
    return 'สั่งซื้อ$part';
  }

  @override
  String get partOrderTestingNotice =>
      'ฟีเจอร์นี้กำลังทดสอบ ไม่มีการสั่งซื้อจริงและไม่มีการเก็บเงิน';

  @override
  String get partOrderCod => 'เก็บเงินปลายทาง';

  @override
  String get partOrderName => 'ชื่อของคุณ';

  @override
  String get partOrderPhone => 'เบอร์โทร';

  @override
  String get partOrderAddress => 'ที่อยู่จัดส่ง';

  @override
  String get partOrderQuantity => 'จำนวน';

  @override
  String get partOrderRequired => 'จำเป็น';

  @override
  String get partOrderPlace => 'ส่งคำสั่งซื้อทดลอง';

  @override
  String get partOrderPlacedTitle => 'บันทึกคำสั่งซื้อทดลองแล้ว';

  @override
  String get partOrderPlacedBody =>
      'ฟีเจอร์นี้กำลังทดสอบ ไม่มีการสั่งซื้อและไม่มีการเก็บเงิน';

  @override
  String get noOtherRidersYet => 'ยังไม่มีไบค์เกอร์คนอื่นให้แสดง';

  @override
  String get loadMore => 'โหลดเพิ่ม';

  @override
  String get loadOlderMessages => 'โหลดข้อความเก่า';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · ขี่ $minutes นาที';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ทริปที่คุณไม่ได้บันทึกเอง',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'วันนี้';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ทริป',
      zero: 'ยังไม่มีทริป',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · ขี่ $minutes นาที · รถติด $jamMinutes นาที';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'รวม $count ทริปที่คุณไม่ได้บันทึกเอง',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'ทริปที่ตรวจพบอยู่ในรายการทริปของคุณ';

  @override
  String get autoDetectedBadge => 'ตรวจจับอัตโนมัติ';

  @override
  String get autoDetectedReportHint =>
      'ทริปที่ตรวจจับอัตโนมัติ แตะเพื่อแจ้งปัญหา';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'เบรกกะทันหัน $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'ถนนฝุ่นหรือเปียก · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'หยุด ๆ ไป ๆ $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'ปรับตามการขี่ของคุณ: ทุก $km';
  }

  @override
  String get addCustomCheck => 'เพิ่มรายการเช็กเอง';

  @override
  String get advanceWarning => 'เตือนล่วงหน้า';

  @override
  String get advanceWarningHelper =>
      'จุดที่เริ่มขึ้นว่า \"ใกล้ถึงกำหนด\" เว้นว่างไว้เพื่อใช้ค่าเริ่มต้น';

  @override
  String get allGoodNothingDue => 'เรียบร้อยดี ไม่มีอะไรถึงกำหนด';

  @override
  String allGoodUntil(String date) {
    return 'เรียบร้อยดีจนถึง ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'ที่ $km';
  }

  @override
  String get bundleBrakeService => 'เซอร์วิสเบรก';

  @override
  String get bundleChainCare => 'ดูแลโซ่';

  @override
  String get bundleGeneralService => 'เซอร์วิสทั่วไป';

  @override
  String get bundleOilChange => 'เปลี่ยนน้ำมันเครื่อง';

  @override
  String get checkNotTracked =>
      'ยังไม่ได้ติดตาม เปิดใน \"ปรับแต่งรายการเช็ก\" เพื่อรับการเตือน';

  @override
  String comingUpNextDays(int days) {
    return 'กำลังจะถึง · ใน $days วัน';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'ต่อ $unit รวมทุกอย่าง';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'ครั้งแรก $first → ล่าสุด $latest · เฉลี่ย $avg';
  }

  @override
  String get countingFromBaseline => 'นับจาก: ';

  @override
  String get customCheckName => 'ชื่อรายการเช็ก';

  @override
  String get customChecksSection => 'รายการเช็กของคุณเอง';

  @override
  String daysShort(int days) {
    return '$days วัน';
  }

  @override
  String get daysUnit => 'วัน';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'ทั้ง $count รายการที่บันทึกในการเข้าเซอร์วิสครั้งนี้จะถูกลบทั้งที่นี่และบนคลาวด์',
      one: 'รายการที่บันทึกไว้จะถูกลบทั้งที่นี่และบนคลาวด์',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'ลบการเข้าเซอร์วิสนี้ไหม';

  @override
  String get doneIt => 'ทำแล้ว';

  @override
  String dueInDays(int days) {
    return 'ในอีก ~$days วัน';
  }

  @override
  String get dueOverdue => 'เลยกำหนด';

  @override
  String get dueToday => 'ครบกำหนดวันนี้';

  @override
  String get dueTomorrow => 'พรุ่งนี้';

  @override
  String get editInterval => 'แก้ไขรอบ';

  @override
  String get editVisitTitle => 'แก้ไขการเข้าเซอร์วิส';

  @override
  String everyNDays(int days) {
    return 'ทุก $days วัน';
  }

  @override
  String get exportFailed => 'สร้างประวัติเซอร์วิสไม่ได้ ลองอีกครั้ง';

  @override
  String get exportNothingYet =>
      'บันทึกเซอร์วิสก่อน ตอนนี้ยังไม่มีอะไรให้ส่งออก';

  @override
  String get exportServiceRecord => 'ส่งออกประวัติเซอร์วิส';

  @override
  String get exportServiceRecordSubtitle =>
      'PDF รวมการเข้าเซอร์วิสและใบเสร็จทุกครั้ง สำหรับคนซื้อต่อหรือช่างของคุณ';

  @override
  String freeServiceN(int n) {
    return 'เช็กระยะฟรีครั้งที่ $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เช็กระยะฟรี $count ครั้งในประกัน:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'แกลเลอรี';

  @override
  String groupAllGood(int count) {
    return 'เรียบร้อยดี · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'กำลังจะถึง · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'ต้องดูแล · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'ควรเช็ก · $count';
  }

  @override
  String get intervalDaysLabel => 'หรือทุก (วัน)';

  @override
  String get intervalNeedKmOrDays => 'ใส่ระยะทาง จำนวนวัน หรือทั้งสองอย่าง';

  @override
  String get intervalSection => 'รอบ';

  @override
  String get intervalSourceTemplate => 'จากตารางของรถคุณ';

  @override
  String get intervalSourceUser => 'คุณตั้งเอง';

  @override
  String get intervalWhicheverFirst => 'ครบกำหนดเมื่ออย่างใดอย่างหนึ่งถึงก่อน';

  @override
  String get itemHistory => 'ประวัติ';

  @override
  String lastServiceLine(String details) {
    return 'ล่าสุด: $details';
  }

  @override
  String get lastServicedLabel => 'ทำล่าสุด: ';

  @override
  String limitsByDate(String date) {
    return 'ภายใน $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km หรือ $date แล้วแต่อะไรถึงก่อน';
  }

  @override
  String get logItNow => 'บันทึกเลย';

  @override
  String get logVisitTitle => 'บันทึกการเข้าเซอร์วิส';

  @override
  String get maintAdaptSubtitle =>
      'ร่นรอบให้สั้นลงเมื่อเจอรถติด เบรกกะทันหัน และถนนขรุขระ';

  @override
  String get maintAdaptTitle => 'ปรับตามการขี่ของฉัน';

  @override
  String maintAlertDueSoon(String item) {
    return '$itemใกล้ถึงกำหนด';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$itemเลยกำหนดแล้ว';
  }

  @override
  String get maintDueToday => 'ครบกำหนดวันนี้';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เหลือ $days วัน',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'เหลือ $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'เหลือ $km หรือ $days วัน แล้วแต่อะไรถึงก่อน';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'ครบกำหนดเมื่อ $days วันก่อน',
      one: 'ครบกำหนดเมื่อวาน',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'เกินมา $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'เตือนเมื่อมีรายการถึงกำหนด และก่อนเอกสารหมดอายุ';

  @override
  String get maintRemindersTitle => 'เตือนการบำรุงรักษา';

  @override
  String get maintScheduleNotSet => 'ยังไม่ได้ตั้ง แตะเพื่อเลือกตารางของรถคุณ';

  @override
  String get maintScheduleTitle => 'ตารางและสภาพการขี่';

  @override
  String get maintUnknownStatus => 'ยังไม่ทราบ ใส่วันที่ทำล่าสุด';

  @override
  String get markFixed => 'แก้แล้ว';

  @override
  String get moneyTitle => 'ค่าใช้จ่ายในการขี่';

  @override
  String nextDueLine(String item, String when) {
    return 'ถัดไป: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'รายการต่อไป: $item';
  }

  @override
  String get notSure => 'ไม่แน่ใจ';

  @override
  String get notifChannelMaintenance => 'บำรุงรักษา';

  @override
  String get notifChannelMaintenanceDesc => 'เตือนเซอร์วิสและเอกสารหมดอายุ';

  @override
  String get odometerAtThatTime => 'เลขไมล์ตอนนั้น';

  @override
  String get oilBrandLabel => 'น้ำมันเครื่องที่ใช้';

  @override
  String get oilDetails => 'น้ำมันเครื่อง';

  @override
  String get oilGradeFull => 'สังเคราะห์แท้';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'เปลี่ยนทุก $km $unit หรือ $days วันโดยประมาณ';
  }

  @override
  String get oilGradeMineral => 'น้ำมันแร่';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'ตั้งเปลี่ยนน้ำมันเครื่องครั้งถัดไปที่ $km $unit หรือ $days วัน';
  }

  @override
  String get oilGradeSemi => 'กึ่งสังเคราะห์';

  @override
  String get oneOffJob => 'อย่างอื่น (ครั้งเดียว)';

  @override
  String get orJoiner => ' หรือ ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$docหมดอายุแล้ว';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$docจะหมดอายุในอีก $days วัน';
  }

  @override
  String get paperworkDrivingLicence => 'ใบขับขี่';

  @override
  String get paperworkEmpty =>
      'เพิ่มป้ายภาษีรถ ประกัน และเอกสารอื่น ๆ เพื่อรับการเตือนก่อนหมดอายุ';

  @override
  String get paperworkEmptyAbroad =>
      'เพิ่มป้ายภาษีรถ ประกัน และเอกสารอื่น ๆ เพื่อรับการเตือนก่อนหมดอายุ';

  @override
  String paperworkExpiredOn(String date) {
    return 'หมดอายุเมื่อ $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'หมดอายุ $date · เหลือ $days วัน';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'หมดอายุ $date';
  }

  @override
  String get paperworkFitness => 'ใบตรวจสภาพรถ';

  @override
  String get paperworkInspection => 'ใบตรวจสภาพรถ';

  @override
  String get paperworkInsurance => 'ประกัน';

  @override
  String get paperworkPickExpiry => 'เลือกวันหมดอายุ';

  @override
  String get paperworkRegistration => 'ทะเบียนรถ';

  @override
  String get paperworkRoadTax => 'ป้ายภาษีรถ';

  @override
  String get paperworkTaxToken => 'ป้ายภาษีรถ';

  @override
  String get paperworkTitle => 'เอกสารรถ';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'เซอร์วิส $maint + น้ำมัน $fuel';
  }

  @override
  String get pickDateOptional => 'วันที่ (ไม่บังคับ)';

  @override
  String get precheckAllGood => 'เรียบร้อยดี';

  @override
  String get precheckChain => 'โซ่';

  @override
  String get precheckChainHint =>
      'หย่อนประมาณ 2–3 ซม. หล่อลื่นแล้ว ไม่มีจุดฝืด';

  @override
  String get precheckControls => 'ชุดควบคุม';

  @override
  String get precheckControlsHint =>
      'เบรก คลัตช์ คันเร่ง และสายต่าง ๆ ทำงานลื่นดี';

  @override
  String get precheckInstructions =>
      'เดินดูรอบรถแล้วแตะสิ่งที่ผิดปกติ ใช้เวลาประมาณ 30 วินาที';

  @override
  String precheckIssueFlagged(String date) {
    return 'พบตอนเช็กด่วน · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เช็กล่าสุด $days วันก่อน',
      one: 'เช็กล่าสุดเมื่อวาน',
      zero: 'เช็กแล้ววันนี้',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'ไฟ';

  @override
  String get precheckLightsHint => 'ไฟหน้า ไฟท้าย ไฟเบรก ไฟเลี้ยว แตร';

  @override
  String get precheckNeedsWork => 'ต้องดูแล';

  @override
  String get precheckNever => 'เดินดูรอบรถ 30 วินาที สัปดาห์ละครั้ง';

  @override
  String get precheckOil => 'น้ำมันเครื่องและของเหลว';

  @override
  String get precheckOilHint =>
      'ระดับน้ำมันเครื่องในช่องดู ไม่มีรอยรั่ว น้ำมันเบรกเหนือขีด MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึก $count ปัญหา',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'ขาตั้ง';

  @override
  String get precheckStandsHint => 'ขาตั้งข้างและขาตั้งคู่ดีดกลับดี';

  @override
  String get precheckTires => 'ยางและล้อ';

  @override
  String get precheckTiresHint => 'ลมยาง ดอกยาง ไม่มีรอยบาดหรือบวม';

  @override
  String get precheckTitle => 'เช็กด่วน';

  @override
  String projectedDue(String date, String when) {
    return 'คาดว่า: $date ($when)';
  }

  @override
  String get quickPicks => 'เลือกด่วน';

  @override
  String get receiptLabel => 'ใบเสร็จ';

  @override
  String get receiptPickFailed => 'เพิ่มรูปนั้นไม่ได้';

  @override
  String get remindMeLater => 'เตือนทีหลัง';

  @override
  String get removeCheck => 'เอารายการเช็กออก';

  @override
  String get ridingProfileNormal => 'ถนนลาดยางเป็นหลัก';

  @override
  String get ridingProfileNormalHelper => 'ขี่ในเมืองและทางหลวงที่ถนนดี';

  @override
  String get ridingProfileSevere => 'ถนนฝุ่น เปียก หรือพัง';

  @override
  String get ridingProfileSevereHelper =>
      'ฝุ่นก่อสร้าง ถนนน้ำขัง ทางลูกรัง กรองอากาศและโซ่จะถึงกำหนดเร็วขึ้น';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เหลือ $days วัน',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'เหลือ $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'เหลือ $km หรือ $days วัน';
  }

  @override
  String rowOverBy(String km) {
    return 'เกิน $km';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'เกิน $days วัน',
      zero: 'ครบกำหนดวันนี้',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'บันทึกการเข้าเซอร์วิส · $count รายการ';
  }

  @override
  String get scheduleApproximate => 'โดยประมาณ';

  @override
  String get scheduleVerified => 'จากคู่มือ';

  @override
  String get serviceRecordColCost => 'ค่าใช้จ่าย';

  @override
  String get serviceRecordColDate => 'วันที่';

  @override
  String get serviceRecordColOdometer => 'เลขไมล์';

  @override
  String get serviceRecordColShop => 'อู่';

  @override
  String get serviceRecordColWork => 'งานที่ทำ';

  @override
  String get serviceRecordFooter =>
      'สร้างด้วย ThrottleIQ จากบันทึกของเจ้าของรถเอง';

  @override
  String serviceRecordGenerated(String date) {
    return 'สร้างเมื่อ $date';
  }

  @override
  String get serviceRecordTitle => 'ประวัติเซอร์วิส';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เข้าเซอร์วิส $count ครั้ง',
    );
    return '$_temp0 · รวม $total';
  }

  @override
  String get serviceVisit => 'เข้าเซอร์วิส';

  @override
  String get setLastDone => 'ใส่ครั้งล่าสุด';

  @override
  String get setLastDoneHelper => 'ประมาณเอาก็ได้ เป็นแค่จุดเริ่มนับถอยหลัง';

  @override
  String setLastDoneTitle(String item) {
    return 'ทำ$itemล่าสุดเมื่อไร';
  }

  @override
  String get setupCardBody =>
      'เลือกตารางของรถคุณ แล้วบอกว่าเปลี่ยนน้ำมันเครื่องล่าสุดเมื่อไร วันครบกำหนดทั้งหมดก็จะตรงกับรถจริง';

  @override
  String get setupCardTitle => 'ตั้งค่าการบำรุงรักษา';

  @override
  String get setupLastOilQuestion => 'เปลี่ยนน้ำมันเครื่องล่าสุดเมื่อไร';

  @override
  String get setupOilLabel => 'น้ำมันเครื่อง';

  @override
  String get setupOilUnknown => 'ไม่รู้';

  @override
  String get setupOthersSame => 'รายการอื่นทั้งหมดก็ทำในครั้งนั้นด้วย';

  @override
  String get setupResetIntervals => 'ใช้รอบของตารางนี้กับทุกรายการเช็ก';

  @override
  String get setupResetIntervalsHelper =>
      'แทนที่รอบที่คุณแก้ไว้ ถ้าปิดจะเก็บค่าที่แก้ไว้';

  @override
  String get setupRoadsLabel => 'ถนนที่คุณขี่';

  @override
  String get setupSave => 'บันทึกและแสดงการบำรุงรักษา';

  @override
  String get setupScheduleLabel => 'ตารางเซอร์วิส';

  @override
  String get setupTelemetryNote =>
      'ระบบวัดการจราจรและการเบรกจากทริปของคุณ ปิดได้ในการตั้งค่า';

  @override
  String get setupTitle => 'ตั้งค่าการบำรุงรักษา';

  @override
  String get shopKindAuthorized => 'ศูนย์บริการ';

  @override
  String get shopKindLocal => 'ช่างแถวบ้าน';

  @override
  String get shopKindSelf => 'ทำเอง';

  @override
  String get shopNameHint => 'เช่น สมชายยนต์ ศูนย์ลาดพร้าว';

  @override
  String get shopNameLabel => 'ที่ไหน';

  @override
  String get showAllItems => 'แสดงทุกรายการ';

  @override
  String showMoreVisits(int count) {
    return 'แสดงอีก $count';
  }

  @override
  String get showTrackedOnly => 'แสดงเฉพาะที่ติดตาม';

  @override
  String snoozedFor(int days) {
    return 'ได้เลย จะเตือนอีกครั้งใน $days วัน';
  }

  @override
  String get spendOil => 'น้ำมันเครื่องและกรอง';

  @override
  String get spendParts => 'อะไหล่และงานอื่น ๆ';

  @override
  String get spendVisits => 'ค่าเซอร์วิส (ไม่แยกรายการ)';

  @override
  String get spentLast12Months => 'ค่าใช้จ่ายใน 12 เดือนที่ผ่านมา';

  @override
  String get statusUnknown => 'ไม่ทราบ';

  @override
  String get today => 'วันนี้';

  @override
  String get undo => 'เลิกทำ';

  @override
  String get upNext => 'รายการต่อไป';

  @override
  String get visitDetails => 'รายละเอียดการเข้าเซอร์วิส';

  @override
  String get visitPickSomething => 'ติ๊กสิ่งที่ทำอย่างน้อยหนึ่งอย่าง';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'บันทึกแล้ว $count รายการ',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'ยอดบิลรวม (ไม่บังคับ)';

  @override
  String get visitUpdated => 'อัปเดตการเข้าเซอร์วิสแล้ว';

  @override
  String get warnDaysBefore => 'กี่วันก่อน';

  @override
  String warnKmBefore(String unit) {
    return 'กี่ $unit ก่อน';
  }

  @override
  String get whatWasDone => 'ทำอะไรไปบ้าง';

  @override
  String get odometerPhotoHelper => 'พิมพ์เลขไมล์ที่เห็นในรูปของคุณ';

  @override
  String get forumPulse => 'ความเคลื่อนไหว';

  @override
  String get forumHubs => 'ศูนย์รวม';

  @override
  String get pulseFilterAll => 'ทั้งหมด';

  @override
  String get pulseFilterMyBikes => 'รถของฉัน';

  @override
  String get pulseFilterHelp => 'ถามและวิธีแก้';

  @override
  String get pulseFilterDiy => 'คู่มือ DIY';

  @override
  String get pulseFilterMostVoted => 'โหวตมากสุด';

  @override
  String get pulseFilterSaved => 'ที่บันทึกไว้';

  @override
  String get pulseEmptyTitle => 'ตรงนี้ยังเงียบอยู่';

  @override
  String get pulseEmptyBody =>
      'ติดตามศูนย์รวมสักสองสามแห่ง หรือเพิ่มรถในโรงรถ แล้วกระทู้ล่าสุดจะมาแสดงที่นี่';

  @override
  String get pulseExploreHubs => 'สำรวจศูนย์รวม';

  @override
  String get pulseNoPostsYet => 'ศูนย์รวมของคุณยังไม่มีกระทู้ มาเริ่มกันเลย!';

  @override
  String get pulseNoMatches => 'ยังไม่มีโพสต์ที่ตรงกับตัวกรองนี้';

  @override
  String get pulseNoSaved => 'แตะที่คั่นบนโพสต์ไหนก็ได้เพื่อบันทึกไว้ที่นี่';

  @override
  String get savePost => 'บันทึกโพสต์';

  @override
  String get unsavePost => 'เอาออกจากที่บันทึกไว้';

  @override
  String get searchForumsHint => 'ค้นหาฟอรัม ยี่ห้อ ไบค์เกอร์';

  @override
  String get startDiscussion => 'เปิดกระทู้';

  @override
  String get createRiderClub => 'สร้างคลับ';

  @override
  String get yourGarageHubs => 'โรงรถของคุณ';

  @override
  String get garageHubEmpty =>
      'เพิ่มรถในโรงรถเพื่อเข้ากระทู้แก้ปัญหาและจูนรถเฉพาะเจ้าของรุ่นนั้น';

  @override
  String get openGarage => 'เปิดโรงรถ';

  @override
  String get askOwners => 'ถามคนใช้จริง';

  @override
  String get browseModelBoard => 'ดูบอร์ด';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count กระทู้',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'โซนแต่ละยี่ห้อ';

  @override
  String get openPaddock => 'เข้าโซน';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คน',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'บอร์ดตามหัวข้อ';

  @override
  String get communityClubs => 'คลับไบค์เกอร์';

  @override
  String get clubMaintainerBadge => 'ผู้ดูแล';

  @override
  String get boardWrenchBench => 'มุมช่าง';

  @override
  String get boardWrenchBenchBlurb => 'บำรุงรักษา เซอร์วิส ซ่อมเอง';

  @override
  String get boardSparkPlug => 'มุมหัวเทียน';

  @override
  String get boardSparkPlugBlurb => 'ระบบไฟ แบตเตอรี่ จูน ECU';

  @override
  String get boardApexLab => 'แล็บเข้าโค้ง';

  @override
  String get boardApexLabBlurb => 'ทักษะการขี่ แทร็กเดย์ การเข้าโค้ง';

  @override
  String get boardTwoStroke => 'ควันสองจังหวะ';

  @override
  String get boardTwoStrokeBlurb => 'รถสองจังหวะคลาสสิก คาร์บู น้ำมันผสม';

  @override
  String get boardEngineRebuild => 'ผ่าเครื่อง';

  @override
  String get boardEngineRebuildBlurb => 'ท่อนบน ท่อนล่าง งานกลึง';

  @override
  String get boardOilReviews => 'รีวิวน้ำมันเครื่อง';

  @override
  String get boardOilReviewsBlurb => 'น้ำมันเครื่อง เกรด ระยะเปลี่ยน';

  @override
  String get boardDirtTrails => 'ทางดินและเทรล';

  @override
  String get boardDirtTrailsBlurb => 'รถออฟโรดและการขี่เทรล';

  @override
  String get boardMileageLab => 'แล็บประหยัดน้ำมัน';

  @override
  String get boardMileageLabBlurb => 'เคล็ดลับประหยัดน้ำมันและตัวเลขจริง';

  @override
  String openBrandForumNamed(String brand) {
    return 'เปิดฟอรัมยี่ห้อ \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'ประเภทโพสต์';

  @override
  String get forumPostTypeTroubleshoot => 'แก้ปัญหา';

  @override
  String get forumPostTypeDiyGuide => 'คู่มือ DIY';

  @override
  String get forumPostTypeGearReview => 'รีวิวอุปกรณ์';

  @override
  String get forumPostTypeGeneral => 'ทั่วไป';

  @override
  String get forumTagSolved => 'แก้ได้แล้ว';

  @override
  String get forumTagHelpNeeded => 'ขอความช่วยเหลือ';

  @override
  String get forumTagGuide => 'คู่มือ';

  @override
  String get forumTagGear => 'อุปกรณ์';

  @override
  String get forumAttachMyBike => 'แสดงรถของฉันในโพสต์นี้';

  @override
  String get forumNoBikeToAttach => 'เพิ่มรถในโรงรถเพื่อแสดงในโพสต์ของคุณ';

  @override
  String get forumAttachmentRide => 'สรุปทริป';

  @override
  String get forumAttachmentMaintenance => 'บันทึกการบำรุงรักษา';

  @override
  String get forumRemoveAttachment => 'เอาไฟล์แนบออก';

  @override
  String attachmentSharedFrom(String name) {
    return 'แชร์จากบันทึกของ $name เอง';
  }

  @override
  String get forumAcceptedSolution => 'คำตอบที่แก้ได้';

  @override
  String get forumAcceptSolution => 'เลือกเป็นคำตอบที่แก้ได้';

  @override
  String get forumUnacceptSolution => 'ยกเลิกคำตอบที่แก้ได้';

  @override
  String get forumMarkSolved => 'แก้ได้แล้ว';

  @override
  String get forumReopen => 'เปิดอีกครั้ง';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'อัปเดตคำตอบไม่ได้: $e';
  }

  @override
  String get shareToForum => 'แชร์ไปที่ฟอรัม';

  @override
  String rideAttachmentTitle(String date) {
    return 'ทริปวันที่ $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'เพิ่มรูป ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count โพสต์',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'อัปโหลดรูปไม่ได้: $e';
  }

  @override
  String get chatTyping => 'กำลังพิมพ์…';

  @override
  String get signOutFailed => 'ออกจากระบบไม่ได้ ลองอีกครั้ง';

  @override
  String get deleteAccountFailed => 'ลบบัญชีของคุณไม่ได้ ลองอีกครั้ง';

  @override
  String get deleteAccountOffline =>
      'ไม่มีการเชื่อมต่อ เช็กอินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String get updateRequiredTitle => 'ต้องอัปเดตแอป';

  @override
  String get updateRequiredBody =>
      'ThrottleIQ เวอร์ชันนี้ใช้กับเซิร์ฟเวอร์ไม่ได้แล้ว ติดตั้งเวอร์ชันล่าสุดเพื่อใช้แอปต่อ';

  @override
  String get updateRequiredAction => 'โหลดเวอร์ชันล่าสุด';

  @override
  String get updateRequiredPlayAction => 'อัปเดตบน Google Play';

  @override
  String get updateRequiredExportRides => 'ส่งออกทริปของฉัน';

  @override
  String get updateRequiredNoRidesToExport => 'ไม่มีทริปในโทรศัพท์นี้ให้ส่งออก';

  @override
  String get sideloadBlockedTitle => 'ติดตั้ง ThrottleIQ จาก Google Play';

  @override
  String get sideloadBlockedBody =>
      'ThrottleIQ ชุดนี้ไม่ได้ติดตั้งจาก Google Play (เช่น เป็น APK ที่คุณดาวน์โหลดหรือสร้างเอง) จึงเชื่อมต่อเซิร์ฟเวอร์ไม่ได้ ติดตั้งจาก Google Play หรือลองดูในโหมดเดโม';

  @override
  String get sideloadBlockedPlayAction => 'เปิด Play Store';

  @override
  String get sideloadBlockedTesting =>
      'เครื่องของคุณใช้ Google Play ไม่ได้ใช่ไหม ส่งข้อความหาเราทาง WhatsApp (01327045005) เพื่อขอความช่วยเหลือ';

  @override
  String get sideloadBlockedWhatsAppAction => 'ส่งข้อความทาง WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'ลองโหมดเดโม';

  @override
  String get reauthRequiredTitle => 'ยืนยันว่าเป็นคุณ';

  @override
  String get reauthRequiredBody =>
      'เพื่อความปลอดภัย ยืนยันรหัสผ่านก่อนลบบัญชีของคุณ';

  @override
  String get reauthWrongPassword => 'รหัสผ่านนั้นไม่ถูกต้อง';

  @override
  String get reauthFailed => 'ยืนยันตัวตนของคุณไม่ได้ บัญชียังไม่ถูกลบ';

  @override
  String get navGarageLabel => 'โรงรถ';

  @override
  String get archiveAlsoDelete => 'ลบสิ่งเหล่านี้ด้วย (ไม่บังคับ):';

  @override
  String get archiveOptSharedRides => 'ทริปที่แชร์';

  @override
  String get archiveOptSharedRidesHint => 'เอาทริปของรถคันนี้ออกจากฟีดชุมชน';

  @override
  String get archiveOptMiles => 'ระยะทางที่คำนวณไว้';

  @override
  String get archiveOptMilesHint =>
      'รีเซ็ตระยะทางและจำนวนทริปของรถคันนี้ ทริปยังอยู่ในประวัติของคุณ';

  @override
  String get archiveOptServiceLogs => 'บันทึกเซอร์วิส';

  @override
  String get archiveOptServiceLogsHint => 'ลบประวัติการบำรุงรักษาของรถคันนี้';

  @override
  String get archiveOptPhotos => 'รูปภาพ';

  @override
  String get archiveOptPhotosHint => 'ลบรูปรถและใบเสร็จเซอร์วิส';

  @override
  String get archiveBikeConfirm => 'เก็บรถเข้าคลัง';

  @override
  String get bikeArchivedTitle => 'เก็บรถเข้าคลังแล้ว';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike อยู่ในคลังแล้ว ในวันที่ $date (อีกสามเดือนนับจากนี้) รถพร้อมทริปและบันทึกทั้งหมดของรถจะถูกลบถาวร ก่อนถึงวันนั้นคุณนำออกจากคลัง ดาวน์โหลดสำเนาข้อมูล หรือลบเลยก็ได้';
  }

  @override
  String get downloadLocalCopy => 'ดาวน์โหลดสำเนาลงเครื่อง';

  @override
  String get deleteNowAction => 'ลบเลย';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days วัน',
      zero: 'ไม่ถึงหนึ่งวัน',
    );
    return 'จะถูกลบในอีก $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'ส่งออกไม่ได้: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'เอาทริปที่แชร์ออกไม่ได้ จึงยังไม่ได้เก็บรถเข้าคลัง เช็กการเชื่อมต่อแล้วลองอีกครั้ง';

  @override
  String get badgeHowToEarn => 'วิธีได้มา';

  @override
  String badgeEarnedOn(String date) {
    return 'ได้เมื่อ $date';
  }

  @override
  String get badgeEarnedStatus => 'ได้แล้ว';

  @override
  String get badgeLockedStatus => 'ยังไม่ปลดล็อก';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'ขาดอีก $remaining $unit';
  }

  @override
  String get badgeShareAction => 'แชร์';

  @override
  String badgeShareText(String badge) {
    return 'ฉันได้เหรียญ $badge บน ThrottleIQ';
  }

  @override
  String get badgeViewDetails => 'แตะเพื่อดูรายละเอียด';

  @override
  String tourStepCounter(int current, int total) {
    return 'ขั้นที่ $current จาก $total';
  }

  @override
  String get tourBack => 'กลับ';

  @override
  String get tourNext => 'ถัดไป';

  @override
  String get tourFinish => 'เริ่มขี่';

  @override
  String get tourShowMeLive => 'พาไปดูหน้าจอจริง';

  @override
  String get tourRecordTitle => 'พร้อมแล้ว ไปกันเลย';

  @override
  String get tourRecordSubtitle =>
      'แท็บ \"บันทึกทริป\" คือจุดเริ่มต้น เลือกรถ เลือกว่าจะขี่แบบไหน แล้วไปเลย';

  @override
  String get tourRecordBikeTitle => 'รถที่ใช้อยู่';

  @override
  String get tourRecordBikeBody =>
      'การ์ดรถด้านบนคือคันที่จะนับทริปนี้ แตะเพื่อสลับรถ';

  @override
  String get tourRecordModeTitle => 'เดี่ยวหรือกลุ่ม';

  @override
  String get tourRecordModeBody =>
      'ขี่คนเดียว หรือเริ่มทริปกลุ่มแล้วชวนเพื่อนหรือแชร์โค้ดเข้าร่วม';

  @override
  String get tourRecordStartTitle => 'กดค้างเพื่อเริ่ม';

  @override
  String get tourRecordStartBody =>
      'กดวงแหวนเริ่มค้างไว้ เผลอแตะโดนก็ไม่เริ่มทริป';

  @override
  String get tourCockpitTitle => 'หน้าปัดสดของคุณ';

  @override
  String get tourCockpitSubtitle =>
      'พอเริ่มทริป หน้าจอจะเปลี่ยนเป็นหน้าปัดที่เหลือบมองแล้วอ่านได้ทันที';

  @override
  String get tourCockpitLocation => 'บันทึกทริป › เริ่มทริป';

  @override
  String get tourCockpitGaugesTitle => 'เห็นความเร็วในแวบเดียว';

  @override
  String get tourCockpitGaugesBody =>
      'ความเร็วสด ระยะทาง และความเร็วเฉลี่ยตัวใหญ่ อ่านได้จากที่ยึดโทรศัพท์บนแฮนด์ พัก ไปต่อ หรือจบทริปได้ทุกเมื่อ';

  @override
  String get tourCockpitShareTitle => 'แชร์ตำแหน่งสดของคุณ';

  @override
  String get tourCockpitShareBody =>
      'ส่งลิงก์สดให้ครอบครัวติดตามทริปของคุณได้ ลิงก์จะหยุดเมื่อจบทริป';

  @override
  String get tourCockpitSafetyTitle => 'การเตือนระหว่างขี่';

  @override
  String get tourCockpitSafetyBody =>
      'เตือนเมื่อความเร็วเกิน เบรกกะทันหัน และเหนื่อยล้า ตอนนี้ ThrottleIQ ยังตรวจจับอุบัติเหตุหรือติดต่อใครแทนคุณไม่ได้';

  @override
  String get tourAutoTitle => 'ติดตามอัตโนมัติ';

  @override
  String get tourAutoSubtitle =>
      'ลืมกดเริ่มใช่ไหม ThrottleIQ ตรวจพบทริปและบันทึกให้คุณได้';

  @override
  String get tourAutoLocation => 'โรงรถ › ตั้งค่า';

  @override
  String get tourAutoDetectTitle => 'เปิดครั้งเดียวพอ';

  @override
  String get tourAutoDetectBody =>
      'เปิด \"ตรวจจับทริปอัตโนมัติ\" ในการตั้งค่า แล้วการบันทึกจะเริ่มเองเมื่อคุณขี่ออกไป';

  @override
  String get tourAutoFilterTitle => 'ข้ามการเดินทางสั้น ๆ';

  @override
  String get tourAutoFilterBody =>
      'การเดินและการเดินทางที่สั้นมากจะถูกข้าม แต่การนั่งรถเมล์หรือรถยนต์อาจยังถูกบันทึก ลบทริปนั้น แล้วระยะทางจะถูกหักออกจากรถของคุณ';

  @override
  String get tourAutoHistoryTitle => 'ตรวจดูทริปที่ตรวจพบ';

  @override
  String get tourAutoHistoryBody =>
      'ทริปที่ตรวจพบจะอยู่ในรายการทริปของคุณ เปิดเพื่อตรวจดูหรือลบได้';

  @override
  String get tourRidesTitle => 'การขี่ของคุณเป็นตัวเลข';

  @override
  String get tourRidesSubtitle =>
      'แท็บ \"ทริป\" เปลี่ยนทุกทริปเป็นแนวโน้ม คะแนน และเหรียญ';

  @override
  String get tourRidesScoreTitle => 'คะแนนและแรงก์';

  @override
  String get tourRidesScoreBody =>
      'คะแนนบอกว่าคุณขี่นุ่มนวลแค่ไหน ส่วนแรงก์เพิ่มขึ้นตามระยะทางที่ขี่';

  @override
  String get tourRidesChartsTitle => 'กราฟแนวโน้ม';

  @override
  String get tourRidesChartsBody =>
      'เปิดแท็บ \"วิเคราะห์\" เพื่อดูระยะทางและความเร็วตามช่วงเวลา ใน \"ประวัติ\" เปิด \"ทริปทั้งหมด\" เพื่อเรียงลำดับและดูสรุปของแต่ละทริป';

  @override
  String get tourRidesBadgesTitle => 'เหรียญ';

  @override
  String get tourRidesBadgesBody =>
      'แตะรูปของคุณข้าง \"การเดินทางของคุณ\" เพื่อเปิดโปรไฟล์ เหรียญของคุณอยู่ที่นั่น แตะเหรียญเพื่อดูวิธีปลดล็อก';

  @override
  String get tourGarageTitle => 'โรงรถของคุณ';

  @override
  String get tourGarageSubtitle =>
      'รถทุกคันของคุณ แต่ละคันมีทริป ระยะทาง และประวัติเซอร์วิสของตัวเอง';

  @override
  String get tourGarageActiveTitle => 'ตั้งคันที่ใช้';

  @override
  String get tourGarageActiveBody =>
      'ทริปและกิโลเมตรใหม่จะนับเข้ารถที่ใช้อยู่ สลับได้ทุกเมื่อ';

  @override
  String get tourGarageDetailTitle => 'หน้าของรถคุณ';

  @override
  String get tourGarageDetailBody =>
      'แตะรถเพื่อเปิดหน้าบำรุงรักษา มีรายการเช็ก น้ำมัน และทริป แก้ไขรูปและสเปกได้จากเมนู ⋮';

  @override
  String get tourGarageArchiveTitle => 'เก็บรถเก่าเข้าคลัง';

  @override
  String get tourGarageArchiveBody =>
      'ขายรถแล้วใช่ไหม เก็บเข้าคลังได้เลย รถจะอยู่ใน \"รถในคลัง\" 90 วัน และนำออกจากคลังได้จนถึงตอนนั้น';

  @override
  String get tourMaintenanceTitle => 'บำรุงรักษาตามกำหนด';

  @override
  String get tourMaintenanceSubtitle => 'เตือนเซอร์วิสตามกิโลเมตรที่คุณขี่จริง';

  @override
  String get tourMaintenanceLocation => 'โรงรถ › บำรุงรักษา';

  @override
  String get tourMaintenanceDueTitle => 'เห็นทันทีว่าอะไรถึงกำหนด';

  @override
  String get tourMaintenanceDueBody =>
      'น้ำมันเครื่อง โซ่ เบรก และอื่น ๆ แต่ละรายการมีตัวนับถอยหลังแยกสีจนถึงเซอร์วิสครั้งถัดไป';

  @override
  String get tourMaintenanceOdoTitle => 'ซิงก์เลขไมล์';

  @override
  String get tourMaintenanceOdoBody =>
      'ใส่เลขไมล์จริงของรถเป็นระยะ เพื่อให้ตัวนับถอยหลังทุกตัวแม่นยำ';

  @override
  String get tourMaintenanceLogTitle => 'บันทึกเซอร์วิส';

  @override
  String get tourMaintenanceLogBody =>
      'บันทึกสิ่งที่ทำ แล้วตัวนับถอยหลังจะเริ่มใหม่';

  @override
  String get tourPlacesTitle => 'สถานที่ของไบค์เกอร์';

  @override
  String get tourPlacesSubtitle =>
      'ปั๊ม อู่ ร้านอะไหล่ และจุดนัดพบใกล้คุณ ดูบนแผนที่หรือเป็นรายการ';

  @override
  String get tourPlacesMapTitle => 'แผนที่และตัวกรอง';

  @override
  String get tourPlacesMapBody =>
      'กรองตามหมวดหมู่ สลับระหว่างแผนที่กับรายการ และเปิดนำทางไปสถานที่ไหนก็ได้';

  @override
  String get tourPlacesSavedTitle => 'สถานที่ที่บันทึกไว้';

  @override
  String get tourPlacesSavedBody =>
      'แตะ \"ที่บันทึกไว้\" ข้าง \"ทั้งหมด\" เพื่อดูสถานที่ที่คุณคั่นไว้ ใช้ได้ตอนออฟไลน์';

  @override
  String get tourPlacesAddTitle => 'เพิ่มสถานที่';

  @override
  String get tourPlacesAddBody =>
      'รู้จักช่างดี ๆ ไหม เพิ่มไว้เลย และให้คะแนนสถานที่เพื่อช่วยไบค์เกอร์คนอื่น';

  @override
  String get tourSocialTitle => 'ขี่ไปด้วยกัน';

  @override
  String get tourSocialSubtitle =>
      'แชร์ทริป หาเพื่อนไบค์เกอร์ และคุยเรื่องรถ ครบในที่เดียว';

  @override
  String get tourSocialFeedTitle => 'ฟีดทริปและผู้คน';

  @override
  String get tourSocialFeedBody =>
      'ดูทริปที่แชร์ หาไบค์เกอร์ที่น่าติดตาม และส่งข้อความหากันได้โดยตรง';

  @override
  String get tourSocialForumsTitle => 'ฟอรัม';

  @override
  String get tourSocialForumsBody =>
      'ฟอรัมตามรุ่นรถ คุยเรื่องแต่งรถ ปัญหา และนัดเจอ';

  @override
  String get tourSocialGroupTitle => 'ทริปกลุ่ม';

  @override
  String get tourSocialGroupBody =>
      'ขี่เป็นกลุ่มบนแผนที่สด พร้อมกดเพื่อพูดกับทั้งกลุ่ม';

  @override
  String get tourProfileTitle => 'โปรไฟล์ไบค์เกอร์ของคุณ';

  @override
  String get tourProfileSubtitle =>
      'หน้าสาธารณะของคุณ: สถิติ โรงรถ ผู้ติดตาม และคนที่คุณติดตาม';

  @override
  String get tourProfileLocation => 'โรงรถ › ดูโปรไฟล์';

  @override
  String get tourProfileQrTitle => 'ติดตามด้วย QR';

  @override
  String get tourProfileQrBody =>
      'โชว์ QR ให้เพื่อนสแกนครั้งเดียวก็ติดตามคุณได้ หรือสแกนของเขาก็ได้';

  @override
  String get tourProfilePrivacyTitle => 'คุณเลือกว่าใครเห็นอะไร';

  @override
  String get tourProfilePrivacyBody =>
      'ใน \"แก้ไขโปรไฟล์\" กำหนดได้ว่าใครเห็นโปรไฟล์และรถของคุณ';

  @override
  String get tourProfileSafeQrTitle => 'การ์ดการแพทย์ SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'ในการตั้งค่า สร้างการ์ดแบบสแกนได้ที่มีกรุ๊ปเลือดและผู้ติดต่อฉุกเฉินของคุณ สำหรับเจ้าหน้าที่กู้ภัย';

  @override
  String get tourForumsFindTitle => 'หาฟอรัมของรถคุณ';

  @override
  String get tourForumsFindBody =>
      'โพสต์ล่าสุดจะแสดงก่อน เลื่อนลงนิดหน่อยจะเจอฟอรัมของรถคุณ \"ยี่ห้อ\" และบอร์ดตามหัวข้อ หรือค้นหาตามรุ่นรถหรือหัวข้อ';

  @override
  String get tourForumsAskTitle => 'ถามและตอบ';

  @override
  String get tourForumsAskBody =>
      'แตะ \"โพสต์\" เพื่อถามปัญหา หรือแชร์คู่มือ DIY หรือรีวิวอุปกรณ์ คำตอบที่แก้ปัญหาได้จะถูกทำเครื่องหมายไว้';

  @override
  String get tourForumsBikeTitle => 'โชว์รถของคุณ';

  @override
  String get tourForumsBikeBody =>
      'แนบรถหรือบันทึกการบำรุงรักษาในโพสต์ คนอื่นจะได้รู้ว่าคุณขี่รถอะไร';

  @override
  String get tourGarageSubtitleNoTracking =>
      'รถทุกคันของคุณ แต่ละคันมีเลขไมล์และประวัติเซอร์วิสของตัวเอง';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'หน้าบำรุงรักษาจะเปิดที่รถที่ใช้อยู่ สลับได้ทุกเมื่อ';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'แตะรถเพื่อเปิดหน้าบำรุงรักษา มีรายการเช็กและน้ำมัน แก้ไขรูปและสเปกได้จากเมนู ⋮';

  @override
  String get tourProfileSubtitleNoSocial => 'หน้าสาธารณะของคุณ: สถิติและโรงรถ';

  @override
  String get fuelTitle => 'น้ำมัน';

  @override
  String get fuelLogTitle => 'บันทึกน้ำมัน';

  @override
  String get fuelAddTitle => 'บันทึกการเติมน้ำมัน';

  @override
  String get fuelEditTitle => 'แก้ไขการเติมน้ำมัน';

  @override
  String get fuelLitersLabel => 'ลิตร';

  @override
  String get fuelGallonsLabel => 'แกลลอน';

  @override
  String get fuelKmAgoLabel => 'เติมเมื่อกี่ km ก่อน (ไม่บังคับ)';

  @override
  String get fuelMilesAgoLabel => 'เติมเมื่อกี่ไมล์ก่อน (ไม่บังคับ)';

  @override
  String get fuelKmAgoHint =>
      'ลืมบันทึกใช่ไหม ใส่ km ที่ขี่มาหลังเติม แล้วเลขไมล์จะถูกนับย้อนให้';

  @override
  String get fuelMilesAgoHint =>
      'ลืมบันทึกใช่ไหม ใส่จำนวนไมล์ที่ขี่มาหลังเติม แล้วเลขไมล์จะถูกนับย้อนให้';

  @override
  String get unitLitre => 'ล.';

  @override
  String get unitGallon => 'แกลลอน';

  @override
  String get unitKmPerLitre => 'km/L';

  @override
  String get unitMpg => 'mpg';

  @override
  String get unitMi => 'ไมล์';

  @override
  String get unitMph => 'ไมล์/ชม.';

  @override
  String widgetServiceIn(String item, String when) {
    return '$item ในอีก $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item เลยกำหนด $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item ครบกำหนดแล้ว';
  }

  @override
  String get widgetServiceFallback => 'เซอร์วิส';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count วัน',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'ยังไม่มีข้อมูล';

  @override
  String get widgetNoServiceData => 'ยังไม่มีข้อมูลเซอร์วิส';

  @override
  String get widgetNoBike => 'ยังไม่มีรถ';

  @override
  String get widgetNoFuelData => 'ยังไม่มีการเติมน้ำมัน';

  @override
  String widgetStreakDays(int count) {
    return 'ต่อเนื่อง $count วัน';
  }

  @override
  String get fuelTotalCostLabel => 'จ่ายทั้งหมด';

  @override
  String get fuelPricePerLiterLabel => 'ราคาต่อลิตร';

  @override
  String get fuelPriceHint =>
      'ใส่สองในสามช่อง: ลิตร ยอดจ่ายทั้งหมด และราคาต่อลิตร ช่องที่เหลือจะคำนวณให้';

  @override
  String get fuelPriceHintGallons =>
      'ใส่สองในสามช่อง: แกลลอน ยอดจ่ายทั้งหมด และราคาต่อแกลลอน ช่องที่เหลือจะคำนวณให้';

  @override
  String get fuelFullTankLabel => 'เติมเต็มถัง';

  @override
  String fuelFullTankHint(String unit) {
    return 'จำเป็นสำหรับ $unit ปิดถ้าเติมไม่เต็มถัง';
  }

  @override
  String get fuelStationLabel => 'ปั๊ม (ไม่บังคับ)';

  @override
  String get fuelSave => 'บันทึกการเติม';

  @override
  String get fuelSaved => 'บันทึกการเติมน้ำมันแล้ว';

  @override
  String get fuelUpdated => 'อัปเดตการเติมน้ำมันแล้ว';

  @override
  String get fuelSaveFailed => 'บันทึกการเติมน้ำมันไม่ได้ ลองอีกครั้ง';

  @override
  String get fuelDeleteTitle => 'ลบการเติมน้ำมันนี้ไหม';

  @override
  String get fuelDeleteBody =>
      'รายการนี้จะถูกลบออกจากโทรศัพท์นี้และจากข้อมูลสำรองของคุณ';

  @override
  String get fuelDeleted => 'ลบการเติมน้ำมันแล้ว';

  @override
  String get fuelMoneyRequired => 'ใส่ยอดรวมหรือราคาต่อลิตร';

  @override
  String get fuelMoneyRequiredGallons => 'ใส่ยอดรวมหรือราคาต่อแกลลอน';

  @override
  String get fuelOdometerBelowEarlier =>
      'ต่ำกว่าเลขไมล์ของการเติมครั้งก่อนหน้า';

  @override
  String get visitOdometerBelowEarlier =>
      'ต่ำกว่าเลขไมล์ของการเข้าเซอร์วิสครั้งก่อน ถ้าเปลี่ยนเรือนไมล์มาก็ยังบันทึกได้';

  @override
  String get fuelOdometerAboveLater =>
      'สูงกว่าเลขไมล์ของการเติมครั้งหลังจากนี้';

  @override
  String get fuelEmptyTitle => 'ยังไม่ได้บันทึกการเติมน้ำมัน';

  @override
  String fuelEmptyBody(String unit) {
    return 'บันทึกทุกครั้งที่เติม เพื่อดู $unit จริงและค่าน้ำมันของคุณ';
  }

  @override
  String get fuelPartial => 'ไม่เต็มถัง';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit เฉลี่ย';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return '$unit ล่าสุด';
  }

  @override
  String get fuelTotalSpent => 'ค่าน้ำมัน';

  @override
  String get fuelTotalLiters => 'ลิตร';

  @override
  String fuelCostPerKm(String unit) {
    return 'ค่าน้ำมันต่อ $unit';
  }

  @override
  String get fuelAvgPrice => 'ราคาเฉลี่ย/ลิตร';

  @override
  String get fuelAvgPriceGallon => 'ราคาเฉลี่ย/แกลลอน';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เติม $count ครั้ง',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit จะแสดงหลังเติมเต็มถังสองครั้ง';
  }

  @override
  String fuelCardNone(String unit) {
    return 'ยังไม่มีการเติมน้ำมัน บันทึกเพื่อติดตาม $unit';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'เฉลี่ย $efficiency $unit · เติมล่าสุด $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'เติมล่าสุด $date';
  }

  @override
  String get archiveOptFuelLogs => 'บันทึกน้ำมัน';

  @override
  String get archiveOptFuelLogsHint => 'ลบประวัติการเติมน้ำมันของรถคันนี้';

  @override
  String get chartFuelSpend => 'ค่าน้ำมันต่อเดือน';

  @override
  String get chartFuelEfficiency => 'อัตราสิ้นเปลือง';

  @override
  String get chartFuelCostPerKm => 'ค่าน้ำมันต่อ km';

  @override
  String get chartFuelGallons => 'แกลลอนต่อเดือน';

  @override
  String get chartFuelLiters => 'ลิตรต่อเดือน';

  @override
  String get fuelChartEmptyHint => 'บันทึกการเติมน้ำมันเพื่อดูกราฟนี้';

  @override
  String get analyticsColMonth => 'เดือน';

  @override
  String get analyticsColFillUps => 'จำนวนครั้งที่เติม';

  @override
  String get analyticsColDistance => 'ระยะทาง';

  @override
  String insightPeakMonth(String value, String month) {
    return 'ค่าสูงสุดของคุณคือ $value ใน $month';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ช่วงเต็มถังถึงเต็มถัง',
    );
    return 'เฉลี่ย $value จาก $_temp0';
  }

  @override
  String get insightFuelNeedFullFills =>
      'บันทึกการเติมเต็มถังสองครั้งเพื่อวัดค่านี้';

  @override
  String get oemGuideTitle => 'ให้ทริปบันทึกต่อเนื่อง';

  @override
  String oemGuideIntro(String brand) {
    return 'โทรศัพท์ $brand ปิดแอปเบื้องหลังเพื่อประหยัดแบต ทริปจึงอาจถูกตัดกลางทาง ปรับสามการตั้งค่านี้แค่ครั้งเดียว';
  }

  @override
  String get oemGuideStepAutostart =>
      'เปิด \"เริ่มอัตโนมัติ\" (Autostart, Auto-launch หรือ Background start) ให้ ThrottleIQ';

  @override
  String get oemGuideOpenAutostart => 'เปิดการตั้งค่าเริ่มอัตโนมัติ';

  @override
  String get oemGuideStepBattery =>
      'ในข้อมูลแอปของ ThrottleIQ ตั้งแบตเตอรี่เป็น \"ไม่มีข้อจำกัด\" หรือ \"อนุญาตกิจกรรมเบื้องหลัง\"';

  @override
  String get oemGuideStepLock =>
      'ในหน้าแอปล่าสุด ล็อก ThrottleIQ ไว้ (กดค้างหรือดึงการ์ดลง) เวลาล้างแอปจะได้ไม่ถูกปิด';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'วิธีทำทีละขั้นสำหรับโทรศัพท์ $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'ทริปถูกตัดกลางทางบน $brand ใช่ไหม';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'โทรศัพท์ $brand อาจปิด ThrottleIQ กลางทริปเพื่อประหยัดแบต ปรับสามการตั้งค่าก็หยุดปัญหานี้ได้ ใช้เวลาแค่นาทีเดียว';
  }

  @override
  String get oemGuideShowMe => 'ดูวิธีทำ';

  @override
  String get oemGuideStepSleepingApps =>
      'ไปที่ แบตเตอรี่ (การดูแลอุปกรณ์) → ขีดจำกัดการใช้งานพื้นหลัง แล้วเอา ThrottleIQ ออกจากแอปที่พักการทำงานและแอปที่พักการทำงานแบบลึก';

  @override
  String get oemGuideOpenBatterySettings => 'เปิดการตั้งค่าแบตเตอรี่';

  @override
  String get oemGuideSettingsTitle => 'ทริปหยุดบันทึกบ่อยใช่ไหม';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'การตั้งค่าแบตเตอรี่ที่ช่วยให้โทรศัพท์ $brand บันทึกต่อเนื่อง';
  }

  @override
  String get oemGuideIntroGeneric =>
      'โทรศัพท์บางรุ่นปิดแอปเบื้องหลังเพื่อประหยัดแบต ทริปจึงอาจถูกตัดกลางทาง ถ้าเป็นบ่อย ปรับสามการตั้งค่านี้แค่ครั้งเดียว';

  @override
  String get oemGuideMoreHelpGeneric => 'วิธีทำทีละขั้นสำหรับโทรศัพท์รุ่นอื่น';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'การตั้งค่าแบตเตอรี่ที่ช่วยให้โทรศัพท์ของคุณบันทึกต่อเนื่อง';

  @override
  String get yourThrottleIqSection => 'ThrottleIQ ของคุณ';

  @override
  String get yourThrottleIqDescription =>
      'เก็บไว้เฉพาะที่ใช้ ส่วนที่ปิดจะถูกซ่อนและหยุดเก็บข้อมูล ไม่มีอะไรถูกลบ เปิดกลับมาได้ทุกเมื่อ';

  @override
  String get communityFieldLabel => 'ชุมชน';

  @override
  String get communityFullLabel => 'ทั้งหมด';

  @override
  String get communityFullDescription => 'ทริป ไบค์เกอร์ และฟอรัม';

  @override
  String get communityForumsLabel => 'เฉพาะฟอรัม';

  @override
  String get communityForumsDescription => 'ไม่มีฟีดหรือผู้คน';

  @override
  String get communityOffLabel => 'ปิด';

  @override
  String get communityOffDescription => 'ไม่มีชุมชน';

  @override
  String get placesModuleTitle => 'สถานที่และเส้นทาง';

  @override
  String get placesModuleSubtitle => 'ปั๊ม อู่ ด่านตรวจ และเส้นทางที่บันทึกไว้';

  @override
  String get rideTrackingModuleTitle => 'การติดตามทริป';

  @override
  String get rideTrackingModuleSubtitle =>
      'บันทึกทริป วิเคราะห์การขี่ และเลขไมล์อัตโนมัติ ใช้ตำแหน่งของคุณ';

  @override
  String get moduleKeepOnAction => 'เปิดไว้';

  @override
  String get moduleTurnOffAction => 'ปิด';

  @override
  String get communityForumsOnlyWarningTitle => 'ซ่อนทริปและไบค์เกอร์ไหม';

  @override
  String get communityForumsOnlyWarningBody =>
      'คุณจะไม่เห็นทริปที่คนอื่นแชร์ และติดตาม ส่งข้อความ หรือร่วมทริปกลุ่มกับใครไม่ได้ คนที่ขี่ถนนเดียวกันมักเป็นคนแรกที่เตือนเรื่องถนนปิด';

  @override
  String get communityOffWarningTitle => 'ปิด \"ชุมชน\" ไหม';

  @override
  String get communityOffWarningBody =>
      'คุณจะไม่ได้ใช้ฟอรัมด้วย ซึ่งเป็นที่ที่เจ้าของรถรุ่นเดียวกับคุณตอบคำถามและแชร์วิธีแก้ สิ่งที่คุณเคยโพสต์ไว้จะยังอยู่';

  @override
  String get placesOffWarningTitle => 'ปิด \"สถานที่\" ไหม';

  @override
  String get placesOffWarningBody =>
      'คุณจะไม่เห็นสถานที่ที่ไบค์เกอร์เพิ่มหรือที่มาจาก OpenStreetMap (ปั๊มน้ำมัน อู่ ด่านตรวจ กล้องจับความเร็ว) รวมถึงเส้นทางที่คุณบันทึกไว้';

  @override
  String get rideTrackingOffWarningTitle => 'ปิดการติดตามทริปไหม';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ จะหยุดใช้ตำแหน่งของคุณ การบันทึกทริป การวิเคราะห์ และการตรวจจับทริปจะปิด ส่วนการเตือนเซอร์วิสจะใช้ได้เฉพาะเลขไมล์ที่คุณใส่เอง ทริปเก่าของคุณยังอยู่';

  @override
  String get rideTrackingOffDuringRide => 'จบทริปก่อนปิดการติดตามทริป';

  @override
  String get modulesUpdatedSnack => 'เรียบร้อย ตอนนี้แท็บจะแสดงเฉพาะที่คุณใช้';

  @override
  String get simpleRidesWeekTitle => '7 วันล่าสุด';

  @override
  String get simpleRidesListTitle => 'ทริปของคุณ';

  @override
  String get simpleRidesFuel => 'ค่าน้ำมัน (ประมาณ)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'กิโลเมตรที่ขี่ในแต่ละวัน 7 วันล่าสุด: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'ค่าน้ำมันประมาณ $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours ชม. $minutes นาที';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes นาที';
  }

  @override
  String get simpleRidesEmptyTitle => 'ยังไม่มีทริป';

  @override
  String get simpleRidesEmptyBody =>
      'เริ่มทริปแล้วจะแสดงที่นี่ พร้อมระยะทาง เวลา และค่าน้ำมัน';

  @override
  String get simpleRidesStartRide => 'เริ่มทริป';

  @override
  String get simpleRidesNoBikeTitle => 'เพิ่มรถของคุณก่อน';

  @override
  String get simpleRidesNoBikeBody => 'ทริปจะบันทึกไว้กับรถ เพิ่มรถเพื่อเริ่ม';

  @override
  String get simpleRidesAddBike => 'เพิ่มรถ';

  @override
  String get simpleRidesDistance => 'ระยะทาง';

  @override
  String get simpleRidesTime => 'เวลา';

  @override
  String get simpleRidesTopSpeed => 'ความเร็วสูงสุด';

  @override
  String get simpleRidesAvgSpeed => 'ความเร็วเฉลี่ย';

  @override
  String get simpleRidesNotFound => 'ไม่มีทริปนี้ในโทรศัพท์เครื่องนี้';

  @override
  String get simpleBikeChecksTitle => 'บำรุงรักษา';

  @override
  String get simpleBikeCheckOk => 'โอเค';

  @override
  String get simpleBikeCheckDone => 'ทำแล้ว';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count รายการยังปกติดี',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'ยังไม่ได้ตั้งรายการเช็ก บอกเราว่าแต่ละอย่างทำล่าสุดเมื่อไร แล้วเราจะเตือนคุณ';

  @override
  String get simpleBikeSetupAction => 'ตั้งค่าการบำรุงรักษา';

  @override
  String get simpleBikeFuelTitle => 'ประวัติการเติมน้ำมัน';

  @override
  String get simpleBikeFuelEmpty => 'ยังไม่มีการเติมน้ำมัน';

  @override
  String get simpleBikeAddFuel => 'บันทึกน้ำมัน';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres ล.';
  }

  @override
  String get simpleBikeNearbyTitle => 'ค้นหาใกล้ฉัน';

  @override
  String get simpleBikeNearbyAction => 'หาปั๊มและอู่ใกล้ฉัน';

  @override
  String get simpleBikeNearbyFuel => 'ปั๊มน้ำมัน';

  @override
  String get simpleBikeNearbyGarage => 'อู่';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'ไม่พบในระยะ $distance';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'ห่างไป $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'เพิ่มรถของคุณก่อน';

  @override
  String get simpleBikeNoBikeBody =>
      'รายการเช็ก น้ำมัน และเอกสารของรถจะแสดงที่นี่';

  @override
  String get simpleBikeAddBike => 'เพิ่มรถ';

  @override
  String get simpleModeTitle => 'โหมดเรียบง่าย';

  @override
  String get simpleModeSubtitle =>
      'มีแค่ที่จำเป็น ปุ่มใหญ่ ตัวเลขอ่านง่าย ปิดเมื่อไรก็ได้ ทุกอย่างจะกลับมาครบ';

  @override
  String get simpleModeOnTitle => 'เปลี่ยนเป็นโหมดเรียบง่ายไหม';

  @override
  String get simpleModeOnBody =>
      'คุณจะเห็นแค่ที่จำเป็น ฟอรัม แชต ฟีดทริป สถานที่ เส้นทาง และสถิติแบบละเอียดจะถูกซ่อน ไม่ได้ถูกลบ ปิดโหมดนี้ในการตั้งค่าเมื่อไรก็ได้เพื่อให้ทุกอย่างกลับมา';

  @override
  String get simpleModeOnAction => 'ใช้โหมดเรียบง่าย';

  @override
  String get simpleModeNavHome => 'หน้าแรก';

  @override
  String get simpleModeNavBike => 'รถ';

  @override
  String get simpleModeOffSnack => 'กลับมาเป็นแอปเต็มแล้ว';

  @override
  String get simpleModeCommunityPeople =>
      'โหมดเรียบง่ายยังมี \"ผู้คน\" ให้หาและติดตามไบค์เกอร์ได้ ส่วนฟอรัม แชต และฟีดทริปถูกซ่อนไว้';

  @override
  String get simpleModeCommunityHidden => 'ชุมชนถูกซ่อนในโหมดเรียบง่าย';

  @override
  String get simpleHomeOpenRide => 'กำลังบันทึกทริป: แตะเพื่อเปิด';

  @override
  String get simpleHomeNoBike =>
      'เพิ่มรถของคุณเพื่อดูทริป น้ำมัน และเซอร์วิสในที่เดียว';

  @override
  String get simpleHomeNoFuel =>
      'ยังไม่มีบันทึกน้ำมัน บันทึกครั้งหน้าที่เติมเพื่อดูค่าน้ำมันและอัตราสิ้นเปลืองของคุณ';

  @override
  String get simpleHomeThisMonth => 'เดือนนี้';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit ที่ขี่';
  }

  @override
  String get simpleHomeFuelSpent => 'ค่าน้ำมัน';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'อัตราสิ้นเปลือง $kmpl $unit · ดี';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'อัตราสิ้นเปลือง $kmpl $unit · พอใช้';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'อัตราสิ้นเปลือง $kmpl $unit · วิ่งได้น้อยกว่าปกติ';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'ปกติของคุณ: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'อัตราสิ้นเปลือง: ข้อมูลยังไม่พอ เติมเต็มถังสองครั้งเพื่อดูค่านี้';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'อัตราสิ้นเปลือง $kmpl $unit · เติมเต็มถังอีกครั้งจึงจะบอกได้ว่าดีไหม';
  }

  @override
  String get simpleHomeHelp => 'ฉุกเฉิน';

  @override
  String get simpleHomeHelpTitle => 'ฉุกเฉิน';

  @override
  String get simpleHomeHelpBody =>
      'โทรหาคนในครอบครัว หรือส่งข้อความบอกว่าคุณอยู่ที่ไหน จะยังไม่มีการส่งอะไรจนกว่าคุณจะกดส่งในแอปข้อความ';

  @override
  String get simpleHomeSendLocation => 'ส่งตำแหน่งของฉัน';

  @override
  String simpleHomeLocationSms(String link) {
    return 'ช่วยด้วย ฉันอยู่ที่นี่: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'หาตำแหน่งของคุณไม่ได้ เช็กว่าเปิดตำแหน่งแล้วลองอีกครั้ง';

  @override
  String get simpleHomeSmsFailed => 'เปิดแอปข้อความไม่ได้';

  @override
  String get simpleHomeNoContacts => 'คุณยังไม่ได้เพิ่มเบอร์คนในครอบครัว';

  @override
  String get simpleHomeAddContact => 'เพิ่มเบอร์คนในครอบครัว';

  @override
  String get simpleHomeContactsFailed =>
      'โหลดเบอร์คนในครอบครัวไม่ได้ เช็กอินเทอร์เน็ตแล้วลองอีกครั้ง';

  @override
  String get manualOdometerHint =>
      'ทริปไม่ได้ถูกบันทึก อัปเดตเลขนี้เป็นระยะเพื่อให้การเตือนเซอร์วิสแม่นยำ';

  @override
  String get phonePlacementLabel => 'โทรศัพท์';

  @override
  String get phonePlacementMount => 'บนที่ยึด';

  @override
  String get phonePlacementPocket => 'กระเป๋าเสื้อ/กางเกง';

  @override
  String get phonePlacementBag => 'กระเป๋าสะพาย';

  @override
  String get phonePlacementHint => 'ช่วยให้แอปแยกการล้มออกจากแรงสะเทือน';

  @override
  String impactQuestionTitle(String time) {
    return 'อาจมีการล้มเมื่อ $time';
  }

  @override
  String get impactQuestionBody =>
      'โทรศัพท์ของคุณโดนกระแทกแรงแล้วหยุดนิ่ง คุณล้มหรือเปล่า';

  @override
  String get impactAnswerYes => 'ใช่ ฉันล้ม';

  @override
  String get impactAnswerPhoneFell => 'เปล่า โทรศัพท์ตก';

  @override
  String get impactAnswerBump => 'เปล่า แค่สะเทือน';

  @override
  String get impactAnswerJump => 'เปล่า แค่กระโดดหรือลงพื้น';

  @override
  String get rideTerrainOffRoad => 'ออฟโรด';

  @override
  String get rideTerrainTooltip =>
      'โหมดออฟโรด: การลงพื้นหลังกระโดดจะไม่ถูกนับว่าล้ม';

  @override
  String get impactAnswerHardStop => 'เปล่า ฉันเบรกแรง';

  @override
  String get impactAnswerUnsure => 'ไม่แน่ใจ';

  @override
  String get impactFollowUpTitle =>
      'ดีใจที่คุณโอเค คำถามสั้น ๆ สองข้อช่วยให้แอปเรียนรู้:';

  @override
  String get impactSeverityLabel => 'หนักแค่ไหน';

  @override
  String get impactSeverityNone => 'ไม่บาดเจ็บ';

  @override
  String get impactSeverityMinor => 'บาดเจ็บเล็กน้อย';

  @override
  String get impactSeverityMedical => 'ต้องพบแพทย์';

  @override
  String get impactSurfaceLabel => 'ผิวถนน';

  @override
  String get surfacePaved => 'ลาดยาง';

  @override
  String get surfaceBroken => 'ถนนพัง';

  @override
  String get surfaceDirt => 'ทางดิน';

  @override
  String get surfaceGravel => 'กรวด';

  @override
  String get surfaceWet => 'เปียก';

  @override
  String get surfaceRailCrossing => 'ทางข้ามรถไฟ';

  @override
  String get surfaceSpeedBump => 'ลูกระนาด';

  @override
  String get impactSaveAnswer => 'บันทึก';

  @override
  String get impactThanks => 'ขอบคุณ ช่วยได้มาก';

  @override
  String get reportCrashAction => 'แจ้งอุบัติเหตุหรือการล้ม';

  @override
  String get reportCrashTitle => 'เกิดขึ้นเมื่อไร';

  @override
  String get reportCrashBody =>
      'เลื่อนไปที่จังหวะที่คุณล้ม เพื่อช่วยให้แอปเรียนรู้การล้มที่ตรวจไม่พบ';

  @override
  String get reportCrashSaved => 'แจ้งแล้ว ขอบคุณ';

  @override
  String get crashResearchTitle => 'ช่วยพัฒนาการตรวจจับอุบัติเหตุ';

  @override
  String get crashResearchDesc =>
      'แชร์คำตอบของคุณเรื่องการล้มและค่าเซ็นเซอร์ในช่วงนั้น โดยไม่มีชื่อหรือตำแหน่งที่แน่นอน (มีแค่พื้นที่ประมาณ 1 km) ค่าเริ่มต้นคือปิด';

  @override
  String get editRide => 'แก้ไขทริป';

  @override
  String get seeMore => 'ดูเพิ่มเติม';

  @override
  String get deleteRide => 'ลบทริป';

  @override
  String get deleteSharedPostBody =>
      'การลบนี้ลบเฉพาะโพสต์ที่แชร์ ข้อมูลทริปยังอยู่ในประวัติของคุณ\n\nถ้าต้องการลบทุกอย่างของทริปนี้ ไปที่ ทริป → ประวัติ → ทริปนั้น → ลบ';

  @override
  String get deleteRideConfirmTitle => 'ลบทริปนี้ไหม';

  @override
  String get deleteRideConfirmBody =>
      'ทริป เส้นทาง และสถิติของทริปนี้จะถูกลบออกจากประวัติของคุณอย่างถาวร ถ้าแชร์ไว้ โพสต์ก็จะถูกลบด้วย และกู้คืนไม่ได้';

  @override
  String couldNotSaveChanges(Object e) {
    return 'บันทึกการแก้ไขไม่ได้: $e';
  }

  @override
  String get rideActionsTooltip => 'ตัวเลือกทริป';

  @override
  String get copCheckpointHere => 'มีด่านตรวจตรงนี้';

  @override
  String get parkingPinHere => 'ปักหมุดที่จอด';

  @override
  String get batterySaver => 'ประหยัดแบต';

  @override
  String get minimizeRide => 'ย่อหน้าจอ';

  @override
  String get checkpointExpiresInDay => 'หมดอายุใน 24 ชม.';

  @override
  String get checkpointPermanent => 'ถาวร';

  @override
  String get checkpointSaved => 'บันทึกด่านตรวจแล้ว';

  @override
  String get checkpointSaveFailed => 'บันทึกด่านตรวจไม่ได้';

  @override
  String get noGpsFixYet => 'ยังจับสัญญาณ GPS ไม่ได้';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'กำลังบันทึกทริป · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'พักทริปอยู่ · $distance · $duration';
  }

  @override
  String get directionsToBike => 'นำทางไปที่รถ';

  @override
  String placeReportedAt(String time) {
    return 'แจ้งเมื่อ $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'หมดอายุในอีก $hours ชม.';
  }

  @override
  String get placeReportExpired => 'หมดอายุแล้ว';

  @override
  String get placesCacheTitle => 'สถานที่ออฟไลน์';

  @override
  String get placesCacheSubtitle =>
      'ปั๊มน้ำมัน อู่ และสถานที่อื่น ๆ จากทริปของคุณที่เก็บไว้ในโทรศัพท์นี้ โหลดได้โดยไม่ต้องใช้เน็ต';

  @override
  String get placesCacheClear => 'ล้าง';

  @override
  String get placesCacheCleared => 'ล้างสถานที่ที่เก็บไว้แล้ว';

  @override
  String get placesCacheClearFailed => 'ล้างสถานที่ที่เก็บไว้ไม่ได้';

  @override
  String get forumShare => 'แชร์';

  @override
  String get forumShareToGroupsTitle => 'แชร์ไปที่กลุ่ม';

  @override
  String forumShareAllRidersNote(int max) {
    return 'ทุกโพสต์จะแสดงใน \"ไบค์เกอร์ทุกคน\" และเลือกเพิ่มได้สูงสุด $max กลุ่ม';
  }

  @override
  String get allRidersGroup => 'ไบค์เกอร์ทุกคน';

  @override
  String get allRidersGroupSubtitle => 'ทุกโพสต์จากทุกกลุ่ม';

  @override
  String get noticeBoard => 'กระดานประกาศ ThrottleIQ';

  @override
  String get noticeBoardSubtitle => 'ข่าวสารทางการจากทีม ThrottleIQ';

  @override
  String get pinnedNotice => 'ประกาศที่ปักหมุด';

  @override
  String get waitingToUpload => 'รออัปโหลด';

  @override
  String get forumShareYourGroups => 'กลุ่มของคุณ';

  @override
  String forumShareCount(int count, int max) {
    return '$count จาก $max กลุ่ม';
  }

  @override
  String get advancedSettingsTitle => 'ขั้นสูง';

  @override
  String get advancedSettingsSubtitle =>
      'ส่วนต่าง ๆ ของแอป ข้อมูลออฟไลน์ งานวิจัย และกระจก Indriyo';

  @override
  String get indriyoSection => 'กระจก Indriyo';

  @override
  String get indriyoDescription =>
      'จับคู่กล้องหลัง Indriyo เพื่อดูภาพด้านหลังแบบกระจกมองหลังขณะขี่ ไม่มีการแจ้งเตือนใด ๆ';

  @override
  String get indriyoEnableTitle => 'ใช้ Indriyo';

  @override
  String get indriyoEnableSubtitle => 'เพิ่มปุ่มกระจกในหน้าจอขับขี่';

  @override
  String get indriyoPairingSteps =>
      '1. เปิดกล้อง Indriyo\n2. เชื่อมต่อ Wi-Fi ของกล้องในการตั้งค่า Wi-Fi ของโทรศัพท์\n3. แตะ \"ทดสอบการเชื่อมต่อ\"';

  @override
  String get indriyoStreamUrlLabel => 'ที่อยู่สตรีมของกล้อง';

  @override
  String get indriyoTestConnection => 'ทดสอบการเชื่อมต่อ';

  @override
  String get indriyoTesting => 'กำลังทดสอบ…';

  @override
  String get indriyoConnected => 'พบกล้องแล้ว จับคู่ Indriyo เรียบร้อย';

  @override
  String get indriyoNotConnected =>
      'เชื่อมต่อกล้องไม่ได้ เช็กว่าคุณต่อ Wi-Fi ของกล้องอยู่และที่อยู่ถูกต้อง';

  @override
  String get indriyoInvalidUrl =>
      'ใส่ที่อยู่ที่ขึ้นต้นด้วย http:// หรือ https://';

  @override
  String get indriyoSimulationTitle => 'โหมดเดโม';

  @override
  String get indriyoSimulationSubtitle =>
      'แสดงการจราจรและการเตือนจำลองแทนภาพจากกล้อง ใช้ลองกระจกเท่านั้น';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'ไมล์';

  @override
  String get chartFuelCostPerMile => 'ค่าน้ำมันต่อไมล์';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'เพิ่มผู้ติดต่อฉุกเฉินได้สูงสุด $max คน ลบออกหนึ่งคนก่อนจึงจะเพิ่มได้';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name ทริปกลุ่มสด กำลังขี่ $count คน เปิด';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'เข้าร่วมทริปของ $name ไหม';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'เมื่อเข้าร่วม ตำแหน่งสดของคุณจะถูกแชร์กับ $name และทุกคนในทริปนี้ระหว่างที่เปิดแผนที่กลุ่มอยู่ เข้าร่วมเฉพาะกับคนที่คุณรู้จัก ทริปของคุณเองจะเริ่มบันทึกด้วย';
  }

  @override
  String get groupRideShareLocationTitle => 'แชร์ตำแหน่งสดของคุณไหม';

  @override
  String get groupRideShareLocationBody =>
      'ทุกคนในทริปนี้ รวมถึงคนจัดทริป จะเห็นว่าคุณอยู่ที่ไหนระหว่างที่เปิดแผนที่นี้อยู่ ถ้าไม่แชร์ คุณก็ยังเห็นกลุ่มได้';

  @override
  String get groupRideNotSharingLocation =>
      'คุณไม่ได้แชร์ตำแหน่ง คนในกลุ่มจึงมองไม่เห็นคุณ แต่คุณยังเห็นพวกเขา';

  @override
  String followLinkConfirmTitle(String name) {
    return 'ติดตาม $name ไหม';
  }

  @override
  String get followLinkConfirmBody =>
      'ติดตามเฉพาะไบค์เกอร์ที่คุณรู้จัก ถ้าเขาติดตามคุณกลับ เขาจะเห็นทริปและรายละเอียดโปรไฟล์ที่คุณแชร์กับคนที่ติดตามกัน';

  @override
  String get followLinkUnavailable =>
      'โหลดโปรไฟล์ของไบค์เกอร์คนนี้ไม่ได้ จึงยังไม่ได้ติดตามใคร เช็กการเชื่อมต่อ หรือหาเขาในการค้นหา';

  @override
  String get maintRecordsTitle => 'ประวัติ ค่าใช้จ่าย และเอกสาร';

  @override
  String get themeSection => 'ธีม';

  @override
  String get themeDescription => 'สี ตัวอักษร และมุมของทั้งแอป';

  @override
  String get themeDarkClassicLabel => 'คลาสสิกมืด';

  @override
  String get themeNeoWhiteLabel => 'นีโอขาว';

  @override
  String get themeNeoDarkLabel => 'นีโอมืด';

  @override
  String get themeRetroWhiteLabel => 'เรโทรขาว';

  @override
  String get themeWhiteEditorialLabel => 'นิตยสารขาว';

  @override
  String get batchExportTitle => 'ส่งออกหลายทริป';

  @override
  String get batchExportSubtitle =>
      'รวมหลายทริปเป็น GPX + JSON อย่างละไฟล์ สำหรับสเปรดชีตหรือ AI';

  @override
  String get batchExportAllBikes => 'รถทุกคัน';

  @override
  String get batchExportAnyDate => 'วันไหนก็ได้';

  @override
  String get batchExportMinKm => 'km ต่ำสุด';

  @override
  String get batchExportMaxKm => 'km สูงสุด';

  @override
  String get batchExportAction => 'ส่งออก';

  @override
  String get batchExportNoRides => 'ไม่มีทริปที่จบแล้วตรงกับตัวกรองนี้';

  @override
  String get forumsFeedEmpty => 'ยังไม่มีโพสต์ แตะ \"โพสต์\" เพื่อเริ่มเลย!';

  @override
  String get boardBrands => 'ยี่ห้อ';

  @override
  String get forumPostButton => 'โพสต์';

  @override
  String get forumPostTypeOthers => 'อื่น ๆ';

  @override
  String get forumTopicSearchHint =>
      'ค้นหาหัวข้อ เช่น Yamaha หรือน้ำมันเครื่อง';

  @override
  String get forumSuggested => 'แนะนำ';

  @override
  String get forumEveryPostInFeed =>
      'ทุกโพสต์จะแสดงในฟีดฟอรัม ไม่ว่าจะมีหัวข้อหรือไม่';

  @override
  String forumTopicsLabel(int max) {
    return 'หัวข้อ (สูงสุด $max)';
  }

  @override
  String get goalsTitle => 'คุณอยากใช้ ThrottleIQ ทำอะไร';

  @override
  String get goalsSubtitle => 'เลือกที่ต้องการ ส่วนที่เหลือเปิดทีหลังได้';

  @override
  String get goalTracking => 'บันทึกทริปของฉัน';

  @override
  String get goalTrackingDesc =>
      'ติดตามทริปอัตโนมัติ สถิติทริป และเคล็ดลับให้ขี่ดีขึ้น';

  @override
  String get goalMaintenance => 'บำรุงรักษาและค่าใช้จ่ายในการขี่';

  @override
  String get goalMaintenanceDesc => 'เตือนเซอร์วิส น้ำมัน และค่าใช้จ่ายรายวัน';

  @override
  String get goalFamily => 'แชร์ทริปสดให้ครอบครัว';

  @override
  String get goalFamilyDesc =>
      'ตั้งรหัสผ่านใน ตั้งค่า > ขั้นสูง เพื่อรับลิงก์ที่บอกว่าคุณอยู่ที่ไหน';

  @override
  String get goalConnect => 'เจอเพื่อนไบค์เกอร์';

  @override
  String get goalConnectDesc => 'ฟีดทริป แชต และทริปกลุ่ม';

  @override
  String get goalHelp => 'ขอความช่วยเหลือเรื่องรถ';

  @override
  String get goalHelpDesc => 'ถามและตอบในฟอรัม';

  @override
  String get goalLocal => 'ให้คะแนนอู่และปั๊มใกล้บ้าน';

  @override
  String get goalLocalDesc => 'ดูและให้คะแนนสถานที่ใกล้คุณ';

  @override
  String get goalAlwaysIncluded => 'มีให้เสมอ';

  @override
  String get goalsFootnote =>
      'ไม่มีอะไรถูกลบ เปลี่ยนได้ทุกเมื่อใน ตั้งค่า → ขั้นสูง';

  @override
  String get goalsContinue => 'ต่อไป';

  @override
  String get goalsContinueMaintenanceOnly => 'ใช้แค่การบำรุงรักษา';

  @override
  String get offerTitle1 => 'อยากได้อะไรเพิ่มจาก ThrottleIQ ไหม';

  @override
  String get offerTitle2 => 'ยังใช้แบบเบา ๆ อยู่ไหม';

  @override
  String get offerBody => 'ส่วนเหล่านี้ปิดอยู่ ติ๊กส่วนที่อยากเปิด';

  @override
  String get offerTurnOn => 'เปิด';

  @override
  String get offerNotNow => 'ไว้ทีหลัง';

  @override
  String get offerRemindWeek => 'เตือนอีกครั้งในหนึ่งสัปดาห์';

  @override
  String get offerDontAskAgain => 'ไม่ต้องถามอีก';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading ยังถูกต้องไหม';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'รวม $delta จากทริปที่ตรวจจับอัตโนมัติตั้งแต่เช็กครั้งก่อน';
  }

  @override
  String get odometerCheckPromptHint =>
      'ยืนยันเลขไมล์ของรถ เพื่อให้ตัวนับถอยหลังการบำรุงรักษาแม่นยำ';

  @override
  String get odometerCheckYesRight => 'ใช่ ถูกต้อง';

  @override
  String get odometerCheckFixIt => 'แก้ไข';

  @override
  String get odometerCheckNotNow => 'ไว้ทีหลัง';

  @override
  String get odometerConfirmedToast => 'ยืนยันเลขไมล์แล้ว';

  @override
  String get spendOther => 'อื่น ๆ (โน้ตและสิ่งที่ต้องทำ)';

  @override
  String get serviceRecordOther => 'อื่น ๆ';

  @override
  String get bikeNotesTitle => 'โน้ต';

  @override
  String get bikeNotesAll => 'โน้ตทั้งหมด';

  @override
  String get bikeNotesCardEmpty => 'จดโน้ตหรือสิ่งที่ต้องทำสำหรับรถคันนี้';

  @override
  String get bikeNotesEmpty => 'ยังไม่มีอะไรที่นี่';

  @override
  String get bikeNotesNote => 'โน้ต';

  @override
  String get bikeNotesTodo => 'ต้องทำ';

  @override
  String get bikeNotesTextHint => 'อยากจำอะไรไว้';

  @override
  String bikeNotesCostHint(String currency) {
    return 'ค่าใช้จ่ายเป็น $currency (ไม่บังคับ)';
  }

  @override
  String get bikeNotesPin => 'ปักหมุดในหน้าบำรุงรักษา';

  @override
  String get bikeNotesAdd => 'เพิ่ม';

  @override
  String get bikeNotesSave => 'บันทึก';

  @override
  String get bikeNotesDelete => 'ลบ';

  @override
  String get odometerMi => 'เลขไมล์ (ไมล์) *';

  @override
  String odometerCurrentChip(String value) {
    return 'ปัจจุบัน ($value)';
  }

  @override
  String get snoozeThreeDays => '3 วัน';

  @override
  String get snoozeOneWeek => '1 สัปดาห์';

  @override
  String snoozeAfterDistance(String distance) {
    return 'หลัง $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'ได้เลย จะเตือนอีกครั้งหลัง $distance';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'จากคู่มือ $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'ประมาณการ: ร่นรอบตามฝุ่นและการหยุด ๆ ไป ๆ ไม่ได้มาจากคู่มือ';

  @override
  String get ridesOnThisBike => 'ทริปของรถคันนี้';

  @override
  String get setupHistoryLabel => 'คุณรู้อะไรอีกบ้าง';

  @override
  String get setupHistoryHelper =>
      'ถ้าเพิ่งทำมา เว้นช่องว่างไว้ได้ อะไรที่คุณไม่รู้จะถูกรวมเป็นรายการให้คุณเช็ก';

  @override
  String get setupHistoryDone => 'เคยทำแล้ว';

  @override
  String get setupHistoryNotFitted => 'รถฉันไม่มี';

  @override
  String get leanGaugesAction => 'เกจมุมเอียงและ G';

  @override
  String get voiceCoachSubtitle => 'เตือนด้วยเสียงขณะขี่';

  @override
  String get voiceCoachOverspeed => 'ความเร็วเกิน ตามขีดจำกัดด้านบน';

  @override
  String get voiceCoachLean => 'มุมเอียงรถ';

  @override
  String get voiceCoachFatigue => 'ความล้า: ได้เวลาพัก';

  @override
  String get voiceCoachAction => 'โค้ชเสียง';

  @override
  String get lapTimerAction => 'จับเวลารอบ (เส้นอยู่ที่นี่)';

  @override
  String get leanEstimateLabel => 'มุมเอียง (ประมาณ)';

  @override
  String get gForceLabel => 'แรง G';

  @override
  String get gForcePeakLabel => 'G สูงสุด';

  @override
  String get lapWaiting => 'จับเวลารอบ: ขี่กลับมาผ่านจุดนี้เพื่อจบรอบ';

  @override
  String lapStatus(int count, String last, String best) {
    return 'รอบ $count · ล่าสุด $last · ดีสุด $best';
  }

  @override
  String get coachOverspeed => 'ความเร็วเกิน ชะลอด้วย';

  @override
  String get coachTakeABreak => 'คุณขี่มาสักพักแล้ว แวะพักหน่อย';

  @override
  String coachLeanMilestone(int deg) {
    return 'มุมเอียง $deg องศา';
  }

  @override
  String get leanLeftShort => 'ซ้าย';

  @override
  String get leanRightShort => 'ขวา';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'เอียง$side $deg° · $g g';
  }

  @override
  String get analysisCorneringTitle => 'การเข้าโค้งและแรง G';

  @override
  String get analysisMaxLean => 'มุมเอียงสูงสุด (ประมาณ)';

  @override
  String get analysisLeanLeftRight => 'เอียงซ้าย / ขวา';

  @override
  String get analysisPeakLateral => 'แรงเข้าโค้งสูงสุด';

  @override
  String get analysisPeakBrake => 'แรงเบรกสูงสุด';

  @override
  String get analysisPeakAccel => 'แรงเร่งสูงสุด';

  @override
  String get analysisSpeedMixTitle => 'สัดส่วนความเร็ว (เวลา · ระยะทาง)';

  @override
  String get speedBandStopped => 'จอด (ต่ำกว่า 5 km/h)';

  @override
  String get speedBandStoppedMph => 'จอด (ต่ำกว่า 3 ไมล์/ชม.)';

  @override
  String speedBandUrban(int from, int to) {
    return 'ในเมือง ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'เร็ว ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'เร็วมาก ($from+)';
  }

  @override
  String get analysisCornersTitle => 'โค้ง (ประมาณ)';

  @override
  String get analysisCornersTotal => 'จำนวนโค้ง';

  @override
  String get analysisCornersLeftRight => 'ซ้าย / ขวา';

  @override
  String analysisCornersPerKm(String unit) {
    return 'โค้งต่อ $unit';
  }

  @override
  String get analysisLeaningShare => 'เวลาที่รถเอียงขณะวิ่ง';

  @override
  String get analysisLongestTurn => 'โค้งยาวสุด';

  @override
  String get analysisTrailBrake => 'เบรกกะทันหันขณะรถเอียง';

  @override
  String get analysisSkillsTitle => 'ทักษะการขี่ (ประมาณ)';

  @override
  String get skillBraking => 'การเบรก';

  @override
  String get skillThrottle => 'คันเร่ง';

  @override
  String get skillCornering => 'การทรงตัว';

  @override
  String get skillPace => 'ความสม่ำเสมอ';

  @override
  String get skillSpeed => 'วินัยความเร็ว';

  @override
  String analysisPer100Title(String unit) {
    return 'จำนวนครั้งต่อ 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'การไต่ขึ้น';

  @override
  String get analysisMaxGrade => 'ทางชันสุด';

  @override
  String get analysisClimbRate => 'อัตราไต่ขึ้น';

  @override
  String get analysisJamCostTitle => 'ต้นทุนของรถติด (ประมาณ)';

  @override
  String get analysisJamFuel => 'น้ำมันที่เผาตอนรถจอดนิ่ง';

  @override
  String get analysisJamMoney => 'ค่าใช้จ่าย';

  @override
  String get chartLeanBalance => 'สมดุลการเอียงซ้าย/ขวา';

  @override
  String get chartSpeedByHour => 'ความเร็วขณะวิ่งตามชั่วโมงที่เริ่ม';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'เร็วสุดเมื่อเริ่มตอน $fast ช้าสุดตอน $slow';
  }

  @override
  String get chartHarshPer100Km => 'การขี่กระชากต่อ 100 km';

  @override
  String get sensorCheckAction => 'เช็กเซ็นเซอร์';

  @override
  String sensorCheckScore(int score) {
    return 'สภาพเซ็นเซอร์ $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'จับสัญญาณ GPS ไม่ได้ เช็กสิทธิ์เข้าถึงตำแหน่งแล้วออกไปที่โล่ง';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS แม่นยำในระยะ $meters ม.';
  }

  @override
  String get sensorCheckImuOk => 'เซ็นเซอร์การเคลื่อนไหวทำงานปกติ';

  @override
  String get sensorCheckImuMissing => 'ไม่มีค่าจากเซ็นเซอร์การเคลื่อนไหว';

  @override
  String get sensorCheckBatteryOk =>
      'การตั้งค่าแบตเตอรี่อนุญาตให้บันทึกในเบื้องหลัง';

  @override
  String get sensorCheckBatteryLimited =>
      'การประหยัดแบตเตอรี่อาจหยุดการบันทึกในเบื้องหลัง';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'รายงาน PDF';

  @override
  String get rideReportTitle => 'รายงานทริป ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'ตำแหน่งแบบแม่นยำปิดอยู่ เปิดในการตั้งค่าเพื่อบันทึกทริป';

  @override
  String get autoTrackingChannelName => 'การบันทึกทริป';

  @override
  String get autoTrackingChannelDesc =>
      'แสดงขณะที่ ThrottleIQ บันทึกทริปหรือรอตรวจจับทริป';

  @override
  String get autoTrackingWatchingNotification => 'กำลังรอตรวจจับทริป';

  @override
  String get indriyoNoSignal => 'ไม่มีสัญญาณกล้อง';

  @override
  String get indriyoMirrorOnly => 'กระจกเท่านั้น - ไม่มีการเตือน';

  @override
  String statsShareGetApp(String link) {
    return 'โหลด ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'เอา $name ออกจากทริปนี้ไหม';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'เขาจะไม่เห็นว่ากลุ่มอยู่ที่ไหนอีก และใช้โค้ดกลับเข้าทริปนี้ไม่ได้';

  @override
  String get groupRideEndForAllTitle => 'จบทริปกลุ่มสำหรับทุกคนไหม';

  @override
  String get groupRideEndForAllBody =>
      'คุณเป็นคนเริ่มทริปนี้ ถ้าคุณออก ทริปจะจบสำหรับทั้งกลุ่มและโค้ดทริปจะใช้ไม่ได้ แต่การบันทึกทริปของคุณเองยังทำงานต่อ';

  @override
  String notifFollowedYou(String name) {
    return '$name เริ่มติดตามคุณ';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name ชวนคุณไปขี่ด้วยกัน';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name เข้าร่วมทริปของคุณ';
  }

  @override
  String get feedLiveBadge => 'สด';

  @override
  String feedRidingCount(int count) {
    return 'กำลังขี่ $count คน';
  }

  @override
  String get deleteReplyQuestion => 'ลบคำตอบไหม';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count คำตอบ',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'เพิ่มสถานที่แล้ว';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'โทร $number (ฉุกเฉิน)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'ช่วยด้วย ตำแหน่งล่าสุดที่ทราบของฉันเมื่อ $minutes นาทีก่อน: $link';
  }

  @override
  String get privacyPolicy => 'นโยบายความเป็นส่วนตัว';

  @override
  String get privacyPolicySubtitle => 'เราเก็บอะไร ใครเห็นได้ และวิธีลบข้อมูล';

  @override
  String get byContinuingYouAgree =>
      'เมื่อดำเนินการต่อ ถือว่าคุณยอมรับกฎของชุมชนและนโยบายความเป็นส่วนตัว';

  @override
  String get forgotPassword => 'ลืมรหัสผ่านใช่ไหม';

  @override
  String passwordResetSent(String email) {
    return 'ถ้า $email มีบัญชีอยู่ เรากำลังส่งลิงก์รีเซ็ตรหัสผ่านไปให้ เช็กกล่องจดหมายและโฟลเดอร์สแปม';
  }

  @override
  String get deleteAccountExplain =>
      'การลบนี้กู้คืนไม่ได้ ระบบอาจขอให้คุณเข้าสู่ระบบอีกครั้ง\n\nลบทันที: ข้อมูลเข้าสู่ระบบ ทุกอย่างในโทรศัพท์นี้ และข้อมูลบนคลาวด์ ได้แก่ ทริปและเส้นทาง GPS ทริปที่แชร์ รถ บันทึกการบำรุงรักษาและน้ำมัน เส้นทางที่บันทึกไว้ ผู้ติดต่อฉุกเฉิน การ์ดการแพทย์ การติดตาม การแจ้งเตือน และลิงก์สด โปรไฟล์ของคุณจะถูกซ่อน\n\nยังไม่ลบทันที: โพสต์และคำตอบในฟอรัม ความคิดเห็น รีวิว สถานที่ ข้อความ ทริปกลุ่ม รูปที่อัปโหลด บันทึกอุบัติเหตุ เหรียญ รวมถึงข้อมูลโปรไฟล์และชื่อผู้ใช้ของคุณ ข้อมูลเหล่านี้และทุกอย่างที่ลบไม่ได้ในตอนนี้ ทีมงานจะลบให้ภายใน 30 วันหลังจากที่คุณส่งอีเมลไปที่ hello@blankframe.tech จากอีเมลที่คุณใช้สมัคร';

  @override
  String bugReportSendTo(String email) {
    return 'ส่งรายงานไปที่ $email';
  }

  @override
  String get timeAgoJustNow => 'เมื่อกี้';

  @override
  String timeAgoSeconds(String count) {
    return '$count วินาทีก่อน';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count นาทีก่อน';
  }

  @override
  String timeAgoHours(String count) {
    return '$count ชม. ก่อน';
  }

  @override
  String timeAgoDays(String count) {
    return '$count วันก่อน';
  }

  @override
  String get thisIsEbike => 'คันนี้เป็นมอเตอร์ไซค์ไฟฟ้า';

  @override
  String get checkHintFuel =>
      'เช่น แก๊สโซฮอล์ 95, Shell V-Power, ถังจุ 14 ลิตร';

  @override
  String get checkHintOilChange =>
      'เช่น Motul 7100 10W-40 สังเคราะห์แท้ (1.2 ลิตร)';

  @override
  String get checkHintOilFilter => 'เช่น K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'เช่น หน้า: 110/70 R17 (DOT 2423), หลัง: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'เช่น DID 520 X-Ring (114 ข้อ), Motul chain paste';

  @override
  String get checkHintChainTension => 'เช่น หย่อน 25-30 มม. ตอนลงขาตั้งข้าง';

  @override
  String get checkHintBrakeFluid => 'เช่น น้ำมันเบรก Motul DOT 5.1 / DOT 4';

  @override
  String get checkHintFrontPads => 'เช่น Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'เช่น ผ้าเบรก / ผ้าดรัมหลัง Nissin OEM';

  @override
  String get checkHintSparkPlug => 'เช่น NGK CPR8EA-9, ระยะเขี้ยว 0.8-0.9 มม.';

  @override
  String get checkHintBattery => 'เช่น Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'เช่น Motul Motocool Expert 50:50 แบบผสมแล้ว';

  @override
  String get checkHintAirFilter => 'เช่น ไส้กรองอากาศ BMC / K&N แบบล้างได้';

  @override
  String get checkHintOther => 'เช่น ยี่ห้อ สเปก รหัสอะไหล่ วันที่ผลิต โน้ต...';

  @override
  String get placeAddedOnRideMap =>
      'เพิ่มกล้องจับความเร็วแล้ว จะแสดงบนแผนที่ทริป';

  @override
  String rideShareText(String link) {
    return 'ดูทริปนี้บน ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'สแกนเพื่อดูทริปนี้';
}
