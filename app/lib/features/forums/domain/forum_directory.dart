import '../../../core/constants/bike_catalog.dart';
import '../../../core/utils/slugify.dart';
import 'entities/forum_entity.dart';

/// The fixed forums: brand paddocks and topic boards.
///
/// Both are deterministic forums (`bikeForumSlug(brand)` /
/// `generalForumSlug(topic)`) that may not exist yet — opening one creates
/// it. Their stored [topic]/[brand] strings ARE the forum identity, so they
/// must never be renamed here; the board names riders see ("The Wrench
/// Bench") are presentation, mapped in `forum_topic_style.dart`.

/// A brand with its own forum. [accent] is an ARGB int (the brand's livery
/// color) so this file stays free of Flutter imports.
class BrandPaddock {
  final String brand;
  final int accent;
  const BrandPaddock(this.brand, this.accent);

  String get slug => bikeForumSlug(brand);
}

const List<BrandPaddock> kBrandPaddocks = [
  // Original 9 (unchanged brands, slugs, and accents).
  BrandPaddock('Yamaha', 0xFF1F4FD8),
  BrandPaddock('Honda', 0xFFD62828),
  BrandPaddock('Royal Enfield', 0xFFB08D57),
  BrandPaddock('KTM', 0xFFFF6A00),
  BrandPaddock('Bajaj', 0xFF1565C0),
  BrandPaddock('TVS', 0xFF283593),
  BrandPaddock('Suzuki', 0xFF0050A0),
  BrandPaddock('Kawasaki', 0xFF4CAF1A),
  BrandPaddock('Hero', 0xFFE53935),
  // Global & regional brands.
  BrandPaddock('BMW', 0xFF0066B1),
  BrandPaddock('Ducati', 0xFFCC0000),
  BrandPaddock('Triumph', 0xFF2E7D32),
  BrandPaddock('Harley-Davidson', 0xFFFF6F00),
  BrandPaddock('Aprilia', 0xFFD50000),
  BrandPaddock('Husqvarna', 0xFF3949AB),
  BrandPaddock('Indian', 0xFFC62828),
  BrandPaddock('Moto Guzzi', 0xFFBF360C),
  BrandPaddock('MV Agusta', 0xFFB71C1C),
  BrandPaddock('Benelli', 0xFF43A047),
  BrandPaddock('CF Moto', 0xFF00ACC1),
  BrandPaddock('Vespa', 0xFF26A69A),
  BrandPaddock('Piaggio', 0xFF0288D1),
  BrandPaddock('Jawa', 0xFFA15832),
  BrandPaddock('SYM', 0xFF1E88E5),
  BrandPaddock('Kymco', 0xFFE65100),
];

/// [kBrandPaddocks] ordered for a rider's country (from
/// `phoneCountryProvider`): local favourites first, then every remaining
/// paddock so global brands are always searchable.
List<BrandPaddock> brandPaddocksForCountry(String? countryCode) {
  final byBrand = {for (final p in kBrandPaddocks) p.brand: p};
  final ordered = <BrandPaddock>[];
  for (final brand in bikeCatalogBrandsForCountry(countryCode)) {
    final p = byBrand.remove(brand);
    if (p != null) ordered.add(p);
  }
  ordered.addAll(byBrand.values);
  return ordered;
}

/// Every topic board ever offered. Only [kShownTopicBoards] are on screen;
/// never remove a value here (its forum and posts live on).
enum TopicBoard {
  wrenchBench('Maintenance', 0xFF2E7D32),
  sparkPlugCorner('Spark Plug Corner', 0xFFF9A825),
  apexLab('Riding Skills', 0xFFD84315),
  twoStrokeSmoke('Two-Strokes', 0xFF6D4C41),
  engineRebuild('Engine Rebuild', 0xFF455A64),
  oilReviews('Engine Oil Review', 0xFF8D6E00),
  dirtTrails('Dirt Bikes', 0xFF795548),
  mileageLab('Mileage Tips', 0xFF00838F);

  /// The general forum's topic — its identity, see the file comment.
  final String topic;
  final int accent;
  const TopicBoard(this.topic, this.accent);

  String get slug => generalForumSlug(topic);
}

/// The master group: its feed is every post from every group (a
/// `collectionGroup('posts')` read), so a post needs no group to be seen. A
/// post shared to no group lives here.
const String kAllRidersTopic = 'All Riders';
final String kAllRidersForumId = generalForumSlug(kAllRidersTopic);

/// The owner's notice board: only the admin may post or reply there
/// (firestore.rules hard-codes this id). No longer shown in the app
/// (2026-12-19); its posts still reach the main feed.
const String kNoticeBoardTopic = 'ThrottleIQ Notice Board';
final String kNoticeBoardForumId = generalForumSlug(kNoticeBoardTopic);

/// Most groups one post can be shared to (owner, 2026-10-25). The first is
/// the post's home (its `posts` subcollection, its count, its moderators);
/// the rest are listed in the post's `alsoIn`, and their feeds pick it up.
const int kForumPostMaxGroups = 5;

/// Splits the groups the rider picked into the post's home forum and its
/// `alsoIn` list: no pick means the master group, the master never goes in
/// `alsoIn` (its feed already holds everything), and repeats are dropped.
(String home, List<String> alsoIn) forumPostTargets(List<String> picked) {
  final groups = <String>{
    for (final id in picked)
      if (id != kAllRidersForumId) id,
  }.take(kForumPostMaxGroups).toList();
  if (groups.isEmpty) return (kAllRidersForumId, const []);
  return (groups.first, groups.sublist(1));
}

/// The boards the Forums page and the composer offer (owner, 2026-12-19:
/// "keep it very simple and useful"). The rest of [TopicBoard] is hidden in
/// presentation only: those forums, their posts and their ids are untouched,
/// and their posts still show in the main feed. See
/// `DOCS/For Devs and Contributors/decisions/2026-12-19-forums-simplified.md`.
const List<TopicBoard> kShownTopicBoards = [
  TopicBoard.wrenchBench,
  TopicBoard.oilReviews,
  TopicBoard.mileageLab,
  TopicBoard.sparkPlugCorner,
  TopicBoard.apexLab,
];

/// The paddock for a forum's stored `brand` (case/space-insensitive), or
/// null when the brand has no paddock.
BrandPaddock? brandPaddockFor(String brand) {
  final key = brand.trim().toLowerCase();
  if (key.isEmpty) return null;
  for (final p in kBrandPaddocks) {
    if (p.brand.toLowerCase() == key) return p;
  }
  return null;
}

/// Most forums the Brands board reads per page: each costs up to a page of
/// post reads, so this is its read ceiling (10 × 10 posts).
const int kBrandsBoardMaxSources = 10;

/// The forums the Brands board reads: brand and model forums of the
/// [kBrandPaddocks] brands that have posts, busiest first, capped at [max].
/// Empty forums are skipped (a read for nothing); general/custom forums are
/// skipped even if they share a brand string.
List<String> brandsBoardSourceIds(
  List<ForumEntity> forums, {
  int max = kBrandsBoardMaxSources,
}) {
  final picked = [
    for (final f in forums)
      if ((f.type == ForumType.brand || f.type == ForumType.bikeModel) &&
          f.postCount > 0 &&
          brandPaddockFor(f.brand) != null)
        f,
  ]..sort((a, b) {
      final c = b.postCount.compareTo(a.postCount);
      return c != 0 ? c : a.id.compareTo(b.id);
    });
  return [for (final f in picked.take(max)) f.id];
}
