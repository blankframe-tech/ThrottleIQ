// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get suggestedForYou => 'Suggestions pour toi';

  @override
  String get showMore => 'Voir plus';

  @override
  String get settingsTitle => 'Réglages';

  @override
  String get riderFallbackName => 'Motard';

  @override
  String get appearanceSection => 'Apparence';

  @override
  String get languageSection => 'Langue';

  @override
  String get languageSystemLabel => 'Langue du système';

  @override
  String get languageSystemDescription => 'Comme ton téléphone';

  @override
  String get emergencyContactsSection => 'Contacts d\'urgence';

  @override
  String get emergencyContactsDescription =>
      'Utilisés sur ta carte SafeQR et par le bouton Urgence du mode Simple. ThrottleIQ ne détecte pas encore les accidents et n\'alerte encore personne.';

  @override
  String get emergencyContactsNotAlertedBanner =>
      'ThrottleIQ n\'alerte pas encore ces contacts automatiquement.';

  @override
  String get emergencyContactsAckTitle =>
      'Les contacts ne sont pas encore alertés';

  @override
  String get emergencyContactsAckBody =>
      'ThrottleIQ a enregistré ce contact, mais ne peut pas encore lui envoyer de SMS ni d\'e-mail après un accident. En attendant, avant de rouler, dis à quelqu\'un par où tu passes.';

  @override
  String get emergencyContactsAckAction => 'J\'ai compris';

  @override
  String get emergencyContactsEmpty =>
      'Aucun contact pour l\'instant — ajoute une personne de confiance.';

  @override
  String emergencyContactsLoadError(String error) {
    return 'Impossible de charger les contacts : $error';
  }

  @override
  String get addAction => 'Ajouter';

  @override
  String get cancelAction => 'Annuler';

  @override
  String get addEmergencyContactTitle => 'Ajouter un contact d\'urgence';

  @override
  String get contactNameField => 'Nom';

  @override
  String get contactPhoneField => 'Téléphone';

  @override
  String get contactEmailFieldOptional => 'E-mail (facultatif)';

  @override
  String get signOutAction => 'Se déconnecter';

  @override
  String get navSocialLabel => 'Social';

  @override
  String get navRidesLabel => 'Trajets';

  @override
  String get navRecordLabel => 'Rouler';

  @override
  String get navPlacesLabel => 'Lieux';

  @override
  String get navProfileLabel => 'Profil';

  @override
  String get bikePickerSheetTitle => 'La moto du jour';

  @override
  String rideCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trajets',
      one: '$count trajet',
    );
    return '$_temp0';
  }

  @override
  String get changeAction => 'Changer';

  @override
  String get ridesStatLabel => 'Trajets';

  @override
  String get kilometresStatLabel => 'Kilomètres';

  @override
  String get dayStreakStatLabel => 'Jours d\'affilée';

  @override
  String get rideNotFoundMessage => 'Trajet introuvable';

  @override
  String get niceRideGreeting => 'Bien roulé !';

  @override
  String niceRideGreetingNamed(String name) {
    return 'Bien roulé, $name !';
  }

  @override
  String get distanceStatLabel => 'km';

  @override
  String get durationStatLabel => 'durée';

  @override
  String get avgSpeedStatLabel => 'moy.';

  @override
  String get maxSpeedStatLabel => 'max';

  @override
  String get movingStatLabel => 'en mouvement';

  @override
  String get jamStatLabel => 'bouchons';

  @override
  String get scoreSmoothLabel => 'Tout en douceur';

  @override
  String get scoreSteadyLabel => 'Régulier';

  @override
  String get scoreAggressiveLabel => 'Agressif';

  @override
  String get speedBandIdleLabel => 'Arrêt';

  @override
  String get speedBandNormalLabel => 'Normal';

  @override
  String get speedBandBriskLabel => 'Soutenu';

  @override
  String get speedBandHardLabel => 'Rapide';

  @override
  String get speedOutlierTitle => 'Plus vite que d\'habitude ici';

  @override
  String speedOutlierBody(int riderKmh, int baselineKmh) {
    return 'Tu as atteint $riderKmh km/h sur une partie de ce trajet — ici, les motards roulent en général autour de $baselineKmh km/h.';
  }

  @override
  String speedOutlierBodyMph(int riderMph, int baselineMph) {
    return 'Tu as atteint $riderMph mph sur une partie de ce trajet — ici, les motards roulent en général autour de $baselineMph mph.';
  }

  @override
  String get ridingScoreLabel => 'Score de conduite';

  @override
  String get outOf100Label => 'sur 100';

  @override
  String get hardBrakesStatLabel => 'freinages brusques';

  @override
  String get rapidAccelStatLabel => 'fortes accél.';

  @override
  String get highJerkStatLabel => 'à-coups';

  @override
  String get routeSectionLabel => 'Parcours';

  @override
  String get saveAndDoneAction => 'Enregistrer et finir';

  @override
  String get shareAction => 'Partager';

  @override
  String get rideReplayPlay => 'Revoir le trajet';

  @override
  String get rideReplayPause => 'Mettre en pause';

  @override
  String get exportJsonAction => 'Exporter en JSON';

  @override
  String get exportGpxAction => 'Exporter en GPX';

  @override
  String get exportCsvAction => 'Exporter en CSV';

  @override
  String get exportFailedMessage => 'Échec de l\'export';

  @override
  String get telemetrySectionLabel => 'Télémétrie';

  @override
  String get ridingPaceLabel => 'Vitesse moy. en mouvement';

  @override
  String get movingStoppedLabel => 'En mouvement / arrêt';

  @override
  String get routeGpsDetailsLabel => 'Détails GPS du parcours';

  @override
  String trackPointsCountLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points de trace',
      one: '$count point de trace',
    );
    return '$_temp0';
  }

  @override
  String get startPointLabel => 'Départ';

  @override
  String get finishPointLabel => 'Arrivée';

  @override
  String get exploreFullRouteAction => 'Voir tout le parcours sur la carte';

  @override
  String get saveAsRouteAction => 'Créer un itinéraire';

  @override
  String get mapExpandHintLabel => 'Touche la carte pour l\'agrandir';

  @override
  String get elevationGainLabel => 'Dénivelé positif';

  @override
  String get elevationLossLabel => 'Dénivelé négatif';

  @override
  String get elevationProfileLabel => 'Profil d\'altitude';

  @override
  String get speedProfileLabel => 'Profil de vitesse';

  @override
  String get rideExportShareSubject => 'Export de trajet ThrottleIQ';

  @override
  String get autoTrackingTileTitle => 'Détecter les trajets automatiquement';

  @override
  String get autoTrackingTileSubtitle =>
      'Enregistre un trajet sans que tu touches Démarrer. Consomme environ 3 à 5 % de batterie par jour quand tu ne roules pas.';

  @override
  String get autoTrackingLocationServicesOffMessage =>
      'Active la localisation pour que ThrottleIQ puisse détecter les trajets.';

  @override
  String get autoTrackingPermissionDeniedMessage =>
      'L\'accès à ta position est nécessaire pour détecter les trajets. Touche RÉGLAGES, ouvre Position, choisis « Toujours » (Android : « Toujours autoriser »), puis reviens ici et réactive l\'option.';

  @override
  String get autoTrackingAlwaysPermissionRequiredMessage =>
      'ThrottleIQ a besoin de ta position en arrière-plan pour détecter les trajets. Touche RÉGLAGES, ouvre Position, choisis « Toujours » (Android : « Toujours autoriser »), puis reviens ici et réactive l\'option.';

  @override
  String get autoTrackingStartFailedMessage =>
      'Impossible de lancer le suivi en arrière-plan sur cet appareil.';

  @override
  String get bikeConfirmationTitle => 'C\'était quelle moto ?';

  @override
  String get bikeConfirmationBody =>
      'On a détecté ce trajet automatiquement et on l\'a attribué à ta moto active. Confirme pour que tes rappels d\'entretien restent justes.';

  @override
  String get bikeConfirmationUpdatedMessage => 'Trajet mis à jour.';

  @override
  String get notAMotorcycleRideAction => 'Ce n\'était pas à moto';

  @override
  String get notAMotorcycleRideConfirmTitle => 'Ce n\'était pas à moto ?';

  @override
  String get notAMotorcycleRideConfirmBody =>
      'Le trajet est supprimé et sa distance retirée de la moto, pour que les rappels d\'entretien restent justes. Son post partagé, s\'il existe, est supprimé aussi. Cette action est irréversible.';

  @override
  String loggedToBikeLabel(String bikeName) {
    return 'Attribué à $bikeName';
  }

  @override
  String get changeBikeSheetTitle => 'Changer de moto';

  @override
  String get rideModeSoloLabel => 'Solo';

  @override
  String get rideModeGroupLabel => 'Groupe';

  @override
  String get rideModeInviteFriendsAction => 'Inviter des potes';

  @override
  String get rideModeJoinByCodeAction => 'Rejoindre avec un code';

  @override
  String get joinRideByCodeTitle => 'Rejoindre une sortie';

  @override
  String get joinRideByCodeSubtitle =>
      'Saisis le code à 6 caractères envoyé par l\'organisateur de la sortie.';

  @override
  String get joinRideCodeHint => 'ABC123';

  @override
  String get joinRideAction => 'Rejoindre';

  @override
  String get joinRideCodeInvalidFormat => 'Ce code n\'a pas l\'air valide.';

  @override
  String get joinRideGenericError =>
      'Impossible de rejoindre cette sortie. Vérifie le code et réessaie.';

  @override
  String get shareRideCodeButtonTooltip => 'Partager le code';

  @override
  String get shareRideCodeTitle => 'Partager le code de la sortie';

  @override
  String get shareRideCodeSubtitle =>
      'Toute personne qui a ce code peut rejoindre la sortie tant qu\'elle est en cours.';

  @override
  String get shareRideCodeCopyAction => 'Copier le code';

  @override
  String get shareRideCodeShareAction => 'Partager';

  @override
  String get shareRideCodeCopied => 'Code copié dans le presse-papiers';

  @override
  String shareRideCodeMessage(Object rideName, Object code) {
    return 'Rejoins ma sortie ThrottleIQ « $rideName » — entre le code $code et en route !';
  }

  @override
  String get safeQrTitle => 'SafeQR';

  @override
  String get safeQrSettingsSubtitle =>
      'Une fiche médicale à scanner pour les secours';

  @override
  String get safeQrIntro =>
      'N\'importe qui peut scanner ce code avec l\'appareil photo de son téléphone — sans appli ni compte. Indique ce que tu voudrais que les secours ou la police sachent.';

  @override
  String get safeQrEmptyStateHint =>
      'Ajoute ton groupe sanguin ci-dessous pour créer ta carte';

  @override
  String get safeQrMedicalInfoSection => 'Infos médicales';

  @override
  String get safeQrBloodGroupField => 'Groupe sanguin';

  @override
  String get safeQrBloodGroupHint => 'ex. O+';

  @override
  String get safeQrAllergiesField => 'Allergies';

  @override
  String get safeQrConditionsField => 'Problèmes de santé';

  @override
  String get safeQrMedicationsField => 'Traitements en cours';

  @override
  String safeQrContactIncludedNote(String name) {
    return '$name (ton premier contact d\'urgence) est ajouté automatiquement.';
  }

  @override
  String get safeQrNoContactNote =>
      'Ajoute un contact d\'urgence ci-dessus pour qu\'il figure automatiquement sur cette carte.';

  @override
  String get safeQrSaveAction => 'Enregistrer';

  @override
  String get safeQrSavedMessage => 'Infos SafeQR enregistrées.';

  @override
  String get safeQrLocalOnlyDisclaimer =>
      'Infos enregistrées en privé sur ton compte : tu les retrouves après une réinstallation ou sur un nouveau téléphone. Toi seul peux les voir tant que personne ne scanne le QR.';

  @override
  String get safeQrShareImageAction => 'Enregistrer ou partager le QR';

  @override
  String get myQrTitle => 'Mon QR code';

  @override
  String get myQrIntro =>
      'Les motards qui scannent ce code te suivent. Ça marche avec le scanner de ThrottleIQ ou l\'appareil photo de n\'importe quel téléphone.';

  @override
  String get myQrShareAction => 'Partager';

  @override
  String get myQrSaveAction => 'Enregistrer l\'image';

  @override
  String myQrShareText(String link) {
    return 'Suis-moi sur ThrottleIQ : $link';
  }

  @override
  String get myQrSaved => 'QR code enregistré dans tes photos.';

  @override
  String get myQrSaveNoAccess =>
      'ThrottleIQ ne peut pas enregistrer dans tes photos. Autorise l\'accès aux photos dans les Réglages.';

  @override
  String get myQrImageFailed => 'Impossible de créer l\'image de ton QR code.';

  @override
  String get scanQrAction => 'Scanner un QR';

  @override
  String get scanQrTitle => 'Scanner le QR d\'un motard';

  @override
  String get scanQrHint =>
      'Vise le QR code ThrottleIQ d\'un autre motard pour le suivre.';

  @override
  String get scanQrTorch => 'Lampe';

  @override
  String get scanQrCameraDenied =>
      'L\'accès à l\'appareil photo est désactivé. Autorise-le dans les Réglages pour scanner des QR codes.';

  @override
  String get scanQrCameraError => 'Impossible de lancer l\'appareil photo.';

  @override
  String followLinkFollowed(String name) {
    return 'Tu suis maintenant $name.';
  }

  @override
  String followLinkAlreadyFollowing(String name) {
    return 'Tu suis déjà $name.';
  }

  @override
  String get followLinkSelf => 'C\'est ton propre QR code.';

  @override
  String get followLinkInvalid => 'Ce n\'est pas un code de motard ThrottleIQ.';

  @override
  String get followLinkSignInFirst =>
      'Connecte-toi pour finir de suivre ce motard.';

  @override
  String get followLinkFailed =>
      'Impossible de suivre ce motard. Vérifie ta connexion et réessaie.';

  @override
  String get safeQrShareImageFailed => 'Impossible de créer l\'image du QR.';

  @override
  String get weatherUnavailableTooltip => 'Pas de données météo pour ce trajet';

  @override
  String get weatherUnavailableLabel => 'Météo indisponible';

  @override
  String get overspeedSettingTitle => 'Seuil d\'alerte vitesse';

  @override
  String get overspeedSettingSubtitle =>
      'Vibration et alerte visuelle au-delà de cette vitesse';

  @override
  String get alertFlashSettingTitle => 'Flash sur la carte en cas d\'alerte';

  @override
  String get alertFlashSettingSubtitle =>
      'Teinte l\'écran en cas de freinage brusque, d\'excès de vitesse ou de fatigue';

  @override
  String get iosAutoTrackingAdvisory =>
      'Pour que la détection des trajets ne s\'interrompe pas sur iOS, laisse ThrottleIQ en arrière-plan au lieu de forcer sa fermeture dans le sélecteur d\'apps.';

  @override
  String get recentDetectionsTitle => 'Historique de détection auto';

  @override
  String get recentDetectionsSubtitle =>
      'Revois les derniers trajets enregistrés ou écartés par le suivi auto';

  @override
  String get recentDetectionsEmpty => 'Aucune détection auto récente.';

  @override
  String get rejectionTooShort => 'Distance trop courte';

  @override
  String get rejectionTooSlow =>
      'Vitesse trop faible pour compter comme un trajet';

  @override
  String get rejectionTooFewFixes => 'Pas assez de points GPS captés';

  @override
  String get rejectionNoMovement => 'Aucun mouvement de véhicule détecté';

  @override
  String get rideAlertHardBraking => 'Doucement sur les freins';

  @override
  String get rideAlertRapidAccel => 'Doucement sur les gaz';

  @override
  String get rideAlertOverspeed => 'Attention à ta vitesse';

  @override
  String get rideAlertFatigue => 'C\'est l\'heure de la pause';

  @override
  String get liveShareAgainAction => 'Repartager le lien';

  @override
  String get liveShareStopAction => 'Arrêter le partage';

  @override
  String get liveShareStopDescription =>
      'Le lien cesse de fonctionner. Ton trajet continue de s\'enregistrer.';

  @override
  String get email => 'E-mail';

  @override
  String get emailRequired => 'E-mail obligatoire';

  @override
  String get invalidEmail => 'E-mail invalide';

  @override
  String get password => 'Mot de passe';

  @override
  String get showPassword => 'Afficher le mot de passe';

  @override
  String get passwordTooShort => 'Mot de passe trop court';

  @override
  String get signIn => 'Se connecter';

  @override
  String get orDivider => 'ou';

  @override
  String get continueWithGoogle => 'Continuer avec Google';

  @override
  String get noAccountPrompt => 'Pas encore de compte ? ';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get welcomeBack => 'Content de te revoir';

  @override
  String get signInSubtitle =>
      'Connecte-toi pour continuer à suivre tes trajets';

  @override
  String get startRide => 'Démarrer un trajet';

  @override
  String get autoTracking => 'Suivi auto';

  @override
  String get maintenance => 'Entretien';

  @override
  String get thatUsernameTakenTry =>
      'Ce nom d\'utilisateur est déjà pris — essaies-en un autre.';

  @override
  String errorWithDetail(Object e) {
    return 'Erreur : $e';
  }

  @override
  String get whatShouldWeCall => 'Comment on t\'appelle ?';

  @override
  String get addFirstBike => 'Ajoute ta première moto';

  @override
  String get nameHandleSoCommunity =>
      'Ton nom et ton @pseudo, pour que la communauté te trouve.';

  @override
  String get throttleiqTracksRidesMaintenance =>
      'ThrottleIQ suit les trajets et l\'entretien moto par moto.';

  @override
  String get continueAction => 'Continuer →';

  @override
  String get addBikeTakeTour => 'Ajouter la moto et faire la visite';

  @override
  String get backArrow => '← Retour';

  @override
  String get skipNow => 'Plus tard';

  @override
  String get fullName => 'Nom complet *';

  @override
  String get eGRahimHossain => 'ex. Rahim Hossain';

  @override
  String get nameRequired => 'Le nom est obligatoire';

  @override
  String get username => 'Nom d\'utilisateur *';

  @override
  String get lettersNumbersUnderscore3 =>
      'Lettres, chiffres, tiret bas · 3 à 20 car.';

  @override
  String get n320CharactersLetters =>
      '3 à 20 caractères : lettres, chiffres, tiret bas';

  @override
  String get brand => 'Marque *';

  @override
  String get model => 'Modèle *';

  @override
  String get year => 'Année';

  @override
  String get engineCc => 'Cylindrée (cm³)';

  @override
  String get exitDemo => 'Quitter la démo';

  @override
  String get yourInfo => 'Tes infos';

  @override
  String get yourBike => 'Ta moto';

  @override
  String get featureTour => 'Visite guidée';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get back => 'Retour';

  @override
  String get joinThrottleiq => 'Rejoins ThrottleIQ';

  @override
  String get trackEveryRideRemember =>
      'Suis chaque trajet, garde chaque borne en mémoire';

  @override
  String get n6Characters => '6 caractères ou plus';

  @override
  String get min6Characters => '6 caractères minimum';

  @override
  String get confirmPassword => 'Confirmer le mot de passe';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get signUpWithGoogle => 'S\'inscrire avec Google';

  @override
  String get alreadyHaveAccount => 'Déjà un compte ? ';

  @override
  String get rideSmarterTrackDeeper => 'Roule malin. Suis tout de près.';

  @override
  String get skipTour => 'Passer la visite';

  @override
  String get addBike => 'Ajouter une moto';

  @override
  String get active => 'ACTIVE';

  @override
  String get distance => 'DISTANCE';

  @override
  String get directions => 'Y aller';

  @override
  String get backTour => 'Retour à la visite';

  @override
  String get next => 'Suivant →';

  @override
  String get closeGuide => 'Fermer le guide';

  @override
  String get throttleiqLiveRide => 'Trajet ThrottleIQ en direct';

  @override
  String get liveSharingStopped => 'Partage en direct arrêté';

  @override
  String get discardThisRide => 'Abandonner ce trajet ?';

  @override
  String overWillBeDeleted(Object distance, Object duration) {
    return '$distance en $duration vont être supprimés. Ce trajet ne sera pas enregistré dans ton historique et ne pourra pas être récupéré.';
  }

  @override
  String get keepRecording => 'Continuer le trajet';

  @override
  String get discard => 'Abandonner';

  @override
  String get liveSharing => 'Partage en direct activé';

  @override
  String get turnShareLiveLocation =>
      'Activer et partager ma position en direct';

  @override
  String get distanceLabel => 'Distance';

  @override
  String get avgSpeed => 'Vitesse moy.';

  @override
  String get confidence => 'Fiabilité';

  @override
  String get resume => 'Reprendre';

  @override
  String get pause => 'Pause';

  @override
  String get endRide => 'Terminer';

  @override
  String get discardRide => 'Abandonner le trajet';

  @override
  String get rideKeptFromLast => 'Trajet gardé de la dernière fois';

  @override
  String get resumeCarryDiscardIt =>
      'Reprends-le pour continuer, ou abandonne-le pour repartir de zéro.';

  @override
  String get crashDetected => 'ACCIDENT DÉTECTÉ';

  @override
  String get okEmergencyContactsWill =>
      'Ça va ? Si tu ne réponds pas avant la fin du décompte, le trajet est enregistré comme accident possible. ThrottleIQ ne contacte personne à ta place.';

  @override
  String get seconds => 'secondes';

  @override
  String get imOk => 'JE VAIS BIEN';

  @override
  String get brakeCaps => 'FREIN';

  @override
  String get accelCaps => 'ACCÉL';

  @override
  String get turnOnLocation => 'Activer la localisation';

  @override
  String get openAppSettings => 'Ouvrir les réglages de l\'appli';

  @override
  String get reportProblem => 'Signaler un problème';

  @override
  String get noBikeYet => 'Pas encore de moto';

  @override
  String get addBikeRideThrottleiq =>
      'Ajoute la moto avec laquelle tu roules et ThrottleIQ pourra commencer à la suivre.';

  @override
  String get addABike => 'Ajouter une moto';

  @override
  String get backgroundLocation => 'Position en arrière-plan';

  @override
  String get backgroundLocationRationale =>
      'Quand « Détecter les trajets automatiquement » est activé, ThrottleIQ collecte ta position pour détecter et enregistrer tes trajets, même quand l\'appli est fermée ou que tu ne l\'utilises pas. Elle guette d\'abord le mouvement et n\'allume le GPS que lorsque tu te déplaces dans un véhicule. L\'écran suivant te demande l\'accès à la position « Toujours autoriser ». Tu peux désactiver ça à tout moment dans les Réglages.';

  @override
  String get notNow => 'Pas maintenant';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get turnOnCaps => 'ACTIVER';

  @override
  String get settingsCaps => 'RÉGLAGES';

  @override
  String get close => 'Fermer';

  @override
  String get fetchingRoute => 'Chargement du parcours…';

  @override
  String get routeNotAvailable => 'Parcours indisponible';

  @override
  String get zoomIn => 'Zoomer';

  @override
  String get zoomOut => 'Dézoomer';

  @override
  String get recenterRoute => 'Recentrer le parcours';

  @override
  String get fullscreenMap => 'Carte plein écran';

  @override
  String get rideRecorded => 'Trajet enregistré';

  @override
  String get unknownDate => 'Date inconnue';

  @override
  String get savedCaps => 'ENREGISTRÉ';

  @override
  String get discardedCaps => 'ÉCARTÉ';

  @override
  String get briefTripNotClassified =>
      'Déplacement court, non compté comme trajet';

  @override
  String get activeHours => 'Heures actives';

  @override
  String onlyWatchingRidesBetween(Object startMinutes, Object endMinutes) {
    return 'Détection des trajets seulement entre $startMinutes et $endMinutes.';
  }

  @override
  String get watchingRidesAllDay => 'Détection des trajets toute la journée.';

  @override
  String get fromLabel => 'De';

  @override
  String get untilLabel => 'À';

  @override
  String get startTimeMustBe =>
      'L\'heure de début doit être avant l\'heure de fin.';

  @override
  String get endRideQuestion => 'Terminer le trajet ?';

  @override
  String get rideWillBeSaved => 'Ton trajet sera enregistré.';

  @override
  String get shareRideAfterSaving => 'Partager le trajet ensuite';

  @override
  String get keepRiding => 'Continuer à rouler';

  @override
  String endRideCutIdle(String time) {
    return 'Terminer à $time, quand la moto s\'est arrêtée';
  }

  @override
  String endRideCutIdleDetail(int minutes) {
    return 'Enlève les $minutes dernières min passées hors de la moto.';
  }

  @override
  String get endRidePressHold => 'Terminer le trajet. Appuie et maintiens.';

  @override
  String get keepHolding => 'Garde appuyé…';

  @override
  String get holdEndRide => 'Maintenir pour terminer';

  @override
  String get startRidePressHold => 'Démarrer le trajet. Appuie et maintiens.';

  @override
  String get goCaps => 'GO';

  @override
  String get holdCaps => 'MAINTIENS';

  @override
  String get recordingNotificationTextUser =>
      'ThrottleIQ enregistre ton trajet en arrière-plan';

  @override
  String get recordingNotificationTextAuto =>
      'ThrottleIQ a détecté un trajet et l\'enregistre';

  @override
  String get rideRecordingActive => 'Trajet en cours d\'enregistrement';

  @override
  String get rideDetected => 'Trajet détecté';

  @override
  String get recordingLocationOff =>
      'La localisation est désactivée. Active-la pour démarrer un trajet.';

  @override
  String get recordingPermissionDenied =>
      'ThrottleIQ a besoin d\'accéder à ta position pour suivre ton trajet. Autorise-le dans les Réglages.';

  @override
  String get addBikeBeforeRecording =>
      'Ajoute une moto avant d\'enregistrer un trajet.';

  @override
  String get recordingStartFailed =>
      'Impossible de démarrer le trajet. Réessaie.';

  @override
  String get aRider => 'Un motard';

  @override
  String get followUnnamedRider => 'ce motard';

  @override
  String livePositionsUnavailable(Object e) {
    return 'Positions en direct indisponibles : $e';
  }

  @override
  String get locationPermissionOffGroup =>
      'L\'accès à la position est désactivé — le groupe ne te voit pas. Toi, tu vois toujours les autres.';

  @override
  String locationUnavailable(Object e) {
    return 'Position indisponible : $e';
  }

  @override
  String get leaveGroupRide => 'Quitter la sortie en groupe ?';

  @override
  String get othersStopSeeingPosition =>
      'Les autres ne voient plus ta position. L\'enregistrement de ton propre trajet continue — termine-le depuis l\'écran du trajet.';

  @override
  String get stay => 'Rester';

  @override
  String get leave => 'Quitter';

  @override
  String couldntLeave(Object e) {
    return 'Impossible de quitter : $e';
  }

  @override
  String get microphoneAccessOffCan =>
      'L\'accès au micro est désactivé — tu entends toujours le groupe.';

  @override
  String couldntStartRecording(Object e) {
    return 'Impossible de lancer l\'enregistrement : $e';
  }

  @override
  String couldntSendVoiceNote(Object e) {
    return 'Impossible d\'envoyer le message vocal : $e';
  }

  @override
  String get groupRide => 'Sortie en groupe';

  @override
  String get thisGroupRideNo => 'Cette sortie en groupe n\'existe plus.';

  @override
  String get recordingReleaseSend => 'Enregistrement — relâche pour envoyer';

  @override
  String playing(Object note) {
    return 'Lecture de $note…';
  }

  @override
  String get holdTalk => 'Maintenir pour parler';

  @override
  String get unmuteVoiceNotes => 'Réactiver les messages vocaux';

  @override
  String get muteVoiceNotes => 'Couper les messages vocaux';

  @override
  String get nobodyThisRideYet => 'Personne dans cette sortie pour l\'instant.';

  @override
  String ridingJoined(Object joinedCount) {
    return 'Sur la route — $joinedCount';
  }

  @override
  String invitedWaiting(Object pendingCount) {
    return 'Invités — $pendingCount en attente';
  }

  @override
  String get hasntJoinedYet => 'Pas encore là';

  @override
  String get groupRideNoPosition => 'pas encore de position';

  @override
  String get groupRidePositionAgeUnknown => 'heure de position inconnue';

  @override
  String groupRideLastSeen(String ago) {
    return 'vu $ago';
  }

  @override
  String get groupRideShowEveryone => 'Voir tout le monde sur la carte';

  @override
  String you(Object userName) {
    return '$userName (toi)';
  }

  @override
  String get waitingFirstPosition => 'En attente de la première position…';

  @override
  String get deleteSharedRide => 'Supprimer le trajet partagé ?';

  @override
  String get thisRemovesItFrom =>
      'Il disparaît du fil pour tout le monde. L\'historique de trajets sur ton téléphone ne change pas.';

  @override
  String get sharedRideDeleteFailed =>
      'Impossible de supprimer le trajet partagé. Vérifie ta connexion et réessaie.';

  @override
  String get sharedPostNotRemoved =>
      'Trajet supprimé, mais son post partagé n\'a pas pu l\'être. Supprime-le depuis Mes trajets partagés quand tu auras du réseau.';

  @override
  String get delete => 'Supprimer';

  @override
  String get mySharedRides => 'Mes trajets partagés';

  @override
  String get haventSharedAnyRides => 'Tu n\'as encore partagé aucun trajet';

  @override
  String get pinToProfile => 'Épingler au profil';

  @override
  String get unpinFromProfile => 'Désépingler du profil';

  @override
  String get pinnedRidesHeading => 'Épinglés';

  @override
  String get longestRideStat => 'plus long trajet';

  @override
  String get dayStreakStat => 'jours d\'affilée';

  @override
  String pinLimitReached(int count) {
    return 'Tu peux épingler jusqu\'à $count trajets';
  }

  @override
  String couldntUpdatePins(String error) {
    return 'Impossible de mettre à jour les épingles : $error';
  }

  @override
  String get sharedRidesHeading => 'Trajets partagés';

  @override
  String get noSharedRidesYet => 'Aucun trajet partagé';

  @override
  String get notifications => 'Notifications';

  @override
  String get noNotificationsYet => 'Aucune notification';

  @override
  String couldntJoinRide(Object e) {
    return 'Impossible de rejoindre la sortie : $e';
  }

  @override
  String tapJoin(Object relativeTime) {
    return '$relativeTime · touche pour rejoindre';
  }

  @override
  String tapView(Object relativeTime) {
    return '$relativeTime · touche pour voir';
  }

  @override
  String get anyoneThrottleiq => 'Tout le monde sur ThrottleIQ';

  @override
  String get peopleWhoFollow =>
      'Y compris ceux qui te suivront plus tard. On peut te suivre sans ton accord.';

  @override
  String get routeEndsHiddenNote =>
      'La carte masque la zone autour du départ et de l\'arrivée, mais la zone masquée est approximative, ce n\'est pas une limite exacte.';

  @override
  String get ridersFollowEachOther =>
      'Les motards que tu suis et qui te suivent';

  @override
  String canAddUpPhotos(Object maxRidePhotos) {
    return 'Tu peux ajouter jusqu\'à $maxRidePhotos photos. Enlèves-en une pour en ajouter une autre.';
  }

  @override
  String onlyPhotosPerRide(Object maxRidePhotos, Object remaining) {
    return '$maxRidePhotos photos maximum par trajet — seules les $remaining premières sont gardées.';
  }

  @override
  String get rideShared => 'Trajet partagé';

  @override
  String get savedWellPostIt =>
      'Enregistré — on le publiera quand tu auras du réseau';

  @override
  String failedShareRide(Object e) {
    return 'Échec du partage du trajet : $e';
  }

  @override
  String addUpRideBike(Object maxRidePhotos) {
    return 'Ajoute jusqu\'à $maxRidePhotos photos du trajet ou de la moto';
  }

  @override
  String get shareRide => 'Partager le trajet';

  @override
  String get saySomethingAboutThis => 'Raconte ce trajet';

  @override
  String get sharePreviewLabel => 'Aperçu';

  @override
  String get photosOptional => 'Photos (facultatif)';

  @override
  String get whoCanSeeThis => 'Qui peut voir';

  @override
  String get saveAsRoute => 'Créer un itinéraire';

  @override
  String get routeSavedMyRoutes =>
      'Itinéraire enregistré dans Mes itinéraires !';

  @override
  String failedPostComment(Object e) {
    return 'Échec de l\'envoi du commentaire : $e';
  }

  @override
  String voteFailed(Object e) {
    return 'Échec du vote : $e';
  }

  @override
  String couldNotSaveRoute(Object e) {
    return 'Impossible d\'enregistrer l\'itinéraire : $e';
  }

  @override
  String get rideDetails => 'Détails du trajet';

  @override
  String get rideNotFoundRemoved => 'Trajet introuvable ou supprimé';

  @override
  String get reportRide => 'Signaler le trajet';

  @override
  String get noGpsTrackAvailable => 'Pas de trace GPS pour ce trajet';

  @override
  String get speedPerformanceDetails => 'Vitesse et performance';

  @override
  String get maxSpeed => 'Vitesse max';

  @override
  String get duration => 'Durée';

  @override
  String trackPoints(int polylineCount) {
    String _temp0 = intl.Intl.pluralLogic(
      polylineCount,
      locale: localeName,
      other: '$polylineCount points de trace',
      one: '$polylineCount point de trace',
    );
    return '$_temp0';
  }

  @override
  String get startColon => 'Départ : ';

  @override
  String get finishColon => 'Arrivée : ';

  @override
  String get ridePhotos => 'Photos du trajet';

  @override
  String get upvote => 'Vote positif';

  @override
  String get downvote => 'Vote négatif';

  @override
  String commentsCount(int comments) {
    String _temp0 = intl.Intl.pluralLogic(
      comments,
      locale: localeName,
      other: '$comments commentaires',
      one: '$comments commentaire',
    );
    return '$_temp0';
  }

  @override
  String get noCommentsYetBe => 'Aucun commentaire. Lance-toi !';

  @override
  String get addComment => 'Ajouter un commentaire...';

  @override
  String get send => 'Envoyer';

  @override
  String get searchRidersForums => 'Chercher motards et forums';

  @override
  String get messages => 'Messages';

  @override
  String get feed => 'Fil';

  @override
  String get forums => 'Forums';

  @override
  String get peopleTabLabel => 'Motards';

  @override
  String get ridingNowSectionTitle => 'SORTIES EN COURS';

  @override
  String get searchRidersHint => 'Cherche un motard par nom ou @pseudo';

  @override
  String get notFollowingAnyoneYet =>
      'Tu ne suis encore personne. Cherche ci-dessus pour trouver des motards.';

  @override
  String nothingFoundTryUsername(Object query) {
    return 'Rien trouvé pour « $query ».\nEssaie un nom, un @pseudo, un e-mail ou un nom de forum.';
  }

  @override
  String couldntSearchRiders(Object error) {
    return 'Impossible de chercher des motards : $error';
  }

  @override
  String get noRidersMatchThat => 'Aucun motard ne correspond.';

  @override
  String couldntSearchForums(Object error) {
    return 'Impossible de chercher des forums : $error';
  }

  @override
  String get noForumsMatchThat => 'Aucun forum ne correspond.';

  @override
  String followersPosts(int followerCount, int postCount) {
    String _temp0 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount abonnés',
      one: '$followerCount abonné',
    );
    String _temp1 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount posts',
      one: '$postCount post',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get nothingFromRidersYet => 'Rien de tes motards pour l\'instant';

  @override
  String get noRidesYet => 'Aucun trajet';

  @override
  String get searchRidersAboveFollow =>
      'Cherche des motards ci-dessus et suis-les pour remplir ton fil.';

  @override
  String get shareRideFromIts =>
      'Partage un trajet depuis son résumé pour lancer la machine.';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get youreAllCaughtUp => 'Tu as tout vu';

  @override
  String get details => 'Détails';

  @override
  String get noCommentsYet => 'Aucun commentaire';

  @override
  String get following => 'Suivi';

  @override
  String get follow => 'Suivre';

  @override
  String get rideWithFriends => 'Rouler entre potes';

  @override
  String selectedCount(Object selectedCount, Object maxGroupRideFriends) {
    return '$selectedCount/$maxGroupRideFriends choisis';
  }

  @override
  String pickRidersRideStarts(
      Object minGroupRideFriends, Object maxGroupRideFriends) {
    return 'Choisis $minGroupRideFriends à $maxGroupRideFriends motards. Ton trajet commence à s\'enregistrer tout de suite ; eux te rejoignent depuis leurs notifications.';
  }

  @override
  String get usernameEmail => 'Nom, @pseudo ou e-mail';

  @override
  String get startGroupRide => 'Lancer la sortie en groupe';

  @override
  String startGroupRideWithCount(Object selectedCount) {
    return 'Lancer la sortie en groupe avec $selectedCount';
  }

  @override
  String get searchByUsernameEmail => 'Chercher par nom, @pseudo ou e-mail';

  @override
  String get noRidersFound => 'Aucun motard trouvé';

  @override
  String inviterGroupRide(Object inviterName) {
    return 'Sortie en groupe de $inviterName';
  }

  @override
  String couldntStartGroupRide(Object e) {
    return 'Impossible de lancer la sortie en groupe : $e';
  }

  @override
  String get signCreateForum => 'Connecte-toi pour créer un forum.';

  @override
  String couldNotCreateForum(Object e) {
    return 'Impossible de créer le forum : $e';
  }

  @override
  String get createForum => 'Créer un forum';

  @override
  String get eGSundayBreakfast => 'ex. Balades du dimanche matin';

  @override
  String get descriptionOptional => 'Description (facultatif)';

  @override
  String get whatsThisForumAbout => 'De quoi parle ce forum ?';

  @override
  String get youllBeAbleModerate =>
      'Tu pourras modérer les posts ici et nommer d\'autres motards modérateurs.';

  @override
  String get create => 'Créer';

  @override
  String failedPostReply(Object e) {
    return 'Échec de l\'envoi de la réponse : $e';
  }

  @override
  String get post => 'Publier';

  @override
  String get postNotFound => 'Post introuvable';

  @override
  String get noRepliesYetBe =>
      'Aucune réponse — sois le premier à donner un coup de main.';

  @override
  String get writeReply => 'Écrire une réponse...';

  @override
  String get forum => 'Forum';

  @override
  String get unfollow => 'Ne plus suivre';

  @override
  String get manageMaintainers => 'Gérer les modérateurs';

  @override
  String get newPost => 'Nouveau post';

  @override
  String get noPostsYet => 'Aucun post';

  @override
  String get beFirstAskQuestion =>
      'Sois le premier à poser une question ou à partager quelque chose.';

  @override
  String get title => 'Titre';

  @override
  String get titleRequired => 'Le titre est obligatoire';

  @override
  String get whatsGoing => 'Quoi de neuf ?';

  @override
  String get saySomethingBeforePosting =>
      'Écris quelque chose avant de publier';

  @override
  String get couldntRecordVoteCheck =>
      'Ton vote n\'a pas été pris en compte — vérifie ta connexion et réessaie.';

  @override
  String get deletePostQuestion => 'Supprimer le post ?';

  @override
  String get thisRemovesPostIts =>
      'Le post et ses réponses disparaissent du forum. Cette action est irréversible.';

  @override
  String couldNotDelete(Object e) {
    return 'Impossible de supprimer : $e';
  }

  @override
  String get deletePost => 'Supprimer le post';

  @override
  String get reportPost => 'Signaler le post';

  @override
  String fromUser(Object displayName) {
    return 'de $displayName';
  }

  @override
  String couldNotUpdateMaintainers(Object e) {
    return 'Impossible de mettre à jour les modérateurs : $e';
  }

  @override
  String get maintainers => 'Modérateurs';

  @override
  String get maintainersCanDeletePosts =>
      'Les modérateurs peuvent supprimer les posts et les réponses de ce forum.';

  @override
  String get noMaintainersYet => 'Aucun modérateur.';

  @override
  String get remove => 'Retirer';

  @override
  String get addByRiderUid => 'Ajouter par UID du motard';

  @override
  String couldNotOpenForum(Object e) {
    return 'Impossible d\'ouvrir le forum : $e';
  }

  @override
  String get yourBikes => 'Tes motos';

  @override
  String get addBikeGarageSee =>
      'Ajoute une moto à ton garage pour voir son forum ici.';

  @override
  String get riderForums => 'Forums de motards';

  @override
  String get noRiderMadeForums =>
      'Aucun forum créé par des motards. Crée le premier.';

  @override
  String get findForum => 'Trouver un forum';

  @override
  String get searchBrandEG => 'Cherche une marque, ex. Yamaha';

  @override
  String get searchForums => 'Chercher un forum';

  @override
  String get brands => 'Marques';

  @override
  String get topics => 'Thèmes';

  @override
  String postsFollowers(int postCount, int followerCount) {
    String _temp0 = intl.Intl.pluralLogic(
      postCount,
      locale: localeName,
      other: '$postCount posts',
      one: '$postCount post',
    );
    String _temp1 = intl.Intl.pluralLogic(
      followerCount,
      locale: localeName,
      other: '$followerCount abonnés',
      one: '$followerCount abonné',
    );
    return '$_temp0 · $_temp1';
  }

  @override
  String get notificationSettings => 'Réglages des notifications';

  @override
  String get newMessage => 'Nouveau message';

  @override
  String get newMessageTitle => 'Nouveau message';

  @override
  String get noMessagesYet => 'Aucun message';

  @override
  String get startConversation => 'Lancer une discussion';

  @override
  String get loading => 'Chargement...';

  @override
  String get sayHi => 'Dis bonjour !';

  @override
  String get searchRiderByUsername =>
      'Chercher un motard par nom, @pseudo ou e-mail...';

  @override
  String noRidersFoundFor(Object text) {
    return 'Aucun motard trouvé pour « $text »';
  }

  @override
  String get retry => 'Réessayer';

  @override
  String get chat => 'Discussion';

  @override
  String get cantMessageThisRider => 'Tu ne peux pas écrire à ce motard';

  @override
  String get deletedRider => 'Motard supprimé';

  @override
  String get chatPeerDeleted => 'Ce motard a supprimé son compte';

  @override
  String get messageDeleted => 'Message supprimé';

  @override
  String get messageHint => 'Message...';

  @override
  String get spamMisleading => 'Spam ou contenu trompeur';

  @override
  String get harassmentBullying => 'Harcèlement ou intimidation';

  @override
  String get hateSpeech => 'Propos haineux';

  @override
  String get inappropriateContent => 'Contenu inapproprié';

  @override
  String get reportSubmittedSuccessfullyWe =>
      'Signalement envoyé. Nous allons l\'examiner rapidement.';

  @override
  String failedSubmitReport(Object e) {
    return 'Échec de l\'envoi du signalement : $e';
  }

  @override
  String get report => 'Signaler';

  @override
  String get whyReportingThis => 'Pourquoi signales-tu ce contenu ?';

  @override
  String get reportReviewPromise =>
      'Une vraie personne lit chaque signalement sous 24 heures. Ton nom n\'est pas montré au motard que tu signales.';

  @override
  String get communityRules => 'Règles de la communauté';

  @override
  String get additionalDetailsOptional => 'Précisions (facultatif)';

  @override
  String get submitReport => 'Envoyer le signalement';

  @override
  String get audiencePublic => 'Public';

  @override
  String get audienceFollowers => 'Abonnés';

  @override
  String get audienceMutual => 'Mutuels';

  @override
  String get selfHarm => 'Automutilation';

  @override
  String get otherReason => 'Autre';

  @override
  String followMyRideLive(String url) {
    return 'Suis mon trajet en direct : $url';
  }

  @override
  String get logServiceTitle => 'Noter un entretien';

  @override
  String get serviceType => 'Type d\'entretien';

  @override
  String get whatDidService => 'Qu\'est-ce que tu as fait ? *';

  @override
  String get eGRadiatorFlush => 'ex. Rinçage du radiateur';

  @override
  String get nameService => 'Donne un nom à l\'entretien';

  @override
  String get odometerKm => 'Compteur (km) *';

  @override
  String get requiredField => 'Obligatoire';

  @override
  String get invalidNumber => 'Nombre invalide';

  @override
  String get odometerSyncFailed =>
      'Impossible de synchroniser le compteur. Réessaie.';

  @override
  String get visitSaveFailed =>
      'Impossible d\'enregistrer l\'intervention. Réessaie.';

  @override
  String get costOptional => 'Coût (facultatif)';

  @override
  String get notesOptional => 'Notes (facultatif)';

  @override
  String configuredSpec(Object specNote) {
    return 'Spécif. enregistrée : $specNote';
  }

  @override
  String get eGOctane95 => 'ex. SP95, plein de 12 L, station du quartier...';

  @override
  String get eGUsedMotul => 'ex. Motul 10W40 utilisée...';

  @override
  String insertSpec(Object specNote) {
    return 'Insérer la spécif. : $specNote';
  }

  @override
  String get saveServiceLog => 'Enregistrer l\'entretien';

  @override
  String get yourMotorcycle => 'Ta moto';

  @override
  String get setupMaintenance => 'Configurer l\'entretien';

  @override
  String get editTrackedChecks => 'Modifier les contrôles suivis';

  @override
  String get skip => 'Passer';

  @override
  String whatWouldLikeTrack(Object bikeName) {
    return 'Que veux-tu suivre sur $bikeName ?';
  }

  @override
  String get selectComponentsWantThrottleiq =>
      'Choisis les pièces que ThrottleIQ doit surveiller. On calcule l\'usure d\'après ton compteur et on te prévient avant l\'échéance.';

  @override
  String get recommended => 'Recommandé';

  @override
  String get selectAll => 'Tout choisir';

  @override
  String get clear => 'Effacer';

  @override
  String trackChecks(Object enabledCount) {
    return 'Suivre $enabledCount contrôles';
  }

  @override
  String get savePreferences => 'Enregistrer mes choix';

  @override
  String activeInCategory(Object activeInCategory, Object categoryItemsCount) {
    return '$activeInCategory sur $categoryItemsCount actifs';
  }

  @override
  String get noActiveBike => 'Aucune moto active';

  @override
  String get addMotorcycleGarageTrack =>
      'Ajoute une moto à ton garage pour suivre son entretien.';

  @override
  String get syncOdo => 'Synchro compteur';

  @override
  String get customize => 'Personnaliser';

  @override
  String get log => 'Noter';

  @override
  String get resetServiceLog => 'Remettre les échéances à zéro';

  @override
  String get trackedChecks => 'Contrôles suivis';

  @override
  String monitored(Object remindersCount) {
    return '$remindersCount suivis';
  }

  @override
  String filterAll(Object remindersCount) {
    return 'Tous ($remindersCount)';
  }

  @override
  String filterAttention(Object attentionCount) {
    return 'À voir ($attentionCount)';
  }

  @override
  String filterOk(Object okCount) {
    return 'OK ($okCount)';
  }

  @override
  String get noChecksTrackedYet =>
      'Aucun contrôle suivi. Touche « Personnaliser » ci-dessus pour en choisir.';

  @override
  String get noChecksMatchingThis =>
      'Aucun contrôle ne correspond à ce filtre.';

  @override
  String get serviceHistory => 'Historique d\'entretien';

  @override
  String total(Object totalCost) {
    return 'Total : $totalCost';
  }

  @override
  String get noServiceRecordsLogged => 'Aucun entretien noté.';

  @override
  String get whenServiceBikeLog =>
      'Quand tu entretiens ta moto, note-le ici pour remettre les intervalles à zéro.';

  @override
  String get switchBike => 'Changer de moto';

  @override
  String get switchAction => 'Changer';

  @override
  String get immediateMaintenanceAttentionRecommended =>
      'Entretien à faire sans attendre';

  @override
  String get upcomingScheduledMaintenance => 'Entretien prévu bientôt';

  @override
  String get allSystemsNominal => 'Tout est au vert';

  @override
  String allTrackedComponentsGood(Object total) {
    return 'Les $total pièces suivies sont en bon état';
  }

  @override
  String get dueSoonTitle => 'Bientôt';

  @override
  String get whatWouldLikeMaintain => 'Que veux-tu entretenir ?';

  @override
  String notEveryoneWantsTrack(Object displayName) {
    return 'Pas besoin de tout suivre. Choisis ce qui compte pour $displayName, ou touche un élément pour modifier l\'intervalle et ajouter des infos (marque d\'huile, dates et tailles de pneus) :';
  }

  @override
  String get essentials4 => 'L\'essentiel (4)';

  @override
  String get all8Items => 'Les 8 éléments';

  @override
  String get savingPreferences => 'Enregistrement...';

  @override
  String startTrackingItems(Object enabledCount) {
    return 'Lancer le suivi ($enabledCount éléments)';
  }

  @override
  String get seeAll20Checks => 'Voir les 20+ contrôles et réglages avancés';

  @override
  String get dueSoon => 'À faire bientôt';

  @override
  String intervalEvery(Object imperial) {
    return 'Tous les $imperial';
  }

  @override
  String lastDone(Object lastServiceDate) {
    return 'Dernière fois : $lastServiceDate';
  }

  @override
  String get noPreviousServiceRecorded => 'Aucun entretien précédent noté';

  @override
  String get edit => 'Modifier';

  @override
  String get deleteLog => 'Supprimer l\'entretien';

  @override
  String sureWantDeleteThis(Object displayLabel) {
    return 'Supprimer cet entretien ($displayLabel) ?';
  }

  @override
  String get trackDashboard => 'Suivre sur le tableau de bord';

  @override
  String get calculateWearMonitorInterval =>
      'Calculer l\'usure et surveiller l\'intervalle';

  @override
  String get serviceInterval => 'Intervalle d\'entretien';

  @override
  String intervalDistanceKm(String unit) {
    return 'Intervalle ($unit)';
  }

  @override
  String get enterPositiveNumber => 'Entre un nombre positif';

  @override
  String get specificationsExtraInfo => 'Spécifications et infos';

  @override
  String get optionalText => 'Texte facultatif';

  @override
  String get specsOilGradeTyre =>
      'Infos (grade d\'huile, tailles et dates des pneus...)';

  @override
  String get visibleMaintenanceCardQuick =>
      'Visible sur ta fiche d\'entretien, sous la main.';

  @override
  String odometerSyncedKm(Object newKm, String unit) {
    return 'Compteur synchronisé à $newKm $unit !';
  }

  @override
  String get syncOdometer => 'Synchroniser le compteur';

  @override
  String alignThrottleiqWith(Object displayName) {
    return 'Aligner ThrottleIQ sur $displayName';
  }

  @override
  String get rodeOfflineWithoutPhone =>
      'Tu as roulé sans le suivi du téléphone ? Prends en photo le compteur de ta moto ou entre le relevé actuel ci-dessous.';

  @override
  String get scanningInstrumentCluster => 'Lecture du compteur...';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get fromPhotos => 'Depuis les photos';

  @override
  String get currentAppOdometer => 'Compteur dans l\'appli :';

  @override
  String get physicalInstrumentClusterReading =>
      'Relevé au compteur de la moto *';

  @override
  String get enterValidPositiveNumber => 'Entre un nombre positif valide';

  @override
  String kmAddedOfflineRiding(Object delta, String unit) {
    return '+$delta $unit ajoutés ($unit roulés sans suivi pris en compte)';
  }

  @override
  String kmReductionCalibratingBaseline(Object delta, String unit) {
    return '$delta $unit en moins (recalage de la base)';
  }

  @override
  String get confirmSyncOdometer => 'Confirmer et synchroniser';

  @override
  String get resetSelectedItems => 'Remettre à zéro la sélection ?';

  @override
  String thisLogsAsServiced(Object label) {
    return '« $label » sera noté comme fait aujourd\'hui au compteur actuel de la moto, et son échéance repart de zéro. L\'historique est conservé.';
  }

  @override
  String thisLogsItemsAs(Object selectedCount) {
    return '$selectedCount éléments seront notés comme faits aujourd\'hui au compteur actuel de la moto, et leurs échéances repartent de zéro. L\'historique est conservé.';
  }

  @override
  String get reset => 'Remettre à zéro';

  @override
  String get n1ItemResetServiced => '1 élément noté comme fait aujourd\'hui.';

  @override
  String itemsResetServicedToday(Object count) {
    return '$count éléments notés comme faits aujourd\'hui.';
  }

  @override
  String get resetServiceLogTitle => 'Remettre les échéances à zéro';

  @override
  String tickWhatJustServiced(Object displayName) {
    return 'Coche ce que tu viens de faire sur $displayName';
  }

  @override
  String get selectedItemsLoggedAs =>
      'Les éléments choisis sont notés comme faits aujourd\'hui au compteur actuel, et leur échéance repart de zéro. Rien n\'est supprimé.';

  @override
  String get noTrackedChecksYet =>
      'Aucun contrôle suivi. Commence par en choisir dans « Personnaliser ».';

  @override
  String selectedOfTotal(Object selectedCount, Object remindersCount) {
    return '$selectedCount sur $remindersCount choisis';
  }

  @override
  String get selectItemsReset => 'Choisis les éléments à remettre à zéro';

  @override
  String lastDoneKmAgo(Object kmSinceService, String unit) {
    return 'Dernière fois il y a $kmSinceService $unit';
  }

  @override
  String get cropBikePhoto => 'Recadrer la photo de la moto';

  @override
  String get bikeAdded => 'Moto ajoutée.';

  @override
  String get setServiceIntervals => 'Régler les intervalles d\'entretien';

  @override
  String get editBike => 'Modifier la moto';

  @override
  String get addPhoto => 'Ajouter une photo';

  @override
  String get crop => 'Recadrer';

  @override
  String get replace => 'Remplacer';

  @override
  String odometerReadingKm(String unit) {
    return 'Relevé du compteur ($unit)';
  }

  @override
  String get bikeColor => 'Couleur de la moto';

  @override
  String get saveChanges => 'Enregistrer';

  @override
  String get bikeNotFound => 'Moto introuvable';

  @override
  String archived(Object displayName) {
    return '$displayName (archivée)';
  }

  @override
  String get discussThisBike => 'Parler de cette moto';

  @override
  String get unarchiveBike => 'Désarchiver la moto';

  @override
  String get archiveDeleteBike => 'Archiver ou supprimer la moto';

  @override
  String get totalDistance => 'Distance totale';

  @override
  String get totalRides => 'Total trajets';

  @override
  String get odometer => 'Compteur';

  @override
  String get engine => 'Moteur';

  @override
  String get rideHistory => 'Historique des trajets';

  @override
  String get importGpxAction => 'Importer un GPX';

  @override
  String gpxImportedMessage(String distance) {
    return 'Trajet importé : $distance. Il compte maintenant dans la distance de cette moto.';
  }

  @override
  String get gpxImportTooLarge =>
      'Ce fichier est trop gros pour être importé (10 Mo ou 100 000 points maximum).';

  @override
  String get gpxImportNotGpx => 'Ce n\'est pas un fichier GPX.';

  @override
  String get gpxImportNoTrack =>
      'Ce fichier GPX ne contient pas de trace horodatée à importer.';

  @override
  String get gpxImportOverlapsRide =>
      'Tu as déjà un trajet à ce moment-là, donc celui-ci n\'a pas été importé.';

  @override
  String get noRidesYetThis => 'Aucun trajet pour cette moto';

  @override
  String removeBikeQuestion(Object displayName) {
    return 'Retirer $displayName ?';
  }

  @override
  String get archivingHidesThisBike =>
      'Une moto archivée n\'apparaît plus dans ton garage ni dans le choix des motos. Au bout de 90 jours, la moto, tous ses trajets et ses carnets sont supprimés définitivement. D\'ici là, tu peux la désarchiver.';

  @override
  String get deleteBikeAllIts => 'Supprimer la moto et tous ses trajets';

  @override
  String get archiveBikeKeepRides => 'Archiver la moto (garder les trajets)';

  @override
  String couldNotArchiveThis(Object e) {
    return 'Impossible d\'archiver cette moto : $e';
  }

  @override
  String couldNotDeleteThis(Object e) {
    return 'Impossible de supprimer cette moto : $e';
  }

  @override
  String get bikeBackGarage => 'La moto est de retour dans ton garage';

  @override
  String couldNotUnarchiveThis(Object e) {
    return 'Impossible de désarchiver cette moto : $e';
  }

  @override
  String get deleteBikeQuestion => 'Supprimer la moto et tous ses trajets ?';

  @override
  String get usingDefaultServiceIntervals =>
      'Intervalles d\'entretien par défaut';

  @override
  String get serviceMaintenance => 'Entretien et révisions';

  @override
  String nextSummary(Object summary) {
    return 'À venir : $summary';
  }

  @override
  String get intervals => 'Intervalles';

  @override
  String get viewAll => 'Tout voir';

  @override
  String get yourBikesTitle => 'Tes motos';

  @override
  String get viewProfile => 'Voir le profil';

  @override
  String get myPlaces => 'Mes lieux';

  @override
  String get noBikesYet => 'Aucune moto';

  @override
  String get addFirstBikeGet => 'Ajoute ta première moto pour commencer';

  @override
  String get setActive => 'Rendre active';

  @override
  String get totalLower => 'total';

  @override
  String get ridesLower => 'trajets';

  @override
  String get lastRide => 'dernier trajet';

  @override
  String archivedBikes(Object bikesCount) {
    return 'Motos archivées ($bikesCount)';
  }

  @override
  String ridesAndDistance(Object rideCount, Object totalDistanceM) {
    return '$rideCount trajets · $totalDistanceM';
  }

  @override
  String get unarchive => 'Désarchiver';

  @override
  String hibernatedBikes(Object bikesCount) {
    return 'Motos en hivernage ($bikesCount)';
  }

  @override
  String get hibernatedRemindersPaused => 'Rappels en pause';

  @override
  String get hibernatedRemindersPausedLong =>
      'En hivernage : les rappels d\'entretien sont en pause. Réveille la moto pour voir ce qui est à faire ; les contrôles basés sur le temps reprennent là où ils en étaient.';

  @override
  String get wakeBike => 'Réveiller';

  @override
  String get hibernateBike => 'Hiverner';

  @override
  String hibernatedTitle(String bikeName) {
    return '$bikeName (en hivernage)';
  }

  @override
  String hibernateBikeTitle(String bikeName) {
    return 'Mettre $bikeName en hivernage ?';
  }

  @override
  String get hibernateBikeBody =>
      'Pour une moto qui reste garée un moment, par exemple pendant une restauration. Rien n\'est supprimé : trajets, stories, notes d\'entretien et photos restent. Elle quitte la liste du garage et le choix des motos, et tous ses rappels d\'entretien passent en pause. Réveille-la quand tu veux depuis « Motos en hivernage », en bas du garage ; les contrôles basés sur le temps reprennent là où ils en étaient.';

  @override
  String get bikeHibernatedSnack => 'Moto en hivernage. Rappels en pause.';

  @override
  String get myFollowers => 'Mes abonnés';

  @override
  String get onlyMe => 'Moi uniquement';

  @override
  String get blockedUsers => 'Utilisateurs bloqués';

  @override
  String get noBlockedUsers => 'Aucun utilisateur bloqué';

  @override
  String get errorLoadingUser => 'Erreur de chargement';

  @override
  String get unknownUser => 'Utilisateur inconnu';

  @override
  String get unblock => 'Débloquer';

  @override
  String couldNotSaveProfile(Object e) {
    return 'Impossible d\'enregistrer le profil : $e';
  }

  @override
  String get editProfile => 'Modifier le profil';

  @override
  String get displayName => 'Nom affiché';

  @override
  String get nickname => 'Surnom';

  @override
  String get shownCardsFeed => 'Affiché sur les cartes et le fil';

  @override
  String get usernameField => 'Nom d\'utilisateur';

  @override
  String get n320LettersNumbers => '3 à 20 lettres, chiffres ou tirets bas';

  @override
  String get bio => 'Bio';

  @override
  String get whoCanSeeProfile => 'Qui peut voir mon profil';

  @override
  String get everyone => 'Tout le monde';

  @override
  String get mutuals => 'Mutuels';

  @override
  String get whoCanSeeBikes => 'Qui peut voir mes motos';

  @override
  String get garageProfileSeparateFrom =>
      'Ton garage sur ton profil. Indépendant de qui peut voir le profil lui-même.';

  @override
  String get tellRidersAboutYourself => 'Présente-toi aux autres motards';

  @override
  String get goodBioGetsMore => 'Une bonne bio t\'amène plus d\'abonnés.';

  @override
  String get eGFzS =>
      'ex. « En FZ-S à Lyon. Balades le week-end. Café et virages. »';

  @override
  String get saveBio => 'Enregistrer la bio';

  @override
  String get privacySafety => 'Confidentialité et sécurité';

  @override
  String get manageAccountsHaveBlocked => 'Gérer les comptes que tu as bloqués';

  @override
  String get seeDemoFeatureTour => 'Démo et visite guidée';

  @override
  String get replayInteractiveFeatureGuides =>
      'Revoir les guides interactifs et le tour de la sécurité';

  @override
  String get sendBugReport => 'Signaler un bug';

  @override
  String get somethingBrokenLetTeam =>
      'Un truc ne marche pas ? Dis-le à l\'équipe';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountQuestion => 'Supprimer le compte ?';

  @override
  String get thisActionIrreversibleAll =>
      'Cette action est irréversible. Tes identifiants de connexion et tout ce qui est stocké sur ce téléphone sont supprimés maintenant. Tes données dans le cloud (profil, trajets et traces GPS, motos, contacts d\'urgence, posts et messages) sont supprimées à la main dans les 30 jours suivant ta demande. Pour faire cette demande, écris à hello@blankframe.tech depuis l\'adresse avec laquelle tu t\'es inscrit.';

  @override
  String get deletePermanently => 'Supprimer définitivement';

  @override
  String get deletingAccount => 'Suppression du compte...';

  @override
  String errorDeletingAccount(Object e) {
    return 'Erreur lors de la suppression du compte : $e';
  }

  @override
  String get syncIssues => 'Problèmes de synchro';

  @override
  String get n1UpdateCouldntBe => '1 mise à jour n\'a pas pu être envoyée';

  @override
  String updatesCouldntBeSent(Object count) {
    return '$count mises à jour n\'ont pas pu être envoyées';
  }

  @override
  String get rideShare => 'Partage de trajet';

  @override
  String get endingLiveShare => 'Arrêt d\'un partage en direct';

  @override
  String get maintenanceLog => 'Carnet d\'entretien';

  @override
  String get cloudUpdate => 'Mise à jour cloud';

  @override
  String get everythingSynced => 'Tout est synchronisé';

  @override
  String get synced => 'Synchronisé';

  @override
  String get couldntSyncYetWell =>
      'Synchro impossible pour l\'instant. On continue d\'essayer en arrière-plan.';

  @override
  String get discardThisUpdate => 'Abandonner cette mise à jour ?';

  @override
  String get itWontBeSent =>
      'Elle ne sera pas envoyée. Cette action est irréversible.';

  @override
  String get signViewProfile => 'Connecte-toi pour voir ton profil';

  @override
  String get userBlocked => 'Utilisateur bloqué';

  @override
  String get reportUser => 'Signaler l\'utilisateur';

  @override
  String get blockUser => 'Bloquer l\'utilisateur';

  @override
  String couldntBlockRider(String error) {
    return 'Impossible de bloquer ce motard : $error';
  }

  @override
  String get publicLiveLinkTitle => 'Lien avec mot de passe (/r/@handle)';

  @override
  String get publicLiveLinkDesc =>
      'Chaque trajet est partagé sur /r/@username, et le lien garde l\'endroit où ton dernier trajet s\'est terminé (pratique si ton téléphone tombe). Seules les personnes qui ont ton mot de passe peuvent l\'ouvrir. Désactivé par défaut. Le bouton Partager pendant un trajet continue de créer un lien valable pour ce seul trajet.';

  @override
  String get publicLiveLinkPasswordTitle => 'Mot de passe du lien';

  @override
  String get publicLiveLinkPasswordBody =>
      'Toute personne qui ouvre ton lien doit entrer ce mot de passe. Prends au moins 12 caractères et ne le donne qu\'à des gens de confiance. Un nouveau mot de passe désactive l\'ancien. Le direct commence à ton prochain trajet.';

  @override
  String get publicLiveLinkPasswordTooShort =>
      'Utilise au moins 12 caractères.';

  @override
  String get publicLiveLinkChangePassword => 'Changer le mot de passe';

  @override
  String get publicLiveLinkSave => 'Enregistrer';

  @override
  String get audienceAnyFollower => 'Tous ceux qui te suivent';

  @override
  String get tapEditFinishSetting =>
      'Touche Modifier pour finir de configurer ton profil';

  @override
  String get riderNotFound => 'Motard introuvable';

  @override
  String ridingWithUsSince(Object createdAt) {
    return 'Roule avec nous depuis $createdAt';
  }

  @override
  String get followersLabel => 'abonnés';

  @override
  String get followingLabel => 'abonnements';

  @override
  String get message => 'Message';

  @override
  String get totalDistanceLower => 'distance totale';

  @override
  String get ridesLogged => 'trajets enregistrés';

  @override
  String get badges => 'Badges';

  @override
  String get noBadgesEarnedYet => 'Aucun badge gagné';

  @override
  String get myGarageLower => 'Mon garage';

  @override
  String get garage => 'Garage';

  @override
  String get whoCanSeeBikesChangeUnderEdit =>
      'Qui peut voir mes motos — à changer dans Modifier';

  @override
  String get thisProfilePrivate => 'Ce profil est privé';

  @override
  String get youreOffline => 'Tu es hors ligne';

  @override
  String get couldntLoadProfile => 'Impossible de charger le profil';

  @override
  String resetItemsButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remettre $count éléments à zéro',
      one: 'Remettre $count élément à zéro',
    );
    return '$_temp0';
  }

  @override
  String deleteBikeConfirmBody(int rides, String expected) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides trajets',
      one: '$rides trajet',
    );
    return 'Cela supprime définitivement $_temp0, avec les parcours et le carnet d\'entretien de cette moto, sur ce téléphone et dans le cloud. Tape « $expected » pour confirmer.';
  }

  @override
  String get svcTypeOilChange => 'Vidange';

  @override
  String get svcTypeAirFilter => 'Filtre à air';

  @override
  String get svcTypeChain => 'Graissage de chaîne';

  @override
  String get svcTypeTire => 'Contrôle des pneus';

  @override
  String get svcTypeRadiatorCoolant => 'Liquide de refroidissement';

  @override
  String get svcTypeFrontDiscPads => 'Plaquettes avant';

  @override
  String get svcTypeRearDrumPads => 'Mâchoires arrière';

  @override
  String get svcTypeBrakeFluid => 'Liquide de frein';

  @override
  String get svcTypeSparkPlug => 'Bougie';

  @override
  String get svcTypeBattery => 'Batterie';

  @override
  String get svcTypeValveClearance => 'Jeu aux soupapes';

  @override
  String get svcTypeClutchCable => 'Câble d\'embrayage';

  @override
  String get svcTypeSuspension => 'Suspension';

  @override
  String get svcTypeOilFilter => 'Filtre à huile';

  @override
  String get svcTypeChainTension => 'Tension de chaîne';

  @override
  String get svcTypeBrakeRotors => 'Disques de frein';

  @override
  String get svcTypeForkSeals => 'Huile et joints de fourche';

  @override
  String get svcTypeWheelBearings => 'Roulements de roue';

  @override
  String get svcTypeDriveBelt => 'Courroie';

  @override
  String get svcTypeThrottleCables => 'Gaz et câbles';

  @override
  String get svcTypeFuel => 'Carburant';

  @override
  String get svcTypeCustom => 'Perso';

  @override
  String get svcDescOilChange =>
      'Vidanger l\'huile moteur et la remplacer par de l\'huile neuve.';

  @override
  String get svcDescOilFilter =>
      'Remplacer le filtre à huile pour éviter l\'accumulation d\'impuretés.';

  @override
  String get svcDescAirFilter =>
      'Nettoyer ou remplacer le filtre pour que le moteur respire bien.';

  @override
  String get svcDescChain => 'Nettoyer la crasse de la chaîne et la graisser.';

  @override
  String get svcDescChainTension =>
      'Vérifier la tension de la chaîne et aligner la roue arrière.';

  @override
  String get svcDescTire =>
      'Contrôler la pression, l\'usure et les craquelures des pneus.';

  @override
  String get svcDescRadiatorCoolant =>
      'Vidanger et remplacer le liquide de refroidissement.';

  @override
  String get svcDescFrontDiscPads =>
      'Vérifier l\'épaisseur de garniture des plaquettes avant.';

  @override
  String get svcDescRearDrumPads =>
      'Contrôler les plaquettes arrière ou les mâchoires du tambour.';

  @override
  String get svcDescBrakeFluid =>
      'Purger et refaire le niveau de liquide de frein DOT.';

  @override
  String get svcDescSparkPlug =>
      'Contrôler l\'écartement des électrodes ou changer les bougies.';

  @override
  String get svcDescBattery =>
      'Tester la tension aux bornes, les connexions et la charge.';

  @override
  String get svcDescValveClearance =>
      'Mesurer et régler le jeu aux soupapes d\'admission et d\'échappement.';

  @override
  String get svcDescClutchCable =>
      'Vérifier la garde au levier et graisser le câble d\'embrayage.';

  @override
  String get svcDescThrottleCables =>
      'Contrôler le jeu et le retour de la poignée de gaz, graisser les câbles.';

  @override
  String get svcDescSuspension =>
      'Contrôler l\'amortisseur arrière et les bagues de biellettes.';

  @override
  String get svcDescForkSeals =>
      'Chercher les suintements aux joints spi de fourche et changer l\'huile.';

  @override
  String get svcDescBrakeRotors =>
      'Mesurer l\'épaisseur des disques et vérifier qu\'ils ne sont pas voilés.';

  @override
  String get svcDescWheelBearings =>
      'Chercher du jeu ou des points durs dans les roulements avant et arrière.';

  @override
  String get svcDescDriveBelt =>
      'Vérifier la flèche, les dents et la tension de la courroie.';

  @override
  String get svcDescFuel =>
      'Suivre les pleins, l\'autonomie et le type de carburant.';

  @override
  String get svcDescCustom => 'Contrôle défini par toi.';

  @override
  String get maintCatEngine => 'Moteur et fluides';

  @override
  String get maintCatDrivetrain => 'Transmission et commandes';

  @override
  String get maintCatBraking => 'Freinage';

  @override
  String get maintCatChassisElectrical => 'Partie-cycle et électricité';

  @override
  String serviceOverdueBy(String item, String km) {
    return '$item · $km km de retard';
  }

  @override
  String serviceDueIn(String item, String km) {
    return '$item · dans $km km';
  }

  @override
  String get noReviewsYet => 'Aucun avis';

  @override
  String get pickLocationMapFirst =>
      'Choisis d\'abord l\'endroit sur la carte.';

  @override
  String get takeAPhoto => 'Prendre une photo';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get couldNotOpenCamera =>
      'Impossible d\'ouvrir l\'appareil photo ou la galerie.';

  @override
  String get couldntLookThatSpot =>
      'Impossible d\'identifier cet endroit — décris-le toi-même.';

  @override
  String get photoDidntUploadSaving =>
      'La photo n\'a pas été envoyée — le lieu est enregistré sans elle.';

  @override
  String couldNotAddPlace(Object e) {
    return 'Impossible d\'ajouter le lieu : $e';
  }

  @override
  String get addPhotoOptional => 'Ajouter une photo (facultatif)';

  @override
  String get shopfrontPictureMakesThis =>
      'Une photo de la devanture aide à repérer l\'endroit';

  @override
  String get couldntLoadThatPhoto => 'Impossible de charger cette photo';

  @override
  String get replacePhoto => 'Remplacer la photo';

  @override
  String get removePhoto => 'Retirer la photo';

  @override
  String get addPlace => 'Ajouter un lieu';

  @override
  String get location => 'Emplacement';

  @override
  String get category => 'Catégorie';

  @override
  String get nameStar => 'Nom *';

  @override
  String get eGRahmanMotors => 'ex. Rahman Motors';

  @override
  String get addressOptional => 'Adresse (facultatif)';

  @override
  String get eGBesideOmuk => 'ex. À côté de l\'école Omuk, Mirpur 10';

  @override
  String get writeItWayYoud =>
      'Écris-le comme tu l\'expliquerais à un pote — des repères, pas une adresse postale. « À côté de l\'école Omuk » ou « juste après le rond-point Mirpur 10 » aide bien plus ici.';

  @override
  String get lookingUp => 'Recherche…';

  @override
  String get usePinsArea => 'Utiliser la zone du repère';

  @override
  String get phoneOptional => 'Téléphone (facultatif)';

  @override
  String get hoursOptional => 'Horaires (facultatif)';

  @override
  String get eG9am9pm => 'ex. 9h - 21h, ou 24h/24';

  @override
  String get haventAddedAnyPlaces => 'Tu n\'as encore ajouté aucun lieu';

  @override
  String verified(Object displayName) {
    return '$displayName · Vérifié';
  }

  @override
  String get youveAlreadyReviewedThis =>
      'Tu as déjà donné ton avis sur ce lieu.';

  @override
  String couldNotSubmitReview(Object e) {
    return 'Impossible d\'envoyer l\'avis : $e';
  }

  @override
  String reviewPhotoUploadFailed(String e) {
    return 'Les photos n\'ont pas été envoyées ($e). Ton avis est conservé — touche Envoyer l\'avis pour réessayer.';
  }

  @override
  String get place => 'Lieu';

  @override
  String get placeNotFound => 'Lieu introuvable';

  @override
  String get addReview => 'Donner ton avis';

  @override
  String get rateThisPlace => 'Noter ce lieu';

  @override
  String get shareExperience => 'Raconte ton expérience...';

  @override
  String get submitReview => 'Envoyer l\'avis';

  @override
  String get reviews => 'Avis';

  @override
  String get noReviewsYetBe => 'Aucun avis — donne le premier !';

  @override
  String get officialPoint => 'Point officiel';

  @override
  String get n00Reviews => '★ 0 (0 avis)';

  @override
  String get couldntOpenMapsApp =>
      'Impossible d\'ouvrir une appli de cartes pour l\'itinéraire';

  @override
  String get couldntOpenDialler => 'Impossible d\'ouvrir le téléphone';

  @override
  String get call => 'Appeler';

  @override
  String get youLabel => 'Toi';

  @override
  String get recordThisRideThrottleiq =>
      'Enregistrer ce trajet dans ThrottleIQ ?';

  @override
  String get mapsAppGivesDirections =>
      'Ton appli de cartes te guide. ThrottleIQ peut enregistrer le trajet en arrière-plan en même temps.';

  @override
  String get recordGo => 'Enregistrer et partir';

  @override
  String get justDirections => 'Juste le guidage';

  @override
  String get dontAskAgain => 'Ne plus demander';

  @override
  String get noNewPlacesFound => 'Aucun nouveau lieu trouvé à proximité';

  @override
  String couldNotImportNearby(Object e) {
    return 'Impossible d\'importer les lieux proches : $e';
  }

  @override
  String get importNearbyPlacesFrom =>
      'Importer les lieux proches depuis OpenStreetMap';

  @override
  String get allFilter => 'Tous';

  @override
  String get browseRoutes => 'Voir les itinéraires →';

  @override
  String get openSettings => 'Ouvrir les Réglages';

  @override
  String get placesCommunityNote =>
      'Cette carte est faite par des motards comme toi. Plus il y a de lieux ajoutés près de chez toi, plus elle est utile. Tu connais un bon garage ? Ajoute-le.';

  @override
  String get inviteFriendsNote =>
      'Rouler entre amis, c\'est mieux. Invite ceux avec qui tu roules.';

  @override
  String inviteFriendsMessage(String url) {
    return 'J\'enregistre mes sorties moto avec ThrottleIQ. Installe-la et viens rouler avec moi : $url';
  }

  @override
  String get noPlacesNearbyYet => 'Aucun lieu à proximité';

  @override
  String get addGarageFuelPump =>
      'Ajoute un atelier, une station, un magasin de pièces ou un café motard pour aider les autres.';

  @override
  String get addPlaceLower => 'Ajouter un lieu';

  @override
  String get placesHubTabPlaces => 'Lieux';

  @override
  String get placesHubTabRoutes => 'Itinéraires';

  @override
  String get placesHubTabSaved => 'Enregistrés';

  @override
  String get placesSearchHint => 'Stations, ateliers, cafés motards…';

  @override
  String get placesClearSearch => 'Effacer la recherche';

  @override
  String get placesFiltersTooltip => 'Filtres';

  @override
  String get placesMapView => 'Carte';

  @override
  String get placesFullMap => 'Carte plein écran';

  @override
  String get placesExitFullMap => 'Quitter le plein écran';

  @override
  String get placesListView => 'Liste';

  @override
  String get placesLocateMe => 'Centrer sur moi';

  @override
  String get placesRadiusLabel => 'Rayon de recherche';

  @override
  String placesRadiusKm(String km) {
    return '$km km';
  }

  @override
  String get placesSortLabel => 'Trier par';

  @override
  String get placesSortDistance => 'Plus proches';

  @override
  String get placesSortRating => 'Mieux notés';

  @override
  String get placesVerifiedOnly => 'Lieux vérifiés uniquement';

  @override
  String get placesVerifiedOnlyHint => 'Contrôlés par l\'équipe ThrottleIQ';

  @override
  String get placesFeaturesLabel => 'Services';

  @override
  String get placesFiltersReset => 'Réinitialiser';

  @override
  String get placesNoMatches => 'Aucun lieu ne correspond';

  @override
  String get placesNoMatchesHint =>
      'Essaie un rayon plus large, une autre catégorie ou moins de filtres.';

  @override
  String get placesClearFilters => 'Effacer les filtres';

  @override
  String placesWidenRadius(String km) {
    return 'Chercher à $km km';
  }

  @override
  String get placesSearchWider => 'Élargir la recherche';

  @override
  String placesSearchingWider(String km) {
    return 'Recherche élargie : $km km…';
  }

  @override
  String placesNothingWithin(String km) {
    return 'Rien dans un rayon de $km km.';
  }

  @override
  String get placesWideSearchCapped =>
      'Limite de recherche élargie atteinte pour l\'instant. Seuls les lieux proches sont affichés ; réessaie plus tard.';

  @override
  String get placesWideSearchCoolDown =>
      'Attends quelques secondes avant d\'élargir encore la recherche.';

  @override
  String get placesWideSearchPaused =>
      'La recherche élargie est coupée tant que ThrottleIQ dépasse sa limite serveur du jour.';

  @override
  String get placesWideSearchFailed =>
      'Impossible d\'élargir la recherche. Vérifie ta connexion et réessaie.';

  @override
  String get placeTagOpen24h => 'Ouvert 24h/24';

  @override
  String get placeTagOctane95 => 'SP95';

  @override
  String get placeTagDigitalPayment => 'Paiement sans espèces';

  @override
  String get placeTagEfiDiagnostics => 'Diagnostic injection';

  @override
  String get placeTagPunctureRepair => 'Réparation crevaison';

  @override
  String get placeTagPaddockStand => 'Béquille d\'atelier';

  @override
  String get placeTagGenuineParts => 'Pièces d\'origine';

  @override
  String get placeTagBikeParking => 'Parking moto';

  @override
  String get placeTagRestrooms => 'Toilettes';

  @override
  String placeApproxMinutes(int minutes) {
    return '~$minutes min';
  }

  @override
  String get placeVerifiedBadge => 'Vérifié';

  @override
  String get placeRiderApproved => 'Validé par les motards';

  @override
  String get placeRiderApprovedHint =>
      'Noté 4,5★ ou plus par au moins 5 motards ThrottleIQ';

  @override
  String placeGoogleRatingBadge(String rating, int count) {
    return '★ $rating ($count Google)';
  }

  @override
  String placeRiderRatingBadge(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motards',
      one: '$count motard',
    );
    return '★ $rating ($_temp0)';
  }

  @override
  String get placeSave => 'Enregistrer';

  @override
  String get placeSavedLabel => 'Enregistré';

  @override
  String get placeSavedSnack =>
      'Enregistré — à retrouver dans l\'onglet Enregistrés, même hors ligne';

  @override
  String get placeUnsavedSnack => 'Retiré des lieux enregistrés';

  @override
  String get placeSaveFailed =>
      'Impossible de mettre à jour tes lieux enregistrés';

  @override
  String radarWithin(String km) {
    return 'à moins de $km km';
  }

  @override
  String get placesScanOsmTitle => 'Rien sur la carte par ici';

  @override
  String get placesScanOsmBody =>
      'ThrottleIQ peut récupérer les stations, ateliers et magasins de pièces du coin sur OpenStreetMap, la carte communautaire gratuite. Ça ne se lance que si tu touches le bouton, et un lieu n\'est jamais ajouté deux fois.';

  @override
  String get placesScanOsm => 'Scanner OpenStreetMap';

  @override
  String get placesScanning => 'Scan en cours…';

  @override
  String get placesOsmDialogTitle => 'Importer depuis OpenStreetMap ?';

  @override
  String placesOsmDialogBody(String km) {
    return 'Ajoute les stations, ateliers et magasins de pièces à moins de $km km qu\'OpenStreetMap connaît et que ThrottleIQ n\'a pas encore. Les lieux déjà présents ne sont pas dupliqués.';
  }

  @override
  String get placesOsmImportAction => 'Importer';

  @override
  String get placesMoreActions => 'Plus';

  @override
  String get placesAddedByMe => 'Lieux que j\'ai ajoutés';

  @override
  String get placesLocationDeniedTitle => 'ThrottleIQ ne voit pas ta position';

  @override
  String get placesAllowLocation => 'Autoriser la position';

  @override
  String get placesGpsOffTitle => 'Le GPS est coupé';

  @override
  String get placesOfflineTitle => 'Tu es hors ligne';

  @override
  String get placesOfflineBody =>
      'Il faut du réseau pour les lieux proches. Tes lieux enregistrés marchent toujours hors ligne.';

  @override
  String get placesOpenSaved => 'Voir les lieux enregistrés';

  @override
  String get savedPlacesEmptyTitle => 'Aucun lieu enregistré';

  @override
  String get savedPlacesEmptyBody =>
      'Touche le marque-page d\'un lieu pour le garder ici. Les lieux enregistrés marchent même sans réseau.';

  @override
  String get savedPlacesContributedBody =>
      'Vois et gère les endroits que tu as ajoutés pour les autres motards.';

  @override
  String get addPlaceFeaturesLabel => 'Services (facultatif)';

  @override
  String get addPlaceFeaturesHint =>
      'Qu\'est-ce que le prochain motard sera content de savoir ?';

  @override
  String placesResultCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux',
      one: '$count lieu',
    );
    return '$_temp0';
  }

  @override
  String couldNotUpdateVisibility(Object e) {
    return 'Impossible de changer la visibilité : $e';
  }

  @override
  String get deleteRouteQuestion => 'Supprimer l\'itinéraire ?';

  @override
  String get thisRemovesSavedRoute =>
      'L\'itinéraire enregistré est supprimé. Le trajet dont il vient reste intact.';

  @override
  String get deleteRouteTitle => 'Supprimer l\'itinéraire';

  @override
  String get routeNotFound => 'Itinéraire introuvable';

  @override
  String get turns => 'Virages';

  @override
  String get ridden => 'Parcouru';

  @override
  String get privateLabel => 'Privé';

  @override
  String get anyRiderCanFind =>
      'Tous les motards peuvent trouver et suivre cet itinéraire';

  @override
  String get onlyCanSeeThis => 'Toi seul peux voir cet itinéraire';

  @override
  String get startNavigation => 'Lancer la navigation';

  @override
  String get turnByTurn => 'Pas à pas';

  @override
  String get derivedFromRecordedTrack =>
      'Calculé d\'après la trace enregistrée — les distances suivent l\'itinéraire.';

  @override
  String get sharedByAnotherRider => 'Partagé par un autre motard';

  @override
  String sharedBy(Object value) {
    return 'Partagé par $value';
  }

  @override
  String get canRideItBut =>
      'Tu peux le suivre, mais seul son propriétaire peut le modifier ou le supprimer.';

  @override
  String get locationPermissionOffSo =>
      'L\'accès à la position est désactivé, donc impossible de suivre les virages. Active-le dans les Réglages pour naviguer.';

  @override
  String get locationServicesOffTurn =>
      'La localisation est désactivée. Active-la pour naviguer.';

  @override
  String get thisRouteHasNo => 'Cet itinéraire n\'a pas de trace à suivre.';

  @override
  String offRouteFromLine(Object distanceM) {
    return 'Hors itinéraire — à $distanceM de la trace';
  }

  @override
  String get remaining => 'Restant';

  @override
  String get eta => 'Arrivée';

  @override
  String get end => 'Fin';

  @override
  String get etaUnderAMinute => '<1 min';

  @override
  String etaMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String etaHoursMinutes(Object hours, Object minutes) {
    return '$hours h $minutes min';
  }

  @override
  String navInDistance(Object distance) {
    return 'dans $distance';
  }

  @override
  String get navArrivedStillRecording =>
      'Tu es arrivé — l\'enregistrement continue';

  @override
  String get navGuidanceStoppedStillRecording =>
      'Guidage coupé. Ton trajet continue de s\'enregistrer.';

  @override
  String get navStopGuidance => 'Arrêter le guidage';

  @override
  String navRoutePreflightSummary(Object distance, Object turns) {
    return '$distance · $turns virages';
  }

  @override
  String get navRecordsRideExplainer =>
      'Suivre cet itinéraire enregistre un trajet, exactement comme le bouton Rouler.';

  @override
  String get navAttachExplainer =>
      'Le guidage sera ajouté au trajet que tu enregistres déjà.';

  @override
  String get navStartRideAndGuide => 'Démarrer et me guider';

  @override
  String get navGuideOnThisRide => 'Me guider sur ce trajet';

  @override
  String followedRoutePill(Object name) {
    return 'Itinéraire : $name';
  }

  @override
  String get routes => 'Itinéraires';

  @override
  String get myRoutes => 'Mes itinéraires';

  @override
  String get discover => 'Découvrir';

  @override
  String get noSavedRoutesYet => 'Aucun itinéraire enregistré';

  @override
  String get noPublicRoutesYet => 'Aucun itinéraire public';

  @override
  String get finishRideThenTap =>
      'Termine un trajet, puis touche « Créer un itinéraire » sur l\'écran de partage.';

  @override
  String get publicRoutesOtherRiders =>
      'Les itinéraires publics des autres motards apparaîtront ici.';

  @override
  String routeRiddenSummary(Object distanceKm, Object timesRidden) {
    return '$distanceKm km · parcouru $timesRidden×';
  }

  @override
  String get thisRideHasNo =>
      'Ce trajet n\'a pas de trace à enregistrer comme itinéraire.';

  @override
  String get routeSaved => 'Itinéraire enregistré';

  @override
  String get loadingTrack => 'Chargement de la trace…';

  @override
  String kmPoints(Object distanceKm, Object polylineCount) {
    return '$distanceKm km · $polylineCount points';
  }

  @override
  String get routeName => 'Nom de l\'itinéraire';

  @override
  String get eGDhakaMawa => 'ex. Lyon – Annecy du matin';

  @override
  String get giveRouteName => 'Donne un nom à l\'itinéraire';

  @override
  String get roadSurfaceBestTime =>
      'État de la route, meilleur moment, où s\'arrêter…';

  @override
  String get saveRoute => 'Enregistrer l\'itinéraire';

  @override
  String get topSpeed => 'Vitesse max';

  @override
  String get bestScore => 'Meilleur score';

  @override
  String get allRides => 'Tous les trajets';

  @override
  String get noRidesYetDot => 'Aucun trajet.';

  @override
  String showing(Object shownCount, Object sortedCount) {
    return '$shownCount sur $sortedCount affichés';
  }

  @override
  String get distanceLower => 'distance';

  @override
  String get topLower => 'max';

  @override
  String hardBrakesRapidAccel(
      int hardBrakeCount, Object rapidAccelCount, int highJerkCount) {
    String _temp0 = intl.Intl.pluralLogic(
      hardBrakeCount,
      locale: localeName,
      other: '$hardBrakeCount freinages brusques',
      one: '$hardBrakeCount freinage brusque',
    );
    String _temp1 = intl.Intl.pluralLogic(
      highJerkCount,
      locale: localeName,
      other: '$highJerkCount à-coups',
      one: '$highJerkCount à-coup',
    );
    return '$_temp0 · $rapidAccelCount fortes accél. · $_temp1';
  }

  @override
  String get journey => 'Ton aventure';

  @override
  String get goRideStartJourney => 'Va rouler pour lancer ton aventure.';

  @override
  String get totalKm => 'km au total';

  @override
  String level(Object level, Object rank) {
    return 'Niveau $level · $rank';
  }

  @override
  String get distanceOverTime => 'Distance dans le temps';

  @override
  String get avgSpeedOverTime => 'Vitesse moy. dans le temps';

  @override
  String badgesEarnedCount(Object earnedCount, Object badgesCount) {
    return '$earnedCount sur $badgesCount gagnés';
  }

  @override
  String get avgSpeedLower => 'vit. moy.';

  @override
  String get topSpeedLower => 'vit. max';

  @override
  String get score => 'score';

  @override
  String get recentRides => 'Trajets récents';

  @override
  String get rides => 'Tes trajets';

  @override
  String shown(Object showing, Object total) {
    return '$showing sur $total affichés';
  }

  @override
  String badgeFamilyEarned(
      Object family, Object earnedCount, Object badgesCount) {
    return '$family, $earnedCount sur $badgesCount gagnés';
  }

  @override
  String youProgress(Object progress, Object unit) {
    return 'Toi : $progress $unit';
  }

  @override
  String nextGo(Object def, Object progress, Object unit) {
    return 'Prochain : $def — encore $progress $unit';
  }

  @override
  String get everyTierEarnedNothing =>
      'Tous les paliers sont gagnés. Plus rien à aller chercher ici.';

  @override
  String earnedThreshold(Object threshold) {
    return 'Gagné. $threshold';
  }

  @override
  String youreAt(
      Object threshold, Object progress, Object threshold2, Object unit) {
    return '$threshold Tu en es à $progress sur $threshold2 $unit.';
  }

  @override
  String get notEnoughRidesYet => 'Pas encore assez de trajets';

  @override
  String get ridesAnalyticsTab => 'Analyse';

  @override
  String get ridesHistoryTab => 'Historique';

  @override
  String riderLevel(int level) {
    return 'Niveau $level';
  }

  @override
  String get chartDistancePerRide => 'Distance par trajet';

  @override
  String get chartWeeklyDistance => 'Distance par semaine';

  @override
  String get chartAvgSpeed => 'Vitesse moyenne';

  @override
  String get chartTopSpeed => 'Vitesse max';

  @override
  String get chartRideDuration => 'Durée des trajets';

  @override
  String get chartMovingVsStopped => 'En mouvement ou à l\'arrêt';

  @override
  String get chartJamTime => 'Temps dans les bouchons';

  @override
  String get chartRidingScore => 'Score de conduite';

  @override
  String get chartHardBraking => 'Freinages brusques';

  @override
  String get chartRapidAccel => 'Fortes accélérations';

  @override
  String get chartOverspeed => 'Alertes vitesse par trajet';

  @override
  String get chartMaxLean => 'Angle max par trajet';

  @override
  String get chartPeakG => 'G max en virage par trajet';

  @override
  String get chartElevationGain => 'Dénivelé positif par trajet';

  @override
  String get chartActivityCalendar => 'Jours roulés';

  @override
  String get chartHourOfDay => 'Trajets par heure';

  @override
  String get chartWeekday => 'Trajets par jour de semaine';

  @override
  String get chartDistanceByBike => 'Distance par moto';

  @override
  String get chartLongestRides => 'Plus longs trajets';

  @override
  String get analyticsRange7d => '7 j';

  @override
  String get analyticsRange30d => '30 j';

  @override
  String get analyticsRange90d => '90 j';

  @override
  String get analyticsRange1y => '1 an';

  @override
  String get analyticsRangeAll => 'Tout';

  @override
  String get analyticsMin => 'Min';

  @override
  String get analyticsMax => 'Max';

  @override
  String get analyticsAvg => 'Moyenne';

  @override
  String get analyticsTotal => 'Total';

  @override
  String get analyticsTrend => 'vs avant';

  @override
  String get analyticsNoTrend => 'Pas de données avant';

  @override
  String get analyticsInsight => 'À retenir';

  @override
  String get analyticsData => 'Données';

  @override
  String get analyticsDownloadData => 'Télécharger les données';

  @override
  String get analyticsExportFailed => 'Impossible d\'exporter les données';

  @override
  String analyticsShareSubject(String chart) {
    return 'ThrottleIQ : $chart';
  }

  @override
  String get analyticsColDate => 'Date';

  @override
  String get analyticsColWeekOf => 'Semaine du';

  @override
  String get analyticsColHour => 'Heure';

  @override
  String get analyticsColDay => 'Jour';

  @override
  String get analyticsColBike => 'Moto';

  @override
  String get analyticsColRides => 'Trajets';

  @override
  String get analyticsColMoving => 'En mouvement';

  @override
  String get analyticsColStopped => 'À l\'arrêt';

  @override
  String get analyticsColLateral => 'Virage';

  @override
  String get analyticsColAccel => 'Accélération';

  @override
  String get analyticsColBrake => 'Freinage';

  @override
  String get analyticsColClimb => 'Montée';

  @override
  String get analyticsColDescent => 'Descente';

  @override
  String get analyticsUnitMin => 'min';

  @override
  String get analyticsUnitRides => 'trajets';

  @override
  String get analyticsUnitEvents => 'événements';

  @override
  String get analyticsUnknownBike => 'Moto inconnue';

  @override
  String get yearInReviewTitle => 'Bilan de l\'année';

  @override
  String yearInReviewHeading(String year) {
    return 'Mon année $year sur deux roues';
  }

  @override
  String get yearInReviewLongestRide => 'Plus long trajet';

  @override
  String get yearInReviewFavouriteBike => 'Moto préférée';

  @override
  String get yearInReviewShareFailed =>
      'Impossible de créer l\'image. Réessaie.';

  @override
  String get yearInReviewLoadFailed => 'Impossible de charger tes trajets.';

  @override
  String get yearInReviewRideTime => 'Temps de route';

  @override
  String yearInReviewHours(String hours) {
    return '$hours h';
  }

  @override
  String get yearInReviewBusiestMonth => 'Plus gros mois';

  @override
  String yearInReviewVsYear(String change, String year) {
    return '$change vs $year';
  }

  @override
  String get yearInReviewGetApp =>
      'Suis tes trajets gratuitement avec ThrottleIQ. Scanne pour l\'avoir sur Google Play.';

  @override
  String yearInReviewHeadingSoFar(String year) {
    return 'Mon année $year sur deux roues, pour l\'instant';
  }

  @override
  String yearInReviewVsYearSoFar(String change, String year) {
    return '$change vs même date en $year';
  }

  @override
  String yearInReviewBanner(String year) {
    return 'Ton année $year sur deux roues est prête. Touche pour la voir et la partager.';
  }

  @override
  String get yearStoryCoverSub => 'Le bilan de mes trajets par ThrottleIQ';

  @override
  String get yearStoryFooter => 'Gratuit sur Google Play';

  @override
  String get yearStoryDistanceKicker => 'Distance parcourue';

  @override
  String yearStoryEarthLaps(String laps) {
    return '$laps× le tour de la Terre';
  }

  @override
  String yearStoryEarthShare(String percent) {
    return '$percent % du tour de la Terre';
  }

  @override
  String yearStoryCoxTrips(String times) {
    return '$times× le trajet Dhaka – Cox\'s Bazar';
  }

  @override
  String get yearStoryRidesKicker => 'Trajets cette année';

  @override
  String yearStoryActiveDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Sur $days jours différents',
      one: 'Sur $days jour',
    );
    return '$_temp0';
  }

  @override
  String yearStoryStreak(int days) {
    return 'Plus longue série : $days jours d\'affilée';
  }

  @override
  String get yearStoryTimeKicker => 'Heures en selle';

  @override
  String get yearStoryHoursUnit => 'h';

  @override
  String yearStoryTimeDays(String days) {
    return 'Soit $days jours, 24h/24';
  }

  @override
  String yearStoryAvgRide(String minutes) {
    return 'Trajet moyen : $minutes min';
  }

  @override
  String yearStoryMonthKm(String distance) {
    return '$distance parcourus ce mois-là';
  }

  @override
  String get yearStoryWeekdayKicker => 'Jour préféré pour rouler';

  @override
  String yearStoryWeekdayShare(String percent) {
    return '$percent % de mes trajets';
  }

  @override
  String get yearStoryClockKicker => 'Mon horloge de motard';

  @override
  String get yearStoryEarlyBird => 'Lève-tôt';

  @override
  String get yearStoryDaylight => 'Plein jour';

  @override
  String get yearStorySunset => 'Chasseur de couchants';

  @override
  String get yearStoryNightOwl => 'Oiseau de nuit';

  @override
  String yearStoryEarlyBirdLine(String percent) {
    return '$percent % de mes trajets ont commencé à l\'aube';
  }

  @override
  String yearStoryDaylightLine(String percent) {
    return '$percent % de mes trajets se sont faits en plein jour';
  }

  @override
  String yearStorySunsetLine(String percent) {
    return '$percent % de mes trajets ont commencé vers le coucher du soleil';
  }

  @override
  String yearStoryNightOwlLine(String percent) {
    return '$percent % de mes trajets ont commencé à la nuit tombée';
  }

  @override
  String yearStoryOnDate(String date) {
    return 'Le $date';
  }

  @override
  String yearStoryRoute(String name) {
    return 'Itinéraire : $name';
  }

  @override
  String yearStoryLongestVsAvg(String times) {
    return '$times× mon trajet moyen';
  }

  @override
  String get yearStoryClimbKicker => 'Mètres grimpés';

  @override
  String get yearStoryMetresUnit => 'm';

  @override
  String yearStoryEverestTimes(String times) {
    return '$times× l\'Everest';
  }

  @override
  String yearStoryEverestShare(String percent) {
    return '$percent % de l\'Everest';
  }

  @override
  String get yearStoryLeanKicker => 'Plus gros angle';

  @override
  String get yearStoryLeanNote => 'Estimé d\'après le GPS';

  @override
  String yearStoryBikeShare(String count, String total) {
    return '$count de mes $total trajets';
  }

  @override
  String get yearStoryGrowthKicker => 'Niveau supérieur';

  @override
  String yearStoryGrowthMore(String year) {
    return 'de kilomètres en plus qu\'en $year';
  }

  @override
  String yearStoryGrowthMoreSoFar(String year) {
    return 'de kilomètres en plus qu\'à la même date en $year';
  }

  @override
  String get yearStoryMute => 'Couper la musique';

  @override
  String get yearStoryUnmute => 'Mettre la musique';

  @override
  String get yearStoryNext => 'Page suivante';

  @override
  String get yearStoryPrevious => 'Page précédente';

  @override
  String get yearStoryReplay => 'Revoir';

  @override
  String get yearStoryChooseYear => 'Choisir l\'année';

  @override
  String get yearStoryShareSlide => 'Partager';

  @override
  String get yearStoryVideoKicker => 'Encore une chose';

  @override
  String get yearStoryVideoTitle => 'Toute ton année en une vidéo';

  @override
  String yearStoryVideoBody(String seconds) {
    return '$seconds secondes en musique, au format Reels, Shorts et Statut.';
  }

  @override
  String get yearStoryVideoCreate => 'Créer la vidéo';

  @override
  String yearStoryVideoMaking(String percent) {
    return 'Création de ta vidéo… $percent %';
  }

  @override
  String get yearStoryVideoKeepOpen => 'Garde cet écran ouvert.';

  @override
  String get yearStoryVideoShare => 'Partager la vidéo';

  @override
  String get yearStoryVideoSave => 'Enregistrer dans Photos';

  @override
  String get yearStoryVideoSaved => 'Vidéo enregistrée dans tes photos.';

  @override
  String get yearStoryVideoFailed => 'Impossible de créer la vidéo. Réessaie.';

  @override
  String get analyticsTapForDetails => 'Touche un graphique pour le détail';

  @override
  String get insightNotEnoughData =>
      'Pas encore assez de trajets sur cette période.';

  @override
  String insightTrendUp(String percent) {
    return 'En hausse de $percent % par rapport à la période précédente.';
  }

  @override
  String insightTrendDown(String percent) {
    return 'En baisse de $percent % par rapport à la période précédente.';
  }

  @override
  String get insightTrendFlat => 'À peu près comme la période précédente.';

  @override
  String insightPeakValue(String value, String date) {
    return 'Ton maximum : $value le $date.';
  }

  @override
  String insightPeakHour(String hour) {
    return 'Tu roules le plus souvent vers $hour.';
  }

  @override
  String insightPeakWeekday(String day) {
    return '$day : c\'est le jour où tu roules le plus.';
  }

  @override
  String insightTopBike(String bike, String percent) {
    return '$bike fait $percent % de ta distance.';
  }

  @override
  String insightStreak(int current, int longest) {
    return 'Tu as roulé $current jours d\'affilée. Ton record est de $longest.';
  }

  @override
  String insightStreakRecordOnly(int longest) {
    return 'Ta plus longue série de jours roulés est de $longest.';
  }

  @override
  String insightLongestRide(String value, String date) {
    return 'Ton plus long trajet : $value le $date.';
  }

  @override
  String insightCleanRides(int clean, int total) {
    return '$clean trajets sur $total n\'en ont eu aucun.';
  }

  @override
  String insightStoppedShare(String percent) {
    return 'Tu as passé $percent % de ton temps de trajet à l\'arrêt.';
  }

  @override
  String insightPeakLean(String value, String date) {
    return 'Ton plus gros angle : environ $value le $date. Estimé d\'après le GPS, donc à prendre comme un repère.';
  }

  @override
  String insightTotalClimb(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trajets',
      one: '$count trajet',
    );
    return 'Tu as grimpé $value au total sur $_temp0.';
  }

  @override
  String get cropPhoto => 'Recadrer la photo';

  @override
  String get free => 'Libre';

  @override
  String get couldNotOpenThat => 'Impossible d\'ouvrir cette photo.';

  @override
  String get couldNotSaveCropped =>
      'Impossible d\'enregistrer la photo recadrée.';

  @override
  String get done => 'Terminé';

  @override
  String get rotate => 'Pivoter';

  @override
  String get pleaseDescribeProblemBefore =>
      'Décris le problème avant d\'envoyer.';

  @override
  String get couldNotSendReport =>
      'Impossible d\'envoyer le rapport. Réessaie.';

  @override
  String get describeWhatHappenedUid =>
      'Décris ce qui s\'est passé. Ton UID et la version de l\'appli sont ajoutés automatiquement.';

  @override
  String get eGMessagesWouldnt =>
      'ex. « Les messages ne partaient pas — j\'ai eu une erreur d\'autorisation. »';

  @override
  String get sending => 'Envoi…';

  @override
  String get sendReport => 'Envoyer le rapport';

  @override
  String get startCaps => 'DÉPART';

  @override
  String get finishCaps => 'ARRIVÉE';

  @override
  String waypoint(Object selectedPointIndex, Object polylineCount) {
    return 'Point n° $selectedPointIndex sur $polylineCount';
  }

  @override
  String gpsPointsTapRoute(Object polylineCount) {
    return '$polylineCount points GPS • Touche le parcours pour voir les points';
  }

  @override
  String get saveRouteTitle => 'Enregistrer l\'itinéraire';

  @override
  String get dragMapMovePin => 'Déplace la carte pour bouger le repère';

  @override
  String get noRouteRecorded => 'Aucun parcours enregistré';

  @override
  String get sortRecent => 'Récents';

  @override
  String importedPlaces(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lieux importés d\'OpenStreetMap',
      one: '$count lieu importé d\'OpenStreetMap',
    );
    return '$_temp0';
  }

  @override
  String get errOffline =>
      'Tu es hors ligne. Vérifie ta connexion internet et réessaie.';

  @override
  String get errTimeout =>
      'C\'est trop long. Vérifie ta connexion et réessaie.';

  @override
  String get errNoPermission => 'Tu n\'as pas l\'autorisation de voir ceci.';

  @override
  String get errNotFound =>
      'Introuvable — l\'élément a peut-être été supprimé.';

  @override
  String get errTooManyRequests =>
      'La base de données de ThrottleIQ est surchargée : trop de motards l\'utilisent en ce moment. Réessaie plus tard.';

  @override
  String get overQuotaBar =>
      'La base de données de ThrottleIQ est surchargée : trop de motards l\'utilisent en ce moment. Tes données sont en sécurité sur ce téléphone et seront envoyées automatiquement, en général dans la journée.';

  @override
  String get errNotReady =>
      'Ce n\'est pas encore prêt. Réessaie dans quelques minutes.';

  @override
  String get errLoadGeneric =>
      'Un problème est survenu au chargement. Réessaie.';

  @override
  String get errUnknown => 'Une erreur inconnue s\'est produite';

  @override
  String get authUserNotFound =>
      'Aucun compte avec cet e-mail. Inscris-toi d\'abord.';

  @override
  String get authWrongPassword => 'Mot de passe incorrect. Réessaie.';

  @override
  String get authInvalidEmail => 'Adresse e-mail invalide.';

  @override
  String get authUserDisabled => 'Ce compte a été désactivé.';

  @override
  String get authOperationNotAllowed =>
      'La connexion par e-mail n\'est pas activée.';

  @override
  String get authTooManyRequests =>
      'Trop de tentatives de connexion. Réessaie plus tard.';

  @override
  String get authInvalidCredential => 'E-mail ou mot de passe invalide.';

  @override
  String get authEmailInUse => 'Un compte existe déjà avec cet e-mail.';

  @override
  String get authWeakPassword =>
      'Mot de passe trop faible. Utilise au moins 6 caractères.';

  @override
  String get authNetworkFailed =>
      'Erreur réseau. Vérifie ta connexion internet.';

  @override
  String get authAccountExistsDifferent =>
      'Un compte existe avec cet e-mail, mais avec une autre méthode de connexion.';

  @override
  String get errNetworkFailed =>
      'Échec de la connexion réseau. Vérifie ton accès internet.';

  @override
  String get errPermissionDenied =>
      'Autorisation refusée. Vérifie les réglages de ton compte.';

  @override
  String get errGeneric => 'Un problème est survenu. Réessaie.';

  @override
  String get errLocationOff =>
      'La localisation est désactivée. Active le GPS dans les réglages de ton appareil pour utiliser cette fonction.';

  @override
  String get errLocationPermission =>
      'Cette fonction a besoin de l\'accès à ta position. Autorise-le dans Réglages → ThrottleIQ.';

  @override
  String get errLocationGeneric =>
      'Impossible d\'obtenir ta position. Vérifie que le GPS est activé et réessaie.';

  @override
  String authGeneric(String error) {
    return 'Erreur d\'authentification : $error';
  }

  @override
  String get placeCatFuel => 'Carburant';

  @override
  String get placeCatGarage => 'Atelier';

  @override
  String get placeCatParts => 'Pièces';

  @override
  String get placeCatAiCamera => 'Caméra IA';

  @override
  String get placeCatPolice => 'Police';

  @override
  String get placeCatRecreation => 'Détente';

  @override
  String get greetLateNight1 => 'Virée nocturne, hein ?';

  @override
  String get greetLateNight2 => 'À cette heure, la route est à toi.';

  @override
  String get greetLateNight3 => 'Pas sommeil ? Va rouler un peu.';

  @override
  String greetLateNight4(String name) {
    return 'Les rues sont vides, $name.';
  }

  @override
  String get greetLateNight5 => 'Personne dehors, à part toi.';

  @override
  String get greetEarlyMorning1 => 'Prends les bouchons de vitesse.';

  @override
  String get greetEarlyMorning2 => 'Départ à froid, route dégagée.';

  @override
  String get greetEarlyMorning3 => 'Rouler au lever du soleil, y a que ça.';

  @override
  String greetEarlyMorning4(String name) {
    return 'Déjà debout, $name ?';
  }

  @override
  String get greetEarlyMorning5 => 'Premier sur la route.';

  @override
  String greetMorning1(String name) {
    return 'Salut, $name.';
  }

  @override
  String get greetMorning2 => 'Quand tu veux.';

  @override
  String get greetMorning3 => 'D\'abord un café, ensuite les virages.';

  @override
  String get greetMorning4 => 'Plein fait, journée neuve.';

  @override
  String greetMorning5(String name) {
    return 'On va où, $name ?';
  }

  @override
  String greetAfternoon1(String name) {
    return 'Bon après-midi, $name.';
  }

  @override
  String get greetAfternoon2 => 'Belle journée pour rouler.';

  @override
  String get greetAfternoon3 => 'Le soleil est là. La route aussi.';

  @override
  String greetAfternoon4(String name) {
    return 'On rentre par le plus long, $name ?';
  }

  @override
  String get greetAfternoon5 => 'Le bon moment pour s\'échapper.';

  @override
  String greetEvening1(String name) {
    return 'Bonsoir, $name.';
  }

  @override
  String get greetEvening2 => 'Lumière dorée. File.';

  @override
  String greetEvening3(String name) {
    return 'Balade au couchant, $name ?';
  }

  @override
  String get greetEvening4 => 'Boulot fini. Casque vissé.';

  @override
  String get greetEvening5 => 'La plus belle lumière de la journée.';

  @override
  String get greetNight1 => 'Motard de nuit.';

  @override
  String get greetNight2 => 'Une dernière avant d\'aller dormir ?';

  @override
  String greetNight3(String name) {
    return 'Routes calmes, $name.';
  }

  @override
  String get greetNight4 => 'Air frais, voies désertes.';

  @override
  String greetNight5(String name) {
    return 'Phare allumé, $name.';
  }

  @override
  String get greetingNameFallback => 'motard';

  @override
  String get quote0Setup => 'Tes trajets,';

  @override
  String get quote0Payoff => 'en plus malin.';

  @override
  String get quote1Setup => 'Deux roues,';

  @override
  String get quote1Payoff => 'un seul cœur.';

  @override
  String get quote2Setup => 'Chaque trajet,';

  @override
  String get quote2Payoff => 'une histoire à garder.';

  @override
  String get quote3Setup => 'Fais confiance aux gaz,';

  @override
  String get quote3Payoff => 'respecte la route.';

  @override
  String get quote4Setup => 'La route devant toi';

  @override
  String get quote4Payoff => 'est le seul plan qu\'il te faut.';

  @override
  String get quote5Setup => 'Roule avec le vent,';

  @override
  String get quote5Payoff => 'la route est à toi.';

  @override
  String get quote6Setup => 'Fluide, c\'est rapide.';

  @override
  String get quote6Payoff => 'Rapide, c\'est fluide.';

  @override
  String get quote7Setup => 'Il y a des routes';

  @override
  String get quote7Payoff => 'qu\'on n\'oublie pas.';

  @override
  String get quote8Setup => 'Vise l\'horizon,';

  @override
  String get quote8Payoff => 'pas la zone rouge.';

  @override
  String get quote9Setup => 'C\'est en avalant les bornes';

  @override
  String get quote9Payoff => 'que la moto devient tienne.';

  @override
  String get quote10Setup => 'Chaque rapport passé';

  @override
  String get quote10Payoff => 'est une décision.';

  @override
  String get quote11Setup => 'Roule loin.';

  @override
  String get quote11Payoff => 'Roule malin.';

  @override
  String get quote12Setup => 'Les meilleures virées';

  @override
  String get quote12Payoff => 'commencent sans plan.';

  @override
  String get quote13Setup => 'Deux roues,';

  @override
  String get quote13Payoff => 'une infinité de routes.';

  @override
  String get quote14Setup => 'L\'élan,';

  @override
  String get quote14Payoff => 'c\'est une forme de liberté.';

  @override
  String get quote15Setup => 'Lis la route';

  @override
  String get quote15Payoff => 'avant qu\'elle ne te lise.';

  @override
  String get noRatingsYet => 'Aucune note';

  @override
  String get statusOverdue => 'En retard';

  @override
  String get statusOk => 'OK';

  @override
  String get crashSuspectedBadge => 'Accident possible';

  @override
  String scoreValue(int score) {
    return 'Score $score';
  }

  @override
  String get activePill => 'Active';

  @override
  String get captionLabel => 'Légende';

  @override
  String get commentsLabel => 'Commentaires';

  @override
  String get ridersLabel => 'Motards';

  @override
  String get rankNewRider => 'Nouveau motard';

  @override
  String get rankWeekendRider => 'Motard du week-end';

  @override
  String get rankSteadyCruiser => 'Rouleur régulier';

  @override
  String get rankRoadRegular => 'Habitué du bitume';

  @override
  String get rankSeasonedRider => 'Motard aguerri';

  @override
  String get rankRoadMaster => 'Maître de la route';

  @override
  String get tiersLabel => 'Paliers';

  @override
  String get rankVeteran => 'Vétéran';

  @override
  String get badgeFamFirstName => 'Premier trajet';

  @override
  String get badgeFamFirstAbout =>
      'Là où tout motard commence — ton premier trajet enregistré.';

  @override
  String get badgeFamFirstReq => 'Enregistre ton premier trajet.';

  @override
  String get badgeRungFirstRide => 'Premier trajet';

  @override
  String get badgeFamRidesName => 'Trajets';

  @override
  String get badgeFamRidesAbout =>
      'Le nombre de trajets que tu as enregistrés depuis le début.';

  @override
  String badgeFamRidesReq(String n) {
    return 'Enregistre $n trajets.';
  }

  @override
  String get badgeRungRides10 => '10 trajets';

  @override
  String get badgeRungRides25 => '25 trajets';

  @override
  String get badgeRungRides50 => '50 trajets';

  @override
  String get badgeRungRides100 => '100 trajets';

  @override
  String get badgeRungRides250 => '250 trajets';

  @override
  String get badgeFamDistanceName => 'Distance';

  @override
  String get badgeFamDistanceAbout =>
      'La distance totale de tous les trajets que tu as enregistrés.';

  @override
  String badgeFamDistanceReq(String n) {
    return 'Roule $n km au total.';
  }

  @override
  String get badgeRungKm100 => '100 km';

  @override
  String get badgeRungKm500 => '500 km';

  @override
  String get badgeRungKm1000 => '1 000 km';

  @override
  String get badgeRungKm2500 => '2 500 km';

  @override
  String get badgeRungKm5000 => '5 000 km';

  @override
  String get badgeFamLongRideName => 'Plus long trajet';

  @override
  String get badgeFamLongRideAbout =>
      'La distance de ton plus long trajet enregistré.';

  @override
  String badgeFamLongRideReq(String n) {
    return 'Fais $n km en un seul trajet.';
  }

  @override
  String get badgeRungLongRide50 => 'Virée du jour';

  @override
  String get badgeRungLongRide100 => 'La centaine';

  @override
  String get badgeRungLongRide200 => 'Avaleur de bornes';

  @override
  String get badgeRungLongRide400 => 'Grand voyageur';

  @override
  String get badgeRungLongRide800 => 'Motard de fer';

  @override
  String get badgeFamSaddleTimeName => 'Temps en selle';

  @override
  String get badgeFamSaddleTimeAbout =>
      'La durée de ton plus long trajet enregistré.';

  @override
  String badgeFamSaddleTimeReq(String n) {
    return 'Roule $n heures sans arrêter l\'enregistrement.';
  }

  @override
  String get badgeRungSaddle1h => 'Une heure';

  @override
  String get badgeRungSaddle2h => 'Deux heures';

  @override
  String get badgeRungSaddle4h => 'Quatre heures';

  @override
  String get badgeRungSaddle8h => 'Huit heures';

  @override
  String get badgeFamNightName => 'Motard de nuit';

  @override
  String get badgeFamNightAbout =>
      'Les trajets commencés après 21 h ou avant 4 h.';

  @override
  String badgeFamNightReq(String n) {
    return 'Démarre $n trajets entre 21 h et 4 h.';
  }

  @override
  String get badgeRungNight1 => 'Nuit tombée';

  @override
  String get badgeRungNight5 => 'Oiseau de nuit';

  @override
  String get badgeRungNight25 => 'Clair de lune';

  @override
  String get badgeRungNight50 => 'Noctambule';

  @override
  String get badgeFamEarlyName => 'Lève-tôt';

  @override
  String get badgeFamEarlyAbout => 'Les trajets commencés entre 4 h et 7 h.';

  @override
  String badgeFamEarlyReq(String n) {
    return 'Démarre $n trajets entre 4 h et 7 h.';
  }

  @override
  String get badgeRungEarly1 => 'Lever de soleil';

  @override
  String get badgeRungEarly5 => 'Lève-tôt';

  @override
  String get badgeRungEarly25 => 'Patrouille de l\'aube';

  @override
  String get badgeFamStreakName => 'Série';

  @override
  String get badgeFamStreakAbout =>
      'Ta plus longue série de jours d\'affilée avec un trajet enregistré.';

  @override
  String badgeFamStreakReq(String n) {
    return 'Roule $n jours d\'affilée.';
  }

  @override
  String get badgeRungStreak3 => 'Série de 3 jours';

  @override
  String get badgeRungStreak7 => 'Série de 7 jours';

  @override
  String get badgeRungStreak14 => 'Série de 14 jours';

  @override
  String get badgeRungStreak30 => 'Série de 30 jours';

  @override
  String get badgeFamSmoothName => 'Souplesse';

  @override
  String get badgeFamSmoothAbout =>
      'Ton score de conduite moyen — moins de freinages brusques, de fortes accélérations et d\'à-coups, c\'est un meilleur score.';

  @override
  String badgeFamSmoothReq(String n) {
    return 'Atteins $n points de moyenne sur au moins 5 trajets.';
  }

  @override
  String get badgeRungSmooth80 => 'Main sûre';

  @override
  String get badgeRungSmoothOperator => 'Tout en douceur';

  @override
  String get badgeRungSmooth95 => 'Velours';

  @override
  String get badgeRungSmooth98 => 'Sans effort';

  @override
  String get badgeUnitRides => 'trajets';

  @override
  String get badgeUnitKm => 'km';

  @override
  String get badgeUnitHours => 'h';

  @override
  String get badgeUnitDays => 'jours';

  @override
  String get badgeUnitPts => 'pts';

  @override
  String get badgeTierBronze => 'Bronze';

  @override
  String get badgeTierSilver => 'Argent';

  @override
  String get badgeTierGold => 'Or';

  @override
  String get badgeTierPlatinum => 'Platine';

  @override
  String get badgeTierDiamond => 'Diamant';

  @override
  String get turnStart => 'Départ';

  @override
  String get turnSlightLeft => 'Légèrement à gauche';

  @override
  String get turnLeft => 'Tourne à gauche';

  @override
  String get turnSharpLeft => 'Virage serré à gauche';

  @override
  String get turnSlightRight => 'Légèrement à droite';

  @override
  String get turnRight => 'Tourne à droite';

  @override
  String get turnSharpRight => 'Virage serré à droite';

  @override
  String get turnUTurn => 'Fais demi-tour';

  @override
  String get turnStraight => 'Continue tout droit';

  @override
  String get turnArrive => 'Tu es arrivé';

  @override
  String get compassNorth => 'nord';

  @override
  String get compassNorthEast => 'nord-est';

  @override
  String get compassEast => 'est';

  @override
  String get compassSouthEast => 'sud-est';

  @override
  String get compassSouth => 'sud';

  @override
  String get compassSouthWest => 'sud-ouest';

  @override
  String get compassWest => 'ouest';

  @override
  String get compassNorthWest => 'nord-ouest';

  @override
  String turnHead(String direction) {
    return 'Direction $direction';
  }

  @override
  String get notifChannelCrash => 'Alertes accident';

  @override
  String get notifChannelCrashDesc =>
      'Affichée quand ThrottleIQ pense que tu as peut-être eu un accident. Ne pas désactiver.';

  @override
  String get notifChannelRides => 'Confirmation des trajets';

  @override
  String get notifChannelRidesDesc =>
      'Demande avec quelle moto a été fait un trajet détecté automatiquement.';

  @override
  String get notifChannelDigest => 'Résumé de la semaine';

  @override
  String get notifChannelDigestDesc => 'Le résumé de ta semaine à moto.';

  @override
  String get notifCrashTitle => 'Accident détecté';

  @override
  String notifCrashBody(int seconds) {
    return 'Touche « Je vais bien » dans les $seconds s si tout va bien. ThrottleIQ ne contacte personne à ta place.';
  }

  @override
  String get notifImOk => 'Je vais bien';

  @override
  String notifRideDetectedTitle(String km, String unit) {
    return 'Trajet détecté — $km $unit';
  }

  @override
  String notifRideDetectedBody(String bike) {
    return 'On l\'a attribué à $bike. Touche pour confirmer ou changer.';
  }

  @override
  String get notifRecordingStoppedTitle => 'Enregistrement arrêté';

  @override
  String get notifRecordingStoppedBody =>
      'Ton téléphone a coupé ThrottleIQ en plein trajet. Touche pour reprendre ton trajet.';

  @override
  String get notifForgottenRideTitle => 'Tu roules encore ?';

  @override
  String notifForgottenRideBody(String time) {
    return 'Ta moto n\'a pas bougé depuis $time. Ouvre ThrottleIQ pour terminer le trajet à ce moment-là.';
  }

  @override
  String get notifRecordingIdleBody =>
      'Ton trajet n\'a pas bougé depuis un moment, donc l\'enregistrement est en pause. Ouvre ThrottleIQ pour le terminer.';

  @override
  String get notifConfirm => 'Confirmer';

  @override
  String get notifDigestTitle => 'Ta journée sur la route';

  @override
  String get notifDigestTap => 'Touche pour voir ta journée.';

  @override
  String notifDigestSummary(int rides, String km, String unit) {
    String _temp0 = intl.Intl.pluralLogic(
      rides,
      locale: localeName,
      other: '$rides trajets',
      one: '$rides trajet',
    );
    return '$_temp0, $km $unit';
  }

  @override
  String notifDigestUnconfirmed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motos à confirmer',
      one: '$count moto à confirmer',
    );
    return ' · $_temp0';
  }

  @override
  String get shareUsageStats =>
      'Partager des statistiques d\'utilisation anonymes';

  @override
  String get shareUsageStatsDesc =>
      'Les écrans utilisés et quelques étapes clés, comme le démarrage d\'un trajet. Jamais ta position, tes trajets, tes messages ni ton nom — et aucune publicité.';

  @override
  String get safeQrPrintAction => 'Imprimer l\'autocollant';

  @override
  String get safeQrStickerTitle => 'INFOS MÉDICALES D\'URGENCE';

  @override
  String get safeQrStickerCaption =>
      'À scanner avec n\'importe quel téléphone. Marche hors ligne.';

  @override
  String get safeQrPrintFailed =>
      'Impossible d\'ouvrir la fenêtre d\'impression.';

  @override
  String get feedSortHot => 'Populaires';

  @override
  String get joinRideBadCode => 'Ce code ne correspond à aucune sortie.';

  @override
  String get joinRideAlreadyEnded => 'Cette sortie est déjà terminée.';

  @override
  String get joinRideFull => 'Cette sortie est complète.';

  @override
  String get joinRideRemoved => 'L\'organisateur t\'a retiré de cette sortie.';

  @override
  String groupRideTooManyFriends(Object max) {
    return 'Tu peux rouler avec $max potes maximum à la fois.';
  }

  @override
  String get groupRidePickAtLeastOne =>
      'Choisis au moins 1 motard avec qui rouler.';

  @override
  String groupRidePickAtLeastMany(Object min, Object short) {
    return 'Choisis au moins $min motards — encore $short.';
  }

  @override
  String get usernameRuleError =>
      'Le nom d\'utilisateur doit faire 3 à 20 caractères : lettres, chiffres ou tiret bas.';

  @override
  String get groupRideTalkButton => 'Talkie groupe';

  @override
  String get groupRideLiveBannerTitle =>
      'Tu es dans une sortie en groupe en direct';

  @override
  String get groupRideLiveBannerAction => 'Ouvrir le talkie';

  @override
  String get groupRideRideStats => 'Stats du trajet';

  @override
  String get maintSettingsTitle => 'Réglages d\'entretien';

  @override
  String get maintCustomizeChecks => 'Personnaliser les contrôles';

  @override
  String get maintCustomizeChecksSubtitle =>
      'Choisis quoi suivre et à quel rythme';

  @override
  String get maintSyncOdometer => 'Synchroniser le compteur';

  @override
  String get maintSyncOdometerSubtitle =>
      'Aligne l\'appli sur le vrai relevé de ta moto';

  @override
  String get maintResetLogSubtitle =>
      'Marque plusieurs éléments comme faits d\'un coup';

  @override
  String get maintDistanceUnits => 'Unités de distance';

  @override
  String get currencyTitle => 'Devise';

  @override
  String get currencyHint =>
      'Change seulement le symbole. Les montants ne sont pas convertis.';

  @override
  String get maintRunningCosts => 'Coûts d\'usage';

  @override
  String get maintRunningCostsEmpty =>
      'Renseigne le prix du carburant, la conso et les coûts d\'entretien pour voir ce que coûte chaque trajet';

  @override
  String maintCostPerUnit(String cost, String unit) {
    return '≈ $cost par $unit';
  }

  @override
  String get maintFuelPricePerLitre => 'Prix au litre';

  @override
  String get maintFuelPricePerGallon => 'Prix au gallon';

  @override
  String get maintAverageMileage => 'Conso moyenne';

  @override
  String get maintServiceCosts => 'Coûts d\'entretien';

  @override
  String get maintServiceCostsHint =>
      'Touche un élément pour indiquer son coût habituel. Dès que tu notes des entretiens avec un coût, c\'est leur moyenne qui sert.';

  @override
  String get maintTypicalCost => 'Coût habituel par entretien';

  @override
  String get maintTypicalCostHelper =>
      'Sert à estimer le coût des trajets tant que tu n\'as pas noté de coûts réels.';

  @override
  String maintCostFromHistory(String cost) {
    return 'moy. notée $cost';
  }

  @override
  String maintCostFromTypical(String cost) {
    return 'habituel $cost';
  }

  @override
  String get maintCostNotSet => 'Coût non renseigné';

  @override
  String get rideCostTitle => 'Coût du trajet';

  @override
  String get rideCostHint =>
      'Ajoute le prix du carburant, la conso et les coûts d\'entretien pour voir ce que ce trajet t\'a coûté.';

  @override
  String get rideCostSetUp => 'Configurer';

  @override
  String rideCostEstimateNote(String distance, String perKm) {
    return 'Estimation · $distance km à $perKm/km';
  }

  @override
  String rideCostEstimateNoteMi(String distance, String rate) {
    return 'Estimation · $distance mi à $rate';
  }

  @override
  String rideCostFuelAdjusted(String change) {
    return 'Carburant $change par rapport à ta conduite habituelle (circulation et vitesse de ce trajet)';
  }

  @override
  String get partOrderButton => 'Commander';

  @override
  String partOrderTitle(String part) {
    return 'Commander $part';
  }

  @override
  String get partOrderTestingNotice =>
      'Cette fonction est en test. Aucune vraie commande n\'est passée et rien n\'est facturé.';

  @override
  String get partOrderCod => 'Paiement à la livraison';

  @override
  String get partOrderName => 'Ton nom';

  @override
  String get partOrderPhone => 'Numéro de téléphone';

  @override
  String get partOrderAddress => 'Adresse de livraison';

  @override
  String get partOrderQuantity => 'Quantité';

  @override
  String get partOrderRequired => 'Obligatoire';

  @override
  String get partOrderPlace => 'Passer la commande démo';

  @override
  String get partOrderPlacedTitle => 'Commande démo enregistrée';

  @override
  String get partOrderPlacedBody =>
      'Cette fonction est en test. Aucune commande n\'a été passée et rien n\'a été facturé.';

  @override
  String get noOtherRidersYet =>
      'Pas d\'autres motards à afficher pour l\'instant.';

  @override
  String get loadMore => 'Charger plus';

  @override
  String get loadOlderMessages => 'Charger les anciens messages';

  @override
  String notifDigestRideTime(int minutes) {
    return ' · $minutes min de route';
  }

  @override
  String notifDigestNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count que tu n\'as pas enregistrés',
      one: '$count que tu n\'as pas enregistré',
    );
    return ' · $_temp0';
  }

  @override
  String get autoSummaryTodayTitle => 'Aujourd\'hui';

  @override
  String autoSummaryRides(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count trajets',
      one: '$count trajet',
      zero: 'Aucun trajet',
    );
    return '$_temp0';
  }

  @override
  String autoSummaryStats(String km, int minutes, int jamMinutes, String unit) {
    return '$km $unit · $minutes min de route · $jamMinutes min à l\'arrêt dans les bouchons';
  }

  @override
  String autoSummaryNotRecorded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dont $count trajets que tu n\'as pas enregistrés',
      one: 'Dont $count trajet que tu n\'as pas enregistré',
    );
    return '$_temp0';
  }

  @override
  String get autoTrackingSeeRides =>
      'Les trajets détectés sont dans ta liste Trajets';

  @override
  String get autoDetectedBadge => 'Détecté auto';

  @override
  String get autoDetectedReportHint =>
      'Trajet détecté automatiquement. Touche pour signaler un problème.';

  @override
  String adaptHardBraking(String rate, int pct) {
    return 'Freinages brusques $rate/100 km · −$pct %';
  }

  @override
  String adaptSevereRoads(int pct) {
    return 'Routes poussiéreuses ou mouillées · −$pct %';
  }

  @override
  String adaptStopAndGo(int share, int pct) {
    return 'Bouchons $share % · −$pct %';
  }

  @override
  String adaptedTo(String km) {
    return 'Adapté à ta conduite : tous les $km';
  }

  @override
  String get addCustomCheck => 'Ajouter ton propre contrôle';

  @override
  String get advanceWarning => 'Prévenir à l\'avance';

  @override
  String get advanceWarningHelper =>
      'Quand « à faire bientôt » commence. Laisse vide pour la valeur par défaut.';

  @override
  String get allGoodNothingDue => 'Tout va bien, rien à faire';

  @override
  String allGoodUntil(String date) {
    return 'Tranquille jusqu\'au ~$date';
  }

  @override
  String atOdometer(String km) {
    return 'à $km';
  }

  @override
  String get bundleBrakeService => 'Freins';

  @override
  String get bundleChainCare => 'Entretien chaîne';

  @override
  String get bundleGeneralService => 'Révision générale';

  @override
  String get bundleOilChange => 'Vidange';

  @override
  String get checkNotTracked =>
      'Non suivi. Active-le dans Personnaliser les contrôles pour avoir des rappels.';

  @override
  String comingUpNextDays(int days) {
    return 'À venir · $days prochains jours';
  }

  @override
  String costPerUnitLabel(String unit) {
    return 'par $unit, tout compris';
  }

  @override
  String costTrend(String first, String latest, String avg) {
    return 'Premier $first → dernier $latest · moyenne $avg';
  }

  @override
  String get countingFromBaseline => 'Compté à partir de : ';

  @override
  String get customCheckName => 'Nom du contrôle';

  @override
  String get customChecksSection => 'Tes propres contrôles';

  @override
  String daysShort(int days) {
    return '$days j';
  }

  @override
  String get daysUnit => 'jours';

  @override
  String deleteVisitBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Les $count éléments notés lors de cette intervention sont supprimés ici et dans le cloud.',
      one: 'L\'élément noté est supprimé ici et dans le cloud.',
    );
    return '$_temp0';
  }

  @override
  String get deleteVisitTitle => 'Supprimer l\'intervention ?';

  @override
  String get doneIt => 'C\'est fait';

  @override
  String dueInDays(int days) {
    return 'dans ~$days jours';
  }

  @override
  String get dueOverdue => 'en retard';

  @override
  String get dueToday => 'aujourd\'hui';

  @override
  String get dueTomorrow => 'demain';

  @override
  String get editInterval => 'Modifier l\'intervalle';

  @override
  String get editVisitTitle => 'Modifier l\'intervention';

  @override
  String everyNDays(int days) {
    return 'tous les $days jours';
  }

  @override
  String get exportFailed =>
      'Impossible de créer le carnet d\'entretien. Réessaie.';

  @override
  String get exportNothingYet =>
      'Note d\'abord un entretien. Il n\'y a encore rien à exporter.';

  @override
  String get exportServiceRecord => 'Exporter le carnet d\'entretien';

  @override
  String get exportServiceRecordSubtitle =>
      'Un PDF de toutes les interventions et factures, pour un acheteur ou ton mécano';

  @override
  String freeServiceN(int n) {
    return 'Révision gratuite n° $n';
  }

  @override
  String freeServicesSummary(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count révisions gratuites sous garantie :',
      one: '$count révision gratuite sous garantie :',
    );
    return '$_temp0';
  }

  @override
  String get fromGallery => 'Galerie';

  @override
  String groupAllGood(int count) {
    return 'Tout va bien · $count';
  }

  @override
  String groupComingUp(int count) {
    return 'À venir · $count';
  }

  @override
  String groupNeedsAttention(int count) {
    return 'À voir · $count';
  }

  @override
  String groupUnknown(int count) {
    return 'À vérifier · $count';
  }

  @override
  String get intervalDaysLabel => 'Ou tous les (jours)';

  @override
  String get intervalNeedKmOrDays =>
      'Entre une distance, un nombre de jours, ou les deux';

  @override
  String get intervalSection => 'Intervalle';

  @override
  String get intervalSourceTemplate => 'D\'après le plan de ta moto';

  @override
  String get intervalSourceUser => 'Réglé par toi';

  @override
  String get intervalWhicheverFirst =>
      'À faire à la première des deux échéances.';

  @override
  String get itemHistory => 'Historique';

  @override
  String lastServiceLine(String details) {
    return 'Dernier : $details';
  }

  @override
  String get lastServicedLabel => 'Dernière fois : ';

  @override
  String limitsByDate(String date) {
    return 'avant le $date';
  }

  @override
  String limitsKmOrDate(String km, String date) {
    return '$km ou $date, au premier des deux';
  }

  @override
  String get logItNow => 'Le noter maintenant';

  @override
  String get logVisitTitle => 'Noter une intervention';

  @override
  String get maintAdaptSubtitle =>
      'Raccourcit les intervalles selon les bouchons, les freinages brusques et les mauvaises routes';

  @override
  String get maintAdaptTitle => 'Adapter à ma conduite';

  @override
  String maintAlertDueSoon(String item) {
    return '$item : à faire bientôt';
  }

  @override
  String maintAlertOverdue(String item) {
    return '$item : en retard';
  }

  @override
  String get maintDueToday => 'À faire aujourd\'hui';

  @override
  String maintLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Encore $days jours',
      one: 'Encore $days jour',
    );
    return '$_temp0';
  }

  @override
  String maintLeftKm(String km) {
    return 'Encore $km';
  }

  @override
  String maintLeftKmOrDays(String km, int days) {
    return 'Encore $km ou $days jours, au premier des deux';
  }

  @override
  String maintOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'À faire depuis $days jours',
      one: 'À faire depuis $days jour',
    );
    return '$_temp0';
  }

  @override
  String maintOverKm(String km) {
    return 'Dépassé de $km';
  }

  @override
  String get maintRemindersSubtitle =>
      'Me prévenir quand un entretien est à faire et avant l\'expiration des papiers';

  @override
  String get maintRemindersTitle => 'Rappels d\'entretien';

  @override
  String get maintScheduleNotSet =>
      'Pas configuré. Touche pour choisir le plan de ta moto';

  @override
  String get maintScheduleTitle => 'Plan et conditions de route';

  @override
  String get maintUnknownStatus => 'Pas encore connu. Indique la dernière fois';

  @override
  String get markFixed => 'Réparé';

  @override
  String get moneyTitle => 'Coûts d\'usage';

  @override
  String nextDueLine(String item, String when) {
    return 'À venir : $item · $when';
  }

  @override
  String nextUpIs(String item) {
    return 'Prochain : $item';
  }

  @override
  String get notSure => 'Pas sûr';

  @override
  String get notifChannelMaintenance => 'Entretien';

  @override
  String get notifChannelMaintenanceDesc =>
      'Rappels d\'entretien et expiration des papiers';

  @override
  String get odometerAtThatTime => 'Compteur à ce moment-là';

  @override
  String get oilBrandLabel => 'Huile utilisée';

  @override
  String get oilDetails => 'Huile moteur';

  @override
  String get oilGradeFull => '100 % synthèse';

  @override
  String oilGradeInterval(String km, int days, String unit) {
    return 'À changer environ tous les $km $unit ou $days jours';
  }

  @override
  String get oilGradeMineral => 'Minérale';

  @override
  String oilGradeNextChange(String km, int days, String unit) {
    return 'Prochaine vidange réglée à $km $unit ou $days jours';
  }

  @override
  String get oilGradeSemi => 'Semi-synthèse';

  @override
  String get oneOffJob => 'Autre chose (une seule fois)';

  @override
  String get orJoiner => ' ou ';

  @override
  String paperworkAlertExpired(String doc) {
    return '$doc : expiré';
  }

  @override
  String paperworkAlertExpiring(String doc, int days) {
    return '$doc : expire dans $days jours';
  }

  @override
  String get paperworkDrivingLicence => 'Permis de conduire';

  @override
  String get paperworkEmpty =>
      'Ajoute ta vignette, ton assurance et tes autres papiers pour qu\'on te prévienne avant leur expiration.';

  @override
  String get paperworkEmptyAbroad =>
      'Ajoute ta vignette, ton assurance et tes autres papiers pour qu\'on te prévienne avant leur expiration.';

  @override
  String paperworkExpiredOn(String date) {
    return 'Expiré le $date';
  }

  @override
  String paperworkExpiresOn(String date, int days) {
    return 'Expire le $date · encore $days jours';
  }

  @override
  String paperworkExpiryValue(String date) {
    return 'Expire le $date';
  }

  @override
  String get paperworkFitness => 'Contrôle technique';

  @override
  String get paperworkInspection => 'Contrôle technique';

  @override
  String get paperworkInsurance => 'Assurance';

  @override
  String get paperworkPickExpiry => 'Choisir la date d\'expiration';

  @override
  String get paperworkRegistration => 'Carte grise';

  @override
  String get paperworkRoadTax => 'Vignette';

  @override
  String get paperworkTaxToken => 'Vignette';

  @override
  String get paperworkTitle => 'Papiers';

  @override
  String perKmBreakdown(String maint, String fuel) {
    return 'Entretien $maint + carburant $fuel';
  }

  @override
  String get pickDateOptional => 'Date (facultatif)';

  @override
  String get precheckAllGood => 'Tout va bien';

  @override
  String get precheckChain => 'Chaîne';

  @override
  String get precheckChainHint =>
      'Environ 2 à 3 cm de jeu, graissée, sans points durs';

  @override
  String get precheckControls => 'Commandes';

  @override
  String get precheckControlsHint =>
      'Freins, embrayage, gaz et câbles fonctionnent sans accroc';

  @override
  String get precheckInstructions =>
      'Fais le tour de la moto et touche ce qui cloche. Environ 30 secondes.';

  @override
  String precheckIssueFlagged(String date) {
    return 'Signalé au contrôle rapide · $date';
  }

  @override
  String precheckLastDone(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Dernière vérif il y a $days jours',
      one: 'Dernière vérif il y a $days jour',
      zero: 'Vérifié aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get precheckLights => 'Éclairage';

  @override
  String get precheckLightsHint =>
      'Phare, feu arrière, stop, clignotants, klaxon';

  @override
  String get precheckNeedsWork => 'À voir';

  @override
  String get precheckNever =>
      'Un tour de la moto en 30 secondes, une fois par semaine';

  @override
  String get precheckOil => 'Huile et fluides';

  @override
  String get precheckOilHint =>
      'Niveau d\'huile visible au hublot, pas de fuite, liquide de frein au-dessus de MIN';

  @override
  String precheckSaveIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Enregistrer $count problèmes',
      one: 'Enregistrer $count problème',
    );
    return '$_temp0';
  }

  @override
  String get precheckStands => 'Béquilles';

  @override
  String get precheckStandsHint => 'Latérale et centrale se replient bien';

  @override
  String get precheckTires => 'Pneus et roues';

  @override
  String get precheckTiresHint => 'Pression, sculptures, ni coupure ni hernie';

  @override
  String get precheckTitle => 'Contrôle rapide';

  @override
  String projectedDue(String date, String when) {
    return 'Prévu : $date ($when)';
  }

  @override
  String get quickPicks => 'Choix rapides';

  @override
  String get receiptLabel => 'Facture';

  @override
  String get receiptPickFailed => 'Impossible d\'ajouter cette photo.';

  @override
  String get remindMeLater => 'Me le rappeler plus tard';

  @override
  String get removeCheck => 'Retirer le contrôle';

  @override
  String get ridingProfileNormal => 'Surtout du bitume';

  @override
  String get ridingProfileNormalHelper =>
      'Ville et grands axes, routes correctes.';

  @override
  String get ridingProfileSevere =>
      'Routes poussiéreuses, mouillées ou défoncées';

  @override
  String get ridingProfileSevereHelper =>
      'Poussière de chantier, rues inondées, mauvaises routes de campagne. Filtre à air et chaîne reviennent plus tôt.';

  @override
  String rowLeftDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Encore $days jours',
      one: 'Encore $days jour',
    );
    return '$_temp0';
  }

  @override
  String rowLeftKm(String km) {
    return 'Encore $km';
  }

  @override
  String rowLeftKmOrDays(String km, int days) {
    return 'Encore $km ou $days jours';
  }

  @override
  String rowOverBy(String km) {
    return '$km de retard';
  }

  @override
  String rowOverDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours de retard',
      one: '$days jour de retard',
      zero: 'À faire aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String saveVisitN(int count) {
    return 'Enregistrer · $count éléments';
  }

  @override
  String get scheduleApproximate => 'Approximatif';

  @override
  String get scheduleVerified => 'D\'après le manuel';

  @override
  String get serviceRecordColCost => 'Coût';

  @override
  String get serviceRecordColDate => 'Date';

  @override
  String get serviceRecordColOdometer => 'Compteur';

  @override
  String get serviceRecordColShop => 'Atelier';

  @override
  String get serviceRecordColWork => 'Travaux faits';

  @override
  String get serviceRecordFooter =>
      'Créé avec ThrottleIQ à partir des notes du propriétaire';

  @override
  String serviceRecordGenerated(String date) {
    return 'Créé le $date';
  }

  @override
  String get serviceRecordTitle => 'Carnet d\'entretien';

  @override
  String serviceRecordTotal(int count, String total) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count interventions',
      one: '$count intervention',
    );
    return '$_temp0 · $total au total';
  }

  @override
  String get serviceVisit => 'Intervention';

  @override
  String get setLastDone => 'Indiquer la dernière fois';

  @override
  String get setLastDoneHelper =>
      'À peu près, ça suffit. C\'est juste le point de départ du décompte.';

  @override
  String setLastDoneTitle(String item) {
    return '$item : c\'était quand, la dernière fois ?';
  }

  @override
  String get setupCardBody =>
      'Choisis le plan de ta moto et indique ta dernière vidange : toutes les échéances se calent dessus.';

  @override
  String get setupCardTitle => 'Configurer l\'entretien';

  @override
  String get setupLastOilQuestion => 'C\'était quand, la dernière vidange ?';

  @override
  String get setupOilLabel => 'Huile moteur';

  @override
  String get setupOilUnknown => 'Je ne sais pas';

  @override
  String get setupOthersSame => 'Tout le reste a été fait en même temps';

  @override
  String get setupResetIntervals =>
      'Utiliser les intervalles de ce plan pour tous les contrôles';

  @override
  String get setupResetIntervalsHelper =>
      'Remplace les intervalles que tu as modifiés. Désactivé, tes réglages restent.';

  @override
  String get setupRoadsLabel => 'Tes routes';

  @override
  String get setupSave => 'Enregistrer et voir mon entretien';

  @override
  String get setupScheduleLabel => 'Plan d\'entretien';

  @override
  String get setupTelemetryNote =>
      'Les bouchons et les freinages sont mesurés pendant tes trajets. Tu peux désactiver ça dans les réglages.';

  @override
  String get setupTitle => 'Configuration de l\'entretien';

  @override
  String get shopKindAuthorized => 'Concession';

  @override
  String get shopKindLocal => 'Mécano du coin';

  @override
  String get shopKindSelf => 'Fait moi-même';

  @override
  String get shopNameHint => 'ex. Rahim Motors, ACI 3S Mirpur';

  @override
  String get shopNameLabel => 'Où';

  @override
  String get showAllItems => 'Voir tous les éléments';

  @override
  String showMoreVisits(int count) {
    return 'En voir $count de plus';
  }

  @override
  String get showTrackedOnly => 'Voir seulement les suivis';

  @override
  String snoozedFor(int days) {
    return 'OK, ça revient dans $days jours.';
  }

  @override
  String get spendOil => 'Huile moteur et filtre';

  @override
  String get spendParts => 'Autres pièces et travaux';

  @override
  String get spendVisits => 'Entretien (sans détail)';

  @override
  String get spentLast12Months => 'dépensés ces 12 derniers mois';

  @override
  String get statusUnknown => 'Inconnu';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get undo => 'Annuler';

  @override
  String get upNext => 'À suivre';

  @override
  String get visitDetails => 'Détails de l\'intervention';

  @override
  String get visitPickSomething => 'Coche au moins une chose qui a été faite.';

  @override
  String visitSaved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments notés',
      one: '$count élément noté',
    );
    return '$_temp0';
  }

  @override
  String get visitTotalCost => 'Facture totale (facultatif)';

  @override
  String get visitUpdated => 'Intervention mise à jour';

  @override
  String get warnDaysBefore => 'Jours avant';

  @override
  String warnKmBefore(String unit) {
    return '$unit avant';
  }

  @override
  String get whatWasDone => 'Ce qui a été fait';

  @override
  String get odometerPhotoHelper => 'Tape le relevé visible sur ta photo.';

  @override
  String get forumPulse => 'Actu';

  @override
  String get forumHubs => 'Espaces';

  @override
  String get pulseFilterAll => 'Tout';

  @override
  String get pulseFilterMyBikes => 'Mes motos';

  @override
  String get pulseFilterHelp => 'Aide et dépannage';

  @override
  String get pulseFilterDiy => 'Tutos';

  @override
  String get pulseFilterMostVoted => 'Plus votés';

  @override
  String get pulseFilterSaved => 'Enregistrés';

  @override
  String get pulseEmptyTitle => 'C\'est calme dans les stands';

  @override
  String get pulseEmptyBody =>
      'Suis quelques espaces ou ajoute ta moto dans l\'onglet Garage, et leurs dernières discussions arriveront ici.';

  @override
  String get pulseExploreHubs => 'Explorer les espaces';

  @override
  String get pulseNoPostsYet =>
      'Aucune discussion dans tes espaces. Lances-en une !';

  @override
  String get pulseNoMatches => 'Aucun post ne correspond à ce filtre.';

  @override
  String get pulseNoSaved =>
      'Touche le marque-page d\'un post pour l\'enregistrer ici.';

  @override
  String get savePost => 'Enregistrer le post';

  @override
  String get unsavePost => 'Retirer des enregistrés';

  @override
  String get searchForumsHint => 'Forums, marques, motards';

  @override
  String get startDiscussion => 'Lancer une discussion';

  @override
  String get createRiderClub => 'Créer un club';

  @override
  String get yourGarageHubs => 'Ton garage';

  @override
  String get garageHubEmpty =>
      'Ajoute ta moto dans l\'onglet Garage pour ouvrir les discussions entre propriétaires sur les pannes et les réglages.';

  @override
  String get openGarage => 'Ouvrir le garage';

  @override
  String get askOwners => 'Demander aux proprios';

  @override
  String get browseModelBoard => 'Voir le forum';

  @override
  String forumThreadsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count discussions',
      one: '$count discussion',
    );
    return '$_temp0';
  }

  @override
  String get brandPaddocks => 'Paddocks des marques';

  @override
  String get openPaddock => 'Ouvrir le paddock';

  @override
  String forumMembers(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count motards',
      one: '$count motard',
    );
    return '$_temp0';
  }

  @override
  String get topicBoards => 'Forums par thème';

  @override
  String get communityClubs => 'Clubs de motards';

  @override
  String get clubMaintainerBadge => 'Modérateur';

  @override
  String get boardWrenchBench => 'L\'Établi';

  @override
  String get boardWrenchBenchBlurb =>
      'Entretien, révisions, réparations maison';

  @override
  String get boardSparkPlug => 'Le Coin Bougie';

  @override
  String get boardSparkPlugBlurb => 'Électricité, batterie, réglage ECU';

  @override
  String get boardApexLab => 'Labo Trajectoire';

  @override
  String get boardApexLabBlurb => 'Pilotage, journées piste, virages';

  @override
  String get boardTwoStroke => 'Fumée de 2-temps';

  @override
  String get boardTwoStrokeBlurb => 'Vieux 2-temps, carbus, mélange';

  @override
  String get boardEngineRebuild => 'Réfection moteur';

  @override
  String get boardEngineRebuildBlurb => 'Haut moteur, bas moteur, usinage';

  @override
  String get boardOilReviews => 'Avis huiles';

  @override
  String get boardOilReviewsBlurb =>
      'Huile moteur, grades, intervalles de vidange';

  @override
  String get boardDirtTrails => 'Terre et chemins';

  @override
  String get boardDirtTrailsBlurb => 'Motos tout-terrain et balades en chemin';

  @override
  String get boardMileageLab => 'Labo Conso';

  @override
  String get boardMileageLabBlurb => 'Astuces conso et vrais chiffres';

  @override
  String openBrandForumNamed(String brand) {
    return 'Ouvrir le forum de la marque « $brand »';
  }

  @override
  String get forumPostTypeLabel => 'Type de post';

  @override
  String get forumPostTypeTroubleshoot => 'Dépannage';

  @override
  String get forumPostTypeDiyGuide => 'Tuto';

  @override
  String get forumPostTypeGearReview => 'Test équipement';

  @override
  String get forumPostTypeGeneral => 'Général';

  @override
  String get forumTagSolved => 'Résolu';

  @override
  String get forumTagHelpNeeded => 'Besoin d\'aide';

  @override
  String get forumTagGuide => 'Tuto';

  @override
  String get forumTagGear => 'Équipement';

  @override
  String get forumAttachMyBike => 'Montrer ma moto sur ce post';

  @override
  String get forumNoBikeToAttach =>
      'Ajoute une moto dans l\'onglet Garage pour la montrer sur tes posts.';

  @override
  String get forumAttachmentRide => 'Résumé du trajet';

  @override
  String get forumAttachmentMaintenance => 'Carnet d\'entretien';

  @override
  String get forumRemoveAttachment => 'Retirer la pièce jointe';

  @override
  String attachmentSharedFrom(String name) {
    return 'Partagé depuis le carnet de $name.';
  }

  @override
  String get forumAcceptedSolution => 'Solution acceptée';

  @override
  String get forumAcceptSolution => 'Accepter comme solution';

  @override
  String get forumUnacceptSolution => 'Retirer comme solution';

  @override
  String get forumMarkSolved => 'Marquer résolu';

  @override
  String get forumReopen => 'Rouvrir';

  @override
  String forumCouldNotUpdateSolution(Object e) {
    return 'Impossible de mettre à jour la solution : $e';
  }

  @override
  String get shareToForum => 'Partager sur le forum';

  @override
  String rideAttachmentTitle(String date) {
    return 'Trajet du $date';
  }

  @override
  String forumAddPhotos(int count, int max) {
    return 'Ajouter des photos ($count/$max)';
  }

  @override
  String paddockPosts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count posts',
      one: '$count post',
    );
    return '$_temp0';
  }

  @override
  String forumPhotoUploadFailed(String e) {
    return 'Impossible d\'envoyer la ou les photos : $e';
  }

  @override
  String get chatTyping => 'écrit…';

  @override
  String get signOutFailed => 'Déconnexion impossible. Réessaie.';

  @override
  String get deleteAccountFailed =>
      'Impossible de supprimer ton compte. Réessaie.';

  @override
  String get deleteAccountOffline =>
      'Pas de connexion. Vérifie ton accès internet et réessaie.';

  @override
  String get updateRequiredTitle => 'Mise à jour nécessaire';

  @override
  String get updateRequiredBody =>
      'Cette version de ThrottleIQ ne fonctionne plus avec le serveur. Installe la dernière version pour continuer à utiliser l\'appli.';

  @override
  String get updateRequiredAction => 'Obtenir la dernière version';

  @override
  String get updateRequiredPlayAction => 'Mettre à jour sur Google Play';

  @override
  String get updateRequiredExportRides => 'Exporter mes trajets';

  @override
  String get updateRequiredNoRidesToExport =>
      'Aucun trajet à exporter sur ce téléphone.';

  @override
  String get sideloadBlockedTitle => 'Installe ThrottleIQ depuis Google Play';

  @override
  String get sideloadBlockedBody =>
      'Cette copie de ThrottleIQ n\'a pas été installée depuis Google Play (par exemple un APK téléchargé ou compilé par toi), donc elle ne peut pas se connecter au serveur. Installe-la depuis Google Play, ou jette un œil en mode démo.';

  @override
  String get sideloadBlockedPlayAction => 'Ouvrir le Play Store';

  @override
  String get sideloadBlockedTesting =>
      'Google Play n\'est pas disponible sur ton appareil ? Écris-nous sur WhatsApp (01327045005) pour avoir de l\'aide.';

  @override
  String get sideloadBlockedWhatsAppAction => 'Écrire sur WhatsApp';

  @override
  String get sideloadBlockedDemoAction => 'Essayer le mode démo';

  @override
  String get reauthRequiredTitle => 'Confirme que c\'est bien toi';

  @override
  String get reauthRequiredBody =>
      'Pour ta sécurité, confirme ton mot de passe afin de supprimer ton compte.';

  @override
  String get reauthWrongPassword => 'Ce mot de passe est incorrect.';

  @override
  String get reauthFailed =>
      'Impossible de confirmer ton identité. Compte non supprimé.';

  @override
  String get navGarageLabel => 'Garage';

  @override
  String get archiveAlsoDelete => 'Supprimer aussi (facultatif) :';

  @override
  String get archiveOptSharedRides => 'Trajets partagés';

  @override
  String get archiveOptSharedRidesHint =>
      'Retire les trajets de cette moto du fil de la communauté.';

  @override
  String get archiveOptMiles => 'Distance calculée';

  @override
  String get archiveOptMilesHint =>
      'Remet à zéro la distance et le nombre de trajets de cette moto. Les trajets restent dans ton historique.';

  @override
  String get archiveOptServiceLogs => 'Carnet d\'entretien';

  @override
  String get archiveOptServiceLogsHint =>
      'Supprime l\'historique d\'entretien de cette moto.';

  @override
  String get archiveOptPhotos => 'Photos';

  @override
  String get archiveOptPhotosHint =>
      'Supprime la photo de la moto et les factures d\'entretien.';

  @override
  String get archiveBikeConfirm => 'Archiver la moto';

  @override
  String get bikeArchivedTitle => 'Moto archivée';

  @override
  String bikeArchivedBody(String bike, String date) {
    return '$bike est archivée. Le $date, dans trois mois, la moto, tous ses trajets et ses carnets seront supprimés définitivement. D\'ici là, tu peux la désarchiver, télécharger une copie de ses données ou la supprimer maintenant.';
  }

  @override
  String get downloadLocalCopy => 'Télécharger une copie';

  @override
  String get deleteNowAction => 'Supprimer maintenant';

  @override
  String archivedPurgesIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '$days jour',
      zero: 'moins d\'un jour',
    );
    return 'Supprimée dans $_temp0';
  }

  @override
  String couldNotExportBike(Object error) {
    return 'Impossible d\'exporter : $error';
  }

  @override
  String get couldNotArchiveSharedRides =>
      'Impossible de supprimer les trajets partagés, donc la moto n\'a pas été archivée. Vérifie ta connexion et réessaie.';

  @override
  String get badgeHowToEarn => 'Comment le gagner';

  @override
  String badgeEarnedOn(String date) {
    return 'Gagné le $date';
  }

  @override
  String get badgeEarnedStatus => 'Gagné';

  @override
  String get badgeLockedStatus => 'Verrouillé';

  @override
  String badgeProgressFraction(String progress, String target, String unit) {
    return '$progress / $target $unit';
  }

  @override
  String badgeProgressToGo(String remaining, String unit) {
    return 'Encore $remaining $unit';
  }

  @override
  String get badgeShareAction => 'Partager';

  @override
  String badgeShareText(String badge) {
    return 'J\'ai gagné le badge $badge sur ThrottleIQ.';
  }

  @override
  String get badgeViewDetails => 'Touche pour voir le détail';

  @override
  String tourStepCounter(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get tourBack => 'Retour';

  @override
  String get tourNext => 'Suivant';

  @override
  String get tourFinish => 'En route';

  @override
  String get tourShowMeLive => 'Voir l\'écran';

  @override
  String get tourRecordTitle => 'Prêt ? Roule !';

  @override
  String get tourRecordSubtitle =>
      'L\'onglet Rouler, c\'est ta base : choisis une moto, choisis comment tu roules, et c\'est parti.';

  @override
  String get tourRecordBikeTitle => 'Ta moto active';

  @override
  String get tourRecordBikeBody =>
      'La carte en haut montre la moto qui prendra les kilomètres de ce trajet. Touche-la pour changer de moto.';

  @override
  String get tourRecordModeTitle => 'Solo ou en groupe';

  @override
  String get tourRecordModeBody =>
      'Roule en solo, ou lance une sortie en groupe et invite des potes ou partage un code.';

  @override
  String get tourRecordStartTitle => 'Maintiens pour démarrer';

  @override
  String get tourRecordStartBody =>
      'Appuie sur l\'anneau de départ et maintiens, pour qu\'un geste involontaire ne lance jamais un trajet.';

  @override
  String get tourCockpitTitle => 'Ton cockpit en direct';

  @override
  String get tourCockpitSubtitle =>
      'Dès que tu démarres, un cockpit lisible d\'un coup d\'œil occupe tout l\'écran.';

  @override
  String get tourCockpitLocation => 'Rouler › Démarrer un trajet';

  @override
  String get tourCockpitGaugesTitle => 'La vitesse d\'un coup d\'œil';

  @override
  String get tourCockpitGaugesBody =>
      'Vitesse en direct en grand, distance et vitesse moyenne, lisibles depuis un support au guidon. Mets en pause, reprends ou termine quand tu veux.';

  @override
  String get tourCockpitShareTitle => 'Partage ta position en direct';

  @override
  String get tourCockpitShareBody =>
      'Envoie un lien en direct à tes proches pour qu\'ils suivent ton trajet. Il s\'arrête à la fin du trajet.';

  @override
  String get tourCockpitSafetyTitle => 'Alertes en roulant';

  @override
  String get tourCockpitSafetyBody =>
      'Reçois une alerte en cas d\'excès de vitesse, de freinage brusque ou de fatigue. ThrottleIQ ne détecte pas encore les accidents et ne contacte encore personne à ta place.';

  @override
  String get tourAutoTitle => 'Suivi auto';

  @override
  String get tourAutoSubtitle =>
      'Tu as oublié de démarrer ? ThrottleIQ peut repérer tes trajets et les enregistrer pour toi.';

  @override
  String get tourAutoLocation => 'Garage › Réglages';

  @override
  String get tourAutoDetectTitle => 'À activer une fois';

  @override
  String get tourAutoDetectBody =>
      'Active « Détecter les trajets automatiquement » dans les Réglages et l\'enregistrement démarre tout seul quand tu pars.';

  @override
  String get tourAutoFilterTitle => 'Ignore les petits trajets';

  @override
  String get tourAutoFilterBody =>
      'La marche et les très courts trajets sont ignorés. Un trajet en bus ou en voiture peut quand même être enregistré : supprime-le et sa distance est retirée de ta moto.';

  @override
  String get tourAutoHistoryTitle => 'Vérifie les détections';

  @override
  String get tourAutoHistoryBody =>
      'Les trajets détectés apparaissent dans ta liste Trajets. Ouvres-en un pour le vérifier ou le supprimer.';

  @override
  String get tourRidesTitle => 'Ta conduite en chiffres';

  @override
  String get tourRidesSubtitle =>
      'L\'onglet Trajets transforme chaque trajet en tendances, en score et en badges.';

  @override
  String get tourRidesScoreTitle => 'Score et rang de motard';

  @override
  String get tourRidesScoreBody =>
      'Ton score montre à quel point ta conduite est souple. Ton rang monte avec la distance parcourue.';

  @override
  String get tourRidesChartsTitle => 'Graphiques de tendance';

  @override
  String get tourRidesChartsBody =>
      'Ouvre l\'onglet Analyse pour voir la distance et la vitesse dans le temps. Dans Historique, ouvre Tous les trajets pour les trier et voir le résumé de chacun.';

  @override
  String get tourRidesBadgesTitle => 'Badges';

  @override
  String get tourRidesBadgesBody =>
      'Touche ta photo à côté de Ton aventure pour ouvrir ton profil. Tes badges sont là ; touche un badge pour voir ce qu\'il faut pour le débloquer.';

  @override
  String get tourGarageTitle => 'Ton garage';

  @override
  String get tourGarageSubtitle =>
      'Toutes tes motos, chacune avec ses trajets, sa distance et son historique d\'entretien.';

  @override
  String get tourGarageActiveTitle => 'Choisis la moto active';

  @override
  String get tourGarageActiveBody =>
      'Les nouveaux trajets et kilomètres vont à la moto active. Change quand tu veux.';

  @override
  String get tourGarageDetailTitle => 'La page de ta moto';

  @override
  String get tourGarageDetailBody =>
      'Touche une moto pour ouvrir sa page d\'entretien : contrôles, carburant et trajets. Modifie sa photo et ses caractéristiques depuis le menu ⋮.';

  @override
  String get tourGarageArchiveTitle => 'Archive tes anciennes motos';

  @override
  String get tourGarageArchiveBody =>
      'Moto vendue ? Archive-la. Elle reste dans Motos archivées pendant 90 jours, et tu peux la désarchiver d\'ici là.';

  @override
  String get tourMaintenanceTitle => 'L\'entretien, à temps';

  @override
  String get tourMaintenanceSubtitle =>
      'Des rappels d\'entretien basés sur les kilomètres que tu fais vraiment.';

  @override
  String get tourMaintenanceLocation => 'Garage › Entretien';

  @override
  String get tourMaintenanceDueTitle => 'Ce qui est à faire, d\'un coup d\'œil';

  @override
  String get tourMaintenanceDueBody =>
      'Huile, chaîne, freins et le reste, chacun avec un décompte en couleur jusqu\'au prochain entretien.';

  @override
  String get tourMaintenanceOdoTitle => 'Synchronise le compteur';

  @override
  String get tourMaintenanceOdoBody =>
      'De temps en temps, saisis le vrai relevé du compteur de ta moto pour que chaque décompte reste juste.';

  @override
  String get tourMaintenanceLogTitle => 'Note un entretien';

  @override
  String get tourMaintenanceLogBody =>
      'Indique ce qui a été fait et le décompte repart.';

  @override
  String get tourPlacesTitle => 'Lieux motards';

  @override
  String get tourPlacesSubtitle =>
      'Carburant, ateliers, pièces et lieux de rendez-vous près de toi, sur une carte ou en liste.';

  @override
  String get tourPlacesMapTitle => 'Carte et filtres';

  @override
  String get tourPlacesMapBody =>
      'Filtre par catégorie, passe de la carte à la liste et lance le guidage vers n\'importe quel lieu.';

  @override
  String get tourPlacesSavedTitle => 'Lieux enregistrés';

  @override
  String get tourPlacesSavedBody =>
      'Touche Enregistrés, à côté de Tous, pour voir les lieux que tu as gardés. Ils marchent hors ligne.';

  @override
  String get tourPlacesAddTitle => 'Ajoute un lieu';

  @override
  String get tourPlacesAddBody =>
      'Tu connais un bon mécano ? Ajoute-le, et note les lieux pour aider les autres motards.';

  @override
  String get tourSocialTitle => 'Rouler ensemble';

  @override
  String get tourSocialSubtitle =>
      'Partage des trajets, trouve des motards et parle moto, tout au même endroit.';

  @override
  String get tourSocialFeedTitle => 'Fil des trajets et motards';

  @override
  String get tourSocialFeedBody =>
      'Vois les trajets partagés, trouve des motards à suivre et écris-leur directement.';

  @override
  String get tourSocialForumsTitle => 'Forums';

  @override
  String get tourSocialForumsBody =>
      'Des forums par modèle pour les modifs, les pépins et les rencontres.';

  @override
  String get tourSocialGroupTitle => 'Sorties en groupe';

  @override
  String get tourSocialGroupBody =>
      'Roulez en groupe sur une carte en direct, avec un talkie pour parler à tout le monde.';

  @override
  String get tourProfileTitle => 'Ton profil de motard';

  @override
  String get tourProfileSubtitle =>
      'Ta page publique : stats, garage, abonnés et abonnements.';

  @override
  String get tourProfileLocation => 'Garage › Voir le profil';

  @override
  String get tourProfileQrTitle => 'Suivre par QR';

  @override
  String get tourProfileQrBody =>
      'Montre ton QR code pour qu\'un pote de route te suive en un scan, ou scanne le sien.';

  @override
  String get tourProfilePrivacyTitle => 'Tu choisis qui voit quoi';

  @override
  String get tourProfilePrivacyBody =>
      'Dans Modifier le profil, décide qui peut voir ton profil et tes motos.';

  @override
  String get tourProfileSafeQrTitle => 'Carte médicale SafeQR';

  @override
  String get tourProfileSafeQrBody =>
      'Dans les Réglages, crée une carte à scanner avec ton groupe sanguin et tes contacts d\'urgence pour les secours.';

  @override
  String get tourForumsFindTitle => 'Trouve le forum de ta moto';

  @override
  String get tourForumsFindBody =>
      'Les posts récents s\'affichent en premier. Descends un peu pour le forum de ta moto, Marques et les forums par thème, ou cherche par moto ou par thème.';

  @override
  String get tourForumsAskTitle => 'Questions et réponses';

  @override
  String get tourForumsAskBody =>
      'Touche Publier pour poser une question sur un problème ou partager un tuto ou un test d\'équipement. La réponse qui a tout réglé est marquée comme solution.';

  @override
  String get tourForumsBikeTitle => 'Montre ta moto';

  @override
  String get tourForumsBikeBody =>
      'Joins ta moto ou un carnet d\'entretien à un post, pour que les autres sachent exactement sur quoi tu roules.';

  @override
  String get tourGarageSubtitleNoTracking =>
      'Toutes tes motos, chacune avec son compteur et son historique d\'entretien.';

  @override
  String get tourGarageActiveBodyNoTracking =>
      'L\'entretien s\'ouvre sur la moto active. Change quand tu veux.';

  @override
  String get tourGarageDetailBodyNoTracking =>
      'Touche une moto pour ouvrir sa page d\'entretien : contrôles et carburant. Modifie sa photo et ses caractéristiques depuis le menu ⋮.';

  @override
  String get tourProfileSubtitleNoSocial =>
      'Ta page publique : stats et garage.';

  @override
  String get fuelTitle => 'Carburant';

  @override
  String get fuelLogTitle => 'Carnet de pleins';

  @override
  String get fuelAddTitle => 'Noter un plein';

  @override
  String get fuelEditTitle => 'Modifier le plein';

  @override
  String get fuelLitersLabel => 'Litres';

  @override
  String get fuelGallonsLabel => 'Gallons';

  @override
  String get fuelKmAgoLabel => 'Plein fait il y a combien de km ? (facultatif)';

  @override
  String get fuelMilesAgoLabel =>
      'Plein fait il y a combien de miles ? (facultatif)';

  @override
  String get fuelKmAgoHint =>
      'Oublié de le noter ? Indique les km roulés depuis et le compteur est reculé d\'autant.';

  @override
  String get fuelMilesAgoHint =>
      'Oublié de le noter ? Indique les miles roulés depuis et le compteur est reculé d\'autant.';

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
    return '$item dans $when';
  }

  @override
  String widgetServiceOverdueBy(String item, String when) {
    return '$item : $when de retard';
  }

  @override
  String widgetServiceDueNow(String item) {
    return '$item à faire';
  }

  @override
  String get widgetServiceFallback => 'Entretien';

  @override
  String widgetDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '$count jour',
    );
    return '$_temp0';
  }

  @override
  String get widgetNoData => 'Pas de données';

  @override
  String get widgetNoServiceData => 'Pas de données d\'entretien';

  @override
  String get widgetNoBike => 'Pas de moto';

  @override
  String get widgetNoFuelData => 'Aucun plein';

  @override
  String widgetStreakDays(int count) {
    return '$count j d\'affilée';
  }

  @override
  String get fuelTotalCostLabel => 'Total payé';

  @override
  String get fuelPricePerLiterLabel => 'Prix au litre';

  @override
  String get fuelPriceHint =>
      'Remplis deux des trois : litres, total payé, prix au litre ; le troisième est calculé.';

  @override
  String get fuelPriceHintGallons =>
      'Remplis deux des trois : gallons, total payé, prix au gallon ; le troisième est calculé.';

  @override
  String get fuelFullTankLabel => 'Plein complet';

  @override
  String fuelFullTankHint(String unit) {
    return 'Nécessaire pour les $unit. Désactive si tu n\'as remis qu\'un peu.';
  }

  @override
  String get fuelStationLabel => 'Station (facultatif)';

  @override
  String get fuelSave => 'Enregistrer le plein';

  @override
  String get fuelSaved => 'Plein enregistré';

  @override
  String get fuelUpdated => 'Plein mis à jour';

  @override
  String get fuelSaveFailed => 'Impossible d\'enregistrer le plein. Réessaie.';

  @override
  String get fuelDeleteTitle => 'Supprimer ce plein ?';

  @override
  String get fuelDeleteBody =>
      'Il sera supprimé de ce téléphone et de ta sauvegarde.';

  @override
  String get fuelDeleted => 'Plein supprimé';

  @override
  String get fuelMoneyRequired => 'Entre le total ou le prix au litre';

  @override
  String get fuelMoneyRequiredGallons => 'Entre le total ou le prix au gallon';

  @override
  String get fuelOdometerBelowEarlier =>
      'Plus bas que le compteur d\'un plein précédent';

  @override
  String get visitOdometerBelowEarlier =>
      'Plus bas que le relevé d\'une intervention précédente. Si le compteur a été remplacé, tu peux quand même enregistrer.';

  @override
  String get fuelOdometerAboveLater =>
      'Plus haut que le compteur d\'un plein suivant';

  @override
  String get fuelEmptyTitle => 'Aucun plein noté';

  @override
  String fuelEmptyBody(String unit) {
    return 'Note chaque plein pour voir tes vrais $unit et tes dépenses de carburant.';
  }

  @override
  String get fuelPartial => 'Partiel';

  @override
  String fuelAvgEfficiency(String unit) {
    return '$unit moyen';
  }

  @override
  String fuelLastEfficiency(String unit) {
    return 'Dernier $unit';
  }

  @override
  String get fuelTotalSpent => 'Dépenses carburant';

  @override
  String get fuelTotalLiters => 'Litres';

  @override
  String fuelCostPerKm(String unit) {
    return 'Coût par $unit';
  }

  @override
  String get fuelAvgPrice => 'Prix moy./L';

  @override
  String get fuelAvgPriceGallon => 'Prix moy./gal';

  @override
  String fuelFillCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pleins',
      one: '$count plein',
    );
    return '$_temp0';
  }

  @override
  String fuelNeedTwoFull(String unit) {
    return 'Les $unit s\'affichent après deux pleins complets.';
  }

  @override
  String fuelCardNone(String unit) {
    return 'Aucun plein. Notes-en un pour suivre les $unit.';
  }

  @override
  String fuelCardSummary(String efficiency, String date, String unit) {
    return 'Moy. $efficiency $unit · dernier plein $date';
  }

  @override
  String fuelCardLastOnly(String date) {
    return 'Dernier plein $date';
  }

  @override
  String get archiveOptFuelLogs => 'Carnet de pleins';

  @override
  String get archiveOptFuelLogsHint =>
      'Supprime l\'historique des pleins de cette moto.';

  @override
  String get chartFuelSpend => 'Dépenses carburant par mois';

  @override
  String get chartFuelEfficiency => 'Conso (km/L)';

  @override
  String get chartFuelCostPerKm => 'Coût carburant par km';

  @override
  String get chartFuelGallons => 'Gallons par mois';

  @override
  String get chartFuelLiters => 'Litres par mois';

  @override
  String get fuelChartEmptyHint => 'Note tes pleins pour voir ceci';

  @override
  String get analyticsColMonth => 'Mois';

  @override
  String get analyticsColFillUps => 'Pleins';

  @override
  String get analyticsColDistance => 'Distance';

  @override
  String insightPeakMonth(String value, String month) {
    return 'Ton maximum : $value en $month.';
  }

  @override
  String insightFuelAverage(String value, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count intervalles entre pleins complets',
      one: '$count intervalle entre pleins complets',
    );
    return 'Moyenne de $value sur $_temp0.';
  }

  @override
  String get insightFuelNeedFullFills =>
      'Note deux pleins complets pour mesurer ça.';

  @override
  String get oemGuideTitle => 'Garder l\'enregistrement actif';

  @override
  String oemGuideIntro(String brand) {
    return 'Les téléphones $brand ferment les applis en arrière-plan pour économiser la batterie, ce qui peut couper un trajet. Change ces trois réglages une fois pour toutes.';
  }

  @override
  String get oemGuideStepAutostart =>
      'Active le démarrage automatique (Autostart, aussi appelé lancement auto ou démarrage en arrière-plan) pour ThrottleIQ.';

  @override
  String get oemGuideOpenAutostart => 'Ouvrir le démarrage automatique';

  @override
  String get oemGuideStepBattery =>
      'Dans les infos de l\'appli ThrottleIQ, mets Batterie sur « Aucune restriction » ou « Autoriser l\'activité en arrière-plan ».';

  @override
  String get oemGuideStepLock =>
      'Dans les applis récentes, verrouille ThrottleIQ (appui long ou glisse sa carte vers le bas) pour que tout effacer ne la ferme pas.';

  @override
  String oemGuideMoreHelp(String brand) {
    return 'Guide pas à pas pour les téléphones $brand';
  }

  @override
  String oemGuideOfferTitle(String brand) {
    return 'Trajets coupés sur $brand ?';
  }

  @override
  String oemGuideOfferBody(String brand) {
    return 'Les téléphones $brand peuvent fermer ThrottleIQ en plein trajet pour économiser la batterie. Trois réglages l\'empêchent, et ça prend une minute.';
  }

  @override
  String get oemGuideShowMe => 'Montre-moi';

  @override
  String get oemGuideStepSleepingApps =>
      'Dans Batterie (Maintenance de l\'appareil) → Limites d\'utilisation en arrière-plan, retire ThrottleIQ des applis en veille et en veille profonde.';

  @override
  String get oemGuideOpenBatterySettings => 'Ouvrir les réglages de batterie';

  @override
  String get oemGuideSettingsTitle => 'Tes trajets se coupent ?';

  @override
  String oemGuideSettingsSubtitle(String brand) {
    return 'Les réglages de batterie pour que ton $brand continue d\'enregistrer';
  }

  @override
  String get oemGuideIntroGeneric =>
      'Certains téléphones ferment les applis en arrière-plan pour économiser la batterie, ce qui peut couper un trajet. Si ça se répète, change ces trois réglages une fois pour toutes.';

  @override
  String get oemGuideMoreHelpGeneric =>
      'Guides pas à pas pour d\'autres téléphones';

  @override
  String get oemGuideSettingsSubtitleGeneric =>
      'Les réglages de batterie pour que ton téléphone continue d\'enregistrer';

  @override
  String get yourThrottleIqSection => 'Ton ThrottleIQ';

  @override
  String get yourThrottleIqDescription =>
      'Garde seulement ce que tu utilises. Désactiver une partie la masque et arrête ce qu\'elle collecte. Rien n\'est supprimé, donc tu peux la réactiver quand tu veux.';

  @override
  String get communityFieldLabel => 'Communauté';

  @override
  String get communityFullLabel => 'Tout';

  @override
  String get communityFullDescription => 'Trajets, motards et forums';

  @override
  String get communityForumsLabel => 'Forums seuls';

  @override
  String get communityForumsDescription => 'Ni fil ni motards';

  @override
  String get communityOffLabel => 'Rien';

  @override
  String get communityOffDescription => 'Pas de communauté';

  @override
  String get placesModuleTitle => 'Lieux et itinéraires';

  @override
  String get placesModuleSubtitle =>
      'Carburant, mécanos, contrôles de police et itinéraires enregistrés';

  @override
  String get rideTrackingModuleTitle => 'Suivi des trajets';

  @override
  String get rideTrackingModuleSubtitle =>
      'Enregistrement, analyse des trajets et compteur automatique. Utilise ta position.';

  @override
  String get moduleKeepOnAction => 'Laisser activé';

  @override
  String get moduleTurnOffAction => 'Désactiver';

  @override
  String get communityForumsOnlyWarningTitle =>
      'Masquer les trajets et les motards ?';

  @override
  String get communityForumsOnlyWarningBody =>
      'Tu ne verras plus les trajets des autres, et tu ne pourras plus suivre quelqu\'un, lui écrire ni faire de sortie en groupe. Les motards qui roulent sur les mêmes routes sont souvent les premiers à prévenir d\'une route fermée.';

  @override
  String get communityOffWarningTitle => 'Désactiver la communauté ?';

  @override
  String get communityOffWarningBody =>
      'Tu perds aussi les forums, où les propriétaires de ta moto exacte répondent aux questions et partagent leurs solutions. Ce que tu as déjà publié reste en ligne.';

  @override
  String get placesOffWarningTitle => 'Désactiver les Lieux ?';

  @override
  String get placesOffWarningBody =>
      'Tu ne verras plus les lieux ajoutés par les motards ou venant d\'OpenStreetMap (stations-service, mécanos, contrôles de police, radars) ni tes itinéraires enregistrés.';

  @override
  String get rideTrackingOffWarningTitle => 'Désactiver le suivi des trajets ?';

  @override
  String get rideTrackingOffWarningBody =>
      'ThrottleIQ n\'utilisera plus ta position. L\'enregistrement, l\'analyse et la détection des trajets s\'arrêtent, et les rappels d\'entretien ne se basent plus que sur les relevés de compteur que tu entres. Tes anciens trajets sont conservés.';

  @override
  String get rideTrackingOffDuringRide =>
      'Termine ton trajet avant de désactiver le suivi.';

  @override
  String get modulesUpdatedSnack =>
      'C\'est fait. Tes onglets ne montrent plus que ce que tu utilises.';

  @override
  String get simpleRidesWeekTitle => '7 derniers jours';

  @override
  String get simpleRidesListTitle => 'Tes trajets';

  @override
  String get simpleRidesFuel => 'Coût carburant (estimation)';

  @override
  String simpleRidesWeekSemantics(String days) {
    return 'Kilomètres roulés chaque jour, 7 derniers jours : $days';
  }

  @override
  String simpleRidesFuelCost(String amount) {
    return 'Carburant environ $amount';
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
  String get simpleRidesEmptyTitle => 'Aucun trajet';

  @override
  String get simpleRidesEmptyBody =>
      'Démarre un trajet et il s\'affiche ici avec sa distance, sa durée et son coût en carburant.';

  @override
  String get simpleRidesStartRide => 'DÉMARRER';

  @override
  String get simpleRidesNoBikeTitle => 'Ajoute d\'abord ta moto';

  @override
  String get simpleRidesNoBikeBody =>
      'Les trajets sont rattachés à ta moto, alors ajoute-la pour commencer.';

  @override
  String get simpleRidesAddBike => 'Ajouter une moto';

  @override
  String get simpleRidesDistance => 'Distance';

  @override
  String get simpleRidesTime => 'Durée';

  @override
  String get simpleRidesTopSpeed => 'Vitesse max';

  @override
  String get simpleRidesAvgSpeed => 'Vitesse moyenne';

  @override
  String get simpleRidesNotFound => 'Ce trajet n\'est pas sur ce téléphone.';

  @override
  String get simpleBikeChecksTitle => 'Entretien';

  @override
  String get simpleBikeCheckOk => 'OK';

  @override
  String get simpleBikeCheckDone => 'Fait';

  @override
  String simpleBikeChecksFine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count contrôles sont bons',
      one: '$count contrôle est bon',
    );
    return '$_temp0';
  }

  @override
  String get simpleBikeSetupBody =>
      'Aucun contrôle configuré. Dis-nous quand chacun a été fait la dernière fois et on te le rappellera.';

  @override
  String get simpleBikeSetupAction => 'Configurer l\'entretien';

  @override
  String get simpleBikeFuelTitle => 'Historique des pleins';

  @override
  String get simpleBikeFuelEmpty => 'Aucun plein.';

  @override
  String get simpleBikeAddFuel => 'Noter un plein';

  @override
  String simpleBikeFuelLitres(String litres) {
    return '$litres L';
  }

  @override
  String get simpleBikeNearbyTitle => 'À proximité';

  @override
  String get simpleBikeNearbyAction =>
      'Trouver stations et mécanos près de moi';

  @override
  String get simpleBikeNearbyFuel => 'Stations-service';

  @override
  String get simpleBikeNearbyGarage => 'Mécanos';

  @override
  String simpleBikeNearbyNone(String distance) {
    return 'Rien trouvé à moins de $distance.';
  }

  @override
  String simpleBikeNearbyDistance(String km, String unit) {
    return 'à $km $unit';
  }

  @override
  String get simpleBikeNoBikeTitle => 'Ajoute d\'abord ta moto';

  @override
  String get simpleBikeNoBikeBody =>
      'Ses contrôles d\'entretien, son carburant et ses papiers s\'affichent ici.';

  @override
  String get simpleBikeAddBike => 'Ajouter une moto';

  @override
  String get simpleModeTitle => 'Mode Simple';

  @override
  String get simpleModeSubtitle =>
      'Juste l\'essentiel : gros boutons, chiffres clairs. Désactive-le quand tu veux pour tout retrouver.';

  @override
  String get simpleModeOnTitle => 'Passer en mode Simple ?';

  @override
  String get simpleModeOnBody =>
      'Tu ne verras que l\'essentiel. Forums, discussions, fil des trajets, Lieux, itinéraires et stats détaillées sont masqués, pas supprimés. Désactive le mode Simple quand tu veux dans les Réglages pour les retrouver.';

  @override
  String get simpleModeOnAction => 'Passer en Simple';

  @override
  String get simpleModeNavHome => 'Accueil';

  @override
  String get simpleModeNavBike => 'Moto';

  @override
  String get simpleModeOffSnack => 'L\'appli complète est de retour.';

  @override
  String get simpleModeCommunityPeople =>
      'Le mode Simple garde la partie Motards : trouve des motards et suis-les. Forums, discussions et fil des trajets sont masqués.';

  @override
  String get simpleModeCommunityHidden =>
      'La communauté est masquée en mode Simple.';

  @override
  String get simpleHomeOpenRide => 'Trajet en cours : l\'ouvrir';

  @override
  String get simpleHomeNoBike =>
      'Ajoute ta moto pour voir tes trajets, ton carburant et ton entretien au même endroit.';

  @override
  String get simpleHomeNoFuel =>
      'Aucun plein noté. Ajoute le prochain pour voir tes dépenses et ta conso.';

  @override
  String get simpleHomeThisMonth => 'Ce mois-ci';

  @override
  String simpleHomeKmRidden(String unit) {
    return '$unit roulés';
  }

  @override
  String get simpleHomeFuelSpent => 'en carburant';

  @override
  String simpleHomeMileageGood(String kmpl, String unit) {
    return 'Conso $kmpl $unit · bonne';
  }

  @override
  String simpleHomeMileageOkay(String kmpl, String unit) {
    return 'Conso $kmpl $unit · correcte';
  }

  @override
  String simpleHomeMileageLow(String kmpl, String unit) {
    return 'Conso $kmpl $unit · moins bien que d\'habitude';
  }

  @override
  String simpleHomeMileageAverage(String kmpl, String unit) {
    return 'D\'habitude : $kmpl $unit';
  }

  @override
  String get simpleHomeMileageNotEnough =>
      'Conso : pas encore assez de données. Fais deux pleins complets pour la voir.';

  @override
  String simpleHomeMileageFirst(String kmpl, String unit) {
    return 'Conso $kmpl $unit · encore un plein complet pour en juger';
  }

  @override
  String get simpleHomeHelp => 'Urgence';

  @override
  String get simpleHomeHelpTitle => 'Urgence';

  @override
  String get simpleHomeHelpBody =>
      'Appelle un proche, ou envoie-lui ta position par SMS. Rien n\'est envoyé tant que tu n\'appuies pas sur envoyer dans ton appli de messages.';

  @override
  String get simpleHomeSendLocation => 'Envoyer ma position';

  @override
  String simpleHomeLocationSms(String link) {
    return 'J\'ai besoin d\'aide. Je suis ici : $link';
  }

  @override
  String get simpleHomeLocationFailed =>
      'Impossible d\'obtenir ta position. Vérifie que la localisation est activée, puis réessaie.';

  @override
  String get simpleHomeSmsFailed =>
      'Impossible d\'ouvrir ton appli de messages.';

  @override
  String get simpleHomeNoContacts =>
      'Tu n\'as pas encore ajouté de proche à contacter.';

  @override
  String get simpleHomeAddContact => 'Ajouter un proche';

  @override
  String get simpleHomeContactsFailed =>
      'Impossible de charger tes proches à contacter. Vérifie ta connexion internet, puis réessaie.';

  @override
  String get manualOdometerHint =>
      'Les trajets ne sont pas suivis, donc mets ceci à jour de temps en temps pour que les rappels d\'entretien restent justes.';

  @override
  String get phonePlacementLabel => 'Téléphone';

  @override
  String get phonePlacementMount => 'Sur support';

  @override
  String get phonePlacementPocket => 'En poche';

  @override
  String get phonePlacementBag => 'Dans un sac';

  @override
  String get phonePlacementHint =>
      'Aide l\'appli à distinguer une chute d\'une secousse.';

  @override
  String impactQuestionTitle(String time) {
    return 'Chute possible à $time';
  }

  @override
  String get impactQuestionBody =>
      'Ton téléphone a ressenti un choc violent, puis il n\'a plus bougé. Tu es tombé ?';

  @override
  String get impactAnswerYes => 'Oui, je suis tombé';

  @override
  String get impactAnswerPhoneFell => 'Non, juste mon téléphone';

  @override
  String get impactAnswerBump => 'Non, juste une secousse';

  @override
  String get impactAnswerJump => 'Non, un saut ou une réception';

  @override
  String get rideTerrainOffRoad => 'Tout-terrain';

  @override
  String get rideTerrainTooltip =>
      'Mode tout-terrain : les réceptions de saut ne sont pas signalées comme des chutes';

  @override
  String get impactAnswerHardStop => 'Non, j\'ai freiné fort';

  @override
  String get impactAnswerUnsure => 'Pas sûr';

  @override
  String get impactFollowUpTitle =>
      'Content que tu ailles bien. Deux questions rapides aident l\'appli à apprendre :';

  @override
  String get impactSeverityLabel => 'C\'était grave ?';

  @override
  String get impactSeverityNone => 'Aucune blessure';

  @override
  String get impactSeverityMinor => 'Blessure légère';

  @override
  String get impactSeverityMedical => 'Soins médicaux nécessaires';

  @override
  String get impactSurfaceLabel => 'État de la route';

  @override
  String get surfacePaved => 'Bitume';

  @override
  String get surfaceBroken => 'Route défoncée';

  @override
  String get surfaceDirt => 'Terre';

  @override
  String get surfaceGravel => 'Gravier';

  @override
  String get surfaceWet => 'Mouillé';

  @override
  String get surfaceRailCrossing => 'Passage à niveau';

  @override
  String get surfaceSpeedBump => 'Dos d\'âne';

  @override
  String get impactSaveAnswer => 'Enregistrer';

  @override
  String get impactThanks => 'Merci — ça aide.';

  @override
  String get reportCrashAction => 'Signaler un accident ou une chute';

  @override
  String get reportCrashTitle => 'C\'est arrivé quand ?';

  @override
  String get reportCrashBody =>
      'Fais glisser jusqu\'au moment de ta chute. Ça aide l\'appli à apprendre à partir des chutes qu\'elle a manquées.';

  @override
  String get reportCrashSaved => 'Signalé. Merci.';

  @override
  String get crashResearchTitle =>
      'Aider à améliorer la détection des accidents';

  @override
  String get crashResearchDesc =>
      'Partage tes réponses sur les chutes et les mesures des capteurs autour de ces moments, sans ton nom ni ta position exacte (seulement une zone d\'environ 1 km). Désactivé par défaut.';

  @override
  String get editRide => 'Modifier le trajet';

  @override
  String get seeMore => 'Voir plus';

  @override
  String get deleteRide => 'Supprimer le trajet';

  @override
  String get deleteSharedPostBody =>
      'Seul le post partagé est supprimé. Les données de ton trajet restent dans ton historique.\n\nPour tout supprimer de ce trajet, va dans Trajets → Historique → ce trajet → Supprimer.';

  @override
  String get deleteRideConfirmTitle => 'Supprimer ce trajet ?';

  @override
  String get deleteRideConfirmBody =>
      'Le trajet, son parcours et ses stats sont supprimés définitivement de ton historique. Son post partagé, s\'il existe, est supprimé aussi. Cette action est irréversible.';

  @override
  String couldNotSaveChanges(Object e) {
    return 'Impossible d\'enregistrer les modifications : $e';
  }

  @override
  String get rideActionsTooltip => 'Actions du trajet';

  @override
  String get copCheckpointHere => 'Contrôle de police ici';

  @override
  String get parkingPinHere => 'Repère parking';

  @override
  String get batterySaver => 'Économie de batterie';

  @override
  String get minimizeRide => 'Réduire';

  @override
  String get checkpointExpiresInDay => 'Expire dans 24 h';

  @override
  String get checkpointPermanent => 'Permanent';

  @override
  String get checkpointSaved => 'Contrôle de police enregistré';

  @override
  String get checkpointSaveFailed =>
      'Impossible d\'enregistrer le contrôle de police';

  @override
  String get noGpsFixYet => 'Pas encore de signal GPS';

  @override
  String rideRecordingBar(String distance, String duration) {
    return 'Trajet en cours · $distance · $duration';
  }

  @override
  String ridePausedBar(String distance, String duration) {
    return 'Trajet en pause · $distance · $duration';
  }

  @override
  String get directionsToBike => 'Aller à la moto';

  @override
  String placeReportedAt(String time) {
    return 'Signalé $time';
  }

  @override
  String placeExpiresInHours(int hours) {
    return 'expire dans $hours h';
  }

  @override
  String get placeReportExpired => 'expiré';

  @override
  String get placesCacheTitle => 'Lieux hors ligne';

  @override
  String get placesCacheSubtitle =>
      'Stations, ateliers et autres lieux gardés sur ce téléphone d\'après tes trajets, pour qu\'ils s\'affichent sans données mobiles.';

  @override
  String get placesCacheClear => 'Vider';

  @override
  String get placesCacheCleared => 'Lieux hors ligne effacés';

  @override
  String get placesCacheClearFailed =>
      'Impossible d\'effacer les lieux hors ligne';

  @override
  String get forumShare => 'Partager';

  @override
  String get forumShareToGroupsTitle => 'Partager dans des groupes';

  @override
  String forumShareAllRidersNote(int max) {
    return 'Chaque post apparaît dans Tous les motards. Tu peux aussi choisir jusqu\'à $max groupes.';
  }

  @override
  String get allRidersGroup => 'Tous les motards';

  @override
  String get allRidersGroupSubtitle => 'Tous les posts de tous les groupes';

  @override
  String get noticeBoard => 'Annonces ThrottleIQ';

  @override
  String get noticeBoardSubtitle =>
      'Les nouvelles officielles de l\'équipe ThrottleIQ';

  @override
  String get pinnedNotice => 'Annonce épinglée';

  @override
  String get waitingToUpload => 'En attente d\'envoi';

  @override
  String get forumShareYourGroups => 'Tes groupes';

  @override
  String forumShareCount(int count, int max) {
    return '$count groupes sur $max';
  }

  @override
  String get advancedSettingsTitle => 'Avancé';

  @override
  String get advancedSettingsSubtitle =>
      'Parties de l\'appli, données hors ligne, aide à la recherche et rétroviseur Indriyo';

  @override
  String get indriyoSection => 'Rétroviseur Indriyo';

  @override
  String get indriyoDescription =>
      'Associe la caméra arrière Indriyo pour avoir un rétroviseur à l\'écran quand tu roules. Elle ne donne aucune alerte.';

  @override
  String get indriyoEnableTitle => 'Utiliser Indriyo';

  @override
  String get indriyoEnableSubtitle =>
      'Ajoute un bouton rétroviseur à l\'écran de trajet';

  @override
  String get indriyoPairingSteps =>
      '1. Allume la caméra Indriyo.\n2. Connecte-toi à son Wi-Fi dans les réglages Wi-Fi de ton téléphone.\n3. Touche Tester la connexion.';

  @override
  String get indriyoStreamUrlLabel => 'Adresse du flux de la caméra';

  @override
  String get indriyoTestConnection => 'Tester la connexion';

  @override
  String get indriyoTesting => 'Test…';

  @override
  String get indriyoConnected => 'Caméra trouvée. Indriyo est associée.';

  @override
  String get indriyoNotConnected =>
      'Impossible de joindre la caméra. Vérifie que tu es sur son Wi-Fi et que l\'adresse est bonne.';

  @override
  String get indriyoInvalidUrl =>
      'Entre une adresse qui commence par http:// ou https://';

  @override
  String get indriyoSimulationTitle => 'Mode démo';

  @override
  String get indriyoSimulationSubtitle =>
      'Affiche une circulation et des alertes fictives à la place de la caméra. Uniquement pour essayer le rétroviseur.';

  @override
  String get unitDistanceKm => 'km';

  @override
  String get unitDistanceMi => 'mi';

  @override
  String get chartFuelCostPerMile => 'Coût carburant par mile';

  @override
  String emergencyContactsLimitReached(int max) {
    return 'Tu peux ajouter jusqu\'à $max contacts d\'urgence. Enlèves-en un pour en ajouter un autre.';
  }

  @override
  String liveGroupRideCardSemantics(String name, int count) {
    return '$name, sortie en groupe en direct, $count sur la route. Ouvrir';
  }

  @override
  String groupRideInviteConfirmTitle(String name) {
    return 'Rejoindre la sortie de $name ?';
  }

  @override
  String groupRideInviteConfirmBody(String name) {
    return 'En la rejoignant, tu partages ta position en direct avec $name et tous les autres participants tant que la carte du groupe est ouverte. Ne rejoins que des motards que tu connais. L\'enregistrement de ton propre trajet démarre aussi.';
  }

  @override
  String get groupRideShareLocationTitle => 'Partager ta position en direct ?';

  @override
  String get groupRideShareLocationBody =>
      'Tous les participants à cette sortie, y compris l\'organisateur, verront où tu es tant que cette carte est ouverte. Si tu ne partages pas, tu vois quand même le groupe.';

  @override
  String get groupRideNotSharingLocation =>
      'Tu ne partages pas ta position, donc le groupe ne te voit pas. Toi, tu vois toujours les autres.';

  @override
  String followLinkConfirmTitle(String name) {
    return 'Suivre $name ?';
  }

  @override
  String get followLinkConfirmBody =>
      'Ne suis que des motards que tu connais. S\'ils te suivent en retour, ils peuvent voir les trajets et les infos de profil que tu partages avec tes abonnés mutuels.';

  @override
  String get followLinkUnavailable =>
      'Impossible de charger le profil de ce motard, donc personne n\'a été suivi. Vérifie ta connexion, ou trouve-le dans la recherche.';

  @override
  String get maintRecordsTitle => 'Historique, coûts et papiers';

  @override
  String get themeSection => 'Thème';

  @override
  String get themeDescription =>
      'Couleurs, police et angles pour toute l\'appli.';

  @override
  String get themeDarkClassicLabel => 'Sombre classique';

  @override
  String get themeNeoWhiteLabel => 'Néo blanc';

  @override
  String get themeNeoDarkLabel => 'Néo sombre';

  @override
  String get themeRetroWhiteLabel => 'Rétro blanc';

  @override
  String get themeWhiteEditorialLabel => 'Éditorial blanc';

  @override
  String get batchExportTitle => 'Exporter plusieurs trajets';

  @override
  String get batchExportSubtitle =>
      'Plusieurs trajets en un GPX + un JSON, pour tableur ou IA';

  @override
  String get batchExportAllBikes => 'Toutes les motos';

  @override
  String get batchExportAnyDate => 'Toutes les dates';

  @override
  String get batchExportMinKm => 'Km min';

  @override
  String get batchExportMaxKm => 'Km max';

  @override
  String get batchExportAction => 'Exporter';

  @override
  String get batchExportNoRides =>
      'Aucun trajet terminé ne correspond à ces filtres';

  @override
  String get forumsFeedEmpty => 'Aucun post. Touche Publier pour te lancer !';

  @override
  String get boardBrands => 'Marques';

  @override
  String get forumPostButton => 'Publier';

  @override
  String get forumPostTypeOthers => 'Autre';

  @override
  String get forumTopicSearchHint => 'Cherche un thème, ex. Yamaha ou huile';

  @override
  String get forumSuggested => 'Suggestions';

  @override
  String get forumEveryPostInFeed =>
      'Chaque post apparaît dans le fil des Forums, avec ou sans thème.';

  @override
  String forumTopicsLabel(int max) {
    return 'Thèmes (jusqu\'à $max)';
  }

  @override
  String get goalsTitle => 'Qu\'attends-tu de ThrottleIQ ?';

  @override
  String get goalsSubtitle =>
      'Choisis ce qu\'il te faut. Tu pourras activer le reste plus tard.';

  @override
  String get goalTracking => 'Suivre mes trajets';

  @override
  String get goalTrackingDesc =>
      'Suivi automatique des trajets, stats et conseils pour mieux rouler';

  @override
  String get goalMaintenance => 'Entretien et coûts d\'usage';

  @override
  String get goalMaintenanceDesc =>
      'Rappels d\'entretien, carburant et coût au quotidien';

  @override
  String get goalFamily => 'Partager mes trajets en direct avec mes proches';

  @override
  String get goalFamilyDesc =>
      'Choisis un mot de passe dans Réglages > Avancé pour avoir un lien qui montre où tu es';

  @override
  String get goalConnect => 'Échanger avec d\'autres motards';

  @override
  String get goalConnectDesc =>
      'Fil des trajets, discussions et sorties en groupe';

  @override
  String get goalHelp => 'Trouver de l\'aide pour ma moto';

  @override
  String get goalHelpDesc => 'Pose tes questions et réponds sur les forums';

  @override
  String get goalLocal => 'Noter ateliers et stations du coin';

  @override
  String get goalLocalDesc => 'Vois et note les lieux près de toi';

  @override
  String get goalAlwaysIncluded => 'Toujours inclus';

  @override
  String get goalsFootnote =>
      'Rien n\'est supprimé. Change ça quand tu veux dans Réglages → Avancé.';

  @override
  String get goalsContinue => 'Continuer';

  @override
  String get goalsContinueMaintenanceOnly => 'Continuer avec l\'entretien seul';

  @override
  String get offerTitle1 => 'Envie d\'en faire plus avec ThrottleIQ ?';

  @override
  String get offerTitle2 => 'Tu roules toujours léger ?';

  @override
  String get offerBody =>
      'Ces parties sont désactivées. Coche ce que tu veux activer.';

  @override
  String get offerTurnOn => 'Activer';

  @override
  String get offerNotNow => 'Pas maintenant';

  @override
  String get offerRemindWeek => 'Me le rappeler dans une semaine';

  @override
  String get offerDontAskAgain => 'Ne plus demander';

  @override
  String odometerCheckQuestion(String reading) {
    return '$reading, c\'est toujours bon ?';
  }

  @override
  String odometerCheckCreditsNote(String delta) {
    return 'Inclut $delta de trajets détectés automatiquement depuis la dernière vérif';
  }

  @override
  String get odometerCheckPromptHint =>
      'Confirme le relevé de ta moto pour que les décomptes d\'entretien restent justes.';

  @override
  String get odometerCheckYesRight => 'Oui, c\'est bon';

  @override
  String get odometerCheckFixIt => 'Corriger';

  @override
  String get odometerCheckNotNow => 'Pas maintenant';

  @override
  String get odometerConfirmedToast => 'Compteur confirmé';

  @override
  String get spendOther => 'Autre (notes et choses à faire)';

  @override
  String get serviceRecordOther => 'Autre';

  @override
  String get bikeNotesTitle => 'Notes';

  @override
  String get bikeNotesAll => 'Toutes les notes';

  @override
  String get bikeNotesCardEmpty =>
      'Écris une note ou une chose à faire pour cette moto.';

  @override
  String get bikeNotesEmpty => 'Rien ici pour l\'instant.';

  @override
  String get bikeNotesNote => 'Note';

  @override
  String get bikeNotesTodo => 'À faire';

  @override
  String get bikeNotesTextHint => 'De quoi veux-tu te souvenir ?';

  @override
  String bikeNotesCostHint(String currency) {
    return 'Coût en $currency (facultatif)';
  }

  @override
  String get bikeNotesPin => 'Épingler à la page d\'entretien';

  @override
  String get bikeNotesAdd => 'Ajouter';

  @override
  String get bikeNotesSave => 'Enregistrer';

  @override
  String get bikeNotesDelete => 'Supprimer';

  @override
  String get odometerMi => 'Compteur (mi) *';

  @override
  String odometerCurrentChip(String value) {
    return 'Actuel ($value)';
  }

  @override
  String get snoozeThreeDays => '3 jours';

  @override
  String get snoozeOneWeek => '1 semaine';

  @override
  String snoozeAfterDistance(String distance) {
    return 'Après $distance';
  }

  @override
  String snoozedForDistance(String distance) {
    return 'OK, ça revient après $distance.';
  }

  @override
  String scheduleFromManual(String brand, String region) {
    return 'D\'après le manuel $brand ($region)';
  }

  @override
  String get maintAdaptEstimate =>
      'Estimation : raccourcit les intervalles selon la poussière et les bouchons, ne vient pas du manuel';

  @override
  String get ridesOnThisBike => 'Trajets avec cette moto';

  @override
  String get setupHistoryLabel => 'Que sais-tu d\'autre ?';

  @override
  String get setupHistoryHelper =>
      'Laisse les champs vides si ça vient d\'être fait. Ce que tu ne sais pas est listé pour que tu le vérifies.';

  @override
  String get setupHistoryDone => 'Déjà fait';

  @override
  String get setupHistoryNotFitted => 'Pas sur ma moto';

  @override
  String get leanGaugesAction => 'Jauges d\'angle et de G';

  @override
  String get voiceCoachSubtitle => 'Alertes vocales pendant que tu roules';

  @override
  String get voiceCoachOverspeed => 'Excès de vitesse, à la limite ci-dessus';

  @override
  String get voiceCoachLean => 'Angle d’inclinaison';

  @override
  String get voiceCoachFatigue => 'Fatigue : fais une pause';

  @override
  String get voiceCoachAction => 'Coach vocal';

  @override
  String get lapTimerAction => 'Chrono au tour (ligne ici)';

  @override
  String get leanEstimateLabel => 'ANGLE (EST.)';

  @override
  String get gForceLabel => 'FORCE G';

  @override
  String get gForcePeakLabel => 'G MAX';

  @override
  String get lapWaiting =>
      'Chrono au tour : repasse par ici pour boucler un tour';

  @override
  String lapStatus(int count, String last, String best) {
    return 'Tour $count · dernier $last · meilleur $best';
  }

  @override
  String get coachOverspeed => 'Vitesse trop élevée. Ralentis.';

  @override
  String get coachTakeABreak => 'Tu roules depuis un moment. Fais une pause.';

  @override
  String coachLeanMilestone(int deg) {
    return '$deg degrés d\'angle.';
  }

  @override
  String get leanLeftShort => 'gauche';

  @override
  String get leanRightShort => 'droite';

  @override
  String replayLeanAndG(String deg, String side, String g) {
    return 'Angle $deg° $side · $g g';
  }

  @override
  String get analysisCorneringTitle => 'Virages et force G';

  @override
  String get analysisMaxLean => 'Angle max (estimation)';

  @override
  String get analysisLeanLeftRight => 'Angle gauche / droite';

  @override
  String get analysisPeakLateral => 'Max en virage';

  @override
  String get analysisPeakBrake => 'Max au freinage';

  @override
  String get analysisPeakAccel => 'Max à l\'accélération';

  @override
  String get analysisSpeedMixTitle =>
      'Répartition des vitesses (temps · distance)';

  @override
  String get speedBandStopped => 'À l\'arrêt (moins de 5 km/h)';

  @override
  String get speedBandStoppedMph => 'À l\'arrêt (moins de 3 mph)';

  @override
  String speedBandUrban(int from, int to) {
    return 'Ville ($from–$to)';
  }

  @override
  String speedBandBrisk(int from, int to) {
    return 'Soutenu ($from–$to)';
  }

  @override
  String speedBandHighway(int from) {
    return 'Rapide ($from+)';
  }

  @override
  String get analysisCornersTitle => 'Virages (estimation)';

  @override
  String get analysisCornersTotal => 'Virages';

  @override
  String get analysisCornersLeftRight => 'Gauche / droite';

  @override
  String analysisCornersPerKm(String unit) {
    return 'Virages par $unit';
  }

  @override
  String get analysisLeaningShare => 'Temps en mouvement passé sur l\'angle';

  @override
  String get analysisLongestTurn => 'Plus long virage';

  @override
  String get analysisTrailBrake => 'Freinage brusque sur l\'angle';

  @override
  String get analysisSkillsTitle => 'Conduite (estimation)';

  @override
  String get skillBraking => 'Freinage';

  @override
  String get skillThrottle => 'Gaz';

  @override
  String get skillCornering => 'Équilibre';

  @override
  String get skillPace => 'Régularité';

  @override
  String get skillSpeed => 'Respect de la vitesse';

  @override
  String analysisPer100Title(String unit) {
    return 'Événements par 100 $unit';
  }

  @override
  String get analysisClimbTitle => 'Montées';

  @override
  String get analysisMaxGrade => 'Pente max';

  @override
  String get analysisClimbRate => 'Vitesse ascensionnelle';

  @override
  String get analysisJamCostTitle => 'Coût des bouchons (estimation)';

  @override
  String get analysisJamFuel => 'Carburant brûlé à l\'arrêt';

  @override
  String get analysisJamMoney => 'Coût';

  @override
  String get chartLeanBalance => 'Équilibre d\'angle gauche/droite';

  @override
  String get chartSpeedByHour => 'Vitesse selon l\'heure de départ';

  @override
  String insightFastestHour(String fast, String slow) {
    return 'Plus rapide en partant à $fast, plus lent à $slow';
  }

  @override
  String get chartHarshPer100Km => 'Gestes brusques par 100 km';

  @override
  String get sensorCheckAction => 'Vérifier les capteurs';

  @override
  String sensorCheckScore(int score) {
    return 'État des capteurs $score/100';
  }

  @override
  String get sensorCheckNoGps =>
      'Pas de signal GPS. Vérifie l\'accès à la position et va dehors.';

  @override
  String sensorCheckGps(int meters) {
    return 'GPS précis à $meters m';
  }

  @override
  String get sensorCheckImuOk => 'Capteur de mouvement OK';

  @override
  String get sensorCheckImuMissing => 'Aucune mesure du capteur de mouvement';

  @override
  String get sensorCheckBatteryOk =>
      'Les réglages de batterie autorisent l\'enregistrement en arrière-plan';

  @override
  String get sensorCheckBatteryLimited =>
      'L\'optimisation de la batterie peut couper l\'enregistrement en arrière-plan';

  @override
  String get exportKmlAction => 'KML (Google Earth)';

  @override
  String get exportPdfAction => 'Rapport PDF';

  @override
  String get rideReportTitle => 'Rapport de trajet ThrottleIQ';

  @override
  String get recordingPreciseLocationOff =>
      'La position exacte est désactivée. Active-la dans les Réglages pour enregistrer un trajet.';

  @override
  String get autoTrackingChannelName => 'Enregistrement des trajets';

  @override
  String get autoTrackingChannelDesc =>
      'Affichée quand ThrottleIQ enregistre un trajet ou en guette un.';

  @override
  String get autoTrackingWatchingNotification => 'En attente d\'un trajet';

  @override
  String get indriyoNoSignal => 'PAS DE SIGNAL CAMÉRA';

  @override
  String get indriyoMirrorOnly => 'RÉTRO SEULEMENT - AUCUNE ALERTE';

  @override
  String statsShareGetApp(String link) {
    return 'Obtenir ThrottleIQ : $link';
  }

  @override
  String groupRideRemoveRiderTitle(String name) {
    return 'Retirer $name de cette sortie ?';
  }

  @override
  String get groupRideRemoveRiderBody =>
      'Ce motard ne voit plus où est le groupe et ne peut pas revenir dans cette sortie avec le code.';

  @override
  String get groupRideEndForAllTitle =>
      'Terminer la sortie en groupe pour tout le monde ?';

  @override
  String get groupRideEndForAllBody =>
      'C\'est toi qui as lancé cette sortie : si tu la quittes, elle se termine pour tout le groupe et le code ne marche plus. L\'enregistrement de ton propre trajet continue.';

  @override
  String notifFollowedYou(String name) {
    return '$name te suit maintenant';
  }

  @override
  String notifInvitedToRide(String name) {
    return '$name t\'invite à rouler ensemble';
  }

  @override
  String notifJoinedYourRide(String name) {
    return '$name a rejoint ta sortie';
  }

  @override
  String get feedLiveBadge => 'EN DIRECT';

  @override
  String feedRidingCount(int count) {
    return '$count sur la route';
  }

  @override
  String get deleteReplyQuestion => 'Supprimer la réponse ?';

  @override
  String forumReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count réponses',
      one: '$count réponse',
    );
    return '$_temp0';
  }

  @override
  String get placeAdded => 'Lieu ajouté';

  @override
  String simpleHomeCallEmergency(String number) {
    return 'Appeler le $number (urgences)';
  }

  @override
  String simpleHomeLocationSmsStale(String minutes, String link) {
    return 'J\'ai besoin d\'aide. Ma dernière position connue, il y a $minutes min : $link';
  }

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get privacyPolicySubtitle =>
      'Ce qu\'on stocke, qui le voit et comment le supprimer';

  @override
  String get byContinuingYouAgree =>
      'En continuant, tu acceptes les règles de la communauté et la politique de confidentialité.';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String passwordResetSent(String email) {
    return 'Si $email correspond à un compte, un lien de réinitialisation du mot de passe est en route. Regarde ta boîte de réception et tes spams.';
  }

  @override
  String get deleteAccountExplain =>
      'Cette action est irréversible. On te demandera peut-être de te reconnecter.\n\nSupprimé maintenant : tes identifiants de connexion, tout ce qui est sur ce téléphone, et dans le cloud tes trajets et traces GPS, trajets partagés, motos, carnets d\'entretien et de pleins, itinéraires enregistrés, contacts d\'urgence, carte médicale, abonnements, notifications et liens en direct. Ton profil est masqué.\n\nPas supprimé maintenant : posts et réponses des forums, commentaires, avis, lieux, messages, sorties en groupe, photos envoyées, données d\'accident, badges, et tes données de profil et de nom d\'utilisateur. Tout cela, ainsi que ce qui n\'a pas pu être supprimé à l\'instant, est supprimé à la main dans les 30 jours si tu écris à hello@blankframe.tech depuis l\'adresse avec laquelle tu t\'es inscrit.';

  @override
  String bugReportSendTo(String email) {
    return 'Envoie le rapport à $email.';
  }

  @override
  String get timeAgoJustNow => 'à l\'instant';

  @override
  String timeAgoSeconds(String count) {
    return 'il y a $count s';
  }

  @override
  String timeAgoMinutes(String count) {
    return 'il y a $count min';
  }

  @override
  String timeAgoHours(String count) {
    return 'il y a $count h';
  }

  @override
  String timeAgoDays(String count) {
    return 'il y a $count j';
  }

  @override
  String get thisIsEbike => 'C\'est une moto électrique';

  @override
  String get checkHintFuel => 'ex. SP95, Shell V-Power, réservoir de 14 L';

  @override
  String get checkHintOilChange => 'ex. Motul 7100 10W-40 synthèse (1,2 L)';

  @override
  String get checkHintOilFilter => 'ex. K&N KN-204-1, origine 16097-0008';

  @override
  String get checkHintTire =>
      'ex. Avant : 110/70 R17 (DOT 2423), arrière : 140/70 R17 (DOT 3023)';

  @override
  String get checkHintChain =>
      'ex. DID 520 X-Ring (114 maillons), pâte à chaîne Motul';

  @override
  String get checkHintChainTension =>
      'ex. 25-30 mm de jeu sur béquille latérale';

  @override
  String get checkHintBrakeFluid => 'ex. Motul DOT 5.1 / liquide DOT 4';

  @override
  String get checkHintFrontPads => 'ex. Brembo fritté 07BB38SA';

  @override
  String get checkHintRearPads =>
      'ex. Plaquettes / mâchoires arrière Nissin d\'origine';

  @override
  String get checkHintSparkPlug => 'ex. NGK CPR8EA-9, écartement 0,8-0,9 mm';

  @override
  String get checkHintBattery => 'ex. Yuasa YTX9-BS 12V 8Ah AGM';

  @override
  String get checkHintCoolant => 'ex. Motul Motocool Expert prémélangé 50:50';

  @override
  String get checkHintAirFilter => 'ex. Filtre à air lavable BMC / K&N';

  @override
  String get checkHintOther =>
      'ex. Marque, caractéristiques, références, dates de fabrication, notes...';

  @override
  String get placeAddedOnRideMap =>
      'Radar ajouté. Il s\'affiche sur la carte du trajet.';

  @override
  String rideShareText(String link) {
    return 'Regarde ce trajet sur ThrottleIQ : $link';
  }

  @override
  String get rideCardScanHint => 'Scanne pour voir ce trajet';
}
