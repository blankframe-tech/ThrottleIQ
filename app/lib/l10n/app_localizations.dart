import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ne.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ne'),
    Locale('nl'),
    Locale('pt'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('ur'),
    Locale('vi')
  ];

  /// Label for the suggested users section.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedForYou;

  /// Label for the button to show all users.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// AppBar title of the settings screen.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Shown in place of a display name when the account has none set.
  ///
  /// In en, this message translates to:
  /// **'Rider'**
  String get riderFallbackName;

  /// Section header for the theme/appearance controls.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearanceSection;

  /// Section header for the app language control.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSection;

  /// Language option that follows the phone's own language setting.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemLabel;

  /// One-line description under the system-default language option.
  ///
  /// In en, this message translates to:
  /// **'Follow your phone'**
  String get languageSystemDescription;

  /// Section header for the emergency contact list.
  ///
  /// In en, this message translates to:
  /// **'Emergency Contacts'**
  String get emergencyContactsSection;

  /// Explains where emergency contacts are used, and that crash alerts are not live.
  ///
  /// In en, this message translates to:
  /// **'Used on your SafeQR card and the Emergency button in Simple mode. ThrottleIQ does not detect crashes or alert anyone yet.'**
  String get emergencyContactsDescription;

  /// Warning-colored banner above the emergency contact list. Must stay unmissable until crash alerts actually send (grill §3.6.3) — adding a contact must not read as being protected.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ does not yet alert these contacts automatically.'**
  String get emergencyContactsNotAlertedBanner;

  /// Title of the one-time acknowledgement dialog shown after the rider adds their first emergency contact.
  ///
  /// In en, this message translates to:
  /// **'Contacts aren\'t alerted yet'**
  String get emergencyContactsAckTitle;

  /// Body of the one-time emergency-contact acknowledgement dialog.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ saved this contact, but it can\'t send them an SMS or email after a crash yet. Until it can, tell someone your route before you ride.'**
  String get emergencyContactsAckBody;

  /// Dismisses the one-time emergency-contact acknowledgement dialog.
  ///
  /// In en, this message translates to:
  /// **'I understand'**
  String get emergencyContactsAckAction;

  /// Empty state for the emergency contact list.
  ///
  /// In en, this message translates to:
  /// **'No contacts yet — add someone you trust.'**
  String get emergencyContactsEmpty;

  /// Shown when the emergency contact list fails to load.
  ///
  /// In en, this message translates to:
  /// **'Could not load contacts: {error}'**
  String emergencyContactsLoadError(String error);

  /// Button that opens the add-emergency-contact dialog, and the confirm button inside it.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get addAction;

  /// Dismisses the add-emergency-contact dialog without saving.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelAction;

  /// Title of the add-emergency-contact dialog.
  ///
  /// In en, this message translates to:
  /// **'Add Emergency Contact'**
  String get addEmergencyContactTitle;

  /// Label for the contact name text field.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get contactNameField;

  /// Label for the contact phone text field.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactPhoneField;

  /// Label for the optional contact email text field.
  ///
  /// In en, this message translates to:
  /// **'Email (optional)'**
  String get contactEmailFieldOptional;

  /// Button that signs the rider out and returns to the login screen.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOutAction;

  /// Bottom-nav tab label for the social/feed tab.
  ///
  /// In en, this message translates to:
  /// **'Social'**
  String get navSocialLabel;

  /// Bottom-nav tab label for the rides/stats tab.
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get navRidesLabel;

  /// Bottom-nav tab label for the record-a-ride tab.
  ///
  /// In en, this message translates to:
  /// **'Record'**
  String get navRecordLabel;

  /// Bottom-nav tab label for the places/POI-directory tab.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get navPlacesLabel;

  /// Bottom-nav tab label for the profile tab (profile, settings, notifications, bikes/garage).
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfileLabel;

  /// Title of the bottom sheet that lets the rider switch which bike is active, on the Record screen.
  ///
  /// In en, this message translates to:
  /// **'Riding today'**
  String get bikePickerSheetTitle;

  /// How many times a bike has been ridden, shown as the subtitle under its name in the bike-switcher sheet.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 ride} other{{count} rides}}'**
  String rideCountLabel(int count);

  /// Affordance on the Record-screen hero that opens the bike switcher. Rendered upper-case in the UI.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeAction;

  /// Label under the rider's total ride count, in the Record screen's stat strip.
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get ridesStatLabel;

  /// Label under the rider's total distance, in the Record screen's stat strip.
  ///
  /// In en, this message translates to:
  /// **'Kilometres'**
  String get kilometresStatLabel;

  /// Label under the rider's current consecutive-day riding streak, in the Record screen's stat strip.
  ///
  /// In en, this message translates to:
  /// **'Day streak'**
  String get dayStreakStatLabel;

  /// Shown on the ride summary screen when the ride id it was given doesn't resolve to a ride.
  ///
  /// In en, this message translates to:
  /// **'Ride not found'**
  String get rideNotFoundMessage;

  /// Header on the ride summary screen when the rider's display name isn't available.
  ///
  /// In en, this message translates to:
  /// **'Nice ride!'**
  String get niceRideGreeting;

  /// Header on the ride summary screen, with the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Nice ride, {name}!'**
  String niceRideGreetingNamed(String name);

  /// Unit label under the distance figure on the ride summary screen's stat row.
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get distanceStatLabel;

  /// Label under the ride's total duration on the ride summary screen's stat row.
  ///
  /// In en, this message translates to:
  /// **'duration'**
  String get durationStatLabel;

  /// Label under the average-speed figure on the ride summary screen's stat row.
  ///
  /// In en, this message translates to:
  /// **'avg'**
  String get avgSpeedStatLabel;

  /// Label under the top-speed figure on the ride summary screen's stat row.
  ///
  /// In en, this message translates to:
  /// **'max'**
  String get maxSpeedStatLabel;

  /// Label under the moving-time figure on the ride summary screen's jam-time card.
  ///
  /// In en, this message translates to:
  /// **'moving'**
  String get movingStatLabel;

  /// Label under the stopped-in-traffic time figure on the ride summary screen's jam-time card.
  ///
  /// In en, this message translates to:
  /// **'in jam'**
  String get jamStatLabel;

  /// Riding-score rating for a high score (80+) on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Smooth op.'**
  String get scoreSmoothLabel;

  /// Riding-score rating for a mid score (60-79) on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Steady'**
  String get scoreSteadyLabel;

  /// Riding-score rating for a low score (below 60) on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Aggressive'**
  String get scoreAggressiveLabel;

  /// Legend label for the slowest speed band on the ride summary map's speed-colored route (under 5 km/h).
  ///
  /// In en, this message translates to:
  /// **'Idle'**
  String get speedBandIdleLabel;

  /// Legend label for the normal speed band on the ride summary map's speed-colored route (5-50 km/h).
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get speedBandNormalLabel;

  /// Legend label for the brisk speed band on the ride summary map's speed-colored route (50-90 km/h).
  ///
  /// In en, this message translates to:
  /// **'Brisk'**
  String get speedBandBriskLabel;

  /// Legend label for the fastest speed band on the ride summary map's speed-colored route (90 km/h and up).
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get speedBandHardLabel;

  /// Title of the private post-ride card shown when part of this ride was a statistical outlier against the anonymous road-speed baseline for that stretch. Never shown to anyone but the rider themselves.
  ///
  /// In en, this message translates to:
  /// **'Faster than usual here'**
  String get speedOutlierTitle;

  /// Body of the speed-outlier card. {riderKmh} and {baselineKmh} are both whole-number km/h, always Western digits regardless of language — see core/i18n/numeric_locale.dart.
  ///
  /// In en, this message translates to:
  /// **'You hit {riderKmh} km/h on part of this ride — riders here are usually around {baselineKmh} km/h.'**
  String speedOutlierBody(int riderKmh, int baselineKmh);

  /// speedOutlierBody for a rider on miles; both numbers are whole mph.
  ///
  /// In en, this message translates to:
  /// **'You hit {riderMph} mph on part of this ride — riders here are usually around {baselineMph} mph.'**
  String speedOutlierBodyMph(int riderMph, int baselineMph);

  /// Label on the riding-score card on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Riding score'**
  String get ridingScoreLabel;

  /// Sits under the riding-score rating word, clarifying the score's scale. The 100 stays a Western numeral in every language — see core/i18n/numeric_locale.dart.
  ///
  /// In en, this message translates to:
  /// **'out of 100'**
  String get outOf100Label;

  /// Label under the hard-brake event count on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'hard brakes'**
  String get hardBrakesStatLabel;

  /// Label under the rapid-acceleration event count on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'rapid accel'**
  String get rapidAccelStatLabel;

  /// Label under the high-jerk (sudden jolt) event count on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'high jerk'**
  String get highJerkStatLabel;

  /// Section header above the route map on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get routeSectionLabel;

  /// Primary button on the ride summary screen — dismisses the screen, keeping the ride.
  ///
  /// In en, this message translates to:
  /// **'Save & done'**
  String get saveAndDoneAction;

  /// Button that opens the ride-share flow from the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareAction;

  /// Tooltip on the play button that animates a finished ride on the ride summary map.
  ///
  /// In en, this message translates to:
  /// **'Play ride replay'**
  String get rideReplayPlay;

  /// Tooltip on the pause button of the ride replay on the ride summary map.
  ///
  /// In en, this message translates to:
  /// **'Pause ride replay'**
  String get rideReplayPause;

  /// Button that exports the ride as a JSON file. JSON is a file-format name and stays untranslated.
  ///
  /// In en, this message translates to:
  /// **'Export JSON'**
  String get exportJsonAction;

  /// Button that exports the ride as a GPX file. GPX is a file-format name and stays untranslated.
  ///
  /// In en, this message translates to:
  /// **'Export GPX'**
  String get exportGpxAction;

  /// Button that exports the ride's full per-point telemetry as a CSV file. CSV is a file-format name and stays untranslated.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvAction;

  /// Snackbar shown when a JSON/GPX/CSV ride export fails.
  ///
  /// In en, this message translates to:
  /// **'Export failed'**
  String get exportFailedMessage;

  /// Section header above the JSON/GPX/CSV export buttons on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Telemetry'**
  String get telemetrySectionLabel;

  /// Label on the ride summary screen's speed card, showing average speed over moving time in km/h. Key kept from when this card showed a runner's min/km pace.
  ///
  /// In en, this message translates to:
  /// **'Avg moving speed'**
  String get ridingPaceLabel;

  /// Label for the moving-time vs stopped-time line on the ride summary's speed card, e.g. '42m / 8m'.
  ///
  /// In en, this message translates to:
  /// **'Moving / stopped'**
  String get movingStoppedLabel;

  /// Header of the card showing GPS track-point count and start/end coordinates on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Route GPS Details'**
  String get routeGpsDetailsLabel;

  /// Count of raw GPS track points recorded for a ride, shown on the Route GPS Details card.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 track point} other{{count} track points}}'**
  String trackPointsCountLabel(int count);

  /// Label before the ride's starting coordinates on the Route GPS Details card.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get startPointLabel;

  /// Label before the ride's ending coordinates on the Route GPS Details card.
  ///
  /// In en, this message translates to:
  /// **'Finish'**
  String get finishPointLabel;

  /// Button that opens the full-screen interactive route map from the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Explore Full Route on Map'**
  String get exploreFullRouteAction;

  /// Map action button/tooltip that opens the save-route screen for this ride.
  ///
  /// In en, this message translates to:
  /// **'Save as Route'**
  String get saveAsRouteAction;

  /// Hint pill overlaid on the ride summary screen's route map, inviting a tap to open the full-screen map.
  ///
  /// In en, this message translates to:
  /// **'Tap map to expand'**
  String get mapExpandHintLabel;

  /// Label for the ride's estimated total climb, on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Elevation Gain'**
  String get elevationGainLabel;

  /// Label for the ride's estimated total descent, on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Elevation Loss'**
  String get elevationLossLabel;

  /// Header above the ride's altitude-over-route mini chart on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Elevation Profile'**
  String get elevationProfileLabel;

  /// Header above the ride's speed-over-route mini chart on the ride summary screen.
  ///
  /// In en, this message translates to:
  /// **'Speed Profile'**
  String get speedProfileLabel;

  /// Subject line of the share-sheet action used to send an exported ride file. ThrottleIQ is the product name and stays untranslated.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ ride export'**
  String get rideExportShareSubject;

  /// Title of the settings switch that turns on background ride detection.
  ///
  /// In en, this message translates to:
  /// **'Detect rides automatically'**
  String get autoTrackingTileTitle;

  /// Subtitle under the auto-tracking switch, naming the battery cost so the ask reads as honest rather than evasive.
  ///
  /// In en, this message translates to:
  /// **'Logs a ride without you tapping start. Uses about 3–5% battery a day when you are not riding.'**
  String get autoTrackingTileSubtitle;

  /// Snackbar shown when the rider enables auto-tracking but the device's location services are off.
  ///
  /// In en, this message translates to:
  /// **'Turn on location services to let ThrottleIQ detect rides.'**
  String get autoTrackingLocationServicesOffMessage;

  /// Snackbar shown when the rider denies the location permission auto-tracking needs.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to detect rides. Tap SETTINGS, open Location, choose \"Always\" (Android: \"Allow all the time\"), then come back and turn this on again.'**
  String get autoTrackingPermissionDeniedMessage;

  /// Snackbar shown when the rider grants only "while in use" location access instead of "Always".
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ needs background location to detect rides. Tap SETTINGS, open Location, choose \"Always\" (Android: \"Allow all the time\"), then come back and turn this on again.'**
  String get autoTrackingAlwaysPermissionRequiredMessage;

  /// Snackbar shown when the background tracking plugin fails to start despite permissions being granted.
  ///
  /// In en, this message translates to:
  /// **'Could not start background tracking on this device.'**
  String get autoTrackingStartFailedMessage;

  /// Heading on the card asking the rider to confirm which bike an auto-detected ride was on.
  ///
  /// In en, this message translates to:
  /// **'Which bike was this?'**
  String get bikeConfirmationTitle;

  /// Explanatory body text under the bike-confirmation card heading.
  ///
  /// In en, this message translates to:
  /// **'We detected this ride automatically and logged it to your active bike. Confirm so your service reminders stay accurate.'**
  String get bikeConfirmationBody;

  /// Snackbar shown after the rider confirms or corrects which bike an auto-detected ride was on.
  ///
  /// In en, this message translates to:
  /// **'Ride updated.'**
  String get bikeConfirmationUpdatedMessage;

  /// Action on the bike-confirmation card for an auto-detected ride: it was a bus or car trip, not a ride.
  ///
  /// In en, this message translates to:
  /// **'Not a motorcycle ride'**
  String get notAMotorcycleRideAction;

  /// Title of the dialog confirming an auto-detected ride should be deleted because it was not on a motorcycle.
  ///
  /// In en, this message translates to:
  /// **'Not a motorcycle ride?'**
  String get notAMotorcycleRideConfirmTitle;

  /// Body of the not-a-motorcycle-ride confirmation dialog.
  ///
  /// In en, this message translates to:
  /// **'This deletes the ride and takes its distance back off the bike, so service reminders stay accurate. Its shared post, if any, is removed too. This can\'t be undone.'**
  String get notAMotorcycleRideConfirmBody;

  /// Row on the ride summary screen (most recent ride only) showing which bike the ride was logged to, next to a Change action.
  ///
  /// In en, this message translates to:
  /// **'Logged to {bikeName}'**
  String loggedToBikeLabel(String bikeName);

  /// Title of the bottom sheet that picks a different bike for the most recent completed ride.
  ///
  /// In en, this message translates to:
  /// **'Change bike'**
  String get changeBikeSheetTitle;

  /// Segment label for riding alone, in the Solo/Group choice on the Record screen.
  ///
  /// In en, this message translates to:
  /// **'Solo'**
  String get rideModeSoloLabel;

  /// Segment label for riding with others, in the Solo/Group choice on the Record screen.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get rideModeGroupLabel;

  /// Button that opens the friend picker to start a group ride by inviting riders.
  ///
  /// In en, this message translates to:
  /// **'Invite friends'**
  String get rideModeInviteFriendsAction;

  /// Button that opens the join-by-code sheet for a group ride someone else started.
  ///
  /// In en, this message translates to:
  /// **'Join with a code'**
  String get rideModeJoinByCodeAction;

  /// Title of the sheet where a rider types in a group ride's join code.
  ///
  /// In en, this message translates to:
  /// **'Join a ride'**
  String get joinRideByCodeTitle;

  /// Subtitle explaining what to type into the join-code sheet.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-character code the ride\'s creator shared with you.'**
  String get joinRideByCodeSubtitle;

  /// Placeholder text in the join-code input field, shaped like a real code.
  ///
  /// In en, this message translates to:
  /// **'ABC123'**
  String get joinRideCodeHint;

  /// Button that submits the typed join code.
  ///
  /// In en, this message translates to:
  /// **'Join'**
  String get joinRideAction;

  /// Shown when the typed text is the wrong shape to even be a join code.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like a valid code.'**
  String get joinRideCodeInvalidFormat;

  /// Fallback error shown when joining by code fails for an unrecognized reason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t join that ride. Check the code and try again.'**
  String get joinRideGenericError;

  /// Tooltip on the AppBar icon button that opens the share-ride-code sheet on the group ride map screen.
  ///
  /// In en, this message translates to:
  /// **'Share ride code'**
  String get shareRideCodeButtonTooltip;

  /// Title of the sheet showing a group ride's join code back to a member.
  ///
  /// In en, this message translates to:
  /// **'Share this ride\'s code'**
  String get shareRideCodeTitle;

  /// Subtitle explaining what the join code does, in the share-ride-code sheet.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this code can join while the ride is active.'**
  String get shareRideCodeSubtitle;

  /// Button that copies the join code to the clipboard, in the share-ride-code sheet.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get shareRideCodeCopyAction;

  /// Button that opens the system share sheet with the join code, in the share-ride-code sheet.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareRideCodeShareAction;

  /// Snackbar shown after tapping Copy code in the share-ride-code sheet.
  ///
  /// In en, this message translates to:
  /// **'Code copied to clipboard'**
  String get shareRideCodeCopied;

  /// Text handed to the system share sheet when sharing a group ride's join code.
  ///
  /// In en, this message translates to:
  /// **'Join my ThrottleIQ ride \"{rideName}\" — use code {code} to hop in!'**
  String shareRideCodeMessage(Object rideName, Object code);

  /// Title of the SafeQR screen and its entry point in Settings.
  ///
  /// In en, this message translates to:
  /// **'SafeQR'**
  String get safeQrTitle;

  /// Subtitle under the SafeQR tile in Settings.
  ///
  /// In en, this message translates to:
  /// **'A scannable medical-info card for first responders'**
  String get safeQrSettingsSubtitle;

  /// Explanatory text at the top of the SafeQR screen.
  ///
  /// In en, this message translates to:
  /// **'Anyone can scan this with a phone camera — no app or account needed on their end. Fill in what you\'d want a first responder or traffic police to know.'**
  String get safeQrIntro;

  /// Shown in place of the QR code before the rider has entered anything worth scanning.
  ///
  /// In en, this message translates to:
  /// **'Add your blood group below to generate your card'**
  String get safeQrEmptyStateHint;

  /// Section heading above the SafeQR editable fields.
  ///
  /// In en, this message translates to:
  /// **'Medical info'**
  String get safeQrMedicalInfoSection;

  /// Label for the blood group input field.
  ///
  /// In en, this message translates to:
  /// **'Blood group'**
  String get safeQrBloodGroupField;

  /// Placeholder text in the blood group input field.
  ///
  /// In en, this message translates to:
  /// **'e.g. O+'**
  String get safeQrBloodGroupHint;

  /// Label for the allergies input field.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get safeQrAllergiesField;

  /// Label for the medical conditions input field.
  ///
  /// In en, this message translates to:
  /// **'Medical conditions'**
  String get safeQrConditionsField;

  /// Label for the current medications input field.
  ///
  /// In en, this message translates to:
  /// **'Current medications'**
  String get safeQrMedicationsField;

  /// Note explaining that an emergency contact is pulled in automatically, naming which one.
  ///
  /// In en, this message translates to:
  /// **'{name} (your first emergency contact) is included automatically.'**
  String safeQrContactIncludedNote(String name);

  /// Note shown when the rider has no emergency contact yet to pull onto the card.
  ///
  /// In en, this message translates to:
  /// **'Add an emergency contact above to include it on this card automatically.'**
  String get safeQrNoContactNote;

  /// Button that saves the SafeQR medical info fields.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get safeQrSaveAction;

  /// Snackbar shown after saving SafeQR medical info.
  ///
  /// In en, this message translates to:
  /// **'SafeQR info saved.'**
  String get safeQrSavedMessage;

  /// Note that SafeQR medical info is stored owner-only in the rider's account and restored after a reinstall.
  ///
  /// In en, this message translates to:
  /// **'Saved privately to your account, so it comes back after a reinstall or on a new phone. Only you can see it until someone scans the QR.'**
  String get safeQrLocalOnlyDisclaimer;

  /// Button that exports the SafeQR card as a PNG through the system share sheet (which also offers Save to Photos/Files), e.g. to set as a lock-screen wallpaper or print as a helmet sticker.
  ///
  /// In en, this message translates to:
  /// **'Save or share QR image'**
  String get safeQrShareImageAction;

  /// Title of the screen / button showing the rider's own follow QR code.
  ///
  /// In en, this message translates to:
  /// **'My QR code'**
  String get myQrTitle;

  /// Explainer above the rider's own follow QR code.
  ///
  /// In en, this message translates to:
  /// **'Riders who scan this code follow you. It works with ThrottleIQ\'s scanner or any phone camera.'**
  String get myQrIntro;

  /// Button that shares the follow QR image through the system share sheet.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get myQrShareAction;

  /// Button that saves the follow QR image to the phone's photos.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get myQrSaveAction;

  /// Text sent alongside the shared follow QR image.
  ///
  /// In en, this message translates to:
  /// **'Follow me on ThrottleIQ: {link}'**
  String myQrShareText(String link);

  /// Snackbar after the follow QR image is saved to photos.
  ///
  /// In en, this message translates to:
  /// **'QR code saved to your photos.'**
  String get myQrSaved;

  /// Snackbar when photo-library access for saving the QR was refused.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ can\'t save to your photos. Allow photo access in Settings.'**
  String get myQrSaveNoAccess;

  /// Snackbar when rendering/sharing/saving the follow QR image fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create your QR code image.'**
  String get myQrImageFailed;

  /// Button that opens the camera to scan another rider's follow QR.
  ///
  /// In en, this message translates to:
  /// **'Scan QR'**
  String get scanQrAction;

  /// Title of the QR scanner screen.
  ///
  /// In en, this message translates to:
  /// **'Scan a rider\'s QR'**
  String get scanQrTitle;

  /// Hint under the QR scanner viewfinder.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at another rider\'s ThrottleIQ QR code to follow them.'**
  String get scanQrHint;

  /// Tooltip of the scanner's flashlight toggle.
  ///
  /// In en, this message translates to:
  /// **'Flashlight'**
  String get scanQrTorch;

  /// Shown in place of the scanner when camera permission is denied.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off. Allow it in Settings to scan QR codes.'**
  String get scanQrCameraDenied;

  /// Shown in place of the scanner when the camera fails for another reason.
  ///
  /// In en, this message translates to:
  /// **'The camera couldn\'t start.'**
  String get scanQrCameraError;

  /// Snackbar after following a rider from their QR code / follow link.
  ///
  /// In en, this message translates to:
  /// **'You\'re now following {name}.'**
  String followLinkFollowed(String name);

  /// Snackbar when a scanned / opened follow link is for a rider already followed.
  ///
  /// In en, this message translates to:
  /// **'You already follow {name}.'**
  String followLinkAlreadyFollowing(String name);

  /// Snackbar when the rider scans their own follow QR.
  ///
  /// In en, this message translates to:
  /// **'That\'s your own QR code.'**
  String get followLinkSelf;

  /// Snackbar when a scanned code / opened link is not a valid ThrottleIQ follow link.
  ///
  /// In en, this message translates to:
  /// **'That isn\'t a ThrottleIQ rider code.'**
  String get followLinkInvalid;

  /// Snackbar when a follow link is opened while signed out; the follow completes after sign-in.
  ///
  /// In en, this message translates to:
  /// **'Sign in to finish following this rider.'**
  String get followLinkSignInFirst;

  /// Snackbar when the follow from a QR code / link is rejected.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t follow this rider. Check your connection and try again.'**
  String get followLinkFailed;

  /// Snackbar shown when rendering the SafeQR card to an image fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the QR image.'**
  String get safeQrShareImageFailed;

  /// Tooltip shown on the weather badge when weather could not be retrieved.
  ///
  /// In en, this message translates to:
  /// **'Weather data unavailable for this ride'**
  String get weatherUnavailableTooltip;

  /// Label shown when weather information could not be retrieved.
  ///
  /// In en, this message translates to:
  /// **'Weather unavailable'**
  String get weatherUnavailableLabel;

  /// Title for the overspeed limit slider in settings.
  ///
  /// In en, this message translates to:
  /// **'Overspeed Warning Limit'**
  String get overspeedSettingTitle;

  /// Subtitle explaining the overspeed alert.
  ///
  /// In en, this message translates to:
  /// **'Haptic and visual alert when exceeding this speed'**
  String get overspeedSettingSubtitle;

  /// Settings toggle: tint the ride screen on hard braking, rapid acceleration, overspeed and fatigue.
  ///
  /// In en, this message translates to:
  /// **'Flash the map on alerts'**
  String get alertFlashSettingTitle;

  /// Subtitle of the cockpit alert flash toggle.
  ///
  /// In en, this message translates to:
  /// **'Tints the ride screen on hard braking, overspeed and fatigue'**
  String get alertFlashSettingSubtitle;

  /// Advisory note for iOS users about app lifecycle constraint.
  ///
  /// In en, this message translates to:
  /// **'For uninterrupted ride detection on iOS, keep ThrottleIQ in the background rather than force-closing it from the app switcher.'**
  String get iosAutoTrackingAdvisory;

  /// Title for auto-detection history sheet.
  ///
  /// In en, this message translates to:
  /// **'Auto-Detection History'**
  String get recentDetectionsTitle;

  /// Subtitle for auto-detection history sheet.
  ///
  /// In en, this message translates to:
  /// **'Review recent trips recorded or discarded by auto-tracking'**
  String get recentDetectionsSubtitle;

  /// Empty state text for auto-detection history.
  ///
  /// In en, this message translates to:
  /// **'No recent auto-detections logged yet.'**
  String get recentDetectionsEmpty;

  /// Humanized rejection reason for too short distance.
  ///
  /// In en, this message translates to:
  /// **'Trip distance was too short'**
  String get rejectionTooShort;

  /// Humanized rejection reason for too low speed.
  ///
  /// In en, this message translates to:
  /// **'Speed was too low to classify as a ride'**
  String get rejectionTooSlow;

  /// Humanized rejection reason for insufficient GPS fixes.
  ///
  /// In en, this message translates to:
  /// **'Not enough GPS fixes captured'**
  String get rejectionTooFewFixes;

  /// Humanized rejection reason for lack of movement.
  ///
  /// In en, this message translates to:
  /// **'No vehicle movement detected'**
  String get rejectionNoMovement;

  /// Cockpit alert shown when the rider brakes hard.
  ///
  /// In en, this message translates to:
  /// **'Ease on the brakes'**
  String get rideAlertHardBraking;

  /// Cockpit alert shown on rapid acceleration.
  ///
  /// In en, this message translates to:
  /// **'Smooth on the throttle'**
  String get rideAlertRapidAccel;

  /// Cockpit alert shown when the rider exceeds their speed limit.
  ///
  /// In en, this message translates to:
  /// **'Watch your speed'**
  String get rideAlertOverspeed;

  /// Cockpit alert shown after 90 minutes of riding.
  ///
  /// In en, this message translates to:
  /// **'Time for a break'**
  String get rideAlertFatigue;

  /// Action in the live-location sheet that re-sends the share link.
  ///
  /// In en, this message translates to:
  /// **'Share link again'**
  String get liveShareAgainAction;

  /// Action in the live-location sheet that revokes the share link.
  ///
  /// In en, this message translates to:
  /// **'Stop sharing now'**
  String get liveShareStopAction;

  /// Sub-label under 'Stop sharing now'.
  ///
  /// In en, this message translates to:
  /// **'The link stops working. Your ride keeps recording.'**
  String get liveShareStopDescription;

  /// Label in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Email required'**
  String get emailRequired;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Invalid email'**
  String get invalidEmail;

  /// Label in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Tooltip in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Show password'**
  String get showPassword;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Password too short'**
  String get passwordTooShort;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get orDivider;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get continueWithGoogle;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccountPrompt;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// Text in login_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue tracking your rides'**
  String get signInSubtitle;

  /// Title in onboarding_manifest.
  ///
  /// In en, this message translates to:
  /// **'Start a Ride'**
  String get startRide;

  /// Title in onboarding_manifest.
  ///
  /// In en, this message translates to:
  /// **'Auto Tracking'**
  String get autoTracking;

  /// Title in onboarding_manifest.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get maintenance;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'That username is taken — try another.'**
  String get thatUsernameTakenTry;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Error: {e}'**
  String errorWithDetail(Object e);

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'What should we call you?'**
  String get whatShouldWeCall;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Add your first bike'**
  String get addFirstBike;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Your name and @handle so the community can find you.'**
  String get nameHandleSoCommunity;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ tracks rides and maintenance per bike.'**
  String get throttleiqTracksRidesMaintenance;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Continue →'**
  String get continueAction;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Add bike & take the tour'**
  String get addBikeTakeTour;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'← Back'**
  String get backArrow;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipNow;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Full Name *'**
  String get fullName;

  /// HintText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rahim Hossain'**
  String get eGRahimHossain;

  /// Validator in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameRequired;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Username *'**
  String get username;

  /// HelperText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Letters, numbers, underscore · 3–20 chars'**
  String get lettersNumbersUnderscore3;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'3-20 characters: letters, numbers, underscore'**
  String get n320CharactersLetters;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Brand *'**
  String get brand;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Model *'**
  String get model;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// LabelText in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Engine CC'**
  String get engineCc;

  /// Tooltip in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Exit demo'**
  String get exitDemo;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Your Info'**
  String get yourInfo;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Your Bike'**
  String get yourBike;

  /// Text in onboarding_screen.
  ///
  /// In en, this message translates to:
  /// **'Feature Tour'**
  String get featureTour;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// Tooltip in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Join ThrottleIQ'**
  String get joinThrottleiq;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Track every ride, remember every mile'**
  String get trackEveryRideRemember;

  /// HintText in register_screen.
  ///
  /// In en, this message translates to:
  /// **'6+ characters'**
  String get n6Characters;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Min 6 characters'**
  String get min6Characters;

  /// LabelText in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Google'**
  String get signUpWithGoogle;

  /// Text in register_screen.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// Text in splash_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride smarter. Track deeper.'**
  String get rideSmarterTrackDeeper;

  /// Feature tour: top-right button that ends the first-run tour.
  ///
  /// In en, this message translates to:
  /// **'Skip tour'**
  String get skipTour;

  /// Text in onboarding_ui_mockups.
  ///
  /// In en, this message translates to:
  /// **'Add Bike'**
  String get addBike;

  /// Text in onboarding_ui_mockups.
  ///
  /// In en, this message translates to:
  /// **'ACTIVE'**
  String get active;

  /// Text in onboarding_ui_mockups.
  ///
  /// In en, this message translates to:
  /// **'DISTANCE'**
  String get distance;

  /// Text in onboarding_ui_mockups.
  ///
  /// In en, this message translates to:
  /// **'Directions'**
  String get directions;

  /// Floating tour banner on a live screen opened via Show me: returns to the tour step.
  ///
  /// In en, this message translates to:
  /// **'Back to Tour'**
  String get backTour;

  /// Text in tour_floating_banner.
  ///
  /// In en, this message translates to:
  /// **'Next →'**
  String get next;

  /// Tooltip in tour_floating_banner.
  ///
  /// In en, this message translates to:
  /// **'Close guide'**
  String get closeGuide;

  /// Subject in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ live ride'**
  String get throttleiqLiveRide;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Live sharing stopped'**
  String get liveSharingStopped;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Discard this ride?'**
  String get discardThisRide;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'{distance} over {duration} will be deleted. This ride will not be saved to your history and cannot be recovered.'**
  String overWillBeDeleted(Object distance, Object duration);

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Keep recording'**
  String get keepRecording;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// Tooltip in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Live sharing on'**
  String get liveSharing;

  /// Tooltip in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Turn on & share live location'**
  String get turnShareLiveLocation;

  /// Label in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get distanceLabel;

  /// Label in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Avg Speed'**
  String get avgSpeed;

  /// Label in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Confidence'**
  String get confidence;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'End Ride'**
  String get endRide;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Discard ride'**
  String get discardRide;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride kept from last time'**
  String get rideKeptFromLast;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Resume to carry on, or discard it to start fresh.'**
  String get resumeCarryDiscardIt;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'CRASH DETECTED'**
  String get crashDetected;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'Are you OK? If you don\'t answer before the timer ends, the ride is saved as a possible crash. ThrottleIQ does not contact anyone for you.'**
  String get okEmergencyContactsWill;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'I\'M OK'**
  String get imOk;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'BRAKE'**
  String get brakeCaps;

  /// Text in active_ride_screen.
  ///
  /// In en, this message translates to:
  /// **'ACCEL'**
  String get accelCaps;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Turn on Location'**
  String get turnOnLocation;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Open App Settings'**
  String get openAppSettings;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Report a Problem'**
  String get reportProblem;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'No bike yet'**
  String get noBikeYet;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Add the bike you ride and ThrottleIQ can start tracking it.'**
  String get addBikeRideThrottleiq;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Add a bike'**
  String get addABike;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Background location'**
  String get backgroundLocation;

  /// Play prominent disclosure, shown before the background-location request when the rider turns on automatic ride detection.
  ///
  /// In en, this message translates to:
  /// **'With \"Detect rides automatically\" on, ThrottleIQ collects your location to detect and record your rides, even when the app is closed or not in use. It watches for motion first and turns GPS on only once you are moving in a vehicle. The next screen asks for \"Allow all the time\" location access. You can turn this off at any time in Settings.'**
  String get backgroundLocationRationale;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get notNow;

  /// Text in record_screen.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Label in record_screen.
  ///
  /// In en, this message translates to:
  /// **'TURN ON'**
  String get turnOnCaps;

  /// Label in record_screen.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settingsCaps;

  /// Tooltip in ride_summary_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// Text in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Fetching route…'**
  String get fetchingRoute;

  /// Text in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Route not available'**
  String get routeNotAvailable;

  /// Tooltip in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Zoom In'**
  String get zoomIn;

  /// Tooltip in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Zoom Out'**
  String get zoomOut;

  /// Tooltip in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Recenter Route'**
  String get recenterRoute;

  /// Tooltip in ride_summary_screen.
  ///
  /// In en, this message translates to:
  /// **'Fullscreen Map'**
  String get fullscreenMap;

  /// Text in auto_detection_history_sheet.
  ///
  /// In en, this message translates to:
  /// **'Ride Recorded'**
  String get rideRecorded;

  /// Text in auto_detection_history_sheet.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get unknownDate;

  /// Text in auto_detection_history_sheet.
  ///
  /// In en, this message translates to:
  /// **'SAVED'**
  String get savedCaps;

  /// Text in auto_detection_history_sheet.
  ///
  /// In en, this message translates to:
  /// **'DISCARDED'**
  String get discardedCaps;

  /// Text in auto_detection_history_sheet.
  ///
  /// In en, this message translates to:
  /// **'Brief trip not classified as ride'**
  String get briefTripNotClassified;

  /// Text in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'Active hours'**
  String get activeHours;

  /// Text in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'Only watching for rides between {startMinutes} and {endMinutes}.'**
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes);

  /// Text in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'Watching for rides all day.'**
  String get watchingRidesAllDay;

  /// Label in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get fromLabel;

  /// Label in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'Until'**
  String get untilLabel;

  /// Text in auto_tracking_tile.
  ///
  /// In en, this message translates to:
  /// **'The start time must be before the end time.'**
  String get startTimeMustBe;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'End ride?'**
  String get endRideQuestion;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'Your ride will be saved.'**
  String get rideWillBeSaved;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'Share ride after saving'**
  String get shareRideAfterSaving;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'Keep riding'**
  String get keepRiding;

  /// End-ride sheet toggle shown when the bike has not moved for 5+ minutes; on, the ride is cut back to when it stopped. {time} is a clock time like 4:12 PM.
  ///
  /// In en, this message translates to:
  /// **'End at {time}, when the bike stopped'**
  String endRideCutIdle(String time);

  /// Second line of the endRideCutIdle toggle: how much of the ride's end is dropped (walking, lifts, phone left on).
  ///
  /// In en, this message translates to:
  /// **'Leaves out the last {minutes} min off the bike.'**
  String endRideCutIdleDetail(int minutes);

  /// Label in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'End ride. Press and hold.'**
  String get endRidePressHold;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'Keep holding…'**
  String get keepHolding;

  /// Text in end_ride_sheet.
  ///
  /// In en, this message translates to:
  /// **'Hold to end ride'**
  String get holdEndRide;

  /// Label in hold_to_start_button.
  ///
  /// In en, this message translates to:
  /// **'Start ride. Press and hold.'**
  String get startRidePressHold;

  /// Text in hold_to_start_button.
  ///
  /// In en, this message translates to:
  /// **'GO'**
  String get goCaps;

  /// Text in hold_to_start_button.
  ///
  /// In en, this message translates to:
  /// **'HOLD'**
  String get holdCaps;

  /// Android foreground-service notification body while a rider-started ride records.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ is recording your ride in the background'**
  String get recordingNotificationTextUser;

  /// Android foreground-service notification body while an auto-detected ride records.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ detected a ride and is recording it'**
  String get recordingNotificationTextAuto;

  /// Foreground-service notification title for a rider-started ride.
  ///
  /// In en, this message translates to:
  /// **'Ride Recording Active'**
  String get rideRecordingActive;

  /// Foreground-service notification title for an auto-detected ride.
  ///
  /// In en, this message translates to:
  /// **'Ride Detected'**
  String get rideDetected;

  /// Error shown on the Record screen when device location services are off.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off. Turn on Location Services to start a ride.'**
  String get recordingLocationOff;

  /// Error shown on the Record screen when location permission was denied.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ needs location permission to track your ride. Grant it in Settings.'**
  String get recordingPermissionDenied;

  /// Error shown when the rider tries to record with no bike.
  ///
  /// In en, this message translates to:
  /// **'Please add a bike before recording a ride.'**
  String get addBikeBeforeRecording;

  /// Error shown when starting a ride failed unexpectedly (database or platform error).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the ride. Please try again.'**
  String get recordingStartFailed;

  /// FromName in notification_repository (+2 more).
  ///
  /// In en, this message translates to:
  /// **'A rider'**
  String get aRider;

  /// Stands in for a name, mid-sentence, when following a rider whose profile is not readable.
  ///
  /// In en, this message translates to:
  /// **'this rider'**
  String get followUnnamedRider;

  /// SetState in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Live positions unavailable: {e}'**
  String livePositionsUnavailable(Object e);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Location permission is off — the group can\'t see you. You can still see them.'**
  String get locationPermissionOffGroup;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable: {e}'**
  String locationUnavailable(Object e);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Leave group ride?'**
  String get leaveGroupRide;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'The others stop seeing your position. Your own ride recording keeps running — end it from the ride screen.'**
  String get othersStopSeeingPosition;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Leave'**
  String get leave;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t leave: {e}'**
  String couldntLeave(Object e);

  /// SetState in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is off — you can still hear the group.'**
  String get microphoneAccessOffCan;

  /// SetState in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start recording: {e}'**
  String couldntStartRecording(Object e);

  /// SetState in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send voice note: {e}'**
  String couldntSendVoiceNote(Object e);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Group ride'**
  String get groupRide;

  /// Message in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'This group ride no longer exists.'**
  String get thisGroupRideNo;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Recording — release to send'**
  String get recordingReleaseSend;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Playing {note}…'**
  String playing(Object note);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Hold to talk'**
  String get holdTalk;

  /// Tooltip in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Unmute voice notes'**
  String get unmuteVoiceNotes;

  /// Tooltip in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Mute voice notes'**
  String get muteVoiceNotes;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Nobody is on this ride yet.'**
  String get nobodyThisRideYet;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Riding — {joinedCount}'**
  String ridingJoined(Object joinedCount);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Invited — {pendingCount} waiting'**
  String invitedWaiting(Object pendingCount);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Hasn\'t joined yet'**
  String get hasntJoinedYet;

  /// Group ride member row: this rider's phone hasn't shared a position.
  ///
  /// In en, this message translates to:
  /// **'no position yet'**
  String get groupRideNoPosition;

  /// Group ride member row: a position is shown but nobody knows how old it is.
  ///
  /// In en, this message translates to:
  /// **'position age unknown'**
  String get groupRidePositionAgeUnknown;

  /// Group ride member row: how old the rider's position is. ago is a whole phrase such as '3m ago' (timeAgoSeconds, timeAgoMinutes, timeAgoHours).
  ///
  /// In en, this message translates to:
  /// **'last seen {ago}'**
  String groupRideLastSeen(String ago);

  /// Tooltip and spoken name of the round button on the group ride map that zooms to fit every rider.
  ///
  /// In en, this message translates to:
  /// **'Show everyone on the map'**
  String get groupRideShowEveryone;

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'{userName} (you)'**
  String you(Object userName);

  /// Text in group_ride_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the first position…'**
  String get waitingFirstPosition;

  /// Text in my_shared_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete shared ride?'**
  String get deleteSharedRide;

  /// Text in my_shared_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'This removes it from the feed for everyone. Your local ride history is unaffected.'**
  String get thisRemovesItFrom;

  /// SnackBar in my_shared_rides_screen when deleting a shared ride fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the shared ride. Check your connection and try again.'**
  String get sharedRideDeleteFailed;

  /// SnackBar in ride_summary_screen when the ride was deleted but its shared post delete failed.
  ///
  /// In en, this message translates to:
  /// **'Ride deleted, but its shared post couldn\'t be removed. Delete it from My Shared Rides when you\'re online.'**
  String get sharedPostNotRemoved;

  /// Text in forum_thread_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Text in my_shared_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'My Shared Rides'**
  String get mySharedRides;

  /// Text in my_shared_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t shared any rides yet'**
  String get haventSharedAnyRides;

  /// Shared-ride card menu on your own profile.
  ///
  /// In en, this message translates to:
  /// **'Pin to profile'**
  String get pinToProfile;

  /// Shared-ride card menu on your own profile.
  ///
  /// In en, this message translates to:
  /// **'Unpin from profile'**
  String get unpinFromProfile;

  /// Heading over the rides a rider pinned to the top of their profile.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get pinnedRidesHeading;

  /// Profile stat label under a distance, lowercase like 'rides logged'.
  ///
  /// In en, this message translates to:
  /// **'longest ride'**
  String get longestRideStat;

  /// Profile stat label under the rider's longest run of consecutive riding days.
  ///
  /// In en, this message translates to:
  /// **'day streak'**
  String get dayStreakStat;

  /// Snackbar when pinning a sixth ride to the profile.
  ///
  /// In en, this message translates to:
  /// **'You can pin up to {count} rides'**
  String pinLimitReached(int count);

  /// Snackbar when saving profile pins fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update pins: {error}'**
  String couldntUpdatePins(String error);

  /// Heading of the shared-rides list on a rider's profile.
  ///
  /// In en, this message translates to:
  /// **'Shared rides'**
  String get sharedRidesHeading;

  /// Empty state of the shared-rides list on a rider's profile.
  ///
  /// In en, this message translates to:
  /// **'No shared rides yet'**
  String get noSharedRidesYet;

  /// Text in notifications_screen.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// Text in notifications_screen.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get noNotificationsYet;

  /// Text in notifications_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t join the ride: {e}'**
  String couldntJoinRide(Object e);

  /// Text in notifications_screen.
  ///
  /// In en, this message translates to:
  /// **'{relativeTime} · tap to join'**
  String tapJoin(Object relativeTime);

  /// Subtitle on a 'so-and-so joined your ride' notification row in notifications_screen.
  ///
  /// In en, this message translates to:
  /// **'{relativeTime} · tap to view'**
  String tapView(Object relativeTime);

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Anyone on ThrottleIQ'**
  String get anyoneThrottleiq;

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Includes people who follow you later. Following doesn\'t need your approval.'**
  String get peopleWhoFollow;

  /// One-line caveat on the ride share screen: start/end hiding on the shared route map is approximate.
  ///
  /// In en, this message translates to:
  /// **'The map hides the area around where your ride starts and ends, but the hidden area is approximate, not an exact boundary.'**
  String get routeEndsHiddenNote;

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Riders you follow each other'**
  String get ridersFollowEachOther;

  /// _showCapMessage in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {maxRidePhotos} photos. Remove one to add another.'**
  String canAddUpPhotos(Object maxRidePhotos);

  /// _showCapMessage in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Only {maxRidePhotos} photos per ride — kept the first {remaining}.'**
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining);

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride shared'**
  String get rideShared;

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Saved — we\'ll post it when you\'re back online'**
  String get savedWellPostIt;

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Failed to share ride: {e}'**
  String failedShareRide(Object e);

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Add up to {maxRidePhotos} ride or bike photos'**
  String addUpRideBike(Object maxRidePhotos);

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Share ride'**
  String get shareRide;

  /// HintText in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Say something about this ride'**
  String get saySomethingAboutThis;

  /// EditorialLabel above the feed-card preview (route map + photos collage) in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'How it will look'**
  String get sharePreviewLabel;

  /// EditorialLabel in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Photos (optional)'**
  String get photosOptional;

  /// EditorialLabel in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Who can see this'**
  String get whoCanSeeThis;

  /// Text in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Save as route'**
  String get saveAsRoute;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Route saved to My Routes!'**
  String get routeSavedMyRoutes;

  /// Text in shared_ride_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Failed to post comment: {e}'**
  String failedPostComment(Object e);

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Vote failed: {e}'**
  String voteFailed(Object e);

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not save route: {e}'**
  String couldNotSaveRoute(Object e);

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride Details'**
  String get rideDetails;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride not found or removed'**
  String get rideNotFoundRemoved;

  /// Text in shared_ride_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Report Ride'**
  String get reportRide;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'No GPS track available for this ride'**
  String get noGpsTrackAvailable;

  /// EditorialLabel in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Speed & Performance Details'**
  String get speedPerformanceDetails;

  /// Title in shared_ride_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Max Speed'**
  String get maxSpeed;

  /// Title in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'{polylineCount, plural, =1{1 track point} other{{polylineCount} track points}}'**
  String trackPoints(int polylineCount);

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Start: '**
  String get startColon;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Finish: '**
  String get finishColon;

  /// EditorialLabel in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride Photos'**
  String get ridePhotos;

  /// Tooltip in forum_thread_screen (+2 more).
  ///
  /// In en, this message translates to:
  /// **'Upvote'**
  String get upvote;

  /// Tooltip in forum_thread_screen (+2 more).
  ///
  /// In en, this message translates to:
  /// **'Downvote'**
  String get downvote;

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'{comments, plural, =1{1 comment} other{{comments} comments}}'**
  String commentsCount(int comments);

  /// Text in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'No comments yet. Be the first to comment!'**
  String get noCommentsYetBe;

  /// HintText in shared_ride_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Add a comment...'**
  String get addComment;

  /// Tooltip in chat_room_screen (+3 more).
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// HintText in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Search riders and forums'**
  String get searchRidersForums;

  /// Tooltip in chat_list_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get messages;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get feed;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Forums'**
  String get forums;

  /// Second tab label on the Social screen, alongside Rides and Forums.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get peopleTabLabel;

  /// Header above the Social feed's live group-ride strip, shown only while the signed-in rider has at least one active group ride.
  ///
  /// In en, this message translates to:
  /// **'RIDING NOW'**
  String get ridingNowSectionTitle;

  /// HintText on the People tab's rider-search field in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Search riders by name or @username'**
  String get searchRidersHint;

  /// Empty state on the People tab's Following list when the signed-in rider follows nobody.
  ///
  /// In en, this message translates to:
  /// **'You\'re not following anyone yet. Search above to find riders.'**
  String get notFollowingAnyoneYet;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for \"{query}\".\nTry a name, a @username, an email, or a forum name.'**
  String nothingFoundTryUsername(Object query);

  /// _SectionMessage in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search riders: {error}'**
  String couldntSearchRiders(Object error);

  /// _SectionMessage in social_screen.
  ///
  /// In en, this message translates to:
  /// **'No riders match that.'**
  String get noRidersMatchThat;

  /// _SectionMessage in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search forums: {error}'**
  String couldntSearchForums(Object error);

  /// _SectionMessage in social_screen.
  ///
  /// In en, this message translates to:
  /// **'No forums match that.'**
  String get noForumsMatchThat;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'{followerCount, plural, =1{1 follower} other{{followerCount} followers}} · {postCount, plural, =1{1 post} other{{postCount} posts}}'**
  String followersPosts(int followerCount, int postCount);

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Nothing from your riders yet'**
  String get nothingFromRidersYet;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'No rides yet'**
  String get noRidesYet;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Search for riders above and follow them to fill this in.'**
  String get searchRidersAboveFollow;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Share a ride from its summary screen to get things started.'**
  String get shareRideFromIts;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'You\'re all caught up'**
  String get youreAllCaughtUp;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'No comments yet'**
  String get noCommentsYet;

  /// Text in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Following'**
  String get following;

  /// Text in forum_thread_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Follow'**
  String get follow;

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Ride with friends'**
  String get rideWithFriends;

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount}/{maxGroupRideFriends} selected'**
  String selectedCount(Object selectedCount, Object maxGroupRideFriends);

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Pick {minGroupRideFriends}–{maxGroupRideFriends} riders. Your ride starts recording right away; they join from their notifications.'**
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends);

  /// HintText in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Name, @username or email'**
  String get usernameEmail;

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Start group ride'**
  String get startGroupRide;

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Start group ride with {selectedCount}'**
  String startGroupRideWithCount(Object selectedCount);

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'Search by name, @username or email'**
  String get searchByUsernameEmail;

  /// Text in group_ride_friend_picker.
  ///
  /// In en, this message translates to:
  /// **'No riders found'**
  String get noRidersFound;

  /// Name in ride_mode_selector.
  ///
  /// In en, this message translates to:
  /// **'{inviterName}\'s group ride'**
  String inviterGroupRide(Object inviterName);

  /// Text in ride_mode_selector.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start the group ride: {e}'**
  String couldntStartGroupRide(Object e);

  /// Text in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in to create a forum.'**
  String get signCreateForum;

  /// Text in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not create the forum: {e}'**
  String couldNotCreateForum(Object e);

  /// Text in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'Create a forum'**
  String get createForum;

  /// HintText in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Sunday Breakfast Rides'**
  String get eGSundayBreakfast;

  /// Text in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get descriptionOptional;

  /// HintText in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'What\'s this forum about?'**
  String get whatsThisForumAbout;

  /// Text in create_forum_screen.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be able to moderate posts here and add other riders as maintainers.'**
  String get youllBeAbleModerate;

  /// Text in create_forum_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// Text in forum_post_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Failed to post reply: {e}'**
  String failedPostReply(Object e);

  /// Text in forum_post_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get post;

  /// Text in forum_post_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Post not found'**
  String get postNotFound;

  /// Text in forum_post_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'No replies yet — be the first to help out.'**
  String get noRepliesYetBe;

  /// HintText in forum_post_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Write a reply...'**
  String get writeReply;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Forum'**
  String get forum;

  /// Tooltip in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Unfollow'**
  String get unfollow;

  /// Tooltip in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Manage maintainers'**
  String get manageMaintainers;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'New post'**
  String get newPost;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'No posts yet'**
  String get noPostsYet;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Be the first to ask a question or share something.'**
  String get beFirstAskQuestion;

  /// HintText in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// ErrorText in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Title is required'**
  String get titleRequired;

  /// HintText in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'What\'s going on?'**
  String get whatsGoing;

  /// ErrorText in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Say something before posting'**
  String get saySomethingBeforePosting;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t record your vote — check your connection and try again.'**
  String get couldntRecordVoteCheck;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete post?'**
  String get deletePostQuestion;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'This removes the post and its replies from the forum. It cannot be undone.'**
  String get thisRemovesPostIts;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not delete: {e}'**
  String couldNotDelete(Object e);

  /// Tooltip in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete post'**
  String get deletePost;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Report Post'**
  String get reportPost;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'from {displayName}'**
  String fromUser(Object displayName);

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not update maintainers: {e}'**
  String couldNotUpdateMaintainers(Object e);

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Maintainers'**
  String get maintainers;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Maintainers can delete posts and replies in this forum.'**
  String get maintainersCanDeletePosts;

  /// Text in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'No maintainers yet.'**
  String get noMaintainersYet;

  /// Tooltip in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// HintText in forum_thread_screen.
  ///
  /// In en, this message translates to:
  /// **'Add by rider UID'**
  String get addByRiderUid;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not open forum: {e}'**
  String couldNotOpenForum(Object e);

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Your bikes'**
  String get yourBikes;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Add a bike to your garage to see its forum here.'**
  String get addBikeGarageSee;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Rider forums'**
  String get riderForums;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'No rider-made forums yet. Create the first one.'**
  String get noRiderMadeForums;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Find a forum'**
  String get findForum;

  /// HintText in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Search a brand, e.g. Yamaha'**
  String get searchBrandEG;

  /// Tooltip in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Search forums'**
  String get searchForums;

  /// Label in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get brands;

  /// Label in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// Text in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'{postCount, plural, =1{1 post} other{{postCount} posts}} · {followerCount, plural, =1{1 follower} other{{followerCount} followers}}'**
  String postsFollowers(int postCount, int followerCount);

  /// Tooltip in forums_home_screen.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get notificationSettings;

  /// Tooltip in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'New message'**
  String get newMessage;

  /// Text in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'New Message'**
  String get newMessageTitle;

  /// Text in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// Text in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Start a Conversation'**
  String get startConversation;

  /// Text in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Text in chat_list_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Say hi!'**
  String get sayHi;

  /// HintText in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Search rider by name, @username or email...'**
  String get searchRiderByUsername;

  /// Text in chat_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No riders found for \"{text}\"'**
  String noRidersFoundFor(Object text);

  /// Label in chat_room_screen.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Text in chat_room_screen.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// Text in chat_room_screen.
  ///
  /// In en, this message translates to:
  /// **'You can\'t message this rider'**
  String get cantMessageThisRider;

  /// Name shown in chats for a rider who deleted their account.
  ///
  /// In en, this message translates to:
  /// **'Deleted rider'**
  String get deletedRider;

  /// Banner in place of the message box when the other rider's account is deleted.
  ///
  /// In en, this message translates to:
  /// **'This rider deleted their account'**
  String get chatPeerDeleted;

  /// Chat bubble text for a message whose author deleted their account.
  ///
  /// In en, this message translates to:
  /// **'Message deleted'**
  String get messageDeleted;

  /// HintText in chat_room_screen.
  ///
  /// In en, this message translates to:
  /// **'Message...'**
  String get messageHint;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Spam or misleading'**
  String get spamMisleading;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Harassment or bullying'**
  String get harassmentBullying;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Hate speech'**
  String get hateSpeech;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get inappropriateContent;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Report submitted successfully. We will review it shortly.'**
  String get reportSubmittedSuccessfullyWe;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit report: {e}'**
  String failedSubmitReport(Object e);

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Why are you reporting this?'**
  String get whyReportingThis;

  /// Line in report_bottom_sheet under the title. The 24 hours is the moderation policy's first-review time (DOCS/General/Files for Stores/moderation_policy.md).
  ///
  /// In en, this message translates to:
  /// **'A person reads every report within 24 hours. Your name is not shown to the rider you report.'**
  String get reportReviewPromise;

  /// Link in report_bottom_sheet that opens the hosted community rules page (public/community.html).
  ///
  /// In en, this message translates to:
  /// **'Community rules'**
  String get communityRules;

  /// LabelText in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Additional details (optional)'**
  String get additionalDetailsOptional;

  /// Text in report_bottom_sheet.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// Post audience option: visible to everyone on ThrottleIQ.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get audiencePublic;

  /// Post audience option: visible to people who follow the rider.
  ///
  /// In en, this message translates to:
  /// **'Followers'**
  String get audienceFollowers;

  /// Post audience option: visible to riders who follow each other.
  ///
  /// In en, this message translates to:
  /// **'Mutual'**
  String get audienceMutual;

  /// Report reason option (label only; the stored value stays English).
  ///
  /// In en, this message translates to:
  /// **'Self-harm'**
  String get selfHarm;

  /// Report reason option (label only; the stored value stays English).
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get otherReason;

  /// Message body sent with the live-ride link when the rider shares it (the rider's own outgoing text).
  ///
  /// In en, this message translates to:
  /// **'Follow my ride live: {url}'**
  String followMyRideLive(String url);

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Log Service'**
  String get logServiceTitle;

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Service Type'**
  String get serviceType;

  /// LabelText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'What did you service? *'**
  String get whatDidService;

  /// HintText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Radiator flush'**
  String get eGRadiatorFlush;

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Name the service'**
  String get nameService;

  /// LabelText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Odometer (km) *'**
  String get odometerKm;

  /// Text in add_maintenance_log_screen (+3 more).
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get requiredField;

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Invalid number'**
  String get invalidNumber;

  /// Snackbar in odometer_sync_sheet when saving the new reading throws.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync the odometer. Please try again.'**
  String get odometerSyncFailed;

  /// Snackbar in add_maintenance_log_screen when saving the visit throws.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the visit. Please try again.'**
  String get visitSaveFailed;

  /// LabelText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Cost (optional)'**
  String get costOptional;

  /// LabelText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// HintText in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Configured spec: {specNote}'**
  String configuredSpec(Object specNote);

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Octane 95, 12L fill-up, pump near home...'**
  String get eGOctane95;

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Used Motul 10W40...'**
  String get eGUsedMotul;

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Insert spec: {specNote}'**
  String insertSpec(Object specNote);

  /// Text in add_maintenance_log_screen.
  ///
  /// In en, this message translates to:
  /// **'Save Service Log'**
  String get saveServiceLog;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Your Motorcycle'**
  String get yourMotorcycle;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Setup Maintenance'**
  String get setupMaintenance;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit Tracked Checks'**
  String get editTrackedChecks;

  /// Text in maintenance_config_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'What would you like to track for {bikeName}?'**
  String whatWouldLikeTrack(Object bikeName);

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Select the components you want ThrottleIQ to monitor. We will calculate wear based on your odometer and notify you before services are due.'**
  String get selectComponentsWantThrottleiq;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// Text in maintenance_config_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// Text in maintenance_config_screen (+2 more).
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'Track {enabledCount} Checks'**
  String trackChecks(Object enabledCount);

  /// Text in maintenance_config_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Save Preferences'**
  String get savePreferences;

  /// Text in maintenance_config_screen.
  ///
  /// In en, this message translates to:
  /// **'{activeInCategory} of {categoryItemsCount} active'**
  String activeInCategory(Object activeInCategory, Object categoryItemsCount);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'No active bike'**
  String get noActiveBike;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Add a motorcycle to your garage to track maintenance.'**
  String get addMotorcycleGarageTrack;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Sync Odo'**
  String get syncOdo;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get customize;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get log;

  /// Message in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Reset service log'**
  String get resetServiceLog;

  /// EditorialLabel in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Tracked checks'**
  String get trackedChecks;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'{remindersCount} monitored'**
  String monitored(Object remindersCount);

  /// Label in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'All ({remindersCount})'**
  String filterAll(Object remindersCount);

  /// Label in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Attention ({attentionCount})'**
  String filterAttention(Object attentionCount);

  /// Label in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'OK ({okCount})'**
  String filterOk(Object okCount);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'No checks tracked yet. Tap \"Customize\" above to select checks.'**
  String get noChecksTrackedYet;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'No checks matching this filter.'**
  String get noChecksMatchingThis;

  /// EditorialLabel in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Service history'**
  String get serviceHistory;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Total: {totalCost}'**
  String total(Object totalCost);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'No service records logged yet.'**
  String get noServiceRecordsLogged;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'When you service your bike, log it here to reset intervals.'**
  String get whenServiceBikeLog;

  /// Tooltip in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Switch bike'**
  String get switchBike;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get switchAction;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Immediate maintenance attention recommended'**
  String get immediateMaintenanceAttentionRecommended;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Upcoming scheduled maintenance'**
  String get upcomingScheduledMaintenance;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'All Systems Nominal'**
  String get allSystemsNominal;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'All {total} tracked components in good health'**
  String allTrackedComponentsGood(Object total);

  /// _metricPill in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Due Soon'**
  String get dueSoonTitle;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'What would you like to maintain?'**
  String get whatWouldLikeMaintain;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Not everyone wants to track everything. Pick the items you care about for {displayName}, or tap to edit intervals and add specs (oil brand, tyre dates/sizes):'**
  String notEveryoneWantsTrack(Object displayName);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Essentials (4)'**
  String get essentials4;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'All 8 items'**
  String get all8Items;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Saving Preferences...'**
  String get savingPreferences;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Start Tracking ({enabledCount} Items)'**
  String startTrackingItems(Object enabledCount);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'See all 20+ checks & advanced setup'**
  String get seeAll20Checks;

  /// Text in maintenance_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Due soon'**
  String get dueSoon;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Every {imperial}'**
  String intervalEvery(Object imperial);

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Last done: {lastServiceDate}'**
  String lastDone(Object lastServiceDate);

  /// Text in maintenance_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'No previous service recorded'**
  String get noPreviousServiceRecorded;

  /// Text in maintenance_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete Log'**
  String get deleteLog;

  /// Text in maintenance_screen.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this {displayLabel} record?'**
  String sureWantDeleteThis(Object displayLabel);

  /// Text in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Track on Dashboard'**
  String get trackDashboard;

  /// Text in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Calculate wear and monitor interval'**
  String get calculateWearMonitorInterval;

  /// EditorialLabel in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Service Interval'**
  String get serviceInterval;

  /// LabelText in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Interval Distance ({unit})'**
  String intervalDistanceKm(String unit);

  /// Text in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Enter a positive number'**
  String get enterPositiveNumber;

  /// EditorialLabel in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Specifications & Extra Info'**
  String get specificationsExtraInfo;

  /// Text in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Optional text'**
  String get optionalText;

  /// LabelText in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Specs (oil grade, tyre sizes & dates...)'**
  String get specsOilGradeTyre;

  /// Text in edit_maintenance_check_sheet.
  ///
  /// In en, this message translates to:
  /// **'Visible on your maintenance card for quick reference.'**
  String get visibleMaintenanceCardQuick;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Odometer synced to {newKm} {unit}!'**
  String odometerSyncedKm(Object newKm, String unit);

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Sync Odometer'**
  String get syncOdometer;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Align ThrottleIQ with {displayName}'**
  String alignThrottleiqWith(Object displayName);

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Rode offline or without phone tracking? Take a photo of your bike\'s dashboard/speedometer cluster or enter the current reading below.'**
  String get rodeOfflineWithoutPhone;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Scanning instrument cluster...'**
  String get scanningInstrumentCluster;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'From Photos'**
  String get fromPhotos;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Current App Odometer:'**
  String get currentAppOdometer;

  /// LabelText in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Physical Instrument Cluster Reading *'**
  String get physicalInstrumentClusterReading;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Enter valid positive number'**
  String get enterValidPositiveNumber;

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'+{delta} {unit} added (offline riding accounted for)'**
  String kmAddedOfflineRiding(Object delta, String unit);

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'{delta} {unit} reduction (calibrating baseline)'**
  String kmReductionCalibratingBaseline(Object delta, String unit);

  /// Text in odometer_sync_sheet.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Sync Odometer'**
  String get confirmSyncOdometer;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Reset selected items?'**
  String get resetSelectedItems;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'This logs \"{label}\" as serviced today at the bike\'s current odometer, resetting its due date. Past history is kept.'**
  String thisLogsAsServiced(Object label);

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'This logs {selectedCount} items as serviced today at the bike\'s current odometer, resetting their due dates. Past history is kept.'**
  String thisLogsItemsAs(Object selectedCount);

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'1 item reset to serviced today.'**
  String get n1ItemResetServiced;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'{count} items reset to serviced today.'**
  String itemsResetServicedToday(Object count);

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Reset Service Log'**
  String get resetServiceLogTitle;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Tick what you just serviced on {displayName}'**
  String tickWhatJustServiced(Object displayName);

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Selected items are logged as serviced today at the current odometer, resetting their due date. Nothing is deleted.'**
  String get selectedItemsLoggedAs;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'No tracked checks yet. Set some up under \"Customize\" first.'**
  String get noTrackedChecksYet;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'{selectedCount} of {remindersCount} selected'**
  String selectedOfTotal(Object selectedCount, Object remindersCount);

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Select items to reset'**
  String get selectItemsReset;

  /// Text in reset_maintenance_log_sheet.
  ///
  /// In en, this message translates to:
  /// **'Last done {kmSinceService} {unit} ago'**
  String lastDoneKmAgo(Object kmSinceService, String unit);

  /// Title in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Crop bike photo'**
  String get cropBikePhoto;

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Bike added.'**
  String get bikeAdded;

  /// Label in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Set service intervals'**
  String get setServiceIntervals;

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit Bike'**
  String get editBike;

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Add Photo'**
  String get addPhoto;

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Crop'**
  String get crop;

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replace;

  /// LabelText in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Odometer reading ({unit})'**
  String odometerReadingKm(String unit);

  /// Text in add_edit_bike_screen.
  ///
  /// In en, this message translates to:
  /// **'Bike color'**
  String get bikeColor;

  /// Text in add_edit_bike_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChanges;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Bike not found'**
  String get bikeNotFound;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'{displayName} (archived)'**
  String archived(Object displayName);

  /// Tooltip in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Discuss this bike'**
  String get discussThisBike;

  /// Tooltip in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Unarchive bike'**
  String get unarchiveBike;

  /// Tooltip in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Archive or delete bike'**
  String get archiveDeleteBike;

  /// Label in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Total Distance'**
  String get totalDistance;

  /// Label in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Total Rides'**
  String get totalRides;

  /// Label in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Odometer'**
  String get odometer;

  /// Label in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Engine'**
  String get engine;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride History'**
  String get rideHistory;

  /// Button next to a bike's ride history: pick a .gpx file (e.g. from another app) and save it as a ride on this bike.
  ///
  /// In en, this message translates to:
  /// **'Import GPX'**
  String get importGpxAction;

  /// Snackbar after a GPX file was saved as a ride. The distance is added to the bike's total, which drives service reminders.
  ///
  /// In en, this message translates to:
  /// **'Ride imported: {distance}. It now counts toward this bike\'s distance.'**
  String gpxImportedMessage(String distance);

  /// Error when the picked GPX file is over the size or point limit.
  ///
  /// In en, this message translates to:
  /// **'This file is too big to import (10 MB or 100,000 points at most).'**
  String get gpxImportTooLarge;

  /// Error when the picked file is empty, unreadable or not GPX.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t a GPX file.'**
  String get gpxImportNotGpx;

  /// Error when a GPX file has fewer than two track points with a time (e.g. a route or waypoints only).
  ///
  /// In en, this message translates to:
  /// **'This GPX file has no timed track to import.'**
  String get gpxImportNoTrack;

  /// Error when the GPX track overlaps a ride already saved (e.g. the same file imported twice).
  ///
  /// In en, this message translates to:
  /// **'You already have a ride at this time, so this one wasn\'t imported.'**
  String get gpxImportOverlapsRide;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'No rides yet for this bike'**
  String get noRidesYetThis;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Remove {displayName}?'**
  String removeBikeQuestion(Object displayName);

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Archiving hides this bike from your garage and bike pickers. After 90 days, the bike and all its rides and logs are permanently deleted. You can unarchive it until then.'**
  String get archivingHidesThisBike;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete bike and all its rides'**
  String get deleteBikeAllIts;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Archive bike (keep rides)'**
  String get archiveBikeKeepRides;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not archive this bike: {e}'**
  String couldNotArchiveThis(Object e);

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not delete this bike: {e}'**
  String couldNotDeleteThis(Object e);

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Bike is back in your garage'**
  String get bikeBackGarage;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not unarchive this bike: {e}'**
  String couldNotUnarchiveThis(Object e);

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete bike and all its rides?'**
  String get deleteBikeQuestion;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Using default service intervals'**
  String get usingDefaultServiceIntervals;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Service & maintenance'**
  String get serviceMaintenance;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Next: {summary}'**
  String nextSummary(Object summary);

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Intervals'**
  String get intervals;

  /// Text in bike_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Your Bikes'**
  String get yourBikesTitle;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get viewProfile;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'My Places'**
  String get myPlaces;

  /// Text in garage_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'No bikes yet'**
  String get noBikesYet;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Add your first bike to get started'**
  String get addFirstBikeGet;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Set active'**
  String get setActive;

  /// Label in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get totalLower;

  /// Label in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'rides'**
  String get ridesLower;

  /// Label in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'last ride'**
  String get lastRide;

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Archived bikes ({bikesCount})'**
  String archivedBikes(Object bikesCount);

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'{rideCount} rides · {totalDistanceM}'**
  String ridesAndDistance(Object rideCount, Object totalDistanceM);

  /// Text in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Unarchive'**
  String get unarchive;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Hibernated bikes ({bikesCount})'**
  String hibernatedBikes(Object bikesCount);

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Reminders paused'**
  String get hibernatedRemindersPaused;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Hibernating: service reminders are paused. Wake the bike up to see what\'s due; time-based checks resume where they paused.'**
  String get hibernatedRemindersPausedLong;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Wake up'**
  String get wakeBike;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Hibernate'**
  String get hibernateBike;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'{bikeName} (hibernating)'**
  String hibernatedTitle(String bikeName);

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Hibernate {bikeName}?'**
  String hibernateBikeTitle(String bikeName);

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'For a bike that\'s parked for a while, like during a rebuild. Nothing is deleted: rides, stories, logs and photos stay. It leaves the garage list and bike pickers, and all its service reminders pause. Wake it up any time from \"Hibernated bikes\" at the bottom of the garage; time-based checks pick up where they paused.'**
  String get hibernateBikeBody;

  /// Bike hibernation (#304), garage.
  ///
  /// In en, this message translates to:
  /// **'Bike hibernated. Reminders paused.'**
  String get bikeHibernatedSnack;

  /// Text in bike_visibility.
  ///
  /// In en, this message translates to:
  /// **'My followers'**
  String get myFollowers;

  /// Text in bike_visibility (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Only me'**
  String get onlyMe;

  /// Text in blocked_users_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Blocked Users'**
  String get blockedUsers;

  /// Text in blocked_users_screen.
  ///
  /// In en, this message translates to:
  /// **'No blocked users'**
  String get noBlockedUsers;

  /// Text in blocked_users_screen.
  ///
  /// In en, this message translates to:
  /// **'Error loading user'**
  String get errorLoadingUser;

  /// Text in blocked_users_screen.
  ///
  /// In en, this message translates to:
  /// **'Unknown user'**
  String get unknownUser;

  /// Text in blocked_users_screen.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get unblock;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not save profile: {e}'**
  String couldNotSaveProfile(Object e);

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// LabelText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get displayName;

  /// LabelText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Nickname'**
  String get nickname;

  /// HintText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Shown on cards & feed'**
  String get shownCardsFeed;

  /// LabelText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get usernameField;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'3-20 letters, numbers or underscore'**
  String get n320LettersNumbers;

  /// LabelText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Who can see my profile'**
  String get whoCanSeeProfile;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get everyone;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Mutuals'**
  String get mutuals;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Who can see my bikes'**
  String get whoCanSeeBikes;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Your garage on your profile. Separate from who can see the profile itself.'**
  String get garageProfileSeparateFrom;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Tell riders about yourself'**
  String get tellRidersAboutYourself;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'A good bio gets you more followers.'**
  String get goodBioGetsMore;

  /// HintText in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. \"FZ-S rider. Weekend tourer. Coffee & corners.\"'**
  String get eGFzS;

  /// Text in edit_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Save bio'**
  String get saveBio;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Safety'**
  String get privacySafety;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Manage accounts you have blocked'**
  String get manageAccountsHaveBlocked;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'See Demo & Feature Tour'**
  String get seeDemoFeatureTour;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Replay interactive feature guides and safety walkthrough'**
  String get replayInteractiveFeatureGuides;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Send Bug Report'**
  String get sendBugReport;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Something broken? Let the team know'**
  String get somethingBrokenLetTeam;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete Account?'**
  String get deleteAccountQuestion;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone. Your sign-in and everything stored on this phone are deleted now. Your cloud data (profile, rides and GPS tracks, bikes, emergency contacts, posts and messages) is deleted by hand within 30 days of your request. To request it, email hello@blankframe.tech from the address you signed up with.'**
  String get thisActionIrreversibleAll;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete Permanently'**
  String get deletePermanently;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Deleting account...'**
  String get deletingAccount;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'Error deleting account: {e}'**
  String errorDeletingAccount(Object e);

  /// Text in settings_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Sync issues'**
  String get syncIssues;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'1 update couldn\'t be sent'**
  String get n1UpdateCouldntBe;

  /// Text in settings_screen.
  ///
  /// In en, this message translates to:
  /// **'{count} updates couldn\'t be sent'**
  String updatesCouldntBeSent(Object count);

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Ride share'**
  String get rideShare;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Ending a live share'**
  String get endingLiveShare;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Maintenance log'**
  String get maintenanceLog;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Cloud update'**
  String get cloudUpdate;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Everything is synced'**
  String get everythingSynced;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get synced;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync yet. We\'ll keep trying in the background.'**
  String get couldntSyncYetWell;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'Discard this update?'**
  String get discardThisUpdate;

  /// Text in sync_issues_screen.
  ///
  /// In en, this message translates to:
  /// **'It won\'t be sent. This can\'t be undone.'**
  String get itWontBeSent;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your profile'**
  String get signViewProfile;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'User blocked'**
  String get userBlocked;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Report User'**
  String get reportUser;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Block User'**
  String get blockUser;

  /// Snackbar when blocking a rider fails (user_profile_screen).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t block this rider: {error}'**
  String couldntBlockRider(String error);

  /// Settings switch title. /r/@handle is a literal URL path; keep it unchanged.
  ///
  /// In en, this message translates to:
  /// **'Password link (/r/@handle)'**
  String get publicLiveLinkTitle;

  /// Settings switch subtitle explaining the permanent password-protected live link.
  ///
  /// In en, this message translates to:
  /// **'Every ride shares to /r/@username, and it keeps the spot where your last ride ended (handy if your phone falls). Only people with your password can open it. Off by default. The Share button during a ride still makes a one-ride link.'**
  String get publicLiveLinkDesc;

  /// Dialog title for setting the password of the /r/@handle link.
  ///
  /// In en, this message translates to:
  /// **'Link password'**
  String get publicLiveLinkPasswordTitle;

  /// Dialog body explaining the /r/@handle link password.
  ///
  /// In en, this message translates to:
  /// **'Anyone opening your link must enter this. Use at least 12 characters and share it only with people you trust. A new password turns the old one off. Your rides show up live from the next one you start.'**
  String get publicLiveLinkPasswordBody;

  /// Validation error under the link password field.
  ///
  /// In en, this message translates to:
  /// **'Use at least 12 characters.'**
  String get publicLiveLinkPasswordTooShort;

  /// Button on the /r/@handle link setting to set a new password.
  ///
  /// In en, this message translates to:
  /// **'Change password'**
  String get publicLiveLinkChangePassword;

  /// Confirms the link password dialog.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get publicLiveLinkSave;

  /// Ride share audience pill: anyone who follows the rider, with no approval step.
  ///
  /// In en, this message translates to:
  /// **'Anyone who follows you'**
  String get audienceAnyFollower;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Tap Edit to finish setting up your profile'**
  String get tapEditFinishSetting;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Rider not found'**
  String get riderNotFound;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Riding with us since {createdAt}'**
  String ridingWithUsSince(Object createdAt);

  /// Label in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'followers'**
  String get followersLabel;

  /// Label in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'following'**
  String get followingLabel;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// Label in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'total distance'**
  String get totalDistanceLower;

  /// Label in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'rides logged'**
  String get ridesLogged;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get badges;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'No badges earned yet'**
  String get noBadgesEarnedYet;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'My garage'**
  String get myGarageLower;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get garage;

  /// Text in user_profile_screen.
  ///
  /// In en, this message translates to:
  /// **'Who can see my bikes — change this under Edit'**
  String get whoCanSeeBikesChangeUnderEdit;

  /// Text in profile_load_error_view.
  ///
  /// In en, this message translates to:
  /// **'This profile is private'**
  String get thisProfilePrivate;

  /// Text in profile_load_error_view.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get youreOffline;

  /// Text in profile_load_error_view.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load profile'**
  String get couldntLoadProfile;

  /// Confirm button in the reset-service-log sheet, with the number of ticked items.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Reset 1 Item} other{Reset {count} Items}}'**
  String resetItemsButton(int count);

  /// Body of the delete-bike confirmation; the rider must type the bike's name to confirm.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes {rides, plural, =1{1 ride} other{{rides} rides}}, their routes and this bike\'s maintenance log, on this phone and in the cloud. Type \"{expected}\" to confirm.'**
  String deleteBikeConfirmBody(int rides, String expected);

  /// Maintenance item name (oilChange); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Oil Change'**
  String get svcTypeOilChange;

  /// Maintenance item name (airFilter); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Air Filter'**
  String get svcTypeAirFilter;

  /// Maintenance item name (chain); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Chain Lube'**
  String get svcTypeChain;

  /// Maintenance item name (tire); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Tire Check'**
  String get svcTypeTire;

  /// Maintenance item name (radiatorCoolant); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Radiator / Coolant'**
  String get svcTypeRadiatorCoolant;

  /// Maintenance item name (frontDiscPads); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Front Disc Pads'**
  String get svcTypeFrontDiscPads;

  /// Maintenance item name (rearDrumPads); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Rear Drum Pads'**
  String get svcTypeRearDrumPads;

  /// Maintenance item name (brakeFluid); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Brake Fluid'**
  String get svcTypeBrakeFluid;

  /// Maintenance item name (sparkPlug); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Spark Plug'**
  String get svcTypeSparkPlug;

  /// Maintenance item name (battery); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Battery'**
  String get svcTypeBattery;

  /// Maintenance item name (valveClearance); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Valve Clearance'**
  String get svcTypeValveClearance;

  /// Maintenance item name (clutchCable); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Clutch Cable'**
  String get svcTypeClutchCable;

  /// Maintenance item name (suspension); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Suspension'**
  String get svcTypeSuspension;

  /// Maintenance item name (oilFilter); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Oil Filter'**
  String get svcTypeOilFilter;

  /// Maintenance item name (chainTension); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Chain Slack & Tension'**
  String get svcTypeChainTension;

  /// Maintenance item name (brakeRotors); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Brake Rotors / Discs'**
  String get svcTypeBrakeRotors;

  /// Maintenance item name (forkSeals); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Fork Oil & Seals'**
  String get svcTypeForkSeals;

  /// Maintenance item name (wheelBearings); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Wheel Bearings'**
  String get svcTypeWheelBearings;

  /// Maintenance item name (driveBelt); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Drive Belt'**
  String get svcTypeDriveBelt;

  /// Maintenance item name (throttleCables); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Throttle & Cables'**
  String get svcTypeThrottleCables;

  /// Maintenance item name (fuel); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get svcTypeFuel;

  /// Maintenance item name (custom); the stored id stays the enum name.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get svcTypeCustom;

  /// One-line description of the oilChange maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Drain engine oil & replace with fresh lubricant.'**
  String get svcDescOilChange;

  /// One-line description of the oilFilter maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Replace oil filter element to prevent contaminant buildup.'**
  String get svcDescOilFilter;

  /// One-line description of the airFilter maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Clean or replace intake filter for optimal airflow.'**
  String get svcDescAirFilter;

  /// One-line description of the chain maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Clean road grime & apply chain lube to drive chain.'**
  String get svcDescChain;

  /// One-line description of the chainTension maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Check drive chain slack & align rear axle.'**
  String get svcDescChainTension;

  /// One-line description of the tire maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect tire pressures, tread wear & dry rot.'**
  String get svcDescTire;

  /// One-line description of the radiatorCoolant maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Flush and refill radiator coolant fluid.'**
  String get svcDescRadiatorCoolant;

  /// One-line description of the frontDiscPads maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Check front brake pad friction material thickness.'**
  String get svcDescFrontDiscPads;

  /// One-line description of the rearDrumPads maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect rear brake pads or drum brake shoes.'**
  String get svcDescRearDrumPads;

  /// One-line description of the brakeFluid maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Bleed & replenish hydraulic DOT brake fluid.'**
  String get svcDescBrakeFluid;

  /// One-line description of the sparkPlug maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect electrode gap or replace spark plugs.'**
  String get svcDescSparkPlug;

  /// One-line description of the battery maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Test terminal voltage, connections & charge state.'**
  String get svcDescBattery;

  /// One-line description of the valveClearance maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Measure & adjust intake / exhaust valve clearances.'**
  String get svcDescValveClearance;

  /// One-line description of the clutchCable maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Check lever free-play & lube clutch cable.'**
  String get svcDescClutchCable;

  /// One-line description of the throttleCables maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect throttle play, snap-back & lube cables.'**
  String get svcDescThrottleCables;

  /// One-line description of the suspension maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect rear shock damping & linkage pivot bushings.'**
  String get svcDescSuspension;

  /// One-line description of the forkSeals maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect front fork seals for oil weeping & change fork oil.'**
  String get svcDescForkSeals;

  /// One-line description of the brakeRotors maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Measure brake disc thickness & check for warping.'**
  String get svcDescBrakeRotors;

  /// One-line description of the wheelBearings maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Inspect front & rear wheel bearings for play/roughness.'**
  String get svcDescWheelBearings;

  /// One-line description of the driveBelt maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Check belt deflection, teeth condition & tension.'**
  String get svcDescDriveBelt;

  /// One-line description of the fuel maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Track fuel refills, tank range, and fuel type.'**
  String get svcDescFuel;

  /// One-line description of the custom maintenance item.
  ///
  /// In en, this message translates to:
  /// **'Rider-defined maintenance check.'**
  String get svcDescCustom;

  /// Maintenance category heading (engine).
  ///
  /// In en, this message translates to:
  /// **'Engine & Fluids'**
  String get maintCatEngine;

  /// Maintenance category heading (drivetrain).
  ///
  /// In en, this message translates to:
  /// **'Drive & Controls'**
  String get maintCatDrivetrain;

  /// Maintenance category heading (braking).
  ///
  /// In en, this message translates to:
  /// **'Braking System'**
  String get maintCatBraking;

  /// Maintenance category heading (chassisElectrical).
  ///
  /// In en, this message translates to:
  /// **'Chassis & Electrical'**
  String get maintCatChassisElectrical;

  /// Garage summary line for the most urgent overdue check.
  ///
  /// In en, this message translates to:
  /// **'{item} · overdue by {km} km'**
  String serviceOverdueBy(String item, String km);

  /// Garage summary line for the next check that is coming due.
  ///
  /// In en, this message translates to:
  /// **'{item} · due in {km} km'**
  String serviceDueIn(String item, String km);

  /// Text in place_entity.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get noReviewsYet;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Pick the location on the map first.'**
  String get pickLocationMapFirst;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get takeAPhoto;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// Snackbar when the image picker fails (add place, forum reply). The raw exception is logged, not shown.
  ///
  /// In en, this message translates to:
  /// **'Could not open the camera or gallery.'**
  String get couldNotOpenCamera;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t look that spot up — just describe it yourself.'**
  String get couldntLookThatSpot;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Photo didn\'t upload — saving the place without it.'**
  String get photoDidntUploadSaving;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not add place: {e}'**
  String couldNotAddPlace(Object e);

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Add a photo (optional)'**
  String get addPhotoOptional;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'A shopfront picture makes this place easy to spot'**
  String get shopfrontPictureMakesThis;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load that photo'**
  String get couldntLoadThatPhoto;

  /// Tooltip in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Replace photo'**
  String get replacePhoto;

  /// Tooltip in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Add Place'**
  String get addPlace;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// LabelText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Name *'**
  String get nameStar;

  /// HintText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Rahman Motors'**
  String get eGRahmanMotors;

  /// LabelText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Address (optional)'**
  String get addressOptional;

  /// HintText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Beside Omuk School, Mirpur 10'**
  String get eGBesideOmuk;

  /// HelperText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Write it the way you\'d tell a friend — landmarks, not a formal street address. \"Beside Omuk School\" or \"just after the Mirpur 10 circle\" helps far more here.'**
  String get writeItWayYoud;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Looking up…'**
  String get lookingUp;

  /// Text in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Use the pin\'s area'**
  String get usePinsArea;

  /// LabelText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// LabelText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'Hours (optional)'**
  String get hoursOptional;

  /// HintText in add_place_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. 9am - 9pm, or 24/7'**
  String get eG9am9pm;

  /// Text in my_places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any places yet'**
  String get haventAddedAnyPlaces;

  /// Text in my_places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'{displayName} · Verified'**
  String verified(Object displayName);

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already reviewed this place.'**
  String get youveAlreadyReviewedThis;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not submit review: {e}'**
  String couldNotSubmitReview(Object e);

  /// Place detail screen: a review photo failed to upload; the review text and photos stay in the composer for a retry.
  ///
  /// In en, this message translates to:
  /// **'Photos didn\'t upload ({e}). Your review is kept — tap Submit to try again.'**
  String reviewPhotoUploadFailed(String e);

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Place'**
  String get place;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Place not found'**
  String get placeNotFound;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Add your review'**
  String get addReview;

  /// Tooltip in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Rate this place'**
  String get rateThisPlace;

  /// HintText in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Share your experience...'**
  String get shareExperience;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get submitReview;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet — be the first!'**
  String get noReviewsYetBe;

  /// Text in place_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Official point'**
  String get officialPoint;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'★ 0 (0 reviews)'**
  String get n00Reviews;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open a maps app for directions'**
  String get couldntOpenMapsApp;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the dialler'**
  String get couldntOpenDialler;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youLabel;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Record this ride in ThrottleIQ?'**
  String get recordThisRideThrottleiq;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Your maps app gives the directions. ThrottleIQ can log the trip in the background at the same time.'**
  String get mapsAppGivesDirections;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Record & go'**
  String get recordGo;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Just directions'**
  String get justDirections;

  /// Text in place_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask again'**
  String get dontAskAgain;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No new places found nearby'**
  String get noNewPlacesFound;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not import nearby places: {e}'**
  String couldNotImportNearby(Object e);

  /// Tooltip in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Import nearby places from OpenStreetMap'**
  String get importNearbyPlacesFrom;

  /// Label in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allFilter;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Browse routes →'**
  String get browseRoutes;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// Places tab with nothing nearby: why it is empty, and what the rider can do about it.
  ///
  /// In en, this message translates to:
  /// **'This map is built by riders like you. The more riders near you add places, the better it gets. Know a good garage? Add it.'**
  String get placesCommunityNote;

  /// Above the Invite friends button on an empty feed.
  ///
  /// In en, this message translates to:
  /// **'Riding is better with friends. Invite the people you ride with.'**
  String get inviteFriendsNote;

  /// Text the rider sends a friend. url is the Google Play link.
  ///
  /// In en, this message translates to:
  /// **'I record my rides with ThrottleIQ. Get it and ride with me: {url}'**
  String inviteFriendsMessage(String url);

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No places nearby yet'**
  String get noPlacesNearbyYet;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Add a garage, fuel pump, parts shop, or biker cafe to help other riders.'**
  String get addGarageFuelPump;

  /// Text in places_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Add place'**
  String get addPlaceLower;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get placesHubTabPlaces;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get placesHubTabRoutes;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get placesHubTabSaved;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Search pumps, garages, biker cafés…'**
  String get placesSearchHint;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get placesClearSearch;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get placesFiltersTooltip;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Map'**
  String get placesMapView;

  /// Places map: hides the search and header so the map fills the screen.
  ///
  /// In en, this message translates to:
  /// **'Full-screen map'**
  String get placesFullMap;

  /// Places map: brings the search and header back.
  ///
  /// In en, this message translates to:
  /// **'Exit full screen'**
  String get placesExitFullMap;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get placesListView;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Centre on me'**
  String get placesLocateMe;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Search radius'**
  String get placesRadiusLabel;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String placesRadiusKm(String km);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get placesSortLabel;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Nearest'**
  String get placesSortDistance;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Top rated'**
  String get placesSortRating;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Verified places only'**
  String get placesVerifiedOnly;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Checked by the ThrottleIQ team'**
  String get placesVerifiedOnlyHint;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Features'**
  String get placesFeaturesLabel;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get placesFiltersReset;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'No places match'**
  String get placesNoMatches;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Try a wider radius, another category or fewer filters.'**
  String get placesNoMatchesHint;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get placesClearFilters;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Search {km} km'**
  String placesWidenRadius(String km);

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Search wider'**
  String get placesSearchWider;

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Searching wider: {km} km…'**
  String placesSearchingWider(String km);

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Nothing within {km} km.'**
  String placesNothingWithin(String km);

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Wider search limit reached for now. Showing nearby places only; try again later.'**
  String get placesWideSearchCapped;

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Give it a few seconds before searching wider again.'**
  String get placesWideSearchCoolDown;

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Wider search is off while ThrottleIQ is over its daily server limit.'**
  String get placesWideSearchPaused;

  /// Places "Search wider" tiers (issue #300).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search wider. Check your connection and try again.'**
  String get placesWideSearchFailed;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Open 24/7'**
  String get placeTagOpen24h;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Octane 95'**
  String get placeTagOctane95;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Digital payment'**
  String get placeTagDigitalPayment;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'EFI diagnostics'**
  String get placeTagEfiDiagnostics;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Puncture repair'**
  String get placeTagPunctureRepair;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Paddock stand'**
  String get placeTagPaddockStand;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Genuine parts'**
  String get placeTagGenuineParts;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Bike parking'**
  String get placeTagBikeParking;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Restrooms'**
  String get placeTagRestrooms;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'~{minutes} min'**
  String placeApproxMinutes(int minutes);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get placeVerifiedBadge;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Rider Approved'**
  String get placeRiderApproved;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Rated 4.5★ or more by at least 5 ThrottleIQ riders'**
  String get placeRiderApprovedHint;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'★ {rating} ({count} Google)'**
  String placeGoogleRatingBadge(String rating, int count);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'★ {rating} ({count, plural, =1{1 rider} other{{count} riders}})'**
  String placeRiderRatingBadge(String rating, int count);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get placeSave;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get placeSavedLabel;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Saved — find it in the Saved tab, even offline'**
  String get placeSavedSnack;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Removed from saved places'**
  String get placeUnsavedSnack;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update your saved places'**
  String get placeSaveFailed;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'within {km} km'**
  String radarWithin(String km);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Nothing mapped here yet'**
  String get placesScanOsmTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ can pull fuel pumps, garages and parts shops for this area from OpenStreetMap, the free community map. It only runs when you tap, and never adds a place twice.'**
  String get placesScanOsmBody;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Scan OpenStreetMap'**
  String get placesScanOsm;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Scanning…'**
  String get placesScanning;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Import from OpenStreetMap?'**
  String get placesOsmDialogTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Adds the fuel pumps, garages and parts shops within {km} km that OpenStreetMap knows about and ThrottleIQ doesn\'t yet. Places already here aren\'t duplicated.'**
  String placesOsmDialogBody(String km);

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get placesOsmImportAction;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get placesMoreActions;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Places I added'**
  String get placesAddedByMe;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ can\'t see your location'**
  String get placesLocationDeniedTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Allow location'**
  String get placesAllowLocation;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'GPS is off'**
  String get placesGpsOffTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'You\'re offline'**
  String get placesOfflineTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Nearby places need a connection. Your saved places still work offline.'**
  String get placesOfflineBody;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Open saved places'**
  String get placesOpenSaved;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'No saved places yet'**
  String get savedPlacesEmptyTitle;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on any place to keep it here. Saved places work even with no signal.'**
  String get savedPlacesEmptyBody;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'See and manage the spots you\'ve added for other riders.'**
  String get savedPlacesContributedBody;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'Features (optional)'**
  String get addPlaceFeaturesLabel;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'What will the next rider be glad to know?'**
  String get addPlaceFeaturesHint;

  /// Places hub redesign (Places | Routes | Saved).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 place} other{{count} places}}'**
  String placesResultCount(int count);

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not update visibility: {e}'**
  String couldNotUpdateVisibility(Object e);

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete route?'**
  String get deleteRouteQuestion;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'This removes the saved route. The ride it came from is untouched.'**
  String get thisRemovesSavedRoute;

  /// Tooltip in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Delete route'**
  String get deleteRouteTitle;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Route not found'**
  String get routeNotFound;

  /// Label in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Turns'**
  String get turns;

  /// Label in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Ridden'**
  String get ridden;

  /// Text in route_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get privateLabel;

  /// Text in route_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Any rider can find and ride this route'**
  String get anyRiderCanFind;

  /// Text in route_detail_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Only you can see this route'**
  String get onlyCanSeeThis;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Start navigation'**
  String get startNavigation;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Turn by turn'**
  String get turnByTurn;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Derived from the recorded track — distances are along the route.'**
  String get derivedFromRecordedTrack;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Shared by another rider'**
  String get sharedByAnotherRider;

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Shared by {value}'**
  String sharedBy(Object value);

  /// Text in route_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'You can ride it, but only its owner can change or delete it.'**
  String get canRideItBut;

  /// SetState in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'Location permission is off, so turns can\'t be tracked. Enable it in Settings to navigate.'**
  String get locationPermissionOffSo;

  /// SetState in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'Location services are off. Turn them on to navigate.'**
  String get locationServicesOffTurn;

  /// Text in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'This route has no track to follow.'**
  String get thisRouteHasNo;

  /// Text in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'Off route — {distanceM} from the line'**
  String offRouteFromLine(Object distanceM);

  /// Label in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'Remaining'**
  String get remaining;

  /// Label in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'ETA'**
  String get eta;

  /// Text in route_navigation_screen.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get end;

  /// ETA when the route's end is under a minute away.
  ///
  /// In en, this message translates to:
  /// **'<1 min'**
  String get etaUnderAMinute;

  /// ETA in whole minutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String etaMinutes(Object minutes);

  /// ETA an hour or more away.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String etaHoursMinutes(Object hours, Object minutes);

  /// Distance to the next manoeuvre, under the turn banner.
  ///
  /// In en, this message translates to:
  /// **'in {distance}'**
  String navInDistance(Object distance);

  /// Turn banner once the rider reaches the end of a followed route.
  ///
  /// In en, this message translates to:
  /// **'You\'ve arrived — still recording'**
  String get navArrivedStillRecording;

  /// SnackBar after the rider closes the turn banner mid-ride.
  ///
  /// In en, this message translates to:
  /// **'Guidance off. Your ride is still recording.'**
  String get navGuidanceStoppedStillRecording;

  /// Tooltip on the turn banner's close button.
  ///
  /// In en, this message translates to:
  /// **'Stop guidance'**
  String get navStopGuidance;

  /// Route length and manoeuvre count on the pre-ride screen.
  ///
  /// In en, this message translates to:
  /// **'{distance} · {turns} turns'**
  String navRoutePreflightSummary(Object distance, Object turns);

  /// Tells the rider that navigating logs a ride, before they start.
  ///
  /// In en, this message translates to:
  /// **'Following this route records a ride, exactly like the Record button does.'**
  String get navRecordsRideExplainer;

  /// Shown instead when a ride is already in progress.
  ///
  /// In en, this message translates to:
  /// **'Guidance will be added to the ride you\'re already recording.'**
  String get navAttachExplainer;

  /// Primary button on the route pre-ride screen.
  ///
  /// In en, this message translates to:
  /// **'Start ride & guide me'**
  String get navStartRideAndGuide;

  /// Primary button when a ride is already being recorded.
  ///
  /// In en, this message translates to:
  /// **'Guide me on this ride'**
  String get navGuideOnThisRide;

  /// History pill naming the saved route a ride was recorded against.
  ///
  /// In en, this message translates to:
  /// **'Followed {name}'**
  String followedRoutePill(Object name);

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Routes'**
  String get routes;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'My routes'**
  String get myRoutes;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No saved routes yet'**
  String get noSavedRoutesYet;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'No public routes yet'**
  String get noPublicRoutesYet;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Finish a ride, then tap \"Save as route\" on the share screen.'**
  String get finishRideThenTap;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'Public routes other riders save will show up here.'**
  String get publicRoutesOtherRiders;

  /// Text in routes_list_screen.
  ///
  /// In en, this message translates to:
  /// **'{distanceKm} km · ridden {timesRidden}×'**
  String routeRiddenSummary(Object distanceKm, Object timesRidden);

  /// Text in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'This ride has no track to save as a route.'**
  String get thisRideHasNo;

  /// Text in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Route saved'**
  String get routeSaved;

  /// Text in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Loading track…'**
  String get loadingTrack;

  /// Text in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'{distanceKm} km · {polylineCount} points'**
  String kmPoints(Object distanceKm, Object polylineCount);

  /// EditorialLabel in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Route name'**
  String get routeName;

  /// HintText in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'e.g. Morning run to the coast'**
  String get eGDhakaMawa;

  /// Validator in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Give the route a name'**
  String get giveRouteName;

  /// HintText in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Road surface, best time to ride, where to stop…'**
  String get roadSurfaceBestTime;

  /// Text in save_route_screen.
  ///
  /// In en, this message translates to:
  /// **'Save route'**
  String get saveRoute;

  /// Text in badges (+1 more).
  ///
  /// In en, this message translates to:
  /// **'Top speed'**
  String get topSpeed;

  /// Text in ride_sort.
  ///
  /// In en, this message translates to:
  /// **'Best score'**
  String get bestScore;

  /// Text in all_rides_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'All rides'**
  String get allRides;

  /// Text in all_rides_screen (+1 more).
  ///
  /// In en, this message translates to:
  /// **'No rides yet.'**
  String get noRidesYetDot;

  /// Text in all_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'Showing {shownCount} of {sortedCount}'**
  String showing(Object shownCount, Object sortedCount);

  /// Label in all_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'distance'**
  String get distanceLower;

  /// Label in all_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'top'**
  String get topLower;

  /// Text in all_rides_screen.
  ///
  /// In en, this message translates to:
  /// **'{hardBrakeCount, plural, =1{1 hard brake} other{{hardBrakeCount} hard brakes}} · {rapidAccelCount} rapid accel · {highJerkCount, plural, =1{1 jerk} other{{highJerkCount} jerks}}'**
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount);

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Your Journey'**
  String get journey;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Go for a ride to start your journey.'**
  String get goRideStartJourney;

  /// Label in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'total km'**
  String get totalKm;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Level {level} · {rank}'**
  String level(Object level, Object rank);

  /// EditorialLabel in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Distance over time'**
  String get distanceOverTime;

  /// EditorialLabel in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Avg speed over time'**
  String get avgSpeedOverTime;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'{earnedCount} of {badgesCount} earned'**
  String badgesEarnedCount(Object earnedCount, Object badgesCount);

  /// Label in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'avg speed'**
  String get avgSpeedLower;

  /// Label in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'top speed'**
  String get topSpeedLower;

  /// Label in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'score'**
  String get score;

  /// EditorialLabel in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Recent rides'**
  String get recentRides;

  /// EditorialLabel in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Your rides'**
  String get rides;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'{showing} of {total} shown'**
  String shown(Object showing, Object total);

  /// Label in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'{family}, {earnedCount} of {badgesCount} earned'**
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount);

  /// Text in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'You: {progress} {unit}'**
  String youProgress(Object progress, Object unit);

  /// Text in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'Next: {def} — {progress} {unit} to go'**
  String nextGo(Object def, Object progress, Object unit);

  /// Text in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'Every tier earned. Nothing left to chase here.'**
  String get everyTierEarnedNothing;

  /// Text in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'Earned. {threshold}'**
  String earnedThreshold(Object threshold);

  /// Text in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'{threshold} You\'re at {progress} of {threshold2} {unit}.'**
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit);

  /// Text in ride_line_chart.
  ///
  /// In en, this message translates to:
  /// **'Not enough rides yet'**
  String get notEnoughRidesYet;

  /// Rides tab: tab label for the charts list.
  ///
  /// In en, this message translates to:
  /// **'Analytics'**
  String get ridesAnalyticsTab;

  /// Rides tab: tab label for the ride history list.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get ridesHistoryTab;

  /// Rides tab header: the rider's level.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String riderLevel(int level);

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Distance per ride'**
  String get chartDistancePerRide;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Distance per week'**
  String get chartWeeklyDistance;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get chartAvgSpeed;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Top speed'**
  String get chartTopSpeed;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Ride duration'**
  String get chartRideDuration;

  /// Analytics chart title: moving time vs time stopped in each ride.
  ///
  /// In en, this message translates to:
  /// **'Moving vs stopped'**
  String get chartMovingVsStopped;

  /// Analytics chart title: minutes stopped while recording, per ride.
  ///
  /// In en, this message translates to:
  /// **'Time stuck in traffic'**
  String get chartJamTime;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Riding score'**
  String get chartRidingScore;

  /// Analytics chart title: hard-braking events per ride.
  ///
  /// In en, this message translates to:
  /// **'Hard braking'**
  String get chartHardBraking;

  /// Analytics chart title: rapid-acceleration events per ride.
  ///
  /// In en, this message translates to:
  /// **'Rapid acceleration'**
  String get chartRapidAccel;

  /// Analytics chart title: overspeed episodes (alerts) per ride.
  ///
  /// In en, this message translates to:
  /// **'Overspeed alerts per ride'**
  String get chartOverspeed;

  /// Analytics chart title: deepest estimated lean angle (degrees) per ride.
  ///
  /// In en, this message translates to:
  /// **'Max lean angle per ride'**
  String get chartMaxLean;

  /// Analytics chart title: highest sustained lateral (cornering) g-force per ride.
  ///
  /// In en, this message translates to:
  /// **'Peak cornering g per ride'**
  String get chartPeakG;

  /// Analytics chart title: metres climbed per ride.
  ///
  /// In en, this message translates to:
  /// **'Elevation gain per ride'**
  String get chartElevationGain;

  /// Analytics chart title: calendar heatmap of days ridden.
  ///
  /// In en, this message translates to:
  /// **'Riding days'**
  String get chartActivityCalendar;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Rides by hour of day'**
  String get chartHourOfDay;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Rides by day of week'**
  String get chartWeekday;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Distance per bike'**
  String get chartDistanceByBike;

  /// Analytics chart title.
  ///
  /// In en, this message translates to:
  /// **'Longest rides'**
  String get chartLongestRides;

  /// Time range chip: last 7 days.
  ///
  /// In en, this message translates to:
  /// **'7D'**
  String get analyticsRange7d;

  /// Time range chip: last 30 days.
  ///
  /// In en, this message translates to:
  /// **'30D'**
  String get analyticsRange30d;

  /// Time range chip: last 90 days.
  ///
  /// In en, this message translates to:
  /// **'90D'**
  String get analyticsRange90d;

  /// Time range chip: last 12 months.
  ///
  /// In en, this message translates to:
  /// **'1Y'**
  String get analyticsRange1y;

  /// Time range chip: all time.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get analyticsRangeAll;

  /// Summary stat label.
  ///
  /// In en, this message translates to:
  /// **'Min'**
  String get analyticsMin;

  /// Summary stat label.
  ///
  /// In en, this message translates to:
  /// **'Max'**
  String get analyticsMax;

  /// Summary stat label.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get analyticsAvg;

  /// Summary stat label.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get analyticsTotal;

  /// Summary stat label: change compared with the previous period of the same length.
  ///
  /// In en, this message translates to:
  /// **'vs previous'**
  String get analyticsTrend;

  /// Shown instead of a trend when there is no previous period to compare.
  ///
  /// In en, this message translates to:
  /// **'No earlier data'**
  String get analyticsNoTrend;

  /// Section label above the plain-language insight.
  ///
  /// In en, this message translates to:
  /// **'Insight'**
  String get analyticsInsight;

  /// Section label above the data table.
  ///
  /// In en, this message translates to:
  /// **'Data'**
  String get analyticsData;

  /// Button that exports a chart's data as CSV.
  ///
  /// In en, this message translates to:
  /// **'Download data'**
  String get analyticsDownloadData;

  /// Snackbar when the CSV export fails.
  ///
  /// In en, this message translates to:
  /// **'Could not export the data'**
  String get analyticsExportFailed;

  /// Share-sheet subject for an exported chart CSV.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ: {chart}'**
  String analyticsShareSubject(String chart);

  /// Table/CSV column header.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get analyticsColDate;

  /// Table/CSV column header: the Monday a week starts on.
  ///
  /// In en, this message translates to:
  /// **'Week of'**
  String get analyticsColWeekOf;

  /// Table/CSV column header.
  ///
  /// In en, this message translates to:
  /// **'Hour'**
  String get analyticsColHour;

  /// Table/CSV column header: day of the week.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get analyticsColDay;

  /// Table/CSV column header.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get analyticsColBike;

  /// Table/CSV column header: ride count.
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get analyticsColRides;

  /// Table/CSV column header and legend: moving time.
  ///
  /// In en, this message translates to:
  /// **'Moving'**
  String get analyticsColMoving;

  /// Table/CSV column header and legend: stopped time.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get analyticsColStopped;

  /// Table/CSV column header: peak lateral (cornering) g-force.
  ///
  /// In en, this message translates to:
  /// **'Cornering'**
  String get analyticsColLateral;

  /// Table/CSV column header: peak forward acceleration g-force.
  ///
  /// In en, this message translates to:
  /// **'Acceleration'**
  String get analyticsColAccel;

  /// Table/CSV column header: peak braking (deceleration) g-force.
  ///
  /// In en, this message translates to:
  /// **'Braking'**
  String get analyticsColBrake;

  /// Table/CSV column header: metres climbed in a ride.
  ///
  /// In en, this message translates to:
  /// **'Climb'**
  String get analyticsColClimb;

  /// Table/CSV column header: metres descended in a ride.
  ///
  /// In en, this message translates to:
  /// **'Descent'**
  String get analyticsColDescent;

  /// Unit: minutes.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get analyticsUnitMin;

  /// Unit: rides.
  ///
  /// In en, this message translates to:
  /// **'rides'**
  String get analyticsUnitRides;

  /// Unit: harsh riding events.
  ///
  /// In en, this message translates to:
  /// **'events'**
  String get analyticsUnitEvents;

  /// Label for rides whose bike no longer exists.
  ///
  /// In en, this message translates to:
  /// **'Unknown bike'**
  String get analyticsUnknownBike;

  /// Title of the screen and Rides-tab button for the shareable year-in-review card.
  ///
  /// In en, this message translates to:
  /// **'Year in review'**
  String get yearInReviewTitle;

  /// Heading on the shareable year-in-review card.
  ///
  /// In en, this message translates to:
  /// **'My {year} on two wheels'**
  String yearInReviewHeading(String year);

  /// Stat label on the year-in-review card.
  ///
  /// In en, this message translates to:
  /// **'Longest ride'**
  String get yearInReviewLongestRide;

  /// Stat label on the year-in-review card: the bike ridden most that year.
  ///
  /// In en, this message translates to:
  /// **'Favourite bike'**
  String get yearInReviewFavouriteBike;

  /// Snackbar when the year-in-review image can't be made or shared.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the image. Try again.'**
  String get yearInReviewShareFailed;

  /// Year-in-review screen: the ride stats failed to load. Shown above a retry button.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your rides.'**
  String get yearInReviewLoadFailed;

  /// Stat label on the year-in-review card: total time spent on rides that year.
  ///
  /// In en, this message translates to:
  /// **'Time riding'**
  String get yearInReviewRideTime;

  /// Value on the year-in-review card: total ride time in hours, already number-formatted.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String yearInReviewHours(String hours);

  /// Stat label on the year-in-review card: the month with the most distance.
  ///
  /// In en, this message translates to:
  /// **'Busiest month'**
  String get yearInReviewBusiestMonth;

  /// Line under the total distance on the year-in-review card comparing it with the year before, e.g. "+23% vs 2025".
  ///
  /// In en, this message translates to:
  /// **'{change} vs {year}'**
  String yearInReviewVsYear(String change, String year);

  /// Footer next to the QR code on the shared year-in-review image; the QR opens the Play Store listing.
  ///
  /// In en, this message translates to:
  /// **'Track your rides free with ThrottleIQ. Scan to get it on Google Play.'**
  String get yearInReviewGetApp;

  /// Heading on the year-in-review card for the current year, which isn't over yet.
  ///
  /// In en, this message translates to:
  /// **'My {year} so far on two wheels'**
  String yearInReviewHeadingSoFar(String year);

  /// Line under the total distance for the current year, compared with the same date a year earlier, e.g. "+23% vs this point in 2025".
  ///
  /// In en, this message translates to:
  /// **'{change} vs this point in {year}'**
  String yearInReviewVsYearSoFar(String change, String year);

  /// Banner on the Rides tab in December and January inviting the rider to open their year-in-review card.
  ///
  /// In en, this message translates to:
  /// **'Your {year} on two wheels is ready. Tap to see and share it.'**
  String yearInReviewBanner(String year);

  /// Year-in-review story cover: small line above the big year.
  ///
  /// In en, this message translates to:
  /// **'A ride recap by ThrottleIQ'**
  String get yearStoryCoverSub;

  /// Footer on every shared year-in-review story page, next to the app name.
  ///
  /// In en, this message translates to:
  /// **'Free on Google Play'**
  String get yearStoryFooter;

  /// Year-in-review story page label above the total distance.
  ///
  /// In en, this message translates to:
  /// **'Distance ridden'**
  String get yearStoryDistanceKicker;

  /// Year-in-review story: the year's distance in laps of the Earth's equator.
  ///
  /// In en, this message translates to:
  /// **'{laps}× around the Earth'**
  String yearStoryEarthLaps(String laps);

  /// Year-in-review story: the year's distance as a share of the Earth's equator.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of the way around the Earth'**
  String yearStoryEarthShare(String percent);

  /// Year-in-review story: the year's distance in Dhaka to Cox's Bazar trips (about 400 km each).
  ///
  /// In en, this message translates to:
  /// **'Dhaka to Cox\'s Bazar, {times}× over'**
  String yearStoryCoxTrips(String times);

  /// Year-in-review story page label above the number of rides.
  ///
  /// In en, this message translates to:
  /// **'Rides this year'**
  String get yearStoryRidesKicker;

  /// Year-in-review story: how many different days had a ride.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{On 1 day} other{On {days} different days}}'**
  String yearStoryActiveDays(int days);

  /// Year-in-review story: most consecutive days with a ride (always 2 or more).
  ///
  /// In en, this message translates to:
  /// **'Longest streak: {days} days in a row'**
  String yearStoryStreak(int days);

  /// Year-in-review story page label above total riding hours.
  ///
  /// In en, this message translates to:
  /// **'Hours in the saddle'**
  String get yearStoryTimeKicker;

  /// Unit after the big hours figure on the year-in-review story.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get yearStoryHoursUnit;

  /// Year-in-review story: total riding time in 24-hour days.
  ///
  /// In en, this message translates to:
  /// **'That\'s {days} days, around the clock'**
  String yearStoryTimeDays(String days);

  /// Year-in-review story: average ride duration in minutes.
  ///
  /// In en, this message translates to:
  /// **'Average ride: {minutes} min'**
  String yearStoryAvgRide(String minutes);

  /// Year-in-review story: distance in the busiest month, e.g. "420 km ridden that month".
  ///
  /// In en, this message translates to:
  /// **'{distance} ridden that month'**
  String yearStoryMonthKm(String distance);

  /// Year-in-review story page label above the weekday with the most rides.
  ///
  /// In en, this message translates to:
  /// **'Favourite day to ride'**
  String get yearStoryWeekdayKicker;

  /// Year-in-review story: share of the year's rides on the favourite weekday. First person: the page is shared by the rider.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of my rides'**
  String yearStoryWeekdayShare(String percent);

  /// Year-in-review story page label above the rider's time-of-day personality.
  ///
  /// In en, this message translates to:
  /// **'My riding clock'**
  String get yearStoryClockKicker;

  /// Year-in-review rider personality: rides mostly at dawn.
  ///
  /// In en, this message translates to:
  /// **'Early Bird'**
  String get yearStoryEarlyBird;

  /// Year-in-review rider personality: rides mostly in daytime.
  ///
  /// In en, this message translates to:
  /// **'Daylight Cruiser'**
  String get yearStoryDaylight;

  /// Year-in-review rider personality: rides mostly around sunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset Chaser'**
  String get yearStorySunset;

  /// Year-in-review rider personality: rides mostly after dark.
  ///
  /// In en, this message translates to:
  /// **'Night Owl'**
  String get yearStoryNightOwl;

  /// Under the Early Bird personality.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of my rides started at dawn'**
  String yearStoryEarlyBirdLine(String percent);

  /// Under the Daylight Cruiser personality.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of my rides were in broad daylight'**
  String yearStoryDaylightLine(String percent);

  /// Under the Sunset Chaser personality.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of my rides started around sunset'**
  String yearStorySunsetLine(String percent);

  /// Under the Night Owl personality.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of my rides started after dark'**
  String yearStoryNightOwlLine(String percent);

  /// Year-in-review story: the date of a record ride, e.g. "On 14 March".
  ///
  /// In en, this message translates to:
  /// **'On {date}'**
  String yearStoryOnDate(String date);

  /// Year-in-review story: the saved route the longest ride followed.
  ///
  /// In en, this message translates to:
  /// **'Route: {name}'**
  String yearStoryRoute(String name);

  /// Year-in-review story: the longest ride as a multiple of the average ride.
  ///
  /// In en, this message translates to:
  /// **'{times}× my average ride'**
  String yearStoryLongestVsAvg(String times);

  /// Year-in-review story page label above total elevation gain.
  ///
  /// In en, this message translates to:
  /// **'Metres climbed'**
  String get yearStoryClimbKicker;

  /// Unit after the big metres-climbed figure.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get yearStoryMetresUnit;

  /// Year-in-review story: metres climbed as multiples of Everest's height.
  ///
  /// In en, this message translates to:
  /// **'{times}× Mount Everest'**
  String yearStoryEverestTimes(String times);

  /// Year-in-review story: metres climbed as a share of Everest's height.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of Mount Everest'**
  String yearStoryEverestShare(String percent);

  /// Year-in-review story page label above the peak lean angle.
  ///
  /// In en, this message translates to:
  /// **'Deepest lean'**
  String get yearStoryLeanKicker;

  /// Year-in-review story: the lean angle is an estimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated from GPS'**
  String get yearStoryLeanNote;

  /// Year-in-review story: rides on the favourite bike out of all rides.
  ///
  /// In en, this message translates to:
  /// **'{count} of my {total} rides'**
  String yearStoryBikeShare(String count, String total);

  /// Year-in-review story page label above the distance growth on last year.
  ///
  /// In en, this message translates to:
  /// **'Levelled up'**
  String get yearStoryGrowthKicker;

  /// Under the big "+25%" on the year-in-review growth page.
  ///
  /// In en, this message translates to:
  /// **'more kilometres than {year}'**
  String yearStoryGrowthMore(String year);

  /// Under the big "+25%" for the current year, compared with the same date a year earlier.
  ///
  /// In en, this message translates to:
  /// **'more kilometres than this point in {year}'**
  String yearStoryGrowthMoreSoFar(String year);

  /// Tooltip: mute the year-in-review story's background music.
  ///
  /// In en, this message translates to:
  /// **'Mute music'**
  String get yearStoryMute;

  /// Tooltip: unmute the year-in-review story's background music.
  ///
  /// In en, this message translates to:
  /// **'Play music'**
  String get yearStoryUnmute;

  /// Tooltip: next page of the year-in-review story.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get yearStoryNext;

  /// Tooltip: previous page of the year-in-review story.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get yearStoryPrevious;

  /// Button on the last year-in-review story page: start again.
  ///
  /// In en, this message translates to:
  /// **'Replay'**
  String get yearStoryReplay;

  /// Tooltip: pick which year's story to play.
  ///
  /// In en, this message translates to:
  /// **'Choose year'**
  String get yearStoryChooseYear;

  /// Button: share the year-in-review story page on screen as an image.
  ///
  /// In en, this message translates to:
  /// **'Share this'**
  String get yearStoryShareSlide;

  /// Year-in-review story, last page label: the page that makes a video.
  ///
  /// In en, this message translates to:
  /// **'One more thing'**
  String get yearStoryVideoKicker;

  /// Year-in-review video page heading.
  ///
  /// In en, this message translates to:
  /// **'Your whole year, as one video'**
  String get yearStoryVideoTitle;

  /// Year-in-review video page: what the video is. Keep the app names (Reels, Shorts, Status) as they appear in those apps.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds with music, sized for Reels, Shorts and Status.'**
  String yearStoryVideoBody(String seconds);

  /// Button: make the year-in-review video.
  ///
  /// In en, this message translates to:
  /// **'Create video'**
  String get yearStoryVideoCreate;

  /// Progress while the year-in-review video is made.
  ///
  /// In en, this message translates to:
  /// **'Making your video… {percent}%'**
  String yearStoryVideoMaking(String percent);

  /// Under the progress: leaving the app stops the video being made.
  ///
  /// In en, this message translates to:
  /// **'Keep this screen open.'**
  String get yearStoryVideoKeepOpen;

  /// Button: share the finished year-in-review video.
  ///
  /// In en, this message translates to:
  /// **'Share video'**
  String get yearStoryVideoShare;

  /// Button: save the finished year-in-review video to the phone's photo library.
  ///
  /// In en, this message translates to:
  /// **'Save to Photos'**
  String get yearStoryVideoSave;

  /// Snackbar after the year-in-review video is saved.
  ///
  /// In en, this message translates to:
  /// **'Video saved to your photos.'**
  String get yearStoryVideoSaved;

  /// Shown when making or saving the year-in-review video fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make the video. Try again.'**
  String get yearStoryVideoFailed;

  /// Hint above the analytics charts list.
  ///
  /// In en, this message translates to:
  /// **'Tap a chart for details'**
  String get analyticsTapForDetails;

  /// Insight when the period has no data.
  ///
  /// In en, this message translates to:
  /// **'Not enough rides in this period yet.'**
  String get insightNotEnoughData;

  /// Insight: value rose vs the previous period.
  ///
  /// In en, this message translates to:
  /// **'Up {percent}% on the previous period.'**
  String insightTrendUp(String percent);

  /// Insight: value fell vs the previous period.
  ///
  /// In en, this message translates to:
  /// **'Down {percent}% on the previous period.'**
  String insightTrendDown(String percent);

  /// Insight: little change vs the previous period.
  ///
  /// In en, this message translates to:
  /// **'About the same as the previous period.'**
  String get insightTrendFlat;

  /// Insight: highest value and the date. {date} like '8 Oct'.
  ///
  /// In en, this message translates to:
  /// **'Your highest was {value} on {date}.'**
  String insightPeakValue(String value, String date);

  /// Insight: busiest start hour, e.g. '18:00'.
  ///
  /// In en, this message translates to:
  /// **'You ride most often around {hour}.'**
  String insightPeakHour(String hour);

  /// Insight: busiest weekday.
  ///
  /// In en, this message translates to:
  /// **'{day} is your busiest riding day.'**
  String insightPeakWeekday(String day);

  /// Insight: share of distance on the most-used bike.
  ///
  /// In en, this message translates to:
  /// **'{bike} covers {percent}% of your distance.'**
  String insightTopBike(String bike, String percent);

  /// Insight: current and longest riding-day streak.
  ///
  /// In en, this message translates to:
  /// **'You have ridden {current} days in a row. Your record is {longest}.'**
  String insightStreak(int current, int longest);

  /// Insight when there is no current streak.
  ///
  /// In en, this message translates to:
  /// **'Your longest run of riding days is {longest}.'**
  String insightStreakRecordOnly(int longest);

  /// Insight: longest ride. {value} like '42 km'.
  ///
  /// In en, this message translates to:
  /// **'Your longest ride was {value} on {date}.'**
  String insightLongestRide(String value, String date);

  /// Insight: rides with zero harsh events of this type.
  ///
  /// In en, this message translates to:
  /// **'{clean} of {total} rides had none.'**
  String insightCleanRides(int clean, int total);

  /// Insight: share of ride time spent stopped.
  ///
  /// In en, this message translates to:
  /// **'You spent {percent}% of your riding time stopped.'**
  String insightStoppedShare(String percent);

  /// Insight: deepest estimated lean angle and the date. {value} like '34°', {date} like '8 Oct'. The angle is estimated from GPS, not measured.
  ///
  /// In en, this message translates to:
  /// **'Your deepest lean was about {value} on {date}. Estimated from GPS, so treat it as a guide.'**
  String insightPeakLean(String value, String date);

  /// Insight: total metres climbed over the rides in range. {value} like '1240 m'.
  ///
  /// In en, this message translates to:
  /// **'You climbed {value} in total across {count, plural, =1{1 ride} other{{count} rides}}.'**
  String insightTotalClimb(String value, int count);

  /// Text in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Crop photo'**
  String get cropPhoto;

  /// Label in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// SetState in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not open that photo.'**
  String get couldNotOpenThat;

  /// Text in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Could not save the cropped photo.'**
  String get couldNotSaveCropped;

  /// Text in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Text in image_crop_screen.
  ///
  /// In en, this message translates to:
  /// **'Rotate'**
  String get rotate;

  /// SetState in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'Please describe the problem before sending.'**
  String get pleaseDescribeProblemBefore;

  /// Text in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'Could not send the report. Please try again.'**
  String get couldNotSendReport;

  /// Text in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'Describe what happened. Your UID and app version are included automatically.'**
  String get describeWhatHappenedUid;

  /// HintText in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'e.g. \"Messages wouldn\'t send — I got an error about permissions.\"'**
  String get eGMessagesWouldnt;

  /// Text in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get sending;

  /// Text in bug_report_sheet.
  ///
  /// In en, this message translates to:
  /// **'Send Report'**
  String get sendReport;

  /// Text in full_screen_route_map_screen.
  ///
  /// In en, this message translates to:
  /// **'START'**
  String get startCaps;

  /// Text in full_screen_route_map_screen.
  ///
  /// In en, this message translates to:
  /// **'FINISH'**
  String get finishCaps;

  /// Text in full_screen_route_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Waypoint #{selectedPointIndex} of {polylineCount}'**
  String waypoint(Object selectedPointIndex, Object polylineCount);

  /// Text in full_screen_route_map_screen.
  ///
  /// In en, this message translates to:
  /// **'{polylineCount} GPS points • Tap route to inspect waypoints'**
  String gpsPointsTapRoute(Object polylineCount);

  /// Text in full_screen_route_map_screen.
  ///
  /// In en, this message translates to:
  /// **'Save Route'**
  String get saveRouteTitle;

  /// Text in map_location_picker.
  ///
  /// In en, this message translates to:
  /// **'Drag map to move pin'**
  String get dragMapMovePin;

  /// Text in ride_route_map.
  ///
  /// In en, this message translates to:
  /// **'No route recorded'**
  String get noRouteRecorded;

  /// Sort chip on the All rides screen: newest first.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get sortRecent;

  /// Snackbar after importing nearby places from OpenStreetMap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Imported 1 place from OpenStreetMap} other{Imported {count} places from OpenStreetMap}}'**
  String importedPlaces(int count);

  /// Error: device has no connection.
  ///
  /// In en, this message translates to:
  /// **'You\'re offline. Check your internet connection and try again.'**
  String get errOffline;

  /// Error: a request timed out.
  ///
  /// In en, this message translates to:
  /// **'That\'s taking too long. Check your connection and try again.'**
  String get errTimeout;

  /// Error: permission denied when reading data.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to view this.'**
  String get errNoPermission;

  /// Error: the requested item does not exist.
  ///
  /// In en, this message translates to:
  /// **'That could not be found — it may have been removed.'**
  String get errNotFound;

  /// Error shown when Firestore refuses a request because the project's daily quota is used up (resets the next day). Used for any failed load or send, so it must not promise that anything was saved.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ\'s database is overloaded because too many riders are using it right now. Please try again later.'**
  String get errTooManyRequests;

  /// Strip above the bottom navigation while Firestore is over its daily quota and background sync is paused.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ\'s database is overloaded because too many riders are using it right now. Your data is safe on this phone and will upload automatically, usually within a day.'**
  String get overQuotaBar;

  /// Error: a required database index is missing or still building.
  ///
  /// In en, this message translates to:
  /// **'This isn\'t ready yet. Please try again in a few minutes.'**
  String get errNotReady;

  /// Generic error when loading data fails.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong loading this. Please try again.'**
  String get errLoadGeneric;

  /// Generic error when there is no error object at all.
  ///
  /// In en, this message translates to:
  /// **'An unknown error occurred'**
  String get errUnknown;

  /// Sign-in error: no such user.
  ///
  /// In en, this message translates to:
  /// **'No account found with this email. Please sign up first.'**
  String get authUserNotFound;

  /// Sign-in error: wrong password.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please try again.'**
  String get authWrongPassword;

  /// Sign-in error: malformed email.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get authInvalidEmail;

  /// Sign-in error: account disabled.
  ///
  /// In en, this message translates to:
  /// **'This account has been disabled.'**
  String get authUserDisabled;

  /// Sign-in error: email sign-in is turned off.
  ///
  /// In en, this message translates to:
  /// **'Sign in with email is not enabled.'**
  String get authOperationNotAllowed;

  /// Sign-in error: throttled.
  ///
  /// In en, this message translates to:
  /// **'Too many login attempts. Please try again later.'**
  String get authTooManyRequests;

  /// Sign-in error: bad credentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid email or password.'**
  String get authInvalidCredential;

  /// Sign-up error: email already registered.
  ///
  /// In en, this message translates to:
  /// **'An account with this email already exists.'**
  String get authEmailInUse;

  /// Sign-up error: weak password.
  ///
  /// In en, this message translates to:
  /// **'Password is too weak. Use at least 6 characters.'**
  String get authWeakPassword;

  /// Sign-in error: no network.
  ///
  /// In en, this message translates to:
  /// **'Network error. Check your internet connection.'**
  String get authNetworkFailed;

  /// Sign-in error: account uses another provider.
  ///
  /// In en, this message translates to:
  /// **'An account exists with this email but different sign-in method.'**
  String get authAccountExistsDifferent;

  /// Generic error containing 'network'.
  ///
  /// In en, this message translates to:
  /// **'Network connection failed. Please check your internet.'**
  String get errNetworkFailed;

  /// Generic error containing 'permission'.
  ///
  /// In en, this message translates to:
  /// **'Permission denied. Please check your account settings.'**
  String get errPermissionDenied;

  /// Last-resort generic error (never shows raw exception text).
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errGeneric;

  /// Location error: services off.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off. Enable GPS in your device settings to use this feature.'**
  String get errLocationOff;

  /// Location error: permission missing.
  ///
  /// In en, this message translates to:
  /// **'Location permission is needed for this feature. Grant it in Settings → ThrottleIQ.'**
  String get errLocationPermission;

  /// Location error: fallback.
  ///
  /// In en, this message translates to:
  /// **'Could not get your location. Check that GPS is on and try again.'**
  String get errLocationGeneric;

  /// Sign-in error with the provider message appended.
  ///
  /// In en, this message translates to:
  /// **'Authentication error: {error}'**
  String authGeneric(String error);

  /// Place category: fuel stations.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get placeCatFuel;

  /// Place category: repair garages.
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get placeCatGarage;

  /// Place category: spare-parts shops.
  ///
  /// In en, this message translates to:
  /// **'Parts'**
  String get placeCatParts;

  /// Place category: AI traffic cameras.
  ///
  /// In en, this message translates to:
  /// **'AI Camera'**
  String get placeCatAiCamera;

  /// Place category: police checkposts.
  ///
  /// In en, this message translates to:
  /// **'Police / Cop'**
  String get placeCatPolice;

  /// Place category: cafes and scenic stops.
  ///
  /// In en, this message translates to:
  /// **'Recreation'**
  String get placeCatRecreation;

  /// Record-screen greeting (lateNight, variant 1).
  ///
  /// In en, this message translates to:
  /// **'Late night runs, huh?'**
  String get greetLateNight1;

  /// Record-screen greeting (lateNight, variant 2).
  ///
  /// In en, this message translates to:
  /// **'The roads are yours at this hour.'**
  String get greetLateNight2;

  /// Record-screen greeting (lateNight, variant 3).
  ///
  /// In en, this message translates to:
  /// **'Can\'t sleep? Ride it off.'**
  String get greetLateNight3;

  /// Record-screen greeting (lateNight, variant 4). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Empty streets, {name}.'**
  String greetLateNight4(String name);

  /// Record-screen greeting (lateNight, variant 5).
  ///
  /// In en, this message translates to:
  /// **'Nobody out there but you.'**
  String get greetLateNight5;

  /// Record-screen greeting (earlyMorning, variant 1).
  ///
  /// In en, this message translates to:
  /// **'Beat the traffic.'**
  String get greetEarlyMorning1;

  /// Record-screen greeting (earlyMorning, variant 2).
  ///
  /// In en, this message translates to:
  /// **'Cold start, clear roads.'**
  String get greetEarlyMorning2;

  /// Record-screen greeting (earlyMorning, variant 3).
  ///
  /// In en, this message translates to:
  /// **'Sunrise miles hit different.'**
  String get greetEarlyMorning3;

  /// Record-screen greeting (earlyMorning, variant 4). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Up early, {name}?'**
  String greetEarlyMorning4(String name);

  /// Record-screen greeting (earlyMorning, variant 5).
  ///
  /// In en, this message translates to:
  /// **'First one out.'**
  String get greetEarlyMorning5;

  /// Record-screen greeting (morning, variant 1). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Morning, {name}.'**
  String greetMorning1(String name);

  /// Record-screen greeting (morning, variant 2).
  ///
  /// In en, this message translates to:
  /// **'Ready when you are.'**
  String get greetMorning2;

  /// Record-screen greeting (morning, variant 3).
  ///
  /// In en, this message translates to:
  /// **'Coffee first, then corners.'**
  String get greetMorning3;

  /// Record-screen greeting (morning, variant 4).
  ///
  /// In en, this message translates to:
  /// **'Fresh tank, fresh day.'**
  String get greetMorning4;

  /// Record-screen greeting (morning, variant 5). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Where to, {name}?'**
  String greetMorning5(String name);

  /// Record-screen greeting (afternoon, variant 1). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Afternoon, {name}.'**
  String greetAfternoon1(String name);

  /// Record-screen greeting (afternoon, variant 2).
  ///
  /// In en, this message translates to:
  /// **'Good day for it.'**
  String get greetAfternoon2;

  /// Record-screen greeting (afternoon, variant 3).
  ///
  /// In en, this message translates to:
  /// **'Sun\'s out. So are the roads.'**
  String get greetAfternoon3;

  /// Record-screen greeting (afternoon, variant 4). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Long way home, {name}?'**
  String greetAfternoon4(String name);

  /// Record-screen greeting (afternoon, variant 5).
  ///
  /// In en, this message translates to:
  /// **'Perfect time to slip away.'**
  String get greetAfternoon5;

  /// Record-screen greeting (evening, variant 1). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Evening, {name}.'**
  String greetEvening1(String name);

  /// Record-screen greeting (evening, variant 2).
  ///
  /// In en, this message translates to:
  /// **'Golden hour. Go.'**
  String get greetEvening2;

  /// Record-screen greeting (evening, variant 3). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Sunset run, {name}?'**
  String greetEvening3(String name);

  /// Record-screen greeting (evening, variant 4).
  ///
  /// In en, this message translates to:
  /// **'Clock out. Gear up.'**
  String get greetEvening4;

  /// Record-screen greeting (evening, variant 5).
  ///
  /// In en, this message translates to:
  /// **'Best light of the day.'**
  String get greetEvening5;

  /// Record-screen greeting (night, variant 1).
  ///
  /// In en, this message translates to:
  /// **'Night rider.'**
  String get greetNight1;

  /// Record-screen greeting (night, variant 2).
  ///
  /// In en, this message translates to:
  /// **'One more before bed?'**
  String get greetNight2;

  /// Record-screen greeting (night, variant 3). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Quiet roads, {name}.'**
  String greetNight3(String name);

  /// Record-screen greeting (night, variant 4).
  ///
  /// In en, this message translates to:
  /// **'Cool air, empty lanes.'**
  String get greetNight4;

  /// Record-screen greeting (night, variant 5). {name} is the rider's first name.
  ///
  /// In en, this message translates to:
  /// **'Headlights on, {name}.'**
  String greetNight5(String name);

  /// Stand-in for the rider's name in a greeting when they have none set. Lower-case; used mid-sentence.
  ///
  /// In en, this message translates to:
  /// **'rider'**
  String get greetingNameFallback;

  /// Record-screen tagline, line 1, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Your ride,'**
  String get quote0Setup;

  /// Record-screen tagline, line 1, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'smarter.'**
  String get quote0Payoff;

  /// Record-screen tagline, line 2, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Two wheels,'**
  String get quote1Setup;

  /// Record-screen tagline, line 2, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'one heartbeat.'**
  String get quote1Payoff;

  /// Record-screen tagline, line 3, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Every ride,'**
  String get quote2Setup;

  /// Record-screen tagline, line 3, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'a story worth logging.'**
  String get quote2Payoff;

  /// Record-screen tagline, line 4, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Trust the throttle,'**
  String get quote3Setup;

  /// Record-screen tagline, line 4, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'respect the road.'**
  String get quote3Payoff;

  /// Record-screen tagline, line 5, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'The road ahead'**
  String get quote4Setup;

  /// Record-screen tagline, line 5, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'is the only plan you need.'**
  String get quote4Payoff;

  /// Record-screen tagline, line 6, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Ride the wind,'**
  String get quote5Setup;

  /// Record-screen tagline, line 6, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'own the road.'**
  String get quote5Payoff;

  /// Record-screen tagline, line 7, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Smooth is fast.'**
  String get quote6Setup;

  /// Record-screen tagline, line 7, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Fast is smooth.'**
  String get quote6Payoff;

  /// Record-screen tagline, line 8, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Some roads'**
  String get quote7Setup;

  /// Record-screen tagline, line 8, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'you don\'t forget.'**
  String get quote7Payoff;

  /// Record-screen tagline, line 9, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Chase the horizon,'**
  String get quote8Setup;

  /// Record-screen tagline, line 9, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'not the redline.'**
  String get quote8Payoff;

  /// Record-screen tagline, line 10, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Miles make'**
  String get quote9Setup;

  /// Record-screen tagline, line 10, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'the machine yours.'**
  String get quote9Payoff;

  /// Record-screen tagline, line 11, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Every gear change'**
  String get quote10Setup;

  /// Record-screen tagline, line 11, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'is a decision.'**
  String get quote10Payoff;

  /// Record-screen tagline, line 12, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Ride far.'**
  String get quote11Setup;

  /// Record-screen tagline, line 12, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Ride smart.'**
  String get quote11Payoff;

  /// Record-screen tagline, line 13, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'The best rides'**
  String get quote12Setup;

  /// Record-screen tagline, line 13, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'start with no plan.'**
  String get quote12Payoff;

  /// Record-screen tagline, line 14, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Two wheels,'**
  String get quote13Setup;

  /// Record-screen tagline, line 14, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'infinite roads.'**
  String get quote13Payoff;

  /// Record-screen tagline, line 15, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Momentum is'**
  String get quote14Setup;

  /// Record-screen tagline, line 15, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'a kind of freedom.'**
  String get quote14Payoff;

  /// Record-screen tagline, line 16, setup half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'Read the road'**
  String get quote15Setup;

  /// Record-screen tagline, line 16, payoff half (joined with a space).
  ///
  /// In en, this message translates to:
  /// **'before it reads you.'**
  String get quote15Payoff;

  /// Shown on a place row that has neither Google nor ThrottleIQ ratings.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get noRatingsYet;

  /// Status pill on a maintenance check that is past its interval.
  ///
  /// In en, this message translates to:
  /// **'Overdue'**
  String get statusOverdue;

  /// Status pill on a maintenance check that is comfortably within its interval.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get statusOk;

  /// Badge on a ride in history that recorded a possible crash.
  ///
  /// In en, this message translates to:
  /// **'Suspected crash'**
  String get crashSuspectedBadge;

  /// Riding-score pill on a ride row; {score} is 0-100.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String scoreValue(int score);

  /// EditorialPill in garage_screen.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get activePill;

  /// EditorialLabel in ride_share_screen.
  ///
  /// In en, this message translates to:
  /// **'Caption'**
  String get captionLabel;

  /// EditorialLabel in shared_ride_detail_screen.
  ///
  /// In en, this message translates to:
  /// **'Comments'**
  String get commentsLabel;

  /// EditorialLabel in social_screen.
  ///
  /// In en, this message translates to:
  /// **'Riders'**
  String get ridersLabel;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'New Rider'**
  String get rankNewRider;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Weekend Rider'**
  String get rankWeekendRider;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Steady Cruiser'**
  String get rankSteadyCruiser;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Road Regular'**
  String get rankRoadRegular;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Seasoned Rider'**
  String get rankSeasonedRider;

  /// Text in stats_screen.
  ///
  /// In en, this message translates to:
  /// **'Road Master'**
  String get rankRoadMaster;

  /// EditorialLabel in badge_grid.
  ///
  /// In en, this message translates to:
  /// **'Tiers'**
  String get tiersLabel;

  /// Rider rank name (level 6 of 7).
  ///
  /// In en, this message translates to:
  /// **'Veteran'**
  String get rankVeteran;

  /// Badge family name (first).
  ///
  /// In en, this message translates to:
  /// **'First ride'**
  String get badgeFamFirstName;

  /// What the first badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Where every rider starts — your first recorded ride.'**
  String get badgeFamFirstAbout;

  /// How to earn a first badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Record your first ride.'**
  String get badgeFamFirstReq;

  /// Badge rung name (first_ride).
  ///
  /// In en, this message translates to:
  /// **'First ride'**
  String get badgeRungFirstRide;

  /// Badge family name (rides).
  ///
  /// In en, this message translates to:
  /// **'Rides'**
  String get badgeFamRidesName;

  /// What the rides badge family measures.
  ///
  /// In en, this message translates to:
  /// **'How many rides you have recorded, all time.'**
  String get badgeFamRidesAbout;

  /// How to earn a rides badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Record {n} rides.'**
  String badgeFamRidesReq(String n);

  /// Badge rung name (rides_10).
  ///
  /// In en, this message translates to:
  /// **'10 rides'**
  String get badgeRungRides10;

  /// Badge rung name (rides_25).
  ///
  /// In en, this message translates to:
  /// **'25 rides'**
  String get badgeRungRides25;

  /// Badge rung name (rides_50).
  ///
  /// In en, this message translates to:
  /// **'50 rides'**
  String get badgeRungRides50;

  /// Badge rung name (rides_100).
  ///
  /// In en, this message translates to:
  /// **'100 rides'**
  String get badgeRungRides100;

  /// Badge rung name (rides_250).
  ///
  /// In en, this message translates to:
  /// **'250 rides'**
  String get badgeRungRides250;

  /// Badge family name (distance).
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get badgeFamDistanceName;

  /// What the distance badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Total distance covered across every ride you have recorded.'**
  String get badgeFamDistanceAbout;

  /// How to earn a distance badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Ride {n} km in total.'**
  String badgeFamDistanceReq(String n);

  /// Badge rung name (km_100).
  ///
  /// In en, this message translates to:
  /// **'100 km'**
  String get badgeRungKm100;

  /// Badge rung name (km_500).
  ///
  /// In en, this message translates to:
  /// **'500 km'**
  String get badgeRungKm500;

  /// Badge rung name (km_1000).
  ///
  /// In en, this message translates to:
  /// **'1,000 km'**
  String get badgeRungKm1000;

  /// Badge rung name (km_2500).
  ///
  /// In en, this message translates to:
  /// **'2,500 km'**
  String get badgeRungKm2500;

  /// Badge rung name (km_5000).
  ///
  /// In en, this message translates to:
  /// **'5,000 km'**
  String get badgeRungKm5000;

  /// Badge family name (long_ride).
  ///
  /// In en, this message translates to:
  /// **'Longest ride'**
  String get badgeFamLongRideName;

  /// What the long_ride badge family measures.
  ///
  /// In en, this message translates to:
  /// **'The distance of your single longest recorded ride.'**
  String get badgeFamLongRideAbout;

  /// How to earn a long_ride badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Cover {n} km in one ride.'**
  String badgeFamLongRideReq(String n);

  /// Badge rung name (long_ride_50).
  ///
  /// In en, this message translates to:
  /// **'Day tripper'**
  String get badgeRungLongRide50;

  /// Badge rung name (long_ride_100).
  ///
  /// In en, this message translates to:
  /// **'Century'**
  String get badgeRungLongRide100;

  /// Badge rung name (long_ride_200).
  ///
  /// In en, this message translates to:
  /// **'Long hauler'**
  String get badgeRungLongRide200;

  /// Badge rung name (long_ride_400).
  ///
  /// In en, this message translates to:
  /// **'Tourer'**
  String get badgeRungLongRide400;

  /// Badge rung name (long_ride_800).
  ///
  /// In en, this message translates to:
  /// **'Iron rider'**
  String get badgeRungLongRide800;

  /// Badge family name (saddle_time).
  ///
  /// In en, this message translates to:
  /// **'Saddle time'**
  String get badgeFamSaddleTimeName;

  /// What the saddle_time badge family measures.
  ///
  /// In en, this message translates to:
  /// **'The duration of your single longest recorded ride.'**
  String get badgeFamSaddleTimeAbout;

  /// How to earn a saddle_time badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Ride for {n} hours without ending the recording.'**
  String badgeFamSaddleTimeReq(String n);

  /// Badge rung name (saddle_1h).
  ///
  /// In en, this message translates to:
  /// **'One hour'**
  String get badgeRungSaddle1h;

  /// Badge rung name (saddle_2h).
  ///
  /// In en, this message translates to:
  /// **'Two hours'**
  String get badgeRungSaddle2h;

  /// Badge rung name (saddle_4h).
  ///
  /// In en, this message translates to:
  /// **'Four hours'**
  String get badgeRungSaddle4h;

  /// Badge rung name (saddle_8h).
  ///
  /// In en, this message translates to:
  /// **'Eight hours'**
  String get badgeRungSaddle8h;

  /// Badge family name (night).
  ///
  /// In en, this message translates to:
  /// **'Night rider'**
  String get badgeFamNightName;

  /// What the night badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Rides that set off after 9 pm or before 4 am.'**
  String get badgeFamNightAbout;

  /// How to earn a night badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Start {n} rides between 9 pm and 4 am.'**
  String badgeFamNightReq(String n);

  /// Badge rung name (night_1).
  ///
  /// In en, this message translates to:
  /// **'After dark'**
  String get badgeRungNight1;

  /// Badge rung name (night_5).
  ///
  /// In en, this message translates to:
  /// **'Night owl'**
  String get badgeRungNight5;

  /// Badge rung name (night_25).
  ///
  /// In en, this message translates to:
  /// **'Moonlighter'**
  String get badgeRungNight25;

  /// Badge rung name (night_50).
  ///
  /// In en, this message translates to:
  /// **'Nocturnal'**
  String get badgeRungNight50;

  /// Badge family name (early).
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get badgeFamEarlyName;

  /// What the early badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Rides that set off between 4 am and 7 am.'**
  String get badgeFamEarlyAbout;

  /// How to earn a early badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Start {n} rides between 4 am and 7 am.'**
  String badgeFamEarlyReq(String n);

  /// Badge rung name (early_1).
  ///
  /// In en, this message translates to:
  /// **'Sunrise run'**
  String get badgeRungEarly1;

  /// Badge rung name (early_5).
  ///
  /// In en, this message translates to:
  /// **'Early bird'**
  String get badgeRungEarly5;

  /// Badge rung name (early_25).
  ///
  /// In en, this message translates to:
  /// **'Dawn patrol'**
  String get badgeRungEarly25;

  /// Badge family name (streak).
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get badgeFamStreakName;

  /// What the streak badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Your longest run of consecutive days with a recorded ride.'**
  String get badgeFamStreakAbout;

  /// How to earn a streak badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Ride on {n} days in a row.'**
  String badgeFamStreakReq(String n);

  /// Badge rung name (streak_3).
  ///
  /// In en, this message translates to:
  /// **'3-day streak'**
  String get badgeRungStreak3;

  /// Badge rung name (streak_7).
  ///
  /// In en, this message translates to:
  /// **'7-day streak'**
  String get badgeRungStreak7;

  /// Badge rung name (streak_14).
  ///
  /// In en, this message translates to:
  /// **'14-day streak'**
  String get badgeRungStreak14;

  /// Badge rung name (streak_30).
  ///
  /// In en, this message translates to:
  /// **'30-day streak'**
  String get badgeRungStreak30;

  /// Badge family name (smooth).
  ///
  /// In en, this message translates to:
  /// **'Smoothness'**
  String get badgeFamSmoothName;

  /// What the smooth badge family measures.
  ///
  /// In en, this message translates to:
  /// **'Your average riding score — fewer hard brakes, rapid accelerations and jerky inputs score higher.'**
  String get badgeFamSmoothAbout;

  /// How to earn a smooth badge rung; {n} is the threshold.
  ///
  /// In en, this message translates to:
  /// **'Average {n} points across at least 5 rides.'**
  String badgeFamSmoothReq(String n);

  /// Badge rung name (smooth_80).
  ///
  /// In en, this message translates to:
  /// **'Steady hands'**
  String get badgeRungSmooth80;

  /// Badge rung name (smooth_operator).
  ///
  /// In en, this message translates to:
  /// **'Smooth operator'**
  String get badgeRungSmoothOperator;

  /// Badge rung name (smooth_95).
  ///
  /// In en, this message translates to:
  /// **'Silk'**
  String get badgeRungSmooth95;

  /// Badge rung name (smooth_98).
  ///
  /// In en, this message translates to:
  /// **'Effortless'**
  String get badgeRungSmooth98;

  /// Unit word after a badge figure (rides).
  ///
  /// In en, this message translates to:
  /// **'rides'**
  String get badgeUnitRides;

  /// Unit word after a badge figure (km).
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get badgeUnitKm;

  /// Unit word after a badge figure (h).
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get badgeUnitHours;

  /// Unit word after a badge figure (days).
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get badgeUnitDays;

  /// Unit word after a badge figure (pts).
  ///
  /// In en, this message translates to:
  /// **'pts'**
  String get badgeUnitPts;

  /// Badge tier name (bronze).
  ///
  /// In en, this message translates to:
  /// **'Bronze'**
  String get badgeTierBronze;

  /// Badge tier name (silver).
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get badgeTierSilver;

  /// Badge tier name (gold).
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get badgeTierGold;

  /// Badge tier name (platinum).
  ///
  /// In en, this message translates to:
  /// **'Platinum'**
  String get badgeTierPlatinum;

  /// Badge tier name (diamond).
  ///
  /// In en, this message translates to:
  /// **'Diamond'**
  String get badgeTierDiamond;

  /// Navigation banner: start of the route.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get turnStart;

  /// Navigation banner: slight left turn.
  ///
  /// In en, this message translates to:
  /// **'Slight left'**
  String get turnSlightLeft;

  /// Navigation banner: left turn.
  ///
  /// In en, this message translates to:
  /// **'Turn left'**
  String get turnLeft;

  /// Navigation banner: sharp left turn.
  ///
  /// In en, this message translates to:
  /// **'Sharp left'**
  String get turnSharpLeft;

  /// Navigation banner: slight right turn.
  ///
  /// In en, this message translates to:
  /// **'Slight right'**
  String get turnSlightRight;

  /// Navigation banner: right turn.
  ///
  /// In en, this message translates to:
  /// **'Turn right'**
  String get turnRight;

  /// Navigation banner: sharp right turn.
  ///
  /// In en, this message translates to:
  /// **'Sharp right'**
  String get turnSharpRight;

  /// Navigation banner: U-turn.
  ///
  /// In en, this message translates to:
  /// **'Make a U-turn'**
  String get turnUTurn;

  /// Navigation banner: keep going straight.
  ///
  /// In en, this message translates to:
  /// **'Continue straight'**
  String get turnStraight;

  /// Navigation banner: destination reached.
  ///
  /// In en, this message translates to:
  /// **'You have arrived'**
  String get turnArrive;

  /// Compass direction, lower-case for use mid-sentence.
  ///
  /// In en, this message translates to:
  /// **'north'**
  String get compassNorth;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'north-east'**
  String get compassNorthEast;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'east'**
  String get compassEast;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'south-east'**
  String get compassSouthEast;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'south'**
  String get compassSouth;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'south-west'**
  String get compassSouthWest;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'west'**
  String get compassWest;

  /// Compass direction.
  ///
  /// In en, this message translates to:
  /// **'north-west'**
  String get compassNorthWest;

  /// Navigation banner at the start: {direction} is a compass word.
  ///
  /// In en, this message translates to:
  /// **'Head {direction}'**
  String turnHead(String direction);

  /// Android notification channel name (crash alerts).
  ///
  /// In en, this message translates to:
  /// **'Crash alerts'**
  String get notifChannelCrash;

  /// Android channel description (crash alerts).
  ///
  /// In en, this message translates to:
  /// **'Shown when ThrottleIQ thinks you may have crashed. Do not disable.'**
  String get notifChannelCrashDesc;

  /// Android notification channel name (ride confirmations).
  ///
  /// In en, this message translates to:
  /// **'Ride confirmations'**
  String get notifChannelRides;

  /// Android channel description (ride confirmations).
  ///
  /// In en, this message translates to:
  /// **'Asks which bike an automatically-detected ride was on.'**
  String get notifChannelRidesDesc;

  /// Android notification channel name (digest).
  ///
  /// In en, this message translates to:
  /// **'Weekly digest'**
  String get notifChannelDigest;

  /// Android channel description (digest).
  ///
  /// In en, this message translates to:
  /// **'Your weekly riding summary.'**
  String get notifChannelDigestDesc;

  /// Crash-alert notification title.
  ///
  /// In en, this message translates to:
  /// **'Crash detected'**
  String get notifCrashTitle;

  /// Crash-alert notification body; {seconds} is the countdown.
  ///
  /// In en, this message translates to:
  /// **'Tap \"I\'m OK\" within {seconds}s if you\'re fine. ThrottleIQ does not contact anyone for you.'**
  String notifCrashBody(int seconds);

  /// Action button on the crash alert.
  ///
  /// In en, this message translates to:
  /// **'I\'m OK'**
  String get notifImOk;

  /// Notification title after an auto-detected ride ends.
  ///
  /// In en, this message translates to:
  /// **'Ride detected — {km} {unit}'**
  String notifRideDetectedTitle(String km, String unit);

  /// Notification body asking to confirm which bike.
  ///
  /// In en, this message translates to:
  /// **'We logged this to {bike}. Tap to confirm or change.'**
  String notifRideDetectedBody(String bike);

  /// Notification when the phone stopped the ride's foreground service mid-ride.
  ///
  /// In en, this message translates to:
  /// **'Recording stopped'**
  String get notifRecordingStoppedTitle;

  /// Body of the recording-stopped notification; tapping opens the app on the paused ride.
  ///
  /// In en, this message translates to:
  /// **'Your phone stopped ThrottleIQ mid-ride. Tap to resume your ride.'**
  String get notifRecordingStoppedBody;

  /// Notification title when a recording ride's bike has not moved for 5 minutes (rider probably forgot to end it).
  ///
  /// In en, this message translates to:
  /// **'Still riding?'**
  String get notifForgottenRideTitle;

  /// Body of the forgotten-ride notification. {time} is a clock time like 4:12 PM.
  ///
  /// In en, this message translates to:
  /// **'Your bike hasn\'t moved since {time}. Open ThrottleIQ to end the ride there.'**
  String notifForgottenRideBody(String time);

  /// Body of the recording-stopped notification when the background takeover gave up after the bike sat still; the ride waits for restore.
  ///
  /// In en, this message translates to:
  /// **'Your ride has not moved for a while, so recording paused. Open ThrottleIQ to finish.'**
  String get notifRecordingIdleBody;

  /// Action button on the ride-detected notification.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get notifConfirm;

  /// Day-end summary notification title.
  ///
  /// In en, this message translates to:
  /// **'Today on the road'**
  String get notifDigestTitle;

  /// Body of the scheduled day-end trigger notification.
  ///
  /// In en, this message translates to:
  /// **'Tap to see your day.'**
  String get notifDigestTap;

  /// Day-end summary: number of rides and distance.
  ///
  /// In en, this message translates to:
  /// **'{rides, plural, =1{1 ride} other{{rides} rides}}, {km} {unit}'**
  String notifDigestSummary(int rides, String km, String unit);

  /// Appended to the day-end summary when detected rides lack a confirmed bike.
  ///
  /// In en, this message translates to:
  /// **' · {count, plural, =1{1 needs a bike confirmed} other{{count} need a bike confirmed}}'**
  String notifDigestUnconfirmed(int count);

  /// Settings switch: turns Firebase Analytics on or off.
  ///
  /// In en, this message translates to:
  /// **'Share anonymous usage statistics'**
  String get shareUsageStats;

  /// Explains exactly what the usage-statistics switch shares.
  ///
  /// In en, this message translates to:
  /// **'Which screens are used and a few key steps, like starting a ride. Never your location, rides, messages or name — and no advertising.'**
  String get shareUsageStatsDesc;

  /// Button on the SafeQR screen: opens the system print dialog with a sticker-sized QR.
  ///
  /// In en, this message translates to:
  /// **'Print sticker'**
  String get safeQrPrintAction;

  /// Heading printed on the SafeQR sticker.
  ///
  /// In en, this message translates to:
  /// **'EMERGENCY MEDICAL INFO'**
  String get safeQrStickerTitle;

  /// Caption printed on the SafeQR sticker.
  ///
  /// In en, this message translates to:
  /// **'Scan with any phone camera. Works offline.'**
  String get safeQrStickerCaption;

  /// Shown if printing the SafeQR sticker fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the print dialog.'**
  String get safeQrPrintFailed;

  /// Feed sort chip: most upvoted first.
  ///
  /// In en, this message translates to:
  /// **'Hot'**
  String get feedSortHot;

  /// Join-by-code failure: no ride has this code.
  ///
  /// In en, this message translates to:
  /// **'That code doesn\'t match a ride.'**
  String get joinRideBadCode;

  /// Join-by-code failure: the group ride is over.
  ///
  /// In en, this message translates to:
  /// **'This ride has already ended.'**
  String get joinRideAlreadyEnded;

  /// Join-by-code failure: the group ride has no space left.
  ///
  /// In en, this message translates to:
  /// **'This ride is full.'**
  String get joinRideFull;

  /// Join-by-code failure: the creator kicked this rider, so the code no longer lets them back in.
  ///
  /// In en, this message translates to:
  /// **'The ride\'s creator removed you from this ride.'**
  String get joinRideRemoved;

  /// Friend picker refusing one rider too many.
  ///
  /// In en, this message translates to:
  /// **'You can only ride with {max} friends at once.'**
  String groupRideTooManyFriends(Object max);

  /// Friend picker: nothing selected yet, and the minimum is one.
  ///
  /// In en, this message translates to:
  /// **'Pick at least 1 rider to ride with.'**
  String get groupRidePickAtLeastOne;

  /// Friend picker: used only if the minimum is ever raised above one.
  ///
  /// In en, this message translates to:
  /// **'Pick at least {min} riders — {short} more to go.'**
  String groupRidePickAtLeastMany(Object min, Object short);

  /// Shown when a chosen @username breaks the format rule.
  ///
  /// In en, this message translates to:
  /// **'Usernames must be 3-20 characters: letters, numbers or underscore.'**
  String get usernameRuleError;

  /// Pill on the ride cockpit's top bar, shown while the rider is on a live group ride; opens the group map with push-to-talk.
  ///
  /// In en, this message translates to:
  /// **'Group talk'**
  String get groupRideTalkButton;

  /// Banner on the Record screen when the rider belongs to a live group ride.
  ///
  /// In en, this message translates to:
  /// **'You\'re on a live group ride'**
  String get groupRideLiveBannerTitle;

  /// Button on the live group ride banner that opens the group map with push-to-talk.
  ///
  /// In en, this message translates to:
  /// **'Open push-to-talk'**
  String get groupRideLiveBannerAction;

  /// Group map action that returns to the ride cockpit (speed, distance) while recording.
  ///
  /// In en, this message translates to:
  /// **'Ride stats'**
  String get groupRideRideStats;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Maintenance settings'**
  String get maintSettingsTitle;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Customize checks'**
  String get maintCustomizeChecks;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Choose what to track and how often'**
  String get maintCustomizeChecksSubtitle;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Sync odometer'**
  String get maintSyncOdometer;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Match the app to your bike\'s real reading'**
  String get maintSyncOdometerSubtitle;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Mark several items as serviced at once'**
  String get maintResetLogSubtitle;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Distance units'**
  String get maintDistanceUnits;

  /// Maintenance settings: row that changes the currency amounts are shown in.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currencyTitle;

  /// Under currencyTitle: changing it relabels amounts already logged, it does not convert them.
  ///
  /// In en, this message translates to:
  /// **'Changes the symbol only. Amounts are not converted.'**
  String get currencyHint;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Running costs'**
  String get maintRunningCosts;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Set fuel price, mileage and service costs to see what each ride costs'**
  String get maintRunningCostsEmpty;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'≈ {cost} per {unit}'**
  String maintCostPerUnit(String cost, String unit);

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Price per litre'**
  String get maintFuelPricePerLitre;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Price per gallon'**
  String get maintFuelPricePerGallon;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Average mileage'**
  String get maintAverageMileage;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Service costs'**
  String get maintServiceCosts;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Tap an item to set its typical cost. Once you log services with a cost, their average is used instead.'**
  String get maintServiceCostsHint;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Typical cost per service'**
  String get maintTypicalCost;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Used to estimate ride cost until you log actual costs.'**
  String get maintTypicalCostHelper;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'avg {cost} logged'**
  String maintCostFromHistory(String cost);

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'typical {cost}'**
  String maintCostFromTypical(String cost);

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Cost not set'**
  String get maintCostNotSet;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Ride cost'**
  String get rideCostTitle;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Add your fuel price, mileage and service costs to see what this ride cost you.'**
  String get rideCostHint;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get rideCostSetUp;

  /// Maintenance settings / running cost (ride cost) feature.
  ///
  /// In en, this message translates to:
  /// **'Estimate · {distance} km at {perKm}/km'**
  String rideCostEstimateNote(String distance, String perKm);

  /// rideCostEstimateNote for a rider on miles. {rate} is a formatted amount per mile, like '4.99/mi' with its currency symbol.
  ///
  /// In en, this message translates to:
  /// **'Estimate · {distance} mi at {rate}'**
  String rideCostEstimateNoteMi(String distance, String rate);

  /// Maintenance settings / running cost (ride cost) feature. Under a ride's cost: how much more or less fuel this ride burned than the bike's average km/L, from its stopped time and speed. change is like +18% or −12%.
  ///
  /// In en, this message translates to:
  /// **'Fuel {change} vs your usual riding (this ride\'s traffic & speed)'**
  String rideCostFuelAdjusted(String change);

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get partOrderButton;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Order {part}'**
  String partOrderTitle(String part);

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'This feature is being tested. No real order is placed and nothing is charged.'**
  String get partOrderTestingNotice;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get partOrderCod;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Your name'**
  String get partOrderName;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get partOrderPhone;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get partOrderAddress;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get partOrderQuantity;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Required'**
  String get partOrderRequired;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Place demo order'**
  String get partOrderPlace;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'Demo order recorded'**
  String get partOrderPlacedTitle;

  /// Maintenance part ordering (demo, cash on delivery).
  ///
  /// In en, this message translates to:
  /// **'This feature is being tested. No order was placed and nothing was charged.'**
  String get partOrderPlacedBody;

  /// All People screen empty state.
  ///
  /// In en, this message translates to:
  /// **'No other riders to show yet.'**
  String get noOtherRidersYet;

  /// Button that fetches the next page of a list.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get loadMore;

  /// Chat room: fetch earlier messages.
  ///
  /// In en, this message translates to:
  /// **'Load older messages'**
  String get loadOlderMessages;

  /// Appended to the day-end summary notification: total ride time today, jam stops included.
  ///
  /// In en, this message translates to:
  /// **' · {minutes} min riding'**
  String notifDigestRideTime(int minutes);

  /// Appended to the day-end summary notification: how many of today's rides were caught by auto-tracking because the rider didn't record them.
  ///
  /// In en, this message translates to:
  /// **' · {count, plural, =1{1 you didn\'t record} other{{count} you didn\'t record}}'**
  String notifDigestNotRecorded(int count);

  /// Auto-tracking settings tile: label of today's ride summary row.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get autoSummaryTodayTitle;

  /// Auto-tracking daily summary: number of rides that day (recorded plus not recorded; traffic-stop fragments merged).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No rides yet} =1{1 ride} other{{count} rides}}'**
  String autoSummaryRides(int count);

  /// Auto-tracking daily summary: distance, total ride time and the part of it spent stopped in traffic.
  ///
  /// In en, this message translates to:
  /// **'{km} {unit} · {minutes} min riding · {jamMinutes} min stopped in traffic'**
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit);

  /// Auto-tracking daily summary: how many of the day's rides were detected in the background rather than recorded by the rider.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Includes 1 ride you didn\'t record} other{Includes {count} rides you didn\'t record}}'**
  String autoSummaryNotRecorded(int count);

  /// Settings row under the auto-tracking switch; opens the Rides list, where detected rides now appear (#261).
  ///
  /// In en, this message translates to:
  /// **'Detected rides are in your Rides list'**
  String get autoTrackingSeeRides;

  /// Small mark on the ride detail screen for a ride auto-tracking detected rather than the rider recording it.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected'**
  String get autoDetectedBadge;

  /// Tooltip and screen-reader label of the Auto-detected mark; tapping opens the bug report sheet for this ride.
  ///
  /// In en, this message translates to:
  /// **'Auto-detected ride. Tap to report a problem with it.'**
  String get autoDetectedReportHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Hard braking {rate}/100 km · −{pct}%'**
  String adaptHardBraking(String rate, int pct);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Dusty or wet roads · −{pct}%'**
  String adaptSevereRoads(int pct);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Stop-and-go {share}% · −{pct}%'**
  String adaptStopAndGo(int share, int pct);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Adapted to your riding: every {km}'**
  String adaptedTo(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Add your own check'**
  String get addCustomCheck;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Advance warning'**
  String get advanceWarning;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'When \"due soon\" starts. Leave blank for the default.'**
  String get advanceWarningHelper;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'All good, nothing due'**
  String get allGoodNothingDue;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'All good until ~{date}'**
  String allGoodUntil(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'at {km}'**
  String atOdometer(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Brake service'**
  String get bundleBrakeService;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Chain care'**
  String get bundleChainCare;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'General servicing'**
  String get bundleGeneralService;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Oil change'**
  String get bundleOilChange;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Not tracked. Turn it on in Customize checks to get reminders.'**
  String get checkNotTracked;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Coming up · next {days} days'**
  String comingUpNextDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'per {unit}, all in'**
  String costPerUnitLabel(String unit);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'First {first} → latest {latest} · average {avg}'**
  String costTrend(String first, String latest, String avg);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Counting from: '**
  String get countingFromBaseline;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Check name'**
  String get customCheckName;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Your own checks'**
  String get customChecksSection;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days} d'**
  String daysShort(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get daysUnit;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This deletes the logged item here and in the cloud.} other{This deletes all {count} items logged in this visit, here and in the cloud.}}'**
  String deleteVisitBody(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Delete visit?'**
  String get deleteVisitTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Done it'**
  String get doneIt;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'in ~{days} days'**
  String dueInDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'overdue'**
  String get dueOverdue;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'due today'**
  String get dueToday;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'tomorrow'**
  String get dueTomorrow;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Edit interval'**
  String get editInterval;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Edit visit'**
  String get editVisitTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'every {days} days'**
  String everyNDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create the service record. Try again.'**
  String get exportFailed;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Log a service first. There\'s nothing to export yet.'**
  String get exportNothingYet;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Export service record'**
  String get exportServiceRecord;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'A PDF of every visit and receipt, for a buyer or your mechanic'**
  String get exportServiceRecordSubtitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Free service #{n}'**
  String freeServiceN(int n);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 free service under warranty:} other{{count} free services under warranty:}}'**
  String freeServicesSummary(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get fromGallery;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'All good · {count}'**
  String groupAllGood(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Coming up · {count}'**
  String groupComingUp(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Needs attention · {count}'**
  String groupNeedsAttention(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Check these · {count}'**
  String groupUnknown(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Or every (days)'**
  String get intervalDaysLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Enter a distance, a number of days, or both'**
  String get intervalNeedKmOrDays;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Interval'**
  String get intervalSection;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'From your bike\'s schedule'**
  String get intervalSourceTemplate;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Set by you'**
  String get intervalSourceUser;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Due at whichever comes first.'**
  String get intervalWhicheverFirst;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get itemHistory;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Last: {details}'**
  String lastServiceLine(String details);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Last done: '**
  String get lastServicedLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'by {date}'**
  String limitsByDate(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} or {date}, whichever first'**
  String limitsKmOrDate(String km, String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Log it now'**
  String get logItNow;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Log a visit'**
  String get logVisitTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Shorten intervals for stop-and-go traffic, hard braking and rough roads'**
  String get maintAdaptSubtitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Adapt to my riding'**
  String get maintAdaptTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{item} due soon'**
  String maintAlertDueSoon(String item);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{item} is overdue'**
  String maintAlertOverdue(String item);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Due today'**
  String get maintDueToday;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left} other{{days} days left}}'**
  String maintLeftDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} left'**
  String maintLeftKm(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} or {days} days left, whichever comes first'**
  String maintLeftKmOrDays(String km, int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Was due yesterday} other{Was due {days} days ago}}'**
  String maintOverDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Over by {km}'**
  String maintOverKm(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Notify me when something is due, and before papers expire'**
  String get maintRemindersSubtitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Maintenance reminders'**
  String get maintRemindersTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Not set up. Tap to choose your bike\'s schedule'**
  String get maintScheduleNotSet;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Schedule & riding conditions'**
  String get maintScheduleTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Not known yet. Set when it was last done'**
  String get maintUnknownStatus;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Fixed'**
  String get markFixed;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Running costs'**
  String get moneyTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Next: {item} · {when}'**
  String nextDueLine(String item, String when);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Next up: {item}'**
  String nextUpIs(String item);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get notSure;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get notifChannelMaintenance;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Service reminders and paperwork expiry'**
  String get notifChannelMaintenanceDesc;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Odometer at the time'**
  String get odometerAtThatTime;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Oil used'**
  String get oilBrandLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Engine oil'**
  String get oilDetails;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Full synthetic'**
  String get oilGradeFull;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Change about every {km} {unit} or {days} days'**
  String oilGradeInterval(String km, int days, String unit);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Mineral'**
  String get oilGradeMineral;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Next oil change set to {km} {unit} or {days} days'**
  String oilGradeNextChange(String km, int days, String unit);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Semi-synthetic'**
  String get oilGradeSemi;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Something else (one-off)'**
  String get oneOffJob;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **' or '**
  String get orJoiner;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{doc} has expired'**
  String paperworkAlertExpired(String doc);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{doc} expires in {days} days'**
  String paperworkAlertExpiring(String doc, int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Driving licence'**
  String get paperworkDrivingLicence;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Add your tax token, insurance and other papers to be reminded before they expire.'**
  String get paperworkEmpty;

  /// paperworkEmpty for a phone outside Bangladesh.
  ///
  /// In en, this message translates to:
  /// **'Add your road tax, insurance and other papers to be reminded before they expire.'**
  String get paperworkEmptyAbroad;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Expired on {date}'**
  String paperworkExpiredOn(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Expires {date} · {days} days left'**
  String paperworkExpiresOn(String date, int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String paperworkExpiryValue(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Fitness certificate'**
  String get paperworkFitness;

  /// The paperworkFitness document, for a phone outside Bangladesh: the periodic roadworthiness test.
  ///
  /// In en, this message translates to:
  /// **'Vehicle inspection'**
  String get paperworkInspection;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Insurance'**
  String get paperworkInsurance;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Pick expiry date'**
  String get paperworkPickExpiry;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get paperworkRegistration;

  /// The paperworkTaxToken document, for a phone outside Bangladesh.
  ///
  /// In en, this message translates to:
  /// **'Road tax'**
  String get paperworkRoadTax;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Tax token'**
  String get paperworkTaxToken;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Papers'**
  String get paperworkTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Servicing {maint} + fuel {fuel}'**
  String perKmBreakdown(String maint, String fuel);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Date (optional)'**
  String get pickDateOptional;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'All good'**
  String get precheckAllGood;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Chain'**
  String get precheckChain;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'About 2–3 cm slack, lubed, no tight spots'**
  String get precheckChainHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get precheckControls;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Brakes, clutch, throttle and cables work smoothly'**
  String get precheckControlsHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Walk round the bike and tap anything that isn\'t right. About 30 seconds.'**
  String get precheckInstructions;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Flagged in quick check · {date}'**
  String precheckIssueFlagged(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Checked today} =1{Last checked yesterday} other{Last checked {days} days ago}}'**
  String precheckLastDone(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Lights'**
  String get precheckLights;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Headlight, tail, brake light, indicators, horn'**
  String get precheckLightsHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get precheckNeedsWork;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'A 30-second walk-round, once a week'**
  String get precheckNever;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Oil & fluids'**
  String get precheckOil;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Oil level in the window, no leaks, brake fluid above MIN'**
  String get precheckOilHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Save 1 issue} other{Save {count} issues}}'**
  String precheckSaveIssues(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Stands'**
  String get precheckStands;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Side and centre stands spring back'**
  String get precheckStandsHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Tyres & wheels'**
  String get precheckTires;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Pressure, tread, no cuts or bulges'**
  String get precheckTiresHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Quick check'**
  String get precheckTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Projected: {date} ({when})'**
  String projectedDue(String date, String when);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Quick picks'**
  String get quickPicks;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receiptLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add that photo.'**
  String get receiptPickFailed;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Remind me later'**
  String get remindMeLater;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Remove check'**
  String get removeCheck;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Mostly paved roads'**
  String get ridingProfileNormal;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'City and highway riding on decent roads.'**
  String get ridingProfileNormalHelper;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Dusty, wet or broken roads'**
  String get ridingProfileSevere;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Construction dust, waterlogged streets, rough village roads. Air filter and chain come due sooner.'**
  String get ridingProfileSevereHelper;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{1 day left} other{{days} days left}}'**
  String rowLeftDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} left'**
  String rowLeftKm(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} or {days} days left'**
  String rowLeftKmOrDays(String km, int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{km} over'**
  String rowOverBy(String km);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Due today} =1{1 day over} other{{days} days over}}'**
  String rowOverDays(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Save visit · {count} items'**
  String saveVisitN(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Approximate'**
  String get scheduleApproximate;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'From the manual'**
  String get scheduleVerified;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get serviceRecordColCost;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get serviceRecordColDate;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Odometer'**
  String get serviceRecordColOdometer;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Workshop'**
  String get serviceRecordColShop;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Work done'**
  String get serviceRecordColWork;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Made with ThrottleIQ from the owner\'s own records'**
  String get serviceRecordFooter;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Made on {date}'**
  String serviceRecordGenerated(String date);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Service record'**
  String get serviceRecordTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 visit} other{{count} visits}} · {total} in total'**
  String serviceRecordTotal(int count, String total);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Service visit'**
  String get serviceVisit;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Set last done'**
  String get setLastDone;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Roughly is fine. It\'s only where the countdown starts.'**
  String get setLastDoneHelper;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'When was {item} last done?'**
  String setLastDoneTitle(String item);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Pick your bike\'s schedule and say when the oil was last changed, and every due date becomes real.'**
  String get setupCardBody;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Set up maintenance'**
  String get setupCardTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'When was the oil last changed?'**
  String get setupLastOilQuestion;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Engine oil'**
  String get setupOilLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'I don\'t know'**
  String get setupOilUnknown;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Everything else was done at that service too'**
  String get setupOthersSame;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Use this schedule\'s intervals for every check'**
  String get setupResetIntervals;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Replaces intervals you\'ve edited. Off keeps your edits.'**
  String get setupResetIntervalsHelper;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Your roads'**
  String get setupRoadsLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Save and show my maintenance'**
  String get setupSave;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Service schedule'**
  String get setupScheduleLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Traffic and braking are measured from your rides. You can turn that off in settings.'**
  String get setupTelemetryNote;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Maintenance setup'**
  String get setupTitle;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Service centre'**
  String get shopKindAuthorized;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Local mechanic'**
  String get shopKindLocal;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Did it myself'**
  String get shopKindSelf;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'e.g. Rahim Motors, ACI 3S Mirpur'**
  String get shopNameHint;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get shopNameLabel;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Show all items'**
  String get showAllItems;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Show {count} more'**
  String showMoreVisits(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Show tracked only'**
  String get showTrackedOnly;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'OK, it\'ll be back in {days} days.'**
  String snoozedFor(int days);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Engine oil & filter'**
  String get spendOil;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Other parts & work'**
  String get spendParts;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Servicing (not itemised)'**
  String get spendVisits;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'spent in the last 12 months'**
  String get spentLast12Months;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get upNext;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Visit details'**
  String get visitDetails;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Tick at least one thing that was done.'**
  String get visitPickSomething;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Logged 1 item} other{Logged {count} items}}'**
  String visitSaved(int count);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Total bill (optional)'**
  String get visitTotalCost;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Visit updated'**
  String get visitUpdated;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Days before'**
  String get warnDaysBefore;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'{unit} before'**
  String warnKmBefore(String unit);

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'What was done'**
  String get whatWasDone;

  /// Maintenance redesign (issues §95).
  ///
  /// In en, this message translates to:
  /// **'Type the reading shown in your photo.'**
  String get odometerPhotoHelper;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Pulse'**
  String get forumPulse;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Hubs'**
  String get forumHubs;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get pulseFilterAll;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'My bikes'**
  String get pulseFilterMyBikes;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Help & fixes'**
  String get pulseFilterHelp;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'DIY guides'**
  String get pulseFilterDiy;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Most voted'**
  String get pulseFilterMostVoted;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get pulseFilterSaved;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Your pit wall is quiet'**
  String get pulseEmptyTitle;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Follow a few hubs or add your bike in Garage, and their latest discussions land here.'**
  String get pulseEmptyBody;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Explore hubs'**
  String get pulseExploreHubs;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'No discussions in your hubs yet. Start one!'**
  String get pulseNoPostsYet;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'No posts match this filter yet.'**
  String get pulseNoMatches;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Tap the bookmark on any post to save it here.'**
  String get pulseNoSaved;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Save post'**
  String get savePost;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get unsavePost;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Search forums, brands, riders'**
  String get searchForumsHint;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Start a discussion'**
  String get startDiscussion;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Create club'**
  String get createRiderClub;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Your garage'**
  String get yourGarageHubs;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Add your bike in Garage to unlock owner-only troubleshooting and tuning discussions.'**
  String get garageHubEmpty;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Open Garage'**
  String get openGarage;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Ask owners'**
  String get askOwners;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Browse board'**
  String get browseModelBoard;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 thread} other{{count} threads}}'**
  String forumThreadsCount(int count);

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Brand paddocks'**
  String get brandPaddocks;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Open paddock'**
  String get openPaddock;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 rider} other{{count} riders}}'**
  String forumMembers(int count);

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Topic boards'**
  String get topicBoards;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Rider clubs'**
  String get communityClubs;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Maintainer'**
  String get clubMaintainerBadge;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'The Wrench Bench'**
  String get boardWrenchBench;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Maintenance, servicing, DIY fixes'**
  String get boardWrenchBenchBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Spark Plug Corner'**
  String get boardSparkPlug;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Electrical, battery, ECU tuning'**
  String get boardSparkPlugBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Apex Lab'**
  String get boardApexLab;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Riding skills, track days, cornering'**
  String get boardApexLabBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Two-Stroke Smoke'**
  String get boardTwoStroke;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Classic 2Ts, carbs, premix'**
  String get boardTwoStrokeBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Engine Rebuild'**
  String get boardEngineRebuild;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Top ends, bottom ends, machining'**
  String get boardEngineRebuildBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Oil Reviews'**
  String get boardOilReviews;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Engine oil, grades, change intervals'**
  String get boardOilReviewsBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Dirt & Trails'**
  String get boardDirtTrails;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Off-road bikes and trail riding'**
  String get boardDirtTrailsBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Mileage Lab'**
  String get boardMileageLab;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Fuel economy tips and real numbers'**
  String get boardMileageLabBlurb;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Open the \"{brand}\" brand forum'**
  String openBrandForumNamed(String brand);

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Post type'**
  String get forumPostTypeLabel;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Troubleshoot'**
  String get forumPostTypeTroubleshoot;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'DIY guide'**
  String get forumPostTypeDiyGuide;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Gear review'**
  String get forumPostTypeGearReview;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get forumPostTypeGeneral;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Solved'**
  String get forumTagSolved;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Help needed'**
  String get forumTagHelpNeeded;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Guide'**
  String get forumTagGuide;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Gear'**
  String get forumTagGear;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Show my bike on this post'**
  String get forumAttachMyBike;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Add a bike in Garage to show it on your posts.'**
  String get forumNoBikeToAttach;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Ride summary'**
  String get forumAttachmentRide;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Maintenance log'**
  String get forumAttachmentMaintenance;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Remove attachment'**
  String get forumRemoveAttachment;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Shared from {name}\'s own log.'**
  String attachmentSharedFrom(String name);

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Accepted solution'**
  String get forumAcceptedSolution;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Accept as solution'**
  String get forumAcceptSolution;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Remove as solution'**
  String get forumUnacceptSolution;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Mark solved'**
  String get forumMarkSolved;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Reopen'**
  String get forumReopen;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the solution: {e}'**
  String forumCouldNotUpdateSolution(Object e);

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Share to forum'**
  String get shareToForum;

  /// Forums Pit Wall redesign.
  ///
  /// In en, this message translates to:
  /// **'Ride on {date}'**
  String rideAttachmentTitle(String date);

  /// Forum new-post sheet: button to attach photos, with how many are attached of the maximum.
  ///
  /// In en, this message translates to:
  /// **'Add photos ({count}/{max})'**
  String forumAddPhotos(int count, int max);

  /// Forums brand paddock card: total posts across the brand and its model forums.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 post} other{{count} posts}}'**
  String paddockPosts(int count);

  /// Forums photo upload error
  ///
  /// In en, this message translates to:
  /// **'Could not upload photo(s): {e}'**
  String forumPhotoUploadFailed(String e);

  /// Shown under the chat partner's name while they are typing.
  ///
  /// In en, this message translates to:
  /// **'typing…'**
  String get chatTyping;

  /// Snackbar when sign-out fails. The raw exception is logged, not shown.
  ///
  /// In en, this message translates to:
  /// **'Could not sign out. Please try again.'**
  String get signOutFailed;

  /// Snackbar for an unexpected delete-account failure. The raw exception is logged, not shown.
  ///
  /// In en, this message translates to:
  /// **'Could not delete your account. Please try again.'**
  String get deleteAccountFailed;

  /// Snackbar when delete-account fails with network-request-failed.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get deleteAccountOffline;

  /// Title of the blocking screen shown when this build is older than config/app.minBuild.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// Body of the blocking update screen.
  ///
  /// In en, this message translates to:
  /// **'This version of ThrottleIQ no longer works with the server. Install the latest version to keep using the app.'**
  String get updateRequiredBody;

  /// Button on the blocking update screen; opens the install page (iPhone).
  ///
  /// In en, this message translates to:
  /// **'Get the latest version'**
  String get updateRequiredAction;

  /// Button on the blocking update screen on Android; opens ThrottleIQ on Google Play.
  ///
  /// In en, this message translates to:
  /// **'Update on Google Play'**
  String get updateRequiredPlayAction;

  /// Second button on the Update required screen: shares every ride on this phone as GPX files, so the rider keeps their data even without updating.
  ///
  /// In en, this message translates to:
  /// **'Export my rides'**
  String get updateRequiredExportRides;

  /// Snackbar on the Update required screen when Export my rides finds no rides.
  ///
  /// In en, this message translates to:
  /// **'There are no rides on this phone to export.'**
  String get updateRequiredNoRidesToExport;

  /// Title of the blocking screen shown when App Check rejects an Android build not installed from Google Play.
  ///
  /// In en, this message translates to:
  /// **'Install ThrottleIQ from Google Play'**
  String get sideloadBlockedTitle;

  /// Body of the sideload blocking screen.
  ///
  /// In en, this message translates to:
  /// **'This copy of ThrottleIQ wasn\'t installed from Google Play (for example, an APK you downloaded or built yourself), so it can\'t connect to the server. Install it from Google Play, or look around in demo mode.'**
  String get sideloadBlockedBody;

  /// Button on the sideload screen; opens ThrottleIQ on Google Play.
  ///
  /// In en, this message translates to:
  /// **'Open the Play Store'**
  String get sideloadBlockedPlayAction;

  /// Support line on the sideload screen when Google Play isn't available; keep the phone number as is.
  ///
  /// In en, this message translates to:
  /// **'Google Play unavailable on your device? Message us on WhatsApp (01327045005) for help.'**
  String get sideloadBlockedTesting;

  /// Button on the sideload screen; opens WhatsApp with a prefilled help message.
  ///
  /// In en, this message translates to:
  /// **'Message on WhatsApp'**
  String get sideloadBlockedWhatsAppAction;

  /// Button on the sideload screen; opens the feature tour without connecting to the server.
  ///
  /// In en, this message translates to:
  /// **'Try demo mode'**
  String get sideloadBlockedDemoAction;

  /// Title of the re-authentication dialog before deleting an account.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you'**
  String get reauthRequiredTitle;

  /// Body of the password re-authentication dialog.
  ///
  /// In en, this message translates to:
  /// **'For your security, confirm your password to delete your account.'**
  String get reauthRequiredBody;

  /// Snackbar when re-authentication fails because of a wrong password.
  ///
  /// In en, this message translates to:
  /// **'That password is incorrect.'**
  String get reauthWrongPassword;

  /// Snackbar when re-authentication fails for any other reason.
  ///
  /// In en, this message translates to:
  /// **'Could not confirm your identity. Account not deleted.'**
  String get reauthFailed;

  /// Bottom-nav tab label for the Garage tab (profile, settings, bikes).
  ///
  /// In en, this message translates to:
  /// **'Garage'**
  String get navGarageLabel;

  /// Heading above the checkboxes in the archive-bike dialog.
  ///
  /// In en, this message translates to:
  /// **'Also delete (optional):'**
  String get archiveAlsoDelete;

  /// Archive dialog checkbox: shared rides.
  ///
  /// In en, this message translates to:
  /// **'Shared rides'**
  String get archiveOptSharedRides;

  /// Hint under the shared-rides checkbox.
  ///
  /// In en, this message translates to:
  /// **'Removes this bike\'s rides from the community feed.'**
  String get archiveOptSharedRidesHint;

  /// Archive dialog checkbox: the bike's calculated distance.
  ///
  /// In en, this message translates to:
  /// **'Calculated miles'**
  String get archiveOptMiles;

  /// Hint under the calculated-miles checkbox.
  ///
  /// In en, this message translates to:
  /// **'Resets this bike\'s distance and ride counters. The rides stay in your history.'**
  String get archiveOptMilesHint;

  /// Archive dialog checkbox: maintenance history.
  ///
  /// In en, this message translates to:
  /// **'Service logs'**
  String get archiveOptServiceLogs;

  /// Hint under the service-logs checkbox.
  ///
  /// In en, this message translates to:
  /// **'Deletes this bike\'s maintenance history.'**
  String get archiveOptServiceLogsHint;

  /// Archive dialog checkbox: photos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get archiveOptPhotos;

  /// Hint under the photos checkbox.
  ///
  /// In en, this message translates to:
  /// **'Removes the bike picture and service receipts.'**
  String get archiveOptPhotosHint;

  /// Confirm button of the archive-bike dialog.
  ///
  /// In en, this message translates to:
  /// **'Archive bike'**
  String get archiveBikeConfirm;

  /// Title of the notice shown after archiving a bike.
  ///
  /// In en, this message translates to:
  /// **'Bike archived'**
  String get bikeArchivedTitle;

  /// Body of the notice shown after archiving a bike. {date} is formatted like '8 Oct 2026'.
  ///
  /// In en, this message translates to:
  /// **'{bike} is archived. On {date}, three months from now, the bike and all its rides and logs will be permanently deleted. Until then you can unarchive it, download a copy of its data, or delete it now.'**
  String bikeArchivedBody(String bike, String date);

  /// Button that exports a bike's data as a file.
  ///
  /// In en, this message translates to:
  /// **'Download a local copy'**
  String get downloadLocalCopy;

  /// Button that permanently deletes an archived bike immediately.
  ///
  /// In en, this message translates to:
  /// **'Delete now'**
  String get deleteNowAction;

  /// Subtitle on an archived bike: time left before it is permanently deleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted in {days, plural, =0{less than a day} =1{1 day} other{{days} days}}'**
  String archivedPurgesIn(int days);

  /// Snackbar when exporting a bike's data fails.
  ///
  /// In en, this message translates to:
  /// **'Could not export: {error}'**
  String couldNotExportBike(Object error);

  /// Snackbar when archiving fails because the shared rides could not be deleted.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the shared rides, so the bike was not archived. Check your connection and try again.'**
  String get couldNotArchiveSharedRides;

  /// Badge detail sheet: section label for the requirement.
  ///
  /// In en, this message translates to:
  /// **'How to earn it'**
  String get badgeHowToEarn;

  /// Badge detail sheet: earned status with the date, e.g. 'Earned 8 Oct 2026'.
  ///
  /// In en, this message translates to:
  /// **'Earned {date}'**
  String badgeEarnedOn(String date);

  /// Badge status: earned (no date known).
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get badgeEarnedStatus;

  /// Badge status: not earned yet.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get badgeLockedStatus;

  /// Badge detail sheet: progress toward a locked badge, e.g. '420 / 500 km'.
  ///
  /// In en, this message translates to:
  /// **'{progress} / {target} {unit}'**
  String badgeProgressFraction(String progress, String target, String unit);

  /// Badge detail sheet: what's left to earn a locked badge.
  ///
  /// In en, this message translates to:
  /// **'{remaining} {unit} to go'**
  String badgeProgressToGo(String remaining, String unit);

  /// Badge detail sheet: share button for an earned badge.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get badgeShareAction;

  /// Share text for an earned badge.
  ///
  /// In en, this message translates to:
  /// **'I earned the {badge} badge on ThrottleIQ.'**
  String badgeShareText(String badge);

  /// Accessibility hint on a badge row that opens the badge detail sheet.
  ///
  /// In en, this message translates to:
  /// **'Tap for details'**
  String get badgeViewDetails;

  /// Feature tour: step counter above the progress bar and in the floating tour banner.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String tourStepCounter(int current, int total);

  /// Feature tour: button that goes to the previous step.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get tourBack;

  /// Feature tour: button that goes to the next step (also in the floating tour banner).
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get tourNext;

  /// Feature tour: button on the last step that closes the tour.
  ///
  /// In en, this message translates to:
  /// **'Start riding'**
  String get tourFinish;

  /// Feature tour: link that opens the real screen the current step describes.
  ///
  /// In en, this message translates to:
  /// **'Show me the screen'**
  String get tourShowMeLive;

  /// Feature tour, Record step: title.
  ///
  /// In en, this message translates to:
  /// **'Ready, set, ride'**
  String get tourRecordTitle;

  /// Feature tour, Record step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'The Record tab is home base: pick a bike, choose how you ride, and go.'**
  String get tourRecordSubtitle;

  /// Feature tour, Record step: callout about the bike card.
  ///
  /// In en, this message translates to:
  /// **'Your active bike'**
  String get tourRecordBikeTitle;

  /// Feature tour, Record step: explains the bike card.
  ///
  /// In en, this message translates to:
  /// **'The bike card up top is the one this ride counts toward. Tap it to switch bikes.'**
  String get tourRecordBikeBody;

  /// Feature tour, Record step: callout about the Solo/Group selector.
  ///
  /// In en, this message translates to:
  /// **'Solo or group'**
  String get tourRecordModeTitle;

  /// Feature tour, Record step: explains Solo/Group.
  ///
  /// In en, this message translates to:
  /// **'Ride solo, or start a group ride and invite friends or share a join code.'**
  String get tourRecordModeBody;

  /// Feature tour, Record step: callout about the start control.
  ///
  /// In en, this message translates to:
  /// **'Hold to start'**
  String get tourRecordStartTitle;

  /// Feature tour, Record step: explains hold-to-start.
  ///
  /// In en, this message translates to:
  /// **'Press and hold the start ring, so a stray tap never starts a ride.'**
  String get tourRecordStartBody;

  /// Feature tour, live ride step: title.
  ///
  /// In en, this message translates to:
  /// **'Your live cockpit'**
  String get tourCockpitTitle;

  /// Feature tour, live ride step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Once you start, a cockpit you can read at a glance takes over the screen.'**
  String get tourCockpitSubtitle;

  /// Feature tour, live ride step: breadcrumb of where the screen lives.
  ///
  /// In en, this message translates to:
  /// **'Record › Start ride'**
  String get tourCockpitLocation;

  /// Feature tour, live ride step: callout about the gauges.
  ///
  /// In en, this message translates to:
  /// **'Speed at a glance'**
  String get tourCockpitGaugesTitle;

  /// Feature tour, live ride step: explains the gauges.
  ///
  /// In en, this message translates to:
  /// **'Big live speed, distance and average speed, readable from a handlebar mount. Pause, resume or end any time.'**
  String get tourCockpitGaugesBody;

  /// Feature tour, live ride step: callout about live sharing.
  ///
  /// In en, this message translates to:
  /// **'Share your live location'**
  String get tourCockpitShareTitle;

  /// Feature tour, live ride step: explains live sharing.
  ///
  /// In en, this message translates to:
  /// **'Send family a live link so they can follow your ride. It stops when the ride ends.'**
  String get tourCockpitShareBody;

  /// Feature tour, live ride step: callout about ride alerts. Must not promise crash detection while it is off.
  ///
  /// In en, this message translates to:
  /// **'Ride alerts'**
  String get tourCockpitSafetyTitle;

  /// Feature tour, live ride step: explains ride alerts and that crashes are not detected.
  ///
  /// In en, this message translates to:
  /// **'Get warned about overspeed, hard braking and fatigue. ThrottleIQ does not detect crashes or contact anyone for you yet.'**
  String get tourCockpitSafetyBody;

  /// Feature tour, auto tracking step: title.
  ///
  /// In en, this message translates to:
  /// **'Auto tracking'**
  String get tourAutoTitle;

  /// Feature tour, auto tracking step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Forgot to press start? ThrottleIQ can notice your rides and log them for you.'**
  String get tourAutoSubtitle;

  /// Feature tour, auto tracking step: breadcrumb of where the setting lives.
  ///
  /// In en, this message translates to:
  /// **'Garage › Settings'**
  String get tourAutoLocation;

  /// Feature tour, auto tracking step: callout about enabling it.
  ///
  /// In en, this message translates to:
  /// **'Turn it on once'**
  String get tourAutoDetectTitle;

  /// Feature tour, auto tracking step: explains enabling it.
  ///
  /// In en, this message translates to:
  /// **'Turn on \"Detect rides automatically\" in Settings and recording starts by itself when you ride off.'**
  String get tourAutoDetectBody;

  /// Feature tour, auto tracking step: callout about the non-ride filter.
  ///
  /// In en, this message translates to:
  /// **'Skips short trips'**
  String get tourAutoFilterTitle;

  /// Feature tour, auto tracking step: explains the non-ride filter.
  ///
  /// In en, this message translates to:
  /// **'Walks and very short trips are skipped. A bus or car trip can still be recorded: delete it and its distance comes off your bike.'**
  String get tourAutoFilterBody;

  /// Feature tour, auto tracking step: callout about the detection history.
  ///
  /// In en, this message translates to:
  /// **'Review detections'**
  String get tourAutoHistoryTitle;

  /// Feature tour, auto tracking step: explains the detection history.
  ///
  /// In en, this message translates to:
  /// **'Detected rides appear in your Rides list. Open one to check it or delete it.'**
  String get tourAutoHistoryBody;

  /// Feature tour, Rides tab step: title.
  ///
  /// In en, this message translates to:
  /// **'Your riding, in numbers'**
  String get tourRidesTitle;

  /// Feature tour, Rides tab step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'The Rides tab turns every trip into trends, a score and badges.'**
  String get tourRidesSubtitle;

  /// Feature tour, Rides tab step: callout about the score and rank.
  ///
  /// In en, this message translates to:
  /// **'Score and rider rank'**
  String get tourRidesScoreTitle;

  /// Feature tour, Rides tab step: explains the score and rank.
  ///
  /// In en, this message translates to:
  /// **'Your score shows how smoothly you ride. Your rank grows with the distance you cover.'**
  String get tourRidesScoreBody;

  /// Feature tour, Rides tab step: callout about the charts.
  ///
  /// In en, this message translates to:
  /// **'Trend charts'**
  String get tourRidesChartsTitle;

  /// Feature tour, Rides tab step: explains the charts and the All rides list.
  ///
  /// In en, this message translates to:
  /// **'Open the Analytics tab for distance and speed over time. In History, open All rides to sort them and see any ride\'s summary.'**
  String get tourRidesChartsBody;

  /// Feature tour, Rides tab step: callout about badges.
  ///
  /// In en, this message translates to:
  /// **'Badges'**
  String get tourRidesBadgesTitle;

  /// Feature tour, Rides tab step: explains badges and the badge detail sheet.
  ///
  /// In en, this message translates to:
  /// **'Tap your photo next to Your Journey to open your profile. Your badges are there; tap any badge to see what it takes to unlock.'**
  String get tourRidesBadgesBody;

  /// Feature tour, Garage tab step: title.
  ///
  /// In en, this message translates to:
  /// **'Your garage'**
  String get tourGarageTitle;

  /// Feature tour, Garage tab step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Every bike you own, each with its own rides, distance and service history.'**
  String get tourGarageSubtitle;

  /// Feature tour, Garage tab step: callout about the active bike.
  ///
  /// In en, this message translates to:
  /// **'Set the active bike'**
  String get tourGarageActiveTitle;

  /// Feature tour, Garage tab step: explains the active bike.
  ///
  /// In en, this message translates to:
  /// **'New rides and kilometres go to the active bike. Switch it any time.'**
  String get tourGarageActiveBody;

  /// Feature tour, Garage tab step: callout about the bike detail screen.
  ///
  /// In en, this message translates to:
  /// **'Your bike\'s page'**
  String get tourGarageDetailTitle;

  /// Feature tour, Garage tab step: explains the bike detail screen.
  ///
  /// In en, this message translates to:
  /// **'Tap a bike to open its maintenance page: checks, fuel and rides. Edit its photo and specs from the ⋮ menu.'**
  String get tourGarageDetailBody;

  /// Feature tour, Garage tab step: callout about archiving bikes.
  ///
  /// In en, this message translates to:
  /// **'Archive old bikes'**
  String get tourGarageArchiveTitle;

  /// Feature tour, Garage tab step: explains archiving and the 90-day purge.
  ///
  /// In en, this message translates to:
  /// **'Sold a bike? Archive it. It stays under Archived bikes for 90 days, and you can unarchive it until then.'**
  String get tourGarageArchiveBody;

  /// Feature tour, maintenance step: title.
  ///
  /// In en, this message translates to:
  /// **'Maintenance on schedule'**
  String get tourMaintenanceTitle;

  /// Feature tour, maintenance step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Service reminders based on the kilometres you actually ride.'**
  String get tourMaintenanceSubtitle;

  /// Feature tour, maintenance step: breadcrumb of where the screen lives.
  ///
  /// In en, this message translates to:
  /// **'Garage › Maintenance'**
  String get tourMaintenanceLocation;

  /// Feature tour, maintenance step: callout about due items.
  ///
  /// In en, this message translates to:
  /// **'What\'s due, at a glance'**
  String get tourMaintenanceDueTitle;

  /// Feature tour, maintenance step: explains the due countdowns.
  ///
  /// In en, this message translates to:
  /// **'Oil, chain, brakes and more, each with a colour-coded countdown to its next service.'**
  String get tourMaintenanceDueBody;

  /// Feature tour, maintenance step: callout about the odometer sync.
  ///
  /// In en, this message translates to:
  /// **'Sync the odometer'**
  String get tourMaintenanceOdoTitle;

  /// Feature tour, maintenance step: explains the odometer sync.
  ///
  /// In en, this message translates to:
  /// **'Enter your bike\'s real odometer reading now and then to keep every countdown accurate.'**
  String get tourMaintenanceOdoBody;

  /// Feature tour, maintenance step: callout about logging a service.
  ///
  /// In en, this message translates to:
  /// **'Log a service'**
  String get tourMaintenanceLogTitle;

  /// Feature tour, maintenance step: explains logging a service.
  ///
  /// In en, this message translates to:
  /// **'Record what was done and the countdown starts over.'**
  String get tourMaintenanceLogBody;

  /// Feature tour, Places tab step: title.
  ///
  /// In en, this message translates to:
  /// **'Rider places'**
  String get tourPlacesTitle;

  /// Feature tour, Places tab step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Fuel, workshops, parts and hangouts near you, on a map or in a list.'**
  String get tourPlacesSubtitle;

  /// Feature tour, Places tab step: callout about the map and filters.
  ///
  /// In en, this message translates to:
  /// **'Map and filters'**
  String get tourPlacesMapTitle;

  /// Feature tour, Places tab step: explains the map and filters.
  ///
  /// In en, this message translates to:
  /// **'Filter by category, switch between map and list, and get directions to any place.'**
  String get tourPlacesMapBody;

  /// Feature tour, Places tab step: callout about the Saved chip.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get tourPlacesSavedTitle;

  /// Feature tour, Places tab step: explains the Saved chip next to All in the category chips.
  ///
  /// In en, this message translates to:
  /// **'Tap Saved, next to All, to see the places you bookmarked. They work offline.'**
  String get tourPlacesSavedBody;

  /// Feature tour, Places tab step: callout about adding places.
  ///
  /// In en, this message translates to:
  /// **'Add a place'**
  String get tourPlacesAddTitle;

  /// Feature tour, Places tab step: explains adding and rating places.
  ///
  /// In en, this message translates to:
  /// **'Know a good mechanic? Add it, and rate places to help other riders.'**
  String get tourPlacesAddBody;

  /// Feature tour, Social tab step: title.
  ///
  /// In en, this message translates to:
  /// **'Ride together'**
  String get tourSocialTitle;

  /// Feature tour, Social tab step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Share rides, find riders and talk bikes, all in one place.'**
  String get tourSocialSubtitle;

  /// Feature tour, Social tab step: callout about the feed and People tab.
  ///
  /// In en, this message translates to:
  /// **'Ride feed and people'**
  String get tourSocialFeedTitle;

  /// Feature tour, Social tab step: explains the feed, People tab and chats.
  ///
  /// In en, this message translates to:
  /// **'See shared rides, find riders to follow, and message them directly.'**
  String get tourSocialFeedBody;

  /// Feature tour, Social tab step: callout about forums.
  ///
  /// In en, this message translates to:
  /// **'Forums'**
  String get tourSocialForumsTitle;

  /// Feature tour, Social tab step: explains forums.
  ///
  /// In en, this message translates to:
  /// **'Bike-model forums for mods, problems and meetups.'**
  String get tourSocialForumsBody;

  /// Feature tour, Social tab step: callout about group rides.
  ///
  /// In en, this message translates to:
  /// **'Group rides'**
  String get tourSocialGroupTitle;

  /// Feature tour, Social tab step: explains group rides and group talk.
  ///
  /// In en, this message translates to:
  /// **'Ride as a pack on a live map, with push-to-talk to the whole group.'**
  String get tourSocialGroupBody;

  /// Feature tour, profile step: title.
  ///
  /// In en, this message translates to:
  /// **'Your rider profile'**
  String get tourProfileTitle;

  /// Feature tour, profile step: one-line summary.
  ///
  /// In en, this message translates to:
  /// **'Your public page: stats, garage, followers and who you follow.'**
  String get tourProfileSubtitle;

  /// Feature tour, profile step: breadcrumb of where the profile is opened from.
  ///
  /// In en, this message translates to:
  /// **'Garage › View profile'**
  String get tourProfileLocation;

  /// Feature tour, profile step: callout about the follow QR code.
  ///
  /// In en, this message translates to:
  /// **'Follow by QR'**
  String get tourProfileQrTitle;

  /// Feature tour, profile step: explains generating and scanning a follow QR code.
  ///
  /// In en, this message translates to:
  /// **'Show your QR code so a riding buddy can follow you in one scan, or scan theirs.'**
  String get tourProfileQrBody;

  /// Feature tour, profile step: callout about profile privacy.
  ///
  /// In en, this message translates to:
  /// **'You choose who sees what'**
  String get tourProfilePrivacyTitle;

  /// Feature tour, profile step: explains profile privacy settings.
  ///
  /// In en, this message translates to:
  /// **'Under Edit profile, decide who can see your profile and your bikes.'**
  String get tourProfilePrivacyBody;

  /// Feature tour, profile step: callout about SafeQR.
  ///
  /// In en, this message translates to:
  /// **'SafeQR medical card'**
  String get tourProfileSafeQrTitle;

  /// Feature tour, profile step: explains SafeQR.
  ///
  /// In en, this message translates to:
  /// **'In Settings, set up a scannable card with your blood group and emergency contacts for first responders.'**
  String get tourProfileSafeQrBody;

  /// Feature tour, forums-only community step: finding a forum.
  ///
  /// In en, this message translates to:
  /// **'Find your bike\'s forum'**
  String get tourForumsFindTitle;

  /// Feature tour, forums-only community step: finding a forum.
  ///
  /// In en, this message translates to:
  /// **'Recent posts open first. Scroll a little for your bike\'s forum, Brands and topic boards, or search by bike or topic.'**
  String get tourForumsFindBody;

  /// Feature tour, forums-only community step: posting.
  ///
  /// In en, this message translates to:
  /// **'Ask and answer'**
  String get tourForumsAskTitle;

  /// Feature tour, forums-only community step: posting.
  ///
  /// In en, this message translates to:
  /// **'Tap Post to ask about a problem or share a DIY guide or gear review. The answer that fixed it is marked as the solution.'**
  String get tourForumsAskBody;

  /// Feature tour, forums-only community step: attachments.
  ///
  /// In en, this message translates to:
  /// **'Show your bike'**
  String get tourForumsBikeTitle;

  /// Feature tour, forums-only community step: attachments.
  ///
  /// In en, this message translates to:
  /// **'Attach your bike or a maintenance log to a post, so others know exactly what you ride.'**
  String get tourForumsBikeBody;

  /// Feature tour, garage step subtitle when ride tracking is off (no rides).
  ///
  /// In en, this message translates to:
  /// **'Every bike you own, each with its own odometer and service history.'**
  String get tourGarageSubtitleNoTracking;

  /// Feature tour, garage step, active bike, when ride tracking is off.
  ///
  /// In en, this message translates to:
  /// **'Maintenance opens on the active bike. Switch it any time.'**
  String get tourGarageActiveBodyNoTracking;

  /// Feature tour, garage step, bike details, when ride tracking is off.
  ///
  /// In en, this message translates to:
  /// **'Tap a bike to open its maintenance page: checks and fuel. Edit its photo and specs from the ⋮ menu.'**
  String get tourGarageDetailBodyNoTracking;

  /// Feature tour, profile step subtitle when the rider turned off follows (community Forums only or Off).
  ///
  /// In en, this message translates to:
  /// **'Your public page: stats and garage.'**
  String get tourProfileSubtitleNoSocial;

  /// Heading of the fuel card on bike detail.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuelTitle;

  /// Title of the per-bike fuel fill-ups screen.
  ///
  /// In en, this message translates to:
  /// **'Fuel log'**
  String get fuelLogTitle;

  /// Title/button for adding a fuel fill-up.
  ///
  /// In en, this message translates to:
  /// **'Log fill-up'**
  String get fuelAddTitle;

  /// Title of the fuel form when editing an existing fill-up.
  ///
  /// In en, this message translates to:
  /// **'Edit fill-up'**
  String get fuelEditTitle;

  /// Fuel form: litres field label (typed, or worked out from total and price).
  ///
  /// In en, this message translates to:
  /// **'Litres'**
  String get fuelLitersLabel;

  /// Fuel form and fuel summary: US gallons label.
  ///
  /// In en, this message translates to:
  /// **'Gallons'**
  String get fuelGallonsLabel;

  /// Fuel form: optional field to log a forgotten fill-up by the distance ridden since; sets the odometer back.
  ///
  /// In en, this message translates to:
  /// **'Filled how many km ago? (optional)'**
  String get fuelKmAgoLabel;

  /// Fuel form: fuelKmAgoLabel for a rider on miles.
  ///
  /// In en, this message translates to:
  /// **'Filled how many miles ago? (optional)'**
  String get fuelMilesAgoLabel;

  /// Fuel form: helper text under the km-ago field.
  ///
  /// In en, this message translates to:
  /// **'Forgot to log it? Enter the km ridden since and the odometer is set back.'**
  String get fuelKmAgoHint;

  /// Fuel form: fuelKmAgoHint for a rider on miles.
  ///
  /// In en, this message translates to:
  /// **'Forgot to log it? Enter the miles ridden since and the odometer is set back.'**
  String get fuelMilesAgoHint;

  /// Short unit for litres of fuel, after a number (12.5 L).
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get unitLitre;

  /// Short unit for US gallons of fuel, after a number (3.2 gal).
  ///
  /// In en, this message translates to:
  /// **'gal'**
  String get unitGallon;

  /// Fuel efficiency unit, kilometres per litre.
  ///
  /// In en, this message translates to:
  /// **'km/L'**
  String get unitKmPerLitre;

  /// Fuel efficiency unit, miles per US gallon.
  ///
  /// In en, this message translates to:
  /// **'mpg'**
  String get unitMpg;

  /// Short unit for miles, after a number (12 mi), and in the cost-per-mile unit.
  ///
  /// In en, this message translates to:
  /// **'mi'**
  String get unitMi;

  /// Speed unit, miles per hour.
  ///
  /// In en, this message translates to:
  /// **'mph'**
  String get unitMph;

  /// Home-screen maintenance widget: the next service and how far off it is. when is a distance (240 km) or widgetDays.
  ///
  /// In en, this message translates to:
  /// **'{item} in {when}'**
  String widgetServiceIn(String item, String when);

  /// Home-screen maintenance widget: a service past its limit. when is a distance or widgetDays.
  ///
  /// In en, this message translates to:
  /// **'{item} overdue by {when}'**
  String widgetServiceOverdueBy(String item, String when);

  /// Home-screen maintenance widget: a service at its limit.
  ///
  /// In en, this message translates to:
  /// **'{item} due now'**
  String widgetServiceDueNow(String item);

  /// Home-screen maintenance widget: name used when a check has no label.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get widgetServiceFallback;

  /// Home-screen maintenance widget: a number of days, used inside widgetServiceIn / widgetServiceOverdueBy.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String widgetDays(int count);

  /// Home-screen ride stats widget before there is anything to show.
  ///
  /// In en, this message translates to:
  /// **'No data yet'**
  String get widgetNoData;

  /// Home-screen maintenance widget before any service is tracked.
  ///
  /// In en, this message translates to:
  /// **'No service data yet'**
  String get widgetNoServiceData;

  /// Home-screen widget placeholder when the rider has no bike in the garage.
  ///
  /// In en, this message translates to:
  /// **'No bike yet'**
  String get widgetNoBike;

  /// Home-screen fuel widget placeholder before any fill-up is logged.
  ///
  /// In en, this message translates to:
  /// **'No fills yet'**
  String get widgetNoFuelData;

  /// Home-screen analytics widget: consecutive riding days streak.
  ///
  /// In en, this message translates to:
  /// **'{count}d streak'**
  String widgetStreakDays(int count);

  /// Fuel form: total amount paid field label.
  ///
  /// In en, this message translates to:
  /// **'Total paid'**
  String get fuelTotalCostLabel;

  /// Fuel form: price per litre field label.
  ///
  /// In en, this message translates to:
  /// **'Price per litre'**
  String get fuelPricePerLiterLabel;

  /// Fuel form: helper text under the money fields.
  ///
  /// In en, this message translates to:
  /// **'Fill any two of litres, total paid and price per litre; the third is worked out.'**
  String get fuelPriceHint;

  /// Fuel form: fuelPriceHint for a rider on US gallons.
  ///
  /// In en, this message translates to:
  /// **'Fill any two of gallons, total paid and price per gallon; the third is worked out.'**
  String get fuelPriceHintGallons;

  /// Fuel form: switch label for a full-tank fill.
  ///
  /// In en, this message translates to:
  /// **'Filled to full'**
  String get fuelFullTankLabel;

  /// Fuel form: explains the full-tank switch.
  ///
  /// In en, this message translates to:
  /// **'Needed for {unit}. Turn off for a partial top-up.'**
  String fuelFullTankHint(String unit);

  /// Fuel form: filling station name field.
  ///
  /// In en, this message translates to:
  /// **'Station (optional)'**
  String get fuelStationLabel;

  /// Fuel form: save button.
  ///
  /// In en, this message translates to:
  /// **'Save fill-up'**
  String get fuelSave;

  /// Snackbar after saving a new fill-up.
  ///
  /// In en, this message translates to:
  /// **'Fill-up saved'**
  String get fuelSaved;

  /// Snackbar after editing a fill-up.
  ///
  /// In en, this message translates to:
  /// **'Fill-up updated'**
  String get fuelUpdated;

  /// Snackbar when saving a fill-up fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the fill-up. Please try again.'**
  String get fuelSaveFailed;

  /// Confirm dialog title for deleting a fill-up.
  ///
  /// In en, this message translates to:
  /// **'Delete this fill-up?'**
  String get fuelDeleteTitle;

  /// Confirm dialog body for deleting a fill-up.
  ///
  /// In en, this message translates to:
  /// **'It will be removed from this phone and your backup.'**
  String get fuelDeleteBody;

  /// Snackbar after deleting a fill-up.
  ///
  /// In en, this message translates to:
  /// **'Fill-up deleted'**
  String get fuelDeleted;

  /// Fuel form: validation when neither money field is filled.
  ///
  /// In en, this message translates to:
  /// **'Enter the total or the price per litre'**
  String get fuelMoneyRequired;

  /// Fuel form: fuelMoneyRequired for a rider on US gallons.
  ///
  /// In en, this message translates to:
  /// **'Enter the total or the price per gallon'**
  String get fuelMoneyRequiredGallons;

  /// Fuel form: odometer validation, reading would run backwards.
  ///
  /// In en, this message translates to:
  /// **'Lower than an earlier fill-up\'s odometer'**
  String get fuelOdometerBelowEarlier;

  /// Log a visit: non-blocking warning under the odometer field when the reading is below an earlier service log for this bike.
  ///
  /// In en, this message translates to:
  /// **'Lower than an earlier visit\'s reading. If the odometer was replaced, you can still save.'**
  String get visitOdometerBelowEarlier;

  /// Fuel form: odometer validation, reading is above a later fill.
  ///
  /// In en, this message translates to:
  /// **'Higher than a later fill-up\'s odometer'**
  String get fuelOdometerAboveLater;

  /// Fuel screen empty state title.
  ///
  /// In en, this message translates to:
  /// **'No fill-ups logged yet'**
  String get fuelEmptyTitle;

  /// Fuel screen empty state body.
  ///
  /// In en, this message translates to:
  /// **'Log each fill-up to see your real {unit} and fuel spend.'**
  String fuelEmptyBody(String unit);

  /// Chip on a fill-up that did not fill the tank.
  ///
  /// In en, this message translates to:
  /// **'Partial'**
  String get fuelPartial;

  /// Fuel summary: average efficiency label.
  ///
  /// In en, this message translates to:
  /// **'Avg {unit}'**
  String fuelAvgEfficiency(String unit);

  /// Fuel summary: most recent efficiency label.
  ///
  /// In en, this message translates to:
  /// **'Last {unit}'**
  String fuelLastEfficiency(String unit);

  /// Fuel summary: total amount spent label.
  ///
  /// In en, this message translates to:
  /// **'Fuel spend'**
  String get fuelTotalSpent;

  /// Fuel summary: total litres label.
  ///
  /// In en, this message translates to:
  /// **'Litres'**
  String get fuelTotalLiters;

  /// Fuel summary: fuel cost per km label.
  ///
  /// In en, this message translates to:
  /// **'Cost per {unit}'**
  String fuelCostPerKm(String unit);

  /// Fuel summary: average price per litre label.
  ///
  /// In en, this message translates to:
  /// **'Avg price/L'**
  String get fuelAvgPrice;

  /// Fuel summary: average price per US gallon label.
  ///
  /// In en, this message translates to:
  /// **'Avg price/gal'**
  String get fuelAvgPriceGallon;

  /// Fuel summary: number of fill-ups logged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 fill-up} other{{count} fill-ups}}'**
  String fuelFillCount(int count);

  /// Fuel summary: why efficiency is not shown yet.
  ///
  /// In en, this message translates to:
  /// **'{unit} shows up after two full-tank fill-ups.'**
  String fuelNeedTwoFull(String unit);

  /// Bike detail fuel card: nothing logged yet.
  ///
  /// In en, this message translates to:
  /// **'No fill-ups yet. Log one to track {unit}.'**
  String fuelCardNone(String unit);

  /// Bike detail fuel card summary. {date} like '8 Oct'.
  ///
  /// In en, this message translates to:
  /// **'Avg {efficiency} {unit} · last fill {date}'**
  String fuelCardSummary(String efficiency, String date, String unit);

  /// Bike detail fuel card when efficiency is not known yet. {date} like '8 Oct'.
  ///
  /// In en, this message translates to:
  /// **'Last fill {date}'**
  String fuelCardLastOnly(String date);

  /// Archive dialog option: also delete the bike's fuel fill-ups.
  ///
  /// In en, this message translates to:
  /// **'Fuel logs'**
  String get archiveOptFuelLogs;

  /// Archive dialog option hint for deleting fuel logs.
  ///
  /// In en, this message translates to:
  /// **'Deletes this bike\'s fill-up history.'**
  String get archiveOptFuelLogsHint;

  /// Analytics chart title: fuel money per month.
  ///
  /// In en, this message translates to:
  /// **'Fuel spend per month'**
  String get chartFuelSpend;

  /// Analytics chart title: km per litre between full-tank fills.
  ///
  /// In en, this message translates to:
  /// **'Fuel efficiency'**
  String get chartFuelEfficiency;

  /// Analytics chart title: fuel money per km.
  ///
  /// In en, this message translates to:
  /// **'Fuel cost per km'**
  String get chartFuelCostPerKm;

  /// Title of the monthly fuel chart for riders who buy US gallons.
  ///
  /// In en, this message translates to:
  /// **'Gallons per month'**
  String get chartFuelGallons;

  /// Analytics chart title: fuel litres per month.
  ///
  /// In en, this message translates to:
  /// **'Litres per month'**
  String get chartFuelLiters;

  /// Empty state on a fuel chart when no fill-ups are logged.
  ///
  /// In en, this message translates to:
  /// **'Log fuel fill-ups to see this'**
  String get fuelChartEmptyHint;

  /// Table/CSV column header: calendar month.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get analyticsColMonth;

  /// Table/CSV column header and summary label: number of fuel fill-ups.
  ///
  /// In en, this message translates to:
  /// **'Fill-ups'**
  String get analyticsColFillUps;

  /// Table/CSV column header: distance covered.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get analyticsColDistance;

  /// Insight: highest monthly value. {month} like 'Oct 2026'.
  ///
  /// In en, this message translates to:
  /// **'Your highest was {value} in {month}.'**
  String insightPeakMonth(String value, String month);

  /// Insight: average fuel efficiency or cost over measured stretches between full-tank fills.
  ///
  /// In en, this message translates to:
  /// **'Average {value} over {count, plural, =1{1 full-tank stretch} other{{count} full-tank stretches}}.'**
  String insightFuelAverage(String value, int count);

  /// Insight on efficiency charts when fewer than two full-tank fills exist.
  ///
  /// In en, this message translates to:
  /// **'Log two full-tank fill-ups to measure this.'**
  String get insightFuelNeedFullFills;

  /// Title of the OEM battery-settings guide screen.
  ///
  /// In en, this message translates to:
  /// **'Keep rides recording'**
  String get oemGuideTitle;

  /// Intro on the OEM guide; brand is the phone maker, e.g. Xiaomi.
  ///
  /// In en, this message translates to:
  /// **'{brand} phones close apps in the background to save battery, which can cut a ride short. Change these three settings once.'**
  String oemGuideIntro(String brand);

  /// OEM guide step 1.
  ///
  /// In en, this message translates to:
  /// **'Turn on Autostart (also called Auto-launch or Background start) for ThrottleIQ.'**
  String get oemGuideStepAutostart;

  /// Button opening the phone maker's autostart screen.
  ///
  /// In en, this message translates to:
  /// **'Open Autostart settings'**
  String get oemGuideOpenAutostart;

  /// OEM guide step 2.
  ///
  /// In en, this message translates to:
  /// **'In ThrottleIQ\'s app info, set Battery to \"No restrictions\" or \"Allow background activity\".'**
  String get oemGuideStepBattery;

  /// OEM guide step 3.
  ///
  /// In en, this message translates to:
  /// **'In recent apps, lock ThrottleIQ (long-press or pull down its card) so clearing them doesn\'t close it.'**
  String get oemGuideStepLock;

  /// Link to dontkillmyapp.com for the phone maker.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step guide for {brand} phones'**
  String oemGuideMoreHelp(String brand);

  /// Title of the one-time offer of the OEM guide after the first ride.
  ///
  /// In en, this message translates to:
  /// **'Rides cut short on {brand}?'**
  String oemGuideOfferTitle(String brand);

  /// Body of the one-time OEM guide offer.
  ///
  /// In en, this message translates to:
  /// **'{brand} phones can close ThrottleIQ mid-ride to save battery. Three settings stop that, and it takes a minute.'**
  String oemGuideOfferBody(String brand);

  /// Button that opens the OEM guide.
  ///
  /// In en, this message translates to:
  /// **'Show me'**
  String get oemGuideShowMe;

  /// OEM guide step 1 on Samsung phones, which have no autostart switch.
  ///
  /// In en, this message translates to:
  /// **'In Battery (Device care) → Background usage limits, remove ThrottleIQ from Sleeping apps and Deep sleeping apps.'**
  String get oemGuideStepSleepingApps;

  /// Button opening Samsung's Device care battery screen.
  ///
  /// In en, this message translates to:
  /// **'Open battery settings'**
  String get oemGuideOpenBatterySettings;

  /// Settings row that reopens the OEM battery guide.
  ///
  /// In en, this message translates to:
  /// **'Rides keep stopping?'**
  String get oemGuideSettingsTitle;

  /// Subtitle of the Settings row that reopens the OEM guide; brand is the phone maker.
  ///
  /// In en, this message translates to:
  /// **'Battery settings that keep {brand} phones recording'**
  String oemGuideSettingsSubtitle(String brand);

  /// Intro on the battery guide when the phone maker is not one we have a dedicated guide for.
  ///
  /// In en, this message translates to:
  /// **'Some phones close apps in the background to save battery, which can cut a ride short. If that keeps happening, change these three settings once.'**
  String get oemGuideIntroGeneric;

  /// Link to dontkillmyapp.com when the phone maker is unknown.
  ///
  /// In en, this message translates to:
  /// **'Step-by-step guides for other phones'**
  String get oemGuideMoreHelpGeneric;

  /// Subtitle of the Settings row that reopens the battery guide on phones without a dedicated guide.
  ///
  /// In en, this message translates to:
  /// **'Battery settings that keep your phone recording'**
  String get oemGuideSettingsSubtitleGeneric;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Your ThrottleIQ'**
  String get yourThrottleIqSection;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Keep only what you use. Turning something off hides it and stops what it collects. Nothing is deleted, so you can turn it back on any time.'**
  String get yourThrottleIqDescription;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Community'**
  String get communityFieldLabel;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get communityFullLabel;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Rides, riders & forums'**
  String get communityFullDescription;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Forums only'**
  String get communityForumsLabel;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'No feed or people'**
  String get communityForumsDescription;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get communityOffLabel;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'No community'**
  String get communityOffDescription;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Places & routes'**
  String get placesModuleTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Fuel, mechanics, checkposts and saved routes'**
  String get placesModuleSubtitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Ride tracking'**
  String get rideTrackingModuleTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Recording, ride analytics and automatic odometer. Uses your location.'**
  String get rideTrackingModuleSubtitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Keep it on'**
  String get moduleKeepOnAction;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Turn off'**
  String get moduleTurnOffAction;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Hide rides and riders?'**
  String get communityForumsOnlyWarningTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'You won\'t see rides others share, and you can\'t follow, message or group-ride with anyone. Riders on the same roads are often the first to warn about a closed road.'**
  String get communityForumsOnlyWarningBody;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Turn off the community?'**
  String get communityOffWarningTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'You\'ll also lose the forums, where owners of your exact bike answer questions and share fixes. Anything you already posted stays up.'**
  String get communityOffWarningBody;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Turn off Places?'**
  String get placesOffWarningTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'You won\'t see places added by riders or from OpenStreetMap (fuel stations, mechanics, police checkposts, speed cameras) or your saved routes.'**
  String get placesOffWarningBody;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Turn off ride tracking?'**
  String get rideTrackingOffWarningTitle;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ will stop using your location. Ride recording, analytics and trip detection turn off, and service reminders can only use the odometer readings you enter. Your past rides are kept.'**
  String get rideTrackingOffWarningBody;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Finish your ride before turning ride tracking off.'**
  String get rideTrackingOffDuringRide;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Done. Your tabs now show only what you use.'**
  String get modulesUpdatedSnack;

  /// Simple mode Rides tab: title of the km-per-day bar chart.
  ///
  /// In en, this message translates to:
  /// **'Last 7 days'**
  String get simpleRidesWeekTitle;

  /// Simple mode Rides tab: heading above the list of rides.
  ///
  /// In en, this message translates to:
  /// **'Your rides'**
  String get simpleRidesListTitle;

  /// Simple mode ride detail: label under the ride's estimated fuel cost.
  ///
  /// In en, this message translates to:
  /// **'Fuel cost (estimate)'**
  String get simpleRidesFuel;

  /// Screen-reader label for the Rides tab bar chart. {days} is a list like 'Mon 12 km, Tue 0 km'.
  ///
  /// In en, this message translates to:
  /// **'Kilometres ridden each day, last 7 days: {days}'**
  String simpleRidesWeekSemantics(String days);

  /// Simple mode ride card: estimated fuel cost of the ride.
  ///
  /// In en, this message translates to:
  /// **'Fuel about {amount}'**
  String simpleRidesFuelCost(String amount);

  /// Simple mode ride time, an hour or more.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String simpleRidesDurationHm(int hours, int minutes);

  /// Simple mode ride time, under an hour.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String simpleRidesDurationM(int minutes);

  /// Simple mode Rides tab empty state title.
  ///
  /// In en, this message translates to:
  /// **'No rides yet'**
  String get simpleRidesEmptyTitle;

  /// Simple mode Rides tab empty state body.
  ///
  /// In en, this message translates to:
  /// **'Start a ride and it shows up here with its distance, time and fuel cost.'**
  String get simpleRidesEmptyBody;

  /// Simple mode Rides tab empty state button: starts recording a ride.
  ///
  /// In en, this message translates to:
  /// **'START RIDE'**
  String get simpleRidesStartRide;

  /// Simple mode Rides tab when there is no bike.
  ///
  /// In en, this message translates to:
  /// **'Add your bike first'**
  String get simpleRidesNoBikeTitle;

  /// Simple mode Rides tab when there is no bike.
  ///
  /// In en, this message translates to:
  /// **'Rides are saved to your bike, so add it to start.'**
  String get simpleRidesNoBikeBody;

  /// Simple mode Rides tab button that opens the add-bike form.
  ///
  /// In en, this message translates to:
  /// **'Add bike'**
  String get simpleRidesAddBike;

  /// Simple mode ride detail: distance label.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get simpleRidesDistance;

  /// Simple mode ride detail: ride time label.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get simpleRidesTime;

  /// Simple mode ride detail: top speed label.
  ///
  /// In en, this message translates to:
  /// **'Top speed'**
  String get simpleRidesTopSpeed;

  /// Simple mode ride detail: average speed label.
  ///
  /// In en, this message translates to:
  /// **'Average speed'**
  String get simpleRidesAvgSpeed;

  /// Simple mode ride detail when the ride can't be found.
  ///
  /// In en, this message translates to:
  /// **'This ride isn\'t on this phone.'**
  String get simpleRidesNotFound;

  /// Simple mode Bike tab: maintenance checklist title.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get simpleBikeChecksTitle;

  /// Simple mode Bike tab: a check that isn't due yet.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get simpleBikeCheckOk;

  /// Simple mode Bike tab: button that logs a service as done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get simpleBikeCheckDone;

  /// Simple mode Bike tab: the folded row holding the maintenance checks that aren't due yet; tap to show them.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 check is fine} other{{count} checks are fine}}'**
  String simpleBikeChecksFine(int count);

  /// Simple mode Bike tab when no maintenance checks are tracked.
  ///
  /// In en, this message translates to:
  /// **'No checks set up yet. Tell us when each was last done and we\'ll remind you.'**
  String get simpleBikeSetupBody;

  /// Simple mode Bike tab button that opens maintenance setup.
  ///
  /// In en, this message translates to:
  /// **'Set up maintenance'**
  String get simpleBikeSetupAction;

  /// Simple mode Bike tab: fuel fill-ups title.
  ///
  /// In en, this message translates to:
  /// **'Fuel history'**
  String get simpleBikeFuelTitle;

  /// Simple mode Bike tab when no fuel is logged.
  ///
  /// In en, this message translates to:
  /// **'No fill-ups yet.'**
  String get simpleBikeFuelEmpty;

  /// Simple mode Bike tab button that opens the fuel fill-up form.
  ///
  /// In en, this message translates to:
  /// **'Add fuel'**
  String get simpleBikeAddFuel;

  /// Simple mode Bike tab: litres in one fill-up.
  ///
  /// In en, this message translates to:
  /// **'{litres} L'**
  String simpleBikeFuelLitres(String litres);

  /// Simple mode Bike tab: nearby fuel stations and mechanics title.
  ///
  /// In en, this message translates to:
  /// **'Find nearby'**
  String get simpleBikeNearbyTitle;

  /// Simple mode Bike tab button; uses location only when tapped.
  ///
  /// In en, this message translates to:
  /// **'Find fuel and mechanics near me'**
  String get simpleBikeNearbyAction;

  /// Simple mode Bike tab: nearby fuel stations heading.
  ///
  /// In en, this message translates to:
  /// **'Fuel stations'**
  String get simpleBikeNearbyFuel;

  /// Simple mode Bike tab: nearby mechanics heading.
  ///
  /// In en, this message translates to:
  /// **'Mechanics'**
  String get simpleBikeNearbyGarage;

  /// Simple mode Bike tab when no place of that kind is nearby.
  ///
  /// In en, this message translates to:
  /// **'None found within {distance}.'**
  String simpleBikeNearbyNone(String distance);

  /// Simple mode Bike tab: distance to a nearby place.
  ///
  /// In en, this message translates to:
  /// **'{km} {unit} away'**
  String simpleBikeNearbyDistance(String km, String unit);

  /// Simple mode Bike tab when there is no bike.
  ///
  /// In en, this message translates to:
  /// **'Add your bike first'**
  String get simpleBikeNoBikeTitle;

  /// Simple mode Bike tab when there is no bike.
  ///
  /// In en, this message translates to:
  /// **'Its service checks, fuel and papers show up here.'**
  String get simpleBikeNoBikeBody;

  /// Simple mode Bike tab button that opens the add-bike form.
  ///
  /// In en, this message translates to:
  /// **'Add bike'**
  String get simpleBikeAddBike;

  /// Settings → Your ThrottleIQ: Simple mode (ThrottleEZ) switch title.
  ///
  /// In en, this message translates to:
  /// **'Simple mode'**
  String get simpleModeTitle;

  /// Settings → Your ThrottleIQ: Simple mode switch subtitle.
  ///
  /// In en, this message translates to:
  /// **'Just the basics: big buttons, plain numbers. Turn it off any time to get everything back.'**
  String get simpleModeSubtitle;

  /// Confirm dialog title when turning Simple mode on.
  ///
  /// In en, this message translates to:
  /// **'Switch to Simple mode?'**
  String get simpleModeOnTitle;

  /// Confirm dialog body when turning Simple mode on.
  ///
  /// In en, this message translates to:
  /// **'You\'ll see just the basics. Forums, chat, the ride feed, Places, routes and detailed stats are hidden, not deleted. Turn it off any time in Settings to get them back.'**
  String get simpleModeOnBody;

  /// Confirm button that turns Simple mode on.
  ///
  /// In en, this message translates to:
  /// **'Switch to Simple'**
  String get simpleModeOnAction;

  /// Simple mode bottom-nav label for the Home tab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get simpleModeNavHome;

  /// Simple mode bottom-nav label for the Bike tab.
  ///
  /// In en, this message translates to:
  /// **'Bike'**
  String get simpleModeNavBike;

  /// Snack after turning Simple mode off.
  ///
  /// In en, this message translates to:
  /// **'Full app is back.'**
  String get simpleModeOffSnack;

  /// Settings → Advanced → Your ThrottleIQ, in Simple mode with Community on: replaces the community picker and says what Simple keeps.
  ///
  /// In en, this message translates to:
  /// **'Simple mode keeps People: find riders and follow them. Forums, chat and the ride feed are hidden.'**
  String get simpleModeCommunityPeople;

  /// Settings → Your ThrottleIQ: replaces the Community picker while Simple mode is on.
  ///
  /// In en, this message translates to:
  /// **'Community is hidden in Simple mode.'**
  String get simpleModeCommunityHidden;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Ride running: open it'**
  String get simpleHomeOpenRide;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Add your bike to see your rides, fuel and service in one place.'**
  String get simpleHomeNoBike;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'No fuel added yet. Add your next fill to see what you spend and your mileage.'**
  String get simpleHomeNoFuel;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get simpleHomeThisMonth;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'{unit} ridden'**
  String simpleHomeKmRidden(String unit);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'spent on fuel'**
  String get simpleHomeFuelSpent;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Mileage {kmpl} {unit} · good'**
  String simpleHomeMileageGood(String kmpl, String unit);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Mileage {kmpl} {unit} · okay'**
  String simpleHomeMileageOkay(String kmpl, String unit);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Mileage {kmpl} {unit} · lower than usual'**
  String simpleHomeMileageLow(String kmpl, String unit);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Your usual: {kmpl} {unit}'**
  String simpleHomeMileageAverage(String kmpl, String unit);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Mileage: not enough data yet. Fill the tank full twice to see it.'**
  String get simpleHomeMileageNotEnough;

  /// Simple mode Home tab (#241): one measured full-to-full stretch, so a km/L but no good/low verdict yet.
  ///
  /// In en, this message translates to:
  /// **'Mileage {kmpl} {unit} · one more full tank to judge it'**
  String simpleHomeMileageFirst(String kmpl, String unit);

  /// Simple mode: tooltip and screen-reader label of the red SOS button in every Simple tab's app bar; opens the call-family sheet.
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get simpleHomeHelp;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Emergency'**
  String get simpleHomeHelpTitle;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Call a family contact, or text them where you are. Nothing is sent until you press send in your messages app.'**
  String get simpleHomeHelpBody;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Send my location'**
  String get simpleHomeSendLocation;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'I need help. I\'m here: {link}'**
  String simpleHomeLocationSms(String link);

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t get your location. Check that location is on, then try again.'**
  String get simpleHomeLocationFailed;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your messages app.'**
  String get simpleHomeSmsFailed;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added a family contact yet.'**
  String get simpleHomeNoContacts;

  /// Simple mode Home tab (#241).
  ///
  /// In en, this message translates to:
  /// **'Add a family contact'**
  String get simpleHomeAddContact;

  /// Simple mode Home tab (#241): Help sheet, the emergency contacts failed to load.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your family contacts. Check your internet, then try again.'**
  String get simpleHomeContactsFailed;

  /// Settings → Your ThrottleIQ (app modules).
  ///
  /// In en, this message translates to:
  /// **'Rides aren\'t tracked, so update this now and then to keep service reminders accurate.'**
  String get manualOdometerHint;

  /// Ride-start label before the phone placement chips.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phonePlacementLabel;

  /// Phone placement chip: phone held in a handlebar mount.
  ///
  /// In en, this message translates to:
  /// **'On a mount'**
  String get phonePlacementMount;

  /// Phone placement chip: phone in a trouser or jacket pocket.
  ///
  /// In en, this message translates to:
  /// **'In a pocket'**
  String get phonePlacementPocket;

  /// Phone placement chip: phone in a backpack or tank bag.
  ///
  /// In en, this message translates to:
  /// **'In a bag'**
  String get phonePlacementBag;

  /// Small hint under the phone placement chips.
  ///
  /// In en, this message translates to:
  /// **'Helps the app tell a fall from a bump.'**
  String get phonePlacementHint;

  /// After-ride card title. {time} is a clock time like 9:28 PM.
  ///
  /// In en, this message translates to:
  /// **'Possible fall at {time}'**
  String impactQuestionTitle(String time);

  /// After-ride card question.
  ///
  /// In en, this message translates to:
  /// **'Your phone felt a hard knock and then stopped moving. Did you fall?'**
  String get impactQuestionBody;

  /// Answer: the rider fell or crashed.
  ///
  /// In en, this message translates to:
  /// **'Yes, I fell'**
  String get impactAnswerYes;

  /// Answer: only the phone fell.
  ///
  /// In en, this message translates to:
  /// **'No, my phone fell'**
  String get impactAnswerPhoneFell;

  /// Answer: a pothole, rail crossing or bump.
  ///
  /// In en, this message translates to:
  /// **'No, just a bump'**
  String get impactAnswerBump;

  /// Answer: a jump or landing, no fall.
  ///
  /// In en, this message translates to:
  /// **'No, a jump or landing'**
  String get impactAnswerJump;

  /// Ride cockpit chip: off-road (jumps, trail) mode for crash detection.
  ///
  /// In en, this message translates to:
  /// **'Off-road'**
  String get rideTerrainOffRoad;

  /// Tooltip on the off-road chip.
  ///
  /// In en, this message translates to:
  /// **'Off-road mode: jump landings aren\'t flagged as falls'**
  String get rideTerrainTooltip;

  /// Answer: a hard stop, no fall.
  ///
  /// In en, this message translates to:
  /// **'No, I braked hard'**
  String get impactAnswerHardStop;

  /// Answer: the rider doesn't know.
  ///
  /// In en, this message translates to:
  /// **'Not sure'**
  String get impactAnswerUnsure;

  /// Shown after 'Yes, I fell'; both questions are optional.
  ///
  /// In en, this message translates to:
  /// **'Glad you\'re OK. Two quick questions help the app learn:'**
  String get impactFollowUpTitle;

  /// Follow-up question about injury.
  ///
  /// In en, this message translates to:
  /// **'How bad was it?'**
  String get impactSeverityLabel;

  /// Severity chip.
  ///
  /// In en, this message translates to:
  /// **'No injury'**
  String get impactSeverityNone;

  /// Severity chip.
  ///
  /// In en, this message translates to:
  /// **'Minor injury'**
  String get impactSeverityMinor;

  /// Severity chip.
  ///
  /// In en, this message translates to:
  /// **'Needed medical help'**
  String get impactSeverityMedical;

  /// Follow-up question about the road.
  ///
  /// In en, this message translates to:
  /// **'Road surface'**
  String get impactSurfaceLabel;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Paved'**
  String get surfacePaved;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Broken road'**
  String get surfaceBroken;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Dirt'**
  String get surfaceDirt;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Gravel'**
  String get surfaceGravel;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Wet'**
  String get surfaceWet;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Rail crossing'**
  String get surfaceRailCrossing;

  /// Road surface chip.
  ///
  /// In en, this message translates to:
  /// **'Speed bump'**
  String get surfaceSpeedBump;

  /// Saves the follow-up answers.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get impactSaveAnswer;

  /// Shown after the rider answers.
  ///
  /// In en, this message translates to:
  /// **'Thanks — that helps.'**
  String get impactThanks;

  /// Ride summary button for a fall the app did not detect.
  ///
  /// In en, this message translates to:
  /// **'Report a crash or fall'**
  String get reportCrashAction;

  /// Title of the report-a-crash sheet.
  ///
  /// In en, this message translates to:
  /// **'When did it happen?'**
  String get reportCrashTitle;

  /// Report-a-crash sheet explanation.
  ///
  /// In en, this message translates to:
  /// **'Slide to the moment you fell. It helps the app learn the falls it missed.'**
  String get reportCrashBody;

  /// Snackbar after a crash report is saved.
  ///
  /// In en, this message translates to:
  /// **'Reported. Thank you.'**
  String get reportCrashSaved;

  /// Settings switch title.
  ///
  /// In en, this message translates to:
  /// **'Help improve crash detection'**
  String get crashResearchTitle;

  /// Settings switch subtitle for the research data opt-in.
  ///
  /// In en, this message translates to:
  /// **'Shares your answers about falls and the sensor readings around them, without your name or exact location (only a ~1 km area). Off by default.'**
  String get crashResearchDesc;

  /// Menu item and sheet title for editing a shared ride's photos and caption.
  ///
  /// In en, this message translates to:
  /// **'Edit ride'**
  String get editRide;

  /// Menu item opening the full ride view from a shared ride.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get seeMore;

  /// Menu item / button for deleting a ride.
  ///
  /// In en, this message translates to:
  /// **'Delete ride'**
  String get deleteRide;

  /// Body of the confirm dialog for deleting a shared ride post.
  ///
  /// In en, this message translates to:
  /// **'This only deletes the shared post. Your ride data stays in your history.\n\nTo delete everything about this ride, go to Rides → History → that ride → Delete.'**
  String get deleteSharedPostBody;

  /// Title of the confirm dialog on the ride history screen.
  ///
  /// In en, this message translates to:
  /// **'Delete this ride?'**
  String get deleteRideConfirmTitle;

  /// Body of the confirm dialog on the ride history screen.
  ///
  /// In en, this message translates to:
  /// **'This permanently deletes the ride, its route and stats from your history. Its shared post, if any, is removed too. This can\'t be undone.'**
  String get deleteRideConfirmBody;

  /// Snackbar when saving an edited shared ride fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save changes: {e}'**
  String couldNotSaveChanges(Object e);

  /// Tooltip for the more actions dropdown button on the active ride screen.
  ///
  /// In en, this message translates to:
  /// **'Ride actions'**
  String get rideActionsTooltip;

  /// Menu option to drop a police checkpoint place at the current location.
  ///
  /// In en, this message translates to:
  /// **'Cop checkpoint here'**
  String get copCheckpointHere;

  /// Menu option to mark bike parking location and pause the ride.
  ///
  /// In en, this message translates to:
  /// **'Parking pin'**
  String get parkingPinHere;

  /// Ride menu toggle: lets the screen sleep and lowers GPS accuracy to save battery.
  ///
  /// In en, this message translates to:
  /// **'Battery saver'**
  String get batterySaver;

  /// Menu option to minimize the active ride screen to allow browsing other tabs.
  ///
  /// In en, this message translates to:
  /// **'Minimize'**
  String get minimizeRide;

  /// Bottom sheet option for a temporary 24-hour cop checkpoint.
  ///
  /// In en, this message translates to:
  /// **'Expires in 24 h'**
  String get checkpointExpiresInDay;

  /// Bottom sheet option for a permanent cop checkpoint.
  ///
  /// In en, this message translates to:
  /// **'Permanent'**
  String get checkpointPermanent;

  /// Snackbar shown when a cop checkpoint is successfully saved.
  ///
  /// In en, this message translates to:
  /// **'Checkpoint saved'**
  String get checkpointSaved;

  /// Snackbar shown when saving a cop checkpoint fails.
  ///
  /// In en, this message translates to:
  /// **'Could not save checkpoint'**
  String get checkpointSaveFailed;

  /// Snackbar shown when trying to drop a pin or checkpoint without a GPS fix.
  ///
  /// In en, this message translates to:
  /// **'No GPS fix yet'**
  String get noGpsFixYet;

  /// Strip shown when a ride is recording while minimized.
  ///
  /// In en, this message translates to:
  /// **'Recording ride · {distance} · {duration}'**
  String rideRecordingBar(String distance, String duration);

  /// Strip shown when a ride is paused while minimized.
  ///
  /// In en, this message translates to:
  /// **'Ride paused · {distance} · {duration}'**
  String ridePausedBar(String distance, String duration);

  /// Button on the minimized ride bar to navigate to the parked bike.
  ///
  /// In en, this message translates to:
  /// **'Directions to bike'**
  String get directionsToBike;

  /// When a temporary rider report (cop checkpoint) was made.
  ///
  /// In en, this message translates to:
  /// **'Reported {time}'**
  String placeReportedAt(String time);

  /// Hours until a temporary cop checkpoint report expires.
  ///
  /// In en, this message translates to:
  /// **'expires in {hours} h'**
  String placeExpiresInHours(int hours);

  /// Shown after 'Reported …' once a temporary cop checkpoint has expired.
  ///
  /// In en, this message translates to:
  /// **'expired'**
  String get placeReportExpired;

  /// Settings row: places kept on the phone from rides.
  ///
  /// In en, this message translates to:
  /// **'Offline places'**
  String get placesCacheTitle;

  /// Settings row subtitle for the offline places cache.
  ///
  /// In en, this message translates to:
  /// **'Fuel pumps, garages and other places saved on this phone from your rides, so they load without data.'**
  String get placesCacheSubtitle;

  /// Button that empties the offline places cache.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get placesCacheClear;

  /// Snackbar after the offline places cache is emptied.
  ///
  /// In en, this message translates to:
  /// **'Saved places cleared'**
  String get placesCacheCleared;

  /// Snackbar when emptying the offline places cache fails.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t clear saved places'**
  String get placesCacheClearFailed;

  /// Button on the new-post page and in the group picker that publishes the post.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get forumShare;

  /// Title of the sheet that picks which groups a new post goes to.
  ///
  /// In en, this message translates to:
  /// **'Share to groups'**
  String get forumShareToGroupsTitle;

  /// Explains the group picker: the master group always gets the post.
  ///
  /// In en, this message translates to:
  /// **'Every post appears in All Riders. You can also pick up to {max} groups.'**
  String forumShareAllRidersNote(int max);

  /// Name of the master forum group that shows every post from every group.
  ///
  /// In en, this message translates to:
  /// **'All Riders'**
  String get allRidersGroup;

  /// Subtitle of the All Riders group on the forums hub.
  ///
  /// In en, this message translates to:
  /// **'Every post from every group'**
  String get allRidersGroupSubtitle;

  /// Name of the forum where only the ThrottleIQ team posts announcements.
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ Notice Board'**
  String get noticeBoard;

  /// Subtitle of the notice board on the forums hub.
  ///
  /// In en, this message translates to:
  /// **'Official updates from the ThrottleIQ team'**
  String get noticeBoardSubtitle;

  /// Label on the newest notice board post, pinned at the top of the Pulse feed.
  ///
  /// In en, this message translates to:
  /// **'Pinned notice'**
  String get pinnedNotice;

  /// Small label on the rider's own ride comment, forum post or reply that is saved on the phone but not uploaded yet (offline or database over quota), so others can't see it yet.
  ///
  /// In en, this message translates to:
  /// **'Waiting to upload'**
  String get waitingToUpload;

  /// Group picker section: the rider's garage and followed forums.
  ///
  /// In en, this message translates to:
  /// **'Your groups'**
  String get forumShareYourGroups;

  /// How many groups are picked out of the maximum.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} groups'**
  String forumShareCount(int count, int max);

  /// Settings row and screen title for less-used settings.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get advancedSettingsTitle;

  /// Settings → Advanced row subtitle: what is inside.
  ///
  /// In en, this message translates to:
  /// **'App parts, offline data, research and the Indriyo mirror'**
  String get advancedSettingsSubtitle;

  /// Settings → Advanced: section heading for the Indriyo rear-camera mirror.
  ///
  /// In en, this message translates to:
  /// **'Indriyo mirror'**
  String get indriyoSection;

  /// Settings → Advanced → Indriyo: what pairing the camera gives the rider.
  ///
  /// In en, this message translates to:
  /// **'Pair the Indriyo rear camera to see a rear-view mirror while you ride. It gives no alerts.'**
  String get indriyoDescription;

  /// Switch that turns the Indriyo mirror on for this phone.
  ///
  /// In en, this message translates to:
  /// **'Use Indriyo'**
  String get indriyoEnableTitle;

  /// Subtitle of the Use Indriyo switch.
  ///
  /// In en, this message translates to:
  /// **'Adds a mirror button to the ride screen'**
  String get indriyoEnableSubtitle;

  /// Numbered pairing steps; keep the line breaks and Western digits.
  ///
  /// In en, this message translates to:
  /// **'1. Turn the Indriyo camera on.\n2. Join its Wi-Fi in your phone\'s Wi-Fi settings.\n3. Tap Test connection.'**
  String get indriyoPairingSteps;

  /// Text field label: the camera's video stream URL.
  ///
  /// In en, this message translates to:
  /// **'Camera stream address'**
  String get indriyoStreamUrlLabel;

  /// Button: checks the camera answers at the stream address.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get indriyoTestConnection;

  /// Button label while the connection test runs.
  ///
  /// In en, this message translates to:
  /// **'Testing…'**
  String get indriyoTesting;

  /// Shown when the connection test reached the camera.
  ///
  /// In en, this message translates to:
  /// **'Camera found. Indriyo is paired.'**
  String get indriyoConnected;

  /// Shown when the connection test could not reach the camera.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the camera. Check that you\'re on its Wi-Fi and the address is right.'**
  String get indriyoNotConnected;

  /// Error under the stream address field when it is not an http(s) URL.
  ///
  /// In en, this message translates to:
  /// **'Enter an address that starts with http:// or https://'**
  String get indriyoInvalidUrl;

  /// Switch: show simulated traffic instead of the camera.
  ///
  /// In en, this message translates to:
  /// **'Demo mode'**
  String get indriyoSimulationTitle;

  /// Subtitle of the Demo mode switch; warns the alerts are fake.
  ///
  /// In en, this message translates to:
  /// **'Shows made-up traffic and alerts instead of the camera. Only for trying the mirror out.'**
  String get indriyoSimulationSubtitle;

  /// Abbreviation for kilometres
  ///
  /// In en, this message translates to:
  /// **'km'**
  String get unitDistanceKm;

  /// Abbreviation for miles
  ///
  /// In en, this message translates to:
  /// **'mi'**
  String get unitDistanceMi;

  /// Analytics chart title: fuel cost per mile in imperial mode.
  ///
  /// In en, this message translates to:
  /// **'Fuel cost per mile'**
  String get chartFuelCostPerMile;

  /// SnackBar when the rider tries to add a contact past the cap.
  ///
  /// In en, this message translates to:
  /// **'You can add up to {max} emergency contacts. Remove one to add another.'**
  String emergencyContactsLimitReached(int max);

  /// Inline warning shown when a rider already has more than the maximum number of emergency contacts.
  ///
  /// In en, this message translates to:
  /// **'Only {max} emergency contacts will be alerted. Remove extra contacts so only the people you choose stay listed.'**
  String emergencyContactsOverLimitNote(int max);

  /// Screen-reader label of a card in the Riding Now strip.
  ///
  /// In en, this message translates to:
  /// **'{name}, live group ride, {count} riding. Open'**
  String liveGroupRideCardSemantics(String name, int count);

  /// Title of the confirm dialog shown when a rider taps a group-ride invite notification.
  ///
  /// In en, this message translates to:
  /// **'Join {name}\'s ride?'**
  String groupRideInviteConfirmTitle(String name);

  /// Body of the group-ride invite confirm dialog: says the rider's live location will be shared.
  ///
  /// In en, this message translates to:
  /// **'Joining shares your live location with {name} and everyone else on this ride while the group map is open. Only join riders you know. Your own ride starts recording too.'**
  String groupRideInviteConfirmBody(String name);

  /// Title of the one-time consent dialog on the group ride map before this device publishes its position.
  ///
  /// In en, this message translates to:
  /// **'Share your live location?'**
  String get groupRideShareLocationTitle;

  /// Body of the group ride map's location-sharing consent dialog.
  ///
  /// In en, this message translates to:
  /// **'Everyone on this ride, including its organiser, will see where you are while this map is open. If you don\'t share, you can still see the group.'**
  String get groupRideShareLocationBody;

  /// Banner on the group ride map after the rider declined to share their location.
  ///
  /// In en, this message translates to:
  /// **'You\'re not sharing your location, so the group can\'t see you. You can still see them.'**
  String get groupRideNotSharingLocation;

  /// Title of the confirm dialog before a follow link or scanned QR code follows a rider.
  ///
  /// In en, this message translates to:
  /// **'Follow {name}?'**
  String followLinkConfirmTitle(String name);

  /// Body of the follow-link confirm dialog: explains what following can expose.
  ///
  /// In en, this message translates to:
  /// **'Only follow riders you know. If they follow you back, they can see the rides and profile details you share with mutual followers.'**
  String get followLinkConfirmBody;

  /// Shown when a follow link's rider profile can't be read (private or offline), so no follow was written.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this rider\'s profile, so nobody was followed. Check your connection, or find them in Search.'**
  String get followLinkUnavailable;

  /// Link on the maintenance screen to service history, running costs, fuel log and paperwork.
  ///
  /// In en, this message translates to:
  /// **'History, costs & papers'**
  String get maintRecordsTitle;

  /// Label above the theme dropdown in Settings → Appearance.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSection;

  /// Sub-line under the Theme section header.
  ///
  /// In en, this message translates to:
  /// **'Colours, type and corners for the whole app.'**
  String get themeDescription;

  /// Theme name: lime and magenta on carbon black. The default.
  ///
  /// In en, this message translates to:
  /// **'Dark Classic'**
  String get themeDarkClassicLabel;

  /// Theme name: Neo (race red, condensed type) on a light base.
  ///
  /// In en, this message translates to:
  /// **'Neo White'**
  String get themeNeoWhiteLabel;

  /// Theme name: Neo (race red, condensed type) on a dark base.
  ///
  /// In en, this message translates to:
  /// **'Neo Dark'**
  String get themeNeoDarkLabel;

  /// Theme name: 70s race-poster look, mustard and rust on light.
  ///
  /// In en, this message translates to:
  /// **'Retro White'**
  String get themeRetroWhiteLabel;

  /// Theme name: warm white paper, ink and blue, magazine-like.
  ///
  /// In en, this message translates to:
  /// **'White Editorial'**
  String get themeWhiteEditorialLabel;

  /// Settings row that opens the batch ride export sheet.
  ///
  /// In en, this message translates to:
  /// **'Batch export rides'**
  String get batchExportTitle;

  /// Subtitle of the batch export settings row.
  ///
  /// In en, this message translates to:
  /// **'Many rides as one GPX + one JSON, for spreadsheets or AI'**
  String get batchExportSubtitle;

  /// Bike filter option that includes every bike.
  ///
  /// In en, this message translates to:
  /// **'All bikes'**
  String get batchExportAllBikes;

  /// Date filter button label when no range is picked.
  ///
  /// In en, this message translates to:
  /// **'Any date'**
  String get batchExportAnyDate;

  /// Field: skip rides shorter than this many km.
  ///
  /// In en, this message translates to:
  /// **'Min km'**
  String get batchExportMinKm;

  /// Field: skip rides longer than this many km.
  ///
  /// In en, this message translates to:
  /// **'Max km'**
  String get batchExportMaxKm;

  /// Button that runs the batch export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get batchExportAction;

  /// Snackbar when the batch export filters match nothing.
  ///
  /// In en, this message translates to:
  /// **'No finished rides match these filters'**
  String get batchExportNoRides;

  /// Empty state of the Forums feed and the Brands board.
  ///
  /// In en, this message translates to:
  /// **'No posts yet. Tap Post to start one!'**
  String get forumsFeedEmpty;

  /// Topic board that shows posts from every brand's forums.
  ///
  /// In en, this message translates to:
  /// **'Brands'**
  String get boardBrands;

  /// Floating button on the Forums page that opens the new-post screen.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get forumPostButton;

  /// Post type chip: something else; points the rider at the topic field.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get forumPostTypeOthers;

  /// Hint in the new-post topic search field.
  ///
  /// In en, this message translates to:
  /// **'Search topics, e.g. Yamaha or oil'**
  String get forumTopicSearchHint;

  /// Label above the topic suggestion chips on the new-post screen.
  ///
  /// In en, this message translates to:
  /// **'Suggested'**
  String get forumSuggested;

  /// Note under the topics on the new-post screen.
  ///
  /// In en, this message translates to:
  /// **'Every post shows in the Forums feed, with or without a topic.'**
  String get forumEveryPostInFeed;

  /// Label above the topic picker on the new-post screen.
  ///
  /// In en, this message translates to:
  /// **'Topics (up to {max})'**
  String forumTopicsLabel(int max);

  /// Heading of the goal picker in onboarding and the /goals screen.
  ///
  /// In en, this message translates to:
  /// **'What do you want from ThrottleIQ?'**
  String get goalsTitle;

  /// Subtitle under the goal picker heading.
  ///
  /// In en, this message translates to:
  /// **'Pick what you need. You can turn the rest on later.'**
  String get goalsSubtitle;

  /// Goal picker checkbox title for ride tracking.
  ///
  /// In en, this message translates to:
  /// **'Track my rides'**
  String get goalTracking;

  /// Goal picker checkbox description for ride tracking.
  ///
  /// In en, this message translates to:
  /// **'Automatic ride tracking, ride stats and tips to ride better'**
  String get goalTrackingDesc;

  /// Goal picker locked checkbox title for maintenance.
  ///
  /// In en, this message translates to:
  /// **'Maintenance & running costs'**
  String get goalMaintenance;

  /// Goal picker locked checkbox description for maintenance.
  ///
  /// In en, this message translates to:
  /// **'Service reminders, fuel and daily cost'**
  String get goalMaintenanceDesc;

  /// Goal picker locked checkbox title for family live sharing.
  ///
  /// In en, this message translates to:
  /// **'Share rides live with family'**
  String get goalFamily;

  /// Goal picker locked checkbox description for family live sharing.
  ///
  /// In en, this message translates to:
  /// **'Set a password in Settings > Advanced to get a link that shows where you are'**
  String get goalFamilyDesc;

  /// Goal picker checkbox title for full community features.
  ///
  /// In en, this message translates to:
  /// **'Connect with riders'**
  String get goalConnect;

  /// Goal picker checkbox description for full community features.
  ///
  /// In en, this message translates to:
  /// **'Ride feed, chat and group rides'**
  String get goalConnectDesc;

  /// Goal picker checkbox title for forums.
  ///
  /// In en, this message translates to:
  /// **'Get help with bike problems'**
  String get goalHelp;

  /// Goal picker checkbox description for forums.
  ///
  /// In en, this message translates to:
  /// **'Ask and answer in the forums'**
  String get goalHelpDesc;

  /// Goal picker checkbox title for places.
  ///
  /// In en, this message translates to:
  /// **'Rate local garages & pumps'**
  String get goalLocal;

  /// Goal picker checkbox description for places.
  ///
  /// In en, this message translates to:
  /// **'See and rate places near you'**
  String get goalLocalDesc;

  /// Trailing badge on locked always-included goal picker items.
  ///
  /// In en, this message translates to:
  /// **'Always included'**
  String get goalAlwaysIncluded;

  /// Footnote above the continue button in the goal picker.
  ///
  /// In en, this message translates to:
  /// **'Nothing is deleted. Change this anytime in Settings → Advanced.'**
  String get goalsFootnote;

  /// Primary button in the goal picker when at least one goal is ticked.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get goalsContinue;

  /// Primary button in the goal picker when no optional goals are ticked.
  ///
  /// In en, this message translates to:
  /// **'Continue with maintenance only'**
  String get goalsContinueMaintenanceOnly;

  /// Title of the first timed offer dialog to turn on disabled modules.
  ///
  /// In en, this message translates to:
  /// **'Want more from ThrottleIQ?'**
  String get offerTitle1;

  /// Title of the second timed offer dialog to turn on disabled modules.
  ///
  /// In en, this message translates to:
  /// **'Still riding light?'**
  String get offerTitle2;

  /// Body text of the timed offer dialog.
  ///
  /// In en, this message translates to:
  /// **'These parts are off. Tick what you\'d like to turn on.'**
  String get offerBody;

  /// Confirm button in the timed offer dialog.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get offerTurnOn;

  /// Dismiss button in the first timed offer dialog.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get offerNotNow;

  /// Snooze button in the second timed offer dialog.
  ///
  /// In en, this message translates to:
  /// **'Remind me in a week'**
  String get offerRemindWeek;

  /// Opt-out button in the second timed offer dialog.
  ///
  /// In en, this message translates to:
  /// **'Don\'t ask again'**
  String get offerDontAskAgain;

  /// Question shown in the periodic odometer check bottom sheet.
  ///
  /// In en, this message translates to:
  /// **'Is {reading} still right?'**
  String odometerCheckQuestion(String reading);

  /// Subtitle in the odometer check sheet showing auto-tracked distance added since the last check.
  ///
  /// In en, this message translates to:
  /// **'Includes {delta} from auto-detected trips since last check'**
  String odometerCheckCreditsNote(String delta);

  /// Fallback subtitle in the odometer check sheet when no auto-detected distance was added.
  ///
  /// In en, this message translates to:
  /// **'Confirm your bike\'s reading so maintenance countdowns stay accurate.'**
  String get odometerCheckPromptHint;

  /// Primary confirm button in the odometer check sheet.
  ///
  /// In en, this message translates to:
  /// **'Yes, right'**
  String get odometerCheckYesRight;

  /// Secondary button in the odometer check sheet that opens odometer sync.
  ///
  /// In en, this message translates to:
  /// **'Fix it'**
  String get odometerCheckFixIt;

  /// Dismiss button in the odometer check sheet that snoozes the prompt for 24 hours.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get odometerCheckNotNow;

  /// Snackbar confirmation shown after confirming the current odometer reading.
  ///
  /// In en, this message translates to:
  /// **'Odometer confirmed'**
  String get odometerConfirmedToast;

  /// Where spend goes: costed notes and done to-dos.
  ///
  /// In en, this message translates to:
  /// **'Other (notes and to-dos)'**
  String get spendOther;

  /// PDF row label.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get serviceRecordOther;

  /// Notes card title on the maintenance page.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get bikeNotesTitle;

  /// Opens the notes sheet.
  ///
  /// In en, this message translates to:
  /// **'All notes'**
  String get bikeNotesAll;

  /// Empty Notes card.
  ///
  /// In en, this message translates to:
  /// **'Jot down a note or a to-do for this bike.'**
  String get bikeNotesCardEmpty;

  /// Empty notes list in the sheet.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get bikeNotesEmpty;

  /// Kind chip: a free-text note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get bikeNotesNote;

  /// Kind chip: a to-do.
  ///
  /// In en, this message translates to:
  /// **'To-do'**
  String get bikeNotesTodo;

  /// Text field hint.
  ///
  /// In en, this message translates to:
  /// **'What do you want to remember?'**
  String get bikeNotesTextHint;

  /// Cost field hint. {currency} is a symbol such as ₱.
  ///
  /// In en, this message translates to:
  /// **'Cost in {currency} (optional)'**
  String bikeNotesCostHint(String currency);

  /// Pin switch label.
  ///
  /// In en, this message translates to:
  /// **'Pin to the maintenance page'**
  String get bikeNotesPin;

  /// Add button.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get bikeNotesAdd;

  /// Save button when editing.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get bikeNotesSave;

  /// Delete action tooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get bikeNotesDelete;

  /// Odometer field label in the visit logger when the page unit is miles.
  ///
  /// In en, this message translates to:
  /// **'Odometer (mi) *'**
  String get odometerMi;

  /// Chip that resets the visit odometer to the bike's current reading.
  ///
  /// In en, this message translates to:
  /// **'Current ({value})'**
  String odometerCurrentChip(String value);

  /// Remind-me-later choice on the up-next card.
  ///
  /// In en, this message translates to:
  /// **'3 days'**
  String get snoozeThreeDays;

  /// Remind-me-later choice on the up-next card.
  ///
  /// In en, this message translates to:
  /// **'1 week'**
  String get snoozeOneWeek;

  /// Remind-me-later choice: hide until the odometer has moved this far, e.g. 'After 500 km'.
  ///
  /// In en, this message translates to:
  /// **'After {distance}'**
  String snoozeAfterDistance(String distance);

  /// Snackbar after a distance snooze.
  ///
  /// In en, this message translates to:
  /// **'OK, it\'ll be back after {distance}.'**
  String snoozedForDistance(String distance);

  /// Pill on a service schedule read off the maker's owner's manual; region is a market code like BD or IN.
  ///
  /// In en, this message translates to:
  /// **'From the {brand} manual ({region})'**
  String scheduleFromManual(String brand, String region);

  /// Subtitle of the Adapt to my riding switch while it is on.
  ///
  /// In en, this message translates to:
  /// **'Estimate: shortens intervals for dust/stop-and-go, not from the manual'**
  String get maintAdaptEstimate;

  /// Link on a bike's maintenance page to that bike's ride list.
  ///
  /// In en, this message translates to:
  /// **'Rides on this bike'**
  String get ridesOnThisBike;

  /// Heading in maintenance setup for a used bike: history of other wear items.
  ///
  /// In en, this message translates to:
  /// **'What else do you know?'**
  String get setupHistoryLabel;

  /// Explains the history answers under setupHistoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Leave the fields blank if it was just done. Anything you don\'t know is listed for you to check.'**
  String get setupHistoryHelper;

  /// Choice chip: this maintenance item was done at some earlier time.
  ///
  /// In en, this message translates to:
  /// **'Done before'**
  String get setupHistoryDone;

  /// Choice chip: the bike does not have this part, stop tracking it.
  ///
  /// In en, this message translates to:
  /// **'Not on my bike'**
  String get setupHistoryNotFitted;

  /// ThrottleX benchmark analytics: leanGaugesAction
  ///
  /// In en, this message translates to:
  /// **'Lean & G gauges'**
  String get leanGaugesAction;

  /// Settings, voice coach: voiceCoachSubtitle
  ///
  /// In en, this message translates to:
  /// **'Spoken warnings while you ride'**
  String get voiceCoachSubtitle;

  /// Settings, voice coach: voiceCoachOverspeed
  ///
  /// In en, this message translates to:
  /// **'Overspeed, at your limit above'**
  String get voiceCoachOverspeed;

  /// Settings, voice coach: voiceCoachLean
  ///
  /// In en, this message translates to:
  /// **'Lean angle'**
  String get voiceCoachLean;

  /// Settings, voice coach: voiceCoachFatigue
  ///
  /// In en, this message translates to:
  /// **'Fatigue: time for a break'**
  String get voiceCoachFatigue;

  /// ThrottleX benchmark analytics: voiceCoachAction
  ///
  /// In en, this message translates to:
  /// **'Voice coach'**
  String get voiceCoachAction;

  /// ThrottleX benchmark analytics: lapTimerAction
  ///
  /// In en, this message translates to:
  /// **'Lap timer (line here)'**
  String get lapTimerAction;

  /// ThrottleX benchmark analytics: leanEstimateLabel
  ///
  /// In en, this message translates to:
  /// **'LEAN (EST.)'**
  String get leanEstimateLabel;

  /// ThrottleX benchmark analytics: gForceLabel
  ///
  /// In en, this message translates to:
  /// **'G-FORCE'**
  String get gForceLabel;

  /// ThrottleX benchmark analytics: gForcePeakLabel
  ///
  /// In en, this message translates to:
  /// **'PEAK G'**
  String get gForcePeakLabel;

  /// ThrottleX benchmark analytics: lapWaiting
  ///
  /// In en, this message translates to:
  /// **'Lap timer: ride back past this point to finish a lap'**
  String get lapWaiting;

  /// ThrottleX benchmark analytics: lapStatus
  ///
  /// In en, this message translates to:
  /// **'Lap {count} · last {last} · best {best}'**
  String lapStatus(int count, String last, String best);

  /// ThrottleX benchmark analytics: coachOverspeed
  ///
  /// In en, this message translates to:
  /// **'Overspeed. Slow down.'**
  String get coachOverspeed;

  /// ThrottleX benchmark analytics: coachTakeABreak
  ///
  /// In en, this message translates to:
  /// **'You have been riding a while. Take a break.'**
  String get coachTakeABreak;

  /// ThrottleX benchmark analytics: coachLeanMilestone
  ///
  /// In en, this message translates to:
  /// **'{deg} degrees of lean.'**
  String coachLeanMilestone(int deg);

  /// ThrottleX benchmark analytics: leanLeftShort
  ///
  /// In en, this message translates to:
  /// **'left'**
  String get leanLeftShort;

  /// ThrottleX benchmark analytics: leanRightShort
  ///
  /// In en, this message translates to:
  /// **'right'**
  String get leanRightShort;

  /// ThrottleX benchmark analytics: replayLeanAndG
  ///
  /// In en, this message translates to:
  /// **'Lean {deg}° {side} · {g} g'**
  String replayLeanAndG(String deg, String side, String g);

  /// ThrottleX benchmark analytics: analysisCorneringTitle
  ///
  /// In en, this message translates to:
  /// **'Cornering and G-force'**
  String get analysisCorneringTitle;

  /// ThrottleX benchmark analytics: analysisMaxLean
  ///
  /// In en, this message translates to:
  /// **'Max lean (estimate)'**
  String get analysisMaxLean;

  /// ThrottleX benchmark analytics: analysisLeanLeftRight
  ///
  /// In en, this message translates to:
  /// **'Lean left / right'**
  String get analysisLeanLeftRight;

  /// ThrottleX benchmark analytics: analysisPeakLateral
  ///
  /// In en, this message translates to:
  /// **'Peak cornering'**
  String get analysisPeakLateral;

  /// ThrottleX benchmark analytics: analysisPeakBrake
  ///
  /// In en, this message translates to:
  /// **'Peak braking'**
  String get analysisPeakBrake;

  /// ThrottleX benchmark analytics: analysisPeakAccel
  ///
  /// In en, this message translates to:
  /// **'Peak acceleration'**
  String get analysisPeakAccel;

  /// ThrottleX benchmark analytics: analysisSpeedMixTitle
  ///
  /// In en, this message translates to:
  /// **'Speed mix (time · distance)'**
  String get analysisSpeedMixTitle;

  /// ThrottleX benchmark analytics: speedBandStopped
  ///
  /// In en, this message translates to:
  /// **'Stopped (under 5 km/h)'**
  String get speedBandStopped;

  /// speedBandStopped for a rider on miles.
  ///
  /// In en, this message translates to:
  /// **'Stopped (under 3 mph)'**
  String get speedBandStoppedMph;

  /// ThrottleX benchmark analytics: speedBandUrban
  ///
  /// In en, this message translates to:
  /// **'Urban ({from}–{to})'**
  String speedBandUrban(int from, int to);

  /// ThrottleX benchmark analytics: speedBandBrisk
  ///
  /// In en, this message translates to:
  /// **'Brisk ({from}–{to})'**
  String speedBandBrisk(int from, int to);

  /// ThrottleX benchmark analytics: speedBandHighway
  ///
  /// In en, this message translates to:
  /// **'Fast ({from}+)'**
  String speedBandHighway(int from);

  /// ThrottleX benchmark analytics: analysisCornersTitle
  ///
  /// In en, this message translates to:
  /// **'Corners (estimate)'**
  String get analysisCornersTitle;

  /// ThrottleX benchmark analytics: analysisCornersTotal
  ///
  /// In en, this message translates to:
  /// **'Corners'**
  String get analysisCornersTotal;

  /// ThrottleX benchmark analytics: analysisCornersLeftRight
  ///
  /// In en, this message translates to:
  /// **'Left / right'**
  String get analysisCornersLeftRight;

  /// ThrottleX benchmark analytics: analysisCornersPerKm
  ///
  /// In en, this message translates to:
  /// **'Corners per {unit}'**
  String analysisCornersPerKm(String unit);

  /// ThrottleX benchmark analytics: analysisLeaningShare
  ///
  /// In en, this message translates to:
  /// **'Moving time spent leaning'**
  String get analysisLeaningShare;

  /// ThrottleX benchmark analytics: analysisLongestTurn
  ///
  /// In en, this message translates to:
  /// **'Longest turn'**
  String get analysisLongestTurn;

  /// ThrottleX benchmark analytics: analysisTrailBrake
  ///
  /// In en, this message translates to:
  /// **'Hard braking while leaned over'**
  String get analysisTrailBrake;

  /// ThrottleX benchmark analytics: analysisSkillsTitle
  ///
  /// In en, this message translates to:
  /// **'Riding skills (estimate)'**
  String get analysisSkillsTitle;

  /// ThrottleX benchmark analytics: skillBraking
  ///
  /// In en, this message translates to:
  /// **'Braking'**
  String get skillBraking;

  /// ThrottleX benchmark analytics: skillThrottle
  ///
  /// In en, this message translates to:
  /// **'Throttle'**
  String get skillThrottle;

  /// ThrottleX benchmark analytics: skillCornering
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get skillCornering;

  /// ThrottleX benchmark analytics: skillPace
  ///
  /// In en, this message translates to:
  /// **'Steadiness'**
  String get skillPace;

  /// ThrottleX benchmark analytics: skillSpeed
  ///
  /// In en, this message translates to:
  /// **'Speed discipline'**
  String get skillSpeed;

  /// ThrottleX benchmark analytics: analysisPer100Title
  ///
  /// In en, this message translates to:
  /// **'Events per 100 {unit}'**
  String analysisPer100Title(String unit);

  /// ThrottleX benchmark analytics: analysisClimbTitle
  ///
  /// In en, this message translates to:
  /// **'Climbing'**
  String get analysisClimbTitle;

  /// ThrottleX benchmark analytics: analysisMaxGrade
  ///
  /// In en, this message translates to:
  /// **'Steepest climb'**
  String get analysisMaxGrade;

  /// ThrottleX benchmark analytics: analysisClimbRate
  ///
  /// In en, this message translates to:
  /// **'Climb rate'**
  String get analysisClimbRate;

  /// ThrottleX benchmark analytics: analysisJamCostTitle
  ///
  /// In en, this message translates to:
  /// **'Traffic jam cost (estimate)'**
  String get analysisJamCostTitle;

  /// ThrottleX benchmark analytics: analysisJamFuel
  ///
  /// In en, this message translates to:
  /// **'Fuel burned standing still'**
  String get analysisJamFuel;

  /// ThrottleX benchmark analytics: analysisJamMoney
  ///
  /// In en, this message translates to:
  /// **'Cost'**
  String get analysisJamMoney;

  /// ThrottleX benchmark analytics: chartLeanBalance
  ///
  /// In en, this message translates to:
  /// **'Left/right lean balance'**
  String get chartLeanBalance;

  /// ThrottleX benchmark analytics: chartSpeedByHour
  ///
  /// In en, this message translates to:
  /// **'Moving speed by start hour'**
  String get chartSpeedByHour;

  /// ThrottleX benchmark analytics: insightFastestHour
  ///
  /// In en, this message translates to:
  /// **'Fastest when you start at {fast}, slowest at {slow}'**
  String insightFastestHour(String fast, String slow);

  /// ThrottleX benchmark analytics: chartHarshPer100Km
  ///
  /// In en, this message translates to:
  /// **'Harsh events per 100 km'**
  String get chartHarshPer100Km;

  /// ThrottleX benchmark analytics: sensorCheckAction
  ///
  /// In en, this message translates to:
  /// **'Check sensors'**
  String get sensorCheckAction;

  /// ThrottleX benchmark analytics: sensorCheckScore
  ///
  /// In en, this message translates to:
  /// **'Sensor health {score}/100'**
  String sensorCheckScore(int score);

  /// ThrottleX benchmark analytics: sensorCheckNoGps
  ///
  /// In en, this message translates to:
  /// **'No GPS fix. Check location permission and go outdoors.'**
  String get sensorCheckNoGps;

  /// ThrottleX benchmark analytics: sensorCheckGps
  ///
  /// In en, this message translates to:
  /// **'GPS accurate to {meters} m'**
  String sensorCheckGps(int meters);

  /// ThrottleX benchmark analytics: sensorCheckImuOk
  ///
  /// In en, this message translates to:
  /// **'Motion sensor working'**
  String get sensorCheckImuOk;

  /// ThrottleX benchmark analytics: sensorCheckImuMissing
  ///
  /// In en, this message translates to:
  /// **'No motion sensor readings'**
  String get sensorCheckImuMissing;

  /// ThrottleX benchmark analytics: sensorCheckBatteryOk
  ///
  /// In en, this message translates to:
  /// **'Battery settings allow background recording'**
  String get sensorCheckBatteryOk;

  /// ThrottleX benchmark analytics: sensorCheckBatteryLimited
  ///
  /// In en, this message translates to:
  /// **'Battery optimisation may stop background recording'**
  String get sensorCheckBatteryLimited;

  /// ThrottleX benchmark analytics: exportKmlAction
  ///
  /// In en, this message translates to:
  /// **'KML (Google Earth)'**
  String get exportKmlAction;

  /// ThrottleX benchmark analytics: exportPdfAction
  ///
  /// In en, this message translates to:
  /// **'PDF report'**
  String get exportPdfAction;

  /// ThrottleX benchmark analytics: rideReportTitle
  ///
  /// In en, this message translates to:
  /// **'ThrottleIQ ride report'**
  String get rideReportTitle;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Precise location is off. Turn it on in Settings to record a ride.'**
  String get recordingPreciseLocationOff;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Ride recording'**
  String get autoTrackingChannelName;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Shown while ThrottleIQ records a ride or watches for one.'**
  String get autoTrackingChannelDesc;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Watching for rides'**
  String get autoTrackingWatchingNotification;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'NO CAMERA SIGNAL'**
  String get indriyoNoSignal;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'MIRROR ONLY - NO ALERTS'**
  String get indriyoMirrorOnly;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Get ThrottleIQ: {link}'**
  String statsShareGetApp(String link);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Remove {name} from this ride?'**
  String groupRideRemoveRiderTitle(String name);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'They stop seeing where the group is, and can\'t rejoin this ride with the code.'**
  String get groupRideRemoveRiderBody;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'End group ride for everyone?'**
  String get groupRideEndForAllTitle;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'You started this ride, so leaving ends it for the whole group and the ride code stops working. Your own ride recording keeps running.'**
  String get groupRideEndForAllBody;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{name} started following you'**
  String notifFollowedYou(String name);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{name} invited you to ride together'**
  String notifInvitedToRide(String name);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{name} joined your ride'**
  String notifJoinedYourRide(String name);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get feedLiveBadge;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{count} riding'**
  String feedRidingCount(int count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Delete reply?'**
  String get deleteReplyQuestion;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 reply} other{{count} replies}}'**
  String forumReplyCount(int count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Place added'**
  String get placeAdded;

  /// Red button that dials the public emergency number, e.g. 999
  ///
  /// In en, this message translates to:
  /// **'Call {number} (emergency)'**
  String simpleHomeCallEmergency(String number);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'I need help. My last known location, {minutes} min old: {link}'**
  String simpleHomeLocationSmsStale(String minutes, String link);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'What we store, who sees it, and how to delete it'**
  String get privacyPolicySubtitle;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the community rules and the privacy policy.'**
  String get byContinuingYouAgree;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'If {email} has an account, a password reset link is on its way. Check your inbox and spam folder.'**
  String passwordResetSent(String email);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone. You may be asked to sign in again.\n\nDeleted now: your sign-in, everything on this phone, and your cloud rides and GPS tracks, shared rides, bikes, maintenance and fuel logs, saved routes, emergency contacts, medical card, follows, notifications and live links. Your profile is hidden.\n\nNot deleted now: forum posts and replies, comments, reviews, places, messages, group rides, uploaded photos, crash records, badges, and your profile and username records. These, and anything that could not be removed just now, are deleted by hand within 30 days when you email hello@blankframe.tech from the address you signed up with.'**
  String get deleteAccountExplain;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Send the report to {email}.'**
  String bugReportSendTo(String email);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get timeAgoJustNow;

  /// Age of a rider's position on the group ride map, under a minute.
  ///
  /// In en, this message translates to:
  /// **'{count}s ago'**
  String timeAgoSeconds(String count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String timeAgoMinutes(String count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String timeAgoHours(String count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String timeAgoDays(String count);

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'This is an E-Bike'**
  String get thisIsEbike;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Octane 95, Shell V-Power, 14L tank capacity'**
  String get checkHintFuel;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Motul 7100 10W-40 Synthetic (1.2L)'**
  String get checkHintOilChange;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. K&N KN-204-1, OEM 16097-0008'**
  String get checkHintOilFilter;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Front: 110/70 R17 (DOT 2423), Rear: 140/70 R17 (DOT 3023)'**
  String get checkHintTire;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. DID 520 X-Ring (114 links), Motul chain paste'**
  String get checkHintChain;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. 25-30 mm slack on side stand'**
  String get checkHintChainTension;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Motul DOT 5.1 / DOT 4 hydraulic fluid'**
  String get checkHintBrakeFluid;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Brembo Sintered 07BB38SA'**
  String get checkHintFrontPads;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Nissin OEM Rear Pads / Shoes'**
  String get checkHintRearPads;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. NGK CPR8EA-9, 0.8-0.9mm gap'**
  String get checkHintSparkPlug;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Yuasa YTX9-BS 12V 8Ah AGM'**
  String get checkHintBattery;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Motul Motocool Expert 50:50 Premix'**
  String get checkHintCoolant;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. BMC / K&N washable air filter element'**
  String get checkHintAirFilter;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'e.g. Brand, specs, part numbers, manufacture dates, notes...'**
  String get checkHintOther;

  /// pre-launch audit 2026-12-22
  ///
  /// In en, this message translates to:
  /// **'Speed camera added. It shows on the ride map.'**
  String get placeAddedOnRideMap;

  /// Message sent with a shared ride picture. {link} opens the ride.
  ///
  /// In en, this message translates to:
  /// **'See this ride on ThrottleIQ: {link}'**
  String rideShareText(String link);

  /// Beside the QR code on a shared ride picture. Short.
  ///
  /// In en, this message translates to:
  /// **'Scan to see this ride'**
  String get rideCardScanHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'bn',
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'id',
        'it',
        'ja',
        'ne',
        'nl',
        'pt',
        'sv',
        'ta',
        'te',
        'th',
        'ur',
        'vi'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ne':
      return AppLocalizationsNe();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
