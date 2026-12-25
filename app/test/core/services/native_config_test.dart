// Native config that fails silently on a device if it drifts: nothing throws
// when a receiver is undeclared, a widget URL is unmarked, or a string is
// missing its translation.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/i18n/locale_provider.dart';
import 'package:throttleiq/core/services/home_widget_service.dart';

void main() {
  String read(String path) => File(path).readAsStringSync();

  test('manifest declares the scheduled-notification receivers', () {
    final manifest = read('android/app/src/main/AndroidManifest.xml');
    for (final name in [
      'ScheduledNotificationReceiver',
      'ScheduledNotificationBootReceiver',
    ]) {
      expect(manifest,
          contains('"com.dexterous.flutterlocalnotifications.$name"'));
    }
  });

  test('every iOS widget URL carries the marker home_widget looks for', () {
    final urls = RegExp(r'URL\(string: "(throttleiq://[^"]*)"\)')
        .allMatches(read('ios/ThrottleIQWidget/ThrottleIQWidget.swift'))
        .map((m) => Uri.parse(m.group(1)!))
        .toList();
    expect(urls, isNotEmpty);
    for (final url in urls) {
      expect(url.queryParameters, contains('homeWidget'), reason: '$url');
    }
    // The marker must not stop Dart from recognising the link.
    expect(
        HomeWidgetService.isStartRideUri(
            Uri.parse('throttleiq://startride?homeWidget')),
        isTrue);
  });

  test('every Android widget string is translated', () {
    Set<String> keys(String dir) => RegExp(r'<string name="(\w+)"')
        .allMatches(read('android/app/src/main/res/$dir/strings.xml'))
        .map((m) => m.group(1)!)
        .toSet();
    // Android's resource folder for Indonesian is the old code, `in`.
    for (final locale in appSupportedLocales.skip(1)) {
      final code = locale.languageCode;
      final l = code == 'id' ? 'in' : code;
      expect(keys('values').difference(keys('values-$l')), isEmpty, reason: l);
    }
  });
}
