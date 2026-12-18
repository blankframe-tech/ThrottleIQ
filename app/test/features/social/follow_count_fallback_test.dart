import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/features/social/data/repositories/follow_repository.dart';

/// #287: a failed or stalled `count()` used to leave the profile's
/// followers/following as "—".
void main() {
  test('uses the aggregate when it answers, including 0', () async {
    expect(await countWithFallback(() async => 7, () async => -1), 7);
    expect(await countWithFallback(() async => 0, () async => -1), 0);
  });

  test('falls back to the plain read when count() throws', () async {
    expect(
      await countWithFallback(
        () async => throw StateError('unavailable'),
        () async => 4,
      ),
      4,
    );
  });

  test('falls back when count() never answers', () async {
    expect(
      await countWithFallback(
        () => Completer<int>().future,
        () async => 2,
        timeout: const Duration(milliseconds: 10),
      ),
      2,
    );
  });

  test('a failing fallback still surfaces as an error', () {
    expect(
      countWithFallback(
        () async => throw StateError('a'),
        () async => throw StateError('b'),
      ),
      throwsStateError,
    );
  });
}
