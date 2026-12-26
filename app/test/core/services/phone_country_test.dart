import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/phone_country.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  void phone({String? network, String? zone}) {
    messenger.setMockMethodCallHandler(const MethodChannel('throttleiq/phone'),
        (_) async => network ?? (throw MissingPluginException()));
    messenger.setMockMethodCallHandler(const MethodChannel('flutter_timezone'),
        (_) async => zone ?? (throw PlatformException(code: 'none')));
  }

  test('the mobile network wins over the time zone', () async {
    phone(network: 'in', zone: 'Asia/Dhaka');
    expect(await phoneCountry(), 'IN');
  });

  test('no network country: the time zone, old names too', () async {
    phone(network: '', zone: 'Asia/Dhaka');
    expect(await phoneCountry(), 'BD');
    phone(zone: 'Asia/Calcutta');
    expect(await phoneCountry(), 'IN');
    phone(zone: 'America/Chicago');
    expect(await phoneCountry(), 'US');
  });

  test('neither known: null, not a guess', () async {
    phone();
    expect(await phoneCountry(), isNull);
    phone(zone: 'UTC');
    expect(await phoneCountry(), isNull);
  });
}
