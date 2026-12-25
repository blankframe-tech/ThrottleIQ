// ignore_for_file: experimental_member_use

import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:throttleiq/core/services/loudspeaker_boost.dart';

AudioDevice _out(AudioDeviceType type) => AudioDevice(
    id: type.name, name: type.name, isInput: false, isOutput: true, type: type);

final _phone = {
  _out(AudioDeviceType.builtInEarpiece),
  _out(AudioDeviceType.builtInSpeaker),
};
final _headset = {..._phone, _out(AudioDeviceType.bluetoothA2dp)};

class _Volume extends MediaVolume {
  int level = 5;
  bool broken = false;

  @override
  Future<int> current() async => broken ? throw StateError('no') : level;
  void Function()? onMax, onSet;

  @override
  Future<int> max() async {
    onMax?.call();
    return 15;
  }

  @override
  Future<void> set(int value) async {
    level = value;
    final then = onSet;
    onSet = null;
    then?.call();
  }
}

void main() {
  late StreamController<void> changes;
  late Set<AudioDevice> now;
  late _Volume volume;
  late int drops;
  late LoudspeakerBoost boost;

  setUp(() {
    changes = StreamController.broadcast(sync: true);
    now = _phone;
    volume = _Volume();
    drops = 0;
    boost = LoudspeakerBoost(
      devices: () async => now,
      changes: () => changes.stream,
      dropGain: () async => drops++,
      volume: volume,
    );
  });

  Future<void> route(Set<AudioDevice> to) async {
    now = to;
    changes.add(null);
    await pumpEventQueue();
  }

  test('only the bare phone counts as loudspeaker', () {
    expect(playsOnLoudspeaker(_phone), isTrue);
    expect(playsOnLoudspeaker({}), isFalse);
    for (final type in [
      AudioDeviceType.bluetoothA2dp,
      AudioDeviceType.bluetoothSco,
      AudioDeviceType.bluetoothLe,
      AudioDeviceType.wiredHeadphones,
      AudioDeviceType.usbAudio,
      AudioDeviceType.hearingAid,
      AudioDeviceType.unknown,
    ]) {
      expect(playsOnLoudspeaker({..._phone, _out(type)}), isFalse,
          reason: type.name);
    }
  });

  test('loudspeaker: full volume for the clip, then back', () async {
    expect(await boost.start(), isTrue);
    expect(volume.level, 15);
    await boost.stop();
    expect(volume.level, 5);
    expect(drops, 0);
    expect(changes.hasListener, isFalse);
  });

  test('headset: nothing is touched', () async {
    now = _headset;
    expect(await boost.start(), isFalse);
    await boost.stop();
    expect(volume.level, 5);
    expect(drops, 0);
  });

  test('headset joins mid-clip: gain off, speaker volume restored later',
      () async {
    await boost.start();
    await route(_headset);
    expect(drops, 1);
    volume.level = 7; // the headset has its own level
    await boost.stop();
    expect(volume.level, 7);
    volume.level = 15; // back on the speaker, still turned up
    await route(_phone);
    expect(volume.level, 5);
  });

  test('a clip on the headset does not lose the saved speaker volume',
      () async {
    await boost.start();
    await route(_headset);
    await boost.stop();
    expect(await boost.start(), isFalse);
    await boost.stop();
    await route(_phone);
    expect(volume.level, 5);
  });

  test('headset joins between two clips: the second is not boosted', () async {
    await boost.start();
    await boost.stop();
    now = _headset;
    expect(await boost.start(), isFalse);
    await boost.stop();
    expect(drops, 0);
    expect(volume.level, 5);
  });

  test('headset joins just before the volume is raised: left alone', () async {
    volume.onMax = () => now = _headset;
    expect(await boost.start(), isFalse);
    expect(volume.level, 5);
    expect(drops, 1);
  });

  test('headset joins as the volume is raised: put straight back', () async {
    volume.onSet = () => now = _headset;
    expect(await boost.start(), isFalse);
    expect(volume.level, 5);
    expect(drops, 1);
  });

  test('original clip played instead: nothing to undo', () async {
    await boost.start();
    boost.clipIsPlain();
    await route(_headset);
    expect(drops, 0);
  });

  test('the rider turning it down mid-clip wins', () async {
    await boost.start();
    volume.level = 3;
    await boost.stop();
    expect(volume.level, 3);
  });

  test('a phone that refuses still plays the clip', () async {
    volume.broken = true;
    expect(await boost.start(), isTrue);
    await boost.stop();
  });

  test('louder clip url', () {
    expect(
      louderClipUrl(
          'https://res.cloudinary.com/x/video/upload/v1/voiceNotes/u/g/a.mp4'),
      'https://res.cloudinary.com/x/video/upload/e_volume:200/v1/voiceNotes/u/g/a.m4a',
    );
  });
}
