import 'package:firebase_auth/firebase_auth.dart' show FirebaseAuthException;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/services/app_check_gate.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/services/module_goals.dart';
import '../../../../core/services/phone_country.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/constants/bike_catalog.dart';
import '../../../../shared/widgets/brand_model_field.dart';
import '../../../profile/data/repositories/profile_repository.dart';
import '../../../profile/domain/rider_names.dart';
import '../../../profile/presentation/screens/edit_profile_screen.dart';
import '../../../profile/presentation/widgets/module_goals_picker.dart';
import '../providers/auth_provider.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import 'onboarding_manifest.dart';
import 'onboarding_tour_provider.dart';
import '../widgets/onboarding_slide_page.dart';
import '../widgets/tour_floating_banner.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../../core/utils/parse_localized_number.dart';

/// Multi-step onboarding flow for new ThrottleIQ users.
///
/// ## Step structure
///
///   Step 0   — Name + @username (functional: persisted to Firebase Auth)
///   Step 1   — Add first bike (functional: persisted to SQLite + Firestore)
///   Step 2   — Choose goals (persisted to device-local [AppModules])
///   Steps 3+ — Feature-tour slides (informational, from [onboardingSlides])
///
/// ## Auto-updating
/// The tour slides are driven by [kOnboardingManifestVersion] and
/// [onboardingSlides] in `onboarding_manifest.dart`. A version bump only
/// re-stamps the completion key: riders who finished an older tour see the new
/// slides by replaying it from Settings.
///
/// ## Router contract
/// The router redirects any authenticated user with `displayName == null`
/// to `/auth/onboarding` (covering Steps 0–1). After Step 1 the display name
/// is set, so the redirect no longer fires; the screen self-manages Steps 2+
/// and calls [markOnboardingTourComplete] when the tour ends.
class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({
    super.key,
    this.demoMode = false,
    this.initialSlide = 0,
    @visibleForTesting this.initialStep,
  });

  final bool demoMode;
  final int initialSlide;

  /// Overrides the starting step in widget tests (e.g. jumping to step 2).
  final int? initialStep;

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  // ─── Functional step controllers ───────────────────────────────────────────
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _usernameCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _yearCtrl = TextEditingController();
  final _ccCtrl = TextEditingController();
  bool _loading = false;
  String? _usernameError;

  /// The rider typed their own handle: stop following the name.
  bool _usernameEdited = false;

  /// 0 = name/username form, 1 = add-bike form, 2 = goals picker,
  /// 3+ = tour slide (index 3 → slide 0).
  int _step = 0;

  // ─── Tour PageView ──────────────────────────────────────────────────────────
  late final PageController _pageCtrl;

  /// Current tour slide index (0-based within [onboardingSlides]).
  int _tourSlide = 0;

  /// Slides in this rider's tour: fewer than [kOnboardingSlideCount] when
  /// they turned modules off in Settings → Your ThrottleIQ. Set by [_buildTour].
  int _slideCount = kOnboardingSlideCount;

  @override
  void initState() {
    super.initState();
    _step = widget.initialStep ?? (widget.demoMode ? 3 : 0);
    _tourSlide = widget.initialSlide.clamp(0, kOnboardingSlideCount - 1);
    _pageCtrl = PageController(initialPage: _tourSlide);
    final user = ref.read(currentUserProvider);
    if (user != null) {
      // Google and Apple sign-in already know the name.
      _nameCtrl.text = user.displayName ?? '';
      _usernameCtrl.text = defaultUsername(user.displayName);
    }
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    _nameCtrl.dispose();
    _usernameCtrl.dispose();
    _brandCtrl.dispose();
    _modelCtrl.dispose();
    _yearCtrl.dispose();
    _ccCtrl.dispose();
    super.dispose();
  }

  // ─── Functional step logic ──────────────────────────────────────────────────

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _usernameError = null;
    });

    try {
      if (_step == 0) {
        // Step 0: claim @handle + set display name
        final notifier = ref.read(authNotifierProvider.notifier);
        try {
          final username = _usernameCtrl.text.trim();
          if (_usernameEdited) {
            await notifier.claimUsername(username);
          } else {
            // Shown on Back, and claimed again as is.
            _usernameCtrl.text =
                await notifier.claimSuggestedUsername(username) ?? username;
            _usernameEdited = true;
          }
        } on UsernameTakenException {
          setState(() {
            _loading = false;
            _usernameError = context.l10n.thatUsernameTakenTry;
          });
          return;
        } on InvalidUsernameException {
          setState(() {
            _loading = false;
            _usernameError = context.l10n.usernameRuleError;
          });
          return;
        }
        await notifier.updateDisplayName(_nameCtrl.text.trim());
        setState(() {
          _step = 1;
          _loading = false;
        });
      } else if (_step == 1) {
        // Step 1: add first bike → then pick goals before the tour
        await ref.read(garageProvider.notifier).addBike(
              brand: _brandCtrl.text.trim(),
              model: _modelCtrl.text.trim(),
              year: parseLocalizedInt(_yearCtrl.text,
                  min: 1900, max: DateTime.now().year + 1),
              cc: parseLocalizedInt(_ccCtrl.text, min: 1, max: 3000),
            );
        if (mounted) {
          setState(() {
            _step = 2; // enter goals picker
          });
        }
      }
    } catch (e) {
      if (mounted) {
        _showError(e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showError(Object e) {
    final l10n = context.l10n;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(e is FirebaseAuthException
            ? mapFirebaseAuthError(e, l10n)
            : mapFirestoreError(e, l10n))));
  }

  void _previous() => setState(() => _step = 0);

  Future<void> _submitGoals(ModuleGoals goals) async {
    setState(() => _loading = true);
    try {
      await saveModuleGoals(ref, goals);
      if (mounted) {
        setState(() {
          _step = 3;
          _tourSlide = 0;
        });
      }
    } catch (e) {
      if (mounted) {
        _showError(e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  // ─── Tour navigation ────────────────────────────────────────────────────────

  Duration get _pageDuration =>
      (MediaQuery.maybeDisableAnimationsOf(context) ?? false)
          ? const Duration(milliseconds: 1)
          : const Duration(milliseconds: 380);

  Future<void> _skipTour() async {
    if (!widget.demoMode) {
      await markOnboardingTourComplete();
    }
    if (!mounted) return;
    ref.read(activeTourGuideProvider.notifier).state = null;
    if (_endSideloadDemo()) return;
    if (widget.demoMode && Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else if (widget.demoMode) {
      context.go('/home/record');
    } else {
      context.go('/home/record');
    }
  }

  /// Ends a tour opened from the sideload screen, which then shows again.
  bool _endSideloadDemo() {
    if (!ref.read(sideloadDemoProvider)) return false;
    ref.read(sideloadDemoProvider.notifier).state = false;
    return true;
  }

  void _goToSlide(int index) {
    if (!_pageCtrl.hasClients) return;
    _pageCtrl.animateToPage(
      index.clamp(0, _slideCount - 1),
      duration: _pageDuration,
      curve: Curves.easeOutCubic,
    );
  }

  void _backTour() {
    if (_tourSlide > 0) _goToSlide(_tourSlide - 1);
  }

  Future<void> _advanceTour() async {
    if (_tourSlide < _slideCount - 1) {
      _goToSlide(_tourSlide + 1);
    } else {
      // Last slide — finish tour
      await _finishTour(navigateTo: '/home/record');
    }
  }

  /// "Show me" CTA: opens the target route so the rider can inspect it live,
  /// but DOES NOT mark the tour complete. Sets [activeTourGuideProvider] so a
  /// [TourFloatingBanner] on the destination offers "Back to tour" / "Next";
  /// the banner pops back here with [kTourResultNext] for "Next".
  Future<void> _showMeFor(OnboardingSlide slide, int slideIndex) async {
    final route = slide.showMeRoute;
    if (route == null) return;

    ref.read(activeTourGuideProvider.notifier).state = TourGuideState(
      currentSlideIndex: slideIndex,
      totalSlides: _slideCount,
      featureKey: slide.featureKey,
      title: slide.title,
      showMeRoute: route,
    );

    // The replayed tour sits on top of the tab shell; pushing a tab route
    // would build a second shell with the same keys. The banner brings the
    // rider back.
    if (widget.demoMode && route.startsWith('/home/')) {
      context.go(route);
      return;
    }

    final result = await context.push<Object?>(route);

    if (!mounted) return;
    ref.read(activeTourGuideProvider.notifier).state = null;
    if (_pageCtrl.hasClients && _pageCtrl.page?.round() != _tourSlide) {
      _pageCtrl.jumpToPage(_tourSlide);
    }
    if (result == kTourResultNext) await _advanceTour();
  }

  Future<void> _finishTour({required String navigateTo}) async {
    if (!widget.demoMode) {
      await markOnboardingTourComplete();
    }
    if (!mounted) return;
    ref.read(activeTourGuideProvider.notifier).state = null;
    if (_endSideloadDemo()) return;

    if (widget.demoMode) {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      } else {
        context.go('/home/record');
      }
      return;
    }

    // First run ends on the Profile step: prompt for a bio once the rider
    // lands on the home screen.
    final router = GoRouter.of(context);
    router.go(navigateTo);

    // Small delay so the destination screen finishes mounting before the
    // bottom sheet opens on top of it.
    await Future.delayed(const Duration(milliseconds: 400));
    // This screen is gone by now: open the sheet from the root navigator.
    final rootContext = router.routerDelegate.navigatorKey.currentContext;
    if (rootContext == null || !rootContext.mounted) return;
    EditProfileScreen.showBioPromptSheet(rootContext);
  }

  // ─── Build ──────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Tour phase: drive the PageView.
    if (_step >= 3) {
      return _buildTour();
    }

    // Goals phase: pick which parts of ThrottleIQ to keep on.
    if (_step == 2) {
      return Scaffold(
        backgroundColor: context.palette.background,
        body: SafeArea(
          child: SingleChildScrollView(
            child: ModuleGoalsPicker(
              header: const _SetupProgressBar(currentStep: 2),
              busy: _loading,
              onSubmit: _submitGoals,
            ),
          ),
        ),
      );
    }

    // Functional phase: name or bike form.
    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 32),

                // ── Progress indicator (step 0 / step 1) ──────────────────
                _SetupProgressBar(currentStep: _step),

                const SizedBox(height: 32),

                // ── Icon ─────────────────────────────────────────────────
                Icon(
                  _step == 0 ? Icons.person_outline : Icons.two_wheeler,
                  size: 64,
                  color: context.palette.primary,
                ),
                const SizedBox(height: 20),

                // ── Heading ───────────────────────────────────────────────
                Text(
                  _step == 0
                      ? context.l10n.whatShouldWeCall
                      : context.l10n.addFirstBike,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                    color: context.palette.textPrimary,
                    letterSpacing: -0.4,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _step == 0
                      ? context.l10n.nameHandleSoCommunity
                      : context.l10n.throttleiqTracksRidesMaintenance,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 14,
                      color: context.palette.textSecondary,
                      height: 1.4),
                ),
                const SizedBox(height: 32),

                // ── Form fields ───────────────────────────────────────────
                if (_step == 0) ..._nameFields() else ..._bikeFields(),

                const SizedBox(height: 32),

                // ── Primary CTA ───────────────────────────────────────────
                ElevatedButton(
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          // The button is disabled while loading, so the
                          // spinner sits on the disabled fill, not on primary.
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: context.palette.primary),
                        )
                      : Text(_step == 0
                          ? context.l10n.continueAction
                          : context.l10n.addBikeTakeTour),
                ),

                const SizedBox(height: 12),

                if (_step > 0)
                  TextButton(
                    onPressed: _loading ? null : _previous,
                    child: Text(context.l10n.backArrow,
                        style: TextStyle(color: context.palette.textTertiary)),
                  ),

                // Skip links
                if (_step == 1)
                  TextButton(
                    onPressed: () async {
                      // Skip bike + entire tour
                      await markOnboardingTourComplete();
                      if (!context.mounted) return;
                      context.go('/home/record');
                    },
                    child: Text(context.l10n.skipNow,
                        style: TextStyle(color: context.palette.textTertiary)),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ─── Form field helpers ─────────────────────────────────────────────────────

  List<Widget> _nameFields() => [
        TextFormField(
          controller: _nameCtrl,
          style: TextStyle(color: context.palette.textPrimary),
          textInputAction: TextInputAction.next,
          onChanged: (name) {
            if (!_usernameEdited) _usernameCtrl.text = defaultUsername(name);
          },
          decoration: InputDecoration(
            labelText: context.l10n.fullName,
            hintText: context.l10n.eGRahimHossain,
          ),
          validator: (v) =>
              v == null || v.trim().isEmpty ? context.l10n.nameRequired : null,
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: _usernameCtrl,
          onChanged: (_) => _usernameEdited = true,
          style: TextStyle(color: context.palette.textPrimary),
          decoration: InputDecoration(
            labelText: context.l10n.username,
            prefixText: '@',
            hintText: 'yourhandle',
            errorText: _usernameError,
            helperText: context.l10n.lettersNumbersUnderscore3,
          ),
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (v) {
            final value = v?.trim() ?? '';
            if (!RegExp(r'^[a-zA-Z0-9_]{3,20}$').hasMatch(value)) {
              return context.l10n.n320CharactersLetters;
            }
            return null;
          },
        ),
      ];

  /// Year and cc are optional, but a value [_submit] can't store must say so.
  String? _numberError(String? v, {required int min, required int max}) =>
      v == null ||
              v.trim().isEmpty ||
              parseLocalizedInt(v, min: min, max: max) != null
          ? null
          : context.l10n.invalidNumber;

  List<Widget> _bikeFields() {
    final country = ref.watch(phoneCountryProvider).valueOrNull;
    return [
      BrandModelAutocompleteField(
        controller: _brandCtrl,
        labelText: context.l10n.brand,
        hintText: brandExamplesHintForCountry(country),
        optionsBuilder: (_) => bikeCatalogBrandsForCountry(country),
      ),
      const SizedBox(height: 12),
      BrandModelAutocompleteField(
        controller: _modelCtrl,
        labelText: context.l10n.model,
        hintText: modelExamplesHintForCountry(country),
        optionsBuilder: (_) =>
            modelsForBrand(_brandCtrl.text, countryCode: country),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: TextFormField(
              controller: _yearCtrl,
              keyboardType: TextInputType.number,
              style: TextStyle(color: context.palette.textPrimary),
              decoration: InputDecoration(
                  labelText: context.l10n.year, hintText: '2023'),
              validator: (v) =>
                  _numberError(v, min: 1900, max: DateTime.now().year + 1),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextFormField(
              controller: _ccCtrl,
              keyboardType: TextInputType.number,
              style: TextStyle(color: context.palette.textPrimary),
              decoration: InputDecoration(
                  labelText: context.l10n.engineCc, hintText: '150'),
              validator: (v) => _numberError(v, min: 1, max: 3000),
            ),
          ),
        ],
      ),
    ];
  }

  // ─── Tour builder ───────────────────────────────────────────────────────────

  Widget _buildTour() {
    final slides = onboardingSlides(
      context.l10n,
      modules: ref.watch(appModulesProvider),
    );
    // A module turned off on a "Show me" trip to Settings shrinks the list
    // under the current page.
    _slideCount = slides.length;
    _tourSlide = _tourSlide.clamp(0, _slideCount - 1);
    final slide = slides[_tourSlide];
    final accent = tourAccent(context.palette);

    return Scaffold(
      backgroundColor: context.palette.background,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 8, 8),
              child: TourProgressHeader(
                current: _tourSlide,
                total: _slideCount,
                accent: accent,
                demoMode: widget.demoMode,
                onSkip: _skipTour,
              ),
            ),
            Expanded(
              child: PageView.builder(
                key: const ValueKey('tour-pages'),
                controller: _pageCtrl,
                onPageChanged: (i) => setState(() => _tourSlide = i),
                itemCount: _slideCount,
                itemBuilder: (context, i) => OnboardingSlidePage(
                  key: ValueKey(slides[i].featureKey),
                  slide: slides[i],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: TourControls(
                isFirst: _tourSlide == 0,
                isLast: _tourSlide == _slideCount - 1,
                onBack: _backTour,
                onNext: _advanceTour,
                // A sideload-blocked rider can't load the live screens.
                onShowMe:
                    slide.showMeRoute == null || ref.watch(sideloadDemoProvider)
                        ? null
                        : () => _showMeFor(slide, _tourSlide),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Step progress bar widget ─────────────────────────────────────────────────

class _SetupProgressBar extends StatelessWidget {
  const _SetupProgressBar({required this.currentStep});
  final int currentStep;

  @override
  Widget build(BuildContext context) {
    final steps = [
      context.l10n.yourInfo,
      context.l10n.yourBike,
      context.l10n.goalsTitle,
      context.l10n.featureTour,
    ];
    return Row(
      children: List.generate(steps.length, (i) {
        final isDone = i < currentStep;
        final isActive = i == currentStep;
        return Expanded(
          child: Row(
            children: [
              // Connector line (not before first)
              if (i > 0)
                Expanded(
                  child: Container(
                    height: 2,
                    color: isDone || isActive
                        ? context.palette.primary
                        : context.palette.border,
                  ),
                ),
              // Dot
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDone
                      ? context.palette.primary
                      : isActive
                          ? context.palette.primary.withValues(alpha: 0.15)
                          : context.palette.surface,
                  border: Border.all(
                    color: isActive || isDone
                        ? context.palette.primary
                        : context.palette.border,
                    width: 2,
                  ),
                ),
                child: isDone
                    ? Icon(Icons.check,
                        size: 14,
                        color:
                            AppTheme.primaryButtonForeground(context.palette))
                    : Center(
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isActive
                                ? context.palette.primary
                                : context.palette.textTertiary,
                          ),
                        ),
                      ),
              ),
              // After last dot: trailing line to balance layout
              if (i < steps.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: i < currentStep
                        ? context.palette.primary
                        : context.palette.border,
                  ),
                ),
            ],
          ),
        );
      }),
    );
  }
}
