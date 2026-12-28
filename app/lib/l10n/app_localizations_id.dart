// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get suggestedForYou => 'Saran buat kamu';

  @override
  String get showMore => 'Tampilkan lagi';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get riderFallbackName => 'Rider';

  @override
  String get appearanceSection => 'Tampilan';

  @override
  String get languageSection => 'Bahasa';

  @override
  String get languageSystemLabel => 'Ikut sistem';

  @override
  String get languageSystemDescription => 'Sesuai bahasa HP kamu';

  @override
  String get emergencyContactsSection => 'Kontak Darurat';

  @override
  String get emergencyContactsDescription =>
      'Dipakai di kartu SafeQR dan tombol Darurat di Mode Simpel. ThrottleIQ belum mendeteksi kecelakaan dan belum memberi tahu siapa pun.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ belum memberi tahu kontak ini secara otomatis.';

  @override
  String get emergencyContactsAckTitle => 'Kontak belum bisa diberi tahu';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ sudah menyimpan kontak ini, tapi belum bisa mengirim SMS atau email ke mereka setelah kecelakaan. Sampai fitur itu ada, kasih tahu seseorang rutemu sebelum berangkat.';

  @override
  String get emergencyContactsAckAction => 'Saya mengerti';

  @override
  String get emergencyContactsEmpty =>
      'Belum ada kontak — tambahkan orang yang kamu percaya.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Kontak gagal dimuat: $error';
  }

  @override
  String get addAction => 'Tambah';

  @override
  String get cancelAction => 'Batal';

  @override
  String get addEmergencyContactTitle => 'Tambah Kontak Darurat';

  @override
  String get contactNameField => 'Nama';

  @override
  String get contactPhoneField => 'Nomor HP';

  @override
  String get contactEmailFieldOptional => 'Email (opsional)';

  @override
  String get signOutAction => 'Keluar';

  @override
  String get navSocialLabel => 'Sosial';

  @override
  String get navRidesLabel => 'Ride';

  @override
  String get navRecordLabel => 'Rekam';

  @override
  String get navPlacesLabel => 'Tempat';

  @override
  String get navProfileLabel => 'Profil';

  @override
  String get bikePickerSheetTitle => 'Motor hari ini';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ride',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Ganti';

  @override
  String get ridesStatLabel => 'Ride';

  @override
  String get kilometresStatLabel => 'Kilometer';

  @override
  String get dayStreakStatLabel => 'Streak hari';

  @override
  String get rideNotFoundMessage => 'Ride tidak ditemukan';

  @override
  String get niceRideGreeting => 'Ride mantap!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Ride mantap, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'durasi';

  @override
  String get avgSpeedStatLabel => 'rata-rata';

  @override
  String get maxSpeedStatLabel => 'maks';

  @override
  String get movingStatLabel => 'jalan';

  @override
  String get jamStatLabel => 'kena macet';

  @override
  String get scoreSmoothLabel => 'Halus banget';

  @override
  String get scoreSteadyLabel => 'Stabil';

  @override
  String get scoreAggressiveLabel => 'Agresif';

  @override
  String get speedBandIdleLabel => 'Diam';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Cepat';

  @override
  String get speedBandHardLabel => 'Kencang';

  @override
  String get speedOutlierTitle => 'Lebih kencang dari biasanya di sini';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Kamu sampai $riderKmh km/h di sebagian ride ini — rider lain di sini biasanya sekitar $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Kamu sampai $riderMph mph di sebagian ride ini — rider lain di sini biasanya sekitar $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Skor berkendara';

  @override
  String get outOf100Label => 'dari 100';

  @override
  String get hardBrakesStatLabel => 'rem mendadak';

  @override
  String get rapidAccelStatLabel => 'gas mendadak';

  @override
  String get highJerkStatLabel => 'sentakan keras';

  @override
  String get routeSectionLabel => 'Rute';

  @override
  String get saveAndDoneAction => 'Simpan & selesai';

  @override
  String get shareAction => 'Bagikan';

  @override
  String get rideReplayPlay => 'Putar ulang ride';

  @override
  String get rideReplayPause => 'Jeda putar ulang ride';

  @override
  String get exportJsonAction => 'Ekspor JSON';

  @override
  String get exportGpxAction => 'Ekspor GPX';

  @override
  String get exportCsvAction => 'Ekspor CSV';

  @override
  String get exportFailedMessage => 'Ekspor gagal';

  @override
  String get telemetrySectionLabel => 'Telemetri';

  @override
  String get ridingPaceLabel => 'Rata-rata saat jalan';

  @override
  String get movingStoppedLabel => 'Jalan / berhenti';

  @override
  String get routeGpsDetailsLabel => 'Detail GPS Rute';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titik GPS',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Start';

  @override
  String get finishPointLabel => 'Finish';

  @override
  String get exploreFullRouteAction => 'Lihat Rute Lengkap di Peta';

  @override
  String get saveAsRouteAction => 'Simpan sebagai rute';

  @override
  String get mapExpandHintLabel => 'Ketuk peta untuk perbesar';

  @override
  String get elevationGainLabel => 'Total Tanjakan';

  @override
  String get elevationLossLabel => 'Total Turunan';

  @override
  String get elevationProfileLabel => 'Profil Elevasi';

  @override
  String get speedProfileLabel => 'Profil Kecepatan';

  @override
  String get rideExportShareSubject => 'Ekspor ride ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Deteksi ride otomatis';

  @override
  String get autoTrackingTileSubtitle =>
      'Ride tercatat tanpa kamu tekan mulai. Makan baterai sekitar 3–5% sehari saat kamu tidak riding.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Nyalakan layanan lokasi supaya ThrottleIQ bisa mendeteksi ride.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Izin lokasi dibutuhkan untuk mendeteksi ride. Ketuk PENGATURAN, buka Lokasi, pilih \"Selalu\" (Android: \"Izinkan sepanjang waktu\"), lalu balik ke sini dan nyalakan lagi.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ butuh lokasi di latar belakang untuk mendeteksi ride. Ketuk PENGATURAN, buka Lokasi, pilih \"Selalu\" (Android: \"Izinkan sepanjang waktu\"), lalu balik ke sini dan nyalakan lagi.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Pelacakan di latar belakang gagal dimulai di perangkat ini.';

  @override
  String get bikeConfirmationTitle => 'Tadi pakai motor yang mana?';

  @override
  String get bikeConfirmationBody =>
      'Ride ini terdeteksi otomatis dan kami catat di motor aktifmu. Konfirmasi dulu supaya pengingat servis tetap akurat.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Ride diperbarui.';

  @override
  String get notAMotorcycleRideAction => 'Bukan naik motor';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Bukan naik motor?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Ride ini akan dihapus dan jaraknya dikurangi dari motor, supaya pengingat servis tetap akurat. Postingan yang dibagikan, kalau ada, ikut dihapus. Ini tidak bisa dibatalkan.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Tercatat di $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Ganti motor';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Bareng';

  @override
  String get rideModeInviteFriendsAction => 'Ajak teman';

  @override
  String get rideModeJoinByCodeAction => 'Gabung pakai kode';

  @override
  String get joinRideByCodeTitle => 'Gabung ride';

  @override
  String get joinRideByCodeSubtitle =>
      'Masukkan kode 6 karakter dari pembuat ride.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Gabung';

  @override
  String get joinRideCodeInvalidFormat => 'Sepertinya kode itu tidak valid.';

  @override
  String get joinRideGenericError =>
      'Gagal gabung ke ride itu. Cek kodenya lalu coba lagi.';

  @override
  String get shareRideCodeButtonTooltip => 'Bagikan kode ride';

  @override
  String get shareRideCodeTitle => 'Bagikan kode ride ini';

  @override
  String get shareRideCodeSubtitle =>
      'Siapa pun yang punya kode ini bisa gabung selama ride masih aktif.';

  @override
  String get shareRideCodeCopyAction => 'Salin kode';

  @override
  String get shareRideCodeShareAction => 'Bagikan';

  @override
  String get shareRideCodeCopied => 'Kode disalin ke clipboard';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Gabung ride saya di ThrottleIQ \"$rideName\" — masuk pakai kode $code, gas!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Kartu info medis yang bisa di-scan penolong pertama';

  @override
  String get safeQrIntro =>
      'Siapa pun bisa scan ini pakai kamera HP — tanpa aplikasi atau akun. Isi hal yang perlu diketahui penolong pertama atau polisi lalu lintas.';

  @override
  String get safeQrEmptyStateHint =>
      'Isi golongan darahmu di bawah untuk membuat kartu';

  @override
  String get safeQrMedicalInfoSection => 'Info medis';

  @override
  String get safeQrBloodGroupField => 'Golongan darah';

  @override
  String get safeQrBloodGroupHint => 'mis. O+';

  @override
  String get safeQrAllergiesField => 'Alergi';

  @override
  String get safeQrConditionsField => 'Kondisi medis';

  @override
  String get safeQrMedicationsField => 'Obat yang sedang diminum';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (kontak darurat pertamamu) otomatis disertakan.';
  }

  @override
  String get safeQrNoContactNote =>
      'Tambahkan kontak darurat di atas supaya otomatis disertakan di kartu ini.';

  @override
  String get safeQrSaveAction => 'Simpan';

  @override
  String get safeQrSavedMessage => 'Info SafeQR disimpan.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Disimpan secara pribadi di akunmu, jadi tetap ada setelah instal ulang atau ganti HP. Hanya kamu yang bisa melihatnya sampai ada yang scan QR-nya.';

  @override
  String get safeQrShareImageAction => 'Simpan atau bagikan gambar QR';

  @override
  String get myQrTitle => 'Kode QR saya';

  @override
  String get myQrIntro =>
      'Rider yang scan kode ini akan mengikuti kamu. Bisa pakai scanner ThrottleIQ atau kamera HP apa saja.';

  @override
  String get myQrShareAction => 'Bagikan';

  @override
  String get myQrSaveAction => 'Simpan gambar';

  @override
  String myQrShareText(String link) {
    return 'Ikuti saya di ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'Kode QR disimpan ke foto kamu.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ tidak bisa menyimpan ke foto kamu. Izinkan akses foto di Pengaturan.';

  @override
  String get myQrImageFailed => 'Gambar kode QR gagal dibuat.';

  @override
  String get scanQrAction => 'Scan QR';

  @override
  String get scanQrTitle => 'Scan QR rider';

  @override
  String get scanQrHint =>
      'Arahkan kamera ke kode QR ThrottleIQ rider lain untuk mengikutinya.';

  @override
  String get scanQrTorch => 'Senter';

  @override
  String get scanQrCameraDenied =>
      'Akses kamera mati. Izinkan di Pengaturan untuk scan kode QR.';

  @override
  String get scanQrCameraError => 'Kamera gagal dinyalakan.';

  @override
  String followLinkFollowed(String name) {
    return 'Kamu sekarang mengikuti $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Kamu sudah mengikuti $name.';
  }

  @override
  String get followLinkSelf => 'Itu kode QR kamu sendiri.';

  @override
  String get followLinkInvalid => 'Itu bukan kode rider ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Masuk dulu untuk lanjut mengikuti rider ini.';

  @override
  String get followLinkFailed =>
      'Gagal mengikuti rider ini. Cek koneksimu lalu coba lagi.';

  @override
  String get safeQrShareImageFailed => 'Gambar QR gagal dibuat.';

  @override
  String get weatherUnavailableTooltip =>
      'Data cuaca tidak tersedia untuk ride ini';

  @override
  String get weatherUnavailableLabel => 'Cuaca tidak tersedia';

  @override
  String get overspeedSettingTitle => 'Batas Peringatan Kecepatan';

  @override
  String get overspeedSettingSubtitle =>
      'Getaran dan tanda visual saat melewati kecepatan ini';

  @override
  String get alertFlashSettingTitle => 'Peta berkedip saat ada peringatan';

  @override
  String get alertFlashSettingSubtitle =>
      'Layar ride berubah warna saat rem mendadak, kecepatan berlebih, dan kelelahan';

  @override
  String get iosAutoTrackingAdvisory =>
      'Supaya deteksi ride di iOS tidak terputus, biarkan ThrottleIQ di latar belakang dan jangan ditutup paksa dari app switcher.';

  @override
  String get recentDetectionsTitle => 'Riwayat Deteksi Otomatis';

  @override
  String get recentDetectionsSubtitle =>
      'Cek perjalanan terakhir yang direkam atau dibuang oleh pelacakan otomatis';

  @override
  String get recentDetectionsEmpty => 'Belum ada deteksi otomatis terbaru.';

  @override
  String get rejectionTooShort => 'Jarak perjalanan terlalu pendek';

  @override
  String get rejectionTooSlow =>
      'Kecepatan terlalu rendah untuk dihitung sebagai ride';

  @override
  String get rejectionTooFewFixes => 'Titik GPS yang tertangkap kurang';

  @override
  String get rejectionNoMovement => 'Tidak terdeteksi gerakan kendaraan';

  @override
  String get rideAlertHardBraking => 'Rem lebih halus';

  @override
  String get rideAlertRapidAccel => 'Buka gas lebih halus';

  @override
  String get rideAlertOverspeed => 'Jaga kecepatanmu';

  @override
  String get rideAlertFatigue => 'Waktunya istirahat';

  @override
  String get liveShareAgainAction => 'Bagikan link lagi';

  @override
  String get liveShareStopAction => 'Stop berbagi sekarang';

  @override
  String get liveShareStopDescription =>
      'Link tidak berlaku lagi. Ride kamu tetap direkam.';

  @override
  String get email => 'Email';

  @override
  String get emailRequired => 'Email wajib diisi';

  @override
  String get invalidEmail => 'Email tidak valid';

  @override
  String get password => 'Kata sandi';

  @override
  String get showPassword => 'Tampilkan kata sandi';

  @override
  String get passwordTooShort => 'Kata sandi terlalu pendek';

  @override
  String get signIn => 'Masuk';

  @override
  String get orDivider => 'atau';

  @override
  String get continueWithGoogle => 'Lanjut dengan Google';

  @override
  String get noAccountPrompt => 'Belum punya akun? ';

  @override
  String get signUp => 'Daftar';

  @override
  String get welcomeBack => 'Selamat datang lagi';

  @override
  String get signInSubtitle => 'Masuk untuk lanjut merekam ride kamu';

  @override
  String get startRide => 'Mulai Ride';

  @override
  String get autoTracking => 'Pelacakan Otomatis';

  @override
  String get maintenance => 'Perawatan';

  @override
  String get thatUsernameTakenTry =>
      'Username itu sudah dipakai — coba yang lain.';

  @override
  String errorWithDetail(Object e) {
    return 'Error: $e';
  }

  @override
  String get whatShouldWeCall => 'Mau dipanggil apa?';

  @override
  String get addFirstBike => 'Tambah motor pertamamu';

  @override
  String get nameHandleSoCommunity =>
      'Nama dan @username kamu, supaya komunitas bisa menemukanmu.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ mencatat ride dan perawatan per motor.';

  @override
  String get continueAction => 'Lanjut →';

  @override
  String get addBikeTakeTour => 'Tambah motor & ikut tur';

  @override
  String get backArrow => '← Kembali';

  @override
  String get skipNow => 'Lewati dulu';

  @override
  String get fullName => 'Nama Lengkap *';

  @override
  String get eGRahimHossain => 'mis. Budi Santoso';

  @override
  String get nameRequired => 'Nama wajib diisi';

  @override
  String get username => 'Username *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Huruf, angka, garis bawah · 3–20 karakter';

  @override
  String get n320CharactersLetters =>
      '3-20 karakter: huruf, angka, garis bawah';

  @override
  String get brand => 'Merek *';

  @override
  String get model => 'Model *';

  @override
  String get year => 'Tahun';

  @override
  String get engineCc => 'CC mesin';

  @override
  String get exitDemo => 'Keluar demo';

  @override
  String get yourInfo => 'Info Kamu';

  @override
  String get yourBike => 'Motor Kamu';

  @override
  String get featureTour => 'Tur Fitur';

  @override
  String get createAccount => 'Buat Akun';

  @override
  String get back => 'Kembali';

  @override
  String get joinThrottleiq => 'Gabung ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Rekam tiap ride, ingat tiap kilometernya';

  @override
  String get n6Characters => '6+ karakter';

  @override
  String get min6Characters => 'Minimal 6 karakter';

  @override
  String get confirmPassword => 'Ulangi Kata Sandi';

  @override
  String get passwordsDoNotMatch => 'Kata sandi tidak sama';

  @override
  String get signUpWithGoogle => 'Daftar dengan Google';

  @override
  String get alreadyHaveAccount => 'Sudah punya akun? ';

  @override
  String get rideSmarterTrackDeeper => 'Riding lebih cerdas. Data lebih dalam.';

  @override
  String get skipTour => 'Lewati tur';

  @override
  String get addBike => 'Tambah Motor';

  @override
  String get active => 'AKTIF';

  @override
  String get distance => 'JARAK';

  @override
  String get directions => 'Petunjuk arah';

  @override
  String get backTour => 'Kembali ke Tur';

  @override
  String get next => 'Lanjut →';

  @override
  String get closeGuide => 'Tutup panduan';

  @override
  String get throttleiqLiveRide => 'Ride live ThrottleIQ';

  @override
  String get liveSharingStopped => 'Berbagi live dihentikan';

  @override
  String get discardThisRide => 'Buang ride ini?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance selama $duration akan dihapus. Ride ini tidak disimpan ke riwayat dan tidak bisa dipulihkan.';
  }

  @override
  String get keepRecording => 'Tetap rekam';

  @override
  String get discard => 'Buang';

  @override
  String get liveSharing => 'Berbagi live aktif';

  @override
  String get turnShareLiveLocation => 'Nyalakan & bagikan lokasi live';

  @override
  String get distanceLabel => 'Jarak';

  @override
  String get avgSpeed => 'Rata-rata';

  @override
  String get confidence => 'Keyakinan';

  @override
  String get resume => 'Lanjut';

  @override
  String get pause => 'Jeda';

  @override
  String get endRide => 'Akhiri Ride';

  @override
  String get discardRide => 'Buang ride';

  @override
  String get rideKeptFromLast => 'Ride terakhir masih tersimpan';

  @override
  String get resumeCarryDiscardIt =>
      'Lanjutkan ride-nya, atau buang untuk mulai dari awal.';

  @override
  String get crashDetected => 'KECELAKAAN TERDETEKSI';

  @override
  String get okEmergencyContactsWill =>
      'Kamu baik-baik saja? Kalau tidak dijawab sampai waktu habis, ride ini disimpan sebagai kemungkinan kecelakaan. ThrottleIQ tidak menghubungi siapa pun untukmu.';

  @override
  String get seconds => 'detik';

  @override
  String get imOk => 'SAYA AMAN';

  @override
  String get brakeCaps => 'REM';

  @override
  String get accelCaps => 'GAS';

  @override
  String get turnOnLocation => 'Nyalakan Lokasi';

  @override
  String get openAppSettings => 'Buka Pengaturan Aplikasi';

  @override
  String get reportProblem => 'Laporkan Masalah';

  @override
  String get noBikeYet => 'Belum ada motor';

  @override
  String get addBikeRideThrottleiq =>
      'Tambahkan motor yang kamu pakai, dan ThrottleIQ bisa mulai mencatatnya.';

  @override
  String get addABike => 'Tambah motor';

  @override
  String get backgroundLocation => 'Lokasi di latar belakang';

  @override
  String get backgroundLocationRationale =>
      'Kalau \"Deteksi ride otomatis\" menyala, ThrottleIQ mengumpulkan lokasimu untuk mendeteksi dan merekam ride kamu, bahkan saat aplikasi ditutup atau tidak dipakai. Aplikasi memantau gerakan dulu dan baru menyalakan GPS setelah kamu bergerak di kendaraan. Layar berikutnya meminta akses lokasi \"Izinkan sepanjang waktu\". Kamu bisa mematikannya kapan saja di Pengaturan.';

  @override
  String get notNow => 'Nanti saja';

  @override
  String get continueLabel => 'Lanjut';

  @override
  String get turnOnCaps => 'NYALAKAN';

  @override
  String get settingsCaps => 'PENGATURAN';

  @override
  String get close => 'Tutup';

  @override
  String get fetchingRoute => 'Mengambil rute…';

  @override
  String get routeNotAvailable => 'Rute tidak tersedia';

  @override
  String get zoomIn => 'Perbesar';

  @override
  String get zoomOut => 'Perkecil';

  @override
  String get recenterRoute => 'Pusatkan Rute';

  @override
  String get fullscreenMap => 'Peta Layar Penuh';

  @override
  String get rideRecorded => 'Ride Direkam';

  @override
  String get unknownDate => 'Tanggal tak dikenal';

  @override
  String get savedCaps => 'DISIMPAN';

  @override
  String get discardedCaps => 'DIBUANG';

  @override
  String get briefTripNotClassified =>
      'Perjalanan singkat, tidak dihitung sebagai ride';

  @override
  String get activeHours => 'Jam aktif';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Hanya memantau ride antara $startMinutes dan $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Memantau ride sepanjang hari.';

  @override
  String get fromLabel => 'Dari';

  @override
  String get untilLabel => 'Sampai';

  @override
  String get startTimeMustBe => 'Waktu mulai harus sebelum waktu selesai.';

  @override
  String get endRideQuestion => 'Akhiri ride?';

  @override
  String get rideWillBeSaved => 'Ride kamu akan disimpan.';

  @override
  String get shareRideAfterSaving => 'Bagikan ride setelah disimpan';

  @override
  String get keepRiding => 'Lanjut riding';

  @override
  String endRideCutIdle(String time) {
    return 'Akhiri pukul $time, saat motor berhenti';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Tidak menghitung $minutes mnt terakhir saat tidak naik motor.';
  }

  @override
  String get endRidePressHold => 'Akhiri ride. Tekan dan tahan.';

  @override
  String get keepHolding => 'Tahan terus…';

  @override
  String get holdEndRide => 'Tahan untuk akhiri ride';

  @override
  String get startRidePressHold => 'Mulai ride. Tekan dan tahan.';

  @override
  String get goCaps => 'GAS';

  @override
  String get holdCaps => 'TAHAN';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ sedang merekam ride kamu di latar belakang';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ mendeteksi ride dan sedang merekamnya';

  @override
  String get rideRecordingActive => 'Ride Sedang Direkam';

  @override
  String get rideDetected => 'Ride Terdeteksi';

  @override
  String get recordingLocationOff =>
      'Lokasi mati. Nyalakan Layanan Lokasi untuk memulai ride.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ butuh izin lokasi untuk merekam ride kamu. Beri izin di Pengaturan.';

  @override
  String get addBikeBeforeRecording =>
      'Tambahkan motor dulu sebelum merekam ride.';

  @override
  String get recordingStartFailed => 'Ride gagal dimulai. Coba lagi.';

  @override
  String get aRider => 'Seorang rider';

  @override
  String get followUnnamedRider => 'rider ini';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Posisi live tidak tersedia: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Izin lokasi mati — grup tidak bisa melihatmu. Kamu tetap bisa melihat mereka.';

  @override
  String locationUnavailable(Object e) {
    return 'Lokasi tidak tersedia: $e';
  }

  @override
  String get leaveGroupRide => 'Keluar dari grup?';

  @override
  String get othersStopSeeingPosition =>
      'Yang lain tidak bisa melihat posisimu lagi. Ride kamu sendiri tetap direkam — akhiri dari layar ride.';

  @override
  String get stay => 'Tetap di sini';

  @override
  String get leave => 'Keluar';

  @override
  String couldntLeave(Object e) {
    return 'Gagal keluar: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Akses mikrofon mati — kamu tetap bisa mendengar grup.';

  @override
  String couldntStartRecording(Object e) {
    return 'Gagal mulai merekam: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Pesan suara gagal dikirim: $e';
  }

  @override
  String get groupRide => 'Riding bareng';

  @override
  String get thisGroupRideNo => 'Riding bareng ini sudah tidak ada.';

  @override
  String get recordingReleaseSend => 'Merekam — lepas untuk kirim';

  @override
  String playing(Object note) {
    return 'Memutar $note…';
  }

  @override
  String get holdTalk => 'Tahan untuk bicara';

  @override
  String get unmuteVoiceNotes => 'Bunyikan pesan suara';

  @override
  String get muteVoiceNotes => 'Bisukan pesan suara';

  @override
  String get nobodyThisRideYet => 'Belum ada siapa pun di ride ini.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Riding — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Diajak — $pendingCount menunggu';
  }

  @override
  String get hasntJoinedYet => 'Belum gabung';

  @override
  String get groupRideNoPosition => 'lokasi belum ada';

  @override
  String get groupRidePositionAgeUnknown => 'waktu lokasi tidak diketahui';

  @override
  String groupRideLastSeen(String ago) {
    return 'terlihat $ago';
  }

  @override
  String get groupRideShowEveryone => 'Tampilkan semua di peta';

  @override
  String you(Object userName) {
    return '$userName (kamu)';
  }

  @override
  String get waitingFirstPosition => 'Menunggu posisi pertama…';

  @override
  String get deleteSharedRide => 'Hapus ride yang dibagikan?';

  @override
  String get thisRemovesItFrom =>
      'Ride ini hilang dari feed untuk semua orang. Riwayat ride di HP kamu tidak berubah.';

  @override
  String get sharedRideDeleteFailed =>
      'Ride yang dibagikan gagal dihapus. Cek koneksimu lalu coba lagi.';

  @override
  String get sharedPostNotRemoved =>
      'Ride dihapus, tapi postingannya gagal dihapus. Hapus dari Ride yang Saya Bagikan saat kamu online.';

  @override
  String get delete => 'Hapus';

  @override
  String get mySharedRides => 'Ride yang Saya Bagikan';

  @override
  String get haventSharedAnyRides => 'Kamu belum membagikan ride apa pun';

  @override
  String get pinToProfile => 'Sematkan di profil';

  @override
  String get unpinFromProfile => 'Lepas dari profil';

  @override
  String get pinnedRidesHeading => 'Disematkan';

  @override
  String get longestRideStat => 'ride terjauh';

  @override
  String get dayStreakStat => 'streak hari';

  @override
  String pinLimitReached(int count) {
    return 'Kamu bisa menyematkan maksimal $count ride';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Sematan gagal diperbarui: $error';
  }

  @override
  String get sharedRidesHeading => 'Ride yang dibagikan';

  @override
  String get noSharedRidesYet => 'Belum ada ride yang dibagikan';

  @override
  String get notifications => 'Notifikasi';

  @override
  String get noNotificationsYet => 'Belum ada notifikasi';

  @override
  String couldntJoinRide(Object e) {
    return 'Gagal gabung ride: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · ketuk untuk gabung';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · ketuk untuk lihat';
  }

  @override
  String get anyoneThrottleiq => 'Siapa pun di ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Termasuk orang yang mengikutimu nanti. Orang bisa mengikutimu tanpa persetujuanmu.';

  @override
  String get routeEndsHiddenNote =>
      'Peta menyembunyikan area di sekitar titik mulai dan akhir ride kamu, tapi area itu perkiraan, bukan batas yang pasti.';

  @override
  String get ridersFollowEachOther => 'Rider yang saling mengikuti denganmu';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Kamu bisa menambahkan maksimal $maxRidePhotos foto. Hapus satu untuk menambah lagi.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Maksimal $maxRidePhotos foto per ride — hanya $remaining pertama yang dipakai.';
  }

  @override
  String get rideShared => 'Ride dibagikan';

  @override
  String get savedWellPostIt =>
      'Tersimpan — kami posting begitu kamu online lagi';

  @override
  String failedShareRide(Object e) {
    return 'Ride gagal dibagikan: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Tambah maksimal $maxRidePhotos foto ride atau motor';
  }

  @override
  String get shareRide => 'Bagikan ride';

  @override
  String get saySomethingAboutThis => 'Cerita sedikit soal ride ini';

  @override
  String get sharePreviewLabel => 'Tampilannya nanti';

  @override
  String get photosOptional => 'Foto (opsional)';

  @override
  String get whoCanSeeThis => 'Siapa yang bisa lihat';

  @override
  String get saveAsRoute => 'Simpan sebagai rute';

  @override
  String get routeSavedMyRoutes => 'Rute disimpan ke Rute saya!';

  @override
  String failedPostComment(Object e) {
    return 'Komentar gagal dikirim: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Vote gagal: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Rute gagal disimpan: $e';
  }

  @override
  String get rideDetails => 'Detail Ride';

  @override
  String get rideNotFoundRemoved => 'Ride tidak ditemukan atau sudah dihapus';

  @override
  String get reportRide => 'Laporkan Ride';

  @override
  String get noGpsTrackAvailable => 'Tidak ada jejak GPS untuk ride ini';

  @override
  String get speedPerformanceDetails => 'Detail Kecepatan & Performa';

  @override
  String get maxSpeed => 'Kecepatan Maks';

  @override
  String get duration => 'Durasi';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount titik GPS',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Start: ';

  @override
  String get finishColon => 'Finish: ';

  @override
  String get ridePhotos => 'Foto Ride';

  @override
  String get upvote => 'Upvote';

  @override
  String get downvote => 'Downvote';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments komentar',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Belum ada komentar. Jadi yang pertama!';

  @override
  String get addComment => 'Tulis komentar...';

  @override
  String get send => 'Kirim';

  @override
  String get searchRidersForums => 'Cari rider dan forum';

  @override
  String get messages => 'Pesan';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Forum';

  @override
  String get peopleTabLabel => 'Orang';

  @override
  String get ridingNowSectionTitle => 'LAGI RIDING';

  @override
  String get searchRidersHint => 'Cari rider lewat nama atau @username';

  @override
  String get notFollowingAnyoneYet =>
      'Kamu belum mengikuti siapa pun. Cari rider lewat kolom di atas.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Tidak ada hasil untuk \"$query\".\nCoba nama, @username, email, atau nama forum.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Gagal mencari rider: $error';
  }

  @override
  String get noRidersMatchThat => 'Tidak ada rider yang cocok.';

  @override
  String couldntSearchForums(Object error) {
    return 'Gagal mencari forum: $error';
  }

  @override
  String get noForumsMatchThat => 'Tidak ada forum yang cocok.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount pengikut',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount postingan',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Belum ada apa-apa dari rider kamu';

  @override
  String get noRidesYet => 'Belum ada ride';

  @override
  String get searchRidersAboveFollow =>
      'Cari rider di atas lalu ikuti mereka supaya feed ini terisi.';

  @override
  String get shareRideFromIts =>
      'Bagikan ride dari layar ringkasannya untuk memulai.';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get youreAllCaughtUp => 'Sudah kamu lihat semua';

  @override
  String get details => 'Detail';

  @override
  String get noCommentsYet => 'Belum ada komentar';

  @override
  String get following => 'Mengikuti';

  @override
  String get follow => 'Ikuti';

  @override
  String get rideWithFriends => 'Riding bareng teman';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends dipilih';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Pilih $minGroupRideFriends–$maxGroupRideFriends rider. Ride kamu langsung direkam; mereka gabung lewat notifikasi.';
  }

  @override
  String get usernameEmail => 'Nama, @username atau email';

  @override
  String get startGroupRide => 'Mulai riding bareng';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Mulai riding bareng $selectedCount orang';
  }

  @override
  String get searchByUsernameEmail => 'Cari lewat nama, @username atau email';

  @override
  String get noRidersFound => 'Rider tidak ditemukan';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Riding bareng $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Riding bareng gagal dimulai: $e';
  }

  @override
  String get signCreateForum => 'Masuk dulu untuk membuat forum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Forum gagal dibuat: $e';
  }

  @override
  String get createForum => 'Buat forum';

  @override
  String get eGSundayBreakfast => 'mis. Sunmori Sarapan Bareng';

  @override
  String get descriptionOptional => 'Deskripsi (opsional)';

  @override
  String get whatsThisForumAbout => 'Forum ini tentang apa?';

  @override
  String get youllBeAbleModerate =>
      'Kamu bisa memoderasi postingan di sini dan menambah rider lain sebagai pengelola.';

  @override
  String get create => 'Buat';

  @override
  String failedPostReply(Object e) {
    return 'Balasan gagal dikirim: $e';
  }

  @override
  String get post => 'Posting';

  @override
  String get postNotFound => 'Postingan tidak ditemukan';

  @override
  String get noRepliesYetBe => 'Belum ada balasan — jadi yang pertama bantu.';

  @override
  String get writeReply => 'Tulis balasan...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Batal ikuti';

  @override
  String get manageMaintainers => 'Atur pengelola';

  @override
  String get newPost => 'Buat postingan';

  @override
  String get noPostsYet => 'Belum ada postingan';

  @override
  String get beFirstAskQuestion =>
      'Jadi yang pertama bertanya atau berbagi sesuatu.';

  @override
  String get title => 'Judul';

  @override
  String get titleRequired => 'Judul wajib diisi';

  @override
  String get whatsGoing => 'Ada cerita apa?';

  @override
  String get saySomethingBeforePosting => 'Tulis sesuatu dulu sebelum posting';

  @override
  String get couldntRecordVoteCheck =>
      'Vote kamu gagal dicatat — cek koneksimu lalu coba lagi.';

  @override
  String get deletePostQuestion => 'Hapus postingan?';

  @override
  String get thisRemovesPostIts =>
      'Postingan dan balasannya akan dihapus dari forum. Ini tidak bisa dibatalkan.';

  @override
  String couldNotDelete(Object e) {
    return 'Gagal menghapus: $e';
  }

  @override
  String get deletePost => 'Hapus postingan';

  @override
  String get reportPost => 'Laporkan Postingan';

  @override
  String fromUser(Object displayName) {
    return 'dari $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Pengelola gagal diperbarui: $e';
  }

  @override
  String get maintainers => 'Pengelola';

  @override
  String get maintainersCanDeletePosts =>
      'Pengelola bisa menghapus postingan dan balasan di forum ini.';

  @override
  String get noMaintainersYet => 'Belum ada pengelola.';

  @override
  String get remove => 'Hapus';

  @override
  String get addByRiderUid => 'Tambah lewat UID rider';

  @override
  String couldNotOpenForum(Object e) {
    return 'Forum gagal dibuka: $e';
  }

  @override
  String get yourBikes => 'Motor kamu';

  @override
  String get addBikeGarageSee =>
      'Tambahkan motor ke garasi untuk melihat forumnya di sini.';

  @override
  String get riderForums => 'Forum rider';

  @override
  String get noRiderMadeForums =>
      'Belum ada forum buatan rider. Buat yang pertama.';

  @override
  String get findForum => 'Cari forum';

  @override
  String get searchBrandEG => 'Cari merek, mis. Yamaha';

  @override
  String get searchForums => 'Cari forum';

  @override
  String get brands => 'Merek';

  @override
  String get topics => 'Topik';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount postingan',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount pengikut',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Pengaturan notifikasi';

  @override
  String get newMessage => 'Pesan baru';

  @override
  String get newMessageTitle => 'Pesan Baru';

  @override
  String get noMessagesYet => 'Belum ada pesan';

  @override
  String get startConversation => 'Mulai Obrolan';

  @override
  String get loading => 'Memuat...';

  @override
  String get sayHi => 'Sapa dulu!';

  @override
  String get searchRiderByUsername =>
      'Cari rider lewat nama, @username atau email...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Tidak ada rider untuk \"$text\"';
  }

  @override
  String get retry => 'Coba lagi';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider =>
      'Kamu tidak bisa mengirim pesan ke rider ini';

  @override
  String get deletedRider => 'Rider terhapus';

  @override
  String get chatPeerDeleted => 'Rider ini sudah menghapus akunnya';

  @override
  String get messageDeleted => 'Pesan dihapus';

  @override
  String get messageHint => 'Tulis pesan...';

  @override
  String get spamMisleading => 'Spam atau menyesatkan';

  @override
  String get harassmentBullying => 'Pelecehan atau perundungan';

  @override
  String get hateSpeech => 'Ujaran kebencian';

  @override
  String get inappropriateContent => 'Konten tidak pantas';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Laporan terkirim. Akan segera kami tinjau.';

  @override
  String failedSubmitReport(Object e) {
    return 'Laporan gagal dikirim: $e';
  }

  @override
  String get report => 'Laporkan';

  @override
  String get whyReportingThis => 'Kenapa kamu melaporkan ini?';

  @override
  String get reportReviewPromise =>
      'Setiap laporan dibaca oleh manusia dalam 24 jam. Namamu tidak ditampilkan ke rider yang kamu laporkan.';

  @override
  String get communityRules => 'Aturan komunitas';

  @override
  String get additionalDetailsOptional => 'Detail tambahan (opsional)';

  @override
  String get submitReport => 'Kirim Laporan';

  @override
  String get audiencePublic => 'Publik';

  @override
  String get audienceFollowers => 'Pengikut';

  @override
  String get audienceMutual => 'Saling ikuti';

  @override
  String get selfHarm => 'Melukai diri';

  @override
  String get otherReason => 'Lainnya';

  @override
  String followMyRideLive(String url) {
    return 'Pantau ride saya live: $url';
  }

  @override
  String get logServiceTitle => 'Catat Servis';

  @override
  String get serviceType => 'Jenis Servis';

  @override
  String get whatDidService => 'Apa yang diservis? *';

  @override
  String get eGRadiatorFlush => 'mis. Kuras radiator';

  @override
  String get nameService => 'Isi nama servisnya';

  @override
  String get odometerKm => 'Odometer (km) *';

  @override
  String get requiredField => 'Wajib diisi';

  @override
  String get invalidNumber => 'Angka tidak valid';

  @override
  String get odometerSyncFailed => 'Odometer gagal disinkronkan. Coba lagi.';

  @override
  String get visitSaveFailed => 'Kunjungan gagal disimpan. Coba lagi.';

  @override
  String get costOptional => 'Biaya (opsional)';

  @override
  String get notesOptional => 'Catatan (opsional)';

  @override
  String configuredSpec(Object specNote) {
    return 'Spek tersimpan: $specNote';
  }

  @override
  String get eGOctane95 => 'mis. RON 95, isi 12 L, SPBU dekat rumah...';

  @override
  String get eGUsedMotul => 'mis. Pakai Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Masukkan spek: $specNote';
  }

  @override
  String get saveServiceLog => 'Simpan Catatan Servis';

  @override
  String get yourMotorcycle => 'Motor Kamu';

  @override
  String get setupMaintenance => 'Atur Perawatan';

  @override
  String get editTrackedChecks => 'Edit Cek yang Dipantau';

  @override
  String get skip => 'Lewati';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Apa saja yang mau kamu pantau di $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Pilih komponen yang mau dipantau ThrottleIQ. Kami hitung keausannya dari odometer kamu dan kasih tahu sebelum jadwal servis tiba.';

  @override
  String get recommended => 'Disarankan';

  @override
  String get selectAll => 'Pilih Semua';

  @override
  String get clear => 'Kosongkan';

  @override
  String trackChecks(Object enabledCount) {
    return 'Pantau $enabledCount Cek';
  }

  @override
  String get savePreferences => 'Simpan Pilihan';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory dari $categoryItemsCount aktif';
  }

  @override
  String get noActiveBike => 'Tidak ada motor aktif';

  @override
  String get addMotorcycleGarageTrack =>
      'Tambahkan motor ke garasi untuk memantau perawatannya.';

  @override
  String get syncOdo => 'Sinkron Odo';

  @override
  String get customize => 'Atur';

  @override
  String get log => 'Catat';

  @override
  String get resetServiceLog => 'Reset catatan servis';

  @override
  String get trackedChecks => 'Cek yang dipantau';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount dipantau';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Semua ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Perlu dicek ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Belum ada cek yang dipantau. Ketuk \"Atur\" di atas untuk memilih.';

  @override
  String get noChecksMatchingThis =>
      'Tidak ada cek yang cocok dengan filter ini.';

  @override
  String get serviceHistory => 'Riwayat servis';

  @override
  String total(Object totalCost) {
    return 'Total: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Belum ada catatan servis.';

  @override
  String get whenServiceBikeLog =>
      'Tiap habis servis motor, catat di sini supaya intervalnya mulai dari awal.';

  @override
  String get switchBike => 'Ganti motor';

  @override
  String get switchAction => 'Ganti';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Sebaiknya segera diservis';

  @override
  String get upcomingScheduledMaintenance => 'Jadwal perawatan sebentar lagi';

  @override
  String get allSystemsNominal => 'Semua Aman';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Semua $total komponen yang dipantau dalam kondisi baik';
  }

  @override
  String get dueSoonTitle => 'Sebentar lagi';

  @override
  String get whatWouldLikeMaintain => 'Apa yang mau kamu rawat?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Tidak semua orang mau memantau semuanya. Pilih yang penting buat $displayName, atau ketuk untuk mengubah interval dan menambah spek (merek oli, tanggal/ukuran ban):';
  }

  @override
  String get essentials4 => 'Yang penting (4)';

  @override
  String get all8Items => 'Semua 8 item';

  @override
  String get savingPreferences => 'Menyimpan Pilihan...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Mulai Pantau ($enabledCount Item)';
  }

  @override
  String get seeAll20Checks => 'Lihat semua 20+ cek & pengaturan lanjutan';

  @override
  String get dueSoon => 'Sebentar lagi';

  @override
  String intervalEvery(Object imperial) {
    return 'Setiap $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Terakhir: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Belum ada catatan servis sebelumnya';

  @override
  String get edit => 'Edit';

  @override
  String get deleteLog => 'Hapus Catatan';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Yakin mau menghapus catatan $displayLabel ini?';
  }

  @override
  String get trackDashboard => 'Pantau di Dasbor';

  @override
  String get calculateWearMonitorInterval =>
      'Hitung keausan dan pantau interval';

  @override
  String get serviceInterval => 'Interval Servis';

  @override
  String intervalDistanceKm(String unit) {
    return 'Jarak Interval ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Masukkan angka positif';

  @override
  String get specificationsExtraInfo => 'Spesifikasi & Info Tambahan';

  @override
  String get optionalText => 'Teks opsional';

  @override
  String get specsOilGradeTyre => 'Spek (jenis oli, ukuran & tanggal ban...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Tampil di kartu perawatan supaya gampang dilihat.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Odometer disinkronkan ke $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Sinkronkan Odometer';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Samakan ThrottleIQ dengan $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Riding tanpa direkam atau tanpa HP? Foto speedometer motormu atau masukkan angka odometer saat ini di bawah.';

  @override
  String get scanningInstrumentCluster => 'Membaca panel speedometer...';

  @override
  String get takePhoto => 'Ambil Foto';

  @override
  String get fromPhotos => 'Dari Foto';

  @override
  String get currentAppOdometer => 'Odometer di Aplikasi:';

  @override
  String get physicalInstrumentClusterReading => 'Angka Odometer di Motor *';

  @override
  String get enterValidPositiveNumber => 'Masukkan angka positif yang valid';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit ditambahkan (termasuk riding yang tidak direkam)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return 'Dikurangi $delta $unit (kalibrasi angka awal)';
  }

  @override
  String get confirmSyncOdometer => 'Konfirmasi & Sinkronkan';

  @override
  String get resetSelectedItems => 'Reset item terpilih?';

  @override
  String thisLogsAsServiced(Object label) {
    return '\"$label\" dicatat sudah diservis hari ini di odometer motor saat ini, dan jadwalnya mulai dari awal. Riwayat lama tetap disimpan.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount item dicatat sudah diservis hari ini di odometer motor saat ini, dan jadwalnya mulai dari awal. Riwayat lama tetap disimpan.';
  }

  @override
  String get reset => 'Reset';

  @override
  String get n1ItemResetServiced => '1 item direset, diservis hari ini.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count item direset, diservis hari ini.';
  }

  @override
  String get resetServiceLogTitle => 'Reset Catatan Servis';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Centang yang baru saja diservis di $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Item terpilih dicatat sudah diservis hari ini di odometer saat ini, dan jadwalnya mulai dari awal. Tidak ada yang dihapus.';

  @override
  String get noTrackedChecksYet =>
      'Belum ada cek yang dipantau. Pilih dulu di \"Atur\".';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount dari $remindersCount dipilih';
  }

  @override
  String get selectItemsReset => 'Pilih item yang mau direset';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Terakhir $kmSinceService $unit lalu';
  }

  @override
  String get cropBikePhoto => 'Potong foto motor';

  @override
  String get bikeAdded => 'Motor ditambahkan.';

  @override
  String get setServiceIntervals => 'Atur interval servis';

  @override
  String get editBike => 'Edit Motor';

  @override
  String get addPhoto => 'Tambah Foto';

  @override
  String get crop => 'Potong';

  @override
  String get replace => 'Ganti';

  @override
  String odometerReadingKm(String unit) {
    return 'Angka odometer ($unit)';
  }

  @override
  String get bikeColor => 'Warna motor';

  @override
  String get saveChanges => 'Simpan Perubahan';

  @override
  String get bikeNotFound => 'Motor tidak ditemukan';

  @override
  String archived(Object displayName) {
    return '$displayName (diarsipkan)';
  }

  @override
  String get discussThisBike => 'Diskusikan motor ini';

  @override
  String get unarchiveBike => 'Batal arsipkan motor';

  @override
  String get archiveDeleteBike => 'Arsipkan atau hapus motor';

  @override
  String get totalDistance => 'Total Jarak';

  @override
  String get totalRides => 'Total Ride';

  @override
  String get odometer => 'Odometer';

  @override
  String get engine => 'Mesin';

  @override
  String get rideHistory => 'Riwayat Ride';

  @override
  String get importGpxAction => 'Impor GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Ride diimpor: $distance. Jaraknya sekarang dihitung ke motor ini.';
  }

  @override
  String get gpxImportTooLarge =>
      'File ini terlalu besar untuk diimpor (maksimal 10 MB atau 100.000 titik).';

  @override
  String get gpxImportNotGpx => 'Ini bukan file GPX.';

  @override
  String get gpxImportNoTrack =>
      'File GPX ini tidak punya jejak dengan data waktu untuk diimpor.';

  @override
  String get gpxImportOverlapsRide =>
      'Kamu sudah punya ride di waktu ini, jadi yang ini tidak diimpor.';

  @override
  String get noRidesYetThis => 'Belum ada ride untuk motor ini';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Keluarkan $displayName dari garasi?';
  }

  @override
  String get archivingHidesThisBike =>
      'Motor yang diarsipkan tidak tampil di garasi dan pilihan motor. Setelah 90 hari, motor ini beserta semua ride dan catatannya dihapus permanen. Sebelum itu kamu bisa membatalkan arsipnya.';

  @override
  String get deleteBikeAllIts => 'Hapus motor dan semua ride-nya';

  @override
  String get archiveBikeKeepRides => 'Arsipkan motor (ride tetap ada)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Motor ini gagal diarsipkan: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Motor ini gagal dihapus: $e';
  }

  @override
  String get bikeBackGarage => 'Motor sudah kembali ke garasi';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Arsip motor ini gagal dibatalkan: $e';
  }

  @override
  String get deleteBikeQuestion => 'Hapus motor dan semua ride-nya?';

  @override
  String get usingDefaultServiceIntervals => 'Pakai interval servis bawaan';

  @override
  String get serviceMaintenance => 'Servis & perawatan';

  @override
  String nextSummary(Object summary) {
    return 'Berikutnya: $summary';
  }

  @override
  String get intervals => 'Interval';

  @override
  String get viewAll => 'Lihat semua';

  @override
  String get yourBikesTitle => 'Motor Kamu';

  @override
  String get viewProfile => 'Lihat profil';

  @override
  String get myPlaces => 'Tempat Saya';

  @override
  String get noBikesYet => 'Belum ada motor';

  @override
  String get addFirstBikeGet => 'Tambahkan motor pertamamu untuk mulai';

  @override
  String get setActive => 'Jadikan aktif';

  @override
  String get totalLower => 'total';

  @override
  String get ridesLower => 'ride';

  @override
  String get lastRide => 'ride terakhir';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Motor diarsipkan ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount ride · $totalDistanceM';
  }

  @override
  String get unarchive => 'Batal arsip';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Motor hibernasi ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Pengingat dijeda';

  @override
  String get hibernatedRemindersPausedLong =>
      'Lagi hibernasi: pengingat servis dijeda. Bangunkan motornya untuk melihat apa yang perlu diservis; cek berbasis waktu lanjut dari titik terakhir dijeda.';

  @override
  String get wakeBike => 'Bangunkan';

  @override
  String get hibernateBike => 'Hibernasi';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (hibernasi)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Hibernasikan $bikeName?';
  }

  @override
  String get hibernateBikeBody =>
      'Buat motor yang lama diparkir, misalnya lagi dibangun ulang. Tidak ada yang dihapus: ride, cerita, catatan, dan foto tetap ada. Motor ini tidak tampil di daftar garasi dan pilihan motor, dan semua pengingat servisnya dijeda. Bangunkan kapan saja dari \"Motor hibernasi\" di bagian bawah garasi; cek berbasis waktu lanjut dari titik terakhir dijeda.';

  @override
  String get bikeHibernatedSnack => 'Motor dihibernasikan. Pengingat dijeda.';

  @override
  String get myFollowers => 'Pengikut saya';

  @override
  String get onlyMe => 'Hanya saya';

  @override
  String get blockedUsers => 'Pengguna Diblokir';

  @override
  String get noBlockedUsers => 'Tidak ada pengguna yang diblokir';

  @override
  String get errorLoadingUser => 'Pengguna gagal dimuat';

  @override
  String get unknownUser => 'Pengguna tidak dikenal';

  @override
  String get unblock => 'Buka blokir';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Profil gagal disimpan: $e';
  }

  @override
  String get editProfile => 'Edit profil';

  @override
  String get displayName => 'Nama tampilan';

  @override
  String get nickname => 'Nama panggilan';

  @override
  String get shownCardsFeed => 'Tampil di kartu & feed';

  @override
  String get usernameField => 'Username';

  @override
  String get n320LettersNumbers => '3-20 huruf, angka, atau garis bawah';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Siapa yang bisa melihat profil saya';

  @override
  String get everyone => 'Semua orang';

  @override
  String get mutuals => 'Saling ikuti';

  @override
  String get whoCanSeeBikes => 'Siapa yang bisa melihat motor saya';

  @override
  String get garageProfileSeparateFrom =>
      'Garasi di profilmu. Terpisah dari siapa yang bisa melihat profilnya.';

  @override
  String get tellRidersAboutYourself => 'Ceritakan dirimu ke rider lain';

  @override
  String get goodBioGetsMore => 'Bio yang oke bikin pengikutmu bertambah.';

  @override
  String get eGFzS =>
      'mis. \"Rider FZ-S dari Bandung. Touring tiap akhir pekan. Kopi & tikungan.\"';

  @override
  String get saveBio => 'Simpan bio';

  @override
  String get privacySafety => 'Privasi & Keamanan';

  @override
  String get manageAccountsHaveBlocked => 'Atur akun yang kamu blokir';

  @override
  String get seeDemoFeatureTour => 'Lihat Demo & Tur Fitur';

  @override
  String get replayInteractiveFeatureGuides =>
      'Putar ulang panduan fitur interaktif dan panduan keselamatan';

  @override
  String get sendBugReport => 'Kirim Laporan Bug';

  @override
  String get somethingBrokenLetTeam => 'Ada yang rusak? Kasih tahu tim kami';

  @override
  String get deleteAccount => 'Hapus Akun';

  @override
  String get deleteAccountQuestion => 'Hapus Akun?';

  @override
  String get thisActionIrreversibleAll =>
      'Ini tidak bisa dibatalkan. Login kamu dan semua yang tersimpan di HP ini dihapus sekarang. Data cloud kamu (profil, ride dan jejak GPS, motor, kontak darurat, postingan, dan pesan) dihapus secara manual dalam 30 hari sejak permintaanmu. Untuk memintanya, kirim email ke hello@blankframe.tech dari alamat yang kamu pakai saat mendaftar.';

  @override
  String get deletePermanently => 'Hapus Permanen';

  @override
  String get deletingAccount => 'Menghapus akun...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Akun gagal dihapus: $e';
  }

  @override
  String get syncIssues => 'Masalah sinkron';

  @override
  String get n1UpdateCouldntBe => '1 pembaruan gagal dikirim';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count pembaruan gagal dikirim';
  }

  @override
  String get rideShare => 'Berbagi ride';

  @override
  String get endingLiveShare => 'Mengakhiri berbagi live';

  @override
  String get maintenanceLog => 'Catatan perawatan';

  @override
  String get cloudUpdate => 'Pembaruan cloud';

  @override
  String get everythingSynced => 'Semua sudah sinkron';

  @override
  String get synced => 'Tersinkron';

  @override
  String get couldntSyncYetWell =>
      'Belum bisa sinkron. Kami terus coba di latar belakang.';

  @override
  String get discardThisUpdate => 'Buang pembaruan ini?';

  @override
  String get itWontBeSent =>
      'Pembaruan ini tidak akan dikirim. Ini tidak bisa dibatalkan.';

  @override
  String get signViewProfile => 'Masuk untuk melihat profilmu';

  @override
  String get userBlocked => 'Pengguna diblokir';

  @override
  String get reportUser => 'Laporkan Pengguna';

  @override
  String get blockUser => 'Blokir Pengguna';

  @override
  String couldntBlockRider(String error) {
    return 'Rider ini gagal diblokir: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Link berkata sandi (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Setiap ride dibagikan ke /r/@username, dan link ini menyimpan titik akhir ride terakhirmu (berguna kalau HP kamu jatuh). Hanya orang yang punya kata sandimu yang bisa membukanya. Secara default mati. Tombol Bagikan saat ride tetap membuat link untuk satu ride.';

  @override
  String get publicLiveLinkPasswordTitle => 'Kata sandi link';

  @override
  String get publicLiveLinkPasswordBody =>
      'Siapa pun yang membuka link kamu harus memasukkan ini. Pakai minimal 12 karakter dan bagikan hanya ke orang yang kamu percaya. Kata sandi baru menonaktifkan yang lama. Ride tampil live mulai ride berikutnya.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Pakai minimal 12 karakter.';

  @override
  String get publicLiveLinkChangePassword => 'Ubah kata sandi';

  @override
  String get publicLiveLinkSave => 'Simpan';

  @override
  String get audienceAnyFollower => 'Siapa pun yang mengikutimu';

  @override
  String get tapEditFinishSetting => 'Ketuk Edit untuk melengkapi profilmu';

  @override
  String get riderNotFound => 'Rider tidak ditemukan';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Riding bareng kami sejak $createdAt';
  }

  @override
  String get followersLabel => 'pengikut';

  @override
  String get followingLabel => 'mengikuti';

  @override
  String get message => 'Pesan';

  @override
  String get totalDistanceLower => 'total jarak';

  @override
  String get ridesLogged => 'ride tercatat';

  @override
  String get badges => 'Badge';

  @override
  String get noBadgesEarnedYet => 'Belum ada badge yang diraih';

  @override
  String get myGarageLower => 'Garasi saya';

  @override
  String get garage => 'Garasi';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Siapa yang bisa melihat motor saya — ubah di Edit';

  @override
  String get thisProfilePrivate => 'Profil ini privat';

  @override
  String get youreOffline => 'Kamu sedang offline';

  @override
  String get couldntLoadProfile => 'Profil gagal dimuat';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reset $count Item',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ride',
    );
    return 'Ini menghapus permanen $_temp0, rutenya, dan catatan perawatan motor ini, di HP ini dan di cloud. Ketik \"$expected\" untuk konfirmasi.';
  }

  @override
  String get svcTypeOilChange => 'Ganti Oli';

  @override
  String get svcTypeAirFilter => 'Filter Udara';

  @override
  String get svcTypeChain => 'Pelumas Rantai';

  @override
  String get svcTypeTire => 'Cek Ban';

  @override
  String get svcTypeRadiatorCoolant => 'Radiator / Coolant';

  @override
  String get svcTypeFrontDiscPads => 'Kampas Rem Depan';

  @override
  String get svcTypeRearDrumPads => 'Kampas Rem Belakang';

  @override
  String get svcTypeBrakeFluid => 'Minyak Rem';

  @override
  String get svcTypeSparkPlug => 'Busi';

  @override
  String get svcTypeBattery => 'Aki';

  @override
  String get svcTypeValveClearance => 'Celah Klep';

  @override
  String get svcTypeClutchCable => 'Kabel Kopling';

  @override
  String get svcTypeSuspension => 'Suspensi';

  @override
  String get svcTypeOilFilter => 'Filter Oli';

  @override
  String get svcTypeChainTension => 'Setelan Rantai';

  @override
  String get svcTypeBrakeRotors => 'Piringan Cakram';

  @override
  String get svcTypeForkSeals => 'Oli & Seal Shock Depan';

  @override
  String get svcTypeWheelBearings => 'Bearing Roda';

  @override
  String get svcTypeDriveBelt => 'V-Belt';

  @override
  String get svcTypeThrottleCables => 'Gas & Kabel';

  @override
  String get svcTypeFuel => 'Bensin';

  @override
  String get svcTypeCustom => 'Lainnya';

  @override
  String get svcDescOilChange => 'Kuras oli mesin & ganti dengan yang baru.';

  @override
  String get svcDescOilFilter =>
      'Ganti filter oli supaya kotoran tidak menumpuk.';

  @override
  String get svcDescAirFilter =>
      'Bersihkan atau ganti filter supaya aliran udara lancar.';

  @override
  String get svcDescChain => 'Bersihkan kotoran & beri pelumas pada rantai.';

  @override
  String get svcDescChainTension =>
      'Cek kekenduran rantai & luruskan as roda belakang.';

  @override
  String get svcDescTire =>
      'Cek tekanan angin, ketebalan kembang & retak pada ban.';

  @override
  String get svcDescRadiatorCoolant => 'Kuras dan isi ulang coolant radiator.';

  @override
  String get svcDescFrontDiscPads => 'Cek ketebalan kampas rem depan.';

  @override
  String get svcDescRearDrumPads =>
      'Cek kampas rem belakang, cakram atau tromol.';

  @override
  String get svcDescBrakeFluid => 'Bleeding & isi ulang minyak rem DOT.';

  @override
  String get svcDescSparkPlug => 'Cek celah elektroda atau ganti busi.';

  @override
  String get svcDescBattery => 'Tes voltase, sambungan & isi aki.';

  @override
  String get svcDescValveClearance => 'Ukur & setel celah klep in / ex.';

  @override
  String get svcDescClutchCable =>
      'Cek jarak main tuas & lumasi kabel kopling.';

  @override
  String get svcDescThrottleCables =>
      'Cek jarak main gas, gas balik sendiri & lumasi kabel.';

  @override
  String get svcDescSuspension => 'Cek redaman shock belakang & bushing link.';

  @override
  String get svcDescForkSeals =>
      'Cek rembesan oli di seal shock depan & ganti olinya.';

  @override
  String get svcDescBrakeRotors =>
      'Ukur tebal piringan cakram & cek apakah bengkok.';

  @override
  String get svcDescWheelBearings =>
      'Cek bearing roda depan & belakang, oblak atau kasar.';

  @override
  String get svcDescDriveBelt => 'Cek kelenturan, gigi & ketegangan belt.';

  @override
  String get svcDescFuel =>
      'Catat isi bensin, jarak per tangki, dan jenis BBM.';

  @override
  String get svcDescCustom => 'Cek perawatan buatan rider sendiri.';

  @override
  String get maintCatEngine => 'Mesin & Cairan';

  @override
  String get maintCatDrivetrain => 'Penggerak & Kontrol';

  @override
  String get maintCatBraking => 'Sistem Rem';

  @override
  String get maintCatChassisElectrical => 'Rangka & Kelistrikan';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · lewat $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · $km km lagi';
  }

  @override
  String get noReviewsYet => 'Belum ada ulasan';

  @override
  String get pickLocationMapFirst => 'Pilih dulu lokasinya di peta.';

  @override
  String get takeAPhoto => 'Ambil foto';

  @override
  String get chooseFromGallery => 'Pilih dari galeri';

  @override
  String get couldNotOpenCamera => 'Kamera atau galeri gagal dibuka.';

  @override
  String get couldntLookThatSpot =>
      'Titik itu gagal dicari — tulis sendiri saja alamatnya.';

  @override
  String get photoDidntUploadSaving =>
      'Foto gagal diunggah — tempat disimpan tanpa foto.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Tempat gagal ditambahkan: $e';
  }

  @override
  String get addPhotoOptional => 'Tambah foto (opsional)';

  @override
  String get shopfrontPictureMakesThis =>
      'Foto bagian depan bikin tempat ini gampang ditemukan';

  @override
  String get couldntLoadThatPhoto => 'Foto itu gagal dimuat';

  @override
  String get replacePhoto => 'Ganti foto';

  @override
  String get removePhoto => 'Hapus foto';

  @override
  String get addPlace => 'Tambah Tempat';

  @override
  String get location => 'Lokasi';

  @override
  String get category => 'Kategori';

  @override
  String get nameStar => 'Nama *';

  @override
  String get eGRahmanMotors => 'mis. Rahman Motors';

  @override
  String get addressOptional => 'Alamat (opsional)';

  @override
  String get eGBesideOmuk => 'mis. Sebelah SDN 1, Jl. Merdeka';

  @override
  String get writeItWayYoud =>
      'Tulis seperti ngasih tahu teman — pakai patokan, bukan alamat resmi. \"Sebelah SDN 1\" atau \"pas habis bundaran\" jauh lebih membantu.';

  @override
  String get lookingUp => 'Mencari…';

  @override
  String get usePinsArea => 'Pakai area pin';

  @override
  String get phoneOptional => 'Telepon (opsional)';

  @override
  String get hoursOptional => 'Jam buka (opsional)';

  @override
  String get eG9am9pm => 'mis. 09.00 - 21.00, atau 24 jam';

  @override
  String get haventAddedAnyPlaces => 'Kamu belum menambahkan tempat apa pun';

  @override
  String verified(Object displayName) {
    return '$displayName · Terverifikasi';
  }

  @override
  String get youveAlreadyReviewedThis => 'Kamu sudah mengulas tempat ini.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Ulasan gagal dikirim: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Foto gagal diunggah ($e). Ulasanmu masih ada — ketuk Kirim ulasan untuk coba lagi.';
  }

  @override
  String get place => 'Tempat';

  @override
  String get placeNotFound => 'Tempat tidak ditemukan';

  @override
  String get addReview => 'Tulis ulasanmu';

  @override
  String get rateThisPlace => 'Nilai tempat ini';

  @override
  String get shareExperience => 'Ceritakan pengalamanmu...';

  @override
  String get submitReview => 'Kirim ulasan';

  @override
  String get reviews => 'Ulasan';

  @override
  String get noReviewsYetBe => 'Belum ada ulasan — jadi yang pertama!';

  @override
  String get officialPoint => 'Titik resmi';

  @override
  String get n00Reviews => '★ 0 (0 ulasan)';

  @override
  String get couldntOpenMapsApp =>
      'Aplikasi peta gagal dibuka untuk petunjuk arah';

  @override
  String get couldntOpenDialler => 'Aplikasi telepon gagal dibuka';

  @override
  String get call => 'Telepon';

  @override
  String get youLabel => 'Kamu';

  @override
  String get recordThisRideThrottleiq => 'Rekam ride ini di ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Aplikasi peta kamu yang kasih petunjuk arah. ThrottleIQ bisa sekalian mencatat perjalanannya di latar belakang.';

  @override
  String get recordGo => 'Rekam & jalan';

  @override
  String get justDirections => 'Petunjuk arah saja';

  @override
  String get dontAskAgain => 'Jangan tanya lagi';

  @override
  String get noNewPlacesFound => 'Tidak ada tempat baru di sekitar sini';

  @override
  String couldNotImportNearby(Object e) {
    return 'Tempat terdekat gagal diimpor: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Impor tempat terdekat dari OpenStreetMap';

  @override
  String get allFilter => 'Semua';

  @override
  String get browseRoutes => 'Lihat rute →';

  @override
  String get openSettings => 'Buka Pengaturan';

  @override
  String get placesCommunityNote =>
      'Peta ini dibuat oleh rider seperti kamu. Makin banyak rider di sekitarmu menambah tempat, makin lengkap petanya. Tahu bengkel bagus? Tambahkan.';

  @override
  String get inviteFriendsNote =>
      'Riding lebih seru bareng teman. Ajak teman riding kamu.';

  @override
  String inviteFriendsMessage(String url) {
    return 'Aku rekam ride pakai ThrottleIQ. Pasang juga, yuk riding bareng: $url';
  }

  @override
  String get noPlacesNearbyYet => 'Belum ada tempat di sekitar sini';

  @override
  String get addGarageFuelPump =>
      'Tambahkan bengkel, SPBU, toko sparepart, atau kafe biker untuk bantu rider lain.';

  @override
  String get addPlaceLower => 'Tambah tempat';

  @override
  String get placesHubTabPlaces => 'Tempat';

  @override
  String get placesHubTabRoutes => 'Rute';

  @override
  String get placesHubTabSaved => 'Tersimpan';

  @override
  String get placesSearchHint => 'Cari SPBU, bengkel, kafe biker…';

  @override
  String get placesClearSearch => 'Hapus pencarian';

  @override
  String get placesFiltersTooltip => 'Filter';

  @override
  String get placesMapView => 'Peta';

  @override
  String get placesFullMap => 'Peta layar penuh';

  @override
  String get placesExitFullMap => 'Keluar layar penuh';

  @override
  String get placesListView => 'Daftar';

  @override
  String get placesLocateMe => 'Ke posisi saya';

  @override
  String get placesRadiusLabel => 'Radius pencarian';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Urutkan';

  @override
  String get placesSortDistance => 'Terdekat';

  @override
  String get placesSortRating => 'Rating tertinggi';

  @override
  String get placesVerifiedOnly => 'Hanya tempat terverifikasi';

  @override
  String get placesVerifiedOnlyHint => 'Dicek oleh tim ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'Fasilitas';

  @override
  String get placesFiltersReset => 'Reset';

  @override
  String get placesNoMatches => 'Tidak ada yang cocok';

  @override
  String get placesNoMatchesHint =>
      'Coba radius lebih luas, kategori lain, atau kurangi filter.';

  @override
  String get placesClearFilters => 'Hapus filter';

  @override
  String placesWidenRadius(String km) {
    return 'Cari $km km';
  }

  @override
  String get placesSearchWider => 'Cari lebih jauh';

  @override
  String placesSearchingWider(String km) {
    return 'Mencari lebih jauh: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Tidak ada dalam $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Batas pencarian jauh sudah tercapai untuk saat ini. Hanya tempat terdekat yang tampil; coba lagi nanti.';

  @override
  String get placesWideSearchCoolDown =>
      'Tunggu beberapa detik sebelum mencari lebih jauh lagi.';

  @override
  String get placesWideSearchPaused =>
      'Pencarian lebih jauh dimatikan selama ThrottleIQ melewati batas server hariannya.';

  @override
  String get placesWideSearchFailed =>
      'Gagal mencari lebih jauh. Cek koneksimu lalu coba lagi.';

  @override
  String get placeTagOpen24h => 'Buka 24 jam';

  @override
  String get placeTagOctane95 => 'RON 95';

  @override
  String get placeTagDigitalPayment => 'Bayar digital';

  @override
  String get placeTagEfiDiagnostics => 'Scan injeksi';

  @override
  String get placeTagPunctureRepair => 'Tambal ban';

  @override
  String get placeTagPaddockStand => 'Standar paddock';

  @override
  String get placeTagGenuineParts => 'Sparepart ori';

  @override
  String get placeTagBikeParking => 'Parkir motor';

  @override
  String get placeTagRestrooms => 'Toilet';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes mnt';
  }

  @override
  String get placeVerifiedBadge => 'Terverifikasi';

  @override
  String get placeRiderApproved => 'Pilihan Rider';

  @override
  String get placeRiderApprovedHint =>
      'Rating 4,5★ atau lebih dari minimal 5 rider ThrottleIQ';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rider',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Simpan';

  @override
  String get placeSavedLabel => 'Tersimpan';

  @override
  String get placeSavedSnack =>
      'Tersimpan — ada di tab Tersimpan, bisa dibuka offline';

  @override
  String get placeUnsavedSnack => 'Dihapus dari tempat tersimpan';

  @override
  String get placeSaveFailed => 'Tempat tersimpan gagal diperbarui';

  @override
  String radarWithin(String km) {
    return 'dalam $km km';
  }

  @override
  String get placesScanOsmTitle => 'Belum ada tempat di sini';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ bisa mengambil SPBU, bengkel, dan toko sparepart di area ini dari OpenStreetMap, peta komunitas gratis. Hanya jalan kalau kamu ketuk, dan tidak pernah menambah tempat yang sama dua kali.';

  @override
  String get placesScanOsm => 'Pindai OpenStreetMap';

  @override
  String get placesScanning => 'Memindai…';

  @override
  String get placesOsmDialogTitle => 'Impor dari OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Menambahkan SPBU, bengkel, dan toko sparepart dalam $km km yang ada di OpenStreetMap tapi belum ada di ThrottleIQ. Tempat yang sudah ada tidak digandakan.';
  }

  @override
  String get placesOsmImportAction => 'Impor';

  @override
  String get placesMoreActions => 'Lainnya';

  @override
  String get placesAddedByMe => 'Tempat dari saya';

  @override
  String get placesLocationDeniedTitle =>
      'ThrottleIQ tidak bisa melihat lokasimu';

  @override
  String get placesAllowLocation => 'Izinkan lokasi';

  @override
  String get placesGpsOffTitle => 'GPS mati';

  @override
  String get placesOfflineTitle => 'Kamu sedang offline';

  @override
  String get placesOfflineBody =>
      'Tempat terdekat butuh koneksi. Tempat tersimpan tetap bisa dibuka offline.';

  @override
  String get placesOpenSaved => 'Buka tempat tersimpan';

  @override
  String get savedPlacesEmptyTitle => 'Belum ada tempat tersimpan';

  @override
  String get savedPlacesEmptyBody =>
      'Ketuk ikon bookmark di tempat mana pun untuk menyimpannya di sini. Tempat tersimpan tetap bisa dibuka tanpa sinyal.';

  @override
  String get savedPlacesContributedBody =>
      'Lihat dan atur tempat yang kamu tambahkan untuk rider lain.';

  @override
  String get addPlaceFeaturesLabel => 'Fasilitas (opsional)';

  @override
  String get addPlaceFeaturesHint => 'Apa yang berguna buat rider berikutnya?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tempat',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Visibilitas gagal diperbarui: $e';
  }

  @override
  String get deleteRouteQuestion => 'Hapus rute?';

  @override
  String get thisRemovesSavedRoute =>
      'Rute tersimpan ini akan dihapus. Ride asalnya tidak berubah.';

  @override
  String get deleteRouteTitle => 'Hapus rute';

  @override
  String get routeNotFound => 'Rute tidak ditemukan';

  @override
  String get turns => 'Belokan';

  @override
  String get ridden => 'Dilalui';

  @override
  String get privateLabel => 'Privat';

  @override
  String get anyRiderCanFind =>
      'Rider mana pun bisa menemukan dan melalui rute ini';

  @override
  String get onlyCanSeeThis => 'Hanya kamu yang bisa melihat rute ini';

  @override
  String get startNavigation => 'Mulai navigasi';

  @override
  String get turnByTurn => 'Per belokan';

  @override
  String get derivedFromRecordedTrack =>
      'Diambil dari jejak yang direkam — jarak dihitung sepanjang rute.';

  @override
  String get sharedByAnotherRider => 'Dibagikan rider lain';

  @override
  String sharedBy(Object value) {
    return 'Dibagikan oleh $value';
  }

  @override
  String get canRideItBut =>
      'Kamu bisa memakainya, tapi hanya pemiliknya yang bisa mengubah atau menghapusnya.';

  @override
  String get locationPermissionOffSo =>
      'Izin lokasi mati, jadi belokan tidak bisa dilacak. Aktifkan di Pengaturan untuk navigasi.';

  @override
  String get locationServicesOffTurn =>
      'Layanan lokasi mati. Nyalakan untuk navigasi.';

  @override
  String get thisRouteHasNo => 'Rute ini tidak punya jejak untuk diikuti.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Keluar rute — $distanceM dari jalur';
  }

  @override
  String get remaining => 'Sisa';

  @override
  String get eta => 'ETA';

  @override
  String get end => 'Akhiri';

  @override
  String get etaUnderAMinute => '<1 mnt';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes mnt';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '${hours}j ${minutes}m';
  }

  @override
  String navInDistance(Object distance) {
    return '$distance lagi';
  }

  @override
  String get navArrivedStillRecording => 'Kamu sudah sampai — masih merekam';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Panduan mati. Ride kamu masih direkam.';

  @override
  String get navStopGuidance => 'Hentikan panduan';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns belokan';
  }

  @override
  String get navRecordsRideExplainer =>
      'Mengikuti rute ini juga merekam ride, sama seperti tombol Rekam.';

  @override
  String get navAttachExplainer =>
      'Panduan akan ditambahkan ke ride yang sedang kamu rekam.';

  @override
  String get navStartRideAndGuide => 'Mulai ride & pandu saya';

  @override
  String get navGuideOnThisRide => 'Pandu saya di ride ini';

  @override
  String followedRoutePill(Object name) {
    return 'Ikut rute $name';
  }

  @override
  String get routes => 'Rute';

  @override
  String get myRoutes => 'Rute saya';

  @override
  String get discover => 'Jelajahi';

  @override
  String get noSavedRoutesYet => 'Belum ada rute tersimpan';

  @override
  String get noPublicRoutesYet => 'Belum ada rute publik';

  @override
  String get finishRideThenTap =>
      'Selesaikan ride, lalu ketuk \"Simpan sebagai rute\" di layar bagikan.';

  @override
  String get publicRoutesOtherRiders =>
      'Rute publik yang disimpan rider lain akan muncul di sini.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · dilalui $timesRidden×';
  }

  @override
  String get thisRideHasNo =>
      'Ride ini tidak punya jejak untuk disimpan sebagai rute.';

  @override
  String get routeSaved => 'Rute disimpan';

  @override
  String get loadingTrack => 'Memuat jejak…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount titik';
  }

  @override
  String get routeName => 'Nama rute';

  @override
  String get eGDhakaMawa => 'mis. Sunmori Bandung – Lembang';

  @override
  String get giveRouteName => 'Beri nama rutenya';

  @override
  String get roadSurfaceBestTime =>
      'Kondisi jalan, waktu terbaik, tempat berhenti…';

  @override
  String get saveRoute => 'Simpan rute';

  @override
  String get topSpeed => 'Top speed';

  @override
  String get bestScore => 'Skor terbaik';

  @override
  String get allRides => 'Semua ride';

  @override
  String get noRidesYetDot => 'Belum ada ride.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Menampilkan $shownCount dari $sortedCount';
  }

  @override
  String get distanceLower => 'jarak';

  @override
  String get topLower => 'top';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount rem mendadak',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount sentakan',
    );
    return '$_temp0 · $rapidAccelCount gas mendadak · $_temp1';
  }

  @override
  String get journey => 'Perjalananmu';

  @override
  String get goRideStartJourney => 'Riding dulu untuk memulai perjalananmu.';

  @override
  String get totalKm => 'total km';

  @override
  String level(Object level, Object rank) {
    return 'Level $level · $rank';
  }

  @override
  String get distanceOverTime => 'Tren jarak';

  @override
  String get avgSpeedOverTime => 'Tren kecepatan rata-rata';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount dari $badgesCount diraih';
  }

  @override
  String get avgSpeedLower => 'rata-rata';

  @override
  String get topSpeedLower => 'top speed';

  @override
  String get score => 'skor';

  @override
  String get recentRides => 'Ride terbaru';

  @override
  String get rides => 'Ride kamu';

  @override
  String shown(Object showing, Object total) {
    return '$showing dari $total ditampilkan';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount dari $badgesCount diraih';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Kamu: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Berikutnya: $def — $progress $unit lagi';
  }

  @override
  String get everyTierEarnedNothing =>
      'Semua tingkat sudah diraih. Tidak ada lagi yang perlu dikejar di sini.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Diraih. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Kamu sudah $progress dari $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Ride belum cukup';

  @override
  String get ridesAnalyticsTab => 'Analitik';

  @override
  String get ridesHistoryTab => 'Riwayat';

  @override
  String riderLevel(int level) {
    return 'Level $level';
  }

  @override
  String get chartDistancePerRide => 'Jarak per ride';

  @override
  String get chartWeeklyDistance => 'Jarak per minggu';

  @override
  String get chartAvgSpeed => 'Kecepatan rata-rata';

  @override
  String get chartTopSpeed => 'Top speed';

  @override
  String get chartRideDuration => 'Durasi ride';

  @override
  String get chartMovingVsStopped => 'Jalan vs berhenti';

  @override
  String get chartJamTime => 'Waktu kena macet';

  @override
  String get chartRidingScore => 'Skor berkendara';

  @override
  String get chartHardBraking => 'Rem mendadak';

  @override
  String get chartRapidAccel => 'Gas mendadak';

  @override
  String get chartOverspeed => 'Peringatan kecepatan per ride';

  @override
  String get chartMaxLean => 'Sudut rebah maks per ride';

  @override
  String get chartPeakG => 'g menikung maks per ride';

  @override
  String get chartElevationGain => 'Total tanjakan per ride';

  @override
  String get chartActivityCalendar => 'Hari riding';

  @override
  String get chartHourOfDay => 'Ride menurut jam';

  @override
  String get chartWeekday => 'Ride menurut hari';

  @override
  String get chartDistanceByBike => 'Jarak per motor';

  @override
  String get chartLongestRides => 'Ride terjauh';

  @override
  String get analyticsRange7d => '7H';

  @override
  String get analyticsRange30d => '30H';

  @override
  String get analyticsRange90d => '90H';

  @override
  String get analyticsRange1y => '1T';

  @override
  String get analyticsRangeAll => 'Semua';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Maks';

  @override
  String get analyticsAvg => 'Rata-rata';

  @override
  String get analyticsTotal => 'Total';

  @override
  String get analyticsTrend => 'vs sebelumnya';

  @override
  String get analyticsNoTrend => 'Belum ada data lama';

  @override
  String get analyticsInsight => 'Insight';

  @override
  String get analyticsData => 'Data';

  @override
  String get analyticsDownloadData => 'Unduh data';

  @override
  String get analyticsExportFailed => 'Data gagal diekspor';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Tanggal';

  @override
  String get analyticsColWeekOf => 'Pekan';

  @override
  String get analyticsColHour => 'Jam';

  @override
  String get analyticsColDay => 'Hari';

  @override
  String get analyticsColBike => 'Motor';

  @override
  String get analyticsColRides => 'Ride';

  @override
  String get analyticsColMoving => 'Jalan';

  @override
  String get analyticsColStopped => 'Berhenti';

  @override
  String get analyticsColLateral => 'Menikung';

  @override
  String get analyticsColAccel => 'Akselerasi';

  @override
  String get analyticsColBrake => 'Pengereman';

  @override
  String get analyticsColClimb => 'Tanjakan';

  @override
  String get analyticsColDescent => 'Turunan';

  @override
  String get analyticsUnitMin => 'mnt';

  @override
  String get analyticsUnitRides => 'ride';

  @override
  String get analyticsUnitEvents => 'kejadian';

  @override
  String get analyticsUnknownBike => 'Motor tidak dikenal';

  @override
  String get yearInReviewTitle => 'Kilas balik tahunan';

  @override
  String yearInReviewHeading(String year) {
    return 'Tahun $year saya di atas dua roda';
  }

  @override
  String get yearInReviewLongestRide => 'Ride terjauh';

  @override
  String get yearInReviewFavouriteBike => 'Motor favorit';

  @override
  String get yearInReviewShareFailed => 'Gambar gagal dibuat. Coba lagi.';

  @override
  String get yearInReviewLoadFailed => 'Ride kamu gagal dimuat.';

  @override
  String get yearInReviewRideTime => 'Waktu riding';

  @override
  String yearInReviewHours(String hours) {
    return '$hours jam';
  }

  @override
  String get yearInReviewBusiestMonth => 'Bulan tersibuk';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Catat ride kamu gratis dengan ThrottleIQ. Scan untuk membukanya di Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Tahun $year saya sejauh ini di atas dua roda';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs periode yang sama di $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Kilas balik $year kamu di atas dua roda sudah siap. Ketuk untuk lihat dan bagikan.';
  }

  @override
  String get yearStoryCoverSub => 'Rekap ride oleh ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratis di Google Play';

  @override
  String get yearStoryDistanceKicker => 'Jarak ditempuh';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× keliling Bumi';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% keliling Bumi';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'Dhaka ke Cox\'s Bazar, $times×';
  }

  @override
  String get yearStoryRidesKicker => 'Ride tahun ini';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Di $days hari berbeda',
      one: 'Di 1 hari',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Streak terpanjang: $days hari berturut-turut';
  }

  @override
  String get yearStoryTimeKicker => 'Jam di atas jok';

  @override
  String get yearStoryHoursUnit => 'jam';

  @override
  String yearStoryTimeDays(String days) {
    return 'Setara $days hari nonstop';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Rata-rata ride: $minutes mnt';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance ditempuh bulan itu';
  }

  @override
  String get yearStoryWeekdayKicker => 'Hari favorit buat riding';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% dari ride saya';
  }

  @override
  String get yearStoryClockKicker => 'Jam riding saya';

  @override
  String get yearStoryEarlyBird => 'Anak Subuh';

  @override
  String get yearStoryDaylight => 'Rider Siang Bolong';

  @override
  String get yearStorySunset => 'Pemburu Senja';

  @override
  String get yearStoryNightOwl => 'Anak Malam';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% ride saya mulai waktu subuh';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% ride saya di siang hari';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% ride saya mulai sekitar senja';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% ride saya mulai setelah gelap';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Pada $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Rute: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× rata-rata ride saya';
  }

  @override
  String get yearStoryClimbKicker => 'Meter tanjakan';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× Gunung Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% Gunung Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Rebah terdalam';

  @override
  String get yearStoryLeanNote => 'Perkiraan dari GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count dari $total ride saya';
  }

  @override
  String get yearStoryGrowthKicker => 'Naik level';

  @override
  String yearStoryGrowthMore(String year) {
    return 'kilometer lebih banyak dari $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'kilometer lebih banyak dari periode yang sama di $year';
  }

  @override
  String get yearStoryMute => 'Bisukan musik';

  @override
  String get yearStoryUnmute => 'Putar musik';

  @override
  String get yearStoryNext => 'Halaman berikutnya';

  @override
  String get yearStoryPrevious => 'Halaman sebelumnya';

  @override
  String get yearStoryReplay => 'Putar ulang';

  @override
  String get yearStoryChooseYear => 'Pilih tahun';

  @override
  String get yearStoryShareSlide => 'Bagikan ini';

  @override
  String get yearStoryVideoKicker => 'Satu lagi';

  @override
  String get yearStoryVideoTitle => 'Setahun riding kamu, dalam satu video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds detik dengan musik, ukurannya pas untuk Reels, Shorts, dan Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Buat video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Membuat videomu… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Jangan tutup layar ini.';

  @override
  String get yearStoryVideoShare => 'Bagikan video';

  @override
  String get yearStoryVideoSave => 'Simpan ke Foto';

  @override
  String get yearStoryVideoSaved => 'Video disimpan ke foto kamu.';

  @override
  String get yearStoryVideoFailed => 'Video gagal dibuat. Coba lagi.';

  @override
  String get analyticsTapForDetails => 'Ketuk grafik untuk detail';

  @override
  String get insightNotEnoughData => 'Ride di periode ini belum cukup.';

  @override
  String insightTrendUp(String percent) {
    return 'Naik $percent% dari periode sebelumnya.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'Turun $percent% dari periode sebelumnya.';
  }

  @override
  String get insightTrendFlat => 'Kurang lebih sama dengan periode sebelumnya.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Angka tertinggimu $value pada $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Kamu paling sering riding sekitar jam $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return 'Kamu paling sering riding hari $day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike menempuh $percent% dari total jarakmu.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Kamu sudah riding $current hari berturut-turut. Rekormu $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Streak riding terpanjangmu $longest hari.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Ride terjauhmu $value pada $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean dari $total ride sama sekali tanpa kejadian ini.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Kamu berhenti selama $percent% dari waktu riding.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Rebah terdalammu sekitar $value pada $date. Ini perkiraan dari GPS, jadi anggap sebagai gambaran saja.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ride',
    );
    return 'Total kamu menanjak $value dalam $_temp0.';
  }

  @override
  String get cropPhoto => 'Potong foto';

  @override
  String get free => 'Bebas';

  @override
  String get couldNotOpenThat => 'Foto itu gagal dibuka.';

  @override
  String get couldNotSaveCropped => 'Foto yang dipotong gagal disimpan.';

  @override
  String get done => 'Selesai';

  @override
  String get rotate => 'Putar';

  @override
  String get pleaseDescribeProblemBefore =>
      'Jelaskan dulu masalahnya sebelum mengirim.';

  @override
  String get couldNotSendReport => 'Laporan gagal dikirim. Coba lagi.';

  @override
  String get describeWhatHappenedUid =>
      'Ceritakan apa yang terjadi. UID dan versi aplikasimu otomatis disertakan.';

  @override
  String get eGMessagesWouldnt =>
      'mis. \"Pesan tidak terkirim — muncul error soal izin.\"';

  @override
  String get sending => 'Mengirim…';

  @override
  String get sendReport => 'Kirim Laporan';

  @override
  String get startCaps => 'START';

  @override
  String get finishCaps => 'FINISH';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Titik #$selectedPointIndex dari $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount titik GPS • Ketuk rute untuk cek titiknya';
  }

  @override
  String get saveRouteTitle => 'Simpan Rute';

  @override
  String get dragMapMovePin => 'Geser peta untuk pindahkan pin';

  @override
  String get noRouteRecorded => 'Tidak ada rute yang direkam';

  @override
  String get sortRecent => 'Terbaru';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tempat diimpor dari OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Kamu sedang offline. Cek koneksi internetmu lalu coba lagi.';

  @override
  String get errTimeout =>
      'Prosesnya terlalu lama. Cek koneksimu lalu coba lagi.';

  @override
  String get errNoPermission => 'Kamu tidak punya izin untuk melihat ini.';

  @override
  String get errNotFound => 'Tidak ditemukan — mungkin sudah dihapus.';

  @override
  String get errTooManyRequests =>
      'Database ThrottleIQ kelebihan beban karena terlalu banyak rider memakainya saat ini. Coba lagi nanti.';

  @override
  String get overQuotaBar =>
      'Database ThrottleIQ kelebihan beban karena terlalu banyak rider memakainya saat ini. Datamu aman di HP ini dan akan diunggah otomatis, biasanya dalam sehari.';

  @override
  String get errNotReady => 'Ini belum siap. Coba lagi beberapa menit lagi.';

  @override
  String get errLoadGeneric => 'Ada masalah saat memuat ini. Coba lagi.';

  @override
  String get errUnknown => 'Terjadi error yang tidak diketahui';

  @override
  String get authUserNotFound =>
      'Tidak ada akun dengan email ini. Daftar dulu.';

  @override
  String get authWrongPassword => 'Kata sandi salah. Coba lagi.';

  @override
  String get authInvalidEmail => 'Alamat email tidak valid.';

  @override
  String get authUserDisabled => 'Akun ini sudah dinonaktifkan.';

  @override
  String get authOperationNotAllowed => 'Masuk dengan email tidak diaktifkan.';

  @override
  String get authTooManyRequests =>
      'Terlalu banyak percobaan masuk. Coba lagi nanti.';

  @override
  String get authInvalidCredential => 'Email atau kata sandi tidak valid.';

  @override
  String get authEmailInUse => 'Sudah ada akun dengan email ini.';

  @override
  String get authWeakPassword =>
      'Kata sandi terlalu lemah. Pakai minimal 6 karakter.';

  @override
  String get authNetworkFailed => 'Error jaringan. Cek koneksi internetmu.';

  @override
  String get authAccountExistsDifferent =>
      'Sudah ada akun dengan email ini, tapi cara masuknya berbeda.';

  @override
  String get errNetworkFailed => 'Koneksi jaringan gagal. Cek internetmu.';

  @override
  String get errPermissionDenied => 'Izin ditolak. Cek pengaturan akunmu.';

  @override
  String get errGeneric => 'Ada yang salah. Coba lagi.';

  @override
  String get errLocationOff =>
      'Lokasi mati. Aktifkan GPS di pengaturan HP untuk memakai fitur ini.';

  @override
  String get errLocationPermission =>
      'Fitur ini butuh izin lokasi. Beri izin di Pengaturan → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Lokasimu tidak ditemukan. Pastikan GPS nyala lalu coba lagi.';

  @override
  String authGeneric(String error) {
    return 'Error autentikasi: $error';
  }

  @override
  String get placeCatFuel => 'SPBU';

  @override
  String get placeCatGarage => 'Bengkel';

  @override
  String get placeCatParts => 'Sparepart';

  @override
  String get placeCatAiCamera => 'Kamera AI';

  @override
  String get placeCatPolice => 'Polisi / Razia';

  @override
  String get placeCatRecreation => 'Nongkrong';

  @override
  String get greetLateNight1 => 'Riding tengah malam, nih?';

  @override
  String get greetLateNight2 => 'Jam segini jalanan punya kamu.';

  @override
  String get greetLateNight3 => 'Susah tidur? Bawa riding aja.';

  @override
  String greetLateNight4(String name) {
    return 'Jalanan kosong, $name.';
  }

  @override
  String get greetLateNight5 => 'Di luar sana cuma ada kamu.';

  @override
  String get greetEarlyMorning1 => 'Duluan sebelum macet.';

  @override
  String get greetEarlyMorning2 => 'Mesin dingin, jalanan lengang.';

  @override
  String get greetEarlyMorning3 => 'Riding pas sunrise emang beda.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Pagi banget, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'Paling pertama keluar.';

  @override
  String greetMorning1(String name) {
    return 'Pagi, $name.';
  }

  @override
  String get greetMorning2 => 'Tinggal tunggu kamu.';

  @override
  String get greetMorning3 => 'Ngopi dulu, baru nikung.';

  @override
  String get greetMorning4 => 'Tangki penuh, hari baru.';

  @override
  String greetMorning5(String name) {
    return 'Mau ke mana, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Siang, $name.';
  }

  @override
  String get greetAfternoon2 => 'Hari yang pas buat riding.';

  @override
  String get greetAfternoon3 => 'Cuaca cerah, jalanan memanggil.';

  @override
  String greetAfternoon4(String name) {
    return 'Pulang lewat jalan jauh, $name?';
  }

  @override
  String get greetAfternoon5 => 'Waktu yang pas buat kabur sebentar.';

  @override
  String greetEvening1(String name) {
    return 'Sore, $name.';
  }

  @override
  String get greetEvening2 => 'Golden hour. Gas.';

  @override
  String greetEvening3(String name) {
    return 'Kejar sunset, $name?';
  }

  @override
  String get greetEvening4 => 'Jam kerja beres. Pakai helm.';

  @override
  String get greetEvening5 => 'Cahaya terbaik hari ini.';

  @override
  String get greetNight1 => 'Rider malam.';

  @override
  String get greetNight2 => 'Sekali lagi sebelum tidur?';

  @override
  String greetNight3(String name) {
    return 'Jalanan sepi, $name.';
  }

  @override
  String get greetNight4 => 'Udara adem, jalur kosong.';

  @override
  String greetNight5(String name) {
    return 'Nyalakan lampu, $name.';
  }

  @override
  String get greetingNameFallback => 'rider';

  @override
  String get quote0Setup => 'Riding kamu,';

  @override
  String get quote0Payoff => 'lebih cerdas.';

  @override
  String get quote1Setup => 'Dua roda,';

  @override
  String get quote1Payoff => 'satu detak jantung.';

  @override
  String get quote2Setup => 'Tiap ride,';

  @override
  String get quote2Payoff => 'cerita yang layak dicatat.';

  @override
  String get quote3Setup => 'Percaya gasnya,';

  @override
  String get quote3Payoff => 'hormati jalannya.';

  @override
  String get quote4Setup => 'Jalan di depan';

  @override
  String get quote4Payoff => 'sudah cukup jadi rencana.';

  @override
  String get quote5Setup => 'Susul angin,';

  @override
  String get quote5Payoff => 'kuasai jalan.';

  @override
  String get quote6Setup => 'Halus itu cepat.';

  @override
  String get quote6Payoff => 'Cepat itu halus.';

  @override
  String get quote7Setup => 'Ada jalan';

  @override
  String get quote7Payoff => 'yang tak terlupakan.';

  @override
  String get quote8Setup => 'Kejar cakrawala,';

  @override
  String get quote8Payoff => 'bukan redline.';

  @override
  String get quote9Setup => 'Kilometer yang bikin';

  @override
  String get quote9Payoff => 'motor ini jadi milikmu.';

  @override
  String get quote10Setup => 'Tiap oper gigi';

  @override
  String get quote10Payoff => 'adalah keputusan.';

  @override
  String get quote11Setup => 'Riding jauh.';

  @override
  String get quote11Payoff => 'Riding cerdas.';

  @override
  String get quote12Setup => 'Ride terbaik';

  @override
  String get quote12Payoff => 'dimulai tanpa rencana.';

  @override
  String get quote13Setup => 'Dua roda,';

  @override
  String get quote13Payoff => 'jalan tanpa batas.';

  @override
  String get quote14Setup => 'Melaju adalah';

  @override
  String get quote14Payoff => 'sebuah kebebasan.';

  @override
  String get quote15Setup => 'Baca jalannya';

  @override
  String get quote15Payoff => 'sebelum jalan membacamu.';

  @override
  String get noRatingsYet => 'Belum ada rating';

  @override
  String get statusOverdue => 'Terlewat';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Dugaan kecelakaan';

  @override
  String scoreValue(int score) {
    return 'Skor $score';
  }

  @override
  String get activePill => 'Aktif';

  @override
  String get captionLabel => 'Caption';

  @override
  String get commentsLabel => 'Komentar';

  @override
  String get ridersLabel => 'Rider';

  @override
  String get rankNewRider => 'Rider Baru';

  @override
  String get rankWeekendRider => 'Rider Akhir Pekan';

  @override
  String get rankSteadyCruiser => 'Cruiser Santai';

  @override
  String get rankRoadRegular => 'Langganan Jalanan';

  @override
  String get rankSeasonedRider => 'Rider Berpengalaman';

  @override
  String get rankRoadMaster => 'Master Jalanan';

  @override
  String get tiersLabel => 'Tingkat';

  @override
  String get rankVeteran => 'Veteran';

  @override
  String get badgeFamFirstName => 'Ride pertama';

  @override
  String get badgeFamFirstAbout =>
      'Awal mula setiap rider — ride pertama yang kamu rekam.';

  @override
  String get badgeFamFirstReq => 'Rekam ride pertamamu.';

  @override
  String get badgeRungFirstRide => 'Ride pertama';

  @override
  String get badgeFamRidesName => 'Ride';

  @override
  String get badgeFamRidesAbout =>
      'Berapa banyak ride yang sudah kamu rekam, sepanjang waktu.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Rekam $n ride.';
  }

  @override
  String get badgeRungRides10 => '10 ride';

  @override
  String get badgeRungRides25 => '25 ride';

  @override
  String get badgeRungRides50 => '50 ride';

  @override
  String get badgeRungRides100 => '100 ride';

  @override
  String get badgeRungRides250 => '250 ride';

  @override
  String get badgeFamDistanceName => 'Jarak';

  @override
  String get badgeFamDistanceAbout =>
      'Total jarak dari semua ride yang kamu rekam.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Tempuh total $n km.';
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
  String get badgeFamLongRideName => 'Ride terjauh';

  @override
  String get badgeFamLongRideAbout =>
      'Jarak satu ride terjauh yang pernah kamu rekam.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Tempuh $n km dalam satu ride.';
  }

  @override
  String get badgeRungLongRide50 => 'Jalan seharian';

  @override
  String get badgeRungLongRide100 => 'Tembus 100';

  @override
  String get badgeRungLongRide200 => 'Tukang jarak jauh';

  @override
  String get badgeRungLongRide400 => 'Anak touring';

  @override
  String get badgeRungLongRide800 => 'Rider baja';

  @override
  String get badgeFamSaddleTimeName => 'Waktu di jok';

  @override
  String get badgeFamSaddleTimeAbout =>
      'Durasi satu ride terlama yang pernah kamu rekam.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Riding $n jam tanpa mengakhiri rekaman.';
  }

  @override
  String get badgeRungSaddle1h => 'Satu jam';

  @override
  String get badgeRungSaddle2h => 'Dua jam';

  @override
  String get badgeRungSaddle4h => 'Empat jam';

  @override
  String get badgeRungSaddle8h => 'Delapan jam';

  @override
  String get badgeFamNightName => 'Rider malam';

  @override
  String get badgeFamNightAbout =>
      'Ride yang berangkat setelah jam 9 malam atau sebelum jam 4 pagi.';

  @override
  String badgeFamNightReq(String n) {
    return 'Mulai $n ride antara jam 9 malam dan jam 4 pagi.';
  }

  @override
  String get badgeRungNight1 => 'Setelah gelap';

  @override
  String get badgeRungNight5 => 'Anak malam';

  @override
  String get badgeRungNight25 => 'Teman bulan';

  @override
  String get badgeRungNight50 => 'Penghuni malam';

  @override
  String get badgeFamEarlyName => 'Anak subuh';

  @override
  String get badgeFamEarlyAbout =>
      'Ride yang berangkat antara jam 4 dan jam 7 pagi.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Mulai $n ride antara jam 4 dan jam 7 pagi.';
  }

  @override
  String get badgeRungEarly1 => 'Kejar sunrise';

  @override
  String get badgeRungEarly5 => 'Anak subuh';

  @override
  String get badgeRungEarly25 => 'Patroli fajar';

  @override
  String get badgeFamStreakName => 'Streak';

  @override
  String get badgeFamStreakAbout =>
      'Rangkaian hari berturut-turut terpanjang dengan ride yang direkam.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Riding $n hari berturut-turut.';
  }

  @override
  String get badgeRungStreak3 => 'Streak 3 hari';

  @override
  String get badgeRungStreak7 => 'Streak 7 hari';

  @override
  String get badgeRungStreak14 => 'Streak 14 hari';

  @override
  String get badgeRungStreak30 => 'Streak 30 hari';

  @override
  String get badgeFamSmoothName => 'Kehalusan';

  @override
  String get badgeFamSmoothAbout =>
      'Rata-rata skor berkendaramu — makin sedikit rem mendadak, gas mendadak, dan sentakan, makin tinggi skornya.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Rata-rata $n poin dari minimal 5 ride.';
  }

  @override
  String get badgeRungSmooth80 => 'Tangan stabil';

  @override
  String get badgeRungSmoothOperator => 'Smooth operator';

  @override
  String get badgeRungSmooth95 => 'Sehalus sutra';

  @override
  String get badgeRungSmooth98 => 'Mengalir';

  @override
  String get badgeUnitRides => 'ride';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'jam';

  @override
  String get badgeUnitDays => 'hari';

  @override
  String get badgeUnitPts => 'poin';

  @override
  String get badgeTierBronze => 'Perunggu';

  @override
  String get badgeTierSilver => 'Perak';

  @override
  String get badgeTierGold => 'Emas';

  @override
  String get badgeTierPlatinum => 'Platinum';

  @override
  String get badgeTierDiamond => 'Berlian';

  @override
  String get turnStart => 'Mulai';

  @override
  String get turnSlightLeft => 'Serong kiri';

  @override
  String get turnLeft => 'Belok kiri';

  @override
  String get turnSharpLeft => 'Belok kiri tajam';

  @override
  String get turnSlightRight => 'Serong kanan';

  @override
  String get turnRight => 'Belok kanan';

  @override
  String get turnSharpRight => 'Belok kanan tajam';

  @override
  String get turnUTurn => 'Putar balik';

  @override
  String get turnStraight => 'Lurus terus';

  @override
  String get turnArrive => 'Kamu sudah sampai';

  @override
  String get compassNorth => 'utara';

  @override
  String get compassNorthEast => 'timur laut';

  @override
  String get compassEast => 'timur';

  @override
  String get compassSouthEast => 'tenggara';

  @override
  String get compassSouth => 'selatan';

  @override
  String get compassSouthWest => 'barat daya';

  @override
  String get compassWest => 'barat';

  @override
  String get compassNorthWest => 'barat laut';

  @override
  String turnHead(String direction) {
    return 'Ke arah $direction';
  }

  @override
  String get notifChannelCrash => 'Peringatan kecelakaan';

  @override
  String get notifChannelCrashDesc =>
      'Muncul saat ThrottleIQ menduga kamu mungkin kecelakaan. Jangan dimatikan.';

  @override
  String get notifChannelRides => 'Konfirmasi ride';

  @override
  String get notifChannelRidesDesc =>
      'Menanyakan motor mana yang dipakai di ride yang terdeteksi otomatis.';

  @override
  String get notifChannelDigest => 'Ringkasan mingguan';

  @override
  String get notifChannelDigestDesc => 'Ringkasan riding mingguanmu.';

  @override
  String get notifCrashTitle => 'Kecelakaan terdeteksi';

  @override
  String notifCrashBody(int seconds) {
    return 'Ketuk \"Saya aman\" dalam $seconds dtk kalau kamu tidak apa-apa. ThrottleIQ tidak menghubungi siapa pun untukmu.';
  }

  @override
  String get notifImOk => 'Saya aman';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Ride terdeteksi — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'Kami catat di $bike. Ketuk untuk konfirmasi atau ganti.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Rekaman berhenti';

  @override
  String get notifRecordingStoppedBody =>
      'HP kamu menghentikan ThrottleIQ di tengah ride. Ketuk untuk melanjutkan ride.';

  @override
  String get notifForgottenRideTitle => 'Masih riding?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Motormu tidak bergerak sejak $time. Buka ThrottleIQ untuk mengakhiri ride di waktu itu.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Ride kamu sudah lama tidak bergerak, jadi rekaman dijeda. Buka ThrottleIQ untuk menyelesaikannya.';

  @override
  String get notifConfirm => 'Konfirmasi';

  @override
  String get notifDigestTitle => 'Hari ini di jalan';

  @override
  String get notifDigestTap => 'Ketuk untuk melihat harimu.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides ride',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count perlu konfirmasi motor',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Bagikan statistik penggunaan anonim';

  @override
  String get shareUsageStatsDesc =>
      'Layar mana yang dipakai dan beberapa langkah penting, seperti memulai ride. Lokasi, ride, pesan, dan namamu tidak pernah ikut dibagikan — dan tanpa iklan.';

  @override
  String get safeQrPrintAction => 'Cetak stiker';

  @override
  String get safeQrStickerTitle => 'INFO MEDIS DARURAT';

  @override
  String get safeQrStickerCaption =>
      'Scan pakai kamera HP apa saja. Bisa offline.';

  @override
  String get safeQrPrintFailed => 'Dialog cetak gagal dibuka.';

  @override
  String get feedSortHot => 'Hot';

  @override
  String get joinRideBadCode => 'Tidak ada ride dengan kode itu.';

  @override
  String get joinRideAlreadyEnded => 'Ride ini sudah berakhir.';

  @override
  String get joinRideFull => 'Ride ini sudah penuh.';

  @override
  String get joinRideRemoved => 'Pembuat ride mengeluarkanmu dari ride ini.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Kamu hanya bisa riding dengan $max teman sekaligus.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Pilih minimal 1 rider untuk riding bareng.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Pilih minimal $min rider — kurang $short lagi.';
  }

  @override
  String get usernameRuleError =>
      'Username harus 3-20 karakter: huruf, angka, atau garis bawah.';

  @override
  String get groupRideTalkButton => 'Ngobrol grup';

  @override
  String get groupRideLiveBannerTitle => 'Kamu lagi di riding bareng yang live';

  @override
  String get groupRideLiveBannerAction => 'Buka push-to-talk';

  @override
  String get groupRideRideStats => 'Statistik ride';

  @override
  String get maintSettingsTitle => 'Pengaturan perawatan';

  @override
  String get maintCustomizeChecks => 'Atur cek';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Pilih yang dipantau dan seberapa sering';

  @override
  String get maintSyncOdometer => 'Sinkronkan odometer';

  @override
  String get maintSyncOdometerSubtitle =>
      'Samakan aplikasi dengan angka asli di motormu';

  @override
  String get maintResetLogSubtitle =>
      'Tandai beberapa item sudah diservis sekaligus';

  @override
  String get maintDistanceUnits => 'Satuan jarak';

  @override
  String get currencyTitle => 'Mata uang';

  @override
  String get currencyHint =>
      'Hanya simbolnya yang berubah. Jumlahnya tidak dikonversi.';

  @override
  String get maintRunningCosts => 'Biaya operasional';

  @override
  String get maintRunningCostsEmpty =>
      'Isi harga bensin, konsumsi BBM, dan biaya servis untuk melihat biaya tiap ride';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost per $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Harga per liter';

  @override
  String get maintFuelPricePerGallon => 'Harga per galon';

  @override
  String get maintAverageMileage => 'Rata-rata konsumsi BBM';

  @override
  String get maintServiceCosts => 'Biaya servis';

  @override
  String get maintServiceCostsHint =>
      'Ketuk item untuk mengisi biaya umumnya. Begitu kamu mencatat servis dengan biaya, rata-ratanya yang dipakai.';

  @override
  String get maintTypicalCost => 'Biaya umum per servis';

  @override
  String get maintTypicalCostHelper =>
      'Dipakai untuk memperkirakan biaya ride sampai kamu mencatat biaya aslinya.';

  @override
  String maintCostFromHistory(String cost) {
    return 'rata-rata $cost tercatat';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'umumnya $cost';
  }

  @override
  String get maintCostNotSet => 'Biaya belum diisi';

  @override
  String get rideCostTitle => 'Biaya ride';

  @override
  String get rideCostHint =>
      'Isi harga bensin, konsumsi BBM, dan biaya servis untuk melihat berapa biaya ride ini.';

  @override
  String get rideCostSetUp => 'Atur';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Perkiraan · $distance km dengan $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Perkiraan · $distance mi dengan $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Bensin $change dibanding riding biasanya (macet & kecepatan ride ini)';
  }

  @override
  String get partOrderButton => 'Pesan';

  @override
  String partOrderTitle(String part) {
    return 'Pesan $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Fitur ini masih diuji coba. Tidak ada pesanan sungguhan dan tidak ada biaya yang ditagih.';

  @override
  String get partOrderCod => 'Bayar di tempat (COD)';

  @override
  String get partOrderName => 'Nama kamu';

  @override
  String get partOrderPhone => 'Nomor HP';

  @override
  String get partOrderAddress => 'Alamat pengiriman';

  @override
  String get partOrderQuantity => 'Jumlah';

  @override
  String get partOrderRequired => 'Wajib diisi';

  @override
  String get partOrderPlace => 'Buat pesanan demo';

  @override
  String get partOrderPlacedTitle => 'Pesanan demo dicatat';

  @override
  String get partOrderPlacedBody =>
      'Fitur ini masih diuji coba. Tidak ada pesanan yang dibuat dan tidak ada biaya yang ditagih.';

  @override
  String get noOtherRidersYet => 'Belum ada rider lain untuk ditampilkan.';

  @override
  String get loadMore => 'Muat lagi';

  @override
  String get loadOlderMessages => 'Muat pesan lama';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes mnt riding';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tidak kamu rekam',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Hari ini';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ride',
      zero: 'Belum ada ride',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes mnt riding · $jamMinutes mnt berhenti karena macet';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Termasuk $count ride yang tidak kamu rekam',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'Ride yang terdeteksi ada di daftar Ride';

  @override
  String get autoDetectedBadge => 'Terdeteksi otomatis';

  @override
  String get autoDetectedReportHint =>
      'Ride terdeteksi otomatis. Ketuk untuk melaporkan masalahnya.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Rem mendadak $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Jalan berdebu atau basah · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Stop-and-go $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Disesuaikan dengan riding kamu: tiap $km';
  }

  @override
  String get addCustomCheck => 'Tambah cek sendiri';

  @override
  String get advanceWarning => 'Peringatan awal';

  @override
  String get advanceWarningHelper =>
      'Kapan \"sebentar lagi\" mulai muncul. Kosongkan untuk pakai bawaan.';

  @override
  String get allGoodNothingDue => 'Aman, belum perlu servis';

  @override
  String allGoodUntil(String date) {
    return 'Aman sampai ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'di $km';
  }

  @override
  String get bundleBrakeService => 'Servis rem';

  @override
  String get bundleChainCare => 'Perawatan rantai';

  @override
  String get bundleGeneralService => 'Servis umum';

  @override
  String get bundleOilChange => 'Ganti oli';

  @override
  String get checkNotTracked =>
      'Tidak dipantau. Nyalakan di Atur cek untuk dapat pengingat.';

  @override
  String comingUpNextDays(int days) {
    return 'Sebentar lagi · $days hari ke depan';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'per $unit, semua termasuk';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Pertama $first → terbaru $latest · rata-rata $avg';
  }

  @override
  String get countingFromBaseline => 'Dihitung dari: ';

  @override
  String get customCheckName => 'Nama cek';

  @override
  String get customChecksSection => 'Cek buatanmu';

  @override
  String daysShort(int days) {
    return '$days hr';
  }

  @override
  String get daysUnit => 'hari';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Ini menghapus semua $count item yang dicatat di kunjungan ini, di sini dan di cloud.',
      one: 'Ini menghapus item yang dicatat, di sini dan di cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Hapus kunjungan?';

  @override
  String get doneIt => 'Sudah';

  @override
  String dueInDays(int days) {
    return '~$days hari lagi';
  }

  @override
  String get dueOverdue => 'terlewat';

  @override
  String get dueToday => 'hari ini';

  @override
  String get dueTomorrow => 'besok';

  @override
  String get editInterval => 'Edit interval';

  @override
  String get editVisitTitle => 'Edit kunjungan';

  @override
  String everyNDays(int days) {
    return 'tiap $days hari';
  }

  @override
  String get exportFailed => 'Catatan servis gagal dibuat. Coba lagi.';

  @override
  String get exportNothingYet =>
      'Catat servis dulu. Belum ada yang bisa diekspor.';

  @override
  String get exportServiceRecord => 'Ekspor catatan servis';

  @override
  String get exportServiceRecordSubtitle =>
      'PDF semua kunjungan dan nota, buat pembeli atau mekanikmu';

  @override
  String freeServiceN(int n) {
    return 'Servis gratis #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count servis gratis dalam garansi:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galeri';

  @override
  String groupAllGood(int count) {
    return 'Aman · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Sebentar lagi · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Perlu perhatian · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Cek yang ini · $count';
  }

  @override
  String get intervalDaysLabel => 'Atau tiap (hari)';

  @override
  String get intervalNeedKmOrDays => 'Isi jarak, jumlah hari, atau keduanya';

  @override
  String get intervalSection => 'Interval';

  @override
  String get intervalSourceTemplate => 'Dari jadwal motormu';

  @override
  String get intervalSourceUser => 'Diatur olehmu';

  @override
  String get intervalWhicheverFirst =>
      'Servis saat salah satu tercapai lebih dulu.';

  @override
  String get itemHistory => 'Riwayat';

  @override
  String lastServiceLine(String details) {
    return 'Terakhir: $details';
  }

  @override
  String get lastServicedLabel => 'Terakhir: ';

  @override
  String limitsByDate(String date) {
    return 'paling lambat $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km atau $date, mana yang lebih dulu';
  }

  @override
  String get logItNow => 'Catat sekarang';

  @override
  String get logVisitTitle => 'Catat kunjungan';

  @override
  String get maintAdaptSubtitle =>
      'Perpendek interval untuk macet stop-and-go, rem mendadak, dan jalan rusak';

  @override
  String get maintAdaptTitle => 'Ikuti gaya riding saya';

  @override
  String maintAlertDueSoon(String item) {
    return '$item sebentar lagi perlu diservis';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item sudah lewat jadwal';
  }

  @override
  String get maintDueToday => 'Jadwalnya hari ini';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari lagi',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km lagi';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km atau $days hari lagi, mana yang lebih dulu';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Jadwalnya $days hari lalu',
      one: 'Jadwalnya kemarin',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'Lewat $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Kasih tahu saat ada jadwal servis, dan sebelum surat-surat habis masa berlakunya';

  @override
  String get maintRemindersTitle => 'Pengingat perawatan';

  @override
  String get maintScheduleNotSet =>
      'Belum diatur. Ketuk untuk memilih jadwal motormu';

  @override
  String get maintScheduleTitle => 'Jadwal & kondisi riding';

  @override
  String get maintUnknownStatus =>
      'Belum diketahui. Isi kapan terakhir dikerjakan';

  @override
  String get markFixed => 'Beres';

  @override
  String get moneyTitle => 'Biaya operasional';

  @override
  String nextDueLine(String item, String when) {
    return 'Berikutnya: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Berikutnya: $item';
  }

  @override
  String get notSure => 'Tidak yakin';

  @override
  String get notifChannelMaintenance => 'Perawatan';

  @override
  String get notifChannelMaintenanceDesc =>
      'Pengingat servis dan masa berlaku surat-surat';

  @override
  String get odometerAtThatTime => 'Odometer waktu itu';

  @override
  String get oilBrandLabel => 'Oli yang dipakai';

  @override
  String get oilDetails => 'Oli mesin';

  @override
  String get oilGradeFull => 'Full synthetic';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Ganti sekitar tiap $km $unit atau $days hari';
  }

  @override
  String get oilGradeMineral => 'Mineral';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Ganti oli berikutnya diatur ke $km $unit atau $days hari';
  }

  @override
  String get oilGradeSemi => 'Semi synthetic';

  @override
  String get oneOffJob => 'Pekerjaan lain (sekali saja)';

  @override
  String get orJoiner => ' atau ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc sudah habis masa berlakunya';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc habis dalam $days hari';
  }

  @override
  String get paperworkDrivingLicence => 'SIM';

  @override
  String get paperworkEmpty =>
      'Tambahkan pajak kendaraan, asuransi, dan surat lain supaya diingatkan sebelum masa berlakunya habis.';

  @override
  String get paperworkEmptyAbroad =>
      'Tambahkan pajak kendaraan, asuransi, dan surat lain supaya diingatkan sebelum masa berlakunya habis.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Habis pada $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Habis $date · $days hari lagi';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Habis $date';
  }

  @override
  String get paperworkFitness => 'Surat laik jalan';

  @override
  String get paperworkInspection => 'Surat laik jalan';

  @override
  String get paperworkInsurance => 'Asuransi';

  @override
  String get paperworkPickExpiry => 'Pilih tanggal habis berlaku';

  @override
  String get paperworkRegistration => 'STNK';

  @override
  String get paperworkRoadTax => 'Pajak kendaraan';

  @override
  String get paperworkTaxToken => 'Pajak kendaraan';

  @override
  String get paperworkTitle => 'Surat-surat';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Servis $maint + bensin $fuel';
  }

  @override
  String get pickDateOptional => 'Tanggal (opsional)';

  @override
  String get precheckAllGood => 'Semua aman';

  @override
  String get precheckChain => 'Rantai';

  @override
  String get precheckChainHint =>
      'Kendur sekitar 2–3 cm, terlumasi, tidak ada yang seret';

  @override
  String get precheckControls => 'Kontrol';

  @override
  String get precheckControlsHint =>
      'Rem, kopling, gas, dan kabel bekerja lancar';

  @override
  String get precheckInstructions =>
      'Keliling motor dan ketuk yang tidak beres. Sekitar 30 detik.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Ditandai di cek cepat · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Terakhir dicek $days hari lalu',
      one: 'Terakhir dicek kemarin',
      zero: 'Dicek hari ini',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Lampu';

  @override
  String get precheckLightsHint =>
      'Lampu depan, belakang, lampu rem, sein, klakson';

  @override
  String get precheckNeedsWork => 'Perlu perhatian';

  @override
  String get precheckNever => 'Keliling motor 30 detik, seminggu sekali';

  @override
  String get precheckOil => 'Oli & cairan';

  @override
  String get precheckOilHint =>
      'Level oli di kaca intip, tidak bocor, minyak rem di atas MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Simpan $count masalah',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Standar';

  @override
  String get precheckStandsHint => 'Standar samping dan tengah balik sendiri';

  @override
  String get precheckTires => 'Ban & roda';

  @override
  String get precheckTiresHint =>
      'Tekanan angin, kembang ban, tidak sobek atau benjol';

  @override
  String get precheckTitle => 'Cek cepat';

  @override
  String projectedDue(String date, String when) {
    return 'Perkiraan: $date ($when)';
  }

  @override
  String get quickPicks => 'Pilihan cepat';

  @override
  String get receiptLabel => 'Nota';

  @override
  String get receiptPickFailed => 'Foto itu gagal ditambahkan.';

  @override
  String get remindMeLater => 'Ingatkan nanti';

  @override
  String get removeCheck => 'Hapus cek';

  @override
  String get ridingProfileNormal => 'Kebanyakan jalan aspal';

  @override
  String get ridingProfileNormalHelper =>
      'Riding di kota dan antarkota dengan jalan yang lumayan bagus.';

  @override
  String get ridingProfileSevere => 'Jalan berdebu, basah, atau rusak';

  @override
  String get ridingProfileSevereHelper =>
      'Debu proyek, jalan tergenang, jalan kampung yang kasar. Filter udara dan rantai lebih cepat waktunya diservis.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari lagi',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km lagi';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km atau $days hari lagi';
  }

  @override
  String rowOverBy(String km) {
    return 'Lewat $km';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Lewat $days hari',
      zero: 'Jadwalnya hari ini',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Simpan kunjungan · $count item';
  }

  @override
  String get scheduleApproximate => 'Perkiraan';

  @override
  String get scheduleVerified => 'Dari buku manual';

  @override
  String get serviceRecordColCost => 'Biaya';

  @override
  String get serviceRecordColDate => 'Tanggal';

  @override
  String get serviceRecordColOdometer => 'Odometer';

  @override
  String get serviceRecordColShop => 'Bengkel';

  @override
  String get serviceRecordColWork => 'Pekerjaan';

  @override
  String get serviceRecordFooter =>
      'Dibuat dengan ThrottleIQ dari catatan pemilik sendiri';

  @override
  String serviceRecordGenerated(String date) {
    return 'Dibuat pada $date';
  }

  @override
  String get serviceRecordTitle => 'Catatan servis';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kunjungan',
    );
    return '$_temp0 · total $total';
  }

  @override
  String get serviceVisit => 'Kunjungan servis';

  @override
  String get setLastDone => 'Isi servis terakhir';

  @override
  String get setLastDoneHelper =>
      'Kira-kira saja cukup. Ini cuma titik awal hitungan.';

  @override
  String setLastDoneTitle(String item) {
    return 'Kapan terakhir $item dikerjakan?';
  }

  @override
  String get setupCardBody =>
      'Pilih jadwal motormu dan isi kapan terakhir ganti oli, supaya semua tanggal servis dihitung dari data motormu.';

  @override
  String get setupCardTitle => 'Atur perawatan';

  @override
  String get setupLastOilQuestion => 'Kapan terakhir ganti oli?';

  @override
  String get setupOilLabel => 'Oli mesin';

  @override
  String get setupOilUnknown => 'Saya tidak tahu';

  @override
  String get setupOthersSame => 'Yang lain juga dikerjakan di servis itu';

  @override
  String get setupResetIntervals => 'Pakai interval jadwal ini untuk semua cek';

  @override
  String get setupResetIntervalsHelper =>
      'Mengganti interval yang sudah kamu edit. Kalau mati, editanmu tetap dipakai.';

  @override
  String get setupRoadsLabel => 'Kondisi jalan';

  @override
  String get setupSave => 'Simpan dan tampilkan perawatan saya';

  @override
  String get setupScheduleLabel => 'Jadwal servis';

  @override
  String get setupTelemetryNote =>
      'Macet dan pengereman diukur dari ride kamu. Kamu bisa mematikannya di pengaturan.';

  @override
  String get setupTitle => 'Pengaturan awal perawatan';

  @override
  String get shopKindAuthorized => 'Bengkel resmi';

  @override
  String get shopKindLocal => 'Bengkel umum';

  @override
  String get shopKindSelf => 'Kerjakan sendiri';

  @override
  String get shopNameHint => 'mis. Bengkel Jaya Motor, AHASS terdekat';

  @override
  String get shopNameLabel => 'Di mana';

  @override
  String get showAllItems => 'Tampilkan semua item';

  @override
  String showMoreVisits(int count) {
    return 'Tampilkan $count lagi';
  }

  @override
  String get showTrackedOnly => 'Hanya yang dipantau';

  @override
  String snoozedFor(int days) {
    return 'Oke, muncul lagi dalam $days hari.';
  }

  @override
  String get spendOil => 'Oli mesin & filter';

  @override
  String get spendParts => 'Sparepart & pekerjaan lain';

  @override
  String get spendVisits => 'Servis (tidak dirinci)';

  @override
  String get spentLast12Months => 'pengeluaran 12 bulan terakhir';

  @override
  String get statusUnknown => 'Belum diketahui';

  @override
  String get today => 'Hari ini';

  @override
  String get undo => 'Urungkan';

  @override
  String get upNext => 'Berikutnya';

  @override
  String get visitDetails => 'Detail kunjungan';

  @override
  String get visitPickSomething => 'Centang minimal satu yang dikerjakan.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item dicatat',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Total tagihan (opsional)';

  @override
  String get visitUpdated => 'Kunjungan diperbarui';

  @override
  String get warnDaysBefore => 'Berapa hari sebelum';

  @override
  String warnKmBefore(String unit) {
    return 'Berapa $unit sebelum';
  }

  @override
  String get whatWasDone => 'Yang dikerjakan';

  @override
  String get odometerPhotoHelper => 'Ketik angka yang terlihat di fotomu.';

  @override
  String get forumPulse => 'Terkini';

  @override
  String get forumHubs => 'Hub';

  @override
  String get pulseFilterAll => 'Semua';

  @override
  String get pulseFilterMyBikes => 'Motor saya';

  @override
  String get pulseFilterHelp => 'Bantuan & solusi';

  @override
  String get pulseFilterDiy => 'Panduan DIY';

  @override
  String get pulseFilterMostVoted => 'Vote terbanyak';

  @override
  String get pulseFilterSaved => 'Tersimpan';

  @override
  String get pulseEmptyTitle => 'Paddock kamu masih sepi';

  @override
  String get pulseEmptyBody =>
      'Ikuti beberapa hub atau tambahkan motormu di Garasi, dan diskusi terbarunya muncul di sini.';

  @override
  String get pulseExploreHubs => 'Jelajahi hub';

  @override
  String get pulseNoPostsYet => 'Belum ada diskusi di hub kamu. Mulai duluan!';

  @override
  String get pulseNoMatches =>
      'Belum ada postingan yang cocok dengan filter ini.';

  @override
  String get pulseNoSaved =>
      'Ketuk ikon bookmark di postingan mana pun untuk menyimpannya di sini.';

  @override
  String get savePost => 'Simpan postingan';

  @override
  String get unsavePost => 'Hapus dari tersimpan';

  @override
  String get searchForumsHint => 'Cari forum, merek, rider';

  @override
  String get startDiscussion => 'Mulai diskusi';

  @override
  String get createRiderClub => 'Buat klub';

  @override
  String get yourGarageHubs => 'Garasi kamu';

  @override
  String get garageHubEmpty =>
      'Tambahkan motormu di Garasi untuk membuka diskusi masalah dan setting khusus pemilik.';

  @override
  String get openGarage => 'Buka Garasi';

  @override
  String get askOwners => 'Tanya pemilik';

  @override
  String get browseModelBoard => 'Lihat board';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count thread',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Paddock merek';

  @override
  String get openPaddock => 'Buka paddock';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rider',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Board topik';

  @override
  String get communityClubs => 'Klub rider';

  @override
  String get clubMaintainerBadge => 'Pengelola';

  @override
  String get boardWrenchBench => 'Meja Kunci Pas';

  @override
  String get boardWrenchBenchBlurb => 'Perawatan, servis, perbaikan DIY';

  @override
  String get boardSparkPlug => 'Pojok Busi';

  @override
  String get boardSparkPlugBlurb => 'Kelistrikan, aki, setting ECU';

  @override
  String get boardApexLab => 'Lab Apex';

  @override
  String get boardApexLabBlurb => 'Skill riding, track day, menikung';

  @override
  String get boardTwoStroke => 'Asap 2-Tak';

  @override
  String get boardTwoStrokeBlurb => '2-tak klasik, karburator, oli samping';

  @override
  String get boardEngineRebuild => 'Turun Mesin';

  @override
  String get boardEngineRebuildBlurb => 'Blok atas, blok bawah, bubut';

  @override
  String get boardOilReviews => 'Review Oli';

  @override
  String get boardOilReviewsBlurb => 'Oli mesin, jenis, interval ganti';

  @override
  String get boardDirtTrails => 'Tanah & Trail';

  @override
  String get boardDirtTrailsBlurb => 'Motor off-road dan main trail';

  @override
  String get boardMileageLab => 'Lab Irit';

  @override
  String get boardMileageLabBlurb => 'Tips irit BBM dan angka aslinya';

  @override
  String openBrandForumNamed(String brand) {
    return 'Buka forum merek \"$brand\"';
  }

  @override
  String get forumPostTypeLabel => 'Jenis postingan';

  @override
  String get forumPostTypeTroubleshoot => 'Cari solusi';

  @override
  String get forumPostTypeDiyGuide => 'Panduan DIY';

  @override
  String get forumPostTypeGearReview => 'Review gear';

  @override
  String get forumPostTypeGeneral => 'Umum';

  @override
  String get forumTagSolved => 'Solved';

  @override
  String get forumTagHelpNeeded => 'Butuh bantuan';

  @override
  String get forumTagGuide => 'Panduan';

  @override
  String get forumTagGear => 'Gear';

  @override
  String get forumAttachMyBike => 'Tampilkan motor saya di postingan ini';

  @override
  String get forumNoBikeToAttach =>
      'Tambahkan motor di Garasi supaya tampil di postinganmu.';

  @override
  String get forumAttachmentRide => 'Ringkasan ride';

  @override
  String get forumAttachmentMaintenance => 'Catatan perawatan';

  @override
  String get forumRemoveAttachment => 'Hapus lampiran';

  @override
  String attachmentSharedFrom(String name) {
    return 'Dibagikan dari catatan $name sendiri.';
  }

  @override
  String get forumAcceptedSolution => 'Solusi diterima';

  @override
  String get forumAcceptSolution => 'Terima sebagai solusi';

  @override
  String get forumUnacceptSolution => 'Batalkan sebagai solusi';

  @override
  String get forumMarkSolved => 'Tandai solved';

  @override
  String get forumReopen => 'Buka lagi';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Solusi gagal diperbarui: $e';
  }

  @override
  String get shareToForum => 'Bagikan ke forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Ride pada $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Tambah foto ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count postingan',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Foto gagal diunggah: $e';
  }

  @override
  String get chatTyping => 'mengetik…';

  @override
  String get signOutFailed => 'Gagal keluar. Coba lagi.';

  @override
  String get deleteAccountFailed => 'Akunmu gagal dihapus. Coba lagi.';

  @override
  String get deleteAccountOffline =>
      'Tidak ada koneksi. Cek internetmu lalu coba lagi.';

  @override
  String get updateRequiredTitle => 'Perlu diperbarui';

  @override
  String get updateRequiredBody =>
      'Versi ThrottleIQ ini sudah tidak bisa terhubung ke server. Instal versi terbaru untuk terus memakai aplikasi.';

  @override
  String get updateRequiredAction => 'Dapatkan versi terbaru';

  @override
  String get updateRequiredPlayAction => 'Perbarui di Google Play';

  @override
  String get updateRequiredExportRides => 'Ekspor ride saya';

  @override
  String get updateRequiredNoRidesToExport =>
      'Tidak ada ride di HP ini untuk diekspor.';

  @override
  String get sideloadBlockedTitle => 'Instal ThrottleIQ dari Google Play';

  @override
  String get sideloadBlockedBody =>
      'Salinan ThrottleIQ ini tidak diinstal dari Google Play (misalnya APK yang kamu unduh atau build sendiri), jadi tidak bisa terhubung ke server. Instal dari Google Play, atau lihat-lihat dulu di mode demo.';

  @override
  String get sideloadBlockedPlayAction => 'Buka Play Store';

  @override
  String get sideloadBlockedTesting =>
      'Google Play tidak tersedia di HP kamu? Kirim pesan ke WhatsApp kami (01327045005) untuk bantuan.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Chat lewat WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Coba mode demo';

  @override
  String get reauthRequiredTitle => 'Konfirmasi ini kamu';

  @override
  String get reauthRequiredBody =>
      'Demi keamanan, konfirmasi kata sandimu untuk menghapus akun.';

  @override
  String get reauthWrongPassword => 'Kata sandi itu salah.';

  @override
  String get reauthFailed =>
      'Identitasmu gagal dikonfirmasi. Akun tidak dihapus.';

  @override
  String get navGarageLabel => 'Garasi';

  @override
  String get archiveAlsoDelete => 'Hapus juga (opsional):';

  @override
  String get archiveOptSharedRides => 'Ride yang dibagikan';

  @override
  String get archiveOptSharedRidesHint =>
      'Menghapus ride motor ini dari feed komunitas.';

  @override
  String get archiveOptMiles => 'Jarak terhitung';

  @override
  String get archiveOptMilesHint =>
      'Mereset hitungan jarak dan ride motor ini. Ride-nya tetap ada di riwayatmu.';

  @override
  String get archiveOptServiceLogs => 'Catatan servis';

  @override
  String get archiveOptServiceLogsHint =>
      'Menghapus riwayat perawatan motor ini.';

  @override
  String get archiveOptPhotos => 'Foto';

  @override
  String get archiveOptPhotosHint => 'Menghapus foto motor dan nota servis.';

  @override
  String get archiveBikeConfirm => 'Arsipkan motor';

  @override
  String get bikeArchivedTitle => 'Motor diarsipkan';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike sudah diarsipkan. Pada $date, tiga bulan dari sekarang, motor ini beserta semua ride dan catatannya akan dihapus permanen. Sebelum itu kamu bisa membatalkan arsipnya, mengunduh salinan datanya, atau menghapusnya sekarang.';
  }

  @override
  String get downloadLocalCopy => 'Unduh salinan ke HP';

  @override
  String get deleteNowAction => 'Hapus sekarang';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days hari',
      zero: 'kurang dari sehari',
    );
    return 'Dihapus dalam $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Gagal mengekspor: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Ride yang dibagikan gagal dihapus, jadi motor tidak diarsipkan. Cek koneksimu lalu coba lagi.';

  @override
  String get badgeHowToEarn => 'Cara meraihnya';

  @override
  String badgeEarnedOn(String date) {
    return 'Diraih $date';
  }

  @override
  String get badgeEarnedStatus => 'Diraih';

  @override
  String get badgeLockedStatus => 'Terkunci';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit lagi';
  }

  @override
  String get badgeShareAction => 'Bagikan';

  @override
  String badgeShareText(String badge) {
    return 'Saya meraih badge $badge di ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Ketuk untuk detail';

  @override
  String tourStepCounter(int current, int total) {
    return 'Langkah $current dari $total';
  }

  @override
  String get tourBack => 'Kembali';

  @override
  String get tourNext => 'Lanjut';

  @override
  String get tourFinish => 'Mulai riding';

  @override
  String get tourShowMeLive => 'Lihat layarnya';

  @override
  String get tourRecordTitle => 'Siap, gas, riding';

  @override
  String get tourRecordSubtitle =>
      'Tab Rekam itu markasnya: pilih motor, pilih cara riding, lalu jalan.';

  @override
  String get tourRecordBikeTitle => 'Motor aktifmu';

  @override
  String get tourRecordBikeBody =>
      'Ride ini dihitung ke motor di kartu paling atas. Ketuk untuk ganti motor.';

  @override
  String get tourRecordModeTitle => 'Solo atau bareng';

  @override
  String get tourRecordModeBody =>
      'Riding solo, atau mulai riding bareng dan ajak teman atau bagikan kode gabung.';

  @override
  String get tourRecordStartTitle => 'Tahan untuk mulai';

  @override
  String get tourRecordStartBody =>
      'Tekan dan tahan lingkaran mulai, jadi sentuhan tak sengaja tidak memulai ride.';

  @override
  String get tourCockpitTitle => 'Kokpit live kamu';

  @override
  String get tourCockpitSubtitle =>
      'Begitu mulai, layar berubah jadi kokpit yang kebaca sekali lirik.';

  @override
  String get tourCockpitLocation => 'Rekam › Mulai ride';

  @override
  String get tourCockpitGaugesTitle => 'Kecepatan sekali lirik';

  @override
  String get tourCockpitGaugesBody =>
      'Kecepatan live, jarak, dan rata-rata dalam angka besar, kebaca dari holder di setang. Jeda, lanjut, atau akhiri kapan saja.';

  @override
  String get tourCockpitShareTitle => 'Bagikan lokasi live';

  @override
  String get tourCockpitShareBody =>
      'Kirim link live ke keluarga supaya mereka bisa memantau ride kamu. Berhenti saat ride berakhir.';

  @override
  String get tourCockpitSafetyTitle => 'Peringatan saat riding';

  @override
  String get tourCockpitSafetyBody =>
      'Dapat peringatan soal kecepatan berlebih, rem mendadak, dan kelelahan. ThrottleIQ belum mendeteksi kecelakaan dan belum menghubungi siapa pun untukmu.';

  @override
  String get tourAutoTitle => 'Pelacakan otomatis';

  @override
  String get tourAutoSubtitle =>
      'Lupa tekan mulai? ThrottleIQ bisa mengenali ride kamu dan mencatatnya.';

  @override
  String get tourAutoLocation => 'Garasi › Pengaturan';

  @override
  String get tourAutoDetectTitle => 'Nyalakan sekali saja';

  @override
  String get tourAutoDetectBody =>
      'Nyalakan \"Deteksi ride otomatis\" di Pengaturan, dan rekaman mulai sendiri saat kamu jalan.';

  @override
  String get tourAutoFilterTitle => 'Perjalanan pendek dilewati';

  @override
  String get tourAutoFilterBody =>
      'Jalan kaki dan perjalanan yang sangat pendek dilewati. Naik bus atau mobil masih bisa ikut terekam: hapus saja dan jaraknya dikurangi dari motormu.';

  @override
  String get tourAutoHistoryTitle => 'Cek hasil deteksi';

  @override
  String get tourAutoHistoryBody =>
      'Ride yang terdeteksi muncul di daftar Ride. Buka untuk mengecek atau menghapusnya.';

  @override
  String get tourRidesTitle => 'Riding kamu, dalam angka';

  @override
  String get tourRidesSubtitle =>
      'Tab Ride mengubah tiap perjalanan jadi tren, skor, dan badge.';

  @override
  String get tourRidesScoreTitle => 'Skor dan pangkat rider';

  @override
  String get tourRidesScoreBody =>
      'Skor menunjukkan seberapa halus riding kamu. Pangkat naik sesuai jarak yang kamu tempuh.';

  @override
  String get tourRidesChartsTitle => 'Grafik tren';

  @override
  String get tourRidesChartsBody =>
      'Buka tab Analitik untuk melihat jarak dan kecepatan dari waktu ke waktu. Di Riwayat, buka Semua ride untuk mengurutkan dan melihat ringkasan ride mana pun.';

  @override
  String get tourRidesBadgesTitle => 'Badge';

  @override
  String get tourRidesBadgesBody =>
      'Ketuk fotomu di sebelah Perjalananmu untuk membuka profil. Badge kamu ada di sana; ketuk salah satu untuk melihat syarat membukanya.';

  @override
  String get tourGarageTitle => 'Garasi kamu';

  @override
  String get tourGarageSubtitle =>
      'Semua motormu, masing-masing dengan ride, jarak, dan riwayat servisnya sendiri.';

  @override
  String get tourGarageActiveTitle => 'Pilih motor aktif';

  @override
  String get tourGarageActiveBody =>
      'Ride dan kilometer baru masuk ke motor aktif. Ganti kapan saja.';

  @override
  String get tourGarageDetailTitle => 'Halaman motormu';

  @override
  String get tourGarageDetailBody =>
      'Ketuk motor untuk membuka halaman perawatannya: cek, bensin, dan ride. Edit foto dan speknya dari menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Arsipkan motor lama';

  @override
  String get tourGarageArchiveBody =>
      'Motornya sudah dijual? Arsipkan. Motor itu ada di Motor diarsipkan selama 90 hari, dan selama itu kamu bisa membatalkan arsipnya.';

  @override
  String get tourMaintenanceTitle => 'Perawatan tepat jadwal';

  @override
  String get tourMaintenanceSubtitle =>
      'Pengingat servis berdasarkan kilometer yang benar-benar kamu tempuh.';

  @override
  String get tourMaintenanceLocation => 'Garasi › Perawatan';

  @override
  String get tourMaintenanceDueTitle => 'Jadwal servis, sekali lirik';

  @override
  String get tourMaintenanceDueBody =>
      'Oli, rantai, rem, dan lainnya, masing-masing dengan hitung mundur berwarna ke servis berikutnya.';

  @override
  String get tourMaintenanceOdoTitle => 'Sinkronkan odometer';

  @override
  String get tourMaintenanceOdoBody =>
      'Sesekali masukkan angka odometer asli motormu supaya semua hitung mundur tetap akurat.';

  @override
  String get tourMaintenanceLogTitle => 'Catat servis';

  @override
  String get tourMaintenanceLogBody =>
      'Catat apa yang dikerjakan, dan hitung mundurnya mulai dari awal.';

  @override
  String get tourPlacesTitle => 'Tempat buat rider';

  @override
  String get tourPlacesSubtitle =>
      'SPBU, bengkel, sparepart, dan tempat nongkrong di sekitarmu, di peta atau daftar.';

  @override
  String get tourPlacesMapTitle => 'Peta dan filter';

  @override
  String get tourPlacesMapBody =>
      'Filter per kategori, pindah antara peta dan daftar, dan dapatkan petunjuk arah ke tempat mana pun.';

  @override
  String get tourPlacesSavedTitle => 'Tempat tersimpan';

  @override
  String get tourPlacesSavedBody =>
      'Ketuk Tersimpan, di sebelah Semua, untuk melihat tempat yang kamu tandai. Bisa dibuka offline.';

  @override
  String get tourPlacesAddTitle => 'Tambah tempat';

  @override
  String get tourPlacesAddBody =>
      'Tahu mekanik yang bagus? Tambahkan, dan beri nilai tempat untuk bantu rider lain.';

  @override
  String get tourSocialTitle => 'Riding bareng-bareng';

  @override
  String get tourSocialSubtitle =>
      'Bagikan ride, cari rider, dan ngobrol soal motor, semua di satu tempat.';

  @override
  String get tourSocialFeedTitle => 'Feed ride dan orang';

  @override
  String get tourSocialFeedBody =>
      'Lihat ride yang dibagikan, cari rider untuk diikuti, dan kirim pesan langsung.';

  @override
  String get tourSocialForumsTitle => 'Forum';

  @override
  String get tourSocialForumsBody =>
      'Forum per model motor untuk modif, masalah, dan kopdar.';

  @override
  String get tourSocialGroupTitle => 'Riding bareng';

  @override
  String get tourSocialGroupBody =>
      'Riding rombongan di peta live, dengan push-to-talk ke seluruh grup.';

  @override
  String get tourProfileTitle => 'Profil rider kamu';

  @override
  String get tourProfileSubtitle =>
      'Halaman publikmu: statistik, garasi, pengikut, dan yang kamu ikuti.';

  @override
  String get tourProfileLocation => 'Garasi › Lihat profil';

  @override
  String get tourProfileQrTitle => 'Ikuti lewat QR';

  @override
  String get tourProfileQrBody =>
      'Tunjukkan kode QR kamu supaya teman riding bisa mengikutimu sekali scan, atau scan punya mereka.';

  @override
  String get tourProfilePrivacyTitle => 'Kamu yang atur siapa lihat apa';

  @override
  String get tourProfilePrivacyBody =>
      'Di Edit profil, tentukan siapa yang bisa melihat profil dan motormu.';

  @override
  String get tourProfileSafeQrTitle => 'Kartu medis SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'Di Pengaturan, buat kartu yang bisa di-scan berisi golongan darah dan kontak darurat untuk penolong pertama.';

  @override
  String get tourForumsFindTitle => 'Cari forum motormu';

  @override
  String get tourForumsFindBody =>
      'Postingan terbaru tampil duluan. Scroll sedikit untuk forum motormu, Merek, dan board topik, atau cari lewat motor atau topik.';

  @override
  String get tourForumsAskTitle => 'Tanya dan jawab';

  @override
  String get tourForumsAskBody =>
      'Ketuk Posting untuk bertanya soal masalah atau berbagi panduan DIY atau review gear. Jawaban yang menyelesaikannya ditandai sebagai solusi.';

  @override
  String get tourForumsBikeTitle => 'Tampilkan motormu';

  @override
  String get tourForumsBikeBody =>
      'Lampirkan motor atau catatan perawatan ke postingan, supaya yang lain tahu persis motormu.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Semua motormu, masing-masing dengan odometer dan riwayat servisnya sendiri.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Perawatan terbuka di motor aktif. Ganti kapan saja.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Ketuk motor untuk membuka halaman perawatannya: cek dan bensin. Edit foto dan speknya dari menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Halaman publikmu: statistik dan garasi.';

  @override
  String get fuelTitle => 'Bensin';

  @override
  String get fuelLogTitle => 'Catatan bensin';

  @override
  String get fuelAddTitle => 'Catat isi bensin';

  @override
  String get fuelEditTitle => 'Edit isi bensin';

  @override
  String get fuelLitersLabel => 'Liter';

  @override
  String get fuelGallonsLabel => 'Galon';

  @override
  String get fuelKmAgoLabel => 'Isi bensinnya berapa km lalu? (opsional)';

  @override
  String get fuelMilesAgoLabel => 'Isi bensinnya berapa mil lalu? (opsional)';

  @override
  String get fuelKmAgoHint =>
      'Lupa mencatat? Isi km yang ditempuh sejak itu, dan odometer dimundurkan.';

  @override
  String get fuelMilesAgoHint =>
      'Lupa mencatat? Isi jarak dalam mil yang ditempuh sejak itu, dan odometer dimundurkan.';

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
    return '$item $when lagi';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item lewat $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item waktunya sekarang';
  }

  @override
  String get widgetServiceFallback => 'Servis';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hari',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Belum ada data';

  @override
  String get widgetNoServiceData => 'Belum ada data servis';

  @override
  String get widgetNoBike => 'Belum ada motor';

  @override
  String get widgetNoFuelData => 'Belum ada isi bensin';

  @override
  String widgetStreakDays(int count) {
    return 'Streak $count hari';
  }

  @override
  String get fuelTotalCostLabel => 'Total bayar';

  @override
  String get fuelPricePerLiterLabel => 'Harga per liter';

  @override
  String get fuelPriceHint =>
      'Isi dua dari tiga: liter, total bayar, dan harga per liter; yang ketiga dihitung otomatis.';

  @override
  String get fuelPriceHintGallons =>
      'Isi dua dari tiga: galon, total bayar, dan harga per galon; yang ketiga dihitung otomatis.';

  @override
  String get fuelFullTankLabel => 'Isi sampai penuh';

  @override
  String fuelFullTankHint(String unit) {
    return 'Diperlukan untuk $unit. Matikan kalau isi sebagian.';
  }

  @override
  String get fuelStationLabel => 'SPBU (opsional)';

  @override
  String get fuelSave => 'Simpan isi bensin';

  @override
  String get fuelSaved => 'Isi bensin disimpan';

  @override
  String get fuelUpdated => 'Isi bensin diperbarui';

  @override
  String get fuelSaveFailed => 'Isi bensin gagal disimpan. Coba lagi.';

  @override
  String get fuelDeleteTitle => 'Hapus catatan isi bensin ini?';

  @override
  String get fuelDeleteBody =>
      'Catatan ini akan dihapus dari HP ini dan backup kamu.';

  @override
  String get fuelDeleted => 'Isi bensin dihapus';

  @override
  String get fuelMoneyRequired => 'Isi total atau harga per liter';

  @override
  String get fuelMoneyRequiredGallons => 'Isi total atau harga per galon';

  @override
  String get fuelOdometerBelowEarlier =>
      'Lebih rendah dari odometer isi bensin sebelumnya';

  @override
  String get visitOdometerBelowEarlier =>
      'Lebih rendah dari angka kunjungan sebelumnya. Kalau odometernya pernah diganti, kamu tetap bisa menyimpan.';

  @override
  String get fuelOdometerAboveLater =>
      'Lebih tinggi dari odometer isi bensin setelahnya';

  @override
  String get fuelEmptyTitle => 'Belum ada catatan isi bensin';

  @override
  String fuelEmptyBody(String unit) {
    return 'Catat tiap isi bensin untuk melihat $unit asli dan pengeluaran bensinmu.';
  }

  @override
  String get fuelPartial => 'Sebagian';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'Rata-rata $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return '$unit terakhir';
  }

  @override
  String get fuelTotalSpent => 'Biaya bensin';

  @override
  String get fuelTotalLiters => 'Liter';

  @override
  String fuelCostPerKm(String unit) {
    return 'Biaya per $unit';
  }

  @override
  String get fuelAvgPrice => 'Rata-rata harga/L';

  @override
  String get fuelAvgPriceGallon => 'Rata-rata harga/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kali isi',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit muncul setelah dua kali isi penuh.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Belum ada isi bensin. Catat satu untuk memantau $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Rata-rata $efficiency $unit · isi terakhir $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Isi terakhir $date';
  }

  @override
  String get archiveOptFuelLogs => 'Catatan bensin';

  @override
  String get archiveOptFuelLogsHint =>
      'Menghapus riwayat isi bensin motor ini.';

  @override
  String get chartFuelSpend => 'Biaya bensin per bulan';

  @override
  String get chartFuelEfficiency => 'Konsumsi BBM';

  @override
  String get chartFuelCostPerKm => 'Biaya bensin per km';

  @override
  String get chartFuelGallons => 'Galon per bulan';

  @override
  String get chartFuelLiters => 'Liter per bulan';

  @override
  String get fuelChartEmptyHint => 'Catat isi bensin untuk melihat ini';

  @override
  String get analyticsColMonth => 'Bulan';

  @override
  String get analyticsColFillUps => 'Isi bensin';

  @override
  String get analyticsColDistance => 'Jarak';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Angka tertinggimu $value di $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rentang isi penuh',
    );
    return 'Rata-rata $value dari $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Catat dua kali isi penuh untuk mengukur ini.';

  @override
  String get oemGuideTitle => 'Supaya ride terus direkam';

  @override
  String oemGuideIntro(String brand) {
    return 'HP $brand menutup aplikasi di latar belakang untuk hemat baterai, dan itu bisa memutus rekaman ride. Ubah tiga pengaturan ini sekali saja.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Nyalakan Mulai otomatis (kadang bernama Autostart, Auto-launch, atau Background start) untuk ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Buka pengaturan Mulai otomatis';

  @override
  String get oemGuideStepBattery =>
      'Di info aplikasi ThrottleIQ, atur Baterai ke \"Tidak ada pembatasan\" atau \"Izinkan aktivitas latar belakang\".';

  @override
  String get oemGuideStepLock =>
      'Di aplikasi terbaru, kunci ThrottleIQ (tekan lama atau tarik kartunya ke bawah) supaya tidak ikut tertutup saat dibersihkan.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Panduan langkah demi langkah untuk HP $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Rekaman ride terputus di $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'HP $brand bisa menutup ThrottleIQ di tengah ride untuk hemat baterai. Tiga pengaturan mencegahnya, dan cuma butuh semenit.';
  }

  @override
  String get oemGuideShowMe => 'Tunjukkan';

  @override
  String get oemGuideStepSleepingApps =>
      'Di Baterai (Perawatan perangkat) → Batas penggunaan latar belakang, hapus ThrottleIQ dari Aplikasi tidur dan Aplikasi tidur nyenyak.';

  @override
  String get oemGuideOpenBatterySettings => 'Buka pengaturan baterai';

  @override
  String get oemGuideSettingsTitle => 'Rekaman ride sering berhenti?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Pengaturan baterai supaya HP $brand terus merekam';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Sebagian HP menutup aplikasi di latar belakang untuk hemat baterai, dan itu bisa memutus rekaman ride. Kalau sering terjadi, ubah tiga pengaturan ini sekali saja.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Panduan langkah demi langkah untuk HP lain';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Pengaturan baterai supaya HP kamu terus merekam';

  @override
  String get yourThrottleIqSection => 'ThrottleIQ Kamu';

  @override
  String get yourThrottleIqDescription =>
      'Simpan yang kamu pakai saja. Mematikan sesuatu akan menyembunyikannya dan menghentikan pengumpulan datanya. Tidak ada yang dihapus, jadi bisa kamu nyalakan lagi kapan saja.';

  @override
  String get communityFieldLabel => 'Komunitas';

  @override
  String get communityFullLabel => 'Semuanya';

  @override
  String get communityFullDescription => 'Ride, rider & forum';

  @override
  String get communityForumsLabel => 'Forum saja';

  @override
  String get communityForumsDescription => 'Tanpa feed atau orang';

  @override
  String get communityOffLabel => 'Mati';

  @override
  String get communityOffDescription => 'Tanpa komunitas';

  @override
  String get placesModuleTitle => 'Tempat & rute';

  @override
  String get placesModuleSubtitle =>
      'SPBU, mekanik, titik razia, dan rute tersimpan';

  @override
  String get rideTrackingModuleTitle => 'Pelacakan ride';

  @override
  String get rideTrackingModuleSubtitle =>
      'Rekaman, analitik ride, dan odometer otomatis. Memakai lokasimu.';

  @override
  String get moduleKeepOnAction => 'Biarkan nyala';

  @override
  String get moduleTurnOffAction => 'Matikan';

  @override
  String get communityForumsOnlyWarningTitle => 'Sembunyikan ride dan rider?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Kamu tidak akan melihat ride yang dibagikan orang lain, dan tidak bisa mengikuti, mengirim pesan, atau riding bareng siapa pun. Rider di jalan yang sama sering jadi yang pertama kasih tahu kalau ada jalan ditutup.';

  @override
  String get communityOffWarningTitle => 'Matikan komunitas?';

  @override
  String get communityOffWarningBody =>
      'Kamu juga kehilangan forum, tempat pemilik motor yang persis sama menjawab pertanyaan dan berbagi solusi. Yang sudah kamu posting tetap ada.';

  @override
  String get placesOffWarningTitle => 'Matikan Tempat?';

  @override
  String get placesOffWarningBody =>
      'Kamu tidak akan melihat tempat yang ditambahkan rider atau dari OpenStreetMap (SPBU, mekanik, titik razia polisi, kamera kecepatan) atau rute tersimpanmu.';

  @override
  String get rideTrackingOffWarningTitle => 'Matikan pelacakan ride?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ akan berhenti memakai lokasimu. Rekaman ride, analitik, dan deteksi perjalanan mati, dan pengingat servis hanya bisa memakai angka odometer yang kamu masukkan. Ride lamamu tetap disimpan.';

  @override
  String get rideTrackingOffDuringRide =>
      'Selesaikan ride kamu sebelum mematikan pelacakan ride.';

  @override
  String get modulesUpdatedSnack =>
      'Beres. Tab kamu sekarang hanya berisi yang kamu pakai.';

  @override
  String get simpleRidesWeekTitle => '7 hari terakhir';

  @override
  String get simpleRidesListTitle => 'Ride kamu';

  @override
  String get simpleRidesFuel => 'Biaya bensin (perkiraan)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Kilometer yang ditempuh tiap hari, 7 hari terakhir: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Bensin sekitar $amount';
  }

  @override
  String simpleRidesDurationHm(int hours, int minutes) {
    return '$hours jam $minutes mnt';
  }

  @override
  String simpleRidesDurationM(int minutes) {
    return '$minutes mnt';
  }

  @override
  String get simpleRidesEmptyTitle => 'Belum ada ride';

  @override
  String get simpleRidesEmptyBody =>
      'Mulai ride, dan jarak, waktu, serta biaya bensinnya muncul di sini.';

  @override
  String get simpleRidesStartRide => 'MULAI RIDE';

  @override
  String get simpleRidesNoBikeTitle => 'Tambahkan motormu dulu';

  @override
  String get simpleRidesNoBikeBody =>
      'Ride disimpan ke motormu, jadi tambahkan dulu untuk mulai.';

  @override
  String get simpleRidesAddBike => 'Tambah motor';

  @override
  String get simpleRidesDistance => 'Jarak';

  @override
  String get simpleRidesTime => 'Waktu';

  @override
  String get simpleRidesTopSpeed => 'Top speed';

  @override
  String get simpleRidesAvgSpeed => 'Kecepatan rata-rata';

  @override
  String get simpleRidesNotFound => 'Ride ini tidak ada di HP ini.';

  @override
  String get simpleBikeChecksTitle => 'Perawatan';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Selesai';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cek aman',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Belum ada cek yang diatur. Isi kapan masing-masing terakhir dikerjakan, nanti kami ingatkan.';

  @override
  String get simpleBikeSetupAction => 'Atur perawatan';

  @override
  String get simpleBikeFuelTitle => 'Riwayat bensin';

  @override
  String get simpleBikeFuelEmpty => 'Belum ada isi bensin.';

  @override
  String get simpleBikeAddFuel => 'Tambah bensin';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Cari di sekitar';

  @override
  String get simpleBikeNearbyAction => 'Cari SPBU dan mekanik terdekat';

  @override
  String get simpleBikeNearbyFuel => 'SPBU';

  @override
  String get simpleBikeNearbyGarage => 'Mekanik';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Tidak ada dalam $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit dari sini';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Tambahkan motormu dulu';

  @override
  String get simpleBikeNoBikeBody =>
      'Cek servis, bensin, dan surat-suratnya muncul di sini.';

  @override
  String get simpleBikeAddBike => 'Tambah motor';

  @override
  String get simpleModeTitle => 'Mode Simpel';

  @override
  String get simpleModeSubtitle =>
      'Yang dasar saja: tombol besar, angka jelas. Matikan kapan saja untuk memunculkan semuanya lagi.';

  @override
  String get simpleModeOnTitle => 'Pindah ke Mode Simpel?';

  @override
  String get simpleModeOnBody =>
      'Kamu hanya melihat yang dasar. Forum, chat, feed ride, Tempat, rute, dan statistik detail disembunyikan, bukan dihapus. Matikan kapan saja di Pengaturan untuk memunculkannya lagi.';

  @override
  String get simpleModeOnAction => 'Pakai Mode Simpel';

  @override
  String get simpleModeNavHome => 'Beranda';

  @override
  String get simpleModeNavBike => 'Motor';

  @override
  String get simpleModeOffSnack => 'Aplikasi lengkap sudah kembali.';

  @override
  String get simpleModeCommunityPeople =>
      'Mode Simpel tetap menampilkan Orang: cari rider dan ikuti mereka. Forum, chat, dan feed ride disembunyikan.';

  @override
  String get simpleModeCommunityHidden =>
      'Komunitas disembunyikan di Mode Simpel.';

  @override
  String get simpleHomeOpenRide => 'Ride berjalan: buka';

  @override
  String get simpleHomeNoBike =>
      'Tambahkan motormu untuk melihat ride, bensin, dan servis di satu tempat.';

  @override
  String get simpleHomeNoFuel =>
      'Belum ada catatan bensin. Tambahkan pengisian berikutnya untuk melihat pengeluaran dan konsumsi BBM.';

  @override
  String get simpleHomeThisMonth => 'Bulan ini';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit ditempuh';
  }

  @override
  String get simpleHomeFuelSpent => 'buat bensin';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Konsumsi BBM $kmpl $unit · irit';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Konsumsi BBM $kmpl $unit · lumayan';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Konsumsi BBM $kmpl $unit · lebih boros dari biasanya';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Biasanya: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Konsumsi BBM: data belum cukup. Isi tangki sampai penuh dua kali untuk melihatnya.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Konsumsi BBM $kmpl $unit · sekali lagi isi penuh untuk menilainya';
  }

  @override
  String get simpleHomeHelp => 'Darurat';

  @override
  String get simpleHomeHelpTitle => 'Darurat';

  @override
  String get simpleHomeHelpBody =>
      'Telepon kontak keluarga, atau SMS lokasimu ke mereka. Tidak ada yang terkirim sampai kamu menekan kirim di aplikasi pesan.';

  @override
  String get simpleHomeSendLocation => 'Kirim lokasi saya';

  @override
  String simpleHomeLocationSms(String link) {
    return 'Saya butuh bantuan. Saya di sini: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Lokasimu tidak ditemukan. Pastikan lokasi nyala, lalu coba lagi.';

  @override
  String get simpleHomeSmsFailed => 'Aplikasi pesan gagal dibuka.';

  @override
  String get simpleHomeNoContacts => 'Kamu belum menambahkan kontak keluarga.';

  @override
  String get simpleHomeAddContact => 'Tambah kontak keluarga';

  @override
  String get simpleHomeContactsFailed =>
      'Kontak keluarga gagal dimuat. Cek internetmu, lalu coba lagi.';

  @override
  String get manualOdometerHint =>
      'Ride tidak dilacak, jadi perbarui ini sesekali supaya pengingat servis tetap akurat.';

  @override
  String get phonePlacementLabel => 'HP';

  @override
  String get phonePlacementMount => 'Di holder';

  @override
  String get phonePlacementPocket => 'Di saku';

  @override
  String get phonePlacementBag => 'Di tas';

  @override
  String get phonePlacementHint =>
      'Bantu aplikasi membedakan jatuh dan guncangan.';

  @override
  String impactQuestionTitle(String time) {
    return 'Kemungkinan jatuh pukul $time';
  }

  @override
  String get impactQuestionBody =>
      'HP kamu merasakan benturan keras lalu berhenti bergerak. Apa kamu jatuh?';

  @override
  String get impactAnswerYes => 'Ya, saya jatuh';

  @override
  String get impactAnswerPhoneFell => 'Tidak, HP saya yang jatuh';

  @override
  String get impactAnswerBump => 'Tidak, cuma guncangan';

  @override
  String get impactAnswerJump => 'Tidak, lompat atau mendarat';

  @override
  String get rideTerrainOffRoad => 'Off-road';

  @override
  String get rideTerrainTooltip =>
      'Mode off-road: pendaratan lompatan tidak ditandai sebagai jatuh';

  @override
  String get impactAnswerHardStop => 'Tidak, saya rem mendadak';

  @override
  String get impactAnswerUnsure => 'Tidak yakin';

  @override
  String get impactFollowUpTitle =>
      'Syukurlah kamu tidak apa-apa. Dua pertanyaan singkat ini bantu aplikasi belajar:';

  @override
  String get impactSeverityLabel => 'Seberapa parah?';

  @override
  String get impactSeverityNone => 'Tidak cedera';

  @override
  String get impactSeverityMinor => 'Cedera ringan';

  @override
  String get impactSeverityMedical => 'Butuh bantuan medis';

  @override
  String get impactSurfaceLabel => 'Permukaan jalan';

  @override
  String get surfacePaved => 'Aspal';

  @override
  String get surfaceBroken => 'Jalan rusak';

  @override
  String get surfaceDirt => 'Tanah';

  @override
  String get surfaceGravel => 'Kerikil';

  @override
  String get surfaceWet => 'Basah';

  @override
  String get surfaceRailCrossing => 'Rel kereta';

  @override
  String get surfaceSpeedBump => 'Polisi tidur';

  @override
  String get impactSaveAnswer => 'Simpan';

  @override
  String get impactThanks => 'Makasih — ini membantu.';

  @override
  String get reportCrashAction => 'Laporkan kecelakaan atau jatuh';

  @override
  String get reportCrashTitle => 'Kapan kejadiannya?';

  @override
  String get reportCrashBody =>
      'Geser ke saat kamu jatuh. Ini bantu aplikasi mempelajari jatuh yang tidak terdeteksi.';

  @override
  String get reportCrashSaved => 'Sudah dilaporkan. Terima kasih.';

  @override
  String get crashResearchTitle => 'Bantu tingkatkan deteksi kecelakaan';

  @override
  String get crashResearchDesc =>
      'Membagikan jawabanmu soal jatuh dan data sensor di sekitar kejadian, tanpa nama atau lokasi persismu (hanya area ~1 km). Secara default mati.';

  @override
  String get editRide => 'Edit ride';

  @override
  String get seeMore => 'Selengkapnya';

  @override
  String get deleteRide => 'Hapus ride';

  @override
  String get deleteSharedPostBody =>
      'Ini hanya menghapus postingan yang dibagikan. Data ride tetap ada di riwayatmu.\n\nUntuk menghapus semua tentang ride ini, buka Ride → Riwayat → ride itu → Hapus.';

  @override
  String get deleteRideConfirmTitle => 'Hapus ride ini?';

  @override
  String get deleteRideConfirmBody =>
      'Ini menghapus permanen ride, rute, dan statistiknya dari riwayatmu. Postingan yang dibagikan, kalau ada, ikut dihapus. Ini tidak bisa dibatalkan.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Perubahan gagal disimpan: $e';
  }

  @override
  String get rideActionsTooltip => 'Aksi ride';

  @override
  String get copCheckpointHere => 'Ada razia di sini';

  @override
  String get parkingPinHere => 'Tandai parkir';

  @override
  String get batterySaver => 'Hemat baterai';

  @override
  String get minimizeRide => 'Kecilkan';

  @override
  String get checkpointExpiresInDay => 'Hilang dalam 24 jam';

  @override
  String get checkpointPermanent => 'Permanen';

  @override
  String get checkpointSaved => 'Titik razia disimpan';

  @override
  String get checkpointSaveFailed => 'Titik razia gagal disimpan';

  @override
  String get noGpsFixYet => 'GPS belum terkunci';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Merekam ride · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Ride dijeda · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Arah ke motor';

  @override
  String placeReportedAt(String time) {
    return 'Dilaporkan $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'hilang dalam $hours jam';
  }

  @override
  String get placeReportExpired => 'kedaluwarsa';

  @override
  String get placesCacheTitle => 'Tempat offline';

  @override
  String get placesCacheSubtitle =>
      'SPBU, bengkel, dan tempat lain yang disimpan di HP ini dari ride kamu, supaya bisa dimuat tanpa internet.';

  @override
  String get placesCacheClear => 'Hapus';

  @override
  String get placesCacheCleared => 'Tempat offline dihapus';

  @override
  String get placesCacheClearFailed => 'Tempat offline gagal dihapus';

  @override
  String get forumShare => 'Bagikan';

  @override
  String get forumShareToGroupsTitle => 'Bagikan ke grup';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Semua postingan muncul di Semua Rider. Kamu juga bisa memilih maksimal $max grup.';
  }

  @override
  String get allRidersGroup => 'Semua Rider';

  @override
  String get allRidersGroupSubtitle => 'Semua postingan dari semua grup';

  @override
  String get noticeBoard => 'Papan Pengumuman ThrottleIQ';

  @override
  String get noticeBoardSubtitle => 'Info resmi dari tim ThrottleIQ';

  @override
  String get pinnedNotice => 'Pengumuman disematkan';

  @override
  String get waitingToUpload => 'Menunggu diunggah';

  @override
  String get forumShareYourGroups => 'Grup kamu';

  @override
  String forumShareCount(int count, int max) {
    return '$count dari $max grup';
  }

  @override
  String get advancedSettingsTitle => 'Lanjutan';

  @override
  String get advancedSettingsSubtitle =>
      'Bagian aplikasi, data offline, riset, dan spion Indriyo';

  @override
  String get indriyoSection => 'Spion Indriyo';

  @override
  String get indriyoDescription =>
      'Hubungkan kamera belakang Indriyo untuk melihat tampilan spion saat riding. Tidak memberi peringatan apa pun.';

  @override
  String get indriyoEnableTitle => 'Pakai Indriyo';

  @override
  String get indriyoEnableSubtitle => 'Menambah tombol spion di layar ride';

  @override
  String get indriyoPairingSteps =>
      '1. Nyalakan kamera Indriyo.\n2. Sambungkan ke Wi-Fi kamera di pengaturan Wi-Fi HP.\n3. Ketuk Tes koneksi.';

  @override
  String get indriyoStreamUrlLabel => 'Alamat stream kamera';

  @override
  String get indriyoTestConnection => 'Tes koneksi';

  @override
  String get indriyoTesting => 'Mengetes…';

  @override
  String get indriyoConnected => 'Kamera ditemukan. Indriyo sudah terhubung.';

  @override
  String get indriyoNotConnected =>
      'Kamera tidak terjangkau. Pastikan kamu tersambung ke Wi-Fi-nya dan alamatnya benar.';

  @override
  String get indriyoInvalidUrl =>
      'Masukkan alamat yang diawali http:// atau https://';

  @override
  String get indriyoSimulationTitle => 'Mode demo';

  @override
  String get indriyoSimulationSubtitle =>
      'Menampilkan lalu lintas dan peringatan buatan, bukan dari kamera. Hanya untuk mencoba spionnya.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Biaya bensin per mil';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Kamu bisa menambahkan maksimal $max kontak darurat. Hapus satu untuk menambah lagi.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, riding bareng live, $count lagi riding. Buka';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Gabung ride $name?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Kalau gabung, lokasi live kamu dibagikan ke $name dan semua orang di ride ini selama peta grup terbuka. Gabung hanya dengan rider yang kamu kenal. Ride kamu sendiri juga mulai direkam.';
  }

  @override
  String get groupRideShareLocationTitle => 'Bagikan lokasi live kamu?';

  @override
  String get groupRideShareLocationBody =>
      'Semua orang di ride ini, termasuk penyelenggaranya, akan melihat posisimu selama peta ini terbuka. Kalau tidak dibagikan, kamu tetap bisa melihat grup.';

  @override
  String get groupRideNotSharingLocation =>
      'Kamu tidak membagikan lokasi, jadi grup tidak bisa melihatmu. Kamu tetap bisa melihat mereka.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Ikuti $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Ikuti hanya rider yang kamu kenal. Kalau mereka mengikutimu balik, mereka bisa melihat ride dan detail profil yang kamu bagikan ke yang saling ikuti.';

  @override
  String get followLinkUnavailable =>
      'Profil rider ini gagal dimuat, jadi tidak ada yang diikuti. Cek koneksimu, atau cari mereka di Pencarian.';

  @override
  String get maintRecordsTitle => 'Riwayat, biaya & surat-surat';

  @override
  String get themeSection => 'Tema';

  @override
  String get themeDescription =>
      'Warna, huruf, dan bentuk sudut untuk seluruh aplikasi.';

  @override
  String get themeDarkClassicLabel => 'Gelap Klasik';

  @override
  String get themeNeoWhiteLabel => 'Neo Putih';

  @override
  String get themeNeoDarkLabel => 'Neo Gelap';

  @override
  String get themeRetroWhiteLabel => 'Retro Putih';

  @override
  String get themeWhiteEditorialLabel => 'Editorial Putih';

  @override
  String get batchExportTitle => 'Ekspor banyak ride';

  @override
  String get batchExportSubtitle =>
      'Banyak ride jadi satu GPX + satu JSON, untuk spreadsheet atau AI';

  @override
  String get batchExportAllBikes => 'Semua motor';

  @override
  String get batchExportAnyDate => 'Semua tanggal';

  @override
  String get batchExportMinKm => 'Min km';

  @override
  String get batchExportMaxKm => 'Maks km';

  @override
  String get batchExportAction => 'Ekspor';

  @override
  String get batchExportNoRides =>
      'Tidak ada ride selesai yang cocok dengan filter ini';

  @override
  String get forumsFeedEmpty =>
      'Belum ada postingan. Ketuk Posting untuk memulai!';

  @override
  String get boardBrands => 'Merek';

  @override
  String get forumPostButton => 'Posting';

  @override
  String get forumPostTypeOthers => 'Lainnya';

  @override
  String get forumTopicSearchHint => 'Cari topik, mis. Yamaha atau oli';

  @override
  String get forumSuggested => 'Saran';

  @override
  String get forumEveryPostInFeed =>
      'Semua postingan muncul di feed Forum, dengan atau tanpa topik.';

  @override
  String forumTopicsLabel(int max) {
    return 'Topik (maksimal $max)';
  }

  @override
  String get goalsTitle => 'Mau pakai ThrottleIQ buat apa?';

  @override
  String get goalsSubtitle =>
      'Pilih yang kamu butuhkan. Sisanya bisa dinyalakan nanti.';

  @override
  String get goalTracking => 'Rekam ride saya';

  @override
  String get goalTrackingDesc =>
      'Pelacakan ride otomatis, statistik ride, dan tips riding lebih baik';

  @override
  String get goalMaintenance => 'Perawatan & biaya operasional';

  @override
  String get goalMaintenanceDesc =>
      'Pengingat servis, bensin, dan biaya harian';

  @override
  String get goalFamily => 'Bagikan ride live ke keluarga';

  @override
  String get goalFamilyDesc =>
      'Buat kata sandi di Pengaturan > Lanjutan untuk mendapat link yang menunjukkan posisimu';

  @override
  String get goalConnect => 'Terhubung dengan rider lain';

  @override
  String get goalConnectDesc => 'Feed ride, chat, dan riding bareng';

  @override
  String get goalHelp => 'Cari bantuan soal motor';

  @override
  String get goalHelpDesc => 'Tanya dan jawab di forum';

  @override
  String get goalLocal => 'Nilai bengkel & SPBU sekitar';

  @override
  String get goalLocalDesc => 'Lihat dan nilai tempat di dekatmu';

  @override
  String get goalAlwaysIncluded => 'Selalu ada';

  @override
  String get goalsFootnote =>
      'Tidak ada yang dihapus. Ubah kapan saja di Pengaturan → Lanjutan.';

  @override
  String get goalsContinue => 'Lanjut';

  @override
  String get goalsContinueMaintenanceOnly => 'Lanjut dengan perawatan saja';

  @override
  String get offerTitle1 => 'Mau fitur ThrottleIQ lainnya?';

  @override
  String get offerTitle2 => 'Masih pakai seperlunya?';

  @override
  String get offerBody =>
      'Bagian ini sedang mati. Centang yang mau kamu nyalakan.';

  @override
  String get offerTurnOn => 'Nyalakan';

  @override
  String get offerNotNow => 'Nanti saja';

  @override
  String get offerRemindWeek => 'Ingatkan seminggu lagi';

  @override
  String get offerDontAskAgain => 'Jangan tanya lagi';

  @override
  String odometerCheckQuestion(String reading) {
    return 'Apa $reading masih benar?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Termasuk $delta dari perjalanan yang terdeteksi otomatis sejak cek terakhir';
  }

  @override
  String get odometerCheckPromptHint =>
      'Konfirmasi angka di motormu supaya hitung mundur perawatan tetap akurat.';

  @override
  String get odometerCheckYesRight => 'Ya, benar';

  @override
  String get odometerCheckFixIt => 'Perbaiki';

  @override
  String get odometerCheckNotNow => 'Nanti saja';

  @override
  String get odometerConfirmedToast => 'Odometer dikonfirmasi';

  @override
  String get spendOther => 'Lainnya (catatan dan to-do)';

  @override
  String get serviceRecordOther => 'Lainnya';

  @override
  String get bikeNotesTitle => 'Catatan';

  @override
  String get bikeNotesAll => 'Semua catatan';

  @override
  String get bikeNotesCardEmpty => 'Tulis catatan atau to-do untuk motor ini.';

  @override
  String get bikeNotesEmpty => 'Belum ada apa-apa di sini.';

  @override
  String get bikeNotesNote => 'Catatan';

  @override
  String get bikeNotesTodo => 'To-do';

  @override
  String get bikeNotesTextHint => 'Apa yang mau kamu ingat?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Biaya dalam $currency (opsional)';
  }

  @override
  String get bikeNotesPin => 'Sematkan di halaman perawatan';

  @override
  String get bikeNotesAdd => 'Tambah';

  @override
  String get bikeNotesSave => 'Simpan';

  @override
  String get bikeNotesDelete => 'Hapus';

  @override
  String get odometerMi => 'Odometer (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Saat ini ($value)';
  }

  @override
  String get snoozeThreeDays => '3 hari';

  @override
  String get snoozeOneWeek => '1 minggu';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Setelah $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'Oke, muncul lagi setelah $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'Dari buku manual $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Perkiraan: memperpendek interval untuk debu/stop-and-go, bukan dari buku manual';

  @override
  String get ridesOnThisBike => 'Ride dengan motor ini';

  @override
  String get setupHistoryLabel => 'Apa lagi yang kamu tahu?';

  @override
  String get setupHistoryHelper =>
      'Biarkan kosong kalau baru saja dikerjakan. Yang tidak kamu tahu akan didaftar supaya kamu cek.';

  @override
  String get setupHistoryDone => 'Pernah dikerjakan';

  @override
  String get setupHistoryNotFitted => 'Tidak ada di motor';

  @override
  String get leanGaugesAction => 'Meter rebah & G';

  @override
  String get voiceCoachSubtitle => 'Peringatan suara saat berkendara';

  @override
  String get voiceCoachOverspeed => 'Melebihi kecepatan, sesuai batas di atas';

  @override
  String get voiceCoachLean => 'Sudut kemiringan';

  @override
  String get voiceCoachFatigue => 'Lelah: waktunya istirahat';

  @override
  String get voiceCoachAction => 'Arahan suara';

  @override
  String get lapTimerAction => 'Lap timer (garis di sini)';

  @override
  String get leanEstimateLabel => 'REBAH (EST.)';

  @override
  String get gForceLabel => 'G-FORCE';

  @override
  String get gForcePeakLabel => 'G MAKS';

  @override
  String get lapWaiting =>
      'Lap timer: lewati titik ini lagi untuk menyelesaikan satu lap';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Lap $count · terakhir $last · terbaik $best';
  }

  @override
  String get coachOverspeed => 'Kecepatan berlebih. Kurangi kecepatan.';

  @override
  String get coachTakeABreak => 'Kamu sudah lama riding. Istirahat dulu.';

  @override
  String coachLeanMilestone(int deg) {
    return 'Rebah $deg derajat.';
  }

  @override
  String get leanLeftShort => 'kiri';

  @override
  String get leanRightShort => 'kanan';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Rebah $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Menikung dan G-force';

  @override
  String get analysisMaxLean => 'Rebah maks (perkiraan)';

  @override
  String get analysisLeanLeftRight => 'Rebah kiri / kanan';

  @override
  String get analysisPeakLateral => 'Menikung maks';

  @override
  String get analysisPeakBrake => 'Pengereman maks';

  @override
  String get analysisPeakAccel => 'Akselerasi maks';

  @override
  String get analysisSpeedMixTitle => 'Sebaran kecepatan (waktu · jarak)';

  @override
  String get speedBandStopped => 'Berhenti (di bawah 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Berhenti (di bawah 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Dalam kota ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Cepat ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Kencang ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Tikungan (perkiraan)';

  @override
  String get analysisCornersTotal => 'Tikungan';

  @override
  String get analysisCornersLeftRight => 'Kiri / kanan';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Tikungan per $unit';
  }

  @override
  String get analysisLeaningShare => 'Waktu jalan sambil rebah';

  @override
  String get analysisLongestTurn => 'Tikungan terpanjang';

  @override
  String get analysisTrailBrake => 'Rem mendadak saat rebah';

  @override
  String get analysisSkillsTitle => 'Skill riding (perkiraan)';

  @override
  String get skillBraking => 'Pengereman';

  @override
  String get skillThrottle => 'Gas';

  @override
  String get skillCornering => 'Keseimbangan';

  @override
  String get skillPace => 'Kestabilan';

  @override
  String get skillSpeed => 'Disiplin kecepatan';

  @override
  String analysisPer100Title(String unit) {
    return 'Kejadian per 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Tanjakan';

  @override
  String get analysisMaxGrade => 'Tanjakan tercuram';

  @override
  String get analysisClimbRate => 'Laju tanjakan';

  @override
  String get analysisJamCostTitle => 'Biaya kena macet (perkiraan)';

  @override
  String get analysisJamFuel => 'Bensin terbakar saat diam';

  @override
  String get analysisJamMoney => 'Biaya';

  @override
  String get chartLeanBalance => 'Keseimbangan rebah kiri/kanan';

  @override
  String get chartSpeedByHour => 'Kecepatan jalan menurut jam mulai';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Paling cepat kalau mulai jam $fast, paling lambat jam $slow';
  }

  @override
  String get chartHarshPer100Km => 'Manuver kasar per 100 km';

  @override
  String get sensorCheckAction => 'Cek sensor';

  @override
  String sensorCheckScore(int score) {
    return 'Kesehatan sensor $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'GPS belum terkunci. Cek izin lokasi dan pindah ke luar ruangan.';

  @override
  String sensorCheckGps(int meters) {
    return 'Akurasi GPS $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Sensor gerak berfungsi';

  @override
  String get sensorCheckImuMissing => 'Tidak ada data sensor gerak';

  @override
  String get sensorCheckBatteryOk =>
      'Pengaturan baterai mengizinkan rekaman di latar belakang';

  @override
  String get sensorCheckBatteryLimited =>
      'Pengoptimalan baterai mungkin menghentikan rekaman di latar belakang';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Laporan PDF';

  @override
  String get rideReportTitle => 'Laporan ride ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'Lokasi akurat mati. Nyalakan di Pengaturan untuk merekam ride.';

  @override
  String get autoTrackingChannelName => 'Rekaman ride';

  @override
  String get autoTrackingChannelDesc =>
      'Muncul saat ThrottleIQ merekam ride atau memantaunya.';

  @override
  String get autoTrackingWatchingNotification => 'Memantau ride';

  @override
  String get indriyoNoSignal => 'TIDAK ADA SINYAL KAMERA';

  @override
  String get indriyoMirrorOnly => 'HANYA SPION - TANPA PERINGATAN';

  @override
  String statsShareGetApp(String link) {
    return 'Dapatkan ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Keluarkan $name dari ride ini?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Dia tidak bisa lagi melihat posisi grup, dan tidak bisa gabung lagi ke ride ini dengan kodenya.';

  @override
  String get groupRideEndForAllTitle => 'Akhiri riding bareng untuk semua?';

  @override
  String get groupRideEndForAllBody =>
      'Kamu yang memulai ride ini, jadi kalau kamu keluar, ride berakhir untuk seluruh grup dan kodenya tidak berlaku lagi. Ride kamu sendiri tetap direkam.';

  @override
  String notifFollowedYou(String name) {
    return '$name mulai mengikutimu';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name mengajakmu riding bareng';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name gabung ke ride kamu';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count lagi riding';
  }

  @override
  String get deleteReplyQuestion => 'Hapus balasan?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count balasan',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Tempat ditambahkan';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Telepon $number (darurat)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'Saya butuh bantuan. Lokasi terakhir saya yang diketahui, $minutes mnt lalu: $link';
  }

  @override
  String get privacyPolicy => 'Kebijakan privasi';

  @override
  String get privacyPolicySubtitle =>
      'Apa yang kami simpan, siapa yang melihatnya, dan cara menghapusnya';

  @override
  String get byContinuingYouAgree =>
      'Dengan melanjutkan, kamu menyetujui aturan komunitas dan kebijakan privasi.';

  @override
  String get forgotPassword => 'Lupa kata sandi?';

  @override
  String passwordResetSent(String email) {
    return 'Kalau $email punya akun, link reset kata sandi sedang dikirim. Cek inbox dan folder spam.';
  }

  @override
  String get deleteAccountExplain =>
      'Ini tidak bisa dibatalkan. Kamu mungkin diminta masuk lagi.\n\nDihapus sekarang: login kamu, semua yang ada di HP ini, serta ride dan jejak GPS di cloud, ride yang dibagikan, motor, catatan perawatan dan bensin, rute tersimpan, kontak darurat, kartu medis, daftar mengikuti, notifikasi, dan link live. Profilmu disembunyikan.\n\nTidak dihapus sekarang: postingan dan balasan forum, komentar, ulasan, tempat, pesan, riding bareng, foto yang diunggah, catatan kecelakaan, badge, serta data profil dan username kamu. Semua ini, dan apa pun yang belum bisa dihapus saat ini, dihapus secara manual dalam 30 hari kalau kamu kirim email ke hello@blankframe.tech dari alamat yang kamu pakai saat mendaftar.';

  @override
  String bugReportSendTo(String email) {
    return 'Kirim laporan ke $email.';
  }

  @override
  String get timeAgoJustNow => 'baru saja';

  @override
  String timeAgoSeconds(String count) {
    return '$count dtk lalu';
  }

  @override
  String timeAgoMinutes(String count) {
    return '$count mnt lalu';
  }

  @override
  String timeAgoHours(String count) {
    return '$count jam lalu';
  }

  @override
  String timeAgoDays(String count) {
    return '$count hari lalu';
  }

  @override
  String get thisIsEbike => 'Ini motor listrik';

  @override
  String get checkHintFuel =>
      'mis. RON 95, Shell V-Power, kapasitas tangki 14L';

  @override
  String get checkHintOilChange => 'mis. Motul 7100 10W-40 Synthetic (1,2L)';

  @override
  String get checkHintOilFilter => 'mis. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'mis. Depan: 110/70 R17 (DOT 2423), Belakang: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'mis. DID 520 X-Ring (114 mata), pasta rantai Motul';

  @override
  String get checkHintChainTension => 'mis. kendur 25-30 mm di standar samping';

  @override
  String get checkHintBrakeFluid => 'mis. minyak rem Motul DOT 5.1 / DOT 4';

  @override
  String get checkHintFrontPads => 'mis. Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'mis. Kampas belakang Nissin OEM';

  @override
  String get checkHintSparkPlug => 'mis. NGK CPR8EA-9, celah 0,8-0,9 mm';

  @override
  String get checkHintBattery => 'mis. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'mis. Motul Motocool Expert 50:50 Premix';

  @override
  String get checkHintAirFilter =>
      'mis. filter udara BMC / K&N yang bisa dicuci';

  @override
  String get checkHintOther =>
      'mis. Merek, spek, nomor part, tanggal produksi, catatan...';

  @override
  String get placeAddedOnRideMap =>
      'Kamera kecepatan ditambahkan. Muncul di peta ride.';

  @override
  String rideShareText(String link) {
    return 'Lihat ride ini di ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Pindai untuk melihat ride ini';
}
