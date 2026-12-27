import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/i18n/l10n_context.dart';
import '../../../../core/services/phone_country.dart';
import '../../../../core/theme/app_theme_context.dart';
import '../../../../core/utils/error_reporter.dart';
import '../../../../core/utils/firebase_error_mapper.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../garage/presentation/providers/garage_provider.dart';
import '../../data/repositories/forum_repository.dart';
import '../../domain/entities/forum_post_entity.dart';
import '../../domain/forum_author_bike.dart';
import '../../domain/forum_directory.dart';
import '../../domain/forum_permissions.dart';
import '../../domain/forum_topic_suggester.dart';
import '../providers/forum_providers.dart';
import '../widgets/code_point_limit.dart';
import '../widgets/forum_post_badges.dart';
import '../widgets/forum_post_images.dart';
import '../widgets/forum_topic_style.dart';
import '../../../../core/utils/image_pick.dart';

/// Opens the new-post page. [group] starts picked as a topic (a forum's
/// own "New post"); [attachment] is a shared ride or maintenance visit.
void openNewForumPost(BuildContext context,
    {String? group, ForumAttachment? attachment}) {
  context.push(
    group == null ? '/forums/new' : '/forums/new?group=$group',
    extra: attachment,
  );
}

/// One page (owner, 2026-12-19): title, what's going on, photos, the bike
/// byline, the post type and up to [kForumPostMaxGroups] topics, picked from
/// a searchable field or from keyword suggestions ([suggestForumTopics]).
/// Every post is in the main feed whatever is picked, so no topic is fine.
class NewForumPostScreen extends ConsumerStatefulWidget {
  const NewForumPostScreen({super.key, this.initialGroup, this.attachment});

  final String? initialGroup;
  final ForumAttachment? attachment;

  @override
  ConsumerState<NewForumPostScreen> createState() => _NewForumPostScreenState();
}

