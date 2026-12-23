import 'package:flutter_test/flutter_test.dart';
import 'package:latlong2/latlong.dart';
import 'package:throttleiq/features/social/data/models/ride_share_model.dart';

void main() {
  group('RideShareModel', () {
    final polyline = [
      const LatLng(40.7128, -74.0060),
      const LatLng(40.7200, -74.0100),
      const LatLng(40.7300, -74.0150),
    ];

    final model = RideShareModel(
      id: 'ride1',
      userId: 'user1',
      userName: 'John Doe',
      userPhotoUrl: 'http://example.com/photo.jpg',
      bikeId: 'bike1',
      bikeName: 'My Harley',
      bikeType: 'Cruiser',
      rideDate: DateTime(2024, 1, 15),
      distanceKm: 50.0,
      durationSeconds: 3600,
      maxSpeedKmh: 100.0,
      polyline: polyline,
      createdAt: DateTime(2024, 1, 15, 12, 0),
    );

    test('converts to Firestore format', () {
      final firestoreData = model.toFirestore();

      expect(firestoreData['id'], 'ride1');
      expect(firestoreData['userId'], 'user1');
      expect(firestoreData['distanceKm'], 50.0);
      expect(firestoreData['polyline'],
          isA<List>()); // ignore: strict_raw_type // TODO(audit-101): fix strict mode typing
      expect(firestoreData['polyline'].length, 3);
    });

    test('polyline serialization format', () {
      final firestoreData = model.toFirestore();
      final polylineData = firestoreData['polyline'] as List;

      expect(polylineData[0], {'lat': 40.7128, 'lng': -74.0060});
    });

    test('converts from Firestore format', () {
      final firestoreData = {
        'id': 'ride1',
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': 'http://example.com/photo.jpg',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime(2024, 1, 15),
        'distanceKm': 50.0,
        'durationSeconds': 3600,
        'maxSpeedKmh': 100.0,
        'polyline': [
          {'lat': 40.7128, 'lng': -74.0060},
          {'lat': 40.7200, 'lng': -74.0100},
          {'lat': 40.7300, 'lng': -74.0150},
        ],
        'mapSnapshotUrl': null,
        'upvotes': 5,
        'comments': 2,
        'createdAt': DateTime(2024, 1, 15, 12, 0),
        'audience': 'public',
        'allowedUserIds': [],
        'routeId': null,
      };

      final restored = RideShareModel.fromFirestore(firestoreData, 'ride1');

      expect(restored.id, 'ride1');
      expect(restored.userId, 'user1');
      expect(restored.distanceKm, 50.0);
      expect(restored.polyline.length, 3);
      expect(restored.upvotes, 5);
    });

    test('converts to entity', () {
      final entity = model.toEntity();

      expect(entity.id, model.id);
      expect(entity.userId, model.userId);
      expect(entity.distanceKm, model.distanceKm);
      expect(entity.polyline, model.polyline);
    });

    test('handles followers-only rides with allowed users', () {
      final followersModel = RideShareModel(
        id: 'ride2',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: 'http://example.com/photo.jpg',
        bikeId: 'bike1',
        bikeName: 'My Harley',
        bikeType: 'Cruiser',
        rideDate: DateTime.now(),
        distanceKm: 30.0,
        durationSeconds: 1800,
        maxSpeedKmh: 80.0,
        polyline: polyline,
        createdAt: DateTime.now(),
        audience: 'followers',
        allowedUserIds: ['user2', 'user3'],
      );

      final firestoreData = followersModel.toFirestore();
      expect(firestoreData['audience'], 'followers');
      expect(firestoreData['allowedUserIds'], ['user2', 'user3']);
    });

    test('handles route reference', () {
      final routedModel = RideShareModel(
        id: 'ride3',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: 'http://example.com/photo.jpg',
        bikeId: 'bike1',
        bikeName: 'My Harley',
        bikeType: 'Cruiser',
        rideDate: DateTime.now(),
        distanceKm: 25.0,
        durationSeconds: 1200,
        maxSpeedKmh: 75.0,
        polyline: polyline,
        createdAt: DateTime.now(),
        routeId: 'route123',
      );

      final firestoreData = routedModel.toFirestore();
      expect(firestoreData['routeId'], 'route123');

      final restored = RideShareModel.fromFirestore(firestoreData, 'ride3');
      expect(restored.routeId, 'route123');
    });

    test('round-trips a caption through Firestore', () {
      final captioned = RideShareModel(
        id: 'ride4',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: 'http://example.com/photo.jpg',
        bikeId: 'bike1',
        bikeName: 'My Harley',
        bikeType: 'Cruiser',
        rideDate: DateTime(2024, 1, 15),
        distanceKm: 50.0,
        durationSeconds: 3600,
        maxSpeedKmh: 100.0,
        polyline: polyline,
        createdAt: DateTime(2024, 1, 15, 12, 0),
        caption: 'Coast road at sunrise',
      );

      final firestoreData = captioned.toFirestore();
      expect(firestoreData['caption'], 'Coast road at sunrise');

      final restored = RideShareModel.fromFirestore(firestoreData, 'ride4');
      expect(restored.caption, 'Coast road at sunrise');
      expect(restored.toEntity().caption, 'Coast road at sunrise');
    });

    test('writes a null caption when there is none', () {
      expect(model.toFirestore()['caption'], isNull);
      expect(model.toEntity().caption, isNull);
    });

    test('round-trips riding-score event counts through Firestore', () {
      final scored = RideShareModel(
        id: 'ride8',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: 'http://example.com/photo.jpg',
        bikeId: 'bike1',
        bikeName: 'My Harley',
        bikeType: 'Cruiser',
        rideDate: DateTime(2024, 1, 15),
        distanceKm: 50.0,
        durationSeconds: 3600,
        maxSpeedKmh: 100.0,
        polyline: polyline,
        createdAt: DateTime(2024, 1, 15, 12, 0),
        hardBrakeCount: 2,
        rapidAccelCount: 1,
        highJerkCount: 4,
      );

      final firestoreData = scored.toFirestore();
      expect(firestoreData['hardBrakeCount'], 2);
      expect(firestoreData['rapidAccelCount'], 1);
      expect(firestoreData['highJerkCount'], 4);

      final restored = RideShareModel.fromFirestore(firestoreData, 'ride8');
      expect(restored.hardBrakeCount, 2);
      expect(restored.rapidAccelCount, 1);
      expect(restored.highJerkCount, 4);
      // 17 points over 50 km is 3.4 per 10 km.
      expect(restored.toEntity().ridingScore, 97);
    });

    test('a ride shared before riding-score sharing has no score', () {
      final restored =
          RideShareModel.fromFirestore(model.toFirestore(), 'ride1');
      expect(restored.hardBrakeCount, isNull);
      expect(restored.toEntity().ridingScore, isNull);
    });

    test('tolerates docs shared before captions existed', () {
      final legacyData = {
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': 'http://example.com/photo.jpg',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime(2024, 1, 15),
        'distanceKm': 50.0,
        'durationSeconds': 3600,
        'maxSpeedKmh': 100.0,
        'polyline': [
          {'lat': 40.7128, 'lng': -74.0060},
        ],
        'createdAt': DateTime(2024, 1, 15, 12, 0),
      };

      final restored = RideShareModel.fromFirestore(legacyData, 'legacy1');
      expect(restored.caption, isNull);
      expect(restored.polyline.length, 1);
    });

    test('round-trips up to three photos through Firestore', () {
      final photographed = RideShareModel(
        id: 'ride5',
        userId: 'user1',
        userName: 'John Doe',
        userPhotoUrl: 'http://example.com/photo.jpg',
        bikeId: 'bike1',
        bikeName: 'My Harley',
        bikeType: 'Cruiser',
        rideDate: DateTime(2024, 1, 15),
        distanceKm: 50.0,
        durationSeconds: 3600,
        maxSpeedKmh: 100.0,
        polyline: polyline,
        createdAt: DateTime(2024, 1, 15, 12, 0),
        photoUrls: const ['one.jpg', 'two.jpg', 'three.jpg'],
      );

      final firestoreData = photographed.toFirestore();
      expect(firestoreData['photoUrls'], ['one.jpg', 'two.jpg', 'three.jpg']);
      // Legacy mirror so older app builds still show something.
      expect(firestoreData['photoUrl'], 'one.jpg');

      final restored = RideShareModel.fromFirestore(firestoreData, 'ride5');
      expect(restored.photoUrls, ['one.jpg', 'two.jpg', 'three.jpg']);
      expect(
          restored.toEntity().photoUrls, ['one.jpg', 'two.jpg', 'three.jpg']);
      expect(restored.toEntity().photoUrl, 'one.jpg');
    });

    test('writes null photo fields when there are none', () {
      final firestoreData = model.toFirestore();
      expect(firestoreData['photoUrls'], isEmpty);
      expect(firestoreData['photoUrl'], isNull);
      expect(model.toEntity().photoUrls, isEmpty);
    });

    test('reads a ride shared before multi-photo support', () {
      final legacyData = {
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': 'http://example.com/photo.jpg',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime(2024, 1, 15),
        'distanceKm': 50.0,
        'durationSeconds': 3600,
        'maxSpeedKmh': 100.0,
        'polyline': [],
        'createdAt': DateTime(2024, 1, 15, 12, 0),
        // The old shape: one photo, no photoUrls array at all.
        'photoUrl': 'legacy.jpg',
      };

      final restored = RideShareModel.fromFirestore(legacyData, 'legacy2');
      expect(restored.photoUrls, ['legacy.jpg']);
      expect(restored.toEntity().photoUrl, 'legacy.jpg');
    });

    test('does not double-count the legacy mirror of a new-style ride', () {
      final data = {
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': '',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime(2024, 1, 15),
        'distanceKm': 50.0,
        'durationSeconds': 3600,
        'maxSpeedKmh': 100.0,
        'polyline': [],
        'createdAt': DateTime(2024, 1, 15, 12, 0),
        'photoUrls': ['one.jpg', 'two.jpg'],
        'photoUrl': 'one.jpg',
      };

      expect(RideShareModel.fromFirestore(data, 'ride6').photoUrls,
          ['one.jpg', 'two.jpg']);
    });

    test('caps and cleans a malformed photoUrls array from Firestore', () {
      final data = {
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': '',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime(2024, 1, 15),
        'distanceKm': 50.0,
        'durationSeconds': 3600,
        'maxSpeedKmh': 100.0,
        'polyline': [],
        'createdAt': DateTime(2024, 1, 15, 12, 0),
        // Four entries, one duplicate, one non-string.
        'photoUrls': ['a.jpg', 42, 'b.jpg', 'a.jpg', 'c.jpg', 'd.jpg'],
      };

      final restored = RideShareModel.fromFirestore(data, 'ride7');
      expect(restored.photoUrls, ['a.jpg', 'b.jpg', 'c.jpg']);
    });

    test('handles missing optional fields', () {
      final minimalData = {
        'userId': 'user1',
        'userName': 'John Doe',
        'userPhotoUrl': 'http://example.com/photo.jpg',
        'bikeId': 'bike1',
        'bikeName': 'My Harley',
        'bikeType': 'Cruiser',
        'rideDate': DateTime.now(),
        'distanceKm': 30.0,
        'durationSeconds': 1800,
        'maxSpeedKmh': 80.0,
        'polyline': [],
        'createdAt': DateTime.now(),
      };

      final restored = RideShareModel.fromFirestore(minimalData, 'ride1');

      expect(restored.mapSnapshotUrl, null);
      expect(restored.comments, 0);
      expect(restored.audience, 'public');
    });
  });
}
