import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/app_modules.dart';
import '../../../../core/services/module_goals.dart';
import '../../../../core/services/module_offers.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../widgets/module_goals_picker.dart';

/// Top-level `/goals` screen shown once to existing riders (and new riders who
/// skipped onboarding's bike step).
///
/// Leaving via the back button keeps the rider's current setup and still marks
/// the picker done so it never reappears and the offer timers start.
class GoalsPickerScreen extends ConsumerStatefulWidget {
  const GoalsPickerScreen({super.key});

  @override
  ConsumerState<GoalsPickerScreen> createState() => _GoalsPickerScreenState();
}

class _GoalsPickerScreenState extends ConsumerState<GoalsPickerScreen> {
  bool _busy = false;
  bool _saved = false;

  Future<void> _submit(ModuleGoals goals) async {
    setState(() => _busy = true);
    try {
      await saveModuleGoals(ref, goals);
      _saved = true;
      if (!mounted) return;
      if (context.canPop()) {
        context.pop();
      } else {
        context.go(ref.read(appModulesProvider).home);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.errorWithDetail(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _onPopInvoked(bool didPop, Object? _) {
    if (!didPop || _saved) return;
    _saved = true;
    unawaited(ModuleOffersStore.markGoalsDone(DateTime.now()));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: _onPopInvoked,
      child: Scaffold(
        backgroundColor: context.palette.background,
        appBar: AppBar(title: Text(context.l10n.goalsTitle)),
        body: SafeArea(
          child: SingleChildScrollView(
            child: ModuleGoalsPicker(
              busy: _busy,
              onSubmit: _submit,
            ),
          ),
        ),
      ),
    );
  }
}