class _NewForumPostScreenState extends ConsumerState<NewForumPostScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  bool _submitting = false;
  // A shared maintenance visit is usually a "here's what I did" write-up,
  // so it starts as a DIY guide; the rider can still change it.
  late ForumPostType _postType =
      widget.attachment?.kind == ForumAttachmentKind.maintenance
          ? ForumPostType.diyGuide
          : ForumPostType.general;
  late ForumAttachment? _attachment = widget.attachment;
  bool _attachBike = true;
  // Local paths of photos picked for the post; uploaded on submit.
  final List<String> _photoPaths = [];
  // Only set once the rider has tried to share (issues §54).
  bool _titleError = false;
  bool _bodyError = false;
  // "Others": stored as a general post (firestore.rules' postType set has no
  // other value); it just sends the rider to the topic field.
  bool _others = false;
  late final List<String> _topics = [
    if (widget.initialGroup case final g?
        when canPostIn(g,
            isAdmin: ref.read(isAdminProvider).valueOrNull ?? false))
      g
  ];
  final _topicFocus = FocusNode();
  final _topicController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Suggestions follow the text.
    _titleController.addListener(_onText);
    _bodyController.addListener(_onText);
  }

  void _onText() => setState(() {});

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _topicFocus.dispose();
    _topicController.dispose();
    super.dispose();
  }

  void _addTopic(String id) => setState(() {
        if (!_topics.contains(id) && _topics.length < kForumPostMaxGroups) {
          _topics.add(id);
        }
      });

  Future<void> _pickPhoto() async {
    if (_photoPaths.length >= kForumPostMaxImages) return;
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: context.palette.surface,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.photo_camera_outlined,
                  color: sheetContext.palette.primary),
              title: Text(sheetContext.l10n.takeAPhoto,
                  style: TextStyle(color: sheetContext.palette.textPrimary)),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.camera),
            ),
            ListTile(
              leading: Icon(Icons.photo_library_outlined,
                  color: sheetContext.palette.primary),
              title: Text(sheetContext.l10n.chooseFromGallery,
                  style: TextStyle(color: sheetContext.palette.textPrimary)),
              onTap: () => Navigator.of(sheetContext).pop(ImageSource.gallery),
            ),
          ],
        ),
      ),
    );
    if (source == null || !mounted) return;
    try {
      final picker = ImagePicker();
      final remaining = kForumPostMaxImages - _photoPaths.length;
      final List<XFile> picked;
      if (source == ImageSource.gallery && remaining > 1) {
        picked = (await ignoreActivePicker(picker.pickMultiImage(
                imageQuality: 80,
                maxWidth: 2048,
                maxHeight: 2048,
                limit: remaining)) ??
            const []);
      } else {
        final one = await ignoreActivePicker(picker.pickImage(
            source: source, imageQuality: 80, maxWidth: 2048, maxHeight: 2048));
        picked = [if (one != null) one];
      }
      if (picked.isEmpty || !mounted) return;
      setState(() {
        _photoPaths.addAll(picked.take(remaining).map((x) => x.path));
      });
    } catch (e, st) {
      // issues §101.P7: log the raw exception; riders get plain text.
      reportNonFatal(e, st, reason: 'image picker');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.couldNotOpenCamera)),
      );
    }
  }

  /// The forum doc a post's home must exist for (createPost bumps its
  /// count). Topic boards and All Riders are created on first use.
  Future<String> _ensureHome(ForumRepository repo, String id) async {
    final topic = id == kAllRidersForumId
        ? kAllRidersTopic
        : id == kNoticeBoardForumId
            ? kNoticeBoardTopic
            : TopicBoard.values.where((b) => b.slug == id).firstOrNull?.topic;
    if (topic != null) {
      return (await repo.getOrCreateGeneralForum(topic: topic)).id;
    }
    final brand = kBrandPaddocks.where((p) => p.slug == id).firstOrNull;
    if (brand != null) {
      return (await repo.getOrCreateForum(brand: brand.brand)).id;
    }
    return id;
  }

  Future<void> _share() async {
    if (_submitting) return;
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    if (title.isEmpty || body.isEmpty) {
      setState(() {
        _titleError = title.isEmpty;
        _bodyError = body.isEmpty;
      });
      return;
    }
    final user = ref.read(currentUserProvider);
    if (user == null) return;

    final bike = _attachBike ? ref.read(activeBikeProvider) : null;
    final authorBike = bike == null ? null : authorBikeLabel(bike);
    var (home, alsoIn) = forumPostTargets(_topics);

    setState(() => _submitting = true);
    final ({String id, bool queued}) created;
    final List<String> imageUrls;
    try {
      final repo = ForumRepository();
      try {
        imageUrls = [
          for (final path in _photoPaths)
            await repo.uploadPostPhoto(user.uid, File(path)),
        ];
      } catch (e) {
        if (!mounted) return;
        setState(() => _submitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(context.l10n
                  .forumPhotoUploadFailed(mapFirestoreError(e, context.l10n)))),
        );
        return;
      }
      home = await _ensureHome(repo, home);
      created = await repo.createPost(
        forumId: home,
        userId: user.uid,
        userName: user.displayName ?? 'Rider',
        userPhotoUrl: user.photoURL ?? '',
        title: title,
        body: body,
        postType: _postType,
        authorBike: authorBike,
        attachment: _attachment,
        imageUrls: imageUrls,
        alsoIn: alsoIn,
      );
    } catch (e) {
      if (!mounted) return;
      setState(() => _submitting = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mapFirestoreError(e, context.l10n))),
      );
      return;
    }
    if (!mounted) return;
    final post = ForumPostEntity(
      id: created.id,
      forumId: home,
      userId: user.uid,
      userName: user.displayName ?? 'Rider',
      userPhotoUrl: user.photoURL ?? '',
      title: title,
      body: body,
      createdAt: DateTime.now(),
      postType: _postType,
      authorBike: authorBike,
      attachment: _attachment,
      imageUrls: imageUrls,
      hasPendingWrites: created.queued,
    );
    // Lists already on screen get the post at once (not an invalidate, see
    // issues §54); the rest load it when opened.
    for (final id in {home, kAllRidersForumId, ...alsoIn}) {
      if (ref.exists(forumPostsNotifierProvider(id))) {
        ref.read(forumPostsNotifierProvider(id).notifier).addPost(post);
      }
    }
    ref.invalidate(forumsForGarageProvider);
    if (widget.initialGroup != null || home == kAllRidersForumId) {
      // Back to the forum or the feed it was opened from: both show it.
      context.pop();
    } else {
      context.pushReplacement('/forums/$home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bike = ref.watch(activeBikeProvider);
    final palette = context.palette;
    return Scaffold(
      backgroundColor: palette.background,
      appBar: AppBar(title: Text(context.l10n.newPost)),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            AppDimensions.paddingMd,
            8,
            AppDimensions.paddingMd,
            MediaQuery.viewInsetsOf(context).bottom + AppDimensions.paddingSm,
          ),
          child: ElevatedButton.icon(
            key: const Key('post_share'),
            style: ElevatedButton.styleFrom(backgroundColor: palette.primary),
            onPressed: _submitting ? null : _share,
            icon: _submitting
                ? const SizedBox(
                    height: 18,
                    width: 18,
                    child: CircularProgressIndicator(strokeWidth: 2.5))
                : const Icon(Icons.send_outlined),
            label: Text(context.l10n.forumShare),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppDimensions.paddingMd),
        children: [
          TextField(
            key: const Key('post_title'),
            controller: _titleController,
            autofocus: true,
            textCapitalization: TextCapitalization.sentences,
            // firestore.rules' caps: over them the post is refused.
            inputFormatters: const [CodePointLimit(300)],
            style: TextStyle(color: palette.textPrimary),
            onChanged: (_) {
              if (_titleError) setState(() => _titleError = false);
            },
            decoration: InputDecoration(
              hintText: context.l10n.title,
              errorText: _titleError ? context.l10n.titleRequired : null,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            key: const Key('post_body'),
            controller: _bodyController,
            textCapitalization: TextCapitalization.sentences,
            style: TextStyle(color: palette.textPrimary),
            minLines: 5,
            maxLines: 12,
            inputFormatters: const [CodePointLimit(20000)],
            onChanged: (_) {
              if (_bodyError) setState(() => _bodyError = false);
            },
            decoration: InputDecoration(
              hintText: context.l10n.whatsGoing,
              errorText:
                  _bodyError ? context.l10n.saySomethingBeforePosting : null,
            ),
          ),
          if (_attachment != null) ...[
            const SizedBox(height: 12),
            ForumAttachmentCard(
              attachment: _attachment!,
              viewerIsAuthor: true,
              authorName: '',
              onRemove: () => setState(() => _attachment = null),
            ),
          ],
          const SizedBox(height: 12),
          if (_photoPaths.isNotEmpty) ...[
            ForumPickedPhotos(
              paths: _photoPaths,
              onRemove: (i) => setState(() => _photoPaths.removeAt(i)),
            ),
            const SizedBox(height: 8),
          ],
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              key: const Key('post_add_photo'),
              onPressed:
                  _submitting || _photoPaths.length >= kForumPostMaxImages
                      ? null
                      : _pickPhoto,
              icon: const Icon(Icons.add_photo_alternate_outlined),
              label: Text(context.l10n
                  .forumAddPhotos(_photoPaths.length, kForumPostMaxImages)),
            ),
          ),
          if (bike != null)
            SwitchListTile(
              key: const Key('post_attach_bike'),
              contentPadding: EdgeInsets.zero,
              value: _attachBike,
              onChanged: (v) => setState(() => _attachBike = v),
              title: Text(context.l10n.forumAttachMyBike,
                  style: TextStyle(fontSize: 14, color: palette.textPrimary)),
              subtitle: Text(authorBikeLabel(bike),
                  style: TextStyle(fontSize: 12, color: palette.textSecondary)),
            )
          else
            Text(
              context.l10n.forumNoBikeToAttach,
              style: TextStyle(fontSize: 12, color: palette.textTertiary),
            ),
          const SizedBox(height: 12),
          Text(
            context.l10n.forumPostTypeLabel,
            style: TextStyle(fontSize: 12, color: palette.textSecondary),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final type in [
                ForumPostType.general,
                ForumPostType.troubleshoot,
                ForumPostType.diyGuide,
                ForumPostType.gearReview,
              ])
                ChoiceChip(
                  key: Key('post_type_${type.name}'),
                  avatar: Icon(forumPostTypeIcon(type), size: 16),
                  label: Text(forumPostTypeLabel(context.l10n, type)),
                  selected: !_others && _postType == type,
                  onSelected: (_) => setState(() {
                    _postType = type;
                    _others = false;
                  }),
                ),
              ChoiceChip(
                key: const Key('post_type_others'),
                avatar: const Icon(Icons.more_horiz, size: 16),
                label: Text(context.l10n.forumPostTypeOthers),
                selected: _others,
                onSelected: (_) {
                  setState(() {
                    _postType = ForumPostType.general;
                    _others = true;
                  });
                  _topicFocus.requestFocus();
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          _topicsSection(context),
        ],
      ),
    );
  }

  /// Everything the topic field offers: the rider's garage forums, the
  /// shown topic boards and the brands (prioritized for the rider's country).
  /// [_TopicOption.id] is a forum id.
  List<_TopicOption> _options() {
    final l10n = context.l10n;
    final garage = ref.watch(forumsForGarageProvider).valueOrNull ?? const [];
    final country = ref.watch(phoneCountryProvider).valueOrNull;
    return [
      for (final f in garage) _TopicOption(f.id, f.displayName, null),
      for (final b in kShownTopicBoards)
        _TopicOption(b.slug, topicBoardTitle(l10n, b), Color(b.accent)),
      for (final p in brandPaddocksForCountry(country))
        _TopicOption(p.slug, p.brand, Color(p.accent)),
    ];
  }

  Widget _topicsSection(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final options = _options();
    final byId = {for (final o in options) o.id: o};
    String nameOf(String id) =>
        byId[id]?.label ??
        ref.watch(forumByIdProvider(id)).valueOrNull?.displayName ??
        id;
    final full = _topics.length >= kForumPostMaxGroups;
    final suggested = suggestForumTopics(
      '${_titleController.text}\n${_bodyController.text}',
    );
    final topicHints = [
      for (final id in suggested.topics)
        if (!_topics.contains(id) && byId.containsKey(id)) id,
    ];
    final typeHint = suggested.postType != null &&
            (_others || suggested.postType != _postType)
        ? suggested.postType
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.forumTopicsLabel(kForumPostMaxGroups),
          style: TextStyle(fontSize: 12, color: palette.textSecondary),
        ),
        const SizedBox(height: 6),
        if (_topics.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              for (final id in _topics)
                InputChip(
                  key: Key('post_topic_$id'),
                  label: Text(nameOf(id)),
                  onDeleted: () => setState(() => _topics.remove(id)),
                ),
            ],
          ),
        Autocomplete<_TopicOption>(
          displayStringForOption: (o) => o.label,
          optionsBuilder: (value) {
            if (full) return const [];
            final q = value.text.trim().toLowerCase();
            return options.where(
              (o) =>
                  !_topics.contains(o.id) &&
                  (q.isEmpty || o.label.toLowerCase().contains(q)),
            );
          },
          onSelected: (o) {
            _addTopic(o.id);
            _topicController.clear();
          },
          fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
            return TextField(
              key: const Key('post_topic_field'),
              controller: controller,
              focusNode: focusNode,
              enabled: !full,
              style: TextStyle(color: palette.textPrimary),
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.search),
                hintText: l10n.forumTopicSearchHint,
              ),
            );
          },
          focusNode: _topicFocus,
          textEditingController: _topicController,
        ),
        if (topicHints.isNotEmpty || typeHint != null) ...[
          const SizedBox(height: 8),
          Text(
            l10n.forumSuggested,
            style: TextStyle(fontSize: 12, color: palette.textTertiary),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              if (typeHint case final t?)
                ActionChip(
                  key: Key('post_suggest_type_${t.name}'),
                  avatar: Icon(forumPostTypeIcon(t), size: 16),
                  label: Text(forumPostTypeLabel(l10n, t)),
                  onPressed: () => setState(() {
                    _postType = t;
                    _others = false;
                  }),
                ),
              for (final id in topicHints)
                ActionChip(
                  key: Key('post_suggest_$id'),
                  avatar: Icon(Icons.add, size: 16, color: byId[id]!.color),
                  label: Text(byId[id]!.label),
                  onPressed: full ? null : () => _addTopic(id),
                ),
            ],
          ),
        ],
        const SizedBox(height: 8),
        Text(
          l10n.forumEveryPostInFeed,
          style: TextStyle(fontSize: 12, color: palette.textTertiary),
        ),
      ],
    );
  }
}

class _TopicOption {
  const _TopicOption(this.id, this.label, this.color);
  final String id;
  final String label;
  final Color? color;
}
