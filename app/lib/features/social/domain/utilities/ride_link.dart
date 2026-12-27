import 'follow_link.dart' show kAppScheme;

/// Host of shared ride links: Firebase Hosting, which serves public/ride.html
/// for `/ride/<id>` when the app is not installed.
const String kRideLinkHost = 'throttleiqfb.web.app';

final RegExp _rideIdPattern = RegExp(r'^[A-Za-z0-9_-]{1,128}$');

/// `https://throttleiqfb.web.app/ride/<rideId>`.
String buildRideLink(String rideId) => 'https://$kRideLinkHost/ride/$rideId';

/// The ride id in a [buildRideLink] address or in `throttleiq://ride/<id>`,
/// which the web page's Open button uses. Null for any other link.
String? parseRideUri(Uri uri) {
  final segments = uri.pathSegments.where((s) => s.isNotEmpty).toList();
  final String id;
  if (uri.scheme == kAppScheme && uri.host == 'ride' && segments.length == 1) {
    id = segments.single;
  } else if (uri.scheme == 'https' &&
      uri.host == kRideLinkHost &&
      segments.length == 2 &&
      segments.first == 'ride') {
    id = segments.last;
  } else {
    return null;
  }
  return _rideIdPattern.hasMatch(id) ? id : null;
}
