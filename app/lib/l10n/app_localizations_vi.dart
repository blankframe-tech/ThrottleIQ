// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get suggestedForYou => 'Gợi ý cho bạn';

  @override
  String get showMore => 'Xem thêm';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get riderFallbackName => 'Biker';

  @override
  String get appearanceSection => 'Giao diện';

  @override
  String get languageSection => 'Ngôn ngữ';

  @override
  String get languageSystemLabel => 'Theo hệ thống';

  @override
  String get languageSystemDescription => 'Theo ngôn ngữ điện thoại';

  @override
  String get emergencyContactsSection => 'Liên hệ khẩn cấp';

  @override
  String get emergencyContactsDescription =>
      'Dùng trên thẻ SafeQR và nút Khẩn cấp ở chế độ Đơn giản. ThrottleIQ hiện chưa có khả năng phát hiện tai nạn và chưa thể báo cho ai.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ hiện chưa tự động báo cho những liên hệ này.';

  @override
  String get emergencyContactsAckTitle => 'Liên hệ chưa được báo tự động';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ đã lưu liên hệ này, nhưng hiện chưa thể gửi SMS hay email cho họ sau tai nạn. Cho đến khi có tính năng này, hãy báo lộ trình cho ai đó trước khi đi.';

  @override
  String get emergencyContactsAckAction => 'Tôi đã hiểu';

  @override
  String get emergencyContactsEmpty =>
      'Chưa có liên hệ nào. Hãy thêm người bạn tin tưởng.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Không tải được liên hệ: $error';
  }

  @override
  String get addAction => 'Thêm';

  @override
  String get cancelAction => 'Hủy';

  @override
  String get addEmergencyContactTitle => 'Thêm liên hệ khẩn cấp';

  @override
  String get contactNameField => 'Tên';

  @override
  String get contactPhoneField => 'Điện thoại';

  @override
  String get contactEmailFieldOptional => 'Email (không bắt buộc)';

  @override
  String get signOutAction => 'Đăng xuất';

  @override
  String get navSocialLabel => 'Cộng đồng';

  @override
  String get navRidesLabel => 'Chuyến đi';

  @override
  String get navRecordLabel => 'Ghi';

  @override
  String get navPlacesLabel => 'Địa điểm';

  @override
  String get navProfileLabel => 'Hồ sơ';

  @override
  String get bikePickerSheetTitle => 'Hôm nay đi xe';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyến',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Đổi';

  @override
  String get ridesStatLabel => 'Chuyến đi';

  @override
  String get kilometresStatLabel => 'Kilômét';

  @override
  String get dayStreakStatLabel => 'Chuỗi ngày';

  @override
  String get rideNotFoundMessage => 'Không tìm thấy chuyến đi';

  @override
  String get niceRideGreeting => 'Chuyến đi đẹp đấy!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Chuyến đi đẹp đấy, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'thời gian';

  @override
  String get avgSpeedStatLabel => 'TB';

  @override
  String get maxSpeedStatLabel => 'tối đa';

  @override
  String get movingStatLabel => 'di chuyển';

  @override
  String get jamStatLabel => 'kẹt xe';

  @override
  String get scoreSmoothLabel => 'Lái mượt';

  @override
  String get scoreSteadyLabel => 'Ổn định';

  @override
  String get scoreAggressiveLabel => 'Lái gắt';

  @override
  String get speedBandIdleLabel => 'Đứng yên';

  @override
  String get speedBandNormalLabel => 'Bình thường';

  @override
  String get speedBandBriskLabel => 'Nhanh';

  @override
  String get speedBandHardLabel => 'Rất nhanh';

  @override
  String get speedOutlierTitle => 'Nhanh hơn thường lệ ở đây';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Bạn đạt $riderKmh km/h trên một đoạn của chuyến này, trong khi biker ở đây thường đi khoảng $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Bạn đạt $riderMph mph trên một đoạn của chuyến này, trong khi biker ở đây thường đi khoảng $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Điểm lái';

  @override
  String get outOf100Label => 'trên thang 100';

  @override
  String get hardBrakesStatLabel => 'phanh gấp';

  @override
  String get rapidAccelStatLabel => 'tăng tốc gấp';

  @override
  String get highJerkStatLabel => 'giật mạnh';

  @override
  String get routeSectionLabel => 'Lộ trình';

  @override
  String get saveAndDoneAction => 'Lưu & xong';

  @override
  String get shareAction => 'Chia sẻ';

  @override
  String get rideReplayPlay => 'Phát lại chuyến đi';

  @override
  String get rideReplayPause => 'Tạm dừng phát lại';

  @override
  String get exportJsonAction => 'Xuất JSON';

  @override
  String get exportGpxAction => 'Xuất GPX';

  @override
  String get exportCsvAction => 'Xuất CSV';

  @override
  String get exportFailedMessage => 'Xuất không thành công';

  @override
  String get telemetrySectionLabel => 'Dữ liệu đo';

  @override
  String get ridingPaceLabel => 'Tốc độ TB khi di chuyển';

  @override
  String get movingStoppedLabel => 'Di chuyển / dừng';

  @override
  String get routeGpsDetailsLabel => 'Chi tiết GPS lộ trình';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count điểm GPS',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Bắt đầu';

  @override
  String get finishPointLabel => 'Kết thúc';

  @override
  String get exploreFullRouteAction => 'Xem cả lộ trình trên bản đồ';

  @override
  String get saveAsRouteAction => 'Lưu thành lộ trình';

  @override
  String get mapExpandHintLabel => 'Chạm bản đồ để mở rộng';

  @override
  String get elevationGainLabel => 'Tổng độ cao lên';

  @override
  String get elevationLossLabel => 'Tổng độ cao xuống';

  @override
  String get elevationProfileLabel => 'Biểu đồ độ cao';

  @override
  String get speedProfileLabel => 'Biểu đồ tốc độ';

  @override
  String get rideExportShareSubject => 'Chuyến đi xuất từ ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Tự động nhận diện chuyến đi';

  @override
  String get autoTrackingTileSubtitle =>
      'Ghi chuyến đi mà không cần bấm bắt đầu. Tốn khoảng 3–5% pin mỗi ngày khi bạn không chạy xe.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Hãy bật dịch vụ vị trí để ThrottleIQ nhận diện chuyến đi.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Cần quyền vị trí để nhận diện chuyến đi. Chạm CÀI ĐẶT, mở Vị trí, chọn \"Luôn luôn\" (Android: \"Luôn cho phép\"), rồi quay lại bật lại mục này.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ cần quyền vị trí trong nền để nhận diện chuyến đi. Chạm CÀI ĐẶT, mở Vị trí, chọn \"Luôn luôn\" (Android: \"Luôn cho phép\"), rồi quay lại bật lại mục này.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Không thể bắt đầu theo dõi trong nền trên thiết bị này.';

  @override
  String get bikeConfirmationTitle => 'Chuyến này đi xe nào?';

  @override
  String get bikeConfirmationBody =>
      'Chúng tôi tự động nhận diện chuyến này và ghi vào xe đang dùng của bạn. Hãy xác nhận để lịch nhắc bảo dưỡng luôn chính xác.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Đã cập nhật chuyến đi.';

  @override
  String get notAMotorcycleRideAction => 'Không phải đi xe máy';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Không phải đi xe máy?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Chuyến đi sẽ bị xóa và quãng đường được trừ khỏi xe, để lịch nhắc bảo dưỡng luôn chính xác. Bài đăng chia sẻ chuyến này (nếu có) cũng bị gỡ. Không thể hoàn tác.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Đã ghi vào $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Đổi xe';

  @override
  String get rideModeSoloLabel => 'Một mình';

  @override
  String get rideModeGroupLabel => 'Nhóm';

  @override
  String get rideModeInviteFriendsAction => 'Mời bạn bè';

  @override
  String get rideModeJoinByCodeAction => 'Tham gia bằng mã';

  @override
  String get joinRideByCodeTitle => 'Tham gia chuyến đi';

  @override
  String get joinRideByCodeSubtitle =>
      'Nhập mã 6 ký tự mà người tạo chuyến đi đã gửi cho bạn.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Tham gia';

  @override
  String get joinRideCodeInvalidFormat => 'Mã này có vẻ không hợp lệ.';

  @override
  String get joinRideGenericError =>
      'Không tham gia được chuyến đi này. Kiểm tra mã rồi thử lại.';

  @override
  String get shareRideCodeButtonTooltip => 'Chia sẻ mã chuyến đi';

  @override
  String get shareRideCodeTitle => 'Chia sẻ mã chuyến đi này';

  @override
  String get shareRideCodeSubtitle =>
      'Ai có mã này đều tham gia được khi chuyến đi còn đang diễn ra.';

  @override
  String get shareRideCodeCopyAction => 'Sao chép mã';

  @override
  String get shareRideCodeShareAction => 'Chia sẻ';

  @override
  String get shareRideCodeCopied => 'Đã sao chép mã';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Tham gia chuyến đi \"$rideName\" của mình trên ThrottleIQ nhé, dùng mã $code để vào!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Thẻ thông tin y tế quét được, dành cho người sơ cứu';

  @override
  String get safeQrIntro =>
      'Ai cũng quét được bằng camera điện thoại, không cần ứng dụng hay tài khoản. Hãy điền những gì bạn muốn người sơ cứu hoặc CSGT biết.';

  @override
  String get safeQrEmptyStateHint => 'Thêm nhóm máu ở dưới để tạo thẻ của bạn';

  @override
  String get safeQrMedicalInfoSection => 'Thông tin y tế';

  @override
  String get safeQrBloodGroupField => 'Nhóm máu';

  @override
  String get safeQrBloodGroupHint => 'vd: O+';

  @override
  String get safeQrAllergiesField => 'Dị ứng';

  @override
  String get safeQrConditionsField => 'Bệnh lý';

  @override
  String get safeQrMedicationsField => 'Thuốc đang dùng';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (liên hệ khẩn cấp đầu tiên của bạn) được tự động đưa vào.';
  }

  @override
  String get safeQrNoContactNote =>
      'Thêm một liên hệ khẩn cấp ở trên để tự động đưa vào thẻ này.';

  @override
  String get safeQrSaveAction => 'Lưu';

  @override
  String get safeQrSavedMessage => 'Đã lưu thông tin SafeQR.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Được lưu riêng tư vào tài khoản, nên vẫn còn khi bạn cài lại ứng dụng hoặc đổi điện thoại. Chỉ bạn xem được cho đến khi có người quét mã QR.';

  @override
  String get safeQrShareImageAction => 'Lưu hoặc chia sẻ ảnh QR';

  @override
  String get myQrTitle => 'Mã QR của tôi';

  @override
  String get myQrIntro =>
      'Biker quét mã này sẽ theo dõi bạn. Quét được bằng trình quét của ThrottleIQ hoặc camera điện thoại bất kỳ.';

  @override
  String get myQrShareAction => 'Chia sẻ';

  @override
  String get myQrSaveAction => 'Lưu ảnh';

  @override
  String myQrShareText(String link) {
    return 'Theo dõi mình trên ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'Đã lưu mã QR vào thư viện ảnh.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ không thể lưu vào thư viện ảnh. Hãy cho phép truy cập ảnh trong Cài đặt.';

  @override
  String get myQrImageFailed => 'Không tạo được ảnh mã QR của bạn.';

  @override
  String get scanQrAction => 'Quét QR';

  @override
  String get scanQrTitle => 'Quét QR của biker';

  @override
  String get scanQrHint =>
      'Hướng camera vào mã QR ThrottleIQ của biker khác để theo dõi họ.';

  @override
  String get scanQrTorch => 'Đèn pin';

  @override
  String get scanQrCameraDenied =>
      'Quyền camera đang tắt. Hãy cho phép trong Cài đặt để quét mã QR.';

  @override
  String get scanQrCameraError => 'Không mở được camera.';

  @override
  String followLinkFollowed(String name) {
    return 'Bạn đang theo dõi $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Bạn đã theo dõi $name rồi.';
  }

  @override
  String get followLinkSelf => 'Đây là mã QR của chính bạn.';

  @override
  String get followLinkInvalid => 'Đây không phải mã biker ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Đăng nhập để hoàn tất việc theo dõi biker này.';

  @override
  String get followLinkFailed =>
      'Không theo dõi được biker này. Kiểm tra kết nối rồi thử lại.';

  @override
  String get safeQrShareImageFailed => 'Không tạo được ảnh QR.';

  @override
  String get weatherUnavailableTooltip =>
      'Không có dữ liệu thời tiết cho chuyến này';

  @override
  String get weatherUnavailableLabel => 'Không rõ thời tiết';

  @override
  String get overspeedSettingTitle => 'Ngưỡng cảnh báo quá tốc độ';

  @override
  String get overspeedSettingSubtitle =>
      'Rung và cảnh báo trên màn hình khi vượt tốc độ này';

  @override
  String get alertFlashSettingTitle => 'Nháy bản đồ khi cảnh báo';

  @override
  String get alertFlashSettingSubtitle =>
      'Đổi màu màn hình lái khi phanh gấp, quá tốc độ hoặc mệt mỏi';

  @override
  String get iosAutoTrackingAdvisory =>
      'Để nhận diện chuyến đi không bị gián đoạn trên iOS, hãy để ThrottleIQ chạy nền, đừng vuốt tắt hẳn trong trình chuyển ứng dụng.';

  @override
  String get recentDetectionsTitle => 'Lịch sử tự nhận diện';

  @override
  String get recentDetectionsSubtitle =>
      'Xem lại các chuyến gần đây được tự động ghi hoặc bị bỏ qua';

  @override
  String get recentDetectionsEmpty => 'Chưa có lần tự nhận diện nào gần đây.';

  @override
  String get rejectionTooShort => 'Quãng đường quá ngắn';

  @override
  String get rejectionTooSlow => 'Tốc độ quá thấp để tính là chuyến đi';

  @override
  String get rejectionTooFewFixes => 'Không đủ điểm định vị GPS';

  @override
  String get rejectionNoMovement => 'Không thấy xe di chuyển';

  @override
  String get rideAlertHardBraking => 'Phanh nhẹ thôi';

  @override
  String get rideAlertRapidAccel => 'Lên ga đều tay thôi';

  @override
  String get rideAlertOverspeed => 'Chú ý tốc độ';

  @override
  String get rideAlertFatigue => 'Nghỉ chút đi bạn';

  @override
  String get liveShareAgainAction => 'Chia sẻ lại liên kết';

  @override
  String get liveShareStopAction => 'Dừng chia sẻ ngay';

  @override
  String get liveShareStopDescription =>
      'Liên kết sẽ ngừng hoạt động. Chuyến đi vẫn tiếp tục được ghi.';

  @override
  String get email => 'Email';

  @override
  String get emailRequired => 'Cần nhập email';

  @override
  String get invalidEmail => 'Email không hợp lệ';

  @override
  String get password => 'Mật khẩu';

  @override
  String get showPassword => 'Hiện mật khẩu';

  @override
  String get passwordTooShort => 'Mật khẩu quá ngắn';

  @override
  String get signIn => 'Đăng nhập';

  @override
  String get orDivider => 'hoặc';

  @override
  String get continueWithGoogle => 'Tiếp tục với Google';

  @override
  String get noAccountPrompt => 'Chưa có tài khoản? ';

  @override
  String get signUp => 'Đăng ký';

  @override
  String get welcomeBack => 'Chào mừng trở lại';

  @override
  String get signInSubtitle => 'Đăng nhập để tiếp tục ghi chuyến đi';

  @override
  String get startRide => 'Bắt đầu chuyến đi';

  @override
  String get autoTracking => 'Tự động ghi';

  @override
  String get maintenance => 'Bảo dưỡng';

  @override
  String get thatUsernameTakenTry =>
      'Tên người dùng này đã có người dùng, hãy thử tên khác.';

  @override
  String errorWithDetail(Object e) {
    return 'Lỗi: $e';
  }

  @override
  String get whatShouldWeCall => 'Chúng tôi nên gọi bạn là gì?';

  @override
  String get addFirstBike => 'Thêm chiếc xe đầu tiên';

  @override
  String get nameHandleSoCommunity =>
      'Tên và @tên người dùng để cộng đồng tìm thấy bạn.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ theo dõi chuyến đi và bảo dưỡng theo từng xe.';

  @override
  String get continueAction => 'Tiếp tục →';

  @override
  String get addBikeTakeTour => 'Thêm xe & xem hướng dẫn';

  @override
  String get backArrow => '← Quay lại';

  @override
  String get skipNow => 'Bỏ qua lúc này';

  @override
  String get fullName => 'Họ và tên *';

  @override
  String get eGRahimHossain => 'vd: Nguyễn Văn Nam';

  @override
  String get nameRequired => 'Cần nhập tên';

  @override
  String get username => 'Tên người dùng *';

  @override
  String get lettersNumbersUnderscore3 => 'Chữ cái, số, gạch dưới · 3–20 ký tự';

  @override
  String get n320CharactersLetters => '3-20 ký tự: chữ cái, số, gạch dưới';

  @override
  String get brand => 'Hãng *';

  @override
  String get model => 'Dòng xe *';

  @override
  String get year => 'Năm';

  @override
  String get engineCc => 'Dung tích (cc)';

  @override
  String get exitDemo => 'Thoát bản demo';

  @override
  String get yourInfo => 'Thông tin của bạn';

  @override
  String get yourBike => 'Xe của bạn';

  @override
  String get featureTour => 'Khám phá tính năng';

  @override
  String get createAccount => 'Tạo tài khoản';

  @override
  String get back => 'Quay lại';

  @override
  String get joinThrottleiq => 'Tham gia ThrottleIQ';

  @override
  String get trackEveryRideRemember => 'Ghi mọi chuyến đi, nhớ từng cây số';

  @override
  String get n6Characters => '6 ký tự trở lên';

  @override
  String get min6Characters => 'Tối thiểu 6 ký tự';

  @override
  String get confirmPassword => 'Xác nhận mật khẩu';

  @override
  String get passwordsDoNotMatch => 'Mật khẩu không khớp';

  @override
  String get signUpWithGoogle => 'Đăng ký bằng Google';

  @override
  String get alreadyHaveAccount => 'Đã có tài khoản? ';

  @override
  String get rideSmarterTrackDeeper => 'Lái thông minh hơn. Hiểu xe sâu hơn.';

  @override
  String get skipTour => 'Bỏ qua hướng dẫn';

  @override
  String get addBike => 'Thêm xe';

  @override
  String get active => 'ĐANG DÙNG';

  @override
  String get distance => 'QUÃNG ĐƯỜNG';

  @override
  String get directions => 'Chỉ đường';

  @override
  String get backTour => 'Về hướng dẫn';

  @override
  String get next => 'Tiếp →';

  @override
  String get closeGuide => 'Đóng hướng dẫn';

  @override
  String get throttleiqLiveRide => 'Chuyến đi trực tiếp trên ThrottleIQ';

  @override
  String get liveSharingStopped => 'Đã dừng chia sẻ trực tiếp';

  @override
  String get discardThisRide => 'Bỏ chuyến đi này?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance trong $duration sẽ bị xóa. Chuyến này sẽ không được lưu vào lịch sử và không thể khôi phục.';
  }

  @override
  String get keepRecording => 'Ghi tiếp';

  @override
  String get discard => 'Bỏ';

  @override
  String get liveSharing => 'Đang chia sẻ trực tiếp';

  @override
  String get turnShareLiveLocation => 'Bật & chia sẻ vị trí trực tiếp';

  @override
  String get distanceLabel => 'Quãng đường';

  @override
  String get avgSpeed => 'Tốc độ TB';

  @override
  String get confidence => 'Độ tin cậy';

  @override
  String get resume => 'Tiếp tục';

  @override
  String get pause => 'Tạm dừng';

  @override
  String get endRide => 'Kết thúc';

  @override
  String get discardRide => 'Bỏ chuyến đi';

  @override
  String get rideKeptFromLast => 'Chuyến đi còn lưu từ lần trước';

  @override
  String get resumeCarryDiscardIt =>
      'Chạm Tiếp tục để ghi tiếp, hoặc bỏ để bắt đầu chuyến mới.';

  @override
  String get crashDetected => 'PHÁT HIỆN VA CHẠM';

  @override
  String get okEmergencyContactsWill =>
      'Bạn ổn không? Nếu bạn không trả lời trước khi hết giờ, chuyến đi sẽ được lưu là nghi có va chạm. ThrottleIQ không liên hệ với ai thay bạn.';

  @override
  String get seconds => 'giây';

  @override
  String get imOk => 'TÔI ỔN';

  @override
  String get brakeCaps => 'PHANH';

  @override
  String get accelCaps => 'TĂNG TỐC';

  @override
  String get turnOnLocation => 'Bật vị trí';

  @override
  String get openAppSettings => 'Mở cài đặt ứng dụng';

  @override
  String get reportProblem => 'Báo sự cố';

  @override
  String get noBikeYet => 'Chưa có xe';

  @override
  String get addBikeRideThrottleiq =>
      'Thêm chiếc xe bạn đang đi để ThrottleIQ bắt đầu theo dõi.';

  @override
  String get addABike => 'Thêm xe';

  @override
  String get backgroundLocation => 'Vị trí trong nền';

  @override
  String get backgroundLocationRationale =>
      'Khi bật \"Tự động nhận diện chuyến đi\", ThrottleIQ thu thập vị trí của bạn để nhận diện và ghi các chuyến đi, ngay cả khi ứng dụng đã đóng hoặc không được sử dụng. Ứng dụng theo dõi chuyển động trước và chỉ bật GPS khi bạn đang di chuyển trên xe. Màn hình tiếp theo sẽ xin quyền vị trí \"Luôn cho phép\". Bạn có thể tắt bất cứ lúc nào trong Cài đặt.';

  @override
  String get notNow => 'Để sau';

  @override
  String get continueLabel => 'Tiếp tục';

  @override
  String get turnOnCaps => 'BẬT';

  @override
  String get settingsCaps => 'CÀI ĐẶT';

  @override
  String get close => 'Đóng';

  @override
  String get fetchingRoute => 'Đang tải lộ trình…';

  @override
  String get routeNotAvailable => 'Không có lộ trình';

  @override
  String get zoomIn => 'Phóng to';

  @override
  String get zoomOut => 'Thu nhỏ';

  @override
  String get recenterRoute => 'Căn giữa lộ trình';

  @override
  String get fullscreenMap => 'Bản đồ toàn màn hình';

  @override
  String get rideRecorded => 'Đã ghi chuyến đi';

  @override
  String get unknownDate => 'Không rõ ngày';

  @override
  String get savedCaps => 'ĐÃ LƯU';

  @override
  String get discardedCaps => 'ĐÃ BỎ';

  @override
  String get briefTripNotClassified =>
      'Di chuyển ngắn, không tính là chuyến đi';

  @override
  String get activeHours => 'Giờ hoạt động';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Chỉ nhận diện chuyến đi từ $startMinutes đến $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Nhận diện chuyến đi cả ngày.';

  @override
  String get fromLabel => 'Từ';

  @override
  String get untilLabel => 'Đến';

  @override
  String get startTimeMustBe => 'Giờ bắt đầu phải trước giờ kết thúc.';

  @override
  String get endRideQuestion => 'Kết thúc chuyến đi?';

  @override
  String get rideWillBeSaved => 'Chuyến đi của bạn sẽ được lưu.';

  @override
  String get shareRideAfterSaving => 'Chia sẻ chuyến đi sau khi lưu';

  @override
  String get keepRiding => 'Đi tiếp';

  @override
  String endRideCutIdle(String time) {
    return 'Kết thúc lúc $time, khi xe dừng';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Không tính $minutes phút cuối bạn đã rời xe.';
  }

  @override
  String get endRidePressHold => 'Kết thúc chuyến đi. Nhấn và giữ.';

  @override
  String get keepHolding => 'Tiếp tục giữ…';

  @override
  String get holdEndRide => 'Giữ để kết thúc';

  @override
  String get startRidePressHold => 'Bắt đầu chuyến đi. Nhấn và giữ.';

  @override
  String get goCaps => 'ĐI';

  @override
  String get holdCaps => 'GIỮ';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ đang ghi chuyến đi của bạn trong nền';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ đã nhận diện một chuyến đi và đang ghi';

  @override
  String get rideRecordingActive => 'Đang ghi chuyến đi';

  @override
  String get rideDetected => 'Đã nhận diện chuyến đi';

  @override
  String get recordingLocationOff =>
      'Vị trí đang tắt. Bật dịch vụ vị trí để bắt đầu chuyến đi.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ cần quyền vị trí để ghi chuyến đi. Hãy cấp quyền trong Cài đặt.';

  @override
  String get addBikeBeforeRecording => 'Hãy thêm xe trước khi ghi chuyến đi.';

  @override
  String get recordingStartFailed =>
      'Không bắt đầu được chuyến đi. Vui lòng thử lại.';

  @override
  String get aRider => 'Một biker';

  @override
  String get followUnnamedRider => 'biker này';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Không xem được vị trí trực tiếp: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Quyền vị trí đang tắt, nhóm không thấy được bạn. Bạn vẫn thấy được họ.';

  @override
  String locationUnavailable(Object e) {
    return 'Không có vị trí: $e';
  }

  @override
  String get leaveGroupRide => 'Rời chuyến đi nhóm?';

  @override
  String get othersStopSeeingPosition =>
      'Những người khác sẽ không thấy vị trí của bạn nữa. Chuyến đi của riêng bạn vẫn được ghi, hãy kết thúc trên màn hình chuyến đi.';

  @override
  String get stay => 'Ở lại';

  @override
  String get leave => 'Rời nhóm';

  @override
  String couldntLeave(Object e) {
    return 'Không rời được: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Quyền micro đang tắt, bạn vẫn nghe được cả nhóm.';

  @override
  String couldntStartRecording(Object e) {
    return 'Không bắt đầu ghi âm được: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Không gửi được tin nhắn thoại: $e';
  }

  @override
  String get groupRide => 'Chuyến đi nhóm';

  @override
  String get thisGroupRideNo => 'Chuyến đi nhóm này không còn nữa.';

  @override
  String get recordingReleaseSend => 'Đang ghi âm, thả tay để gửi';

  @override
  String playing(Object note) {
    return 'Đang phát $note…';
  }

  @override
  String get holdTalk => 'Giữ để nói';

  @override
  String get unmuteVoiceNotes => 'Bật tiếng tin nhắn thoại';

  @override
  String get muteVoiceNotes => 'Tắt tiếng tin nhắn thoại';

  @override
  String get nobodyThisRideYet => 'Chưa có ai trong chuyến này.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Đang đi: $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Đã mời: $pendingCount người đang chờ';
  }

  @override
  String get hasntJoinedYet => 'Chưa tham gia';

  @override
  String get groupRideNoPosition => 'chưa có vị trí';

  @override
  String get groupRidePositionAgeUnknown => 'không rõ vị trí từ lúc nào';

  @override
  String groupRideLastSeen(String ago) {
    return 'thấy lần cuối $ago';
  }

  @override
  String get groupRideShowEveryone => 'Xem mọi người trên bản đồ';

  @override
  String you(Object userName) {
    return '$userName (bạn)';
  }

  @override
  String get waitingFirstPosition => 'Đang chờ vị trí đầu tiên…';

  @override
  String get deleteSharedRide => 'Xóa chuyến đi đã chia sẻ?';

  @override
  String get thisRemovesItFrom =>
      'Chuyến này sẽ bị gỡ khỏi bảng tin với tất cả mọi người. Lịch sử chuyến đi trên máy bạn không bị ảnh hưởng.';

  @override
  String get sharedRideDeleteFailed =>
      'Không xóa được chuyến đi đã chia sẻ. Kiểm tra kết nối rồi thử lại.';

  @override
  String get sharedPostNotRemoved =>
      'Đã xóa chuyến đi nhưng chưa gỡ được bài chia sẻ. Hãy xóa bài trong Chuyến đi tôi chia sẻ khi có mạng.';

  @override
  String get delete => 'Xóa';

  @override
  String get mySharedRides => 'Chuyến đi tôi chia sẻ';

  @override
  String get haventSharedAnyRides => 'Bạn chưa chia sẻ chuyến đi nào';

  @override
  String get pinToProfile => 'Ghim lên hồ sơ';

  @override
  String get unpinFromProfile => 'Bỏ ghim khỏi hồ sơ';

  @override
  String get pinnedRidesHeading => 'Đã ghim';

  @override
  String get longestRideStat => 'chuyến dài nhất';

  @override
  String get dayStreakStat => 'chuỗi ngày';

  @override
  String pinLimitReached(int count) {
    return 'Bạn có thể ghim tối đa $count chuyến đi';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Không cập nhật được mục ghim: $error';
  }

  @override
  String get sharedRidesHeading => 'Chuyến đi đã chia sẻ';

  @override
  String get noSharedRidesYet => 'Chưa có chuyến đi nào được chia sẻ';

  @override
  String get notifications => 'Thông báo';

  @override
  String get noNotificationsYet => 'Chưa có thông báo';

  @override
  String couldntJoinRide(Object e) {
    return 'Không tham gia được chuyến đi: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · chạm để tham gia';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · chạm để xem';
  }

  @override
  String get anyoneThrottleiq => 'Mọi người trên ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Gồm cả những người theo dõi bạn sau này. Việc theo dõi không cần bạn phê duyệt.';

  @override
  String get routeEndsHiddenNote =>
      'Bản đồ ẩn khu vực quanh điểm đầu và điểm cuối chuyến đi, nhưng vùng ẩn chỉ là gần đúng, không phải ranh giới chính xác.';

  @override
  String get ridersFollowEachOther => 'Biker theo dõi lẫn nhau với bạn';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Bạn có thể thêm tối đa $maxRidePhotos ảnh. Hãy xóa bớt một ảnh để thêm ảnh khác.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Mỗi chuyến chỉ $maxRidePhotos ảnh, đã giữ $remaining ảnh đầu tiên.';
  }

  @override
  String get rideShared => 'Đã chia sẻ chuyến đi';

  @override
  String get savedWellPostIt =>
      'Đã lưu, chúng tôi sẽ đăng khi bạn có mạng trở lại';

  @override
  String failedShareRide(Object e) {
    return 'Không chia sẻ được chuyến đi: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Thêm tối đa $maxRidePhotos ảnh chuyến đi hoặc ảnh xe';
  }

  @override
  String get shareRide => 'Chia sẻ chuyến';

  @override
  String get saySomethingAboutThis => 'Viết vài dòng về chuyến này';

  @override
  String get sharePreviewLabel => 'Bài đăng sẽ trông thế này';

  @override
  String get photosOptional => 'Ảnh (không bắt buộc)';

  @override
  String get whoCanSeeThis => 'Ai xem được';

  @override
  String get saveAsRoute => 'Lưu thành lộ trình';

  @override
  String get routeSavedMyRoutes => 'Đã lưu vào Lộ trình của tôi!';

  @override
  String failedPostComment(Object e) {
    return 'Không gửi được bình luận: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Không bình chọn được: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Không lưu được lộ trình: $e';
  }

  @override
  String get rideDetails => 'Chi tiết chuyến đi';

  @override
  String get rideNotFoundRemoved => 'Không tìm thấy chuyến đi hoặc đã bị gỡ';

  @override
  String get reportRide => 'Báo cáo chuyến đi';

  @override
  String get noGpsTrackAvailable => 'Chuyến này không có dữ liệu GPS';

  @override
  String get speedPerformanceDetails => 'Chi tiết tốc độ & hiệu suất';

  @override
  String get maxSpeed => 'Tốc độ tối đa';

  @override
  String get duration => 'Thời gian';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount điểm GPS',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Bắt đầu: ';

  @override
  String get finishColon => 'Kết thúc: ';

  @override
  String get ridePhotos => 'Ảnh chuyến đi';

  @override
  String get upvote => 'Tán thành';

  @override
  String get downvote => 'Không tán thành';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments bình luận',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Chưa có bình luận. Hãy là người đầu tiên!';

  @override
  String get addComment => 'Thêm bình luận...';

  @override
  String get send => 'Gửi';

  @override
  String get searchRidersForums => 'Tìm biker và diễn đàn';

  @override
  String get messages => 'Tin nhắn';

  @override
  String get feed => 'Bảng tin';

  @override
  String get forums => 'Diễn đàn';

  @override
  String get peopleTabLabel => 'Mọi người';

  @override
  String get ridingNowSectionTitle => 'ĐANG CHẠY XE';

  @override
  String get searchRidersHint => 'Tìm biker theo tên hoặc @tên người dùng';

  @override
  String get notFollowingAnyoneYet =>
      'Bạn chưa theo dõi ai. Tìm ở trên để kết nối với biker khác.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Không tìm thấy gì cho \"$query\".\nThử tên, @tên người dùng, email hoặc tên diễn đàn.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Không tìm được biker: $error';
  }

  @override
  String get noRidersMatchThat => 'Không có biker nào khớp.';

  @override
  String couldntSearchForums(Object error) {
    return 'Không tìm được diễn đàn: $error';
  }

  @override
  String get noForumsMatchThat => 'Không có diễn đàn nào khớp.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount người theo dõi',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount bài viết',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Biker bạn theo dõi chưa đăng gì';

  @override
  String get noRidesYet => 'Chưa có chuyến đi nào';

  @override
  String get searchRidersAboveFollow =>
      'Tìm biker ở trên và theo dõi họ để có bài viết ở đây.';

  @override
  String get shareRideFromIts =>
      'Chia sẻ một chuyến đi từ màn hình tổng kết để mở hàng nhé.';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get youreAllCaughtUp => 'Bạn đã xem hết rồi';

  @override
  String get details => 'Chi tiết';

  @override
  String get noCommentsYet => 'Chưa có bình luận';

  @override
  String get following => 'Đang theo dõi';

  @override
  String get follow => 'Theo dõi';

  @override
  String get rideWithFriends => 'Đi cùng bạn bè';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return 'Đã chọn $selectedCount/$maxGroupRideFriends';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Chọn $minGroupRideFriends–$maxGroupRideFriends biker. Chuyến đi của bạn được ghi ngay; họ tham gia từ thông báo.';
  }

  @override
  String get usernameEmail => 'Tên, @tên người dùng hoặc email';

  @override
  String get startGroupRide => 'Bắt đầu đi nhóm';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Bắt đầu đi nhóm với $selectedCount người';
  }

  @override
  String get searchByUsernameEmail =>
      'Tìm theo tên, @tên người dùng hoặc email';

  @override
  String get noRidersFound => 'Không tìm thấy biker nào';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Chuyến đi nhóm của $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Không bắt đầu được chuyến đi nhóm: $e';
  }

  @override
  String get signCreateForum => 'Đăng nhập để tạo diễn đàn.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Không tạo được diễn đàn: $e';
  }

  @override
  String get createForum => 'Tạo diễn đàn';

  @override
  String get eGSundayBreakfast => 'vd: Chạy xe ăn sáng Chủ nhật';

  @override
  String get descriptionOptional => 'Mô tả (không bắt buộc)';

  @override
  String get whatsThisForumAbout => 'Diễn đàn này nói về gì?';

  @override
  String get youllBeAbleModerate =>
      'Bạn có thể kiểm duyệt bài viết ở đây và thêm biker khác làm quản trị viên.';

  @override
  String get create => 'Tạo';

  @override
  String failedPostReply(Object e) {
    return 'Không gửi được trả lời: $e';
  }

  @override
  String get post => 'Đăng';

  @override
  String get postNotFound => 'Không tìm thấy bài viết';

  @override
  String get noRepliesYetBe =>
      'Chưa có trả lời. Hãy là người đầu tiên giúp bạn ấy.';

  @override
  String get writeReply => 'Viết trả lời...';

  @override
  String get forum => 'Diễn đàn';

  @override
  String get unfollow => 'Bỏ theo dõi';

  @override
  String get manageMaintainers => 'Quản lý quản trị viên';

  @override
  String get newPost => 'Bài viết mới';

  @override
  String get noPostsYet => 'Chưa có bài viết';

  @override
  String get beFirstAskQuestion =>
      'Hãy là người đầu tiên đặt câu hỏi hoặc chia sẻ gì đó.';

  @override
  String get title => 'Tiêu đề';

  @override
  String get titleRequired => 'Cần nhập tiêu đề';

  @override
  String get whatsGoing => 'Bạn muốn chia sẻ điều gì?';

  @override
  String get saySomethingBeforePosting => 'Hãy viết gì đó trước khi đăng';

  @override
  String get couldntRecordVoteCheck =>
      'Chưa ghi nhận được bình chọn. Kiểm tra kết nối rồi thử lại.';

  @override
  String get deletePostQuestion => 'Xóa bài viết?';

  @override
  String get thisRemovesPostIts =>
      'Bài viết và các trả lời sẽ bị gỡ khỏi diễn đàn. Không thể hoàn tác.';

  @override
  String couldNotDelete(Object e) {
    return 'Không xóa được: $e';
  }

  @override
  String get deletePost => 'Xóa bài viết';

  @override
  String get reportPost => 'Báo cáo bài viết';

  @override
  String fromUser(Object displayName) {
    return 'từ $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Không cập nhật được quản trị viên: $e';
  }

  @override
  String get maintainers => 'Quản trị viên';

  @override
  String get maintainersCanDeletePosts =>
      'Quản trị viên có thể xóa bài viết và trả lời trong diễn đàn này.';

  @override
  String get noMaintainersYet => 'Chưa có quản trị viên.';

  @override
  String get remove => 'Gỡ';

  @override
  String get addByRiderUid => 'Thêm bằng UID của biker';

  @override
  String couldNotOpenForum(Object e) {
    return 'Không mở được diễn đàn: $e';
  }

  @override
  String get yourBikes => 'Xe của bạn';

  @override
  String get addBikeGarageSee =>
      'Thêm xe vào Nhà xe để thấy diễn đàn của xe ở đây.';

  @override
  String get riderForums => 'Diễn đàn biker';

  @override
  String get noRiderMadeForums =>
      'Chưa có diễn đàn nào do biker tạo. Hãy tạo cái đầu tiên.';

  @override
  String get findForum => 'Tìm diễn đàn';

  @override
  String get searchBrandEG => 'Tìm hãng xe, vd: Yamaha';

  @override
  String get searchForums => 'Tìm diễn đàn';

  @override
  String get brands => 'Hãng xe';

  @override
  String get topics => 'Chủ đề';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount bài viết',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount người theo dõi',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Cài đặt thông báo';

  @override
  String get newMessage => 'Tin nhắn mới';

  @override
  String get newMessageTitle => 'Tin nhắn mới';

  @override
  String get noMessagesYet => 'Chưa có tin nhắn';

  @override
  String get startConversation => 'Bắt đầu trò chuyện';

  @override
  String get loading => 'Đang tải...';

  @override
  String get sayHi => 'Chào một tiếng nào!';

  @override
  String get searchRiderByUsername =>
      'Tìm biker theo tên, @tên người dùng hoặc email...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Không tìm thấy biker nào cho \"$text\"';
  }

  @override
  String get retry => 'Thử lại';

  @override
  String get chat => 'Trò chuyện';

  @override
  String get cantMessageThisRider => 'Bạn không thể nhắn tin cho biker này';

  @override
  String get deletedRider => 'Biker đã xóa tài khoản';

  @override
  String get chatPeerDeleted => 'Biker này đã xóa tài khoản';

  @override
  String get messageDeleted => 'Tin nhắn đã bị xóa';

  @override
  String get messageHint => 'Nhắn tin...';

  @override
  String get spamMisleading => 'Spam hoặc gây hiểu lầm';

  @override
  String get harassmentBullying => 'Quấy rối hoặc bắt nạt';

  @override
  String get hateSpeech => 'Ngôn từ thù ghét';

  @override
  String get inappropriateContent => 'Nội dung không phù hợp';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Đã gửi báo cáo. Chúng tôi sẽ sớm xem xét.';

  @override
  String failedSubmitReport(Object e) {
    return 'Không gửi được báo cáo: $e';
  }

  @override
  String get report => 'Báo cáo';

  @override
  String get whyReportingThis => 'Vì sao bạn báo cáo nội dung này?';

  @override
  String get reportReviewPromise =>
      'Mỗi báo cáo đều được người thật đọc trong vòng 24 giờ. Tên của bạn không hiển thị cho biker bị báo cáo.';

  @override
  String get communityRules => 'Quy tắc cộng đồng';

  @override
  String get additionalDetailsOptional => 'Chi tiết thêm (không bắt buộc)';

  @override
  String get submitReport => 'Gửi báo cáo';

  @override
  String get audiencePublic => 'Công khai';

  @override
  String get audienceFollowers => 'Người theo dõi';

  @override
  String get audienceMutual => 'Theo dõi nhau';

  @override
  String get selfHarm => 'Tự làm hại bản thân';

  @override
  String get otherReason => 'Khác';

  @override
  String followMyRideLive(String url) {
    return 'Theo dõi trực tiếp chuyến đi của mình: $url';
  }

  @override
  String get logServiceTitle => 'Ghi bảo dưỡng';

  @override
  String get serviceType => 'Loại bảo dưỡng';

  @override
  String get whatDidService => 'Bạn đã bảo dưỡng gì? *';

  @override
  String get eGRadiatorFlush => 'vd: Súc két nước';

  @override
  String get nameService => 'Đặt tên hạng mục bảo dưỡng';

  @override
  String get odometerKm => 'ODO (km) *';

  @override
  String get requiredField => 'Bắt buộc';

  @override
  String get invalidNumber => 'Số không hợp lệ';

  @override
  String get odometerSyncFailed => 'Không đồng bộ được ODO. Vui lòng thử lại.';

  @override
  String get visitSaveFailed =>
      'Không lưu được lần bảo dưỡng. Vui lòng thử lại.';

  @override
  String get costOptional => 'Chi phí (không bắt buộc)';

  @override
  String get notesOptional => 'Ghi chú (không bắt buộc)';

  @override
  String configuredSpec(Object specNote) {
    return 'Thông số đã đặt: $specNote';
  }

  @override
  String get eGOctane95 => 'vd: RON 95, đổ 12L, cây xăng gần nhà...';

  @override
  String get eGUsedMotul => 'vd: Dùng nhớt Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Chèn thông số: $specNote';
  }

  @override
  String get saveServiceLog => 'Lưu lần bảo dưỡng';

  @override
  String get yourMotorcycle => 'Xe của bạn';

  @override
  String get setupMaintenance => 'Thiết lập bảo dưỡng';

  @override
  String get editTrackedChecks => 'Sửa hạng mục theo dõi';

  @override
  String get skip => 'Bỏ qua';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Bạn muốn theo dõi gì cho $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Chọn các bộ phận bạn muốn ThrottleIQ theo dõi. Chúng tôi sẽ tính độ hao mòn theo ODO và nhắc bạn trước khi đến hạn bảo dưỡng.';

  @override
  String get recommended => 'Đề xuất';

  @override
  String get selectAll => 'Chọn tất cả';

  @override
  String get clear => 'Bỏ chọn';

  @override
  String trackChecks(Object enabledCount) {
    return 'Theo dõi $enabledCount hạng mục';
  }

  @override
  String get savePreferences => 'Lưu tùy chọn';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory/$categoryItemsCount đang bật';
  }

  @override
  String get noActiveBike => 'Chưa chọn xe đang dùng';

  @override
  String get addMotorcycleGarageTrack =>
      'Thêm xe vào Nhà xe để theo dõi bảo dưỡng.';

  @override
  String get syncOdo => 'Đồng bộ ODO';

  @override
  String get customize => 'Tùy chỉnh';

  @override
  String get log => 'Ghi';

  @override
  String get resetServiceLog => 'Đặt lại sổ bảo dưỡng';

  @override
  String get trackedChecks => 'Hạng mục theo dõi';

  @override
  String monitored(Object remindersCount) {
    return 'Đang theo dõi $remindersCount';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Tất cả ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Cần chú ý ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'Ổn ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Chưa theo dõi hạng mục nào. Chạm \"Tùy chỉnh\" ở trên để chọn.';

  @override
  String get noChecksMatchingThis => 'Không có hạng mục nào khớp bộ lọc này.';

  @override
  String get serviceHistory => 'Lịch sử bảo dưỡng';

  @override
  String total(Object totalCost) {
    return 'Tổng: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Chưa ghi lần bảo dưỡng nào.';

  @override
  String get whenServiceBikeLog =>
      'Khi bảo dưỡng xe, hãy ghi vào đây để tính lại chu kỳ.';

  @override
  String get switchBike => 'Đổi xe';

  @override
  String get switchAction => 'Đổi';

  @override
  String get immediateMaintenanceAttentionRecommended => 'Nên bảo dưỡng ngay';

  @override
  String get upcomingScheduledMaintenance => 'Sắp đến lịch bảo dưỡng';

  @override
  String get allSystemsNominal => 'Mọi thứ đều ổn';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Cả $total bộ phận theo dõi đều trong tình trạng tốt';
  }

  @override
  String get dueSoonTitle => 'Sắp đến hạn';

  @override
  String get whatWouldLikeMaintain => 'Bạn muốn bảo dưỡng những gì?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Không phải ai cũng muốn theo dõi mọi thứ. Chọn những mục bạn quan tâm cho $displayName, hoặc chạm để sửa chu kỳ và thêm thông số (hãng nhớt, ngày/kích cỡ lốp):';
  }

  @override
  String get essentials4 => 'Thiết yếu (4)';

  @override
  String get all8Items => 'Cả 8 mục';

  @override
  String get savingPreferences => 'Đang lưu tùy chọn...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Bắt đầu theo dõi ($enabledCount mục)';
  }

  @override
  String get seeAll20Checks =>
      'Xem tất cả hơn 20 hạng mục & thiết lập nâng cao';

  @override
  String get dueSoon => 'Sắp đến hạn';

  @override
  String intervalEvery(Object imperial) {
    return 'Mỗi $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Lần cuối: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded =>
      'Chưa ghi lần bảo dưỡng nào trước đây';

  @override
  String get edit => 'Sửa';

  @override
  String get deleteLog => 'Xóa bản ghi';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Bạn có chắc muốn xóa bản ghi $displayLabel này?';
  }

  @override
  String get trackDashboard => 'Theo dõi trên bảng tổng quan';

  @override
  String get calculateWearMonitorInterval =>
      'Tính độ hao mòn và theo dõi chu kỳ';

  @override
  String get serviceInterval => 'Chu kỳ bảo dưỡng';

  @override
  String intervalDistanceKm(String unit) {
    return 'Chu kỳ quãng đường ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Nhập một số dương';

  @override
  String get specificationsExtraInfo => 'Thông số & thông tin thêm';

  @override
  String get optionalText => 'Không bắt buộc';

  @override
  String get specsOilGradeTyre => 'Thông số (cấp nhớt, kích cỡ & ngày lốp...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Hiện trên thẻ bảo dưỡng để tra nhanh.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Đã đồng bộ ODO thành $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Đồng bộ ODO';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Khớp ThrottleIQ với $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Bạn đã chạy xe mà không bật ghi hoặc không mang điện thoại? Hãy chụp mặt đồng hồ xe hoặc nhập số hiện tại ở dưới.';

  @override
  String get scanningInstrumentCluster => 'Đang quét mặt đồng hồ...';

  @override
  String get takePhoto => 'Chụp ảnh';

  @override
  String get fromPhotos => 'Từ thư viện ảnh';

  @override
  String get currentAppOdometer => 'ODO hiện tại trong ứng dụng:';

  @override
  String get physicalInstrumentClusterReading => 'Số ODO trên đồng hồ xe *';

  @override
  String get enterValidPositiveNumber => 'Nhập số dương hợp lệ';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit (đã tính phần chạy không ghi)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return 'Giảm $delta $unit (hiệu chỉnh mốc ban đầu)';
  }

  @override
  String get confirmSyncOdometer => 'Xác nhận & đồng bộ ODO';

  @override
  String get resetSelectedItems => 'Đặt lại các mục đã chọn?';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" sẽ được ghi là đã bảo dưỡng hôm nay tại ODO hiện tại của xe, và hạn tiếp theo được tính lại. Lịch sử cũ vẫn được giữ.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount mục sẽ được ghi là đã bảo dưỡng hôm nay tại ODO hiện tại của xe, và hạn tiếp theo được tính lại. Lịch sử cũ vẫn được giữ.';
  }

  @override
  String get reset => 'Đặt lại';

  @override
  String get n1ItemResetServiced => 'Đã đặt lại 1 mục: bảo dưỡng hôm nay.';

  @override
  String itemsResetServicedToday(Object count) {
    return 'Đã đặt lại $count mục: bảo dưỡng hôm nay.';
  }

  @override
  String get resetServiceLogTitle => 'Đặt lại sổ bảo dưỡng';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Đánh dấu những gì bạn vừa bảo dưỡng trên $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Các mục đã chọn được ghi là đã bảo dưỡng hôm nay tại ODO hiện tại, và hạn tiếp theo được tính lại. Không có gì bị xóa.';

  @override
  String get noTrackedChecksYet =>
      'Chưa có hạng mục theo dõi. Hãy thiết lập trong \"Tùy chỉnh\" trước.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return 'Đã chọn $selectedCount/$remindersCount';
  }

  @override
  String get selectItemsReset => 'Chọn mục để đặt lại';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Lần cuối cách đây $kmSinceService $unit';
  }

  @override
  String get cropBikePhoto => 'Cắt ảnh xe';

  @override
  String get bikeAdded => 'Đã thêm xe.';

  @override
  String get setServiceIntervals => 'Đặt chu kỳ bảo dưỡng';

  @override
  String get editBike => 'Sửa thông tin xe';

  @override
  String get addPhoto => 'Thêm ảnh';

  @override
  String get crop => 'Cắt';

  @override
  String get replace => 'Thay';

  @override
  String odometerReadingKm(String unit) {
    return 'Số ODO ($unit)';
  }

  @override
  String get bikeColor => 'Màu xe';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get bikeNotFound => 'Không tìm thấy xe';

  @override
  String archived(Object displayName) {
    return '$displayName (đã lưu trữ)';
  }

  @override
  String get discussThisBike => 'Thảo luận về xe này';

  @override
  String get unarchiveBike => 'Bỏ lưu trữ xe';

  @override
  String get archiveDeleteBike => 'Lưu trữ hoặc xóa xe';

  @override
  String get totalDistance => 'Tổng quãng đường';

  @override
  String get totalRides => 'Tổng số chuyến';

  @override
  String get odometer => 'ODO';

  @override
  String get engine => 'Động cơ';

  @override
  String get rideHistory => 'Lịch sử chuyến đi';

  @override
  String get importGpxAction => 'Nhập GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Đã nhập chuyến đi: $distance. Quãng đường này được cộng vào xe.';
  }

  @override
  String get gpxImportTooLarge =>
      'Tệp quá lớn để nhập (tối đa 10 MB hoặc 100.000 điểm).';

  @override
  String get gpxImportNotGpx => 'Đây không phải tệp GPX.';

  @override
  String get gpxImportNoTrack =>
      'Tệp GPX này không có dữ liệu đường đi kèm thời gian để nhập.';

  @override
  String get gpxImportOverlapsRide =>
      'Bạn đã có một chuyến đi vào thời gian này nên tệp không được nhập.';

  @override
  String get noRidesYetThis => 'Xe này chưa có chuyến đi nào';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Gỡ $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'Lưu trữ sẽ ẩn xe này khỏi Nhà xe và danh sách chọn xe. Sau 90 ngày, xe cùng mọi chuyến đi và sổ ghi của xe sẽ bị xóa vĩnh viễn. Trước lúc đó, bạn có thể bỏ lưu trữ.';

  @override
  String get deleteBikeAllIts => 'Xóa xe và mọi chuyến đi của xe';

  @override
  String get archiveBikeKeepRides => 'Lưu trữ xe (giữ chuyến đi)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Không lưu trữ được xe này: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Không xóa được xe này: $e';
  }

  @override
  String get bikeBackGarage => 'Xe đã trở lại Nhà xe';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Không bỏ lưu trữ được xe này: $e';
  }

  @override
  String get deleteBikeQuestion => 'Xóa xe và mọi chuyến đi của xe?';

  @override
  String get usingDefaultServiceIntervals =>
      'Đang dùng chu kỳ bảo dưỡng mặc định';

  @override
  String get serviceMaintenance => 'Chăm sóc & bảo dưỡng';

  @override
  String nextSummary(Object summary) {
    return 'Tiếp theo: $summary';
  }

  @override
  String get intervals => 'Chu kỳ';

  @override
  String get viewAll => 'Xem tất cả';

  @override
  String get yourBikesTitle => 'Xe của bạn';

  @override
  String get viewProfile => 'Xem hồ sơ';

  @override
  String get myPlaces => 'Địa điểm của tôi';

  @override
  String get noBikesYet => 'Chưa có xe nào';

  @override
  String get addFirstBikeGet => 'Thêm chiếc xe đầu tiên để bắt đầu';

  @override
  String get setActive => 'Dùng xe này';

  @override
  String get totalLower => 'tổng';

  @override
  String get ridesLower => 'chuyến';

  @override
  String get lastRide => 'chuyến gần nhất';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Xe đã lưu trữ ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount chuyến · $totalDistanceM';
  }

  @override
  String get unarchive => 'Bỏ lưu trữ';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Xe ngủ đông ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Đã tạm dừng nhắc';

  @override
  String get hibernatedRemindersPausedLong =>
      'Đang ngủ đông: lịch nhắc bảo dưỡng tạm dừng. Đánh thức xe để xem mục nào đến hạn; các mục theo thời gian sẽ chạy tiếp từ lúc tạm dừng.';

  @override
  String get wakeBike => 'Đánh thức';

  @override
  String get hibernateBike => 'Ngủ đông';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (ngủ đông)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Cho $bikeName ngủ đông?';
  }

  @override
  String get hibernateBikeBody =>
      'Dành cho xe để lâu không chạy, ví dụ khi đang làm lại máy. Không có gì bị xóa: chuyến đi, câu chuyện, sổ ghi và ảnh vẫn còn. Xe sẽ rời danh sách Nhà xe và phần chọn xe, mọi lịch nhắc bảo dưỡng đều tạm dừng. Đánh thức xe bất cứ lúc nào từ \"Xe ngủ đông\" ở cuối Nhà xe; các mục theo thời gian sẽ chạy tiếp từ lúc tạm dừng.';

  @override
  String get bikeHibernatedSnack => 'Xe đã ngủ đông. Tạm dừng nhắc.';

  @override
  String get myFollowers => 'Người theo dõi tôi';

  @override
  String get onlyMe => 'Chỉ mình tôi';

  @override
  String get blockedUsers => 'Người dùng đã chặn';

  @override
  String get noBlockedUsers => 'Chưa chặn người dùng nào';

  @override
  String get errorLoadingUser => 'Lỗi khi tải người dùng';

  @override
  String get unknownUser => 'Người dùng không xác định';

  @override
  String get unblock => 'Bỏ chặn';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Không lưu được hồ sơ: $e';
  }

  @override
  String get editProfile => 'Sửa hồ sơ';

  @override
  String get displayName => 'Tên hiển thị';

  @override
  String get nickname => 'Biệt danh';

  @override
  String get shownCardsFeed => 'Hiện trên thẻ & bảng tin';

  @override
  String get usernameField => 'Tên người dùng';

  @override
  String get n320LettersNumbers => '3-20 chữ cái, số hoặc gạch dưới';

  @override
  String get bio => 'Giới thiệu';

  @override
  String get whoCanSeeProfile => 'Ai xem được hồ sơ của tôi';

  @override
  String get everyone => 'Mọi người';

  @override
  String get mutuals => 'Theo dõi nhau';

  @override
  String get whoCanSeeBikes => 'Ai xem được xe của tôi';

  @override
  String get garageProfileSeparateFrom =>
      'Nhà xe trên hồ sơ của bạn. Tách biệt với quyền xem hồ sơ.';

  @override
  String get tellRidersAboutYourself => 'Giới thiệu về bạn với các biker khác';

  @override
  String get goodBioGetsMore =>
      'Giới thiệu hay sẽ giúp bạn có thêm người theo dõi.';

  @override
  String get eGFzS =>
      'vd: \"Chạy FZ-S ở Hà Nội. Cuối tuần đi phượt. Mê cà phê & cua đèo.\"';

  @override
  String get saveBio => 'Lưu giới thiệu';

  @override
  String get privacySafety => 'Quyền riêng tư & an toàn';

  @override
  String get manageAccountsHaveBlocked => 'Quản lý các tài khoản bạn đã chặn';

  @override
  String get seeDemoFeatureTour => 'Xem demo & hướng dẫn tính năng';

  @override
  String get replayInteractiveFeatureGuides =>
      'Xem lại hướng dẫn tương tác về tính năng và an toàn';

  @override
  String get sendBugReport => 'Gửi báo lỗi';

  @override
  String get somethingBrokenLetTeam => 'Có gì trục trặc? Hãy báo cho chúng tôi';

  @override
  String get deleteAccount => 'Xóa tài khoản';

  @override
  String get deleteAccountQuestion => 'Xóa tài khoản?';

  @override
  String get thisActionIrreversibleAll =>
      'Không thể hoàn tác. Thông tin đăng nhập và mọi dữ liệu lưu trên điện thoại này sẽ bị xóa ngay. Dữ liệu trên đám mây (hồ sơ, chuyến đi và dữ liệu GPS, xe, liên hệ khẩn cấp, bài viết và tin nhắn) được xóa thủ công trong vòng 30 ngày kể từ khi bạn yêu cầu. Để yêu cầu, hãy gửi email đến hello@blankframe.tech từ địa chỉ bạn đã dùng để đăng ký.';

  @override
  String get deletePermanently => 'Xóa vĩnh viễn';

  @override
  String get deletingAccount => 'Đang xóa tài khoản...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Lỗi khi xóa tài khoản: $e';
  }

  @override
  String get syncIssues => 'Lỗi đồng bộ';

  @override
  String get n1UpdateCouldntBe => '1 cập nhật chưa gửi được';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count cập nhật chưa gửi được';
  }

  @override
  String get rideShare => 'Chia sẻ chuyến đi';

  @override
  String get endingLiveShare => 'Kết thúc chia sẻ trực tiếp';

  @override
  String get maintenanceLog => 'Bản ghi bảo dưỡng';

  @override
  String get cloudUpdate => 'Cập nhật đám mây';

  @override
  String get everythingSynced => 'Mọi thứ đã được đồng bộ';

  @override
  String get synced => 'Đã đồng bộ';

  @override
  String get couldntSyncYetWell =>
      'Chưa đồng bộ được. Chúng tôi sẽ tiếp tục thử trong nền.';

  @override
  String get discardThisUpdate => 'Bỏ cập nhật này?';

  @override
  String get itWontBeSent => 'Cập nhật sẽ không được gửi. Không thể hoàn tác.';

  @override
  String get signViewProfile => 'Đăng nhập để xem hồ sơ của bạn';

  @override
  String get userBlocked => 'Đã chặn người dùng';

  @override
  String get reportUser => 'Báo cáo người dùng';

  @override
  String get blockUser => 'Chặn người dùng';

  @override
  String couldntBlockRider(String error) {
    return 'Không chặn được biker này: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Liên kết có mật khẩu (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Mọi chuyến đi đều chia sẻ tới /r/@username, và liên kết giữ lại điểm kết thúc của chuyến gần nhất (tiện khi bạn đánh rơi điện thoại). Chỉ người có mật khẩu của bạn mới mở được. Mặc định tắt. Nút Chia sẻ trong chuyến đi vẫn tạo liên kết dùng cho một chuyến.';

  @override
  String get publicLiveLinkPasswordTitle => 'Mật khẩu liên kết';

  @override
  String get publicLiveLinkPasswordBody =>
      'Ai mở liên kết của bạn đều phải nhập mật khẩu này. Dùng ít nhất 12 ký tự và chỉ chia sẻ với người bạn tin tưởng. Mật khẩu mới sẽ vô hiệu hóa mật khẩu cũ. Chuyến đi hiện trực tiếp từ chuyến tiếp theo.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Dùng ít nhất 12 ký tự.';

  @override
  String get publicLiveLinkChangePassword => 'Đổi mật khẩu';

  @override
  String get publicLiveLinkSave => 'Lưu';

  @override
  String get audienceAnyFollower => 'Ai theo dõi bạn đều xem được';

  @override
  String get tapEditFinishSetting => 'Chạm Sửa để hoàn tất thiết lập hồ sơ';

  @override
  String get riderNotFound => 'Không tìm thấy biker';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Đồng hành cùng chúng tôi từ $createdAt';
  }

  @override
  String get followersLabel => 'người theo dõi';

  @override
  String get followingLabel => 'đang theo dõi';

  @override
  String get message => 'Nhắn tin';

  @override
  String get totalDistanceLower => 'tổng quãng đường';

  @override
  String get ridesLogged => 'chuyến đã ghi';

  @override
  String get badges => 'Huy hiệu';

  @override
  String get noBadgesEarnedYet => 'Chưa đạt huy hiệu nào';

  @override
  String get myGarageLower => 'Nhà xe của tôi';

  @override
  String get garage => 'Nhà xe';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Ai xem được xe của tôi — đổi trong phần Sửa';

  @override
  String get thisProfilePrivate => 'Hồ sơ này ở chế độ riêng tư';

  @override
  String get youreOffline => 'Bạn đang ngoại tuyến';

  @override
  String get couldntLoadProfile => 'Không tải được hồ sơ';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đặt lại $count mục',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides chuyến đi',
    );
    return 'Thao tác này xóa vĩnh viễn $_temp0, các lộ trình của chúng và sổ bảo dưỡng của xe này, trên điện thoại này và trên đám mây. Nhập \"$expected\" để xác nhận.';
  }

  @override
  String get svcTypeOilChange => 'Thay nhớt';

  @override
  String get svcTypeAirFilter => 'Lọc gió';

  @override
  String get svcTypeChain => 'Dưỡng sên';

  @override
  String get svcTypeTire => 'Kiểm tra lốp';

  @override
  String get svcTypeRadiatorCoolant => 'Két nước / Nước mát';

  @override
  String get svcTypeFrontDiscPads => 'Má phanh đĩa trước';

  @override
  String get svcTypeRearDrumPads => 'Má phanh tang trống sau';

  @override
  String get svcTypeBrakeFluid => 'Dầu phanh';

  @override
  String get svcTypeSparkPlug => 'Bugi';

  @override
  String get svcTypeBattery => 'Ắc quy';

  @override
  String get svcTypeValveClearance => 'Khe hở xupap';

  @override
  String get svcTypeClutchCable => 'Dây côn';

  @override
  String get svcTypeSuspension => 'Phuộc';

  @override
  String get svcTypeOilFilter => 'Lọc nhớt';

  @override
  String get svcTypeChainTension => 'Độ chùng & căng sên';

  @override
  String get svcTypeBrakeRotors => 'Đĩa phanh';

  @override
  String get svcTypeForkSeals => 'Dầu & phớt phuộc trước';

  @override
  String get svcTypeWheelBearings => 'Bạc đạn bánh xe';

  @override
  String get svcTypeDriveBelt => 'Dây curoa';

  @override
  String get svcTypeThrottleCables => 'Tay ga & dây cáp';

  @override
  String get svcTypeFuel => 'Xăng';

  @override
  String get svcTypeCustom => 'Tùy chỉnh';

  @override
  String get svcDescOilChange => 'Xả nhớt cũ & thay nhớt mới.';

  @override
  String get svcDescOilFilter => 'Thay lọc nhớt để tránh tích tụ cặn bẩn.';

  @override
  String get svcDescAirFilter =>
      'Vệ sinh hoặc thay lọc gió để gió vào thông thoáng.';

  @override
  String get svcDescChain => 'Rửa sạch bụi đất & xịt dưỡng sên.';

  @override
  String get svcDescChainTension =>
      'Kiểm tra độ chùng sên & căn thẳng trục bánh sau.';

  @override
  String get svcDescTire =>
      'Kiểm tra áp suất, độ mòn gai & tình trạng nứt lốp.';

  @override
  String get svcDescRadiatorCoolant => 'Xả và thay nước làm mát két nước.';

  @override
  String get svcDescFrontDiscPads => 'Kiểm tra độ dày má phanh trước.';

  @override
  String get svcDescRearDrumPads =>
      'Kiểm tra má phanh sau hoặc guốc phanh tang trống.';

  @override
  String get svcDescBrakeFluid => 'Xả gió & bổ sung dầu phanh DOT.';

  @override
  String get svcDescSparkPlug => 'Kiểm tra khe hở điện cực hoặc thay bugi.';

  @override
  String get svcDescBattery =>
      'Kiểm tra điện áp, đầu cọc & mức sạc của ắc quy.';

  @override
  String get svcDescValveClearance => 'Đo & chỉnh khe hở xupap hút / xả.';

  @override
  String get svcDescClutchCable => 'Kiểm tra độ rơ tay côn & bôi trơn dây côn.';

  @override
  String get svcDescThrottleCables =>
      'Kiểm tra độ rơ, độ hồi tay ga & bôi trơn dây ga.';

  @override
  String get svcDescSuspension =>
      'Kiểm tra độ nhún phuộc sau & bạc các khớp nối.';

  @override
  String get svcDescForkSeals =>
      'Kiểm tra phớt phuộc trước có rỉ dầu & thay dầu phuộc.';

  @override
  String get svcDescBrakeRotors => 'Đo độ dày đĩa phanh & kiểm tra cong vênh.';

  @override
  String get svcDescWheelBearings =>
      'Kiểm tra độ rơ/độ sượng bạc đạn bánh trước & sau.';

  @override
  String get svcDescDriveBelt => 'Kiểm tra độ võng, răng & độ căng dây curoa.';

  @override
  String get svcDescFuel =>
      'Theo dõi các lần đổ xăng, quãng đường mỗi bình và loại xăng.';

  @override
  String get svcDescCustom => 'Hạng mục bảo dưỡng do bạn tự đặt.';

  @override
  String get maintCatEngine => 'Động cơ & dầu nhớt';

  @override
  String get maintCatDrivetrain => 'Truyền động & điều khiển';

  @override
  String get maintCatBraking => 'Hệ thống phanh';

  @override
  String get maintCatChassisElectrical => 'Khung sườn & điện';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · quá hạn $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · còn $km km';
  }

  @override
  String get noReviewsYet => 'Chưa có đánh giá';

  @override
  String get pickLocationMapFirst => 'Hãy chọn vị trí trên bản đồ trước.';

  @override
  String get takeAPhoto => 'Chụp ảnh';

  @override
  String get chooseFromGallery => 'Chọn từ thư viện';

  @override
  String get couldNotOpenCamera => 'Không mở được camera hoặc thư viện ảnh.';

  @override
  String get couldntLookThatSpot =>
      'Không tra được vị trí đó, bạn tự mô tả nhé.';

  @override
  String get photoDidntUploadSaving =>
      'Ảnh chưa tải lên được, địa điểm sẽ được lưu không kèm ảnh.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Không thêm được địa điểm: $e';
  }

  @override
  String get addPhotoOptional => 'Thêm ảnh (không bắt buộc)';

  @override
  String get shopfrontPictureMakesThis =>
      'Ảnh mặt tiền giúp mọi người dễ nhận ra chỗ này';

  @override
  String get couldntLoadThatPhoto => 'Không tải được ảnh đó';

  @override
  String get replacePhoto => 'Thay ảnh';

  @override
  String get removePhoto => 'Gỡ ảnh';

  @override
  String get addPlace => 'Thêm địa điểm';

  @override
  String get location => 'Vị trí';

  @override
  String get category => 'Danh mục';

  @override
  String get nameStar => 'Tên *';

  @override
  String get eGRahmanMotors => 'vd: Tiệm xe Anh Tuấn';

  @override
  String get addressOptional => 'Địa chỉ (không bắt buộc)';

  @override
  String get eGBesideOmuk => 'vd: Cạnh trường Nguyễn Du, Quận 10';

  @override
  String get writeItWayYoud =>
      'Viết như khi chỉ đường cho bạn bè: dùng mốc dễ nhận, không cần địa chỉ chính thức. \"Cạnh trường Nguyễn Du\" hay \"ngay sau vòng xoay Quận 10\" giúp ích hơn nhiều.';

  @override
  String get lookingUp => 'Đang tra cứu…';

  @override
  String get usePinsArea => 'Dùng khu vực của ghim';

  @override
  String get phoneOptional => 'Điện thoại (không bắt buộc)';

  @override
  String get hoursOptional => 'Giờ mở cửa (không bắt buộc)';

  @override
  String get eG9am9pm => 'vd: 9:00 - 21:00, hoặc 24/7';

  @override
  String get haventAddedAnyPlaces => 'Bạn chưa thêm địa điểm nào';

  @override
  String verified(Object displayName) {
    return '$displayName · Đã xác minh';
  }

  @override
  String get youveAlreadyReviewedThis => 'Bạn đã đánh giá địa điểm này rồi.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Không gửi được đánh giá: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Ảnh chưa tải lên được ($e). Đánh giá của bạn vẫn còn, chạm Gửi đánh giá để thử lại.';
  }

  @override
  String get place => 'Địa điểm';

  @override
  String get placeNotFound => 'Không tìm thấy địa điểm';

  @override
  String get addReview => 'Thêm đánh giá của bạn';

  @override
  String get rateThisPlace => 'Chấm điểm địa điểm này';

  @override
  String get shareExperience => 'Chia sẻ trải nghiệm của bạn...';

  @override
  String get submitReview => 'Gửi đánh giá';

  @override
  String get reviews => 'Đánh giá';

  @override
  String get noReviewsYetBe => 'Chưa có đánh giá. Hãy là người đầu tiên!';

  @override
  String get officialPoint => 'Điểm chính thức';

  @override
  String get n00Reviews => '★ 0 (0 đánh giá)';

  @override
  String get couldntOpenMapsApp => 'Không mở được ứng dụng bản đồ để chỉ đường';

  @override
  String get couldntOpenDialler => 'Không mở được trình gọi điện';

  @override
  String get call => 'Gọi';

  @override
  String get youLabel => 'Bạn';

  @override
  String get recordThisRideThrottleiq => 'Ghi chuyến này bằng ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Ứng dụng bản đồ sẽ chỉ đường. ThrottleIQ có thể đồng thời ghi chuyến đi trong nền.';

  @override
  String get recordGo => 'Ghi & đi';

  @override
  String get justDirections => 'Chỉ xem đường';

  @override
  String get dontAskAgain => 'Đừng hỏi lại';

  @override
  String get noNewPlacesFound => 'Không tìm thấy địa điểm mới nào gần đây';

  @override
  String couldNotImportNearby(Object e) {
    return 'Không nhập được địa điểm gần đây: $e';
  }

  @override
  String get importNearbyPlacesFrom => 'Nhập địa điểm gần đây từ OpenStreetMap';

  @override
  String get allFilter => 'Tất cả';

  @override
  String get browseRoutes => 'Xem lộ trình →';

  @override
  String get openSettings => 'Mở Cài đặt';

  @override
  String get placesCommunityNote =>
      'Bản đồ này do các biker như bạn cùng làm. Càng nhiều biker quanh bạn thêm địa điểm, bản đồ càng hữu ích. Biết tiệm sửa xe nào tốt? Thêm vào nhé.';

  @override
  String get inviteFriendsNote =>
      'Đi cùng bạn bè vui hơn. Hãy mời những người hay chạy xe cùng bạn.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Mình ghi lại các chuyến đi bằng ThrottleIQ. Tải về rồi đi cùng mình nhé: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Chưa có địa điểm nào gần đây';

  @override
  String get addGarageFuelPump =>
      'Thêm tiệm sửa xe, cây xăng, tiệm phụ tùng hoặc quán cà phê biker để giúp các biker khác.';

  @override
  String get addPlaceLower => 'Thêm địa điểm';

  @override
  String get placesHubTabPlaces => 'Địa điểm';

  @override
  String get placesHubTabRoutes => 'Lộ trình';

  @override
  String get placesHubTabSaved => 'Đã lưu';

  @override
  String get placesSearchHint => 'Tìm cây xăng, tiệm xe, cà phê biker…';

  @override
  String get placesClearSearch => 'Xóa tìm kiếm';

  @override
  String get placesFiltersTooltip => 'Bộ lọc';

  @override
  String get placesMapView => 'Bản đồ';

  @override
  String get placesFullMap => 'Bản đồ toàn màn hình';

  @override
  String get placesExitFullMap => 'Thoát toàn màn hình';

  @override
  String get placesListView => 'Danh sách';

  @override
  String get placesLocateMe => 'Về vị trí của tôi';

  @override
  String get placesRadiusLabel => 'Bán kính tìm kiếm';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Sắp xếp theo';

  @override
  String get placesSortDistance => 'Gần nhất';

  @override
  String get placesSortRating => 'Điểm cao nhất';

  @override
  String get placesVerifiedOnly => 'Chỉ địa điểm đã xác minh';

  @override
  String get placesVerifiedOnlyHint => 'Được đội ngũ ThrottleIQ kiểm tra';

  @override
  String get placesFeaturesLabel => 'Tiện ích';

  @override
  String get placesFiltersReset => 'Đặt lại';

  @override
  String get placesNoMatches => 'Không có địa điểm nào khớp';

  @override
  String get placesNoMatchesHint =>
      'Thử bán kính rộng hơn, danh mục khác hoặc bớt bộ lọc.';

  @override
  String get placesClearFilters => 'Xóa bộ lọc';

  @override
  String placesWidenRadius(String km) {
    return 'Tìm trong $km km';
  }

  @override
  String get placesSearchWider => 'Tìm rộng hơn';

  @override
  String placesSearchingWider(String km) {
    return 'Đang tìm rộng hơn: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Không có gì trong $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Tạm thời đã hết lượt tìm rộng. Chỉ hiển thị địa điểm gần đây; hãy thử lại sau.';

  @override
  String get placesWideSearchCoolDown =>
      'Chờ vài giây rồi hãy tìm rộng hơn lần nữa.';

  @override
  String get placesWideSearchPaused =>
      'Tìm rộng đang tắt vì ThrottleIQ đã vượt giới hạn máy chủ trong ngày.';

  @override
  String get placesWideSearchFailed =>
      'Không tìm rộng hơn được. Kiểm tra kết nối rồi thử lại.';

  @override
  String get placeTagOpen24h => 'Mở 24/7';

  @override
  String get placeTagOctane95 => 'Xăng RON 95';

  @override
  String get placeTagDigitalPayment => 'Thanh toán điện tử';

  @override
  String get placeTagEfiDiagnostics => 'Đọc lỗi FI';

  @override
  String get placeTagPunctureRepair => 'Vá lốp';

  @override
  String get placeTagPaddockStand => 'Chống paddock';

  @override
  String get placeTagGenuineParts => 'Phụ tùng chính hãng';

  @override
  String get placeTagBikeParking => 'Chỗ đậu xe máy';

  @override
  String get placeTagRestrooms => 'Nhà vệ sinh';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes phút';
  }

  @override
  String get placeVerifiedBadge => 'Đã xác minh';

  @override
  String get placeRiderApproved => 'Biker tin dùng';

  @override
  String get placeRiderApprovedHint =>
      'Được ít nhất 5 biker ThrottleIQ chấm từ 4.5★ trở lên';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biker',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Lưu';

  @override
  String get placeSavedLabel => 'Đã lưu';

  @override
  String get placeSavedSnack =>
      'Đã lưu. Xem trong tab Đã lưu, kể cả khi ngoại tuyến';

  @override
  String get placeUnsavedSnack => 'Đã gỡ khỏi địa điểm đã lưu';

  @override
  String get placeSaveFailed => 'Không cập nhật được địa điểm đã lưu';

  @override
  String radarWithin(String km) {
    return 'trong $km km';
  }

  @override
  String get placesScanOsmTitle => 'Ở đây chưa có địa điểm nào';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ có thể lấy cây xăng, tiệm sửa xe và tiệm phụ tùng trong khu vực này từ OpenStreetMap, bản đồ cộng đồng miễn phí. Chỉ chạy khi bạn chạm, và không bao giờ thêm trùng địa điểm.';

  @override
  String get placesScanOsm => 'Quét OpenStreetMap';

  @override
  String get placesScanning => 'Đang quét…';

  @override
  String get placesOsmDialogTitle => 'Nhập từ OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Thêm các cây xăng, tiệm sửa xe và tiệm phụ tùng trong $km km mà OpenStreetMap có nhưng ThrottleIQ chưa có. Địa điểm đã có ở đây sẽ không bị trùng.';
  }

  @override
  String get placesOsmImportAction => 'Nhập';

  @override
  String get placesMoreActions => 'Tùy chọn khác';

  @override
  String get placesAddedByMe => 'Địa điểm tôi đã thêm';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ không thấy được vị trí của bạn';

  @override
  String get placesAllowLocation => 'Cho phép vị trí';

  @override
  String get placesGpsOffTitle => 'GPS đang tắt';

  @override
  String get placesOfflineTitle => 'Bạn đang ngoại tuyến';

  @override
  String get placesOfflineBody =>
      'Cần có kết nối để xem địa điểm gần đây. Địa điểm đã lưu vẫn dùng được khi ngoại tuyến.';

  @override
  String get placesOpenSaved => 'Mở địa điểm đã lưu';

  @override
  String get savedPlacesEmptyTitle => 'Chưa lưu địa điểm nào';

  @override
  String get savedPlacesEmptyBody =>
      'Chạm biểu tượng dấu trang ở bất kỳ địa điểm nào để giữ lại đây. Địa điểm đã lưu xem được cả khi mất sóng.';

  @override
  String get savedPlacesContributedBody =>
      'Xem và quản lý những chỗ bạn đã thêm cho các biker khác.';

  @override
  String get addPlaceFeaturesLabel => 'Tiện ích (không bắt buộc)';

  @override
  String get addPlaceFeaturesHint => 'Biker đến sau sẽ muốn biết điều gì?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count địa điểm',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Không cập nhật được chế độ hiển thị: $e';
  }

  @override
  String get deleteRouteQuestion => 'Xóa lộ trình?';

  @override
  String get thisRemovesSavedRoute =>
      'Lộ trình đã lưu sẽ bị xóa. Chuyến đi gốc vẫn giữ nguyên.';

  @override
  String get deleteRouteTitle => 'Xóa lộ trình';

  @override
  String get routeNotFound => 'Không tìm thấy lộ trình';

  @override
  String get turns => 'Chỗ rẽ';

  @override
  String get ridden => 'Đã đi';

  @override
  String get privateLabel => 'Riêng tư';

  @override
  String get anyRiderCanFind => 'Biker nào cũng tìm và đi được lộ trình này';

  @override
  String get onlyCanSeeThis => 'Chỉ bạn xem được lộ trình này';

  @override
  String get startNavigation => 'Bắt đầu dẫn đường';

  @override
  String get turnByTurn => 'Từng chỗ rẽ';

  @override
  String get derivedFromRecordedTrack =>
      'Lấy từ dữ liệu chuyến đi đã ghi, khoảng cách tính dọc theo lộ trình.';

  @override
  String get sharedByAnotherRider => 'Do biker khác chia sẻ';

  @override
  String sharedBy(Object value) {
    return '$value chia sẻ';
  }

  @override
  String get canRideItBut =>
      'Bạn có thể đi lộ trình này, nhưng chỉ chủ của nó mới sửa hoặc xóa được.';

  @override
  String get locationPermissionOffSo =>
      'Quyền vị trí đang tắt nên không theo dõi được các chỗ rẽ. Bật trong Cài đặt để dẫn đường.';

  @override
  String get locationServicesOffTurn =>
      'Dịch vụ vị trí đang tắt. Hãy bật lên để dẫn đường.';

  @override
  String get thisRouteHasNo => 'Lộ trình này không có dữ liệu đường đi.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Lệch lộ trình, cách tuyến $distanceM';
  }

  @override
  String get remaining => 'Còn lại';

  @override
  String get eta => 'Dự kiến đến';

  @override
  String get end => 'Kết thúc';

  @override
  String get etaUnderAMinute => '<1 phút';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes phút';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String navInDistance(Object distance) {
    return 'sau $distance';
  }

  @override
  String get navArrivedStillRecording => 'Đã đến nơi, vẫn đang ghi';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Đã tắt dẫn đường. Chuyến đi của bạn vẫn đang được ghi.';

  @override
  String get navStopGuidance => 'Dừng dẫn đường';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns chỗ rẽ';
  }

  @override
  String get navRecordsRideExplainer =>
      'Đi theo lộ trình này sẽ ghi lại chuyến đi, giống hệt nút Ghi.';

  @override
  String get navAttachExplainer =>
      'Phần dẫn đường sẽ được thêm vào chuyến đi bạn đang ghi.';

  @override
  String get navStartRideAndGuide => 'Bắt đầu đi & dẫn đường';

  @override
  String get navGuideOnThisRide => 'Dẫn đường cho chuyến này';

  @override
  String followedRoutePill(Object name) {
    return 'Đi theo $name';
  }

  @override
  String get routes => 'Lộ trình';

  @override
  String get myRoutes => 'Lộ trình của tôi';

  @override
  String get discover => 'Khám phá';

  @override
  String get noSavedRoutesYet => 'Chưa lưu lộ trình nào';

  @override
  String get noPublicRoutesYet => 'Chưa có lộ trình công khai';

  @override
  String get finishRideThenTap =>
      'Kết thúc một chuyến đi, rồi chạm \"Lưu thành lộ trình\" ở màn hình chia sẻ.';

  @override
  String get publicRoutesOtherRiders =>
      'Lộ trình công khai do biker khác lưu sẽ hiện ở đây.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · đã đi $timesRidden lần';
  }

  @override
  String get thisRideHasNo =>
      'Chuyến này không có dữ liệu đường đi để lưu thành lộ trình.';

  @override
  String get routeSaved => 'Đã lưu lộ trình';

  @override
  String get loadingTrack => 'Đang tải dữ liệu đường đi…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount điểm';
  }

  @override
  String get routeName => 'Tên lộ trình';

  @override
  String get eGDhakaMawa => 'vd: Sáng sớm Hà Nội – Ba Vì';

  @override
  String get giveRouteName => 'Đặt tên cho lộ trình';

  @override
  String get roadSurfaceBestTime => 'Mặt đường, giờ đẹp để đi, chỗ dừng chân…';

  @override
  String get saveRoute => 'Lưu lộ trình';

  @override
  String get topSpeed => 'Tốc độ tối đa';

  @override
  String get bestScore => 'Điểm cao nhất';

  @override
  String get allRides => 'Mọi chuyến đi';

  @override
  String get noRidesYetDot => 'Chưa có chuyến đi nào.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Hiển thị $shownCount/$sortedCount';
  }

  @override
  String get distanceLower => 'quãng đường';

  @override
  String get topLower => 'tối đa';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount lần phanh gấp',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount lần giật',
    );
    return '$_temp0 · $rapidAccelCount lần tăng tốc gấp · $_temp1';
  }

  @override
  String get journey => 'Hành trình của bạn';

  @override
  String get goRideStartJourney =>
      'Xách xe đi một chuyến để bắt đầu hành trình.';

  @override
  String get totalKm => 'tổng km';

  @override
  String level(Object level, Object rank) {
    return 'Cấp $level · $rank';
  }

  @override
  String get distanceOverTime => 'Quãng đường theo thời gian';

  @override
  String get avgSpeedOverTime => 'Tốc độ TB theo thời gian';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return 'Đã đạt $earnedCount/$badgesCount';
  }

  @override
  String get avgSpeedLower => 'tốc độ TB';

  @override
  String get topSpeedLower => 'tốc độ tối đa';

  @override
  String get score => 'điểm';

  @override
  String get recentRides => 'Chuyến gần đây';

  @override
  String get rides => 'Chuyến đi của bạn';

  @override
  String shown(Object showing, Object total) {
    return 'Hiển thị $showing/$total';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, đã đạt $earnedCount/$badgesCount';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Bạn: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Tiếp theo: $def, còn $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Đã đạt mọi bậc. Ở đây không còn gì để chinh phục.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Đã đạt. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Bạn đang ở $progress/$threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Chưa đủ chuyến đi';

  @override
  String get ridesAnalyticsTab => 'Phân tích';

  @override
  String get ridesHistoryTab => 'Lịch sử';

  @override
  String riderLevel(int level) {
    return 'Cấp $level';
  }

  @override
  String get chartDistancePerRide => 'Quãng đường mỗi chuyến';

  @override
  String get chartWeeklyDistance => 'Quãng đường mỗi tuần';

  @override
  String get chartAvgSpeed => 'Tốc độ trung bình';

  @override
  String get chartTopSpeed => 'Tốc độ tối đa';

  @override
  String get chartRideDuration => 'Thời gian chuyến đi';

  @override
  String get chartMovingVsStopped => 'Di chuyển và dừng';

  @override
  String get chartJamTime => 'Thời gian kẹt xe';

  @override
  String get chartRidingScore => 'Điểm lái';

  @override
  String get chartHardBraking => 'Phanh gấp';

  @override
  String get chartRapidAccel => 'Tăng tốc gấp';

  @override
  String get chartOverspeed => 'Cảnh báo quá tốc độ mỗi chuyến';

  @override
  String get chartMaxLean => 'Góc nghiêng tối đa mỗi chuyến';

  @override
  String get chartPeakG => 'G vào cua cao nhất mỗi chuyến';

  @override
  String get chartElevationGain => 'Tổng độ cao lên mỗi chuyến';

  @override
  String get chartActivityCalendar => 'Ngày có chạy xe';

  @override
  String get chartHourOfDay => 'Chuyến đi theo giờ trong ngày';

  @override
  String get chartWeekday => 'Chuyến đi theo thứ trong tuần';

  @override
  String get chartDistanceByBike => 'Quãng đường mỗi xe';

  @override
  String get chartLongestRides => 'Chuyến dài nhất';

  @override
  String get analyticsRange7d => '7N';

  @override
  String get analyticsRange30d => '30N';

  @override
  String get analyticsRange90d => '90N';

  @override
  String get analyticsRange1y => '1 năm';

  @override
  String get analyticsRangeAll => 'Tất cả';

  @override
  String get analyticsMin => 'Thấp nhất';

  @override
  String get analyticsMax => 'Cao nhất';

  @override
  String get analyticsAvg => 'Trung bình';

  @override
  String get analyticsTotal => 'Tổng';

  @override
  String get analyticsTrend => 'so với kỳ trước';

  @override
  String get analyticsNoTrend => 'Chưa có dữ liệu trước đó';

  @override
  String get analyticsInsight => 'Nhận xét';

  @override
  String get analyticsData => 'Dữ liệu';

  @override
  String get analyticsDownloadData => 'Tải dữ liệu';

  @override
  String get analyticsExportFailed => 'Không xuất được dữ liệu';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Ngày';

  @override
  String get analyticsColWeekOf => 'Tuần từ';

  @override
  String get analyticsColHour => 'Giờ';

  @override
  String get analyticsColDay => 'Thứ';

  @override
  String get analyticsColBike => 'Xe';

  @override
  String get analyticsColRides => 'Chuyến';

  @override
  String get analyticsColMoving => 'Di chuyển';

  @override
  String get analyticsColStopped => 'Dừng';

  @override
  String get analyticsColLateral => 'Vào cua';

  @override
  String get analyticsColAccel => 'Tăng tốc';

  @override
  String get analyticsColBrake => 'Phanh';

  @override
  String get analyticsColClimb => 'Lên dốc';

  @override
  String get analyticsColDescent => 'Xuống dốc';

  @override
  String get analyticsUnitMin => 'phút';

  @override
  String get analyticsUnitRides => 'chuyến';

  @override
  String get analyticsUnitEvents => 'lần';

  @override
  String get analyticsUnknownBike => 'Xe không xác định';

  @override
  String get yearInReviewTitle => 'Tổng kết năm';

  @override
  String yearInReviewHeading(String year) {
    return '$year trên hai bánh của tôi';
  }

  @override
  String get yearInReviewLongestRide => 'Chuyến dài nhất';

  @override
  String get yearInReviewFavouriteBike => 'Xe đi nhiều nhất';

  @override
  String get yearInReviewShareFailed => 'Không tạo được ảnh. Hãy thử lại.';

  @override
  String get yearInReviewLoadFailed => 'Không tải được các chuyến đi của bạn.';

  @override
  String get yearInReviewRideTime => 'Thời gian chạy xe';

  @override
  String yearInReviewHours(String hours) {
    return '$hours giờ';
  }

  @override
  String get yearInReviewBusiestMonth => 'Tháng đi nhiều nhất';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change so với $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Ghi chuyến đi miễn phí với ThrottleIQ. Quét để tải trên Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return '$year trên hai bánh của tôi đến lúc này';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change so với cùng thời điểm năm $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Tổng kết $year trên hai bánh của bạn đã sẵn sàng. Chạm để xem và chia sẻ.';
  }

  @override
  String get yearStoryCoverSub => 'Tổng kết chuyến đi từ ThrottleIQ';

  @override
  String get yearStoryFooter => 'Miễn phí trên Google Play';

  @override
  String get yearStoryDistanceKicker => 'Quãng đường đã đi';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× vòng quanh Trái Đất';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% một vòng Trái Đất';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return '$times× chặng Dhaka đến Cox\'s Bazar';
  }

  @override
  String get yearStoryRidesKicker => 'Chuyến đi trong năm';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Trong $days ngày khác nhau',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Chuỗi dài nhất: $days ngày liên tiếp';
  }

  @override
  String get yearStoryTimeKicker => 'Số giờ trên yên xe';

  @override
  String get yearStoryHoursUnit => 'giờ';

  @override
  String yearStoryTimeDays(String days) {
    return 'Bằng $days ngày chạy liên tục ngày đêm';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Chuyến trung bình: $minutes phút';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return 'Đã đi $distance trong tháng đó';
  }

  @override
  String get yearStoryWeekdayKicker => 'Ngày hay chạy xe nhất';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% số chuyến của tôi';
  }

  @override
  String get yearStoryClockKicker => 'Giờ chạy xe của tôi';

  @override
  String get yearStoryEarlyBird => 'Dậy sớm';

  @override
  String get yearStoryDaylight => 'Dạo phố ban ngày';

  @override
  String get yearStorySunset => 'Săn hoàng hôn';

  @override
  String get yearStoryNightOwl => 'Cú đêm';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% số chuyến của tôi bắt đầu lúc rạng sáng';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% số chuyến của tôi đi giữa ban ngày';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% số chuyến của tôi bắt đầu quanh lúc hoàng hôn';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% số chuyến của tôi bắt đầu sau khi trời tối';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Vào $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Lộ trình: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× chuyến trung bình của tôi';
  }

  @override
  String get yearStoryClimbKicker => 'Số mét đã leo';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× đỉnh Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% đỉnh Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Góc nghiêng lớn nhất';

  @override
  String get yearStoryLeanNote => 'Ước tính từ GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count/$total chuyến của tôi';
  }

  @override
  String get yearStoryGrowthKicker => 'Lên một tầm mới';

  @override
  String yearStoryGrowthMore(String year) {
    return 'nhiều km hơn năm $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'nhiều km hơn cùng thời điểm năm $year';
  }

  @override
  String get yearStoryMute => 'Tắt nhạc';

  @override
  String get yearStoryUnmute => 'Phát nhạc';

  @override
  String get yearStoryNext => 'Trang tiếp';

  @override
  String get yearStoryPrevious => 'Trang trước';

  @override
  String get yearStoryReplay => 'Xem lại';

  @override
  String get yearStoryChooseYear => 'Chọn năm';

  @override
  String get yearStoryShareSlide => 'Chia sẻ trang này';

  @override
  String get yearStoryVideoKicker => 'Còn một điều nữa';

  @override
  String get yearStoryVideoTitle => 'Cả năm của bạn trong một video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds giây có nhạc, vừa khung Reels, Shorts và Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Tạo video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Đang tạo video… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Hãy giữ màn hình này mở.';

  @override
  String get yearStoryVideoShare => 'Chia sẻ video';

  @override
  String get yearStoryVideoSave => 'Lưu vào Ảnh';

  @override
  String get yearStoryVideoSaved => 'Đã lưu video vào thư viện ảnh.';

  @override
  String get yearStoryVideoFailed => 'Không tạo được video. Hãy thử lại.';

  @override
  String get analyticsTapForDetails => 'Chạm vào biểu đồ để xem chi tiết';

  @override
  String get insightNotEnoughData =>
      'Chưa đủ chuyến đi trong khoảng thời gian này.';

  @override
  String insightTrendUp(String percent) {
    return 'Tăng $percent% so với kỳ trước.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'Giảm $percent% so với kỳ trước.';
  }

  @override
  String get insightTrendFlat => 'Gần như bằng kỳ trước.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Mức cao nhất của bạn là $value vào $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Bạn hay chạy xe nhất vào khoảng $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day là ngày bạn chạy xe nhiều nhất.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike chiếm $percent% quãng đường của bạn.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Bạn đã chạy xe $current ngày liên tiếp. Kỷ lục của bạn là $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Chuỗi ngày chạy xe dài nhất của bạn là $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Chuyến dài nhất của bạn là $value vào $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean/$total chuyến không có lần nào.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Bạn đứng yên $percent% thời gian chuyến đi.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Góc nghiêng lớn nhất của bạn khoảng $value vào $date. Ước tính từ GPS, chỉ nên xem để tham khảo.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyến',
    );
    return 'Bạn đã leo tổng cộng $value qua $_temp0.';
  }

  @override
  String get cropPhoto => 'Cắt ảnh';

  @override
  String get free => 'Tự do';

  @override
  String get couldNotOpenThat => 'Không mở được ảnh đó.';

  @override
  String get couldNotSaveCropped => 'Không lưu được ảnh đã cắt.';

  @override
  String get done => 'Xong';

  @override
  String get rotate => 'Xoay';

  @override
  String get pleaseDescribeProblemBefore => 'Hãy mô tả sự cố trước khi gửi.';

  @override
  String get couldNotSendReport => 'Không gửi được báo cáo. Vui lòng thử lại.';

  @override
  String get describeWhatHappenedUid =>
      'Mô tả chuyện đã xảy ra. UID và phiên bản ứng dụng được tự động đính kèm.';

  @override
  String get eGMessagesWouldnt =>
      'vd: \"Không gửi được tin nhắn, báo lỗi về quyền truy cập.\"';

  @override
  String get sending => 'Đang gửi…';

  @override
  String get sendReport => 'Gửi báo cáo';

  @override
  String get startCaps => 'BẮT ĐẦU';

  @override
  String get finishCaps => 'KẾT THÚC';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Điểm #$selectedPointIndex/$polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount điểm GPS • Chạm lộ trình để xem từng điểm';
  }

  @override
  String get saveRouteTitle => 'Lưu lộ trình';

  @override
  String get dragMapMovePin => 'Kéo bản đồ để di chuyển ghim';

  @override
  String get noRouteRecorded => 'Chưa ghi lộ trình';

  @override
  String get sortRecent => 'Gần đây';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã nhập $count địa điểm từ OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Bạn đang ngoại tuyến. Kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get errTimeout =>
      'Mất quá nhiều thời gian. Kiểm tra kết nối rồi thử lại.';

  @override
  String get errNoPermission => 'Bạn không có quyền xem nội dung này.';

  @override
  String get errNotFound => 'Không tìm thấy, có thể nội dung đã bị gỡ.';

  @override
  String get errTooManyRequests =>
      'Cơ sở dữ liệu của ThrottleIQ đang quá tải vì có quá nhiều biker sử dụng lúc này. Vui lòng thử lại sau.';

  @override
  String get overQuotaBar =>
      'Cơ sở dữ liệu của ThrottleIQ đang quá tải vì có quá nhiều biker sử dụng lúc này. Dữ liệu của bạn vẫn an toàn trên điện thoại này và sẽ tự động tải lên, thường trong vòng một ngày.';

  @override
  String get errNotReady =>
      'Mục này chưa sẵn sàng. Vui lòng thử lại sau vài phút.';

  @override
  String get errLoadGeneric => 'Có lỗi khi tải nội dung này. Vui lòng thử lại.';

  @override
  String get errUnknown => 'Đã xảy ra lỗi không xác định';

  @override
  String get authUserNotFound =>
      'Không có tài khoản nào dùng email này. Vui lòng đăng ký trước.';

  @override
  String get authWrongPassword => 'Mật khẩu không đúng. Vui lòng thử lại.';

  @override
  String get authInvalidEmail => 'Địa chỉ email không hợp lệ.';

  @override
  String get authUserDisabled => 'Tài khoản này đã bị vô hiệu hóa.';

  @override
  String get authOperationNotAllowed => 'Đăng nhập bằng email chưa được bật.';

  @override
  String get authTooManyRequests =>
      'Bạn đã thử đăng nhập quá nhiều lần. Vui lòng thử lại sau.';

  @override
  String get authInvalidCredential => 'Email hoặc mật khẩu không hợp lệ.';

  @override
  String get authEmailInUse => 'Đã có tài khoản dùng email này.';

  @override
  String get authWeakPassword => 'Mật khẩu quá yếu. Dùng ít nhất 6 ký tự.';

  @override
  String get authNetworkFailed => 'Lỗi mạng. Hãy kiểm tra kết nối internet.';

  @override
  String get authAccountExistsDifferent =>
      'Email này đã có tài khoản nhưng dùng cách đăng nhập khác.';

  @override
  String get errNetworkFailed =>
      'Kết nối mạng thất bại. Vui lòng kiểm tra internet.';

  @override
  String get errPermissionDenied =>
      'Không có quyền truy cập. Vui lòng kiểm tra cài đặt tài khoản.';

  @override
  String get errGeneric => 'Đã xảy ra lỗi. Vui lòng thử lại.';

  @override
  String get errLocationOff =>
      'Vị trí đang tắt. Bật GPS trong cài đặt thiết bị để dùng tính năng này.';

  @override
  String get errLocationPermission =>
      'Tính năng này cần quyền vị trí. Cấp quyền trong Cài đặt → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Không lấy được vị trí của bạn. Kiểm tra GPS đã bật rồi thử lại.';

  @override
  String authGeneric(String error) {
    return 'Lỗi xác thực: $error';
  }

  @override
  String get placeCatFuel => 'Cây xăng';

  @override
  String get placeCatGarage => 'Tiệm sửa xe';

  @override
  String get placeCatParts => 'Phụ tùng';

  @override
  String get placeCatAiCamera => 'Camera AI';

  @override
  String get placeCatPolice => 'Chốt CSGT';

  @override
  String get placeCatRecreation => 'Giải trí';

  @override
  String get greetLateNight1 => 'Chạy đêm hả bạn?';

  @override
  String get greetLateNight2 => 'Giờ này đường là của bạn.';

  @override
  String get greetLateNight3 => 'Khó ngủ? Làm một vòng xe.';

  @override
  String greetLateNight4(String name) {
    return 'Đường vắng tanh, $name.';
  }

  @override
  String get greetLateNight5 => 'Ngoài kia chỉ có mình bạn.';

  @override
  String get greetEarlyMorning1 => 'Đi trước giờ kẹt xe.';

  @override
  String get greetEarlyMorning2 => 'Máy còn nguội, đường còn vắng.';

  @override
  String get greetEarlyMorning3 => 'Chạy xe lúc bình minh có cái chất riêng.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Dậy sớm thế, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Người đầu tiên xuất phát.';

  @override
  String greetMorning1(String name) {
    return 'Chào buổi sáng, $name.';
  }

  @override
  String get greetMorning2 => 'Bạn sẵn sàng là đi.';

  @override
  String get greetMorning3 => 'Cà phê trước, ôm cua sau.';

  @override
  String get greetMorning4 => 'Đầy bình xăng, đón ngày mới.';

  @override
  String greetMorning5(String name) {
    return 'Đi đâu đây, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Chào buổi chiều, $name.';
  }

  @override
  String get greetAfternoon2 => 'Hôm nay đẹp trời để chạy xe.';

  @override
  String get greetAfternoon3 => 'Nắng lên rồi. Đường đang chờ.';

  @override
  String greetAfternoon4(String name) {
    return 'Về đường vòng nhé, $name?';
  }

  @override
  String get greetAfternoon5 => 'Lúc này trốn đi một vòng là chuẩn.';

  @override
  String greetEvening1(String name) {
    return 'Chào buổi tối, $name.';
  }

  @override
  String get greetEvening2 => 'Giờ vàng. Đi thôi.';

  @override
  String greetEvening3(String name) {
    return 'Ngắm hoàng hôn nhé, $name?';
  }

  @override
  String get greetEvening4 => 'Tan làm. Mặc đồ bảo hộ.';

  @override
  String get greetEvening5 => 'Ánh sáng đẹp nhất trong ngày.';

  @override
  String get greetNight1 => 'Biker đêm.';

  @override
  String get greetNight2 => 'Thêm một vòng trước khi ngủ?';

  @override
  String greetNight3(String name) {
    return 'Đường yên tĩnh, $name.';
  }

  @override
  String get greetNight4 => 'Gió mát, đường vắng.';

  @override
  String greetNight5(String name) {
    return 'Bật đèn lên, $name.';
  }

  @override
  String get greetingNameFallback => 'biker';

  @override
  String get quote0Setup => 'Chuyến đi của bạn,';

  @override
  String get quote0Payoff => 'thông minh hơn.';

  @override
  String get quote1Setup => 'Hai bánh xe,';

  @override
  String get quote1Payoff => 'một nhịp đập.';

  @override
  String get quote2Setup => 'Mỗi chuyến đi,';

  @override
  String get quote2Payoff => 'một câu chuyện đáng ghi lại.';

  @override
  String get quote3Setup => 'Tin vào tay ga,';

  @override
  String get quote3Payoff => 'tôn trọng con đường.';

  @override
  String get quote4Setup => 'Con đường phía trước';

  @override
  String get quote4Payoff => 'là kế hoạch duy nhất bạn cần.';

  @override
  String get quote5Setup => 'Cưỡi gió,';

  @override
  String get quote5Payoff => 'làm chủ con đường.';

  @override
  String get quote6Setup => 'Mượt là nhanh.';

  @override
  String get quote6Payoff => 'Nhanh là mượt.';

  @override
  String get quote7Setup => 'Có những cung đường';

  @override
  String get quote7Payoff => 'không thể nào quên.';

  @override
  String get quote8Setup => 'Đuổi theo chân trời,';

  @override
  String get quote8Payoff => 'đừng đuổi theo vạch đỏ.';

  @override
  String get quote9Setup => 'Từng cây số';

  @override
  String get quote9Payoff => 'biến chiếc xe thành của bạn.';

  @override
  String get quote10Setup => 'Mỗi lần sang số';

  @override
  String get quote10Payoff => 'là một quyết định.';

  @override
  String get quote11Setup => 'Đi xa.';

  @override
  String get quote11Payoff => 'Đi thông minh.';

  @override
  String get quote12Setup => 'Những chuyến đi hay nhất';

  @override
  String get quote12Payoff => 'bắt đầu không cần kế hoạch.';

  @override
  String get quote13Setup => 'Hai bánh xe,';

  @override
  String get quote13Payoff => 'vô vàn cung đường.';

  @override
  String get quote14Setup => 'Đà tiến về phía trước';

  @override
  String get quote14Payoff => 'là một kiểu tự do.';

  @override
  String get quote15Setup => 'Đọc con đường';

  @override
  String get quote15Payoff => 'trước khi nó đọc bạn.';

  @override
  String get noRatingsYet => 'Chưa có điểm đánh giá';

  @override
  String get statusOverdue => 'Quá hạn';

  @override
  String get statusOk => 'Ổn';

  @override
  String get crashSuspectedBadge => 'Nghi có va chạm';

  @override
  String scoreValue(int score) {
    return 'Điểm $score';
  }

  @override
  String get activePill => 'Đang dùng';

  @override
  String get captionLabel => 'Chú thích';

  @override
  String get commentsLabel => 'Bình luận';

  @override
  String get ridersLabel => 'Biker';

  @override
  String get rankNewRider => 'Biker mới';

  @override
  String get rankWeekendRider => 'Biker cuối tuần';

  @override
  String get rankSteadyCruiser => 'Biker đều ga';

  @override
  String get rankRoadRegular => 'Biker chuyên cần';

  @override
  String get rankSeasonedRider => 'Biker dày dạn';

  @override
  String get rankRoadMaster => 'Bậc thầy đường trường';

  @override
  String get tiersLabel => 'Các bậc';

  @override
  String get rankVeteran => 'Lão làng';

  @override
  String get badgeFamFirstName => 'Chuyến đầu tiên';

  @override
  String get badgeFamFirstAbout =>
      'Biker nào cũng bắt đầu từ đây: chuyến đi đầu tiên bạn ghi lại.';

  @override
  String get badgeFamFirstReq => 'Ghi chuyến đi đầu tiên của bạn.';

  @override
  String get badgeRungFirstRide => 'Chuyến đầu tiên';

  @override
  String get badgeFamRidesName => 'Chuyến đi';

  @override
  String get badgeFamRidesAbout =>
      'Tổng số chuyến bạn đã ghi từ trước đến nay.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Ghi $n chuyến đi.';
  }

  @override
  String get badgeRungRides10 => '10 chuyến';

  @override
  String get badgeRungRides25 => '25 chuyến';

  @override
  String get badgeRungRides50 => '50 chuyến';

  @override
  String get badgeRungRides100 => '100 chuyến';

  @override
  String get badgeRungRides250 => '250 chuyến';

  @override
  String get badgeFamDistanceName => 'Quãng đường';

  @override
  String get badgeFamDistanceAbout =>
      'Tổng quãng đường của mọi chuyến bạn đã ghi.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Đi tổng cộng $n km.';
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
  String get badgeFamLongRideName => 'Chuyến dài nhất';

  @override
  String get badgeFamLongRideAbout =>
      'Quãng đường của chuyến dài nhất bạn từng ghi.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Đi $n km trong một chuyến.';
  }

  @override
  String get badgeRungLongRide50 => 'Đi về trong ngày';

  @override
  String get badgeRungLongRide100 => 'Mốc trăm cây';

  @override
  String get badgeRungLongRide200 => 'Chạy đường dài';

  @override
  String get badgeRungLongRide400 => 'Dân phượt';

  @override
  String get badgeRungLongRide800 => 'Biker thép';

  @override
  String get badgeFamSaddleTimeName => 'Thời gian trên yên';

  @override
  String get badgeFamSaddleTimeAbout =>
      'Thời gian của chuyến lâu nhất bạn từng ghi.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Chạy $n giờ mà không kết thúc bản ghi.';
  }

  @override
  String get badgeRungSaddle1h => 'Một giờ';

  @override
  String get badgeRungSaddle2h => 'Hai giờ';

  @override
  String get badgeRungSaddle4h => 'Bốn giờ';

  @override
  String get badgeRungSaddle8h => 'Tám giờ';

  @override
  String get badgeFamNightName => 'Biker đêm';

  @override
  String get badgeFamNightAbout =>
      'Các chuyến xuất phát sau 21 giờ hoặc trước 4 giờ sáng.';

  @override
  String badgeFamNightReq(String n) {
    return 'Bắt đầu $n chuyến trong khoảng 21 giờ đến 4 giờ sáng.';
  }

  @override
  String get badgeRungNight1 => 'Phố lên đèn';

  @override
  String get badgeRungNight5 => 'Cú đêm';

  @override
  String get badgeRungNight25 => 'Bạn của trăng';

  @override
  String get badgeRungNight50 => 'Sống về đêm';

  @override
  String get badgeFamEarlyName => 'Dậy sớm';

  @override
  String get badgeFamEarlyAbout =>
      'Các chuyến xuất phát từ 4 giờ đến 7 giờ sáng.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Bắt đầu $n chuyến trong khoảng 4 giờ đến 7 giờ sáng.';
  }

  @override
  String get badgeRungEarly1 => 'Đón bình minh';

  @override
  String get badgeRungEarly5 => 'Dậy sớm';

  @override
  String get badgeRungEarly25 => 'Đội tuần rạng đông';

  @override
  String get badgeFamStreakName => 'Chuỗi ngày';

  @override
  String get badgeFamStreakAbout =>
      'Chuỗi ngày liên tiếp dài nhất bạn có ghi chuyến đi.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Chạy xe $n ngày liên tiếp.';
  }

  @override
  String get badgeRungStreak3 => 'Chuỗi 3 ngày';

  @override
  String get badgeRungStreak7 => 'Chuỗi 7 ngày';

  @override
  String get badgeRungStreak14 => 'Chuỗi 14 ngày';

  @override
  String get badgeRungStreak30 => 'Chuỗi 30 ngày';

  @override
  String get badgeFamSmoothName => 'Độ mượt';

  @override
  String get badgeFamSmoothAbout =>
      'Điểm lái trung bình của bạn: càng ít phanh gấp, tăng tốc gấp và thao tác giật cục thì điểm càng cao.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Đạt trung bình $n điểm qua ít nhất 5 chuyến.';
  }

  @override
  String get badgeRungSmooth80 => 'Vững tay';

  @override
  String get badgeRungSmoothOperator => 'Lái mượt';

  @override
  String get badgeRungSmooth95 => 'Mượt như lụa';

  @override
  String get badgeRungSmooth98 => 'Nhẹ như không';

  @override
  String get badgeUnitRides => 'chuyến';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'giờ';

  @override
  String get badgeUnitDays => 'ngày';

  @override
  String get badgeUnitPts => 'điểm';

  @override
  String get badgeTierBronze => 'Đồng';

  @override
  String get badgeTierSilver => 'Bạc';

  @override
  String get badgeTierGold => 'Vàng';

  @override
  String get badgeTierPlatinum => 'Bạch kim';

  @override
  String get badgeTierDiamond => 'Kim cương';

  @override
  String get turnStart => 'Bắt đầu';

  @override
  String get turnSlightLeft => 'Chếch trái';

  @override
  String get turnLeft => 'Rẽ trái';

  @override
  String get turnSharpLeft => 'Ngoặt trái';

  @override
  String get turnSlightRight => 'Chếch phải';

  @override
  String get turnRight => 'Rẽ phải';

  @override
  String get turnSharpRight => 'Ngoặt phải';

  @override
  String get turnUTurn => 'Quay đầu';

  @override
  String get turnStraight => 'Đi thẳng';

  @override
  String get turnArrive => 'Bạn đã đến nơi';

  @override
  String get compassNorth => 'bắc';

  @override
  String get compassNorthEast => 'đông bắc';

  @override
  String get compassEast => 'đông';

  @override
  String get compassSouthEast => 'đông nam';

  @override
  String get compassSouth => 'nam';

  @override
  String get compassSouthWest => 'tây nam';

  @override
  String get compassWest => 'tây';

  @override
  String get compassNorthWest => 'tây bắc';

  @override
  String turnHead(String direction) {
    return 'Đi về hướng $direction';
  }

  @override
  String get notifChannelCrash => 'Cảnh báo va chạm';

  @override
  String get notifChannelCrashDesc =>
      'Hiện khi ThrottleIQ cho rằng bạn có thể đã gặp va chạm. Đừng tắt.';

  @override
  String get notifChannelRides => 'Xác nhận chuyến đi';

  @override
  String get notifChannelRidesDesc =>
      'Hỏi chuyến đi được tự động nhận diện là đi xe nào.';

  @override
  String get notifChannelDigest => 'Tổng kết tuần';

  @override
  String get notifChannelDigestDesc =>
      'Tóm tắt các chuyến đi trong tuần của bạn.';

  @override
  String get notifCrashTitle => 'Phát hiện va chạm';

  @override
  String notifCrashBody(int seconds) {
    return 'Chạm \"Tôi ổn\" trong $seconds giây nếu bạn không sao. ThrottleIQ không liên hệ với ai thay bạn.';
  }

  @override
  String get notifImOk => 'Tôi ổn';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Đã nhận diện chuyến đi — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Chúng tôi đã ghi chuyến này vào $bike. Chạm để xác nhận hoặc đổi.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Đã ngừng ghi';

  @override
  String get notifRecordingStoppedBody =>
      'Điện thoại đã dừng ThrottleIQ giữa chuyến. Chạm để tiếp tục chuyến đi.';

  @override
  String get notifForgottenRideTitle => 'Vẫn đang chạy xe?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Xe của bạn không di chuyển từ $time. Mở ThrottleIQ để kết thúc chuyến đi tại đó.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Xe không di chuyển một lúc nên đã tạm dừng ghi. Mở ThrottleIQ để kết thúc.';

  @override
  String get notifConfirm => 'Xác nhận';

  @override
  String get notifDigestTitle => 'Hôm nay trên đường';

  @override
  String get notifDigestTap => 'Chạm để xem lại hôm nay.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides chuyến',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyến cần xác nhận xe',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Chia sẻ thống kê sử dụng ẩn danh';

  @override
  String get shareUsageStatsDesc =>
      'Màn hình nào được dùng và vài bước chính, như bắt đầu chuyến đi. Không bao giờ gồm vị trí, chuyến đi, tin nhắn hay tên của bạn, và không có quảng cáo.';

  @override
  String get safeQrPrintAction => 'In nhãn dán';

  @override
  String get safeQrStickerTitle => 'THÔNG TIN Y TẾ KHẨN CẤP';

  @override
  String get safeQrStickerCaption =>
      'Quét bằng camera điện thoại bất kỳ. Dùng được khi không có mạng.';

  @override
  String get safeQrPrintFailed => 'Không mở được hộp thoại in.';

  @override
  String get feedSortHot => 'Nổi bật';

  @override
  String get joinRideBadCode => 'Mã này không khớp với chuyến đi nào.';

  @override
  String get joinRideAlreadyEnded => 'Chuyến đi này đã kết thúc.';

  @override
  String get joinRideFull => 'Chuyến đi này đã đủ người.';

  @override
  String get joinRideRemoved => 'Người tạo đã đưa bạn ra khỏi chuyến đi này.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Bạn chỉ có thể đi cùng tối đa $max người bạn một lúc.';
  }

  @override
  String get groupRidePickAtLeastOne => 'Chọn ít nhất 1 biker để đi cùng.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Chọn ít nhất $min biker, còn thiếu $short người.';
  }

  @override
  String get usernameRuleError =>
      'Tên người dùng phải có 3-20 ký tự: chữ cái, số hoặc gạch dưới.';

  @override
  String get groupRideTalkButton => 'Đàm thoại nhóm';

  @override
  String get groupRideLiveBannerTitle => 'Bạn đang trong chuyến đi nhóm';

  @override
  String get groupRideLiveBannerAction => 'Mở bộ đàm';

  @override
  String get groupRideRideStats => 'Thông số chuyến đi';

  @override
  String get maintSettingsTitle => 'Cài đặt bảo dưỡng';

  @override
  String get maintCustomizeChecks => 'Tùy chỉnh hạng mục';

  @override
  String get maintCustomizeChecksSubtitle => 'Chọn mục cần theo dõi và chu kỳ';

  @override
  String get maintSyncOdometer => 'Đồng bộ ODO';

  @override
  String get maintSyncOdometerSubtitle => 'Khớp ứng dụng với số thực trên xe';

  @override
  String get maintResetLogSubtitle =>
      'Đánh dấu nhiều mục đã bảo dưỡng cùng lúc';

  @override
  String get maintDistanceUnits => 'Đơn vị quãng đường';

  @override
  String get currencyTitle => 'Tiền tệ';

  @override
  String get currencyHint => 'Chỉ đổi ký hiệu, không quy đổi số tiền.';

  @override
  String get maintRunningCosts => 'Chi phí sử dụng xe';

  @override
  String get maintRunningCostsEmpty =>
      'Đặt giá xăng, mức tiêu hao và chi phí bảo dưỡng để xem mỗi chuyến tốn bao nhiêu';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost mỗi $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Giá mỗi lít';

  @override
  String get maintFuelPricePerGallon => 'Giá mỗi gallon';

  @override
  String get maintAverageMileage => 'Mức tiêu hao trung bình';

  @override
  String get maintServiceCosts => 'Chi phí bảo dưỡng';

  @override
  String get maintServiceCostsHint =>
      'Chạm vào một mục để đặt chi phí thường gặp. Khi bạn đã ghi bảo dưỡng kèm chi phí, mức trung bình của chúng sẽ được dùng thay.';

  @override
  String get maintTypicalCost => 'Chi phí thường gặp mỗi lần';

  @override
  String get maintTypicalCostHelper =>
      'Dùng để ước tính chi phí chuyến đi cho đến khi bạn ghi chi phí thực.';

  @override
  String maintCostFromHistory(String cost) {
    return 'TB đã ghi $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'thường $cost';
  }

  @override
  String get maintCostNotSet => 'Chưa đặt chi phí';

  @override
  String get rideCostTitle => 'Chi phí chuyến đi';

  @override
  String get rideCostHint =>
      'Thêm giá xăng, mức tiêu hao và chi phí bảo dưỡng để xem chuyến này tốn bao nhiêu.';

  @override
  String get rideCostSetUp => 'Thiết lập';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Ước tính · $distance km với $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Ước tính · $distance mi với $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Xăng $change so với bình thường (do giao thông & tốc độ chuyến này)';
  }

  @override
  String get partOrderButton => 'Đặt mua';

  @override
  String partOrderTitle(String part) {
    return 'Đặt mua $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Tính năng này đang thử nghiệm. Không có đơn hàng thật và không thu tiền.';

  @override
  String get partOrderCod => 'Thanh toán khi nhận hàng';

  @override
  String get partOrderName => 'Tên của bạn';

  @override
  String get partOrderPhone => 'Số điện thoại';

  @override
  String get partOrderAddress => 'Địa chỉ giao hàng';

  @override
  String get partOrderQuantity => 'Số lượng';

  @override
  String get partOrderRequired => 'Bắt buộc';

  @override
  String get partOrderPlace => 'Đặt đơn thử';

  @override
  String get partOrderPlacedTitle => 'Đã ghi nhận đơn thử';

  @override
  String get partOrderPlacedBody =>
      'Tính năng này đang thử nghiệm. Không có đơn hàng nào được đặt và không thu tiền.';

  @override
  String get noOtherRidersYet => 'Chưa có biker nào khác để hiển thị.';

  @override
  String get loadMore => 'Tải thêm';

  @override
  String get loadOlderMessages => 'Tải tin nhắn cũ hơn';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes phút chạy xe';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyến bạn không bấm ghi',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Hôm nay';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chuyến',
      zero: 'Chưa có chuyến nào',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes phút chạy xe · $jamMinutes phút dừng vì kẹt xe';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Gồm $count chuyến bạn không bấm ghi',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'Chuyến được nhận diện nằm trong danh sách Chuyến đi';

  @override
  String get autoDetectedBadge => 'Tự nhận diện';

  @override
  String get autoDetectedReportHint =>
      'Chuyến tự nhận diện. Chạm để báo sự cố.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Phanh gấp $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Đường bụi hoặc ướt · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Dừng chạy liên tục $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Điều chỉnh theo cách bạn chạy: mỗi $km';
  }

  @override
  String get addCustomCheck => 'Thêm hạng mục riêng';

  @override
  String get advanceWarning => 'Nhắc trước';

  @override
  String get advanceWarningHelper =>
      'Khi nào bắt đầu báo \"sắp đến hạn\". Để trống để dùng mặc định.';

  @override
  String get allGoodNothingDue => 'Mọi thứ ổn, chưa có gì đến hạn';

  @override
  String allGoodUntil(String date) {
    return 'Ổn đến ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'tại $km';
  }

  @override
  String get bundleBrakeService => 'Bảo dưỡng phanh';

  @override
  String get bundleChainCare => 'Chăm sóc sên';

  @override
  String get bundleGeneralService => 'Bảo dưỡng tổng quát';

  @override
  String get bundleOilChange => 'Thay nhớt';

  @override
  String get checkNotTracked =>
      'Chưa theo dõi. Bật trong Tùy chỉnh hạng mục để được nhắc.';

  @override
  String comingUpNextDays(int days) {
    return 'Sắp tới · $days ngày tới';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'mỗi $unit, tính tất cả';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Đầu tiên $first → gần nhất $latest · trung bình $avg';
  }

  @override
  String get countingFromBaseline => 'Tính từ: ';

  @override
  String get customCheckName => 'Tên hạng mục';

  @override
  String get customChecksSection => 'Hạng mục riêng của bạn';

  @override
  String daysShort(int days) {
    return '$days ngày';
  }

  @override
  String get daysUnit => 'ngày';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cả $count mục đã ghi trong lần này sẽ bị xóa, ở đây và trên đám mây.',
      one: 'Mục đã ghi sẽ bị xóa ở đây và trên đám mây.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Xóa lần bảo dưỡng?';

  @override
  String get doneIt => 'Đã làm';

  @override
  String dueInDays(int days) {
    return 'trong ~$days ngày';
  }

  @override
  String get dueOverdue => 'quá hạn';

  @override
  String get dueToday => 'đến hạn hôm nay';

  @override
  String get dueTomorrow => 'ngày mai';

  @override
  String get editInterval => 'Sửa chu kỳ';

  @override
  String get editVisitTitle => 'Sửa lần bảo dưỡng';

  @override
  String everyNDays(int days) {
    return 'mỗi $days ngày';
  }

  @override
  String get exportFailed => 'Không tạo được hồ sơ bảo dưỡng. Hãy thử lại.';

  @override
  String get exportNothingYet =>
      'Hãy ghi một lần bảo dưỡng trước. Chưa có gì để xuất.';

  @override
  String get exportServiceRecord => 'Xuất hồ sơ bảo dưỡng';

  @override
  String get exportServiceRecordSubtitle =>
      'PDF gồm mọi lần bảo dưỡng và hóa đơn, cho người mua xe hoặc thợ của bạn';

  @override
  String freeServiceN(int n) {
    return 'Bảo dưỡng miễn phí lần $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần bảo dưỡng miễn phí theo bảo hành:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Thư viện';

  @override
  String groupAllGood(int count) {
    return 'Đều ổn · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Sắp tới · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Cần chú ý · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Nên kiểm tra · $count';
  }

  @override
  String get intervalDaysLabel => 'Hoặc mỗi (ngày)';

  @override
  String get intervalNeedKmOrDays => 'Nhập quãng đường, số ngày hoặc cả hai';

  @override
  String get intervalSection => 'Chu kỳ';

  @override
  String get intervalSourceTemplate => 'Theo lịch bảo dưỡng của xe';

  @override
  String get intervalSourceUser => 'Do bạn đặt';

  @override
  String get intervalWhicheverFirst => 'Đến hạn theo mốc nào tới trước.';

  @override
  String get itemHistory => 'Lịch sử';

  @override
  String lastServiceLine(String details) {
    return 'Lần cuối: $details';
  }

  @override
  String get lastServicedLabel => 'Làm lần cuối: ';

  @override
  String limitsByDate(String date) {
    return 'trước $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km hoặc $date, tùy mốc nào tới trước';
  }

  @override
  String get logItNow => 'Ghi ngay';

  @override
  String get logVisitTitle => 'Ghi lần bảo dưỡng';

  @override
  String get maintAdaptSubtitle =>
      'Rút ngắn chu kỳ khi hay dừng chạy liên tục, phanh gấp và đi đường xấu';

  @override
  String get maintAdaptTitle => 'Điều chỉnh theo cách tôi chạy';

  @override
  String maintAlertDueSoon(String item) {
    return '$item sắp đến hạn';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item đã quá hạn';
  }

  @override
  String get maintDueToday => 'Đến hạn hôm nay';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'Còn $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'Còn $km hoặc $days ngày, tùy mốc nào tới trước';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Đã đến hạn $days ngày trước',
      one: 'Đến hạn hôm qua',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'Quá $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Báo cho tôi khi có mục đến hạn và trước khi giấy tờ hết hạn';

  @override
  String get maintRemindersTitle => 'Nhắc bảo dưỡng';

  @override
  String get maintScheduleNotSet =>
      'Chưa thiết lập. Chạm để chọn lịch bảo dưỡng cho xe';

  @override
  String get maintScheduleTitle => 'Lịch bảo dưỡng & điều kiện chạy xe';

  @override
  String get maintUnknownStatus => 'Chưa rõ. Hãy đặt ngày làm lần cuối';

  @override
  String get markFixed => 'Đã sửa';

  @override
  String get moneyTitle => 'Chi phí sử dụng xe';

  @override
  String nextDueLine(String item, String when) {
    return 'Tiếp theo: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Sắp tới: $item';
  }

  @override
  String get notSure => 'Không chắc';

  @override
  String get notifChannelMaintenance => 'Bảo dưỡng';

  @override
  String get notifChannelMaintenanceDesc =>
      'Nhắc bảo dưỡng và giấy tờ sắp hết hạn';

  @override
  String get odometerAtThatTime => 'ODO lúc đó';

  @override
  String get oilBrandLabel => 'Nhớt đã dùng';

  @override
  String get oilDetails => 'Nhớt máy';

  @override
  String get oilGradeFull => 'Tổng hợp toàn phần';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Thay sau khoảng $km $unit hoặc $days ngày';
  }

  @override
  String get oilGradeMineral => 'Nhớt khoáng';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Lần thay nhớt tới đặt ở $km $unit hoặc $days ngày';
  }

  @override
  String get oilGradeSemi => 'Bán tổng hợp';

  @override
  String get oneOffJob => 'Việc khác (một lần)';

  @override
  String get orJoiner => ' hoặc ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc đã hết hạn';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc hết hạn sau $days ngày';
  }

  @override
  String get paperworkDrivingLicence => 'Bằng lái xe';

  @override
  String get paperworkEmpty =>
      'Thêm thuế đường bộ, bảo hiểm và các giấy tờ khác để được nhắc trước khi hết hạn.';

  @override
  String get paperworkEmptyAbroad =>
      'Thêm thuế đường bộ, bảo hiểm và các giấy tờ khác để được nhắc trước khi hết hạn.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Hết hạn ngày $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Hết hạn $date · còn $days ngày';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Hết hạn $date';
  }

  @override
  String get paperworkFitness => 'Giấy đăng kiểm';

  @override
  String get paperworkInspection => 'Giấy đăng kiểm';

  @override
  String get paperworkInsurance => 'Bảo hiểm';

  @override
  String get paperworkPickExpiry => 'Chọn ngày hết hạn';

  @override
  String get paperworkRegistration => 'Đăng ký xe';

  @override
  String get paperworkRoadTax => 'Thuế đường bộ';

  @override
  String get paperworkTaxToken => 'Thuế đường bộ';

  @override
  String get paperworkTitle => 'Giấy tờ';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Bảo dưỡng $maint + xăng $fuel';
  }

  @override
  String get pickDateOptional => 'Ngày (không bắt buộc)';

  @override
  String get precheckAllGood => 'Đều ổn';

  @override
  String get precheckChain => 'Sên';

  @override
  String get precheckChainHint =>
      'Chùng khoảng 2–3 cm, đã xịt dưỡng sên, không có đoạn bị kẹt';

  @override
  String get precheckControls => 'Điều khiển';

  @override
  String get precheckControlsHint =>
      'Phanh, côn, tay ga và dây cáp hoạt động trơn tru';

  @override
  String get precheckInstructions =>
      'Đi một vòng quanh xe và chạm vào mục nào chưa ổn. Khoảng 30 giây.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Phát hiện khi kiểm tra nhanh · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Kiểm tra lần cuối $days ngày trước',
      one: 'Kiểm tra lần cuối hôm qua',
      zero: 'Đã kiểm tra hôm nay',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Đèn';

  @override
  String get precheckLightsHint => 'Đèn pha, đèn hậu, đèn phanh, xi nhan, còi';

  @override
  String get precheckNeedsWork => 'Cần chú ý';

  @override
  String get precheckNever => 'Đi một vòng quanh xe 30 giây, mỗi tuần một lần';

  @override
  String get precheckOil => 'Nhớt & dầu phanh';

  @override
  String get precheckOilHint =>
      'Mức nhớt trong mắt thăm, không rò rỉ, dầu phanh trên vạch MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lưu $count vấn đề',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Chân chống';

  @override
  String get precheckStandsHint => 'Chống nghiêng và chống đứng bật lại tốt';

  @override
  String get precheckTires => 'Lốp & bánh xe';

  @override
  String get precheckTiresHint => 'Áp suất, gai lốp, không rách hay phồng';

  @override
  String get precheckTitle => 'Kiểm tra nhanh';

  @override
  String projectedDue(String date, String when) {
    return 'Dự kiến: $date ($when)';
  }

  @override
  String get quickPicks => 'Chọn nhanh';

  @override
  String get receiptLabel => 'Hóa đơn';

  @override
  String get receiptPickFailed => 'Không thêm được ảnh đó.';

  @override
  String get remindMeLater => 'Nhắc tôi sau';

  @override
  String get removeCheck => 'Gỡ hạng mục';

  @override
  String get ridingProfileNormal => 'Chủ yếu đường nhựa';

  @override
  String get ridingProfileNormalHelper =>
      'Chạy phố và đường trường, mặt đường khá tốt.';

  @override
  String get ridingProfileSevere => 'Đường bụi, ướt hoặc hư hỏng';

  @override
  String get ridingProfileSevereHelper =>
      'Bụi công trình, đường ngập nước, đường quê gồ ghề. Lọc gió và sên sẽ đến hạn sớm hơn.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Còn $days ngày',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'Còn $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'Còn $km hoặc $days ngày';
  }

  @override
  String rowOverBy(String km) {
    return 'Quá $km';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Quá $days ngày',
      zero: 'Đến hạn hôm nay',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Lưu lần bảo dưỡng · $count mục';
  }

  @override
  String get scheduleApproximate => 'Gần đúng';

  @override
  String get scheduleVerified => 'Theo sách hướng dẫn';

  @override
  String get serviceRecordColCost => 'Chi phí';

  @override
  String get serviceRecordColDate => 'Ngày';

  @override
  String get serviceRecordColOdometer => 'ODO';

  @override
  String get serviceRecordColShop => 'Tiệm sửa xe';

  @override
  String get serviceRecordColWork => 'Việc đã làm';

  @override
  String get serviceRecordFooter =>
      'Tạo bằng ThrottleIQ từ ghi chép của chính chủ xe';

  @override
  String serviceRecordGenerated(String date) {
    return 'Tạo ngày $date';
  }

  @override
  String get serviceRecordTitle => 'Hồ sơ bảo dưỡng';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần bảo dưỡng',
    );
    return '$_temp0 · tổng $total';
  }

  @override
  String get serviceVisit => 'Lần bảo dưỡng';

  @override
  String get setLastDone => 'Đặt lần cuối';

  @override
  String get setLastDoneHelper =>
      'Áng chừng cũng được. Đây chỉ là mốc để bắt đầu đếm.';

  @override
  String setLastDoneTitle(String item) {
    return '$item làm lần cuối khi nào?';
  }

  @override
  String get setupCardBody =>
      'Chọn lịch bảo dưỡng của xe và cho biết lần cuối thay nhớt, mọi ngày đến hạn sẽ sát thực tế.';

  @override
  String get setupCardTitle => 'Thiết lập bảo dưỡng';

  @override
  String get setupLastOilQuestion => 'Lần cuối thay nhớt là khi nào?';

  @override
  String get setupOilLabel => 'Nhớt máy';

  @override
  String get setupOilUnknown => 'Tôi không biết';

  @override
  String get setupOthersSame => 'Mọi thứ khác cũng làm trong lần đó';

  @override
  String get setupResetIntervals => 'Dùng chu kỳ của lịch này cho mọi hạng mục';

  @override
  String get setupResetIntervalsHelper =>
      'Thay các chu kỳ bạn đã sửa. Tắt để giữ phần bạn sửa.';

  @override
  String get setupRoadsLabel => 'Đường bạn hay đi';

  @override
  String get setupSave => 'Lưu và xem lịch bảo dưỡng';

  @override
  String get setupScheduleLabel => 'Lịch bảo dưỡng';

  @override
  String get setupTelemetryNote =>
      'Mức độ kẹt xe và phanh được đo từ các chuyến đi của bạn. Bạn có thể tắt trong cài đặt.';

  @override
  String get setupTitle => 'Thiết lập bảo dưỡng';

  @override
  String get shopKindAuthorized => 'Trung tâm dịch vụ';

  @override
  String get shopKindLocal => 'Thợ gần nhà';

  @override
  String get shopKindSelf => 'Tôi tự làm';

  @override
  String get shopNameHint => 'vd: Tiệm xe Anh Tuấn, Honda Head Quận 10';

  @override
  String get shopNameLabel => 'Ở đâu';

  @override
  String get showAllItems => 'Hiện mọi mục';

  @override
  String showMoreVisits(int count) {
    return 'Xem thêm $count';
  }

  @override
  String get showTrackedOnly => 'Chỉ hiện mục theo dõi';

  @override
  String snoozedFor(int days) {
    return 'OK, sẽ nhắc lại sau $days ngày.';
  }

  @override
  String get spendOil => 'Nhớt máy & lọc nhớt';

  @override
  String get spendParts => 'Phụ tùng & việc khác';

  @override
  String get spendVisits => 'Bảo dưỡng (không ghi chi tiết)';

  @override
  String get spentLast12Months => 'đã chi trong 12 tháng qua';

  @override
  String get statusUnknown => 'Chưa rõ';

  @override
  String get today => 'Hôm nay';

  @override
  String get undo => 'Hoàn tác';

  @override
  String get upNext => 'Tiếp theo';

  @override
  String get visitDetails => 'Chi tiết lần bảo dưỡng';

  @override
  String get visitPickSomething => 'Đánh dấu ít nhất một việc đã làm.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Đã ghi $count mục',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Tổng hóa đơn (không bắt buộc)';

  @override
  String get visitUpdated => 'Đã cập nhật lần bảo dưỡng';

  @override
  String get warnDaysBefore => 'Trước mấy ngày';

  @override
  String warnKmBefore(String unit) {
    return 'Trước mấy $unit';
  }

  @override
  String get whatWasDone => 'Đã làm những gì';

  @override
  String get odometerPhotoHelper => 'Nhập số hiện trong ảnh của bạn.';

  @override
  String get forumPulse => 'Dòng tin';

  @override
  String get forumHubs => 'Hội';

  @override
  String get pulseFilterAll => 'Tất cả';

  @override
  String get pulseFilterMyBikes => 'Xe của tôi';

  @override
  String get pulseFilterHelp => 'Hỏi & sửa';

  @override
  String get pulseFilterDiy => 'Tự làm';

  @override
  String get pulseFilterMostVoted => 'Nhiều bình chọn';

  @override
  String get pulseFilterSaved => 'Đã lưu';

  @override
  String get pulseEmptyTitle => 'Ở đây còn yên ắng quá';

  @override
  String get pulseEmptyBody =>
      'Theo dõi vài hội hoặc thêm xe trong Nhà xe, thảo luận mới nhất sẽ hiện ở đây.';

  @override
  String get pulseExploreHubs => 'Khám phá các hội';

  @override
  String get pulseNoPostsYet =>
      'Các hội của bạn chưa có thảo luận nào. Hãy mở đầu nhé!';

  @override
  String get pulseNoMatches => 'Chưa có bài viết nào khớp bộ lọc này.';

  @override
  String get pulseNoSaved =>
      'Chạm biểu tượng dấu trang ở bài viết bất kỳ để lưu vào đây.';

  @override
  String get savePost => 'Lưu bài viết';

  @override
  String get unsavePost => 'Bỏ khỏi mục đã lưu';

  @override
  String get searchForumsHint => 'Tìm diễn đàn, hãng xe, biker';

  @override
  String get startDiscussion => 'Mở thảo luận';

  @override
  String get createRiderClub => 'Tạo CLB';

  @override
  String get yourGarageHubs => 'Nhà xe của bạn';

  @override
  String get garageHubEmpty =>
      'Thêm xe trong Nhà xe để mở các thảo luận sửa lỗi và tinh chỉnh dành riêng cho chủ xe.';

  @override
  String get openGarage => 'Mở Nhà xe';

  @override
  String get askOwners => 'Hỏi chủ xe';

  @override
  String get browseModelBoard => 'Xem chuyên mục';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chủ đề',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Khu của các hãng';

  @override
  String get openPaddock => 'Vào khu';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count biker',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Chuyên mục';

  @override
  String get communityClubs => 'CLB biker';

  @override
  String get clubMaintainerBadge => 'Quản trị viên';

  @override
  String get boardWrenchBench => 'Bàn đồ nghề';

  @override
  String get boardWrenchBenchBlurb => 'Bảo dưỡng, chăm sóc, tự sửa tại nhà';

  @override
  String get boardSparkPlug => 'Góc bugi';

  @override
  String get boardSparkPlugBlurb => 'Điện, ắc quy, chỉnh ECU';

  @override
  String get boardApexLab => 'Xưởng ôm cua';

  @override
  String get boardApexLabBlurb => 'Kỹ năng lái, chạy track, vào cua';

  @override
  String get boardTwoStroke => 'Khói hai thì';

  @override
  String get boardTwoStrokeBlurb => 'Xe 2 thì cổ, bình xăng con, pha nhớt';

  @override
  String get boardEngineRebuild => 'Đại tu máy';

  @override
  String get boardEngineRebuildBlurb =>
      'Đầu quy lát, xi lanh, trục khuỷu, gia công cơ khí';

  @override
  String get boardOilReviews => 'Đánh giá nhớt';

  @override
  String get boardOilReviewsBlurb => 'Nhớt máy, cấp nhớt, chu kỳ thay';

  @override
  String get boardDirtTrails => 'Off-road & đường mòn';

  @override
  String get boardDirtTrailsBlurb => 'Xe địa hình và chạy đường mòn';

  @override
  String get boardMileageLab => 'Phòng thử tiêu hao';

  @override
  String get boardMileageLabBlurb => 'Mẹo tiết kiệm xăng và số liệu thực tế';

  @override
  String openBrandForumNamed(String brand) {
    return 'Mở diễn đàn hãng \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Loại bài viết';

  @override
  String get forumPostTypeTroubleshoot => 'Tìm lỗi';

  @override
  String get forumPostTypeDiyGuide => 'Hướng dẫn tự làm';

  @override
  String get forumPostTypeGearReview => 'Đánh giá đồ đi xe';

  @override
  String get forumPostTypeGeneral => 'Chung';

  @override
  String get forumTagSolved => 'Đã giải quyết';

  @override
  String get forumTagHelpNeeded => 'Cần giúp';

  @override
  String get forumTagGuide => 'Hướng dẫn';

  @override
  String get forumTagGear => 'Đồ đi xe';

  @override
  String get forumAttachMyBike => 'Hiện xe của tôi trong bài này';

  @override
  String get forumNoBikeToAttach =>
      'Thêm xe trong Nhà xe để hiện xe trên bài viết của bạn.';

  @override
  String get forumAttachmentRide => 'Tóm tắt chuyến đi';

  @override
  String get forumAttachmentMaintenance => 'Sổ bảo dưỡng';

  @override
  String get forumRemoveAttachment => 'Gỡ tệp đính kèm';

  @override
  String attachmentSharedFrom(String name) {
    return 'Chia sẻ từ sổ ghi của $name.';
  }

  @override
  String get forumAcceptedSolution => 'Giải pháp được chọn';

  @override
  String get forumAcceptSolution => 'Chọn làm giải pháp';

  @override
  String get forumUnacceptSolution => 'Bỏ chọn giải pháp';

  @override
  String get forumMarkSolved => 'Đánh dấu đã xong';

  @override
  String get forumReopen => 'Mở lại';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Không cập nhật được giải pháp: $e';
  }

  @override
  String get shareToForum => 'Chia sẻ lên diễn đàn';

  @override
  String rideAttachmentTitle(String date) {
    return 'Chuyến đi ngày $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Thêm ảnh ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài viết',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Không tải ảnh lên được: $e';
  }

  @override
  String get chatTyping => 'đang nhập…';

  @override
  String get signOutFailed => 'Không đăng xuất được. Vui lòng thử lại.';

  @override
  String get deleteAccountFailed =>
      'Không xóa được tài khoản của bạn. Vui lòng thử lại.';

  @override
  String get deleteAccountOffline =>
      'Không có kết nối. Kiểm tra internet rồi thử lại.';

  @override
  String get updateRequiredTitle => 'Cần cập nhật';

  @override
  String get updateRequiredBody =>
      'Phiên bản ThrottleIQ này không còn hoạt động với máy chủ. Hãy cài phiên bản mới nhất để tiếp tục sử dụng.';

  @override
  String get updateRequiredAction => 'Tải phiên bản mới nhất';

  @override
  String get updateRequiredPlayAction => 'Cập nhật trên Google Play';

  @override
  String get updateRequiredExportRides => 'Xuất chuyến đi của tôi';

  @override
  String get updateRequiredNoRidesToExport =>
      'Điện thoại này không có chuyến đi nào để xuất.';

  @override
  String get sideloadBlockedTitle => 'Cài ThrottleIQ từ Google Play';

  @override
  String get sideloadBlockedBody =>
      'Bản ThrottleIQ này không được cài từ Google Play (ví dụ: tệp APK bạn tải về hoặc tự build), nên không thể kết nối với máy chủ. Hãy cài từ Google Play, hoặc xem thử ở chế độ demo.';

  @override
  String get sideloadBlockedPlayAction => 'Mở Cửa hàng Play';

  @override
  String get sideloadBlockedTesting =>
      'Thiết bị của bạn không có Google Play? Nhắn cho chúng tôi qua WhatsApp (01327045005) để được giúp.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Nhắn qua WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Thử chế độ demo';

  @override
  String get reauthRequiredTitle => 'Xác nhận đúng là bạn';

  @override
  String get reauthRequiredBody =>
      'Để bảo mật, hãy nhập mật khẩu để xác nhận việc xóa tài khoản.';

  @override
  String get reauthWrongPassword => 'Mật khẩu này không đúng.';

  @override
  String get reauthFailed =>
      'Không xác nhận được danh tính của bạn. Tài khoản chưa bị xóa.';

  @override
  String get navGarageLabel => 'Nhà xe';

  @override
  String get archiveAlsoDelete => 'Xóa luôn (không bắt buộc):';

  @override
  String get archiveOptSharedRides => 'Chuyến đi đã chia sẻ';

  @override
  String get archiveOptSharedRidesHint =>
      'Gỡ các chuyến đi của xe này khỏi bảng tin cộng đồng.';

  @override
  String get archiveOptMiles => 'Số km đã tính';

  @override
  String get archiveOptMilesHint =>
      'Đặt lại quãng đường và số chuyến của xe này. Các chuyến đi vẫn còn trong lịch sử.';

  @override
  String get archiveOptServiceLogs => 'Sổ bảo dưỡng';

  @override
  String get archiveOptServiceLogsHint => 'Xóa lịch sử bảo dưỡng của xe này.';

  @override
  String get archiveOptPhotos => 'Ảnh';

  @override
  String get archiveOptPhotosHint => 'Gỡ ảnh xe và hóa đơn bảo dưỡng.';

  @override
  String get archiveBikeConfirm => 'Lưu trữ xe';

  @override
  String get bikeArchivedTitle => 'Đã lưu trữ xe';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike đã được lưu trữ. Vào $date, sau ba tháng nữa, xe cùng mọi chuyến đi và sổ ghi của xe sẽ bị xóa vĩnh viễn. Trước thời điểm đó, bạn có thể bỏ lưu trữ, tải một bản sao dữ liệu hoặc xóa ngay.';
  }

  @override
  String get downloadLocalCopy => 'Tải bản sao về máy';

  @override
  String get deleteNowAction => 'Xóa ngay';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days ngày',
      zero: 'chưa đầy một ngày',
    );
    return 'Sẽ xóa sau $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Không xuất được: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Không gỡ được các chuyến đi đã chia sẻ nên xe chưa được lưu trữ. Kiểm tra kết nối rồi thử lại.';

  @override
  String get badgeHowToEarn => 'Cách đạt được';

  @override
  String badgeEarnedOn(String date) {
    return 'Đạt ngày $date';
  }

  @override
  String get badgeEarnedStatus => 'Đã đạt';

  @override
  String get badgeLockedStatus => 'Chưa mở';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'Còn $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Chia sẻ';

  @override
  String badgeShareText(String badge) {
    return 'Mình vừa đạt huy hiệu $badge trên ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Chạm để xem chi tiết';

  @override
  String tourStepCounter(int current, int total) {
    return 'Bước $current/$total';
  }

  @override
  String get tourBack => 'Quay lại';

  @override
  String get tourNext => 'Tiếp';

  @override
  String get tourFinish => 'Lên xe thôi';

  @override
  String get tourShowMeLive => 'Xem màn hình này';

  @override
  String get tourRecordTitle => 'Sẵn sàng, lên đường';

  @override
  String get tourRecordSubtitle =>
      'Tab Ghi là điểm xuất phát: chọn xe, chọn cách đi rồi lên đường.';

  @override
  String get tourRecordBikeTitle => 'Xe đang dùng';

  @override
  String get tourRecordBikeBody =>
      'Thẻ xe ở trên cùng là chiếc được tính cho chuyến này. Chạm vào để đổi xe.';

  @override
  String get tourRecordModeTitle => 'Một mình hoặc nhóm';

  @override
  String get tourRecordModeBody =>
      'Đi một mình, hoặc bắt đầu đi nhóm rồi mời bạn bè hay chia sẻ mã tham gia.';

  @override
  String get tourRecordStartTitle => 'Giữ để bắt đầu';

  @override
  String get tourRecordStartBody =>
      'Nhấn và giữ vòng tròn bắt đầu, nên lỡ chạm nhầm cũng không bắt đầu chuyến đi.';

  @override
  String get tourCockpitTitle => 'Màn hình lái trực tiếp';

  @override
  String get tourCockpitSubtitle =>
      'Khi bắt đầu, màn hình lái hiện toàn màn hình, liếc qua là đọc được.';

  @override
  String get tourCockpitLocation => 'Ghi › Bắt đầu chuyến đi';

  @override
  String get tourCockpitGaugesTitle => 'Liếc qua là thấy tốc độ';

  @override
  String get tourCockpitGaugesBody =>
      'Tốc độ, quãng đường và tốc độ trung bình hiện cỡ lớn, đọc được từ giá đỡ trên tay lái. Tạm dừng, tiếp tục hoặc kết thúc bất cứ lúc nào.';

  @override
  String get tourCockpitShareTitle => 'Chia sẻ vị trí trực tiếp';

  @override
  String get tourCockpitShareBody =>
      'Gửi gia đình liên kết trực tiếp để theo dõi chuyến đi của bạn. Liên kết dừng khi chuyến đi kết thúc.';

  @override
  String get tourCockpitSafetyTitle => 'Cảnh báo khi lái';

  @override
  String get tourCockpitSafetyBody =>
      'Nhận cảnh báo quá tốc độ, phanh gấp và mệt mỏi. ThrottleIQ hiện chưa có khả năng phát hiện tai nạn và chưa thể liên hệ với ai thay bạn.';

  @override
  String get tourAutoTitle => 'Tự động ghi';

  @override
  String get tourAutoSubtitle =>
      'Quên bấm bắt đầu? ThrottleIQ có thể nhận ra chuyến đi và ghi lại giúp bạn.';

  @override
  String get tourAutoLocation => 'Nhà xe › Cài đặt';

  @override
  String get tourAutoDetectTitle => 'Chỉ cần bật một lần';

  @override
  String get tourAutoDetectBody =>
      'Bật \"Tự động nhận diện chuyến đi\" trong Cài đặt, việc ghi sẽ tự bắt đầu khi bạn chạy xe đi.';

  @override
  String get tourAutoFilterTitle => 'Bỏ qua chuyến ngắn';

  @override
  String get tourAutoFilterBody =>
      'Đi bộ và các chuyến rất ngắn được bỏ qua. Chuyến đi xe buýt hoặc ô tô vẫn có thể bị ghi: hãy xóa, quãng đường sẽ được trừ khỏi xe của bạn.';

  @override
  String get tourAutoHistoryTitle => 'Xem lại chuyến nhận diện';

  @override
  String get tourAutoHistoryBody =>
      'Các chuyến được nhận diện hiện trong danh sách Chuyến đi. Mở một chuyến để kiểm tra hoặc xóa.';

  @override
  String get tourRidesTitle => 'Chuyến đi của bạn qua con số';

  @override
  String get tourRidesSubtitle =>
      'Tab Chuyến đi biến mỗi chuyến thành xu hướng, điểm số và huy hiệu.';

  @override
  String get tourRidesScoreTitle => 'Điểm và cấp biker';

  @override
  String get tourRidesScoreBody =>
      'Điểm cho biết bạn lái mượt đến đâu. Cấp tăng theo quãng đường bạn đi.';

  @override
  String get tourRidesChartsTitle => 'Biểu đồ xu hướng';

  @override
  String get tourRidesChartsBody =>
      'Mở tab Phân tích để xem quãng đường và tốc độ theo thời gian. Trong Lịch sử, mở Mọi chuyến đi để sắp xếp và xem tóm tắt từng chuyến.';

  @override
  String get tourRidesBadgesTitle => 'Huy hiệu';

  @override
  String get tourRidesBadgesBody =>
      'Chạm ảnh của bạn cạnh Hành trình của bạn để mở hồ sơ. Huy hiệu nằm ở đó; chạm vào huy hiệu bất kỳ để xem cách mở khóa.';

  @override
  String get tourGarageTitle => 'Nhà xe của bạn';

  @override
  String get tourGarageSubtitle =>
      'Mọi chiếc xe của bạn, mỗi xe có chuyến đi, quãng đường và lịch sử bảo dưỡng riêng.';

  @override
  String get tourGarageActiveTitle => 'Chọn xe đang dùng';

  @override
  String get tourGarageActiveBody =>
      'Chuyến đi và số km mới được tính cho xe đang dùng. Đổi bất cứ lúc nào.';

  @override
  String get tourGarageDetailTitle => 'Trang của từng xe';

  @override
  String get tourGarageDetailBody =>
      'Chạm vào xe để mở trang bảo dưỡng: hạng mục, xăng và chuyến đi. Sửa ảnh và thông số từ menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Lưu trữ xe cũ';

  @override
  String get tourGarageArchiveBody =>
      'Đã bán xe? Hãy lưu trữ. Xe nằm trong Xe đã lưu trữ 90 ngày và bạn có thể bỏ lưu trữ trong thời gian đó.';

  @override
  String get tourMaintenanceTitle => 'Bảo dưỡng đúng lịch';

  @override
  String get tourMaintenanceSubtitle =>
      'Nhắc bảo dưỡng theo số km bạn thực sự chạy.';

  @override
  String get tourMaintenanceLocation => 'Nhà xe › Bảo dưỡng';

  @override
  String get tourMaintenanceDueTitle => 'Liếc qua là biết mục đến hạn';

  @override
  String get tourMaintenanceDueBody =>
      'Nhớt, sên, phanh và nhiều mục khác, mỗi mục có đếm ngược theo màu tới lần bảo dưỡng tiếp theo.';

  @override
  String get tourMaintenanceOdoTitle => 'Đồng bộ ODO';

  @override
  String get tourMaintenanceOdoBody =>
      'Thỉnh thoảng nhập số ODO thực của xe để mọi đếm ngược luôn chính xác.';

  @override
  String get tourMaintenanceLogTitle => 'Ghi bảo dưỡng';

  @override
  String get tourMaintenanceLogBody =>
      'Ghi lại việc đã làm và đếm ngược bắt đầu lại.';

  @override
  String get tourPlacesTitle => 'Địa điểm cho biker';

  @override
  String get tourPlacesSubtitle =>
      'Cây xăng, tiệm sửa xe, phụ tùng và chỗ tụ tập gần bạn, trên bản đồ hoặc danh sách.';

  @override
  String get tourPlacesMapTitle => 'Bản đồ và bộ lọc';

  @override
  String get tourPlacesMapBody =>
      'Lọc theo danh mục, chuyển giữa bản đồ và danh sách, và xem chỉ đường tới địa điểm bất kỳ.';

  @override
  String get tourPlacesSavedTitle => 'Địa điểm đã lưu';

  @override
  String get tourPlacesSavedBody =>
      'Chạm Đã lưu, cạnh Tất cả, để xem các địa điểm bạn đã đánh dấu. Dùng được khi ngoại tuyến.';

  @override
  String get tourPlacesAddTitle => 'Thêm địa điểm';

  @override
  String get tourPlacesAddBody =>
      'Biết thợ giỏi? Hãy thêm vào, và chấm điểm địa điểm để giúp biker khác.';

  @override
  String get tourSocialTitle => 'Đi cùng nhau';

  @override
  String get tourSocialSubtitle =>
      'Chia sẻ chuyến đi, tìm biker và nói chuyện xe cộ, tất cả ở một chỗ.';

  @override
  String get tourSocialFeedTitle => 'Bảng tin và mọi người';

  @override
  String get tourSocialFeedBody =>
      'Xem các chuyến được chia sẻ, tìm biker để theo dõi và nhắn tin trực tiếp cho họ.';

  @override
  String get tourSocialForumsTitle => 'Diễn đàn';

  @override
  String get tourSocialForumsBody =>
      'Diễn đàn theo dòng xe để bàn chuyện độ xe, sự cố và hẹn gặp.';

  @override
  String get tourSocialGroupTitle => 'Đi nhóm';

  @override
  String get tourSocialGroupBody =>
      'Đi cả đoàn trên bản đồ trực tiếp, có bộ đàm để nói với cả nhóm.';

  @override
  String get tourProfileTitle => 'Hồ sơ biker của bạn';

  @override
  String get tourProfileSubtitle =>
      'Trang công khai của bạn: thống kê, nhà xe, người theo dõi và người bạn theo dõi.';

  @override
  String get tourProfileLocation => 'Nhà xe › Xem hồ sơ';

  @override
  String get tourProfileQrTitle => 'Theo dõi bằng QR';

  @override
  String get tourProfileQrBody =>
      'Đưa mã QR để bạn đồng hành theo dõi bạn chỉ với một lần quét, hoặc quét mã của họ.';

  @override
  String get tourProfilePrivacyTitle => 'Bạn chọn ai xem được gì';

  @override
  String get tourProfilePrivacyBody =>
      'Trong Sửa hồ sơ, chọn ai xem được hồ sơ và xe của bạn.';

  @override
  String get tourProfileSafeQrTitle => 'Thẻ y tế SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'Trong Cài đặt, tạo thẻ quét được có nhóm máu và liên hệ khẩn cấp dành cho người sơ cứu.';

  @override
  String get tourForumsFindTitle => 'Tìm diễn đàn cho xe của bạn';

  @override
  String get tourForumsFindBody =>
      'Bài viết gần đây hiện trước. Cuộn xuống một chút để thấy diễn đàn của xe bạn, Hãng xe và các chuyên mục, hoặc tìm theo xe hay chủ đề.';

  @override
  String get tourForumsAskTitle => 'Hỏi và trả lời';

  @override
  String get tourForumsAskBody =>
      'Chạm Đăng để hỏi về sự cố, chia sẻ hướng dẫn tự làm hoặc đánh giá đồ đi xe. Câu trả lời khắc phục được sẽ được đánh dấu là giải pháp.';

  @override
  String get tourForumsBikeTitle => 'Khoe xe của bạn';

  @override
  String get tourForumsBikeBody =>
      'Đính kèm xe hoặc sổ bảo dưỡng vào bài viết để mọi người biết chính xác bạn đang đi xe gì.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Mọi chiếc xe của bạn, mỗi xe có ODO và lịch sử bảo dưỡng riêng.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Bảo dưỡng mở theo xe đang dùng. Đổi bất cứ lúc nào.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Chạm vào xe để mở trang bảo dưỡng: hạng mục và xăng. Sửa ảnh và thông số từ menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Trang công khai của bạn: thống kê và nhà xe.';

  @override
  String get fuelTitle => 'Xăng';

  @override
  String get fuelLogTitle => 'Sổ xăng';

  @override
  String get fuelAddTitle => 'Ghi lần đổ xăng';

  @override
  String get fuelEditTitle => 'Sửa lần đổ xăng';

  @override
  String get fuelLitersLabel => 'Lít';

  @override
  String get fuelGallonsLabel => 'Gallon';

  @override
  String get fuelKmAgoLabel => 'Đã đổ cách đây bao nhiêu km? (không bắt buộc)';

  @override
  String get fuelMilesAgoLabel =>
      'Đã đổ cách đây bao nhiêu dặm? (không bắt buộc)';

  @override
  String get fuelKmAgoHint =>
      'Quên ghi? Nhập số km đã chạy từ lúc đó, ODO sẽ được lùi lại tương ứng.';

  @override
  String get fuelMilesAgoHint =>
      'Quên ghi? Nhập số dặm đã chạy từ lúc đó, ODO sẽ được lùi lại tương ứng.';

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
    return '$item sau $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item quá hạn $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item đến hạn';
  }

  @override
  String get widgetServiceFallback => 'Bảo dưỡng';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ngày',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Chưa có dữ liệu';

  @override
  String get widgetNoServiceData => 'Chưa có dữ liệu bảo dưỡng';

  @override
  String get widgetNoBike => 'Chưa có xe';

  @override
  String get widgetNoFuelData => 'Chưa ghi lần đổ nào';

  @override
  String widgetStreakDays(int count) {
    return 'Chuỗi $count ngày';
  }

  @override
  String get fuelTotalCostLabel => 'Tổng tiền đã trả';

  @override
  String get fuelPricePerLiterLabel => 'Giá mỗi lít';

  @override
  String get fuelPriceHint =>
      'Nhập hai trong ba số: lít, tổng tiền và giá mỗi lít; số còn lại được tự tính.';

  @override
  String get fuelPriceHintGallons =>
      'Nhập hai trong ba số: gallon, tổng tiền và giá mỗi gallon; số còn lại được tự tính.';

  @override
  String get fuelFullTankLabel => 'Đổ đầy bình';

  @override
  String fuelFullTankHint(String unit) {
    return 'Cần để tính $unit. Tắt nếu chỉ đổ thêm một phần.';
  }

  @override
  String get fuelStationLabel => 'Cây xăng (không bắt buộc)';

  @override
  String get fuelSave => 'Lưu lần đổ xăng';

  @override
  String get fuelSaved => 'Đã lưu lần đổ xăng';

  @override
  String get fuelUpdated => 'Đã cập nhật lần đổ xăng';

  @override
  String get fuelSaveFailed => 'Không lưu được lần đổ xăng. Vui lòng thử lại.';

  @override
  String get fuelDeleteTitle => 'Xóa lần đổ xăng này?';

  @override
  String get fuelDeleteBody =>
      'Lần này sẽ bị xóa khỏi điện thoại và bản sao lưu của bạn.';

  @override
  String get fuelDeleted => 'Đã xóa lần đổ xăng';

  @override
  String get fuelMoneyRequired => 'Nhập tổng tiền hoặc giá mỗi lít';

  @override
  String get fuelMoneyRequiredGallons => 'Nhập tổng tiền hoặc giá mỗi gallon';

  @override
  String get fuelOdometerBelowEarlier =>
      'Thấp hơn ODO của lần đổ xăng trước đó';

  @override
  String get visitOdometerBelowEarlier =>
      'Thấp hơn số của lần bảo dưỡng trước. Nếu đồng hồ ODO đã được thay, bạn vẫn có thể lưu.';

  @override
  String get fuelOdometerAboveLater => 'Cao hơn ODO của lần đổ xăng sau đó';

  @override
  String get fuelEmptyTitle => 'Chưa ghi lần đổ xăng nào';

  @override
  String fuelEmptyBody(String unit) {
    return 'Ghi mỗi lần đổ xăng để xem $unit thực và tiền xăng.';
  }

  @override
  String get fuelPartial => 'Một phần';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit TB';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return '$unit gần nhất';
  }

  @override
  String get fuelTotalSpent => 'Tiền xăng';

  @override
  String get fuelTotalLiters => 'Lít';

  @override
  String fuelCostPerKm(String unit) {
    return 'Chi phí mỗi $unit';
  }

  @override
  String get fuelAvgPrice => 'Giá TB/L';

  @override
  String get fuelAvgPriceGallon => 'Giá TB/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lần đổ xăng',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit sẽ hiện sau hai lần đổ đầy bình.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Chưa có lần đổ xăng nào. Hãy ghi một lần để theo dõi $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'TB $efficiency $unit · đổ gần nhất $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Đổ gần nhất $date';
  }

  @override
  String get archiveOptFuelLogs => 'Sổ xăng';

  @override
  String get archiveOptFuelLogsHint => 'Xóa lịch sử đổ xăng của xe này.';

  @override
  String get chartFuelSpend => 'Tiền xăng mỗi tháng';

  @override
  String get chartFuelEfficiency => 'Mức tiêu hao';

  @override
  String get chartFuelCostPerKm => 'Tiền xăng mỗi km';

  @override
  String get chartFuelGallons => 'Số gallon mỗi tháng';

  @override
  String get chartFuelLiters => 'Số lít mỗi tháng';

  @override
  String get fuelChartEmptyHint => 'Ghi các lần đổ xăng để xem mục này';

  @override
  String get analyticsColMonth => 'Tháng';

  @override
  String get analyticsColFillUps => 'Lần đổ';

  @override
  String get analyticsColDistance => 'Quãng đường';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Mức cao nhất của bạn là $value vào $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chặng đầy bình',
    );
    return 'Trung bình $value qua $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Ghi hai lần đổ đầy bình để đo mục này.';

  @override
  String get oemGuideTitle => 'Giữ cho việc ghi không bị ngắt';

  @override
  String oemGuideIntro(String brand) {
    return 'Điện thoại $brand đóng ứng dụng chạy nền để tiết kiệm pin, có thể làm chuyến đi bị ghi dở. Đổi ba cài đặt này một lần là xong.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Bật Tự khởi chạy (còn gọi là Tự khởi động hoặc Tự động khởi động nền) cho ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Mở cài đặt Tự khởi chạy';

  @override
  String get oemGuideStepBattery =>
      'Trong thông tin ứng dụng ThrottleIQ, đặt Pin thành \"Không hạn chế\" hoặc \"Cho phép hoạt động nền\".';

  @override
  String get oemGuideStepLock =>
      'Trong ứng dụng gần đây, khóa ThrottleIQ (nhấn giữ hoặc kéo thẻ xuống) để không bị đóng khi dọn ứng dụng.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Hướng dẫn từng bước cho điện thoại $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Chuyến đi bị ghi dở trên $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Điện thoại $brand có thể đóng ThrottleIQ giữa chuyến để tiết kiệm pin. Ba cài đặt sẽ ngăn việc đó, chỉ mất một phút.';
  }

  @override
  String get oemGuideShowMe => 'Chỉ cho tôi';

  @override
  String get oemGuideStepSleepingApps =>
      'Trong Pin (Chăm sóc pin và thiết bị) → Giới hạn sử dụng dưới nền, gỡ ThrottleIQ khỏi Ứng dụng nghỉ và Ứng dụng nghỉ sâu.';

  @override
  String get oemGuideOpenBatterySettings => 'Mở cài đặt pin';

  @override
  String get oemGuideSettingsTitle => 'Chuyến đi hay bị ngắt?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Cài đặt pin giúp điện thoại $brand ghi liên tục';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Một số điện thoại đóng ứng dụng chạy nền để tiết kiệm pin, có thể làm chuyến đi bị ghi dở. Nếu hay gặp, hãy đổi ba cài đặt này một lần.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Hướng dẫn từng bước cho điện thoại khác';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Cài đặt pin giúp điện thoại ghi liên tục';

  @override
  String get yourThrottleIqSection => 'ThrottleIQ của bạn';

  @override
  String get yourThrottleIqDescription =>
      'Chỉ giữ những gì bạn dùng. Tắt mục nào thì mục đó được ẩn và ngừng thu thập dữ liệu. Không có gì bị xóa, nên bạn có thể bật lại bất cứ lúc nào.';

  @override
  String get communityFieldLabel => 'Cộng đồng';

  @override
  String get communityFullLabel => 'Tất cả';

  @override
  String get communityFullDescription => 'Chuyến đi, biker & diễn đàn';

  @override
  String get communityForumsLabel => 'Chỉ diễn đàn';

  @override
  String get communityForumsDescription =>
      'Không bảng tin, không mục Mọi người';

  @override
  String get communityOffLabel => 'Tắt';

  @override
  String get communityOffDescription => 'Không có cộng đồng';

  @override
  String get placesModuleTitle => 'Địa điểm & lộ trình';

  @override
  String get placesModuleSubtitle =>
      'Cây xăng, thợ sửa xe, chốt CSGT và lộ trình đã lưu';

  @override
  String get rideTrackingModuleTitle => 'Theo dõi chuyến đi';

  @override
  String get rideTrackingModuleSubtitle =>
      'Ghi chuyến, phân tích và ODO tự động. Có dùng vị trí của bạn.';

  @override
  String get moduleKeepOnAction => 'Giữ bật';

  @override
  String get moduleTurnOffAction => 'Tắt';

  @override
  String get communityForumsOnlyWarningTitle => 'Ẩn chuyến đi và biker?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Bạn sẽ không thấy các chuyến người khác chia sẻ và không thể theo dõi, nhắn tin hay đi nhóm với ai. Biker đi cùng cung đường thường là người đầu tiên báo có đường bị chặn.';

  @override
  String get communityOffWarningTitle => 'Tắt cộng đồng?';

  @override
  String get communityOffWarningBody =>
      'Bạn cũng sẽ mất diễn đàn, nơi những người đi đúng dòng xe của bạn trả lời câu hỏi và chia sẻ cách sửa. Những gì bạn đã đăng vẫn còn.';

  @override
  String get placesOffWarningTitle => 'Tắt Địa điểm?';

  @override
  String get placesOffWarningBody =>
      'Bạn sẽ không thấy các địa điểm do biker thêm hoặc từ OpenStreetMap (cây xăng, thợ sửa xe, chốt CSGT, camera tốc độ) và các lộ trình đã lưu.';

  @override
  String get rideTrackingOffWarningTitle => 'Tắt theo dõi chuyến đi?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ sẽ ngừng dùng vị trí của bạn. Ghi chuyến, phân tích và nhận diện chuyến đi sẽ tắt, và lịch nhắc bảo dưỡng chỉ dựa vào số ODO bạn nhập. Các chuyến đi cũ vẫn được giữ.';

  @override
  String get rideTrackingOffDuringRide =>
      'Hãy kết thúc chuyến đi trước khi tắt theo dõi chuyến đi.';

  @override
  String get modulesUpdatedSnack =>
      'Xong. Các tab giờ chỉ hiện những gì bạn dùng.';

  @override
  String get simpleRidesWeekTitle => '7 ngày qua';

  @override
  String get simpleRidesListTitle => 'Chuyến đi của bạn';

  @override
  String get simpleRidesFuel => 'Tiền xăng (ước tính)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Số km mỗi ngày, 7 ngày qua: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Xăng khoảng $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours giờ $minutes phút';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes phút';
  }

  @override
  String get simpleRidesEmptyTitle => 'Chưa có chuyến đi nào';

  @override
  String get simpleRidesEmptyBody =>
      'Bắt đầu một chuyến, chuyến đi sẽ hiện ở đây kèm quãng đường, thời gian và tiền xăng.';

  @override
  String get simpleRidesStartRide => 'BẮT ĐẦU';

  @override
  String get simpleRidesNoBikeTitle => 'Hãy thêm xe trước';

  @override
  String get simpleRidesNoBikeBody =>
      'Chuyến đi được lưu theo xe, nên hãy thêm xe để bắt đầu.';

  @override
  String get simpleRidesAddBike => 'Thêm xe';

  @override
  String get simpleRidesDistance => 'Quãng đường';

  @override
  String get simpleRidesTime => 'Thời gian';

  @override
  String get simpleRidesTopSpeed => 'Tốc độ tối đa';

  @override
  String get simpleRidesAvgSpeed => 'Tốc độ trung bình';

  @override
  String get simpleRidesNotFound => 'Chuyến này không có trên điện thoại này.';

  @override
  String get simpleBikeChecksTitle => 'Bảo dưỡng';

  @override
  String get simpleBikeCheckOk => 'Ổn';

  @override
  String get simpleBikeCheckDone => 'Đã làm';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hạng mục đang ổn',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Chưa thiết lập hạng mục nào. Cho biết từng mục làm lần cuối khi nào, chúng tôi sẽ nhắc bạn.';

  @override
  String get simpleBikeSetupAction => 'Thiết lập bảo dưỡng';

  @override
  String get simpleBikeFuelTitle => 'Lịch sử đổ xăng';

  @override
  String get simpleBikeFuelEmpty => 'Chưa có lần đổ xăng nào.';

  @override
  String get simpleBikeAddFuel => 'Ghi xăng';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Tìm gần đây';

  @override
  String get simpleBikeNearbyAction => 'Tìm cây xăng và thợ sửa xe gần tôi';

  @override
  String get simpleBikeNearbyFuel => 'Cây xăng';

  @override
  String get simpleBikeNearbyGarage => 'Thợ sửa xe';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Không tìm thấy trong $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'cách $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Hãy thêm xe trước';

  @override
  String get simpleBikeNoBikeBody =>
      'Hạng mục bảo dưỡng, xăng và giấy tờ của xe sẽ hiện ở đây.';

  @override
  String get simpleBikeAddBike => 'Thêm xe';

  @override
  String get simpleModeTitle => 'Chế độ Đơn giản';

  @override
  String get simpleModeSubtitle =>
      'Chỉ những gì cơ bản: nút to, số dễ đọc. Tắt bất cứ lúc nào để có lại mọi thứ.';

  @override
  String get simpleModeOnTitle => 'Chuyển sang chế độ Đơn giản?';

  @override
  String get simpleModeOnBody =>
      'Bạn sẽ chỉ thấy những phần cơ bản. Diễn đàn, trò chuyện, bảng tin, Địa điểm, lộ trình và thống kê chi tiết được ẩn, không bị xóa. Tắt bất cứ lúc nào trong Cài đặt để có lại.';

  @override
  String get simpleModeOnAction => 'Dùng Đơn giản';

  @override
  String get simpleModeNavHome => 'Trang chủ';

  @override
  String get simpleModeNavBike => 'Xe';

  @override
  String get simpleModeOffSnack => 'Ứng dụng đầy đủ đã trở lại.';

  @override
  String get simpleModeCommunityPeople =>
      'Chế độ Đơn giản giữ lại Mọi người: tìm và theo dõi biker. Diễn đàn, trò chuyện và bảng tin được ẩn.';

  @override
  String get simpleModeCommunityHidden =>
      'Cộng đồng được ẩn trong chế độ Đơn giản.';

  @override
  String get simpleHomeOpenRide => 'Đang có chuyến đi: mở ra';

  @override
  String get simpleHomeNoBike =>
      'Thêm xe để xem chuyến đi, xăng và bảo dưỡng ở một chỗ.';

  @override
  String get simpleHomeNoFuel =>
      'Chưa ghi xăng. Hãy ghi lần đổ tới để xem tiền xăng và mức tiêu hao.';

  @override
  String get simpleHomeThisMonth => 'Tháng này';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit đã đi';
  }

  @override
  String get simpleHomeFuelSpent => 'tiền xăng';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Tiêu hao $kmpl $unit · tốt';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Tiêu hao $kmpl $unit · tạm ổn';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Tiêu hao $kmpl $unit · hao xăng hơn bình thường';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Bình thường của bạn: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Mức tiêu hao: chưa đủ dữ liệu. Đổ đầy bình hai lần để xem.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Tiêu hao $kmpl $unit · cần thêm một lần đầy bình để đánh giá';
  }

  @override
  String get simpleHomeHelp => 'Khẩn cấp';

  @override
  String get simpleHomeHelpTitle => 'Khẩn cấp';

  @override
  String get simpleHomeHelpBody =>
      'Gọi cho người thân, hoặc nhắn cho họ vị trí của bạn. Không có gì được gửi cho đến khi bạn bấm gửi trong ứng dụng tin nhắn.';

  @override
  String get simpleHomeSendLocation => 'Gửi vị trí của tôi';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Tôi cần giúp đỡ. Tôi đang ở đây: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Không lấy được vị trí của bạn. Kiểm tra vị trí đã bật rồi thử lại.';

  @override
  String get simpleHomeSmsFailed => 'Không mở được ứng dụng tin nhắn.';

  @override
  String get simpleHomeNoContacts => 'Bạn chưa thêm liên hệ người thân nào.';

  @override
  String get simpleHomeAddContact => 'Thêm liên hệ người thân';

  @override
  String get simpleHomeContactsFailed =>
      'Không tải được liên hệ người thân. Kiểm tra internet rồi thử lại.';

  @override
  String get manualOdometerHint =>
      'Chuyến đi không được theo dõi, nên hãy thỉnh thoảng cập nhật số này để lịch nhắc bảo dưỡng luôn chính xác.';

  @override
  String get phonePlacementLabel => 'Điện thoại';

  @override
  String get phonePlacementMount => 'Trên giá đỡ';

  @override
  String get phonePlacementPocket => 'Trong túi áo/quần';

  @override
  String get phonePlacementBag => 'Trong balo/túi';

  @override
  String get phonePlacementHint => 'Giúp ứng dụng phân biệt ngã xe với xóc.';

  @override
  String impactQuestionTitle(String time) {
    return 'Có thể đã ngã xe lúc $time';
  }

  @override
  String get impactQuestionBody =>
      'Điện thoại của bạn bị va đập mạnh rồi ngừng di chuyển. Bạn có bị ngã không?';

  @override
  String get impactAnswerYes => 'Có, tôi bị ngã';

  @override
  String get impactAnswerPhoneFell => 'Không, điện thoại rơi';

  @override
  String get impactAnswerBump => 'Không, chỉ là xóc';

  @override
  String get impactAnswerJump => 'Không, do nhảy hoặc tiếp đất';

  @override
  String get rideTerrainOffRoad => 'Off-road';

  @override
  String get rideTerrainTooltip =>
      'Chế độ off-road: tiếp đất sau cú nhảy không bị tính là ngã xe';

  @override
  String get impactAnswerHardStop => 'Không, tôi phanh gấp';

  @override
  String get impactAnswerUnsure => 'Không chắc';

  @override
  String get impactFollowUpTitle =>
      'Mừng là bạn ổn. Hai câu hỏi nhanh giúp ứng dụng học thêm:';

  @override
  String get impactSeverityLabel => 'Mức độ thế nào?';

  @override
  String get impactSeverityNone => 'Không bị thương';

  @override
  String get impactSeverityMinor => 'Bị thương nhẹ';

  @override
  String get impactSeverityMedical => 'Phải nhờ đến y tế';

  @override
  String get impactSurfaceLabel => 'Mặt đường';

  @override
  String get surfacePaved => 'Đường nhựa';

  @override
  String get surfaceBroken => 'Đường hư hỏng';

  @override
  String get surfaceDirt => 'Đường đất';

  @override
  String get surfaceGravel => 'Sỏi đá';

  @override
  String get surfaceWet => 'Ướt';

  @override
  String get surfaceRailCrossing => 'Đường ray';

  @override
  String get surfaceSpeedBump => 'Gờ giảm tốc';

  @override
  String get impactSaveAnswer => 'Lưu';

  @override
  String get impactThanks => 'Cảm ơn, thông tin này rất có ích.';

  @override
  String get reportCrashAction => 'Báo va chạm hoặc ngã xe';

  @override
  String get reportCrashTitle => 'Xảy ra khi nào?';

  @override
  String get reportCrashBody =>
      'Kéo tới thời điểm bạn bị ngã. Việc này giúp ứng dụng học từ những lần ngã bị bỏ sót.';

  @override
  String get reportCrashSaved => 'Đã báo. Cảm ơn bạn.';

  @override
  String get crashResearchTitle => 'Giúp cải thiện phát hiện va chạm';

  @override
  String get crashResearchDesc =>
      'Chia sẻ câu trả lời của bạn về các lần ngã và dữ liệu cảm biến quanh thời điểm đó, không kèm tên hay vị trí chính xác (chỉ khu vực khoảng 1 km). Mặc định tắt.';

  @override
  String get editRide => 'Sửa chuyến đi';

  @override
  String get seeMore => 'Xem thêm';

  @override
  String get deleteRide => 'Xóa chuyến đi';

  @override
  String get deleteSharedPostBody =>
      'Thao tác này chỉ xóa bài chia sẻ. Dữ liệu chuyến đi vẫn nằm trong lịch sử của bạn.\n\nĐể xóa mọi thứ về chuyến này, vào Chuyến đi → Lịch sử → chuyến đó → Xóa.';

  @override
  String get deleteRideConfirmTitle => 'Xóa chuyến đi này?';

  @override
  String get deleteRideConfirmBody =>
      'Chuyến đi, lộ trình và số liệu của nó sẽ bị xóa vĩnh viễn khỏi lịch sử. Bài chia sẻ (nếu có) cũng bị gỡ. Không thể hoàn tác.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Không lưu được thay đổi: $e';
  }

  @override
  String get rideActionsTooltip => 'Thao tác chuyến đi';

  @override
  String get copCheckpointHere => 'Chốt CSGT ở đây';

  @override
  String get parkingPinHere => 'Ghim chỗ đậu xe';

  @override
  String get batterySaver => 'Tiết kiệm pin';

  @override
  String get minimizeRide => 'Thu nhỏ';

  @override
  String get checkpointExpiresInDay => 'Hết hạn sau 24 giờ';

  @override
  String get checkpointPermanent => 'Cố định';

  @override
  String get checkpointSaved => 'Đã lưu chốt CSGT';

  @override
  String get checkpointSaveFailed => 'Không lưu được chốt CSGT';

  @override
  String get noGpsFixYet => 'Chưa bắt được GPS';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Đang ghi · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Đã tạm dừng · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Chỉ đường tới xe';

  @override
  String placeReportedAt(String time) {
    return 'Đã báo $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'hết hạn sau $hours giờ';
  }

  @override
  String get placeReportExpired => 'đã hết hạn';

  @override
  String get placesCacheTitle => 'Địa điểm ngoại tuyến';

  @override
  String get placesCacheSubtitle =>
      'Cây xăng, tiệm sửa xe và các địa điểm khác được lưu trên điện thoại này từ các chuyến đi của bạn, để tải được khi không có dữ liệu di động.';

  @override
  String get placesCacheClear => 'Xóa';

  @override
  String get placesCacheCleared => 'Đã xóa địa điểm đã lưu';

  @override
  String get placesCacheClearFailed => 'Không xóa được địa điểm đã lưu';

  @override
  String get forumShare => 'Chia sẻ';

  @override
  String get forumShareToGroupsTitle => 'Chia sẻ lên nhóm';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Mọi bài viết đều hiện trong Tất cả biker. Bạn có thể chọn thêm tối đa $max nhóm.';
  }

  @override
  String get allRidersGroup => 'Tất cả biker';

  @override
  String get allRidersGroupSubtitle => 'Mọi bài viết từ mọi nhóm';

  @override
  String get noticeBoard => 'Bảng thông báo ThrottleIQ';

  @override
  String get noticeBoardSubtitle => 'Tin chính thức từ đội ngũ ThrottleIQ';

  @override
  String get pinnedNotice => 'Thông báo được ghim';

  @override
  String get waitingToUpload => 'Đang chờ tải lên';

  @override
  String get forumShareYourGroups => 'Nhóm của bạn';

  @override
  String forumShareCount(int count, int max) {
    return '$count/$max nhóm';
  }

  @override
  String get advancedSettingsTitle => 'Nâng cao';

  @override
  String get advancedSettingsSubtitle =>
      'Các phần của ứng dụng, dữ liệu ngoại tuyến, nghiên cứu và gương Indriyo';

  @override
  String get indriyoSection => 'Gương Indriyo';

  @override
  String get indriyoDescription =>
      'Ghép nối camera sau Indriyo để xem gương chiếu hậu khi chạy xe. Gương không đưa ra cảnh báo nào.';

  @override
  String get indriyoEnableTitle => 'Dùng Indriyo';

  @override
  String get indriyoEnableSubtitle => 'Thêm nút gương vào màn hình lái';

  @override
  String get indriyoPairingSteps =>
      '1. Bật camera Indriyo.\n2. Kết nối Wi-Fi của camera trong cài đặt Wi-Fi của điện thoại.\n3. Chạm Kiểm tra kết nối.';

  @override
  String get indriyoStreamUrlLabel => 'Địa chỉ luồng video của camera';

  @override
  String get indriyoTestConnection => 'Kiểm tra kết nối';

  @override
  String get indriyoTesting => 'Đang kiểm tra…';

  @override
  String get indriyoConnected =>
      'Đã tìm thấy camera. Indriyo đã được ghép nối.';

  @override
  String get indriyoNotConnected =>
      'Không kết nối được camera. Kiểm tra bạn đang dùng Wi-Fi của camera và địa chỉ đã đúng.';

  @override
  String get indriyoInvalidUrl =>
      'Nhập địa chỉ bắt đầu bằng http:// hoặc https://';

  @override
  String get indriyoSimulationTitle => 'Chế độ demo';

  @override
  String get indriyoSimulationSubtitle =>
      'Hiện giao thông và cảnh báo giả lập thay cho camera. Chỉ để dùng thử gương.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Tiền xăng mỗi dặm';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Bạn có thể thêm tối đa $max liên hệ khẩn cấp. Hãy gỡ bớt một liên hệ để thêm người khác.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, chuyến đi nhóm trực tiếp, $count người đang đi. Mở';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Tham gia chuyến đi của $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Khi tham gia, vị trí trực tiếp của bạn được chia sẻ với $name và mọi người trong chuyến này trong lúc bản đồ nhóm đang mở. Chỉ tham gia với biker bạn quen. Chuyến đi của chính bạn cũng bắt đầu được ghi lại.';
  }

  @override
  String get groupRideShareLocationTitle => 'Chia sẻ vị trí trực tiếp của bạn?';

  @override
  String get groupRideShareLocationBody =>
      'Mọi người trong chuyến này, kể cả người tổ chức, sẽ thấy bạn ở đâu khi bản đồ này đang mở. Nếu không chia sẻ, bạn vẫn thấy được cả nhóm.';

  @override
  String get groupRideNotSharingLocation =>
      'Bạn không chia sẻ vị trí nên nhóm không thấy được bạn. Bạn vẫn thấy được họ.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Theo dõi $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Chỉ theo dõi biker bạn quen. Nếu họ theo dõi lại, họ xem được các chuyến đi và thông tin hồ sơ bạn chia sẻ với người theo dõi nhau.';

  @override
  String get followLinkUnavailable =>
      'Không tải được hồ sơ của biker này nên chưa theo dõi ai. Kiểm tra kết nối, hoặc tìm họ trong Tìm kiếm.';

  @override
  String get maintRecordsTitle => 'Lịch sử, chi phí & giấy tờ';

  @override
  String get themeSection => 'Chủ đề';

  @override
  String get themeDescription =>
      'Màu sắc, kiểu chữ và góc bo cho toàn ứng dụng.';

  @override
  String get themeDarkClassicLabel => 'Tối cổ điển';

  @override
  String get themeNeoWhiteLabel => 'Neo sáng';

  @override
  String get themeNeoDarkLabel => 'Neo tối';

  @override
  String get themeRetroWhiteLabel => 'Retro sáng';

  @override
  String get themeWhiteEditorialLabel => 'Tạp chí sáng';

  @override
  String get batchExportTitle => 'Xuất hàng loạt chuyến đi';

  @override
  String get batchExportSubtitle =>
      'Nhiều chuyến thành một GPX + một JSON, cho bảng tính hoặc AI';

  @override
  String get batchExportAllBikes => 'Mọi xe';

  @override
  String get batchExportAnyDate => 'Mọi ngày';

  @override
  String get batchExportMinKm => 'Km tối thiểu';

  @override
  String get batchExportMaxKm => 'Km tối đa';

  @override
  String get batchExportAction => 'Xuất';

  @override
  String get batchExportNoRides =>
      'Không có chuyến đã kết thúc nào khớp bộ lọc';

  @override
  String get forumsFeedEmpty => 'Chưa có bài viết. Chạm Đăng để mở đầu!';

  @override
  String get boardBrands => 'Hãng xe';

  @override
  String get forumPostButton => 'Đăng';

  @override
  String get forumPostTypeOthers => 'Khác';

  @override
  String get forumTopicSearchHint => 'Tìm chủ đề, vd: Yamaha hoặc nhớt';

  @override
  String get forumSuggested => 'Gợi ý';

  @override
  String get forumEveryPostInFeed =>
      'Mọi bài viết đều hiện trong bảng tin Diễn đàn, có hay không có chủ đề.';

  @override
  String forumTopicsLabel(int max) {
    return 'Chủ đề (tối đa $max)';
  }

  @override
  String get goalsTitle => 'Bạn muốn gì từ ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Chọn những gì bạn cần. Phần còn lại có thể bật sau.';

  @override
  String get goalTracking => 'Ghi các chuyến đi của tôi';

  @override
  String get goalTrackingDesc =>
      'Tự động ghi chuyến, thống kê và mẹo lái tốt hơn';

  @override
  String get goalMaintenance => 'Bảo dưỡng & chi phí sử dụng xe';

  @override
  String get goalMaintenanceDesc => 'Nhắc bảo dưỡng, xăng và chi phí hằng ngày';

  @override
  String get goalFamily => 'Chia sẻ chuyến đi trực tiếp với gia đình';

  @override
  String get goalFamilyDesc =>
      'Đặt mật khẩu trong Cài đặt > Nâng cao để có liên kết cho biết bạn đang ở đâu';

  @override
  String get goalConnect => 'Kết nối với biker';

  @override
  String get goalConnectDesc => 'Bảng tin chuyến đi, trò chuyện và đi nhóm';

  @override
  String get goalHelp => 'Nhờ giúp khi xe có vấn đề';

  @override
  String get goalHelpDesc => 'Hỏi và trả lời trên diễn đàn';

  @override
  String get goalLocal => 'Chấm điểm tiệm sửa xe & cây xăng';

  @override
  String get goalLocalDesc => 'Xem và chấm điểm các địa điểm gần bạn';

  @override
  String get goalAlwaysIncluded => 'Luôn có sẵn';

  @override
  String get goalsFootnote =>
      'Không có gì bị xóa. Đổi bất cứ lúc nào trong Cài đặt → Nâng cao.';

  @override
  String get goalsContinue => 'Tiếp tục';

  @override
  String get goalsContinueMaintenanceOnly => 'Tiếp tục chỉ với bảo dưỡng';

  @override
  String get offerTitle1 => 'Muốn thêm gì từ ThrottleIQ?';

  @override
  String get offerTitle2 => 'Vẫn dùng bản gọn nhẹ?';

  @override
  String get offerBody =>
      'Các phần này đang tắt. Đánh dấu những gì bạn muốn bật.';

  @override
  String get offerTurnOn => 'Bật';

  @override
  String get offerNotNow => 'Để sau';

  @override
  String get offerRemindWeek => 'Nhắc tôi sau một tuần';

  @override
  String get offerDontAskAgain => 'Đừng hỏi lại';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading còn đúng không?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Gồm $delta từ các chuyến tự nhận diện kể từ lần kiểm tra trước';
  }

  @override
  String get odometerCheckPromptHint =>
      'Xác nhận số trên xe để các đếm ngược bảo dưỡng luôn chính xác.';

  @override
  String get odometerCheckYesRight => 'Đúng rồi';

  @override
  String get odometerCheckFixIt => 'Sửa lại';

  @override
  String get odometerCheckNotNow => 'Để sau';

  @override
  String get odometerConfirmedToast => 'Đã xác nhận ODO';

  @override
  String get spendOther => 'Khác (ghi chú và việc cần làm)';

  @override
  String get serviceRecordOther => 'Khác';

  @override
  String get bikeNotesTitle => 'Ghi chú';

  @override
  String get bikeNotesAll => 'Mọi ghi chú';

  @override
  String get bikeNotesCardEmpty =>
      'Ghi nhanh một ghi chú hoặc việc cần làm cho xe này.';

  @override
  String get bikeNotesEmpty => 'Chưa có gì ở đây.';

  @override
  String get bikeNotesNote => 'Ghi chú';

  @override
  String get bikeNotesTodo => 'Việc cần làm';

  @override
  String get bikeNotesTextHint => 'Bạn muốn nhớ điều gì?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Chi phí theo $currency (không bắt buộc)';
  }

  @override
  String get bikeNotesPin => 'Ghim lên trang bảo dưỡng';

  @override
  String get bikeNotesAdd => 'Thêm';

  @override
  String get bikeNotesSave => 'Lưu';

  @override
  String get bikeNotesDelete => 'Xóa';

  @override
  String get odometerMi => 'ODO (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Hiện tại ($value)';
  }

  @override
  String get snoozeThreeDays => '3 ngày';

  @override
  String get snoozeOneWeek => '1 tuần';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Sau $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, sẽ nhắc lại sau $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Theo sách hướng dẫn $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Ước tính: rút ngắn chu kỳ do bụi/dừng chạy liên tục, không phải theo sách hướng dẫn';

  @override
  String get ridesOnThisBike => 'Chuyến đi của xe này';

  @override
  String get setupHistoryLabel => 'Bạn còn biết gì nữa?';

  @override
  String get setupHistoryHelper =>
      'Để trống nếu vừa mới làm. Những gì bạn không biết sẽ được liệt kê để bạn kiểm tra.';

  @override
  String get setupHistoryDone => 'Từng làm rồi';

  @override
  String get setupHistoryNotFitted => 'Xe tôi không có';

  @override
  String get leanGaugesAction => 'Đồng hồ góc nghiêng & G';

  @override
  String get voiceCoachSubtitle => 'Cảnh báo bằng giọng nói khi đang chạy';

  @override
  String get voiceCoachOverspeed => 'Quá tốc độ, theo giới hạn ở trên';

  @override
  String get voiceCoachLean => 'Góc nghiêng';

  @override
  String get voiceCoachFatigue => 'Mệt mỏi: đến lúc nghỉ';

  @override
  String get voiceCoachAction => 'Nhắc bằng giọng nói';

  @override
  String get lapTimerAction => 'Bấm giờ vòng (vạch ở đây)';

  @override
  String get leanEstimateLabel => 'NGHIÊNG ƯỚC TÍNH';

  @override
  String get gForceLabel => 'LỰC G';

  @override
  String get gForcePeakLabel => 'G CAO NHẤT';

  @override
  String get lapWaiting =>
      'Bấm giờ vòng: chạy lại qua điểm này để hoàn thành một vòng';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Vòng $count · vừa rồi $last · nhanh nhất $best';
  }

  @override
  String get coachOverspeed => 'Quá tốc độ. Giảm tốc.';

  @override
  String get coachTakeABreak => 'Bạn đã chạy xe khá lâu. Hãy nghỉ một chút.';

  @override
  String coachLeanMilestone(int deg) {
    return 'Nghiêng $deg độ.';
  }

  @override
  String get leanLeftShort => 'trái';

  @override
  String get leanRightShort => 'phải';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Nghiêng $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Vào cua và lực G';

  @override
  String get analysisMaxLean => 'Góc nghiêng tối đa (ước tính)';

  @override
  String get analysisLeanLeftRight => 'Nghiêng trái / phải';

  @override
  String get analysisPeakLateral => 'Vào cua gắt nhất';

  @override
  String get analysisPeakBrake => 'Phanh gắt nhất';

  @override
  String get analysisPeakAccel => 'Tăng tốc mạnh nhất';

  @override
  String get analysisSpeedMixTitle =>
      'Phân bố tốc độ (thời gian · quãng đường)';

  @override
  String get speedBandStopped => 'Đứng yên (dưới 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Đứng yên (dưới 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Trong phố ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Khá nhanh ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Nhanh ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Khúc cua (ước tính)';

  @override
  String get analysisCornersTotal => 'Khúc cua';

  @override
  String get analysisCornersLeftRight => 'Trái / phải';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Khúc cua mỗi $unit';
  }

  @override
  String get analysisLeaningShare =>
      'Tỷ lệ thời gian di chuyển đang nghiêng xe';

  @override
  String get analysisLongestTurn => 'Khúc cua dài nhất';

  @override
  String get analysisTrailBrake => 'Phanh gấp khi đang nghiêng xe';

  @override
  String get analysisSkillsTitle => 'Kỹ năng lái (ước tính)';

  @override
  String get skillBraking => 'Phanh';

  @override
  String get skillThrottle => 'Tay ga';

  @override
  String get skillCornering => 'Cân bằng';

  @override
  String get skillPace => 'Độ ổn định';

  @override
  String get skillSpeed => 'Giữ đúng tốc độ';

  @override
  String analysisPer100Title(String unit) {
    return 'Số lần mỗi 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Leo dốc';

  @override
  String get analysisMaxGrade => 'Dốc gắt nhất';

  @override
  String get analysisClimbRate => 'Tốc độ leo';

  @override
  String get analysisJamCostTitle => 'Chi phí do kẹt xe (ước tính)';

  @override
  String get analysisJamFuel => 'Xăng tốn khi đứng yên';

  @override
  String get analysisJamMoney => 'Chi phí';

  @override
  String get chartLeanBalance => 'Cân bằng nghiêng trái/phải';

  @override
  String get chartSpeedByHour => 'Tốc độ di chuyển theo giờ xuất phát';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Nhanh nhất khi xuất phát lúc $fast, chậm nhất lúc $slow';
  }

  @override
  String get chartHarshPer100Km => 'Thao tác gấp mỗi 100 km';

  @override
  String get sensorCheckAction => 'Kiểm tra cảm biến';

  @override
  String sensorCheckScore(int score) {
    return 'Tình trạng cảm biến $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Chưa bắt được GPS. Kiểm tra quyền vị trí và ra ngoài trời.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS chính xác đến $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Cảm biến chuyển động hoạt động tốt';

  @override
  String get sensorCheckImuMissing =>
      'Không có dữ liệu từ cảm biến chuyển động';

  @override
  String get sensorCheckBatteryOk => 'Cài đặt pin cho phép ghi trong nền';

  @override
  String get sensorCheckBatteryLimited =>
      'Tối ưu hóa pin có thể làm ngừng ghi trong nền';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Báo cáo PDF';

  @override
  String get rideReportTitle => 'Báo cáo chuyến đi ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'Vị trí chính xác đang tắt. Hãy bật trong Cài đặt để ghi chuyến đi.';

  @override
  String get autoTrackingChannelName => 'Ghi chuyến đi';

  @override
  String get autoTrackingChannelDesc =>
      'Hiện khi ThrottleIQ đang ghi hoặc đang chờ nhận diện chuyến đi.';

  @override
  String get autoTrackingWatchingNotification => 'Đang chờ nhận diện chuyến đi';

  @override
  String get indriyoNoSignal => 'KHÔNG CÓ TÍN HIỆU CAMERA';

  @override
  String get indriyoMirrorOnly => 'CHỈ LÀ GƯƠNG - KHÔNG CẢNH BÁO';

  @override
  String statsShareGetApp(String link) {
    return 'Tải ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Đưa $name ra khỏi chuyến đi này?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Họ sẽ không thấy nhóm ở đâu nữa và không thể dùng mã để vào lại chuyến này.';

  @override
  String get groupRideEndForAllTitle =>
      'Kết thúc chuyến đi nhóm cho mọi người?';

  @override
  String get groupRideEndForAllBody =>
      'Bạn là người bắt đầu chuyến này, nên khi bạn rời đi, chuyến sẽ kết thúc với cả nhóm và mã chuyến đi ngừng hoạt động. Chuyến đi của riêng bạn vẫn được ghi.';

  @override
  String notifFollowedYou(String name) {
    return '$name đã bắt đầu theo dõi bạn';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name mời bạn đi cùng';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name đã tham gia chuyến đi của bạn';
  }

  @override
  String get feedLiveBadge => 'TRỰC TIẾP';

  @override
  String feedRidingCount(int count) {
    return '$count đang đi';
  }

  @override
  String get deleteReplyQuestion => 'Xóa trả lời?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trả lời',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Đã thêm địa điểm';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Gọi $number (khẩn cấp)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Tôi cần giúp đỡ. Vị trí gần nhất của tôi, cách đây $minutes phút: $link';
  }

  @override
  String get privacyPolicy => 'Chính sách quyền riêng tư';

  @override
  String get privacyPolicySubtitle =>
      'Chúng tôi lưu gì, ai xem được và cách xóa';

  @override
  String get byContinuingYouAgree =>
      'Khi tiếp tục, bạn đồng ý với quy tắc cộng đồng và chính sách quyền riêng tư.';

  @override
  String get forgotPassword => 'Quên mật khẩu?';

  @override
  String passwordResetSent(String email) {
    return 'Nếu $email có tài khoản, liên kết đặt lại mật khẩu đang được gửi đến. Hãy kiểm tra hộp thư đến và thư rác.';
  }

  @override
  String get deleteAccountExplain =>
      'Không thể hoàn tác. Bạn có thể được yêu cầu đăng nhập lại.\n\nXóa ngay: thông tin đăng nhập, mọi thứ trên điện thoại này, cùng các dữ liệu trên đám mây gồm chuyến đi và dữ liệu GPS, chuyến đi đã chia sẻ, xe, sổ bảo dưỡng và sổ xăng, lộ trình đã lưu, liên hệ khẩn cấp, thẻ y tế, danh sách theo dõi, thông báo và liên kết trực tiếp. Hồ sơ của bạn sẽ bị ẩn.\n\nChưa xóa ngay: bài viết và trả lời trên diễn đàn, bình luận, đánh giá, địa điểm, tin nhắn, chuyến đi nhóm, ảnh đã tải lên, dữ liệu va chạm, huy hiệu, cùng dữ liệu hồ sơ và tên người dùng. Những mục này, và bất cứ thứ gì chưa xóa được lúc này, sẽ được xóa thủ công trong vòng 30 ngày sau khi bạn gửi email đến hello@blankframe.tech từ địa chỉ bạn đã dùng để đăng ký.';

  @override
  String bugReportSendTo(String email) {
    return 'Gửi báo cáo đến $email.';
  }

  @override
  String get timeAgoJustNow => 'vừa xong';

  @override
  String timeAgoSeconds(String count) {
    return '$count giây trước';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count phút trước';
  }

  @override
  String timeAgoHours(String count) {
    return '$count giờ trước';
  }

  @override
  String timeAgoDays(String count) {
    return '$count ngày trước';
  }

  @override
  String get thisIsEbike => 'Đây là xe điện';

  @override
  String get checkHintFuel => 'vd: RON 95, Shell V-Power, bình xăng 14L';

  @override
  String get checkHintOilChange => 'vd: Motul 7100 10W-40 tổng hợp (1.2L)';

  @override
  String get checkHintOilFilter => 'vd: K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'vd: Trước: 110/70 R17 (DOT 2423), Sau: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain => 'vd: DID 520 X-Ring (114 mắt), dưỡng sên Motul';

  @override
  String get checkHintChainTension =>
      'vd: chùng 25-30 mm khi dựng chống nghiêng';

  @override
  String get checkHintBrakeFluid => 'vd: Dầu phanh Motul DOT 5.1 / DOT 4';

  @override
  String get checkHintFrontPads => 'vd: Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'vd: Má / guốc phanh sau Nissin OEM';

  @override
  String get checkHintSparkPlug => 'vd: NGK CPR8EA-9, khe hở 0.8-0.9mm';

  @override
  String get checkHintBattery => 'vd: Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'vd: Motul Motocool Expert pha sẵn 50:50';

  @override
  String get checkHintAirFilter => 'vd: Lọc gió rửa được BMC / K&N';

  @override
  String get checkHintOther =>
      'vd: Hãng, thông số, mã phụ tùng, ngày sản xuất, ghi chú...';

  @override
  String get placeAddedOnRideMap =>
      'Đã thêm camera tốc độ. Camera sẽ hiện trên bản đồ chuyến đi.';

  @override
  String rideShareText(String link) {
    return 'Xem chuyến đi này trên ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Quét để xem chuyến đi này';
}
