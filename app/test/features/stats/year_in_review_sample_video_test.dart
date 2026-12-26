// The sample Year in Review video (#262): a fixed year of rides, filmed by the
// real story pages. The fixture check always runs; the filming only runs when
// YIR_OUT names a folder, via
// `DOCS/Handoffs for Non Coding Agents/year_in_review/render.sh`, which then
// turns the frames into an MP4 with ffmpeg.
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/theme/app_theme.dart';
import 'package:throttleiq/core/theme/theme_style_provider.dart';
import 'package:throttleiq/features/ride/domain/entities/ride_entity.dart';
import 'package:throttleiq/features/stats/data/year_video_encoder.dart';
import 'package:throttleiq/features/stats/domain/year_in_review.dart';
import 'package:throttleiq/features/stats/presentation/widgets/year_story_video_page.dart';
import 'package:throttleiq/l10n/app_localizations.dart';

import '../../key_screens.dart';

/// 200 rides on 121 days in a row (15 Aug - 13 Dec 2026), 4,730 km.
/// Assumed speeds: 22 km/h average in Dhaka traffic, 55 km/h on the one
/// 290 km highway ride, which also holds the 132 km/h top speed.
List<RideEntity> sampleYearRides() {
  const cityKmPerH = 22.0, highwayKmPerH = 55.0;
  final first = DateTime(2026, 8, 15);
  final longestDay = DateTime(2026, 10, 16); // a Friday
  final starts = <DateTime>[];
  for (var d = 0; d < 121; d++) {
    final day = DateTime(first.year, first.month, first.day + d);
    // 79 days start with a morning ride (on one it is the long ride below):
    // 200 rides in all.
    if ((d * 7) % 121 < 79 && day != longestDay) {
      starts.add(day.add(const Duration(hours: 8)));
    }
    starts.add(day.add(Duration(hours: 20 + d % 3, minutes: 15)));
  }
  // City rides vary 14-36 km, scaled so they add up to 4,440 km.
  final base = [for (var i = 0; i < starts.length; i++) 14 + (i * 37) % 23];
  final scale = 4440000 / base.fold<int>(0, (a, b) => a + b);
  var left = 4440000.0;
  final rides = <RideEntity>[];
  for (var i = 0; i < starts.length; i++) {
    final m = i == starts.length - 1 ? left : (base[i] * scale).roundToDouble();
    left -= m;
    rides.add(RideEntity(
      id: 'r$i',
      userId: 'u',
      // RXS for 146 rides with the long one, the second bike for 54.
      bikeId: i < 145 ? 'rxs' : 'other',
      startTime: starts[i],
      distanceM: m,
      durationSeconds: (m / 1000 / cityKmPerH * 3600).round(),
      maxSpeedMs: (40 + (i * 13) % 50) / 3.6,
      status: RideStatus.completed,
    ));
  }
  rides.add(RideEntity(
    id: 'longest',
    userId: 'u',
    bikeId: 'rxs',
    startTime: longestDay.add(const Duration(hours: 5, minutes: 30)),
    distanceM: 290000,
    durationSeconds: (290 / highwayKmPerH * 3600).round(),
    maxSpeedMs: 132 / 3.6,
    status: RideStatus.completed,
  ));
  return rides;
}

final sampleNow = DateTime(2026, 12, 14);

/// Writes each frame as raw RGBA plus a manifest for ffmpeg.
class _FrameDumper implements YearVideoEncoder {
  _FrameDumper(this.dir);
  final Directory dir;
  final frames = <Map<String, Object>>[];
  List<Map<String, Object>> audio = const [];
  bool finished = false;

  @override
  Future<void> start(
      {required String path,
      required int width,
      required int height,
      required List<Map<String, Object>> audio}) async {
    expect((width, height), (1080, 1920));
    this.audio = audio;
  }

  @override
  Future<void> addFrame(Uint8List rgba, Duration duration) async {
    final name = 'frame_${frames.length.toString().padLeft(4, '0')}.rgba';
    File('${dir.path}/$name').writeAsBytesSync(rgba);
    frames.add({'file': name, 'ms': duration.inMilliseconds});
  }

  @override
  Future<void> finish() async {
    File('${dir.path}/manifest.json').writeAsStringSync(jsonEncode(
        {'width': 1080, 'height': 1920, 'frames': frames, 'audio': audio}));
    finished = true;
  }

  @override
  Future<void> cancel() async {}
}

void main() {
  final review = computeYearInReview(sampleYearRides(), 2026, now: sampleNow);
  final pages = storySlides(review, hasBikeName: true)
      .where((s) => s != StorySlide.video)
      .toList();

  test('the sample year has the #262 figures', () {
    expect(review.rideCount, 200);
    expect(review.distanceKm, closeTo(4730, 1e-6));
    expect(review.activeDays, 121);
    expect(review.longestStreakDays, 121);
    expect(review.longestRideKm, 290);
    expect(review.topSpeedKmh, closeTo(132, 1e-9));
    expect(review.favouriteBikeId, 'rxs');
    expect(review.favouriteBikeRides, 146);
    expect(review.busiestMonth, DateTime.october);
    expect((review.rideSeconds / 3600).round(), 207);
    final clock = review.riderClock!;
    expect(clock.$1, RiderClock.nightOwl);
    expect(clock.$2, 0.605); // 121 rides started 20:00-22:15
    expect(pages, [
      StorySlide.cover,
      StorySlide.distance,
      StorySlide.days,
      StorySlide.time,
      StorySlide.month,
      StorySlide.weekday,
      StorySlide.clock,
      StorySlide.longest,
      StorySlide.topSpeed,
      StorySlide.bike,
      StorySlide.summary,
    ]);
  });

  final out = Platform.environment['YIR_OUT'];
  testWidgets('films the sample year', skip: out == null, (tester) async {
    await loadKeyScreenFonts();
    final dir = Directory(out!)..createSync(recursive: true);
    // The music assets are copied here, next to the frames.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
            const MethodChannel('plugins.flutter.io/path_provider'),
            (_) async => dir.path);
    final encoder = _FrameDumper(dir);
    await tester.pumpWidget(MaterialApp(
      // The app's own theme: its body font is what the pages' text uses.
      theme: AppTheme.build(AppAppearance.defaultAppearance),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: FittedBox(
          child: YearStoryVideoPage(
            inBangladesh: true,
            review: review,
            bikeName: 'RXS',
            pages: pages,
            encoder: encoder,
            onBusy: (_) {},
          ),
        ),
      ),
    ));
    await tester.tap(find.byKey(const Key('year_video_create')));
    final clock = Stopwatch()..start();
    while (!encoder.finished && clock.elapsed < const Duration(minutes: 10)) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump();
    }
    expect(encoder.finished, isTrue);
  }, timeout: const Timeout(Duration(minutes: 12)));
}
