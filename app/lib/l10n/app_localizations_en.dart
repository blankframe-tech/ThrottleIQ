// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get suggestedForYou => 'Suggested for you';

  @override
  String get showMore => 'Show more';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get riderFallbackName => 'Rider';

  @override
  String get appearanceSection => 'Appearance';

  @override
  String get languageSection => 'Language';

  @override
  String get languageSystemLabel => 'System default';

  @override
  String get languageSystemDescription => 'Follow your phone';

  @override
  String get emergencyContactsSection => 'Emergency Contacts';

  @override
  String get emergencyContactsDescription =>
      'Used on your SafeQR card and the Emergency button in Simple mode. ThrottleIQ does not detect crashes or alert anyone yet.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ does not yet alert these contacts automatically.';

  @override
  String get emergencyContactsAckTitle => 'Contacts aren\'t alerted yet';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ saved this contact, but it can\'t send them an SMS or email after a crash yet. Until it can, tell someone your route before you ride.';

  @override
  String get emergencyContactsAckAction => 'I understand';

  @override
  String get emergencyContactsEmpty =>
      'No contacts yet — add someone you trust.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Could not load contacts: $error';
  }

  @override
  String get addAction => 'Add';

  @override
  String get cancelAction => 'Cancel';

  @override
  String get addEmergencyContactTitle => 'Add Emergency Contact';

  @override
  String get contactNameField => 'Name';

  @override
  String get contactPhoneField => 'Phone';

  @override
  String get contactEmailFieldOptional => 'Email (optional)';

  @override
  String get signOutAction => 'Sign Out';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Rides';

  @override
  String get navRecordLabel => 'Record';

  @override
  String get navPlacesLabel => 'Places';

  @override
  String get navProfileLabel => 'Profile';

  @override
  String get bikePickerSheetTitle => 'Riding today';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rides',
      one: '1 ride',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Change';

  @override
  String get ridesStatLabel => 'Rides';

  @override
  String get kilometresStatLabel => 'Kilometres';

  @override
  String get dayStreakStatLabel => 'Day streak';

  @override
  String get rideNotFoundMessage => 'Ride not found';

  @override
  String get niceRideGreeting => 'Nice ride!';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Nice ride, $name!';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'duration';

  @override
  String get avgSpeedStatLabel => 'avg';

  @override
  String get maxSpeedStatLabel => 'max';

  @override
  String get movingStatLabel => 'moving';

  @override
  String get jamStatLabel => 'in jam';

  @override
  String get scoreSmoothLabel => 'Smooth op.';

  @override
  String get scoreSteadyLabel => 'Steady';

  @override
  String get scoreAggressiveLabel => 'Aggressive';

  @override
  String get speedBandIdleLabel => 'Idle';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Brisk';

  @override
  String get speedBandHardLabel => 'Hard';

  @override
  String get speedOutlierTitle => 'Faster than usual here';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'You hit $riderKmh km/h on part of this ride — riders here are usually around $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'You hit $riderMph mph on part of this ride — riders here are usually around $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Riding score';

  @override
  String get outOf100Label => 'out of 100';

  @override
  String get hardBrakesStatLabel => 'hard brakes';

  @override
  String get rapidAccelStatLabel => 'rapid accel';

  @override
  String get highJerkStatLabel => 'high jerk';

  @override
  String get routeSectionLabel => 'Route';

  @override
  String get saveAndDoneAction => 'Save & done';

  @override
  String get shareAction => 'Share';

  @override
  String get rideReplayPlay => 'Play ride replay';

  @override
  String get rideReplayPause => 'Pause ride replay';

  @override
  String get exportJsonAction => 'Export JSON';

  @override
  String get exportGpxAction => 'Export GPX';

  @override
  String get exportCsvAction => 'Export CSV';

  @override
  String get exportFailedMessage => 'Export failed';

  @override
  String get telemetrySectionLabel => 'Telemetry';

  @override
  String get ridingPaceLabel => 'Avg moving speed';

  @override
  String get movingStoppedLabel => 'Moving / stopped';

  @override
  String get routeGpsDetailsLabel => 'Route GPS Details';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count track points',
      one: '1 track point',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Start';

  @override
  String get finishPointLabel => 'Finish';

  @override
  String get exploreFullRouteAction => 'Explore Full Route on Map';

  @override
  String get saveAsRouteAction => 'Save as Route';

  @override
  String get mapExpandHintLabel => 'Tap map to expand';

  @override
  String get elevationGainLabel => 'Elevation Gain';

  @override
  String get elevationLossLabel => 'Elevation Loss';

  @override
  String get elevationProfileLabel => 'Elevation Profile';

  @override
  String get speedProfileLabel => 'Speed Profile';

  @override
  String get rideExportShareSubject => 'ThrottleIQ ride export';

  @override
  String get autoTrackingTileTitle => 'Detect rides automatically';

  @override
  String get autoTrackingTileSubtitle =>
      'Logs a ride without you tapping start. Uses about 3–5% battery a day when you are not riding.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Turn on location services to let ThrottleIQ detect rides.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'Location permission is required to detect rides. Tap SETTINGS, open Location, choose \"Always\" (Android: \"Allow all the time\"), then come back and turn this on again.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ needs background location to detect rides. Tap SETTINGS, open Location, choose \"Always\" (Android: \"Allow all the time\"), then come back and turn this on again.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Could not start background tracking on this device.';

  @override
  String get bikeConfirmationTitle => 'Which bike was this?';

  @override
  String get bikeConfirmationBody =>
      'We detected this ride automatically and logged it to your active bike. Confirm so your service reminders stay accurate.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Ride updated.';

  @override
  String get notAMotorcycleRideAction => 'Not a motorcycle ride';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Not a motorcycle ride?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'This deletes the ride and takes its distance back off the bike, so service reminders stay accurate. Its shared post, if any, is removed too. This can\'t be undone.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Logged to $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Change bike';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Group';

  @override
  String get rideModeInviteFriendsAction => 'Invite friends';

  @override
  String get rideModeJoinByCodeAction => 'Join with a code';

  @override
  String get joinRideByCodeTitle => 'Join a ride';

  @override
  String get joinRideByCodeSubtitle =>
      'Enter the 6-character code the ride\'s creator shared with you.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Join';

  @override
  String get joinRideCodeInvalidFormat =>
      'That doesn\'t look like a valid code.';

  @override
  String get joinRideGenericError =>
      'Couldn\'t join that ride. Check the code and try again.';

  @override
  String get shareRideCodeButtonTooltip => 'Share ride code';

  @override
  String get shareRideCodeTitle => 'Share this ride\'s code';

  @override
  String get shareRideCodeSubtitle =>
      'Anyone with this code can join while the ride is active.';

  @override
  String get shareRideCodeCopyAction => 'Copy code';

  @override
  String get shareRideCodeShareAction => 'Share';

  @override
  String get shareRideCodeCopied => 'Code copied to clipboard';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Join my ThrottleIQ ride \"$rideName\" — use code $code to hop in!';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'A scannable medical-info card for first responders';

  @override
  String get safeQrIntro =>
      'Anyone can scan this with a phone camera — no app or account needed on their end. Fill in what you\'d want a first responder or traffic police to know.';

  @override
  String get safeQrEmptyStateHint =>
      'Add your blood group below to generate your card';

  @override
  String get safeQrMedicalInfoSection => 'Medical info';

  @override
  String get safeQrBloodGroupField => 'Blood group';

  @override
  String get safeQrBloodGroupHint => 'e.g. O+';

  @override
  String get safeQrAllergiesField => 'Allergies';

  @override
  String get safeQrConditionsField => 'Medical conditions';

  @override
  String get safeQrMedicationsField => 'Current medications';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (your first emergency contact) is included automatically.';
  }

  @override
  String get safeQrNoContactNote =>
      'Add an emergency contact above to include it on this card automatically.';

  @override
  String get safeQrSaveAction => 'Save';

  @override
  String get safeQrSavedMessage => 'SafeQR info saved.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Saved privately to your account, so it comes back after a reinstall or on a new phone. Only you can see it until someone scans the QR.';

  @override
  String get safeQrShareImageAction => 'Save or share QR image';

  @override
  String get myQrTitle => 'My QR code';

  @override
  String get myQrIntro =>
      'Riders who scan this code follow you. It works with ThrottleIQ\'s scanner or any phone camera.';

  @override
  String get myQrShareAction => 'Share';

  @override
  String get myQrSaveAction => 'Save image';

  @override
  String myQrShareText(String link) {
    return 'Follow me on ThrottleIQ: $link';
  }

  @override
  String get myQrSaved => 'QR code saved to your photos.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ can\'t save to your photos. Allow photo access in Settings.';

  @override
  String get myQrImageFailed => 'Couldn\'t create your QR code image.';

  @override
  String get scanQrAction => 'Scan QR';

  @override
  String get scanQrTitle => 'Scan a rider\'s QR';

  @override
  String get scanQrHint =>
      'Point the camera at another rider\'s ThrottleIQ QR code to follow them.';

  @override
  String get scanQrTorch => 'Flashlight';

  @override
  String get scanQrCameraDenied =>
      'Camera access is off. Allow it in Settings to scan QR codes.';

  @override
  String get scanQrCameraError => 'The camera couldn\'t start.';

  @override
  String followLinkFollowed(String name) {
    return 'You\'re now following $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'You already follow $name.';
  }

  @override
  String get followLinkSelf => 'That\'s your own QR code.';

  @override
  String get followLinkInvalid => 'That isn\'t a ThrottleIQ rider code.';

  @override
  String get followLinkSignInFirst => 'Sign in to finish following this rider.';

  @override
  String get followLinkFailed =>
      'Couldn\'t follow this rider. Check your connection and try again.';

  @override
  String get safeQrShareImageFailed => 'Couldn\'t create the QR image.';

  @override
  String get weatherUnavailableTooltip =>
      'Weather data unavailable for this ride';

  @override
  String get weatherUnavailableLabel => 'Weather unavailable';

  @override
  String get overspeedSettingTitle => 'Overspeed Warning Limit';

  @override
  String get overspeedSettingSubtitle =>
      'Haptic and visual alert when exceeding this speed';

  @override
  String get alertFlashSettingTitle => 'Flash the map on alerts';

  @override
  String get alertFlashSettingSubtitle =>
      'Tints the ride screen on hard braking, overspeed and fatigue';

  @override
  String get iosAutoTrackingAdvisory =>
      'For uninterrupted ride detection on iOS, keep ThrottleIQ in the background rather than force-closing it from the app switcher.';

  @override
  String get recentDetectionsTitle => 'Auto-Detection History';

  @override
  String get recentDetectionsSubtitle =>
      'Review recent trips recorded or discarded by auto-tracking';

  @override
  String get recentDetectionsEmpty => 'No recent auto-detections logged yet.';

  @override
  String get rejectionTooShort => 'Trip distance was too short';

  @override
  String get rejectionTooSlow => 'Speed was too low to classify as a ride';

  @override
  String get rejectionTooFewFixes => 'Not enough GPS fixes captured';

  @override
  String get rejectionNoMovement => 'No vehicle movement detected';

  @override
  String get rideAlertHardBraking => 'Ease on the brakes';

  @override
  String get rideAlertRapidAccel => 'Smooth on the throttle';

  @override
  String get rideAlertOverspeed => 'Watch your speed';

  @override
  String get rideAlertFatigue => 'Time for a break';

  @override
  String get liveShareAgainAction => 'Share link again';

  @override
  String get liveShareStopAction => 'Stop sharing now';

  @override
  String get liveShareStopDescription =>
      'The link stops working. Your ride keeps recording.';

  @override
  String get email => 'Email';

  @override
  String get emailRequired => 'Email required';

  @override
  String get invalidEmail => 'Invalid email';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get passwordTooShort => 'Password too short';

  @override
  String get signIn => 'Sign In';

  @override
  String get orDivider => 'or';

  @override
  String get continueWithGoogle => 'Continue with Google';

  @override
  String get noAccountPrompt => 'Don\'t have an account? ';

  @override
  String get signUp => 'Sign Up';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get signInSubtitle => 'Sign in to continue tracking your rides';

  @override
  String get startRide => 'Start a Ride';

  @override
  String get autoTracking => 'Auto Tracking';

  @override
  String get maintenance => 'Maintenance';

  @override
  String get thatUsernameTakenTry => 'That username is taken — try another.';

  @override
  String errorWithDetail(Object e) {
    return 'Error: $e';
  }

  @override
  String get whatShouldWeCall => 'What should we call you?';

  @override
  String get addFirstBike => 'Add your first bike';

  @override
  String get nameHandleSoCommunity =>
      'Your name and @handle so the community can find you.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ tracks rides and maintenance per bike.';

  @override
  String get continueAction => 'Continue →';

  @override
  String get addBikeTakeTour => 'Add bike & take the tour';

  @override
  String get backArrow => '← Back';

  @override
  String get skipNow => 'Skip for now';

  @override
  String get fullName => 'Full Name *';

  @override
  String get eGRahimHossain => 'e.g. Rahim Hossain';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get username => 'Username *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Letters, numbers, underscore · 3–20 chars';

  @override
  String get n320CharactersLetters =>
      '3-20 characters: letters, numbers, underscore';

  @override
  String get brand => 'Brand *';

  @override
  String get model => 'Model *';

  @override
  String get year => 'Year';

  @override
  String get engineCc => 'Engine CC';

  @override
  String get exitDemo => 'Exit demo';

  @override
  String get yourInfo => 'Your Info';

  @override
  String get yourBike => 'Your Bike';

  @override
  String get featureTour => 'Feature Tour';

  @override
  String get createAccount => 'Create Account';

  @override
  String get back => 'Back';

  @override
  String get joinThrottleiq => 'Join ThrottleIQ';

  @override
  String get trackEveryRideRemember => 'Track every ride, remember every mile';

  @override
  String get n6Characters => '6+ characters';

  @override
  String get min6Characters => 'Min 6 characters';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get signUpWithGoogle => 'Sign up with Google';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get rideSmarterTrackDeeper => 'Ride smarter. Track deeper.';

  @override
  String get skipTour => 'Skip tour';

  @override
  String get addBike => 'Add Bike';

  @override
  String get active => 'ACTIVE';

  @override
  String get distance => 'DISTANCE';

  @override
  String get directions => 'Directions';

  @override
  String get backTour => 'Back to Tour';

  @override
  String get next => 'Next →';

  @override
  String get closeGuide => 'Close guide';

  @override
  String get throttleiqLiveRide => 'ThrottleIQ live ride';

  @override
  String get liveSharingStopped => 'Live sharing stopped';

  @override
  String get discardThisRide => 'Discard this ride?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance over $duration will be deleted. This ride will not be saved to your history and cannot be recovered.';
  }

  @override
  String get keepRecording => 'Keep recording';

  @override
  String get discard => 'Discard';

  @override
  String get liveSharing => 'Live sharing on';

  @override
  String get turnShareLiveLocation => 'Turn on & share live location';

  @override
  String get distanceLabel => 'Distance';

  @override
  String get avgSpeed => 'Avg Speed';

  @override
  String get confidence => 'Confidence';

  @override
  String get resume => 'Resume';

  @override
  String get pause => 'Pause';

  @override
  String get endRide => 'End Ride';

  @override
  String get discardRide => 'Discard ride';

  @override
  String get rideKeptFromLast => 'Ride kept from last time';

  @override
  String get resumeCarryDiscardIt =>
      'Resume to carry on, or discard it to start fresh.';

  @override
  String get crashDetected => 'CRASH DETECTED';

  @override
  String get okEmergencyContactsWill =>
      'Are you OK? If you don\'t answer before the timer ends, the ride is saved as a possible crash. ThrottleIQ does not contact anyone for you.';

  @override
  String get seconds => 'seconds';

  @override
  String get imOk => 'I\'M OK';

  @override
  String get brakeCaps => 'BRAKE';

  @override
  String get accelCaps => 'ACCEL';

  @override
  String get turnOnLocation => 'Turn on Location';

  @override
  String get openAppSettings => 'Open App Settings';

  @override
  String get reportProblem => 'Report a Problem';

  @override
  String get noBikeYet => 'No bike yet';

  @override
  String get addBikeRideThrottleiq =>
      'Add the bike you ride and ThrottleIQ can start tracking it.';

  @override
  String get addABike => 'Add a bike';

  @override
  String get backgroundLocation => 'Background location';

  @override
  String get backgroundLocationRationale =>
      'With \"Detect rides automatically\" on, ThrottleIQ collects your location to detect and record your rides, even when the app is closed or not in use. It watches for motion first and turns GPS on only once you are moving in a vehicle. The next screen asks for \"Allow all the time\" location access. You can turn this off at any time in Settings.';

  @override
  String get notNow => 'Not now';

  @override
  String get continueLabel => 'Continue';

  @override
  String get turnOnCaps => 'TURN ON';

  @override
  String get settingsCaps => 'SETTINGS';

  @override
  String get close => 'Close';

  @override
  String get fetchingRoute => 'Fetching route…';

  @override
  String get routeNotAvailable => 'Route not available';

  @override
  String get zoomIn => 'Zoom In';

  @override
  String get zoomOut => 'Zoom Out';

  @override
  String get recenterRoute => 'Recenter Route';

  @override
  String get fullscreenMap => 'Fullscreen Map';

  @override
  String get rideRecorded => 'Ride Recorded';

  @override
  String get unknownDate => 'Unknown date';

  @override
  String get savedCaps => 'SAVED';

  @override
  String get discardedCaps => 'DISCARDED';

  @override
  String get briefTripNotClassified => 'Brief trip not classified as ride';

  @override
  String get activeHours => 'Active hours';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Only watching for rides between $startMinutes and $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Watching for rides all day.';

  @override
  String get fromLabel => 'From';

  @override
  String get untilLabel => 'Until';

  @override
  String get startTimeMustBe => 'The start time must be before the end time.';

  @override
  String get endRideQuestion => 'End ride?';

  @override
  String get rideWillBeSaved => 'Your ride will be saved.';

  @override
  String get shareRideAfterSaving => 'Share ride after saving';

  @override
  String get keepRiding => 'Keep riding';

  @override
  String endRideCutIdle(String time) {
    return 'End at $time, when the bike stopped';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Leaves out the last $minutes min off the bike.';
  }

  @override
  String get endRidePressHold => 'End ride. Press and hold.';

  @override
  String get keepHolding => 'Keep holding…';

  @override
  String get holdEndRide => 'Hold to end ride';

  @override
  String get startRidePressHold => 'Start ride. Press and hold.';

  @override
  String get goCaps => 'GO';

  @override
  String get holdCaps => 'HOLD';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ is recording your ride in the background';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ detected a ride and is recording it';

  @override
  String get rideRecordingActive => 'Ride Recording Active';

  @override
  String get rideDetected => 'Ride Detected';

  @override
  String get recordingLocationOff =>
      'Location is turned off. Turn on Location Services to start a ride.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ needs location permission to track your ride. Grant it in Settings.';

  @override
  String get addBikeBeforeRecording =>
      'Please add a bike before recording a ride.';

  @override
  String get recordingStartFailed =>
      'Couldn\'t start the ride. Please try again.';

  @override
  String get aRider => 'A rider';

  @override
  String get followUnnamedRider => 'this rider';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Live positions unavailable: $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'Location permission is off — the group can\'t see you. You can still see them.';

  @override
  String locationUnavailable(Object e) {
    return 'Location unavailable: $e';
  }

  @override
  String get leaveGroupRide => 'Leave group ride?';

  @override
  String get othersStopSeeingPosition =>
      'The others stop seeing your position. Your own ride recording keeps running — end it from the ride screen.';

  @override
  String get stay => 'Stay';

  @override
  String get leave => 'Leave';

  @override
  String couldntLeave(Object e) {
    return 'Couldn\'t leave: $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'Microphone access is off — you can still hear the group.';

  @override
  String couldntStartRecording(Object e) {
    return 'Couldn\'t start recording: $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Couldn\'t send voice note: $e';
  }

  @override
  String get groupRide => 'Group ride';

  @override
  String get thisGroupRideNo => 'This group ride no longer exists.';

  @override
  String get recordingReleaseSend => 'Recording — release to send';

  @override
  String playing(Object note) {
    return 'Playing $note…';
  }

  @override
  String get holdTalk => 'Hold to talk';

  @override
  String get unmuteVoiceNotes => 'Unmute voice notes';

  @override
  String get muteVoiceNotes => 'Mute voice notes';

  @override
  String get nobodyThisRideYet => 'Nobody is on this ride yet.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Riding — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Invited — $pendingCount waiting';
  }

  @override
  String get hasntJoinedYet => 'Hasn\'t joined yet';

  @override
  String get groupRideNoPosition => 'no position yet';

  @override
  String get groupRidePositionAgeUnknown => 'position age unknown';

  @override
  String groupRideLastSeen(String ago) {
    return 'last seen $ago';
  }

  @override
  String get groupRideShowEveryone => 'Show everyone on the map';

  @override
  String you(Object userName) {
    return '$userName (you)';
  }

  @override
  String get waitingFirstPosition => 'Waiting for the first position…';

  @override
  String get deleteSharedRide => 'Delete shared ride?';

  @override
  String get thisRemovesItFrom =>
      'This removes it from the feed for everyone. Your local ride history is unaffected.';

  @override
  String get sharedRideDeleteFailed =>
      'Couldn\'t delete the shared ride. Check your connection and try again.';

  @override
  String get sharedPostNotRemoved =>
      'Ride deleted, but its shared post couldn\'t be removed. Delete it from My Shared Rides when you\'re online.';

  @override
  String get delete => 'Delete';

  @override
  String get mySharedRides => 'My Shared Rides';

  @override
  String get haventSharedAnyRides => 'You haven\'t shared any rides yet';

  @override
  String get pinToProfile => 'Pin to profile';

  @override
  String get unpinFromProfile => 'Unpin from profile';

  @override
  String get pinnedRidesHeading => 'Pinned';

  @override
  String get longestRideStat => 'longest ride';

  @override
  String get dayStreakStat => 'day streak';

  @override
  String pinLimitReached(int count) {
    return 'You can pin up to $count rides';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Couldn\'t update pins: $error';
  }

  @override
  String get sharedRidesHeading => 'Shared rides';

  @override
  String get noSharedRidesYet => 'No shared rides yet';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotificationsYet => 'No notifications yet';

  @override
  String couldntJoinRide(Object e) {
    return 'Couldn\'t join the ride: $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · tap to join';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · tap to view';
  }

  @override
  String get anyoneThrottleiq => 'Anyone on ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Includes people who follow you later. Following doesn\'t need your approval.';

  @override
  String get routeEndsHiddenNote =>
      'The map hides the area around where your ride starts and ends, but the hidden area is approximate, not an exact boundary.';

  @override
  String get ridersFollowEachOther => 'Riders you follow each other';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'You can add up to $maxRidePhotos photos. Remove one to add another.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return 'Only $maxRidePhotos photos per ride — kept the first $remaining.';
  }

  @override
  String get rideShared => 'Ride shared';

  @override
  String get savedWellPostIt =>
      'Saved — we\'ll post it when you\'re back online';

  @override
  String failedShareRide(Object e) {
    return 'Failed to share ride: $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Add up to $maxRidePhotos ride or bike photos';
  }

  @override
  String get shareRide => 'Share ride';

  @override
  String get saySomethingAboutThis => 'Say something about this ride';

  @override
  String get sharePreviewLabel => 'How it will look';

  @override
  String get photosOptional => 'Photos (optional)';

  @override
  String get whoCanSeeThis => 'Who can see this';

  @override
  String get saveAsRoute => 'Save as route';

  @override
  String get routeSavedMyRoutes => 'Route saved to My Routes!';

  @override
  String failedPostComment(Object e) {
    return 'Failed to post comment: $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Vote failed: $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Could not save route: $e';
  }

  @override
  String get rideDetails => 'Ride Details';

  @override
  String get rideNotFoundRemoved => 'Ride not found or removed';

  @override
  String get reportRide => 'Report Ride';

  @override
  String get noGpsTrackAvailable => 'No GPS track available for this ride';

  @override
  String get speedPerformanceDetails => 'Speed & Performance Details';

  @override
  String get maxSpeed => 'Max Speed';

  @override
  String get duration => 'Duration';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount track points',
      one: '1 track point',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Start: ';

  @override
  String get finishColon => 'Finish: ';

  @override
  String get ridePhotos => 'Ride Photos';

  @override
  String get upvote => 'Upvote';

  @override
  String get downvote => 'Downvote';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments comments',
      one: '1 comment',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'No comments yet. Be the first to comment!';

  @override
  String get addComment => 'Add a comment...';

  @override
  String get send => 'Send';

  @override
  String get searchRidersForums => 'Search riders and forums';

  @override
  String get messages => 'Messages';

  @override
  String get feed => 'Feed';

  @override
  String get forums => 'Forums';

  @override
  String get peopleTabLabel => 'People';

  @override
  String get ridingNowSectionTitle => 'RIDING NOW';

  @override
  String get searchRidersHint => 'Search riders by name or @username';

  @override
  String get notFollowingAnyoneYet =>
      'You\'re not following anyone yet. Search above to find riders.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Nothing found for \"$query\".\nTry a name, a @username, an email, or a forum name.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Couldn\'t search riders: $error';
  }

  @override
  String get noRidersMatchThat => 'No riders match that.';

  @override
  String couldntSearchForums(Object error) {
    return 'Couldn\'t search forums: $error';
  }

  @override
  String get noForumsMatchThat => 'No forums match that.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount followers',
      one: '1 follower',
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
  String get nothingFromRidersYet => 'Nothing from your riders yet';

  @override
  String get noRidesYet => 'No rides yet';

  @override
  String get searchRidersAboveFollow =>
      'Search for riders above and follow them to fill this in.';

  @override
  String get shareRideFromIts =>
      'Share a ride from its summary screen to get things started.';

  @override
  String get tryAgain => 'Try again';

  @override
  String get youreAllCaughtUp => 'You\'re all caught up';

  @override
  String get details => 'Details';

  @override
  String get noCommentsYet => 'No comments yet';

  @override
  String get following => 'Following';

  @override
  String get follow => 'Follow';

  @override
  String get rideWithFriends => 'Ride with friends';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends selected';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Pick $minGroupRideFriends–$maxGroupRideFriends riders. Your ride starts recording right away; they join from their notifications.';
  }

  @override
  String get usernameEmail => 'Name, @username or email';

  @override
  String get startGroupRide => 'Start group ride';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Start group ride with $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Search by name, @username or email';

  @override
  String get noRidersFound => 'No riders found';

  @override
  String inviterGroupRide(Object inviterName) {
    return '$inviterName\'s group ride';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Couldn\'t start the group ride: $e';
  }

  @override
  String get signCreateForum => 'Sign in to create a forum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Could not create the forum: $e';
  }

  @override
  String get createForum => 'Create a forum';

  @override
  String get eGSundayBreakfast => 'e.g. Sunday Breakfast Rides';

  @override
  String get descriptionOptional => 'Description (optional)';

  @override
  String get whatsThisForumAbout => 'What\'s this forum about?';

  @override
  String get youllBeAbleModerate =>
      'You\'ll be able to moderate posts here and add other riders as maintainers.';

  @override
  String get create => 'Create';

  @override
  String failedPostReply(Object e) {
    return 'Failed to post reply: $e';
  }

  @override
  String get post => 'Post';

  @override
  String get postNotFound => 'Post not found';

  @override
  String get noRepliesYetBe => 'No replies yet — be the first to help out.';

  @override
  String get writeReply => 'Write a reply...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Unfollow';

  @override
  String get manageMaintainers => 'Manage maintainers';

  @override
  String get newPost => 'New post';

  @override
  String get noPostsYet => 'No posts yet';

  @override
  String get beFirstAskQuestion =>
      'Be the first to ask a question or share something.';

  @override
  String get title => 'Title';

  @override
  String get titleRequired => 'Title is required';

  @override
  String get whatsGoing => 'What\'s going on?';

  @override
  String get saySomethingBeforePosting => 'Say something before posting';

  @override
  String get couldntRecordVoteCheck =>
      'Couldn\'t record your vote — check your connection and try again.';

  @override
  String get deletePostQuestion => 'Delete post?';

  @override
  String get thisRemovesPostIts =>
      'This removes the post and its replies from the forum. It cannot be undone.';

  @override
  String couldNotDelete(Object e) {
    return 'Could not delete: $e';
  }

  @override
  String get deletePost => 'Delete post';

  @override
  String get reportPost => 'Report Post';

  @override
  String fromUser(Object displayName) {
    return 'from $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Could not update maintainers: $e';
  }

  @override
  String get maintainers => 'Maintainers';

  @override
  String get maintainersCanDeletePosts =>
      'Maintainers can delete posts and replies in this forum.';

  @override
  String get noMaintainersYet => 'No maintainers yet.';

  @override
  String get remove => 'Remove';

  @override
  String get addByRiderUid => 'Add by rider UID';

  @override
  String couldNotOpenForum(Object e) {
    return 'Could not open forum: $e';
  }

  @override
  String get yourBikes => 'Your bikes';

  @override
  String get addBikeGarageSee =>
      'Add a bike to your garage to see its forum here.';

  @override
  String get riderForums => 'Rider forums';

  @override
  String get noRiderMadeForums =>
      'No rider-made forums yet. Create the first one.';

  @override
  String get findForum => 'Find a forum';

  @override
  String get searchBrandEG => 'Search a brand, e.g. Yamaha';

  @override
  String get searchForums => 'Search forums';

  @override
  String get brands => 'Brands';

  @override
  String get topics => 'Topics';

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
      other: '$followerCount followers',
      one: '1 follower',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Notification settings';

  @override
  String get newMessage => 'New message';

  @override
  String get newMessageTitle => 'New Message';

  @override
  String get noMessagesYet => 'No messages yet';

  @override
  String get startConversation => 'Start a Conversation';

  @override
  String get loading => 'Loading...';

  @override
  String get sayHi => 'Say hi!';

  @override
  String get searchRiderByUsername =>
      'Search rider by name, @username or email...';

  @override
  String noRidersFoundFor(Object text) {
    return 'No riders found for \"$text\"';
  }

  @override
  String get retry => 'Retry';

  @override
  String get chat => 'Chat';

  @override
  String get cantMessageThisRider => 'You can\'t message this rider';

  @override
  String get deletedRider => 'Deleted rider';

  @override
  String get chatPeerDeleted => 'This rider deleted their account';

  @override
  String get messageDeleted => 'Message deleted';

  @override
  String get messageHint => 'Message...';

  @override
  String get spamMisleading => 'Spam or misleading';

  @override
  String get harassmentBullying => 'Harassment or bullying';

  @override
  String get hateSpeech => 'Hate speech';

  @override
  String get inappropriateContent => 'Inappropriate content';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Report submitted successfully. We will review it shortly.';

  @override
  String failedSubmitReport(Object e) {
    return 'Failed to submit report: $e';
  }

  @override
  String get report => 'Report';

  @override
  String get whyReportingThis => 'Why are you reporting this?';

  @override
  String get reportReviewPromise =>
      'A person reads every report within 24 hours. Your name is not shown to the rider you report.';

  @override
  String get communityRules => 'Community rules';

  @override
  String get additionalDetailsOptional => 'Additional details (optional)';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get audiencePublic => 'Public';

  @override
  String get audienceFollowers => 'Followers';

  @override
  String get audienceMutual => 'Mutual';

  @override
  String get selfHarm => 'Self-harm';

  @override
  String get otherReason => 'Other';

  @override
  String followMyRideLive(String url) {
    return 'Follow my ride live: $url';
  }

  @override
  String get logServiceTitle => 'Log Service';

  @override
  String get serviceType => 'Service Type';

  @override
  String get whatDidService => 'What did you service? *';

  @override
  String get eGRadiatorFlush => 'e.g. Radiator flush';

  @override
  String get nameService => 'Name the service';

  @override
  String get odometerKm => 'Odometer (km) *';

  @override
  String get requiredField => 'Required';

  @override
  String get invalidNumber => 'Invalid number';

  @override
  String get odometerSyncFailed =>
      'Couldn\'t sync the odometer. Please try again.';

  @override
  String get visitSaveFailed => 'Couldn\'t save the visit. Please try again.';

  @override
  String get costOptional => 'Cost (optional)';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String configuredSpec(Object specNote) {
    return 'Configured spec: $specNote';
  }

  @override
  String get eGOctane95 => 'e.g. Octane 95, 12L fill-up, pump near home...';

  @override
  String get eGUsedMotul => 'e.g. Used Motul 10W40...';

  @override
  String insertSpec(Object specNote) {
    return 'Insert spec: $specNote';
  }

  @override
  String get saveServiceLog => 'Save Service Log';

  @override
  String get yourMotorcycle => 'Your Motorcycle';

  @override
  String get setupMaintenance => 'Setup Maintenance';

  @override
  String get editTrackedChecks => 'Edit Tracked Checks';

  @override
  String get skip => 'Skip';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'What would you like to track for $bikeName?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Select the components you want ThrottleIQ to monitor. We will calculate wear based on your odometer and notify you before services are due.';

  @override
  String get recommended => 'Recommended';

  @override
  String get selectAll => 'Select All';

  @override
  String get clear => 'Clear';

  @override
  String trackChecks(Object enabledCount) {
    return 'Track $enabledCount Checks';
  }

  @override
  String get savePreferences => 'Save Preferences';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory of $categoryItemsCount active';
  }

  @override
  String get noActiveBike => 'No active bike';

  @override
  String get addMotorcycleGarageTrack =>
      'Add a motorcycle to your garage to track maintenance.';

  @override
  String get syncOdo => 'Sync Odo';

  @override
  String get customize => 'Customize';

  @override
  String get log => 'Log';

  @override
  String get resetServiceLog => 'Reset service log';

  @override
  String get trackedChecks => 'Tracked checks';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount monitored';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'All ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'Attention ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'No checks tracked yet. Tap \"Customize\" above to select checks.';

  @override
  String get noChecksMatchingThis => 'No checks matching this filter.';

  @override
  String get serviceHistory => 'Service history';

  @override
  String total(Object totalCost) {
    return 'Total: $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'No service records logged yet.';

  @override
  String get whenServiceBikeLog =>
      'When you service your bike, log it here to reset intervals.';

  @override
  String get switchBike => 'Switch bike';

  @override
  String get switchAction => 'Switch';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Immediate maintenance attention recommended';

  @override
  String get upcomingScheduledMaintenance => 'Upcoming scheduled maintenance';

  @override
  String get allSystemsNominal => 'All Systems Nominal';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'All $total tracked components in good health';
  }

  @override
  String get dueSoonTitle => 'Due Soon';

  @override
  String get whatWouldLikeMaintain => 'What would you like to maintain?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Not everyone wants to track everything. Pick the items you care about for $displayName, or tap to edit intervals and add specs (oil brand, tyre dates/sizes):';
  }

  @override
  String get essentials4 => 'Essentials (4)';

  @override
  String get all8Items => 'All 8 items';

  @override
  String get savingPreferences => 'Saving Preferences...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Start Tracking ($enabledCount Items)';
  }

  @override
  String get seeAll20Checks => 'See all 20+ checks & advanced setup';

  @override
  String get dueSoon => 'Due soon';

  @override
  String intervalEvery(Object imperial) {
    return 'Every $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Last done: $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'No previous service recorded';

  @override
  String get edit => 'Edit';

  @override
  String get deleteLog => 'Delete Log';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Are you sure you want to delete this $displayLabel record?';
  }

  @override
  String get trackDashboard => 'Track on Dashboard';

  @override
  String get calculateWearMonitorInterval =>
      'Calculate wear and monitor interval';

  @override
  String get serviceInterval => 'Service Interval';

  @override
  String intervalDistanceKm(String unit) {
    return 'Interval Distance ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Enter a positive number';

  @override
  String get specificationsExtraInfo => 'Specifications & Extra Info';

  @override
  String get optionalText => 'Optional text';

  @override
  String get specsOilGradeTyre => 'Specs (oil grade, tyre sizes & dates...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Visible on your maintenance card for quick reference.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Odometer synced to $newKm $unit!';
  }

  @override
  String get syncOdometer => 'Sync Odometer';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Align ThrottleIQ with $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Rode offline or without phone tracking? Take a photo of your bike\'s dashboard/speedometer cluster or enter the current reading below.';

  @override
  String get scanningInstrumentCluster => 'Scanning instrument cluster...';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get fromPhotos => 'From Photos';

  @override
  String get currentAppOdometer => 'Current App Odometer:';

  @override
  String get physicalInstrumentClusterReading =>
      'Physical Instrument Cluster Reading *';

  @override
  String get enterValidPositiveNumber => 'Enter valid positive number';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit added (offline riding accounted for)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit reduction (calibrating baseline)';
  }

  @override
  String get confirmSyncOdometer => 'Confirm & Sync Odometer';

  @override
  String get resetSelectedItems => 'Reset selected items?';

  @override
  String thisLogsAsServiced(Object label) {
    return 'This logs \"$label\" as serviced today at the bike\'s current odometer, resetting its due date. Past history is kept.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return 'This logs $selectedCount items as serviced today at the bike\'s current odometer, resetting their due dates. Past history is kept.';
  }

  @override
  String get reset => 'Reset';

  @override
  String get n1ItemResetServiced => '1 item reset to serviced today.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count items reset to serviced today.';
  }

  @override
  String get resetServiceLogTitle => 'Reset Service Log';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Tick what you just serviced on $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Selected items are logged as serviced today at the current odometer, resetting their due date. Nothing is deleted.';

  @override
  String get noTrackedChecksYet =>
      'No tracked checks yet. Set some up under \"Customize\" first.';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount of $remindersCount selected';
  }

  @override
  String get selectItemsReset => 'Select items to reset';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Last done $kmSinceService $unit ago';
  }

  @override
  String get cropBikePhoto => 'Crop bike photo';

  @override
  String get bikeAdded => 'Bike added.';

  @override
  String get setServiceIntervals => 'Set service intervals';

  @override
  String get editBike => 'Edit Bike';

  @override
  String get addPhoto => 'Add Photo';

  @override
  String get crop => 'Crop';

  @override
  String get replace => 'Replace';

  @override
  String odometerReadingKm(String unit) {
    return 'Odometer reading ($unit)';
  }

  @override
  String get bikeColor => 'Bike color';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get bikeNotFound => 'Bike not found';

  @override
  String archived(Object displayName) {
    return '$displayName (archived)';
  }

  @override
  String get discussThisBike => 'Discuss this bike';

  @override
  String get unarchiveBike => 'Unarchive bike';

  @override
  String get archiveDeleteBike => 'Archive or delete bike';

  @override
  String get totalDistance => 'Total Distance';

  @override
  String get totalRides => 'Total Rides';

  @override
  String get odometer => 'Odometer';

  @override
  String get engine => 'Engine';

  @override
  String get rideHistory => 'Ride History';

  @override
  String get importGpxAction => 'Import GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Ride imported: $distance. It now counts toward this bike\'s distance.';
  }

  @override
  String get gpxImportTooLarge =>
      'This file is too big to import (10 MB or 100,000 points at most).';

  @override
  String get gpxImportNotGpx => 'This isn\'t a GPX file.';

  @override
  String get gpxImportNoTrack => 'This GPX file has no timed track to import.';

  @override
  String get gpxImportOverlapsRide =>
      'You already have a ride at this time, so this one wasn\'t imported.';

  @override
  String get noRidesYetThis => 'No rides yet for this bike';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Remove $displayName?';
  }

  @override
  String get archivingHidesThisBike =>
      'Archiving hides this bike from your garage and bike pickers. After 90 days, the bike and all its rides and logs are permanently deleted. You can unarchive it until then.';

  @override
  String get deleteBikeAllIts => 'Delete bike and all its rides';

  @override
  String get archiveBikeKeepRides => 'Archive bike (keep rides)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Could not archive this bike: $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Could not delete this bike: $e';
  }

  @override
  String get bikeBackGarage => 'Bike is back in your garage';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Could not unarchive this bike: $e';
  }

  @override
  String get deleteBikeQuestion => 'Delete bike and all its rides?';

  @override
  String get usingDefaultServiceIntervals => 'Using default service intervals';

  @override
  String get serviceMaintenance => 'Service & maintenance';

  @override
  String nextSummary(Object summary) {
    return 'Next: $summary';
  }

  @override
  String get intervals => 'Intervals';

  @override
  String get viewAll => 'View all';

  @override
  String get yourBikesTitle => 'Your Bikes';

  @override
  String get viewProfile => 'View profile';

  @override
  String get myPlaces => 'My Places';

  @override
  String get noBikesYet => 'No bikes yet';

  @override
  String get addFirstBikeGet => 'Add your first bike to get started';

  @override
  String get setActive => 'Set active';

  @override
  String get totalLower => 'total';

  @override
  String get ridesLower => 'rides';

  @override
  String get lastRide => 'last ride';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Archived bikes ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount rides · $totalDistanceM';
  }

  @override
  String get unarchive => 'Unarchive';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Hibernated bikes ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Reminders paused';

  @override
  String get hibernatedRemindersPausedLong =>
      'Hibernating: service reminders are paused. Wake the bike up to see what\'s due; time-based checks resume where they paused.';

  @override
  String get wakeBike => 'Wake up';

  @override
  String get hibernateBike => 'Hibernate';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (hibernating)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Hibernate $bikeName?';
  }

  @override
  String get hibernateBikeBody =>
      'For a bike that\'s parked for a while, like during a rebuild. Nothing is deleted: rides, stories, logs and photos stay. It leaves the garage list and bike pickers, and all its service reminders pause. Wake it up any time from \"Hibernated bikes\" at the bottom of the garage; time-based checks pick up where they paused.';

  @override
  String get bikeHibernatedSnack => 'Bike hibernated. Reminders paused.';

  @override
  String get myFollowers => 'My followers';

  @override
  String get onlyMe => 'Only me';

  @override
  String get blockedUsers => 'Blocked Users';

  @override
  String get noBlockedUsers => 'No blocked users';

  @override
  String get errorLoadingUser => 'Error loading user';

  @override
  String get unknownUser => 'Unknown user';

  @override
  String get unblock => 'Unblock';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Could not save profile: $e';
  }

  @override
  String get editProfile => 'Edit profile';

  @override
  String get displayName => 'Display name';

  @override
  String get nickname => 'Nickname';

  @override
  String get shownCardsFeed => 'Shown on cards & feed';

  @override
  String get usernameField => 'Username';

  @override
  String get n320LettersNumbers => '3-20 letters, numbers or underscore';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Who can see my profile';

  @override
  String get everyone => 'Everyone';

  @override
  String get mutuals => 'Mutuals';

  @override
  String get whoCanSeeBikes => 'Who can see my bikes';

  @override
  String get garageProfileSeparateFrom =>
      'Your garage on your profile. Separate from who can see the profile itself.';

  @override
  String get tellRidersAboutYourself => 'Tell riders about yourself';

  @override
  String get goodBioGetsMore => 'A good bio gets you more followers.';

  @override
  String get eGFzS => 'e.g. \"FZ-S rider. Weekend tourer. Coffee & corners.\"';

  @override
  String get saveBio => 'Save bio';

  @override
  String get privacySafety => 'Privacy & Safety';

  @override
  String get manageAccountsHaveBlocked => 'Manage accounts you have blocked';

  @override
  String get seeDemoFeatureTour => 'See Demo & Feature Tour';

  @override
  String get replayInteractiveFeatureGuides =>
      'Replay interactive feature guides and safety walkthrough';

  @override
  String get sendBugReport => 'Send Bug Report';

  @override
  String get somethingBrokenLetTeam => 'Something broken? Let the team know';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountQuestion => 'Delete Account?';

  @override
  String get thisActionIrreversibleAll =>
      'This can\'t be undone. Your sign-in and everything stored on this phone are deleted now. Your cloud data (profile, rides and GPS tracks, bikes, emergency contacts, posts and messages) is deleted by hand within 30 days of your request. To request it, email hello@blankframe.tech from the address you signed up with.';

  @override
  String get deletePermanently => 'Delete Permanently';

  @override
  String get deletingAccount => 'Deleting account...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Error deleting account: $e';
  }

  @override
  String get syncIssues => 'Sync issues';

  @override
  String get n1UpdateCouldntBe => '1 update couldn\'t be sent';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count updates couldn\'t be sent';
  }

  @override
  String get rideShare => 'Ride share';

  @override
  String get endingLiveShare => 'Ending a live share';

  @override
  String get maintenanceLog => 'Maintenance log';

  @override
  String get cloudUpdate => 'Cloud update';

  @override
  String get everythingSynced => 'Everything is synced';

  @override
  String get synced => 'Synced';

  @override
  String get couldntSyncYetWell =>
      'Couldn\'t sync yet. We\'ll keep trying in the background.';

  @override
  String get discardThisUpdate => 'Discard this update?';

  @override
  String get itWontBeSent => 'It won\'t be sent. This can\'t be undone.';

  @override
  String get signViewProfile => 'Sign in to view your profile';

  @override
  String get userBlocked => 'User blocked';

  @override
  String get reportUser => 'Report User';

  @override
  String get blockUser => 'Block User';

  @override
  String couldntBlockRider(String error) {
    return 'Couldn\'t block this rider: $error';
  }

  @override
  String get publicLiveLinkTitle => 'Password link (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Every ride shares to /r/@username, and it keeps the spot where your last ride ended (handy if your phone falls). Only people with your password can open it. Off by default. The Share button during a ride still makes a one-ride link.';

  @override
  String get publicLiveLinkPasswordTitle => 'Link password';

  @override
  String get publicLiveLinkPasswordBody =>
      'Anyone opening your link must enter this. Use at least 12 characters and share it only with people you trust. A new password turns the old one off. Your rides show up live from the next one you start.';

  @override
  String get publicLiveLinkPasswordTooShort => 'Use at least 12 characters.';

  @override
  String get publicLiveLinkChangePassword => 'Change password';

  @override
  String get publicLiveLinkSave => 'Save';

  @override
  String get audienceAnyFollower => 'Anyone who follows you';

  @override
  String get tapEditFinishSetting =>
      'Tap Edit to finish setting up your profile';

  @override
  String get riderNotFound => 'Rider not found';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Riding with us since $createdAt';
  }

  @override
  String get followersLabel => 'followers';

  @override
  String get followingLabel => 'following';

  @override
  String get message => 'Message';

  @override
  String get totalDistanceLower => 'total distance';

  @override
  String get ridesLogged => 'rides logged';

  @override
  String get badges => 'Badges';

  @override
  String get noBadgesEarnedYet => 'No badges earned yet';

  @override
  String get myGarageLower => 'My garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Who can see my bikes — change this under Edit';

  @override
  String get thisProfilePrivate => 'This profile is private';

  @override
  String get youreOffline => 'You\'re offline';

  @override
  String get couldntLoadProfile => 'Couldn\'t load profile';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Reset $count Items',
      one: 'Reset 1 Item',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides rides',
      one: '1 ride',
    );
    return 'This permanently deletes $_temp0, their routes and this bike\'s maintenance log, on this phone and in the cloud. Type \"$expected\" to confirm.';
  }

  @override
  String get svcTypeOilChange => 'Oil Change';

  @override
  String get svcTypeAirFilter => 'Air Filter';

  @override
  String get svcTypeChain => 'Chain Lube';

  @override
  String get svcTypeTire => 'Tire Check';

  @override
  String get svcTypeRadiatorCoolant => 'Radiator / Coolant';

  @override
  String get svcTypeFrontDiscPads => 'Front Disc Pads';

  @override
  String get svcTypeRearDrumPads => 'Rear Drum Pads';

  @override
  String get svcTypeBrakeFluid => 'Brake Fluid';

  @override
  String get svcTypeSparkPlug => 'Spark Plug';

  @override
  String get svcTypeBattery => 'Battery';

  @override
  String get svcTypeValveClearance => 'Valve Clearance';

  @override
  String get svcTypeClutchCable => 'Clutch Cable';

  @override
  String get svcTypeSuspension => 'Suspension';

  @override
  String get svcTypeOilFilter => 'Oil Filter';

  @override
  String get svcTypeChainTension => 'Chain Slack & Tension';

  @override
  String get svcTypeBrakeRotors => 'Brake Rotors / Discs';

  @override
  String get svcTypeForkSeals => 'Fork Oil & Seals';

  @override
  String get svcTypeWheelBearings => 'Wheel Bearings';

  @override
  String get svcTypeDriveBelt => 'Drive Belt';

  @override
  String get svcTypeThrottleCables => 'Throttle & Cables';

  @override
  String get svcTypeFuel => 'Fuel';

  @override
  String get svcTypeCustom => 'Custom';

  @override
  String get svcDescOilChange =>
      'Drain engine oil & replace with fresh lubricant.';

  @override
  String get svcDescOilFilter =>
      'Replace oil filter element to prevent contaminant buildup.';

  @override
  String get svcDescAirFilter =>
      'Clean or replace intake filter for optimal airflow.';

  @override
  String get svcDescChain =>
      'Clean road grime & apply chain lube to drive chain.';

  @override
  String get svcDescChainTension =>
      'Check drive chain slack & align rear axle.';

  @override
  String get svcDescTire => 'Inspect tire pressures, tread wear & dry rot.';

  @override
  String get svcDescRadiatorCoolant =>
      'Flush and refill radiator coolant fluid.';

  @override
  String get svcDescFrontDiscPads =>
      'Check front brake pad friction material thickness.';

  @override
  String get svcDescRearDrumPads =>
      'Inspect rear brake pads or drum brake shoes.';

  @override
  String get svcDescBrakeFluid =>
      'Bleed & replenish hydraulic DOT brake fluid.';

  @override
  String get svcDescSparkPlug =>
      'Inspect electrode gap or replace spark plugs.';

  @override
  String get svcDescBattery =>
      'Test terminal voltage, connections & charge state.';

  @override
  String get svcDescValveClearance =>
      'Measure & adjust intake / exhaust valve clearances.';

  @override
  String get svcDescClutchCable => 'Check lever free-play & lube clutch cable.';

  @override
  String get svcDescThrottleCables =>
      'Inspect throttle play, snap-back & lube cables.';

  @override
  String get svcDescSuspension =>
      'Inspect rear shock damping & linkage pivot bushings.';

  @override
  String get svcDescForkSeals =>
      'Inspect front fork seals for oil weeping & change fork oil.';

  @override
  String get svcDescBrakeRotors =>
      'Measure brake disc thickness & check for warping.';

  @override
  String get svcDescWheelBearings =>
      'Inspect front & rear wheel bearings for play/roughness.';

  @override
  String get svcDescDriveBelt =>
      'Check belt deflection, teeth condition & tension.';

  @override
  String get svcDescFuel => 'Track fuel refills, tank range, and fuel type.';

  @override
  String get svcDescCustom => 'Rider-defined maintenance check.';

  @override
  String get maintCatEngine => 'Engine & Fluids';

  @override
  String get maintCatDrivetrain => 'Drive & Controls';

  @override
  String get maintCatBraking => 'Braking System';

  @override
  String get maintCatChassisElectrical => 'Chassis & Electrical';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · overdue by $km km';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · due in $km km';
  }

  @override
  String get noReviewsYet => 'No reviews yet';

  @override
  String get pickLocationMapFirst => 'Pick the location on the map first.';

  @override
  String get takeAPhoto => 'Take a photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get couldNotOpenCamera => 'Could not open the camera or gallery.';

  @override
  String get couldntLookThatSpot =>
      'Couldn\'t look that spot up — just describe it yourself.';

  @override
  String get photoDidntUploadSaving =>
      'Photo didn\'t upload — saving the place without it.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Could not add place: $e';
  }

  @override
  String get addPhotoOptional => 'Add a photo (optional)';

  @override
  String get shopfrontPictureMakesThis =>
      'A shopfront picture makes this place easy to spot';

  @override
  String get couldntLoadThatPhoto => 'Couldn\'t load that photo';

  @override
  String get replacePhoto => 'Replace photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get addPlace => 'Add Place';

  @override
  String get location => 'Location';

  @override
  String get category => 'Category';

  @override
  String get nameStar => 'Name *';

  @override
  String get eGRahmanMotors => 'e.g. Rahman Motors';

  @override
  String get addressOptional => 'Address (optional)';

  @override
  String get eGBesideOmuk => 'e.g. Beside Omuk School, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Write it the way you\'d tell a friend — landmarks, not a formal street address. \"Beside Omuk School\" or \"just after the Mirpur 10 circle\" helps far more here.';

  @override
  String get lookingUp => 'Looking up…';

  @override
  String get usePinsArea => 'Use the pin\'s area';

  @override
  String get phoneOptional => 'Phone (optional)';

  @override
  String get hoursOptional => 'Hours (optional)';

  @override
  String get eG9am9pm => 'e.g. 9am - 9pm, or 24/7';

  @override
  String get haventAddedAnyPlaces => 'You haven\'t added any places yet';

  @override
  String verified(Object displayName) {
    return '$displayName · Verified';
  }

  @override
  String get youveAlreadyReviewedThis => 'You\'ve already reviewed this place.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Could not submit review: $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Photos didn\'t upload ($e). Your review is kept — tap Submit to try again.';
  }

  @override
  String get place => 'Place';

  @override
  String get placeNotFound => 'Place not found';

  @override
  String get addReview => 'Add your review';

  @override
  String get rateThisPlace => 'Rate this place';

  @override
  String get shareExperience => 'Share your experience...';

  @override
  String get submitReview => 'Submit review';

  @override
  String get reviews => 'Reviews';

  @override
  String get noReviewsYetBe => 'No reviews yet — be the first!';

  @override
  String get officialPoint => 'Official point';

  @override
  String get n00Reviews => '★ 0 (0 reviews)';

  @override
  String get couldntOpenMapsApp => 'Couldn\'t open a maps app for directions';

  @override
  String get couldntOpenDialler => 'Couldn\'t open the dialler';

  @override
  String get call => 'Call';

  @override
  String get youLabel => 'You';

  @override
  String get recordThisRideThrottleiq => 'Record this ride in ThrottleIQ?';

  @override
  String get mapsAppGivesDirections =>
      'Your maps app gives the directions. ThrottleIQ can log the trip in the background at the same time.';

  @override
  String get recordGo => 'Record & go';

  @override
  String get justDirections => 'Just directions';

  @override
  String get dontAskAgain => 'Don\'t ask again';

  @override
  String get noNewPlacesFound => 'No new places found nearby';

  @override
  String couldNotImportNearby(Object e) {
    return 'Could not import nearby places: $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Import nearby places from OpenStreetMap';

  @override
  String get allFilter => 'All';

  @override
  String get browseRoutes => 'Browse routes →';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get placesCommunityNote =>
      'This map is built by riders like you. The more riders near you add places, the better it gets. Know a good garage? Add it.';

  @override
  String get inviteFriendsNote =>
      'Riding is better with friends. Invite the people you ride with.';

  @override
  String inviteFriendsMessage(String url) {
    return 'I record my rides with ThrottleIQ. Get it and ride with me: $url';
  }

  @override
  String get noPlacesNearbyYet => 'No places nearby yet';

  @override
  String get addGarageFuelPump =>
      'Add a garage, fuel pump, parts shop, or biker cafe to help other riders.';

  @override
  String get addPlaceLower => 'Add place';

  @override
  String get placesHubTabPlaces => 'Places';

  @override
  String get placesHubTabRoutes => 'Routes';

  @override
  String get placesHubTabSaved => 'Saved';

  @override
  String get placesSearchHint => 'Search pumps, garages, biker cafés…';

  @override
  String get placesClearSearch => 'Clear search';

  @override
  String get placesFiltersTooltip => 'Filters';

  @override
  String get placesMapView => 'Map';

  @override
  String get placesFullMap => 'Full-screen map';

  @override
  String get placesExitFullMap => 'Exit full screen';

  @override
  String get placesListView => 'List';

  @override
  String get placesLocateMe => 'Centre on me';

  @override
  String get placesRadiusLabel => 'Search radius';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Sort by';

  @override
  String get placesSortDistance => 'Nearest';

  @override
  String get placesSortRating => 'Top rated';

  @override
  String get placesVerifiedOnly => 'Verified places only';

  @override
  String get placesVerifiedOnlyHint => 'Checked by the ThrottleIQ team';

  @override
  String get placesFeaturesLabel => 'Features';

  @override
  String get placesFiltersReset => 'Reset';

  @override
  String get placesNoMatches => 'No places match';

  @override
  String get placesNoMatchesHint =>
      'Try a wider radius, another category or fewer filters.';

  @override
  String get placesClearFilters => 'Clear filters';

  @override
  String placesWidenRadius(String km) {
    return 'Search $km km';
  }

  @override
  String get placesSearchWider => 'Search wider';

  @override
  String placesSearchingWider(String km) {
    return 'Searching wider: $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Nothing within $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Wider search limit reached for now. Showing nearby places only; try again later.';

  @override
  String get placesWideSearchCoolDown =>
      'Give it a few seconds before searching wider again.';

  @override
  String get placesWideSearchPaused =>
      'Wider search is off while ThrottleIQ is over its daily server limit.';

  @override
  String get placesWideSearchFailed =>
      'Couldn\'t search wider. Check your connection and try again.';

  @override
  String get placeTagOpen24h => 'Open 24/7';

  @override
  String get placeTagOctane95 => 'Octane 95';

  @override
  String get placeTagDigitalPayment => 'Digital payment';

  @override
  String get placeTagEfiDiagnostics => 'EFI diagnostics';

  @override
  String get placeTagPunctureRepair => 'Puncture repair';

  @override
  String get placeTagPaddockStand => 'Paddock stand';

  @override
  String get placeTagGenuineParts => 'Genuine parts';

  @override
  String get placeTagBikeParking => 'Bike parking';

  @override
  String get placeTagRestrooms => 'Restrooms';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Verified';

  @override
  String get placeRiderApproved => 'Rider Approved';

  @override
  String get placeRiderApprovedHint =>
      'Rated 4.5★ or more by at least 5 ThrottleIQ riders';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riders',
      one: '1 rider',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Save';

  @override
  String get placeSavedLabel => 'Saved';

  @override
  String get placeSavedSnack =>
      'Saved — find it in the Saved tab, even offline';

  @override
  String get placeUnsavedSnack => 'Removed from saved places';

  @override
  String get placeSaveFailed => 'Couldn\'t update your saved places';

  @override
  String radarWithin(String km) {
    return 'within $km km';
  }

  @override
  String get placesScanOsmTitle => 'Nothing mapped here yet';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ can pull fuel pumps, garages and parts shops for this area from OpenStreetMap, the free community map. It only runs when you tap, and never adds a place twice.';

  @override
  String get placesScanOsm => 'Scan OpenStreetMap';

  @override
  String get placesScanning => 'Scanning…';

  @override
  String get placesOsmDialogTitle => 'Import from OpenStreetMap?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Adds the fuel pumps, garages and parts shops within $km km that OpenStreetMap knows about and ThrottleIQ doesn\'t yet. Places already here aren\'t duplicated.';
  }

  @override
  String get placesOsmImportAction => 'Import';

  @override
  String get placesMoreActions => 'More';

  @override
  String get placesAddedByMe => 'Places I added';

  @override
  String get placesLocationDeniedTitle => 'ThrottleIQ can\'t see your location';

  @override
  String get placesAllowLocation => 'Allow location';

  @override
  String get placesGpsOffTitle => 'GPS is off';

  @override
  String get placesOfflineTitle => 'You\'re offline';

  @override
  String get placesOfflineBody =>
      'Nearby places need a connection. Your saved places still work offline.';

  @override
  String get placesOpenSaved => 'Open saved places';

  @override
  String get savedPlacesEmptyTitle => 'No saved places yet';

  @override
  String get savedPlacesEmptyBody =>
      'Tap the bookmark on any place to keep it here. Saved places work even with no signal.';

  @override
  String get savedPlacesContributedBody =>
      'See and manage the spots you\'ve added for other riders.';

  @override
  String get addPlaceFeaturesLabel => 'Features (optional)';

  @override
  String get addPlaceFeaturesHint =>
      'What will the next rider be glad to know?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Could not update visibility: $e';
  }

  @override
  String get deleteRouteQuestion => 'Delete route?';

  @override
  String get thisRemovesSavedRoute =>
      'This removes the saved route. The ride it came from is untouched.';

  @override
  String get deleteRouteTitle => 'Delete route';

  @override
  String get routeNotFound => 'Route not found';

  @override
  String get turns => 'Turns';

  @override
  String get ridden => 'Ridden';

  @override
  String get privateLabel => 'Private';

  @override
  String get anyRiderCanFind => 'Any rider can find and ride this route';

  @override
  String get onlyCanSeeThis => 'Only you can see this route';

  @override
  String get startNavigation => 'Start navigation';

  @override
  String get turnByTurn => 'Turn by turn';

  @override
  String get derivedFromRecordedTrack =>
      'Derived from the recorded track — distances are along the route.';

  @override
  String get sharedByAnotherRider => 'Shared by another rider';

  @override
  String sharedBy(Object value) {
    return 'Shared by $value';
  }

  @override
  String get canRideItBut =>
      'You can ride it, but only its owner can change or delete it.';

  @override
  String get locationPermissionOffSo =>
      'Location permission is off, so turns can\'t be tracked. Enable it in Settings to navigate.';

  @override
  String get locationServicesOffTurn =>
      'Location services are off. Turn them on to navigate.';

  @override
  String get thisRouteHasNo => 'This route has no track to follow.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Off route — $distanceM from the line';
  }

  @override
  String get remaining => 'Remaining';

  @override
  String get eta => 'ETA';

  @override
  String get end => 'End';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String navInDistance(Object distance) {
    return 'in $distance';
  }

  @override
  String get navArrivedStillRecording => 'You\'ve arrived — still recording';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Guidance off. Your ride is still recording.';

  @override
  String get navStopGuidance => 'Stop guidance';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns turns';
  }

  @override
  String get navRecordsRideExplainer =>
      'Following this route records a ride, exactly like the Record button does.';

  @override
  String get navAttachExplainer =>
      'Guidance will be added to the ride you\'re already recording.';

  @override
  String get navStartRideAndGuide => 'Start ride & guide me';

  @override
  String get navGuideOnThisRide => 'Guide me on this ride';

  @override
  String followedRoutePill(Object name) {
    return 'Followed $name';
  }

  @override
  String get routes => 'Routes';

  @override
  String get myRoutes => 'My routes';

  @override
  String get discover => 'Discover';

  @override
  String get noSavedRoutesYet => 'No saved routes yet';

  @override
  String get noPublicRoutesYet => 'No public routes yet';

  @override
  String get finishRideThenTap =>
      'Finish a ride, then tap \"Save as route\" on the share screen.';

  @override
  String get publicRoutesOtherRiders =>
      'Public routes other riders save will show up here.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · ridden $timesRidden×';
  }

  @override
  String get thisRideHasNo => 'This ride has no track to save as a route.';

  @override
  String get routeSaved => 'Route saved';

  @override
  String get loadingTrack => 'Loading track…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount points';
  }

  @override
  String get routeName => 'Route name';

  @override
  String get eGDhakaMawa => 'e.g. Morning run to the coast';

  @override
  String get giveRouteName => 'Give the route a name';

  @override
  String get roadSurfaceBestTime =>
      'Road surface, best time to ride, where to stop…';

  @override
  String get saveRoute => 'Save route';

  @override
  String get topSpeed => 'Top speed';

  @override
  String get bestScore => 'Best score';

  @override
  String get allRides => 'All rides';

  @override
  String get noRidesYetDot => 'No rides yet.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return 'Showing $shownCount of $sortedCount';
  }

  @override
  String get distanceLower => 'distance';

  @override
  String get topLower => 'top';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount hard brakes',
      one: '1 hard brake',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount jerks',
      one: '1 jerk',
    );
    return '$_temp0 · $rapidAccelCount rapid accel · $_temp1';
  }

  @override
  String get journey => 'Your Journey';

  @override
  String get goRideStartJourney => 'Go for a ride to start your journey.';

  @override
  String get totalKm => 'total km';

  @override
  String level(Object level, Object rank) {
    return 'Level $level · $rank';
  }

  @override
  String get distanceOverTime => 'Distance over time';

  @override
  String get avgSpeedOverTime => 'Avg speed over time';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount of $badgesCount earned';
  }

  @override
  String get avgSpeedLower => 'avg speed';

  @override
  String get topSpeedLower => 'top speed';

  @override
  String get score => 'score';

  @override
  String get recentRides => 'Recent rides';

  @override
  String get rides => 'Your rides';

  @override
  String shown(Object showing, Object total) {
    return '$showing of $total shown';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount of $badgesCount earned';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'You: $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Next: $def — $progress $unit to go';
  }

  @override
  String get everyTierEarnedNothing =>
      'Every tier earned. Nothing left to chase here.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Earned. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold You\'re at $progress of $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Not enough rides yet';

  @override
  String get ridesAnalyticsTab => 'Analytics';

  @override
  String get ridesHistoryTab => 'History';

  @override
  String riderLevel(int level) {
    return 'Level $level';
  }

  @override
  String get chartDistancePerRide => 'Distance per ride';

  @override
  String get chartWeeklyDistance => 'Distance per week';

  @override
  String get chartAvgSpeed => 'Average speed';

  @override
  String get chartTopSpeed => 'Top speed';

  @override
  String get chartRideDuration => 'Ride duration';

  @override
  String get chartMovingVsStopped => 'Moving vs stopped';

  @override
  String get chartJamTime => 'Time stuck in traffic';

  @override
  String get chartRidingScore => 'Riding score';

  @override
  String get chartHardBraking => 'Hard braking';

  @override
  String get chartRapidAccel => 'Rapid acceleration';

  @override
  String get chartOverspeed => 'Overspeed alerts per ride';

  @override
  String get chartMaxLean => 'Max lean angle per ride';

  @override
  String get chartPeakG => 'Peak cornering g per ride';

  @override
  String get chartElevationGain => 'Elevation gain per ride';

  @override
  String get chartActivityCalendar => 'Riding days';

  @override
  String get chartHourOfDay => 'Rides by hour of day';

  @override
  String get chartWeekday => 'Rides by day of week';

  @override
  String get chartDistanceByBike => 'Distance per bike';

  @override
  String get chartLongestRides => 'Longest rides';

  @override
  String get analyticsRange7d => '7D';

  @override
  String get analyticsRange30d => '30D';

  @override
  String get analyticsRange90d => '90D';

  @override
  String get analyticsRange1y => '1Y';

  @override
  String get analyticsRangeAll => 'All';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Max';

  @override
  String get analyticsAvg => 'Average';

  @override
  String get analyticsTotal => 'Total';

  @override
  String get analyticsTrend => 'vs previous';

  @override
  String get analyticsNoTrend => 'No earlier data';

  @override
  String get analyticsInsight => 'Insight';

  @override
  String get analyticsData => 'Data';

  @override
  String get analyticsDownloadData => 'Download data';

  @override
  String get analyticsExportFailed => 'Could not export the data';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ: $chart';
  }

  @override
  String get analyticsColDate => 'Date';

  @override
  String get analyticsColWeekOf => 'Week of';

  @override
  String get analyticsColHour => 'Hour';

  @override
  String get analyticsColDay => 'Day';

  @override
  String get analyticsColBike => 'Bike';

  @override
  String get analyticsColRides => 'Rides';

  @override
  String get analyticsColMoving => 'Moving';

  @override
  String get analyticsColStopped => 'Stopped';

  @override
  String get analyticsColLateral => 'Cornering';

  @override
  String get analyticsColAccel => 'Acceleration';

  @override
  String get analyticsColBrake => 'Braking';

  @override
  String get analyticsColClimb => 'Climb';

  @override
  String get analyticsColDescent => 'Descent';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'rides';

  @override
  String get analyticsUnitEvents => 'events';

  @override
  String get analyticsUnknownBike => 'Unknown bike';

  @override
  String get yearInReviewTitle => 'Year in review';

  @override
  String yearInReviewHeading(String year) {
    return 'My $year on two wheels';
  }

  @override
  String get yearInReviewLongestRide => 'Longest ride';

  @override
  String get yearInReviewFavouriteBike => 'Favourite bike';

  @override
  String get yearInReviewShareFailed =>
      'Couldn\'t create the image. Try again.';

  @override
  String get yearInReviewLoadFailed => 'Couldn\'t load your rides.';

  @override
  String get yearInReviewRideTime => 'Time riding';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Busiest month';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Track your rides free with ThrottleIQ. Scan to get it on Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'My $year so far on two wheels';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs this point in $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Your $year on two wheels is ready. Tap to see and share it.';
  }

  @override
  String get yearStoryCoverSub => 'A ride recap by ThrottleIQ';

  @override
  String get yearStoryFooter => 'Free on Google Play';

  @override
  String get yearStoryDistanceKicker => 'Distance ridden';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× around the Earth';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent% of the way around the Earth';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return 'Dhaka to Cox\'s Bazar, $times× over';
  }

  @override
  String get yearStoryRidesKicker => 'Rides this year';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'On $days different days',
      one: 'On 1 day',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Longest streak: $days days in a row';
  }

  @override
  String get yearStoryTimeKicker => 'Hours in the saddle';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'That\'s $days days, around the clock';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Average ride: $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance ridden that month';
  }

  @override
  String get yearStoryWeekdayKicker => 'Favourite day to ride';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent% of my rides';
  }

  @override
  String get yearStoryClockKicker => 'My riding clock';

  @override
  String get yearStoryEarlyBird => 'Early Bird';

  @override
  String get yearStoryDaylight => 'Daylight Cruiser';

  @override
  String get yearStorySunset => 'Sunset Chaser';

  @override
  String get yearStoryNightOwl => 'Night Owl';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent% of my rides started at dawn';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent% of my rides were in broad daylight';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent% of my rides started around sunset';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent% of my rides started after dark';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'On $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Route: $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× my average ride';
  }

  @override
  String get yearStoryClimbKicker => 'Metres climbed';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× Mount Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent% of Mount Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Deepest lean';

  @override
  String get yearStoryLeanNote => 'Estimated from GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count of my $total rides';
  }

  @override
  String get yearStoryGrowthKicker => 'Levelled up';

  @override
  String yearStoryGrowthMore(String year) {
    return 'more kilometres than $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'more kilometres than this point in $year';
  }

  @override
  String get yearStoryMute => 'Mute music';

  @override
  String get yearStoryUnmute => 'Play music';

  @override
  String get yearStoryNext => 'Next page';

  @override
  String get yearStoryPrevious => 'Previous page';

  @override
  String get yearStoryReplay => 'Replay';

  @override
  String get yearStoryChooseYear => 'Choose year';

  @override
  String get yearStoryShareSlide => 'Share this';

  @override
  String get yearStoryVideoKicker => 'One more thing';

  @override
  String get yearStoryVideoTitle => 'Your whole year, as one video';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds seconds with music, sized for Reels, Shorts and Status.';
  }

  @override
  String get yearStoryVideoCreate => 'Create video';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Making your video… $percent%';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Keep this screen open.';

  @override
  String get yearStoryVideoShare => 'Share video';

  @override
  String get yearStoryVideoSave => 'Save to Photos';

  @override
  String get yearStoryVideoSaved => 'Video saved to your photos.';

  @override
  String get yearStoryVideoFailed => 'Couldn\'t make the video. Try again.';

  @override
  String get analyticsTapForDetails => 'Tap a chart for details';

  @override
  String get insightNotEnoughData => 'Not enough rides in this period yet.';

  @override
  String insightTrendUp(String percent) {
    return 'Up $percent% on the previous period.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'Down $percent% on the previous period.';
  }

  @override
  String get insightTrendFlat => 'About the same as the previous period.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Your highest was $value on $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'You ride most often around $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day is your busiest riding day.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike covers $percent% of your distance.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'You have ridden $current days in a row. Your record is $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Your longest run of riding days is $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Your longest ride was $value on $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean of $total rides had none.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'You spent $percent% of your riding time stopped.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Your deepest lean was about $value on $date. Estimated from GPS, so treat it as a guide.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rides',
      one: '1 ride',
    );
    return 'You climbed $value in total across $_temp0.';
  }

  @override
  String get cropPhoto => 'Crop photo';

  @override
  String get free => 'Free';

  @override
  String get couldNotOpenThat => 'Could not open that photo.';

  @override
  String get couldNotSaveCropped => 'Could not save the cropped photo.';

  @override
  String get done => 'Done';

  @override
  String get rotate => 'Rotate';

  @override
  String get pleaseDescribeProblemBefore =>
      'Please describe the problem before sending.';

  @override
  String get couldNotSendReport =>
      'Could not send the report. Please try again.';

  @override
  String get describeWhatHappenedUid =>
      'Describe what happened. Your UID and app version are included automatically.';

  @override
  String get eGMessagesWouldnt =>
      'e.g. \"Messages wouldn\'t send — I got an error about permissions.\"';

  @override
  String get sending => 'Sending…';

  @override
  String get sendReport => 'Send Report';

  @override
  String get startCaps => 'START';

  @override
  String get finishCaps => 'FINISH';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Waypoint #$selectedPointIndex of $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount GPS points • Tap route to inspect waypoints';
  }

  @override
  String get saveRouteTitle => 'Save Route';

  @override
  String get dragMapMovePin => 'Drag map to move pin';

  @override
  String get noRouteRecorded => 'No route recorded';

  @override
  String get sortRecent => 'Recent';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Imported $count places from OpenStreetMap',
      one: 'Imported 1 place from OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'You\'re offline. Check your internet connection and try again.';

  @override
  String get errTimeout =>
      'That\'s taking too long. Check your connection and try again.';

  @override
  String get errNoPermission => 'You don\'t have permission to view this.';

  @override
  String get errNotFound =>
      'That could not be found — it may have been removed.';

  @override
  String get errTooManyRequests =>
      'ThrottleIQ\'s database is overloaded because too many riders are using it right now. Please try again later.';

  @override
  String get overQuotaBar =>
      'ThrottleIQ\'s database is overloaded because too many riders are using it right now. Your data is safe on this phone and will upload automatically, usually within a day.';

  @override
  String get errNotReady =>
      'This isn\'t ready yet. Please try again in a few minutes.';

  @override
  String get errLoadGeneric =>
      'Something went wrong loading this. Please try again.';

  @override
  String get errUnknown => 'An unknown error occurred';

  @override
  String get authUserNotFound =>
      'No account found with this email. Please sign up first.';

  @override
  String get authWrongPassword => 'Incorrect password. Please try again.';

  @override
  String get authInvalidEmail => 'Invalid email address.';

  @override
  String get authUserDisabled => 'This account has been disabled.';

  @override
  String get authOperationNotAllowed => 'Sign in with email is not enabled.';

  @override
  String get authTooManyRequests =>
      'Too many login attempts. Please try again later.';

  @override
  String get authInvalidCredential => 'Invalid email or password.';

  @override
  String get authEmailInUse => 'An account with this email already exists.';

  @override
  String get authWeakPassword =>
      'Password is too weak. Use at least 6 characters.';

  @override
  String get authNetworkFailed =>
      'Network error. Check your internet connection.';

  @override
  String get authAccountExistsDifferent =>
      'An account exists with this email but different sign-in method.';

  @override
  String get errNetworkFailed =>
      'Network connection failed. Please check your internet.';

  @override
  String get errPermissionDenied =>
      'Permission denied. Please check your account settings.';

  @override
  String get errGeneric => 'Something went wrong. Please try again.';

  @override
  String get errLocationOff =>
      'Location is turned off. Enable GPS in your device settings to use this feature.';

  @override
  String get errLocationPermission =>
      'Location permission is needed for this feature. Grant it in Settings → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Could not get your location. Check that GPS is on and try again.';

  @override
  String authGeneric(String error) {
    return 'Authentication error: $error';
  }

  @override
  String get placeCatFuel => 'Fuel';

  @override
  String get placeCatGarage => 'Garage';

  @override
  String get placeCatParts => 'Parts';

  @override
  String get placeCatAiCamera => 'AI Camera';

  @override
  String get placeCatPolice => 'Police / Cop';

  @override
  String get placeCatRecreation => 'Recreation';

  @override
  String get greetLateNight1 => 'Late night runs, huh?';

  @override
  String get greetLateNight2 => 'The roads are yours at this hour.';

  @override
  String get greetLateNight3 => 'Can\'t sleep? Ride it off.';

  @override
  String greetLateNight4(String name) {
    return 'Empty streets, $name.';
  }

  @override
  String get greetLateNight5 => 'Nobody out there but you.';

  @override
  String get greetEarlyMorning1 => 'Beat the traffic.';

  @override
  String get greetEarlyMorning2 => 'Cold start, clear roads.';

  @override
  String get greetEarlyMorning3 => 'Sunrise miles hit different.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Up early, $name?';
  }

  @override
  String get greetEarlyMorning5 => 'First one out.';

  @override
  String greetMorning1(String name) {
    return 'Morning, $name.';
  }

  @override
  String get greetMorning2 => 'Ready when you are.';

  @override
  String get greetMorning3 => 'Coffee first, then corners.';

  @override
  String get greetMorning4 => 'Fresh tank, fresh day.';

  @override
  String greetMorning5(String name) {
    return 'Where to, $name?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Afternoon, $name.';
  }

  @override
  String get greetAfternoon2 => 'Good day for it.';

  @override
  String get greetAfternoon3 => 'Sun\'s out. So are the roads.';

  @override
  String greetAfternoon4(String name) {
    return 'Long way home, $name?';
  }

  @override
  String get greetAfternoon5 => 'Perfect time to slip away.';

  @override
  String greetEvening1(String name) {
    return 'Evening, $name.';
  }

  @override
  String get greetEvening2 => 'Golden hour. Go.';

  @override
  String greetEvening3(String name) {
    return 'Sunset run, $name?';
  }

  @override
  String get greetEvening4 => 'Clock out. Gear up.';

  @override
  String get greetEvening5 => 'Best light of the day.';

  @override
  String get greetNight1 => 'Night rider.';

  @override
  String get greetNight2 => 'One more before bed?';

  @override
  String greetNight3(String name) {
    return 'Quiet roads, $name.';
  }

  @override
  String get greetNight4 => 'Cool air, empty lanes.';

  @override
  String greetNight5(String name) {
    return 'Headlights on, $name.';
  }

  @override
  String get greetingNameFallback => 'rider';

  @override
  String get quote0Setup => 'Your ride,';

  @override
  String get quote0Payoff => 'smarter.';

  @override
  String get quote1Setup => 'Two wheels,';

  @override
  String get quote1Payoff => 'one heartbeat.';

  @override
  String get quote2Setup => 'Every ride,';

  @override
  String get quote2Payoff => 'a story worth logging.';

  @override
  String get quote3Setup => 'Trust the throttle,';

  @override
  String get quote3Payoff => 'respect the road.';

  @override
  String get quote4Setup => 'The road ahead';

  @override
  String get quote4Payoff => 'is the only plan you need.';

  @override
  String get quote5Setup => 'Ride the wind,';

  @override
  String get quote5Payoff => 'own the road.';

  @override
  String get quote6Setup => 'Smooth is fast.';

  @override
  String get quote6Payoff => 'Fast is smooth.';

  @override
  String get quote7Setup => 'Some roads';

  @override
  String get quote7Payoff => 'you don\'t forget.';

  @override
  String get quote8Setup => 'Chase the horizon,';

  @override
  String get quote8Payoff => 'not the redline.';

  @override
  String get quote9Setup => 'Miles make';

  @override
  String get quote9Payoff => 'the machine yours.';

  @override
  String get quote10Setup => 'Every gear change';

  @override
  String get quote10Payoff => 'is a decision.';

  @override
  String get quote11Setup => 'Ride far.';

  @override
  String get quote11Payoff => 'Ride smart.';

  @override
  String get quote12Setup => 'The best rides';

  @override
  String get quote12Payoff => 'start with no plan.';

  @override
  String get quote13Setup => 'Two wheels,';

  @override
  String get quote13Payoff => 'infinite roads.';

  @override
  String get quote14Setup => 'Momentum is';

  @override
  String get quote14Payoff => 'a kind of freedom.';

  @override
  String get quote15Setup => 'Read the road';

  @override
  String get quote15Payoff => 'before it reads you.';

  @override
  String get noRatingsYet => 'No ratings yet';

  @override
  String get statusOverdue => 'Overdue';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Suspected crash';

  @override
  String scoreValue(int score) {
    return 'Score $score';
  }

  @override
  String get activePill => 'Active';

  @override
  String get captionLabel => 'Caption';

  @override
  String get commentsLabel => 'Comments';

  @override
  String get ridersLabel => 'Riders';

  @override
  String get rankNewRider => 'New Rider';

  @override
  String get rankWeekendRider => 'Weekend Rider';

  @override
  String get rankSteadyCruiser => 'Steady Cruiser';

  @override
  String get rankRoadRegular => 'Road Regular';

  @override
  String get rankSeasonedRider => 'Seasoned Rider';

  @override
  String get rankRoadMaster => 'Road Master';

  @override
  String get tiersLabel => 'Tiers';

  @override
  String get rankVeteran => 'Veteran';

  @override
  String get badgeFamFirstName => 'First ride';

  @override
  String get badgeFamFirstAbout =>
      'Where every rider starts — your first recorded ride.';

  @override
  String get badgeFamFirstReq => 'Record your first ride.';

  @override
  String get badgeRungFirstRide => 'First ride';

  @override
  String get badgeFamRidesName => 'Rides';

  @override
  String get badgeFamRidesAbout =>
      'How many rides you have recorded, all time.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Record $n rides.';
  }

  @override
  String get badgeRungRides10 => '10 rides';

  @override
  String get badgeRungRides25 => '25 rides';

  @override
  String get badgeRungRides50 => '50 rides';

  @override
  String get badgeRungRides100 => '100 rides';

  @override
  String get badgeRungRides250 => '250 rides';

  @override
  String get badgeFamDistanceName => 'Distance';

  @override
  String get badgeFamDistanceAbout =>
      'Total distance covered across every ride you have recorded.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Ride $n km in total.';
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
  String get badgeFamLongRideName => 'Longest ride';

  @override
  String get badgeFamLongRideAbout =>
      'The distance of your single longest recorded ride.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Cover $n km in one ride.';
  }

  @override
  String get badgeRungLongRide50 => 'Day tripper';

  @override
  String get badgeRungLongRide100 => 'Century';

  @override
  String get badgeRungLongRide200 => 'Long hauler';

  @override
  String get badgeRungLongRide400 => 'Tourer';

  @override
  String get badgeRungLongRide800 => 'Iron rider';

  @override
  String get badgeFamSaddleTimeName => 'Saddle time';

  @override
  String get badgeFamSaddleTimeAbout =>
      'The duration of your single longest recorded ride.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Ride for $n hours without ending the recording.';
  }

  @override
  String get badgeRungSaddle1h => 'One hour';

  @override
  String get badgeRungSaddle2h => 'Two hours';

  @override
  String get badgeRungSaddle4h => 'Four hours';

  @override
  String get badgeRungSaddle8h => 'Eight hours';

  @override
  String get badgeFamNightName => 'Night rider';

  @override
  String get badgeFamNightAbout =>
      'Rides that set off after 9 pm or before 4 am.';

  @override
  String badgeFamNightReq(String n) {
    return 'Start $n rides between 9 pm and 4 am.';
  }

  @override
  String get badgeRungNight1 => 'After dark';

  @override
  String get badgeRungNight5 => 'Night owl';

  @override
  String get badgeRungNight25 => 'Moonlighter';

  @override
  String get badgeRungNight50 => 'Nocturnal';

  @override
  String get badgeFamEarlyName => 'Early bird';

  @override
  String get badgeFamEarlyAbout => 'Rides that set off between 4 am and 7 am.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Start $n rides between 4 am and 7 am.';
  }

  @override
  String get badgeRungEarly1 => 'Sunrise run';

  @override
  String get badgeRungEarly5 => 'Early bird';

  @override
  String get badgeRungEarly25 => 'Dawn patrol';

  @override
  String get badgeFamStreakName => 'Streak';

  @override
  String get badgeFamStreakAbout =>
      'Your longest run of consecutive days with a recorded ride.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Ride on $n days in a row.';
  }

  @override
  String get badgeRungStreak3 => '3-day streak';

  @override
  String get badgeRungStreak7 => '7-day streak';

  @override
  String get badgeRungStreak14 => '14-day streak';

  @override
  String get badgeRungStreak30 => '30-day streak';

  @override
  String get badgeFamSmoothName => 'Smoothness';

  @override
  String get badgeFamSmoothAbout =>
      'Your average riding score — fewer hard brakes, rapid accelerations and jerky inputs score higher.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Average $n points across at least 5 rides.';
  }

  @override
  String get badgeRungSmooth80 => 'Steady hands';

  @override
  String get badgeRungSmoothOperator => 'Smooth operator';

  @override
  String get badgeRungSmooth95 => 'Silk';

  @override
  String get badgeRungSmooth98 => 'Effortless';

  @override
  String get badgeUnitRides => 'rides';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'days';

  @override
  String get badgeUnitPts => 'pts';

  @override
  String get badgeTierBronze => 'Bronze';

  @override
  String get badgeTierSilver => 'Silver';

  @override
  String get badgeTierGold => 'Gold';

  @override
  String get badgeTierPlatinum => 'Platinum';

  @override
  String get badgeTierDiamond => 'Diamond';

  @override
  String get turnStart => 'Start';

  @override
  String get turnSlightLeft => 'Slight left';

  @override
  String get turnLeft => 'Turn left';

  @override
  String get turnSharpLeft => 'Sharp left';

  @override
  String get turnSlightRight => 'Slight right';

  @override
  String get turnRight => 'Turn right';

  @override
  String get turnSharpRight => 'Sharp right';

  @override
  String get turnUTurn => 'Make a U-turn';

  @override
  String get turnStraight => 'Continue straight';

  @override
  String get turnArrive => 'You have arrived';

  @override
  String get compassNorth => 'north';

  @override
  String get compassNorthEast => 'north-east';

  @override
  String get compassEast => 'east';

  @override
  String get compassSouthEast => 'south-east';

  @override
  String get compassSouth => 'south';

  @override
  String get compassSouthWest => 'south-west';

  @override
  String get compassWest => 'west';

  @override
  String get compassNorthWest => 'north-west';

  @override
  String turnHead(String direction) {
    return 'Head $direction';
  }

  @override
  String get notifChannelCrash => 'Crash alerts';

  @override
  String get notifChannelCrashDesc =>
      'Shown when ThrottleIQ thinks you may have crashed. Do not disable.';

  @override
  String get notifChannelRides => 'Ride confirmations';

  @override
  String get notifChannelRidesDesc =>
      'Asks which bike an automatically-detected ride was on.';

  @override
  String get notifChannelDigest => 'Weekly digest';

  @override
  String get notifChannelDigestDesc => 'Your weekly riding summary.';

  @override
  String get notifCrashTitle => 'Crash detected';

  @override
  String notifCrashBody(int seconds) {
    return 'Tap \"I\'m OK\" within ${seconds}s if you\'re fine. ThrottleIQ does not contact anyone for you.';
  }

  @override
  String get notifImOk => 'I\'m OK';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Ride detected — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'We logged this to $bike. Tap to confirm or change.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Recording stopped';

  @override
  String get notifRecordingStoppedBody =>
      'Your phone stopped ThrottleIQ mid-ride. Tap to resume your ride.';

  @override
  String get notifForgottenRideTitle => 'Still riding?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Your bike hasn\'t moved since $time. Open ThrottleIQ to end the ride there.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Your ride has not moved for a while, so recording paused. Open ThrottleIQ to finish.';

  @override
  String get notifConfirm => 'Confirm';

  @override
  String get notifDigestTitle => 'Today on the road';

  @override
  String get notifDigestTap => 'Tap to see your day.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides rides',
      one: '1 ride',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count need a bike confirmed',
      one: '1 needs a bike confirmed',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats => 'Share anonymous usage statistics';

  @override
  String get shareUsageStatsDesc =>
      'Which screens are used and a few key steps, like starting a ride. Never your location, rides, messages or name — and no advertising.';

  @override
  String get safeQrPrintAction => 'Print sticker';

  @override
  String get safeQrStickerTitle => 'EMERGENCY MEDICAL INFO';

  @override
  String get safeQrStickerCaption =>
      'Scan with any phone camera. Works offline.';

  @override
  String get safeQrPrintFailed => 'Couldn\'t open the print dialog.';

  @override
  String get feedSortHot => 'Hot';

  @override
  String get joinRideBadCode => 'That code doesn\'t match a ride.';

  @override
  String get joinRideAlreadyEnded => 'This ride has already ended.';

  @override
  String get joinRideFull => 'This ride is full.';

  @override
  String get joinRideRemoved =>
      'The ride\'s creator removed you from this ride.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'You can only ride with $max friends at once.';
  }

  @override
  String get groupRidePickAtLeastOne => 'Pick at least 1 rider to ride with.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Pick at least $min riders — $short more to go.';
  }

  @override
  String get usernameRuleError =>
      'Usernames must be 3-20 characters: letters, numbers or underscore.';

  @override
  String get groupRideTalkButton => 'Group talk';

  @override
  String get groupRideLiveBannerTitle => 'You\'re on a live group ride';

  @override
  String get groupRideLiveBannerAction => 'Open push-to-talk';

  @override
  String get groupRideRideStats => 'Ride stats';

  @override
  String get maintSettingsTitle => 'Maintenance settings';

  @override
  String get maintCustomizeChecks => 'Customize checks';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Choose what to track and how often';

  @override
  String get maintSyncOdometer => 'Sync odometer';

  @override
  String get maintSyncOdometerSubtitle =>
      'Match the app to your bike\'s real reading';

  @override
  String get maintResetLogSubtitle => 'Mark several items as serviced at once';

  @override
  String get maintDistanceUnits => 'Distance units';

  @override
  String get currencyTitle => 'Currency';

  @override
  String get currencyHint =>
      'Changes the symbol only. Amounts are not converted.';

  @override
  String get maintRunningCosts => 'Running costs';

  @override
  String get maintRunningCostsEmpty =>
      'Set fuel price, mileage and service costs to see what each ride costs';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost per $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Price per litre';

  @override
  String get maintFuelPricePerGallon => 'Price per gallon';

  @override
  String get maintAverageMileage => 'Average mileage';

  @override
  String get maintServiceCosts => 'Service costs';

  @override
  String get maintServiceCostsHint =>
      'Tap an item to set its typical cost. Once you log services with a cost, their average is used instead.';

  @override
  String get maintTypicalCost => 'Typical cost per service';

  @override
  String get maintTypicalCostHelper =>
      'Used to estimate ride cost until you log actual costs.';

  @override
  String maintCostFromHistory(String cost) {
    return 'avg $cost logged';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'typical $cost';
  }

  @override
  String get maintCostNotSet => 'Cost not set';

  @override
  String get rideCostTitle => 'Ride cost';

  @override
  String get rideCostHint =>
      'Add your fuel price, mileage and service costs to see what this ride cost you.';

  @override
  String get rideCostSetUp => 'Set up';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Estimate · $distance km at $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Estimate · $distance mi at $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Fuel $change vs your usual riding (this ride\'s traffic & speed)';
  }

  @override
  String get partOrderButton => 'Order';

  @override
  String partOrderTitle(String part) {
    return 'Order $part';
  }

  @override
  String get partOrderTestingNotice =>
      'This feature is being tested. No real order is placed and nothing is charged.';

  @override
  String get partOrderCod => 'Cash on delivery';

  @override
  String get partOrderName => 'Your name';

  @override
  String get partOrderPhone => 'Phone number';

  @override
  String get partOrderAddress => 'Delivery address';

  @override
  String get partOrderQuantity => 'Quantity';

  @override
  String get partOrderRequired => 'Required';

  @override
  String get partOrderPlace => 'Place demo order';

  @override
  String get partOrderPlacedTitle => 'Demo order recorded';

  @override
  String get partOrderPlacedBody =>
      'This feature is being tested. No order was placed and nothing was charged.';

  @override
  String get noOtherRidersYet => 'No other riders to show yet.';

  @override
  String get loadMore => 'Load more';

  @override
  String get loadOlderMessages => 'Load older messages';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min riding';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count you didn\'t record',
      one: '1 you didn\'t record',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Today';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rides',
      one: '1 ride',
      zero: 'No rides yet',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min riding · $jamMinutes min stopped in traffic';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Includes $count rides you didn\'t record',
      one: 'Includes 1 ride you didn\'t record',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides => 'Detected rides are in your Rides list';

  @override
  String get autoDetectedBadge => 'Auto-detected';

  @override
  String get autoDetectedReportHint =>
      'Auto-detected ride. Tap to report a problem with it.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Hard braking $rate/100 km · −$pct%';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Dusty or wet roads · −$pct%';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Stop-and-go $share% · −$pct%';
  }

  @override
  String adaptedTo(String km) {
    return 'Adapted to your riding: every $km';
  }

  @override
  String get addCustomCheck => 'Add your own check';

  @override
  String get advanceWarning => 'Advance warning';

  @override
  String get advanceWarningHelper =>
      'When \"due soon\" starts. Leave blank for the default.';

  @override
  String get allGoodNothingDue => 'All good, nothing due';

  @override
  String allGoodUntil(String date) {
    return 'All good until ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'at $km';
  }

  @override
  String get bundleBrakeService => 'Brake service';

  @override
  String get bundleChainCare => 'Chain care';

  @override
  String get bundleGeneralService => 'General servicing';

  @override
  String get bundleOilChange => 'Oil change';

  @override
  String get checkNotTracked =>
      'Not tracked. Turn it on in Customize checks to get reminders.';

  @override
  String comingUpNextDays(int days) {
    return 'Coming up · next $days days';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'per $unit, all in';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'First $first → latest $latest · average $avg';
  }

  @override
  String get countingFromBaseline => 'Counting from: ';

  @override
  String get customCheckName => 'Check name';

  @override
  String get customChecksSection => 'Your own checks';

  @override
  String daysShort(int days) {
    return '$days d';
  }

  @override
  String get daysUnit => 'days';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This deletes all $count items logged in this visit, here and in the cloud.',
      one: 'This deletes the logged item here and in the cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Delete visit?';

  @override
  String get doneIt => 'Done it';

  @override
  String dueInDays(int days) {
    return 'in ~$days days';
  }

  @override
  String get dueOverdue => 'overdue';

  @override
  String get dueToday => 'due today';

  @override
  String get dueTomorrow => 'tomorrow';

  @override
  String get editInterval => 'Edit interval';

  @override
  String get editVisitTitle => 'Edit visit';

  @override
  String everyNDays(int days) {
    return 'every $days days';
  }

  @override
  String get exportFailed => 'Couldn\'t create the service record. Try again.';

  @override
  String get exportNothingYet =>
      'Log a service first. There\'s nothing to export yet.';

  @override
  String get exportServiceRecord => 'Export service record';

  @override
  String get exportServiceRecordSubtitle =>
      'A PDF of every visit and receipt, for a buyer or your mechanic';

  @override
  String freeServiceN(int n) {
    return 'Free service #$n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count free services under warranty:',
      one: '1 free service under warranty:',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Gallery';

  @override
  String groupAllGood(int count) {
    return 'All good · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'Coming up · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'Needs attention · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'Check these · $count';
  }

  @override
  String get intervalDaysLabel => 'Or every (days)';

  @override
  String get intervalNeedKmOrDays =>
      'Enter a distance, a number of days, or both';

  @override
  String get intervalSection => 'Interval';

  @override
  String get intervalSourceTemplate => 'From your bike\'s schedule';

  @override
  String get intervalSourceUser => 'Set by you';

  @override
  String get intervalWhicheverFirst => 'Due at whichever comes first.';

  @override
  String get itemHistory => 'History';

  @override
  String lastServiceLine(String details) {
    return 'Last: $details';
  }

  @override
  String get lastServicedLabel => 'Last done: ';

  @override
  String limitsByDate(String date) {
    return 'by $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km or $date, whichever first';
  }

  @override
  String get logItNow => 'Log it now';

  @override
  String get logVisitTitle => 'Log a visit';

  @override
  String get maintAdaptSubtitle =>
      'Shorten intervals for stop-and-go traffic, hard braking and rough roads';

  @override
  String get maintAdaptTitle => 'Adapt to my riding';

  @override
  String maintAlertDueSoon(String item) {
    return '$item due soon';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item is overdue';
  }

  @override
  String get maintDueToday => 'Due today';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return '$km left';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return '$km or $days days left, whichever comes first';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Was due $days days ago',
      one: 'Was due yesterday',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'Over by $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Notify me when something is due, and before papers expire';

  @override
  String get maintRemindersTitle => 'Maintenance reminders';

  @override
  String get maintScheduleNotSet =>
      'Not set up. Tap to choose your bike\'s schedule';

  @override
  String get maintScheduleTitle => 'Schedule & riding conditions';

  @override
  String get maintUnknownStatus => 'Not known yet. Set when it was last done';

  @override
  String get markFixed => 'Fixed';

  @override
  String get moneyTitle => 'Running costs';

  @override
  String nextDueLine(String item, String when) {
    return 'Next: $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Next up: $item';
  }

  @override
  String get notSure => 'Not sure';

  @override
  String get notifChannelMaintenance => 'Maintenance';

  @override
  String get notifChannelMaintenanceDesc =>
      'Service reminders and paperwork expiry';

  @override
  String get odometerAtThatTime => 'Odometer at the time';

  @override
  String get oilBrandLabel => 'Oil used';

  @override
  String get oilDetails => 'Engine oil';

  @override
  String get oilGradeFull => 'Full synthetic';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'Change about every $km $unit or $days days';
  }

  @override
  String get oilGradeMineral => 'Mineral';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Next oil change set to $km $unit or $days days';
  }

  @override
  String get oilGradeSemi => 'Semi-synthetic';

  @override
  String get oneOffJob => 'Something else (one-off)';

  @override
  String get orJoiner => ' or ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc has expired';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc expires in $days days';
  }

  @override
  String get paperworkDrivingLicence => 'Driving licence';

  @override
  String get paperworkEmpty =>
      'Add your tax token, insurance and other papers to be reminded before they expire.';

  @override
  String get paperworkEmptyAbroad =>
      'Add your road tax, insurance and other papers to be reminded before they expire.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Expired on $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Expires $date · $days days left';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Expires $date';
  }

  @override
  String get paperworkFitness => 'Fitness certificate';

  @override
  String get paperworkInspection => 'Vehicle inspection';

  @override
  String get paperworkInsurance => 'Insurance';

  @override
  String get paperworkPickExpiry => 'Pick expiry date';

  @override
  String get paperworkRegistration => 'Registration';

  @override
  String get paperworkRoadTax => 'Road tax';

  @override
  String get paperworkTaxToken => 'Tax token';

  @override
  String get paperworkTitle => 'Papers';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Servicing $maint + fuel $fuel';
  }

  @override
  String get pickDateOptional => 'Date (optional)';

  @override
  String get precheckAllGood => 'All good';

  @override
  String get precheckChain => 'Chain';

  @override
  String get precheckChainHint => 'About 2–3 cm slack, lubed, no tight spots';

  @override
  String get precheckControls => 'Controls';

  @override
  String get precheckControlsHint =>
      'Brakes, clutch, throttle and cables work smoothly';

  @override
  String get precheckInstructions =>
      'Walk round the bike and tap anything that isn\'t right. About 30 seconds.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Flagged in quick check · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Last checked $days days ago',
      one: 'Last checked yesterday',
      zero: 'Checked today',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Lights';

  @override
  String get precheckLightsHint =>
      'Headlight, tail, brake light, indicators, horn';

  @override
  String get precheckNeedsWork => 'Needs attention';

  @override
  String get precheckNever => 'A 30-second walk-round, once a week';

  @override
  String get precheckOil => 'Oil & fluids';

  @override
  String get precheckOilHint =>
      'Oil level in the window, no leaks, brake fluid above MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Save $count issues',
      one: 'Save 1 issue',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Stands';

  @override
  String get precheckStandsHint => 'Side and centre stands spring back';

  @override
  String get precheckTires => 'Tyres & wheels';

  @override
  String get precheckTiresHint => 'Pressure, tread, no cuts or bulges';

  @override
  String get precheckTitle => 'Quick check';

  @override
  String projectedDue(String date, String when) {
    return 'Projected: $date ($when)';
  }

  @override
  String get quickPicks => 'Quick picks';

  @override
  String get receiptLabel => 'Receipt';

  @override
  String get receiptPickFailed => 'Couldn\'t add that photo.';

  @override
  String get remindMeLater => 'Remind me later';

  @override
  String get removeCheck => 'Remove check';

  @override
  String get ridingProfileNormal => 'Mostly paved roads';

  @override
  String get ridingProfileNormalHelper =>
      'City and highway riding on decent roads.';

  @override
  String get ridingProfileSevere => 'Dusty, wet or broken roads';

  @override
  String get ridingProfileSevereHelper =>
      'Construction dust, waterlogged streets, rough village roads. Air filter and chain come due sooner.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return '$km left';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return '$km or $days days left';
  }

  @override
  String rowOverBy(String km) {
    return '$km over';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days over',
      one: '1 day over',
      zero: 'Due today',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Save visit · $count items';
  }

  @override
  String get scheduleApproximate => 'Approximate';

  @override
  String get scheduleVerified => 'From the manual';

  @override
  String get serviceRecordColCost => 'Cost';

  @override
  String get serviceRecordColDate => 'Date';

  @override
  String get serviceRecordColOdometer => 'Odometer';

  @override
  String get serviceRecordColShop => 'Workshop';

  @override
  String get serviceRecordColWork => 'Work done';

  @override
  String get serviceRecordFooter =>
      'Made with ThrottleIQ from the owner\'s own records';

  @override
  String serviceRecordGenerated(String date) {
    return 'Made on $date';
  }

  @override
  String get serviceRecordTitle => 'Service record';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count visits',
      one: '1 visit',
    );
    return '$_temp0 · $total in total';
  }

  @override
  String get serviceVisit => 'Service visit';

  @override
  String get setLastDone => 'Set last done';

  @override
  String get setLastDoneHelper =>
      'Roughly is fine. It\'s only where the countdown starts.';

  @override
  String setLastDoneTitle(String item) {
    return 'When was $item last done?';
  }

  @override
  String get setupCardBody =>
      'Pick your bike\'s schedule and say when the oil was last changed, and every due date becomes real.';

  @override
  String get setupCardTitle => 'Set up maintenance';

  @override
  String get setupLastOilQuestion => 'When was the oil last changed?';

  @override
  String get setupOilLabel => 'Engine oil';

  @override
  String get setupOilUnknown => 'I don\'t know';

  @override
  String get setupOthersSame => 'Everything else was done at that service too';

  @override
  String get setupResetIntervals =>
      'Use this schedule\'s intervals for every check';

  @override
  String get setupResetIntervalsHelper =>
      'Replaces intervals you\'ve edited. Off keeps your edits.';

  @override
  String get setupRoadsLabel => 'Your roads';

  @override
  String get setupSave => 'Save and show my maintenance';

  @override
  String get setupScheduleLabel => 'Service schedule';

  @override
  String get setupTelemetryNote =>
      'Traffic and braking are measured from your rides. You can turn that off in settings.';

  @override
  String get setupTitle => 'Maintenance setup';

  @override
  String get shopKindAuthorized => 'Service centre';

  @override
  String get shopKindLocal => 'Local mechanic';

  @override
  String get shopKindSelf => 'Did it myself';

  @override
  String get shopNameHint => 'e.g. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Where';

  @override
  String get showAllItems => 'Show all items';

  @override
  String showMoreVisits(int count) {
    return 'Show $count more';
  }

  @override
  String get showTrackedOnly => 'Show tracked only';

  @override
  String snoozedFor(int days) {
    return 'OK, it\'ll be back in $days days.';
  }

  @override
  String get spendOil => 'Engine oil & filter';

  @override
  String get spendParts => 'Other parts & work';

  @override
  String get spendVisits => 'Servicing (not itemised)';

  @override
  String get spentLast12Months => 'spent in the last 12 months';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get today => 'Today';

  @override
  String get undo => 'Undo';

  @override
  String get upNext => 'Up next';

  @override
  String get visitDetails => 'Visit details';

  @override
  String get visitPickSomething => 'Tick at least one thing that was done.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logged $count items',
      one: 'Logged 1 item',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Total bill (optional)';

  @override
  String get visitUpdated => 'Visit updated';

  @override
  String get warnDaysBefore => 'Days before';

  @override
  String warnKmBefore(String unit) {
    return '$unit before';
  }

  @override
  String get whatWasDone => 'What was done';

  @override
  String get odometerPhotoHelper => 'Type the reading shown in your photo.';

  @override
  String get forumPulse => 'Pulse';

  @override
  String get forumHubs => 'Hubs';

  @override
  String get pulseFilterAll => 'All';

  @override
  String get pulseFilterMyBikes => 'My bikes';

  @override
  String get pulseFilterHelp => 'Help & fixes';

  @override
  String get pulseFilterDiy => 'DIY guides';

  @override
  String get pulseFilterMostVoted => 'Most voted';

  @override
  String get pulseFilterSaved => 'Saved';

  @override
  String get pulseEmptyTitle => 'Your pit wall is quiet';

  @override
  String get pulseEmptyBody =>
      'Follow a few hubs or add your bike in Garage, and their latest discussions land here.';

  @override
  String get pulseExploreHubs => 'Explore hubs';

  @override
  String get pulseNoPostsYet => 'No discussions in your hubs yet. Start one!';

  @override
  String get pulseNoMatches => 'No posts match this filter yet.';

  @override
  String get pulseNoSaved => 'Tap the bookmark on any post to save it here.';

  @override
  String get savePost => 'Save post';

  @override
  String get unsavePost => 'Remove from saved';

  @override
  String get searchForumsHint => 'Search forums, brands, riders';

  @override
  String get startDiscussion => 'Start a discussion';

  @override
  String get createRiderClub => 'Create club';

  @override
  String get yourGarageHubs => 'Your garage';

  @override
  String get garageHubEmpty =>
      'Add your bike in Garage to unlock owner-only troubleshooting and tuning discussions.';

  @override
  String get openGarage => 'Open Garage';

  @override
  String get askOwners => 'Ask owners';

  @override
  String get browseModelBoard => 'Browse board';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count threads',
      one: '1 thread',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Brand paddocks';

  @override
  String get openPaddock => 'Open paddock';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count riders',
      one: '1 rider',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Topic boards';

  @override
  String get communityClubs => 'Rider clubs';

  @override
  String get clubMaintainerBadge => 'Maintainer';

  @override
  String get boardWrenchBench => 'The Wrench Bench';

  @override
  String get boardWrenchBenchBlurb => 'Maintenance, servicing, DIY fixes';

  @override
  String get boardSparkPlug => 'Spark Plug Corner';

  @override
  String get boardSparkPlugBlurb => 'Electrical, battery, ECU tuning';

  @override
  String get boardApexLab => 'Apex Lab';

  @override
  String get boardApexLabBlurb => 'Riding skills, track days, cornering';

  @override
  String get boardTwoStroke => 'Two-Stroke Smoke';

  @override
  String get boardTwoStrokeBlurb => 'Classic 2Ts, carbs, premix';

  @override
  String get boardEngineRebuild => 'Engine Rebuild';

  @override
  String get boardEngineRebuildBlurb => 'Top ends, bottom ends, machining';

  @override
  String get boardOilReviews => 'Oil Reviews';

  @override
  String get boardOilReviewsBlurb => 'Engine oil, grades, change intervals';

  @override
  String get boardDirtTrails => 'Dirt & Trails';

  @override
  String get boardDirtTrailsBlurb => 'Off-road bikes and trail riding';

  @override
  String get boardMileageLab => 'Mileage Lab';

  @override
  String get boardMileageLabBlurb => 'Fuel economy tips and real numbers';

  @override
  String openBrandForumNamed(String brand) {
    return 'Open the \"$brand\" brand forum';
  }

  @override
  String get forumPostTypeLabel => 'Post type';

  @override
  String get forumPostTypeTroubleshoot => 'Troubleshoot';

  @override
  String get forumPostTypeDiyGuide => 'DIY guide';

  @override
  String get forumPostTypeGearReview => 'Gear review';

  @override
  String get forumPostTypeGeneral => 'General';

  @override
  String get forumTagSolved => 'Solved';

  @override
  String get forumTagHelpNeeded => 'Help needed';

  @override
  String get forumTagGuide => 'Guide';

  @override
  String get forumTagGear => 'Gear';

  @override
  String get forumAttachMyBike => 'Show my bike on this post';

  @override
  String get forumNoBikeToAttach =>
      'Add a bike in Garage to show it on your posts.';

  @override
  String get forumAttachmentRide => 'Ride summary';

  @override
  String get forumAttachmentMaintenance => 'Maintenance log';

  @override
  String get forumRemoveAttachment => 'Remove attachment';

  @override
  String attachmentSharedFrom(String name) {
    return 'Shared from $name\'s own log.';
  }

  @override
  String get forumAcceptedSolution => 'Accepted solution';

  @override
  String get forumAcceptSolution => 'Accept as solution';

  @override
  String get forumUnacceptSolution => 'Remove as solution';

  @override
  String get forumMarkSolved => 'Mark solved';

  @override
  String get forumReopen => 'Reopen';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Couldn\'t update the solution: $e';
  }

  @override
  String get shareToForum => 'Share to forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Ride on $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Add photos ($count/$max)';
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
    return 'Could not upload photo(s): $e';
  }

  @override
  String get chatTyping => 'typing…';

  @override
  String get signOutFailed => 'Could not sign out. Please try again.';

  @override
  String get deleteAccountFailed =>
      'Could not delete your account. Please try again.';

  @override
  String get deleteAccountOffline =>
      'No connection. Check your internet and try again.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version of ThrottleIQ no longer works with the server. Install the latest version to keep using the app.';

  @override
  String get updateRequiredAction => 'Get the latest version';

  @override
  String get updateRequiredPlayAction => 'Update on Google Play';

  @override
  String get updateRequiredExportRides => 'Export my rides';

  @override
  String get updateRequiredNoRidesToExport =>
      'There are no rides on this phone to export.';

  @override
  String get sideloadBlockedTitle => 'Install ThrottleIQ from Google Play';

  @override
  String get sideloadBlockedBody =>
      'This copy of ThrottleIQ wasn\'t installed from Google Play (for example, an APK you downloaded or built yourself), so it can\'t connect to the server. Install it from Google Play, or look around in demo mode.';

  @override
  String get sideloadBlockedPlayAction => 'Open the Play Store';

  @override
  String get sideloadBlockedTesting =>
      'Google Play unavailable on your device? Message us on WhatsApp (01327045005) for help.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Message on WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Try demo mode';

  @override
  String get reauthRequiredTitle => 'Confirm it\'s you';

  @override
  String get reauthRequiredBody =>
      'For your security, confirm your password to delete your account.';

  @override
  String get reauthWrongPassword => 'That password is incorrect.';

  @override
  String get reauthFailed =>
      'Could not confirm your identity. Account not deleted.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Also delete (optional):';

  @override
  String get archiveOptSharedRides => 'Shared rides';

  @override
  String get archiveOptSharedRidesHint =>
      'Removes this bike\'s rides from the community feed.';

  @override
  String get archiveOptMiles => 'Calculated miles';

  @override
  String get archiveOptMilesHint =>
      'Resets this bike\'s distance and ride counters. The rides stay in your history.';

  @override
  String get archiveOptServiceLogs => 'Service logs';

  @override
  String get archiveOptServiceLogsHint =>
      'Deletes this bike\'s maintenance history.';

  @override
  String get archiveOptPhotos => 'Photos';

  @override
  String get archiveOptPhotosHint =>
      'Removes the bike picture and service receipts.';

  @override
  String get archiveBikeConfirm => 'Archive bike';

  @override
  String get bikeArchivedTitle => 'Bike archived';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike is archived. On $date, three months from now, the bike and all its rides and logs will be permanently deleted. Until then you can unarchive it, download a copy of its data, or delete it now.';
  }

  @override
  String get downloadLocalCopy => 'Download a local copy';

  @override
  String get deleteNowAction => 'Delete now';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
      zero: 'less than a day',
    );
    return 'Deleted in $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Could not export: $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Could not remove the shared rides, so the bike was not archived. Check your connection and try again.';

  @override
  String get badgeHowToEarn => 'How to earn it';

  @override
  String badgeEarnedOn(String date) {
    return 'Earned $date';
  }

  @override
  String get badgeEarnedStatus => 'Earned';

  @override
  String get badgeLockedStatus => 'Locked';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return '$remaining $unit to go';
  }

  @override
  String get badgeShareAction => 'Share';

  @override
  String badgeShareText(String badge) {
    return 'I earned the $badge badge on ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Tap for details';

  @override
  String tourStepCounter(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get tourBack => 'Back';

  @override
  String get tourNext => 'Next';

  @override
  String get tourFinish => 'Start riding';

  @override
  String get tourShowMeLive => 'Show me the screen';

  @override
  String get tourRecordTitle => 'Ready, set, ride';

  @override
  String get tourRecordSubtitle =>
      'The Record tab is home base: pick a bike, choose how you ride, and go.';

  @override
  String get tourRecordBikeTitle => 'Your active bike';

  @override
  String get tourRecordBikeBody =>
      'The bike card up top is the one this ride counts toward. Tap it to switch bikes.';

  @override
  String get tourRecordModeTitle => 'Solo or group';

  @override
  String get tourRecordModeBody =>
      'Ride solo, or start a group ride and invite friends or share a join code.';

  @override
  String get tourRecordStartTitle => 'Hold to start';

  @override
  String get tourRecordStartBody =>
      'Press and hold the start ring, so a stray tap never starts a ride.';

  @override
  String get tourCockpitTitle => 'Your live cockpit';

  @override
  String get tourCockpitSubtitle =>
      'Once you start, a cockpit you can read at a glance takes over the screen.';

  @override
  String get tourCockpitLocation => 'Record › Start ride';

  @override
  String get tourCockpitGaugesTitle => 'Speed at a glance';

  @override
  String get tourCockpitGaugesBody =>
      'Big live speed, distance and average speed, readable from a handlebar mount. Pause, resume or end any time.';

  @override
  String get tourCockpitShareTitle => 'Share your live location';

  @override
  String get tourCockpitShareBody =>
      'Send family a live link so they can follow your ride. It stops when the ride ends.';

  @override
  String get tourCockpitSafetyTitle => 'Ride alerts';

  @override
  String get tourCockpitSafetyBody =>
      'Get warned about overspeed, hard braking and fatigue. ThrottleIQ does not detect crashes or contact anyone for you yet.';

  @override
  String get tourAutoTitle => 'Auto tracking';

  @override
  String get tourAutoSubtitle =>
      'Forgot to press start? ThrottleIQ can notice your rides and log them for you.';

  @override
  String get tourAutoLocation => 'Garage › Settings';

  @override
  String get tourAutoDetectTitle => 'Turn it on once';

  @override
  String get tourAutoDetectBody =>
      'Turn on \"Detect rides automatically\" in Settings and recording starts by itself when you ride off.';

  @override
  String get tourAutoFilterTitle => 'Skips short trips';

  @override
  String get tourAutoFilterBody =>
      'Walks and very short trips are skipped. A bus or car trip can still be recorded: delete it and its distance comes off your bike.';

  @override
  String get tourAutoHistoryTitle => 'Review detections';

  @override
  String get tourAutoHistoryBody =>
      'Detected rides appear in your Rides list. Open one to check it or delete it.';

  @override
  String get tourRidesTitle => 'Your riding, in numbers';

  @override
  String get tourRidesSubtitle =>
      'The Rides tab turns every trip into trends, a score and badges.';

  @override
  String get tourRidesScoreTitle => 'Score and rider rank';

  @override
  String get tourRidesScoreBody =>
      'Your score shows how smoothly you ride. Your rank grows with the distance you cover.';

  @override
  String get tourRidesChartsTitle => 'Trend charts';

  @override
  String get tourRidesChartsBody =>
      'Open the Analytics tab for distance and speed over time. In History, open All rides to sort them and see any ride\'s summary.';

  @override
  String get tourRidesBadgesTitle => 'Badges';

  @override
  String get tourRidesBadgesBody =>
      'Tap your photo next to Your Journey to open your profile. Your badges are there; tap any badge to see what it takes to unlock.';

  @override
  String get tourGarageTitle => 'Your garage';

  @override
  String get tourGarageSubtitle =>
      'Every bike you own, each with its own rides, distance and service history.';

  @override
  String get tourGarageActiveTitle => 'Set the active bike';

  @override
  String get tourGarageActiveBody =>
      'New rides and kilometres go to the active bike. Switch it any time.';

  @override
  String get tourGarageDetailTitle => 'Your bike\'s page';

  @override
  String get tourGarageDetailBody =>
      'Tap a bike to open its maintenance page: checks, fuel and rides. Edit its photo and specs from the ⋮ menu.';

  @override
  String get tourGarageArchiveTitle => 'Archive old bikes';

  @override
  String get tourGarageArchiveBody =>
      'Sold a bike? Archive it. It stays under Archived bikes for 90 days, and you can unarchive it until then.';

  @override
  String get tourMaintenanceTitle => 'Maintenance on schedule';

  @override
  String get tourMaintenanceSubtitle =>
      'Service reminders based on the kilometres you actually ride.';

  @override
  String get tourMaintenanceLocation => 'Garage › Maintenance';

  @override
  String get tourMaintenanceDueTitle => 'What\'s due, at a glance';

  @override
  String get tourMaintenanceDueBody =>
      'Oil, chain, brakes and more, each with a colour-coded countdown to its next service.';

  @override
  String get tourMaintenanceOdoTitle => 'Sync the odometer';

  @override
  String get tourMaintenanceOdoBody =>
      'Enter your bike\'s real odometer reading now and then to keep every countdown accurate.';

  @override
  String get tourMaintenanceLogTitle => 'Log a service';

  @override
  String get tourMaintenanceLogBody =>
      'Record what was done and the countdown starts over.';

  @override
  String get tourPlacesTitle => 'Rider places';

  @override
  String get tourPlacesSubtitle =>
      'Fuel, workshops, parts and hangouts near you, on a map or in a list.';

  @override
  String get tourPlacesMapTitle => 'Map and filters';

  @override
  String get tourPlacesMapBody =>
      'Filter by category, switch between map and list, and get directions to any place.';

  @override
  String get tourPlacesSavedTitle => 'Saved places';

  @override
  String get tourPlacesSavedBody =>
      'Tap Saved, next to All, to see the places you bookmarked. They work offline.';

  @override
  String get tourPlacesAddTitle => 'Add a place';

  @override
  String get tourPlacesAddBody =>
      'Know a good mechanic? Add it, and rate places to help other riders.';

  @override
  String get tourSocialTitle => 'Ride together';

  @override
  String get tourSocialSubtitle =>
      'Share rides, find riders and talk bikes, all in one place.';

  @override
  String get tourSocialFeedTitle => 'Ride feed and people';

  @override
  String get tourSocialFeedBody =>
      'See shared rides, find riders to follow, and message them directly.';

  @override
  String get tourSocialForumsTitle => 'Forums';

  @override
  String get tourSocialForumsBody =>
      'Bike-model forums for mods, problems and meetups.';

  @override
  String get tourSocialGroupTitle => 'Group rides';

  @override
  String get tourSocialGroupBody =>
      'Ride as a pack on a live map, with push-to-talk to the whole group.';

  @override
  String get tourProfileTitle => 'Your rider profile';

  @override
  String get tourProfileSubtitle =>
      'Your public page: stats, garage, followers and who you follow.';

  @override
  String get tourProfileLocation => 'Garage › View profile';

  @override
  String get tourProfileQrTitle => 'Follow by QR';

  @override
  String get tourProfileQrBody =>
      'Show your QR code so a riding buddy can follow you in one scan, or scan theirs.';

  @override
  String get tourProfilePrivacyTitle => 'You choose who sees what';

  @override
  String get tourProfilePrivacyBody =>
      'Under Edit profile, decide who can see your profile and your bikes.';

  @override
  String get tourProfileSafeQrTitle => 'SafeQR medical card';

  @override
  String get tourProfileSafeQrBody =>
      'In Settings, set up a scannable card with your blood group and emergency contacts for first responders.';

  @override
  String get tourForumsFindTitle => 'Find your bike\'s forum';

  @override
  String get tourForumsFindBody =>
      'Recent posts open first. Scroll a little for your bike\'s forum, Brands and topic boards, or search by bike or topic.';

  @override
  String get tourForumsAskTitle => 'Ask and answer';

  @override
  String get tourForumsAskBody =>
      'Tap Post to ask about a problem or share a DIY guide or gear review. The answer that fixed it is marked as the solution.';

  @override
  String get tourForumsBikeTitle => 'Show your bike';

  @override
  String get tourForumsBikeBody =>
      'Attach your bike or a maintenance log to a post, so others know exactly what you ride.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Every bike you own, each with its own odometer and service history.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'Maintenance opens on the active bike. Switch it any time.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Tap a bike to open its maintenance page: checks and fuel. Edit its photo and specs from the ⋮ menu.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Your public page: stats and garage.';

  @override
  String get fuelTitle => 'Fuel';

  @override
  String get fuelLogTitle => 'Fuel log';

  @override
  String get fuelAddTitle => 'Log fill-up';

  @override
  String get fuelEditTitle => 'Edit fill-up';

  @override
  String get fuelLitersLabel => 'Litres';

  @override
  String get fuelGallonsLabel => 'Gallons';

  @override
  String get fuelKmAgoLabel => 'Filled how many km ago? (optional)';

  @override
  String get fuelMilesAgoLabel => 'Filled how many miles ago? (optional)';

  @override
  String get fuelKmAgoHint =>
      'Forgot to log it? Enter the km ridden since and the odometer is set back.';

  @override
  String get fuelMilesAgoHint =>
      'Forgot to log it? Enter the miles ridden since and the odometer is set back.';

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
    return '$item in $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item overdue by $when';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item due now';
  }

  @override
  String get widgetServiceFallback => 'Service';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'No data yet';

  @override
  String get widgetNoServiceData => 'No service data yet';

  @override
  String get widgetNoBike => 'No bike yet';

  @override
  String get widgetNoFuelData => 'No fills yet';

  @override
  String widgetStreakDays(int count) {
    return '${count}d streak';
  }

  @override
  String get fuelTotalCostLabel => 'Total paid';

  @override
  String get fuelPricePerLiterLabel => 'Price per litre';

  @override
  String get fuelPriceHint =>
      'Fill any two of litres, total paid and price per litre; the third is worked out.';

  @override
  String get fuelPriceHintGallons =>
      'Fill any two of gallons, total paid and price per gallon; the third is worked out.';

  @override
  String get fuelFullTankLabel => 'Filled to full';

  @override
  String fuelFullTankHint(String unit) {
    return 'Needed for $unit. Turn off for a partial top-up.';
  }

  @override
  String get fuelStationLabel => 'Station (optional)';

  @override
  String get fuelSave => 'Save fill-up';

  @override
  String get fuelSaved => 'Fill-up saved';

  @override
  String get fuelUpdated => 'Fill-up updated';

  @override
  String get fuelSaveFailed => 'Couldn\'t save the fill-up. Please try again.';

  @override
  String get fuelDeleteTitle => 'Delete this fill-up?';

  @override
  String get fuelDeleteBody =>
      'It will be removed from this phone and your backup.';

  @override
  String get fuelDeleted => 'Fill-up deleted';

  @override
  String get fuelMoneyRequired => 'Enter the total or the price per litre';

  @override
  String get fuelMoneyRequiredGallons =>
      'Enter the total or the price per gallon';

  @override
  String get fuelOdometerBelowEarlier =>
      'Lower than an earlier fill-up\'s odometer';

  @override
  String get visitOdometerBelowEarlier =>
      'Lower than an earlier visit\'s reading. If the odometer was replaced, you can still save.';

  @override
  String get fuelOdometerAboveLater =>
      'Higher than a later fill-up\'s odometer';

  @override
  String get fuelEmptyTitle => 'No fill-ups logged yet';

  @override
  String fuelEmptyBody(String unit) {
    return 'Log each fill-up to see your real $unit and fuel spend.';
  }

  @override
  String get fuelPartial => 'Partial';

  @override
  String fuelAvgEfficiency(String unit) {
    return 'Avg $unit';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Last $unit';
  }

  @override
  String get fuelTotalSpent => 'Fuel spend';

  @override
  String get fuelTotalLiters => 'Litres';

  @override
  String fuelCostPerKm(String unit) {
    return 'Cost per $unit';
  }

  @override
  String get fuelAvgPrice => 'Avg price/L';

  @override
  String get fuelAvgPriceGallon => 'Avg price/gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fill-ups',
      one: '1 fill-up',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return '$unit shows up after two full-tank fill-ups.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'No fill-ups yet. Log one to track $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Avg $efficiency $unit · last fill $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Last fill $date';
  }

  @override
  String get archiveOptFuelLogs => 'Fuel logs';

  @override
  String get archiveOptFuelLogsHint => 'Deletes this bike\'s fill-up history.';

  @override
  String get chartFuelSpend => 'Fuel spend per month';

  @override
  String get chartFuelEfficiency => 'Fuel efficiency';

  @override
  String get chartFuelCostPerKm => 'Fuel cost per km';

  @override
  String get chartFuelGallons => 'Gallons per month';

  @override
  String get chartFuelLiters => 'Litres per month';

  @override
  String get fuelChartEmptyHint => 'Log fuel fill-ups to see this';

  @override
  String get analyticsColMonth => 'Month';

  @override
  String get analyticsColFillUps => 'Fill-ups';

  @override
  String get analyticsColDistance => 'Distance';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Your highest was $value in $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count full-tank stretches',
      one: '1 full-tank stretch',
    );
    return 'Average $value over $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Log two full-tank fill-ups to measure this.';

  @override
  String get oemGuideTitle => 'Keep rides recording';

  @override
  String oemGuideIntro(String brand) {
    return '$brand phones close apps in the background to save battery, which can cut a ride short. Change these three settings once.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Turn on Autostart (also called Auto-launch or Background start) for ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Open Autostart settings';

  @override
  String get oemGuideStepBattery =>
      'In ThrottleIQ\'s app info, set Battery to \"No restrictions\" or \"Allow background activity\".';

  @override
  String get oemGuideStepLock =>
      'In recent apps, lock ThrottleIQ (long-press or pull down its card) so clearing them doesn\'t close it.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Step-by-step guide for $brand phones';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Rides cut short on $brand?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return '$brand phones can close ThrottleIQ mid-ride to save battery. Three settings stop that, and it takes a minute.';
  }

  @override
  String get oemGuideShowMe => 'Show me';

  @override
  String get oemGuideStepSleepingApps =>
      'In Battery (Device care) → Background usage limits, remove ThrottleIQ from Sleeping apps and Deep sleeping apps.';

  @override
  String get oemGuideOpenBatterySettings => 'Open battery settings';

  @override
  String get oemGuideSettingsTitle => 'Rides keep stopping?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Battery settings that keep $brand phones recording';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Some phones close apps in the background to save battery, which can cut a ride short. If that keeps happening, change these three settings once.';

  @override
  String get oemGuideMoreHelpGeneric => 'Step-by-step guides for other phones';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Battery settings that keep your phone recording';

  @override
  String get yourThrottleIqSection => 'Your ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Keep only what you use. Turning something off hides it and stops what it collects. Nothing is deleted, so you can turn it back on any time.';

  @override
  String get communityFieldLabel => 'Community';

  @override
  String get communityFullLabel => 'Everything';

  @override
  String get communityFullDescription => 'Rides, riders & forums';

  @override
  String get communityForumsLabel => 'Forums only';

  @override
  String get communityForumsDescription => 'No feed or people';

  @override
  String get communityOffLabel => 'Off';

  @override
  String get communityOffDescription => 'No community';

  @override
  String get placesModuleTitle => 'Places & routes';

  @override
  String get placesModuleSubtitle =>
      'Fuel, mechanics, checkposts and saved routes';

  @override
  String get rideTrackingModuleTitle => 'Ride tracking';

  @override
  String get rideTrackingModuleSubtitle =>
      'Recording, ride analytics and automatic odometer. Uses your location.';

  @override
  String get moduleKeepOnAction => 'Keep it on';

  @override
  String get moduleTurnOffAction => 'Turn off';

  @override
  String get communityForumsOnlyWarningTitle => 'Hide rides and riders?';

  @override
  String get communityForumsOnlyWarningBody =>
      'You won\'t see rides others share, and you can\'t follow, message or group-ride with anyone. Riders on the same roads are often the first to warn about a closed road.';

  @override
  String get communityOffWarningTitle => 'Turn off the community?';

  @override
  String get communityOffWarningBody =>
      'You\'ll also lose the forums, where owners of your exact bike answer questions and share fixes. Anything you already posted stays up.';

  @override
  String get placesOffWarningTitle => 'Turn off Places?';

  @override
  String get placesOffWarningBody =>
      'You won\'t see places added by riders or from OpenStreetMap (fuel stations, mechanics, police checkposts, speed cameras) or your saved routes.';

  @override
  String get rideTrackingOffWarningTitle => 'Turn off ride tracking?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ will stop using your location. Ride recording, analytics and trip detection turn off, and service reminders can only use the odometer readings you enter. Your past rides are kept.';

  @override
  String get rideTrackingOffDuringRide =>
      'Finish your ride before turning ride tracking off.';

  @override
  String get modulesUpdatedSnack =>
      'Done. Your tabs now show only what you use.';

  @override
  String get simpleRidesWeekTitle => 'Last 7 days';

  @override
  String get simpleRidesListTitle => 'Your rides';

  @override
  String get simpleRidesFuel => 'Fuel cost (estimate)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Kilometres ridden each day, last 7 days: $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Fuel about $amount';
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
  String get simpleRidesEmptyTitle => 'No rides yet';

  @override
  String get simpleRidesEmptyBody =>
      'Start a ride and it shows up here with its distance, time and fuel cost.';

  @override
  String get simpleRidesStartRide => 'START RIDE';

  @override
  String get simpleRidesNoBikeTitle => 'Add your bike first';

  @override
  String get simpleRidesNoBikeBody =>
      'Rides are saved to your bike, so add it to start.';

  @override
  String get simpleRidesAddBike => 'Add bike';

  @override
  String get simpleRidesDistance => 'Distance';

  @override
  String get simpleRidesTime => 'Time';

  @override
  String get simpleRidesTopSpeed => 'Top speed';

  @override
  String get simpleRidesAvgSpeed => 'Average speed';

  @override
  String get simpleRidesNotFound => 'This ride isn\'t on this phone.';

  @override
  String get simpleBikeChecksTitle => 'Maintenance';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Done';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checks are fine',
      one: '1 check is fine',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'No checks set up yet. Tell us when each was last done and we\'ll remind you.';

  @override
  String get simpleBikeSetupAction => 'Set up maintenance';

  @override
  String get simpleBikeFuelTitle => 'Fuel history';

  @override
  String get simpleBikeFuelEmpty => 'No fill-ups yet.';

  @override
  String get simpleBikeAddFuel => 'Add fuel';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'Find nearby';

  @override
  String get simpleBikeNearbyAction => 'Find fuel and mechanics near me';

  @override
  String get simpleBikeNearbyFuel => 'Fuel stations';

  @override
  String get simpleBikeNearbyGarage => 'Mechanics';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'None found within $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return '$km $unit away';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Add your bike first';

  @override
  String get simpleBikeNoBikeBody =>
      'Its service checks, fuel and papers show up here.';

  @override
  String get simpleBikeAddBike => 'Add bike';

  @override
  String get simpleModeTitle => 'Simple mode';

  @override
  String get simpleModeSubtitle =>
      'Just the basics: big buttons, plain numbers. Turn it off any time to get everything back.';

  @override
  String get simpleModeOnTitle => 'Switch to Simple mode?';

  @override
  String get simpleModeOnBody =>
      'You\'ll see just the basics. Forums, chat, the ride feed, Places, routes and detailed stats are hidden, not deleted. Turn it off any time in Settings to get them back.';

  @override
  String get simpleModeOnAction => 'Switch to Simple';

  @override
  String get simpleModeNavHome => 'Home';

  @override
  String get simpleModeNavBike => 'Bike';

  @override
  String get simpleModeOffSnack => 'Full app is back.';

  @override
  String get simpleModeCommunityPeople =>
      'Simple mode keeps People: find riders and follow them. Forums, chat and the ride feed are hidden.';

  @override
  String get simpleModeCommunityHidden => 'Community is hidden in Simple mode.';

  @override
  String get simpleHomeOpenRide => 'Ride running: open it';

  @override
  String get simpleHomeNoBike =>
      'Add your bike to see your rides, fuel and service in one place.';

  @override
  String get simpleHomeNoFuel =>
      'No fuel added yet. Add your next fill to see what you spend and your mileage.';

  @override
  String get simpleHomeThisMonth => 'This month';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit ridden';
  }

  @override
  String get simpleHomeFuelSpent => 'spent on fuel';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Mileage $kmpl $unit · good';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Mileage $kmpl $unit · okay';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Mileage $kmpl $unit · lower than usual';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'Your usual: $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Mileage: not enough data yet. Fill the tank full twice to see it.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Mileage $kmpl $unit · one more full tank to judge it';
  }

  @override
  String get simpleHomeHelp => 'Emergency';

  @override
  String get simpleHomeHelpTitle => 'Emergency';

  @override
  String get simpleHomeHelpBody =>
      'Call a family contact, or text them where you are. Nothing is sent until you press send in your messages app.';

  @override
  String get simpleHomeSendLocation => 'Send my location';

  @override
  String simpleHomeLocationSms(String link) {
    return 'I need help. I\'m here: $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Couldn\'t get your location. Check that location is on, then try again.';

  @override
  String get simpleHomeSmsFailed => 'Couldn\'t open your messages app.';

  @override
  String get simpleHomeNoContacts => 'You haven\'t added a family contact yet.';

  @override
  String get simpleHomeAddContact => 'Add a family contact';

  @override
  String get simpleHomeContactsFailed =>
      'Couldn\'t load your family contacts. Check your internet, then try again.';

  @override
  String get manualOdometerHint =>
      'Rides aren\'t tracked, so update this now and then to keep service reminders accurate.';

  @override
  String get phonePlacementLabel => 'Phone';

  @override
  String get phonePlacementMount => 'On a mount';

  @override
  String get phonePlacementPocket => 'In a pocket';

  @override
  String get phonePlacementBag => 'In a bag';

  @override
  String get phonePlacementHint => 'Helps the app tell a fall from a bump.';

  @override
  String impactQuestionTitle(String time) {
    return 'Possible fall at $time';
  }

  @override
  String get impactQuestionBody =>
      'Your phone felt a hard knock and then stopped moving. Did you fall?';

  @override
  String get impactAnswerYes => 'Yes, I fell';

  @override
  String get impactAnswerPhoneFell => 'No, my phone fell';

  @override
  String get impactAnswerBump => 'No, just a bump';

  @override
  String get impactAnswerJump => 'No, a jump or landing';

  @override
  String get rideTerrainOffRoad => 'Off-road';

  @override
  String get rideTerrainTooltip =>
      'Off-road mode: jump landings aren\'t flagged as falls';

  @override
  String get impactAnswerHardStop => 'No, I braked hard';

  @override
  String get impactAnswerUnsure => 'Not sure';

  @override
  String get impactFollowUpTitle =>
      'Glad you\'re OK. Two quick questions help the app learn:';

  @override
  String get impactSeverityLabel => 'How bad was it?';

  @override
  String get impactSeverityNone => 'No injury';

  @override
  String get impactSeverityMinor => 'Minor injury';

  @override
  String get impactSeverityMedical => 'Needed medical help';

  @override
  String get impactSurfaceLabel => 'Road surface';

  @override
  String get surfacePaved => 'Paved';

  @override
  String get surfaceBroken => 'Broken road';

  @override
  String get surfaceDirt => 'Dirt';

  @override
  String get surfaceGravel => 'Gravel';

  @override
  String get surfaceWet => 'Wet';

  @override
  String get surfaceRailCrossing => 'Rail crossing';

  @override
  String get surfaceSpeedBump => 'Speed bump';

  @override
  String get impactSaveAnswer => 'Save';

  @override
  String get impactThanks => 'Thanks — that helps.';

  @override
  String get reportCrashAction => 'Report a crash or fall';

  @override
  String get reportCrashTitle => 'When did it happen?';

  @override
  String get reportCrashBody =>
      'Slide to the moment you fell. It helps the app learn the falls it missed.';

  @override
  String get reportCrashSaved => 'Reported. Thank you.';

  @override
  String get crashResearchTitle => 'Help improve crash detection';

  @override
  String get crashResearchDesc =>
      'Shares your answers about falls and the sensor readings around them, without your name or exact location (only a ~1 km area). Off by default.';

  @override
  String get editRide => 'Edit ride';

  @override
  String get seeMore => 'See more';

  @override
  String get deleteRide => 'Delete ride';

  @override
  String get deleteSharedPostBody =>
      'This only deletes the shared post. Your ride data stays in your history.\n\nTo delete everything about this ride, go to Rides → History → that ride → Delete.';

  @override
  String get deleteRideConfirmTitle => 'Delete this ride?';

  @override
  String get deleteRideConfirmBody =>
      'This permanently deletes the ride, its route and stats from your history. Its shared post, if any, is removed too. This can\'t be undone.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Could not save changes: $e';
  }

  @override
  String get rideActionsTooltip => 'Ride actions';

  @override
  String get copCheckpointHere => 'Cop checkpoint here';

  @override
  String get parkingPinHere => 'Parking pin';

  @override
  String get batterySaver => 'Battery saver';

  @override
  String get minimizeRide => 'Minimize';

  @override
  String get checkpointExpiresInDay => 'Expires in 24 h';

  @override
  String get checkpointPermanent => 'Permanent';

  @override
  String get checkpointSaved => 'Checkpoint saved';

  @override
  String get checkpointSaveFailed => 'Could not save checkpoint';

  @override
  String get noGpsFixYet => 'No GPS fix yet';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Recording ride · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Ride paused · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Directions to bike';

  @override
  String placeReportedAt(String time) {
    return 'Reported $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'expires in $hours h';
  }

  @override
  String get placeReportExpired => 'expired';

  @override
  String get placesCacheTitle => 'Offline places';

  @override
  String get placesCacheSubtitle =>
      'Fuel pumps, garages and other places saved on this phone from your rides, so they load without data.';

  @override
  String get placesCacheClear => 'Clear';

  @override
  String get placesCacheCleared => 'Saved places cleared';

  @override
  String get placesCacheClearFailed => 'Couldn\'t clear saved places';

  @override
  String get forumShare => 'Share';

  @override
  String get forumShareToGroupsTitle => 'Share to groups';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Every post appears in All Riders. You can also pick up to $max groups.';
  }

  @override
  String get allRidersGroup => 'All Riders';

  @override
  String get allRidersGroupSubtitle => 'Every post from every group';

  @override
  String get noticeBoard => 'ThrottleIQ Notice Board';

  @override
  String get noticeBoardSubtitle => 'Official updates from the ThrottleIQ team';

  @override
  String get pinnedNotice => 'Pinned notice';

  @override
  String get waitingToUpload => 'Waiting to upload';

  @override
  String get forumShareYourGroups => 'Your groups';

  @override
  String forumShareCount(int count, int max) {
    return '$count of $max groups';
  }

  @override
  String get advancedSettingsTitle => 'Advanced';

  @override
  String get advancedSettingsSubtitle =>
      'App parts, offline data, research and the Indriyo mirror';

  @override
  String get indriyoSection => 'Indriyo mirror';

  @override
  String get indriyoDescription =>
      'Pair the Indriyo rear camera to see a rear-view mirror while you ride. It gives no alerts.';

  @override
  String get indriyoEnableTitle => 'Use Indriyo';

  @override
  String get indriyoEnableSubtitle => 'Adds a mirror button to the ride screen';

  @override
  String get indriyoPairingSteps =>
      '1. Turn the Indriyo camera on.\n2. Join its Wi-Fi in your phone\'s Wi-Fi settings.\n3. Tap Test connection.';

  @override
  String get indriyoStreamUrlLabel => 'Camera stream address';

  @override
  String get indriyoTestConnection => 'Test connection';

  @override
  String get indriyoTesting => 'Testing…';

  @override
  String get indriyoConnected => 'Camera found. Indriyo is paired.';

  @override
  String get indriyoNotConnected =>
      'Couldn\'t reach the camera. Check that you\'re on its Wi-Fi and the address is right.';

  @override
  String get indriyoInvalidUrl =>
      'Enter an address that starts with http:// or https://';

  @override
  String get indriyoSimulationTitle => 'Demo mode';

  @override
  String get indriyoSimulationSubtitle =>
      'Shows made-up traffic and alerts instead of the camera. Only for trying the mirror out.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Fuel cost per mile';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'You can add up to $max emergency contacts. Remove one to add another.';
  }

  @override
  String emergencyContactsOverLimitNote(int max) {
    return 'Only $max emergency contacts will be alerted. Remove extra contacts so only the people you choose stay listed.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, live group ride, $count riding. Open';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Join $name\'s ride?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'Joining shares your live location with $name and everyone else on this ride while the group map is open. Only join riders you know. Your own ride starts recording too.';
  }

  @override
  String get groupRideShareLocationTitle => 'Share your live location?';

  @override
  String get groupRideShareLocationBody =>
      'Everyone on this ride, including its organiser, will see where you are while this map is open. If you don\'t share, you can still see the group.';

  @override
  String get groupRideNotSharingLocation =>
      'You\'re not sharing your location, so the group can\'t see you. You can still see them.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Follow $name?';
  }

  @override
  String get followLinkConfirmBody =>
      'Only follow riders you know. If they follow you back, they can see the rides and profile details you share with mutual followers.';

  @override
  String get followLinkUnavailable =>
      'Couldn\'t load this rider\'s profile, so nobody was followed. Check your connection, or find them in Search.';

  @override
  String get maintRecordsTitle => 'History, costs & papers';

  @override
  String get themeSection => 'Theme';

  @override
  String get themeDescription => 'Colours, type and corners for the whole app.';

  @override
  String get themeDarkClassicLabel => 'Dark Classic';

  @override
  String get themeNeoWhiteLabel => 'Neo White';

  @override
  String get themeNeoDarkLabel => 'Neo Dark';

  @override
  String get themeRetroWhiteLabel => 'Retro White';

  @override
  String get themeWhiteEditorialLabel => 'White Editorial';

  @override
  String get batchExportTitle => 'Batch export rides';

  @override
  String get batchExportSubtitle =>
      'Many rides as one GPX + one JSON, for spreadsheets or AI';

  @override
  String get batchExportAllBikes => 'All bikes';

  @override
  String get batchExportAnyDate => 'Any date';

  @override
  String get batchExportMinKm => 'Min km';

  @override
  String get batchExportMaxKm => 'Max km';

  @override
  String get batchExportAction => 'Export';

  @override
  String get batchExportNoRides => 'No finished rides match these filters';

  @override
  String get forumsFeedEmpty => 'No posts yet. Tap Post to start one!';

  @override
  String get boardBrands => 'Brands';

  @override
  String get forumPostButton => 'Post';

  @override
  String get forumPostTypeOthers => 'Others';

  @override
  String get forumTopicSearchHint => 'Search topics, e.g. Yamaha or oil';

  @override
  String get forumSuggested => 'Suggested';

  @override
  String get forumEveryPostInFeed =>
      'Every post shows in the Forums feed, with or without a topic.';

  @override
  String forumTopicsLabel(int max) {
    return 'Topics (up to $max)';
  }

  @override
  String get goalsTitle => 'What do you want from ThrottleIQ?';

  @override
  String get goalsSubtitle =>
      'Pick what you need. You can turn the rest on later.';

  @override
  String get goalTracking => 'Track my rides';

  @override
  String get goalTrackingDesc =>
      'Automatic ride tracking, ride stats and tips to ride better';

  @override
  String get goalMaintenance => 'Maintenance & running costs';

  @override
  String get goalMaintenanceDesc => 'Service reminders, fuel and daily cost';

  @override
  String get goalFamily => 'Share rides live with family';

  @override
  String get goalFamilyDesc =>
      'Set a password in Settings > Advanced to get a link that shows where you are';

  @override
  String get goalConnect => 'Connect with riders';

  @override
  String get goalConnectDesc => 'Ride feed, chat and group rides';

  @override
  String get goalHelp => 'Get help with bike problems';

  @override
  String get goalHelpDesc => 'Ask and answer in the forums';

  @override
  String get goalLocal => 'Rate local garages & pumps';

  @override
  String get goalLocalDesc => 'See and rate places near you';

  @override
  String get goalAlwaysIncluded => 'Always included';

  @override
  String get goalsFootnote =>
      'Nothing is deleted. Change this anytime in Settings → Advanced.';

  @override
  String get goalsContinue => 'Continue';

  @override
  String get goalsContinueMaintenanceOnly => 'Continue with maintenance only';

  @override
  String get offerTitle1 => 'Want more from ThrottleIQ?';

  @override
  String get offerTitle2 => 'Still riding light?';

  @override
  String get offerBody =>
      'These parts are off. Tick what you\'d like to turn on.';

  @override
  String get offerTurnOn => 'Turn on';

  @override
  String get offerNotNow => 'Not now';

  @override
  String get offerRemindWeek => 'Remind me in a week';

  @override
  String get offerDontAskAgain => 'Don\'t ask again';

  @override
  String odometerCheckQuestion(String reading) {
    return 'Is $reading still right?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Includes $delta from auto-detected trips since last check';
  }

  @override
  String get odometerCheckPromptHint =>
      'Confirm your bike\'s reading so maintenance countdowns stay accurate.';

  @override
  String get odometerCheckYesRight => 'Yes, right';

  @override
  String get odometerCheckFixIt => 'Fix it';

  @override
  String get odometerCheckNotNow => 'Not now';

  @override
  String get odometerConfirmedToast => 'Odometer confirmed';

  @override
  String get spendOther => 'Other (notes and to-dos)';

  @override
  String get serviceRecordOther => 'Other';

  @override
  String get bikeNotesTitle => 'Notes';

  @override
  String get bikeNotesAll => 'All notes';

  @override
  String get bikeNotesCardEmpty => 'Jot down a note or a to-do for this bike.';

  @override
  String get bikeNotesEmpty => 'Nothing here yet.';

  @override
  String get bikeNotesNote => 'Note';

  @override
  String get bikeNotesTodo => 'To-do';

  @override
  String get bikeNotesTextHint => 'What do you want to remember?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Cost in $currency (optional)';
  }

  @override
  String get bikeNotesPin => 'Pin to the maintenance page';

  @override
  String get bikeNotesAdd => 'Add';

  @override
  String get bikeNotesSave => 'Save';

  @override
  String get bikeNotesDelete => 'Delete';

  @override
  String get odometerMi => 'Odometer (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Current ($value)';
  }

  @override
  String get snoozeThreeDays => '3 days';

  @override
  String get snoozeOneWeek => '1 week';

  @override
  String snoozeAfterDistance(String distance) {
    return 'After $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, it\'ll be back after $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'From the $brand manual ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Estimate: shortens intervals for dust/stop-and-go, not from the manual';

  @override
  String get ridesOnThisBike => 'Rides on this bike';

  @override
  String get setupHistoryLabel => 'What else do you know?';

  @override
  String get setupHistoryHelper =>
      'Leave the fields blank if it was just done. Anything you don\'t know is listed for you to check.';

  @override
  String get setupHistoryDone => 'Done before';

  @override
  String get setupHistoryNotFitted => 'Not on my bike';

  @override
  String get leanGaugesAction => 'Lean & G gauges';

  @override
  String get voiceCoachSubtitle => 'Spoken warnings while you ride';

  @override
  String get voiceCoachOverspeed => 'Overspeed, at your limit above';

  @override
  String get voiceCoachLean => 'Lean angle';

  @override
  String get voiceCoachFatigue => 'Fatigue: time for a break';

  @override
  String get voiceCoachAction => 'Voice coach';

  @override
  String get lapTimerAction => 'Lap timer (line here)';

  @override
  String get leanEstimateLabel => 'LEAN (EST.)';

  @override
  String get gForceLabel => 'G-FORCE';

  @override
  String get gForcePeakLabel => 'PEAK G';

  @override
  String get lapWaiting =>
      'Lap timer: ride back past this point to finish a lap';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Lap $count · last $last · best $best';
  }

  @override
  String get coachOverspeed => 'Overspeed. Slow down.';

  @override
  String get coachTakeABreak => 'You have been riding a while. Take a break.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg degrees of lean.';
  }

  @override
  String get leanLeftShort => 'left';

  @override
  String get leanRightShort => 'right';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Lean $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Cornering and G-force';

  @override
  String get analysisMaxLean => 'Max lean (estimate)';

  @override
  String get analysisLeanLeftRight => 'Lean left / right';

  @override
  String get analysisPeakLateral => 'Peak cornering';

  @override
  String get analysisPeakBrake => 'Peak braking';

  @override
  String get analysisPeakAccel => 'Peak acceleration';

  @override
  String get analysisSpeedMixTitle => 'Speed mix (time · distance)';

  @override
  String get speedBandStopped => 'Stopped (under 5 km/h)';

  @override
  String get speedBandStoppedMph => 'Stopped (under 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Urban ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Brisk ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Fast ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Corners (estimate)';

  @override
  String get analysisCornersTotal => 'Corners';

  @override
  String get analysisCornersLeftRight => 'Left / right';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Corners per $unit';
  }

  @override
  String get analysisLeaningShare => 'Moving time spent leaning';

  @override
  String get analysisLongestTurn => 'Longest turn';

  @override
  String get analysisTrailBrake => 'Hard braking while leaned over';

  @override
  String get analysisSkillsTitle => 'Riding skills (estimate)';

  @override
  String get skillBraking => 'Braking';

  @override
  String get skillThrottle => 'Throttle';

  @override
  String get skillCornering => 'Balance';

  @override
  String get skillPace => 'Steadiness';

  @override
  String get skillSpeed => 'Speed discipline';

  @override
  String analysisPer100Title(String unit) {
    return 'Events per 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Climbing';

  @override
  String get analysisMaxGrade => 'Steepest climb';

  @override
  String get analysisClimbRate => 'Climb rate';

  @override
  String get analysisJamCostTitle => 'Traffic jam cost (estimate)';

  @override
  String get analysisJamFuel => 'Fuel burned standing still';

  @override
  String get analysisJamMoney => 'Cost';

  @override
  String get chartLeanBalance => 'Left/right lean balance';

  @override
  String get chartSpeedByHour => 'Moving speed by start hour';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Fastest when you start at $fast, slowest at $slow';
  }

  @override
  String get chartHarshPer100Km => 'Harsh events per 100 km';

  @override
  String get sensorCheckAction => 'Check sensors';

  @override
  String sensorCheckScore(int score) {
    return 'Sensor health $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'No GPS fix. Check location permission and go outdoors.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS accurate to $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Motion sensor working';

  @override
  String get sensorCheckImuMissing => 'No motion sensor readings';

  @override
  String get sensorCheckBatteryOk =>
      'Battery settings allow background recording';

  @override
  String get sensorCheckBatteryLimited =>
      'Battery optimisation may stop background recording';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'PDF report';

  @override
  String get rideReportTitle => 'ThrottleIQ ride report';

  @override
  String get recordingPreciseLocationOff =>
      'Precise location is off. Turn it on in Settings to record a ride.';

  @override
  String get autoTrackingChannelName => 'Ride recording';

  @override
  String get autoTrackingChannelDesc =>
      'Shown while ThrottleIQ records a ride or watches for one.';

  @override
  String get autoTrackingWatchingNotification => 'Watching for rides';

  @override
  String get indriyoNoSignal => 'NO CAMERA SIGNAL';

  @override
  String get indriyoMirrorOnly => 'MIRROR ONLY - NO ALERTS';

  @override
  String statsShareGetApp(String link) {
    return 'Get ThrottleIQ: $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Remove $name from this ride?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'They stop seeing where the group is, and can\'t rejoin this ride with the code.';

  @override
  String get groupRideEndForAllTitle => 'End group ride for everyone?';

  @override
  String get groupRideEndForAllBody =>
      'You started this ride, so leaving ends it for the whole group and the ride code stops working. Your own ride recording keeps running.';

  @override
  String notifFollowedYou(String name) {
    return '$name started following you';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name invited you to ride together';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name joined your ride';
  }

  @override
  String get feedLiveBadge => 'LIVE';

  @override
  String feedRidingCount(int count) {
    return '$count riding';
  }

  @override
  String get deleteReplyQuestion => 'Delete reply?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Place added';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Call $number (emergency)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'I need help. My last known location, $minutes min old: $link';
  }

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get privacyPolicySubtitle =>
      'What we store, who sees it, and how to delete it';

  @override
  String get byContinuingYouAgree =>
      'By continuing you agree to the community rules and the privacy policy.';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String passwordResetSent(String email) {
    return 'If $email has an account, a password reset link is on its way. Check your inbox and spam folder.';
  }

  @override
  String get deleteAccountExplain =>
      'This can\'t be undone. You may be asked to sign in again.\n\nDeleted now: your sign-in, everything on this phone, and your cloud rides and GPS tracks, shared rides, bikes, maintenance and fuel logs, saved routes, emergency contacts, medical card, follows, notifications and live links. Your profile is hidden.\n\nNot deleted now: forum posts and replies, comments, reviews, places, messages, group rides, uploaded photos, crash records, badges, and your profile and username records. These, and anything that could not be removed just now, are deleted by hand within 30 days when you email hello@blankframe.tech from the address you signed up with.';

  @override
  String bugReportSendTo(String email) {
    return 'Send the report to $email.';
  }

  @override
  String get timeAgoJustNow => 'just now';

  @override
  String timeAgoSeconds(String count) {
    return '${count}s ago';
  }

  @override
  String timeAgoMinutes(String count) {
    return '${count}m ago';
  }

  @override
  String timeAgoHours(String count) {
    return '${count}h ago';
  }

  @override
  String timeAgoDays(String count) {
    return '${count}d ago';
  }

  @override
  String get thisIsEbike => 'This is an E-Bike';

  @override
  String get checkHintFuel =>
      'e.g. Octane 95, Shell V-Power, 14L tank capacity';

  @override
  String get checkHintOilChange => 'e.g. Motul 7100 10W-40 Synthetic (1.2L)';

  @override
  String get checkHintOilFilter => 'e.g. K&N KN-204-1, OEM 16097-0008';

  @override
  String get checkHintTire =>
      'e.g. Front: 110/70 R17 (DOT 2423), Rear: 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'e.g. DID 520 X-Ring (114 links), Motul chain paste';

  @override
  String get checkHintChainTension => 'e.g. 25-30 mm slack on side stand';

  @override
  String get checkHintBrakeFluid =>
      'e.g. Motul DOT 5.1 / DOT 4 hydraulic fluid';

  @override
  String get checkHintFrontPads => 'e.g. Brembo Sintered 07BB38SA';

  @override
  String get checkHintRearPads => 'e.g. Nissin OEM Rear Pads / Shoes';

  @override
  String get checkHintSparkPlug => 'e.g. NGK CPR8EA-9, 0.8-0.9mm gap';

  @override
  String get checkHintBattery => 'e.g. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'e.g. Motul Motocool Expert 50:50 Premix';

  @override
  String get checkHintAirFilter => 'e.g. BMC / K&N washable air filter element';

  @override
  String get checkHintOther =>
      'e.g. Brand, specs, part numbers, manufacture dates, notes...';

  @override
  String get placeAddedOnRideMap =>
      'Speed camera added. It shows on the ride map.';

  @override
  String rideShareText(String link) {
    return 'See this ride on ThrottleIQ: $link';
  }

  @override
  String get rideCardScanHint => 'Scan to see this ride';
}
