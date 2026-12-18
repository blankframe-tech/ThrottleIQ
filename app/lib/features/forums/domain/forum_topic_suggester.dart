import '../../../core/constants/bike_catalog.dart';
import 'entities/forum_post_entity.dart';
import 'forum_directory.dart';

/// What the composer suggests for a draft: topic forum ids (brand paddock or
/// topic board slugs) and maybe a post type. Shown as chips; never applied
/// without a tap.
typedef ForumTopicSuggestions = ({
  List<String> topics,
  ForumPostType? postType,
});

/// Extra names that point at a brand, beyond the brand itself and its
/// [bikeCatalog] models: model families riders write without the brand, and
/// Bangla spellings. Plain English words ("discover", "shine") are left out
/// on purpose; "hero" stays, since riders say it for the brand.
const Map<String, List<String>> _brandAliases = {
  'Yamaha': ['fz', 'fzs', 'r15', 'mt15', 'ইয়ামাহা'],
  'Honda': ['hornet', 'হোন্ডা'],
  'Royal Enfield': ['enfield', 'bullet', 'himalayan', 'এনফিল্ড'],
  'KTM': ['duke', 'কেটিএম'],
  'Bajaj': ['pulsar', 'platina', 'বাজাজ', 'পালসার'],
  'TVS': ['apache', 'টিভিএস', 'অ্যাপাচি'],
  'Suzuki': ['gixxer', 'সুজুকি', 'জিক্সার'],
  'Kawasaki': ['ninja', 'কাওয়াসাকি'],
  'Hero': ['splendor', 'hunk', 'হিরো'],
};

/// Keyword → board. Order is the order chips appear in.
const Map<TopicBoard, List<String>> _boardKeywords = {
  TopicBoard.wrenchBench: [
    'service',
    'servicing',
    'chain',
    'brake',
    'brakes',
    'tyre',
    'tire',
    'clutch',
    'sprocket',
    'repair',
    'mechanic',
    'সার্ভিস',
    'চেইন',
    'ব্রেক',
    'চাকা',
    'মেকানিক',
  ],
  TopicBoard.oilReviews: [
    'oil',
    'engine oil',
    'mobil',
    'motul',
    'castrol',
    'অয়েল',
    'মবিল',
  ],
  TopicBoard.mileageLab: [
    'mileage',
    'fuel',
    'kmpl',
    'km per litre',
    'km per liter',
    'km l',
    'petrol',
    'octane',
    'মাইলেজ',
    'তেল খরচ',
    'পেট্রোল',
    'অকটেন',
  ],
  TopicBoard.sparkPlugCorner: [
    'battery',
    'spark plug',
    'ecu',
    'wiring',
    'fuse',
    'headlight',
    'horn',
    'ব্যাটারি',
    'প্লাগ',
    'হর্ন',
    'ওয়্যারিং',
  ],
  TopicBoard.apexLab: [
    'cornering',
    'riding tips',
    'track day',
    'highway',
    'braking technique',
    'কর্নারিং',
    'হাইওয়ে',
  ],
};

/// "Something is wrong" words: suggest Troubleshoot and the Wrench Bench.
const List<String> _troubleKeywords = [
  'issue',
  'issues',
  'problem',
  'problems',
  'noise',
  'noisy',
  "won't start",
  'wont start',
  'not starting',
  'vibration',
  'leak',
  'leaking',
  'overheat',
  'overheating',
  'broke',
  'broken',
  'সমস্যা',
  'শব্দ',
  'স্টার্ট হচ্ছে না',
  'স্টার্ট নিচ্ছে না',
  'নষ্ট',
];

const List<String> _diyKeywords = [
  'how to',
  'diy',
  'step by step',
  'guide',
  'did it myself',
  'নিজে',
];

const List<String> _gearKeywords = [
  'helmet',
  'jacket',
  'gloves',
  'boots',
  'riding gear',
  'হেলমেট',
  'জ্যাকেট',
];

/// Lower-cases and turns ASCII punctuation into spaces, keeping Bangla
/// letters, so "MT-15's" reads as "mt 15 s".
String _normalize(String s) =>
    ' ${s.toLowerCase().replaceAll(RegExp(r"[^a-z0-9\u0980-\u09ff']+"), ' ').replaceAll("'", '')} ';

bool _hits(String text, String keyword) {
  final kw = _normalize(keyword).trim();
  if (kw.isEmpty) return false;
  // Bangla takes suffixes (সমস্যার, সমস্যায়), so match it inside words; English
  // matches whole words only ("oil" must not hit "toilet").
  final bangla = RegExp(r'[\u0980-\u09ff]').hasMatch(kw);
  return bangla ? text.contains(kw) : text.contains(' $kw ');
}

bool _any(String text, List<String> keywords) =>
    keywords.any((k) => _hits(text, k));

/// The small deterministic keyword table behind the composer's suggestion
/// chips: brand/model names → that brand's paddock, problem words →
/// Troubleshoot + Wrench Bench, oil → Oil Reviews, fuel → Mileage Lab, and so
/// on. Case-insensitive, English and common Bangla spellings. No ML.
ForumTopicSuggestions suggestForumTopics(String text) {
  final t = _normalize(text);
  final topics = <String>[];
  void add(String id) {
    if (!topics.contains(id)) topics.add(id);
  }

  for (final paddock in kBrandPaddocks) {
    final names = [
      paddock.brand,
      ...modelsForBrand(paddock.brand),
      ...?_brandAliases[paddock.brand],
    ];
    if (_any(t, names)) add(paddock.slug);
  }

  final trouble = _any(t, _troubleKeywords);
  if (trouble) add(TopicBoard.wrenchBench.slug);
  for (final entry in _boardKeywords.entries) {
    if (_any(t, entry.value)) add(entry.key.slug);
  }

  final ForumPostType? postType = trouble
      ? ForumPostType.troubleshoot
      : _any(t, _diyKeywords)
          ? ForumPostType.diyGuide
          : _any(t, _gearKeywords)
              ? ForumPostType.gearReview
              : null;
  return (topics: topics, postType: postType);
}
