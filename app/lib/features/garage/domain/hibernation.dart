/// Bike hibernation (#304): a bike put away for a while (an engine rebuild, a
/// season off) keeps everything but stops nagging. Time-based service
/// intervals don't run while it sleeps, so it wakes up where it left off
/// instead of with every dated check overdue.
library;

import 'dart:convert';

import '../../../core/utils/error_reporter.dart';

/// One stretch of time a bike spent hibernated.
typedef Nap = ({DateTime from, DateTime to});

/// The finished naps stored in `bikes.hibernation_periods`. Bad or missing
/// data reads as no naps: worst case a check is dated as if never paused.
List<Nap> decodeNaps(String? raw) {
  if (raw == null || raw.isEmpty) return const [];
  try {
    return [
      for (final e in jsonDecode(raw) as List)
        if (DateTime.tryParse('${e[0]}') case final from?)
          if (DateTime.tryParse('${e[1]}') case final to?) (from: from, to: to),
    ];
  } catch (e, st) {
    reportSilently(e, st, where: 'hibernation.decodeNaps');
    return const [];
  }
}

String encodeNaps(List<Nap> naps) => jsonEncode([
      for (final n in naps) [n.from.toIso8601String(), n.to.toIso8601String()],
    ]);

/// Whole days of [naps] that fall after [anchor] (the last service or
/// baseline). A time-based check's due date moves forward by this much: the
/// clock only counts days the bike was awake. Naps before the anchor don't
/// count, a nap the anchor falls inside counts from the anchor.
int pausedDaysSince(DateTime anchor, List<Nap> naps) {
  var paused = Duration.zero;
  for (final n in naps) {
    final from = n.from.isAfter(anchor) ? n.from : anchor;
    if (n.to.isAfter(from)) paused += n.to.difference(from);
  }
  return (paused.inHours / 24).round();
}
