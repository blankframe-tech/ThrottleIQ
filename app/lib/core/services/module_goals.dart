import 'app_modules.dart';

/// What the rider ticked in the goal picker. Maintenance and family sharing
/// are always included and have no field.
class ModuleGoals {
  const ModuleGoals({
    required this.tracking,
    required this.connect,
    required this.help,
    required this.local,
  });

  /// Auto ride tracking, ride stats and ride advice (`rideTracking`).
  final bool tracking;

  /// Riders, feed, chat and group rides (`CommunityMode.full`). Implies [help].
  final bool connect;

  /// Forums for bike problems (`CommunityMode.forumsOnly` when not [connect]).
  final bool help;

  /// Local garage and pump ratings (`places`).
  final bool local;

  /// Prefill from the rider's current setup. Defaults are all-on, so a new
  /// rider sees everything ticked.
  factory ModuleGoals.from(AppModules m) => ModuleGoals(
        tracking: m.rideTracking,
        connect: m.community == CommunityMode.full,
        help: m.community != CommunityMode.off,
        local: m.places,
      );

  /// Applies the goals to [current], keeping `simple` as it is.
  AppModules applyTo(AppModules current) => current.copyWith(
        rideTracking: tracking,
        places: local,
        community: connect
            ? CommunityMode.full
            : help
                ? CommunityMode.forumsOnly
                : CommunityMode.off,
      );

  ModuleGoals copyWith({
    bool? tracking,
    bool? connect,
    bool? help,
    bool? local,
  }) =>
      ModuleGoals(
        tracking: tracking ?? this.tracking,
        connect: connect ?? this.connect,
        help: help ?? this.help,
        local: local ?? this.local,
      );

  bool get noneTicked => !tracking && !connect && !help && !local;
}
