// AppBar search (riders + forums) for SocialScreen — split out of
// social_screen.dart (issues §90.B7); shares its imports and privates.
part of 'social_screen.dart';

/// Combined rider + forum search, opened from the AppBar's search icon.
/// Each group loads and fails independently — a forum-search error shouldn't
/// hide riders that came back fine.
class _SocialSearchDelegate extends SearchDelegate<void> {
  @override
  ThemeData appBarTheme(BuildContext context) {
    final base = super.appBarTheme(context);
    return base.copyWith(
      appBarTheme: base.appBarTheme.copyWith(
        backgroundColor: context.palette.surface,
        foregroundColor: context.palette.textPrimary,
      ),
      inputDecorationTheme: base.inputDecorationTheme.copyWith(
        hintStyle: TextStyle(color: context.palette.textTertiary),
      ),
    );
  }

  @override
  List<Widget> buildActions(BuildContext context) => [
        if (query.isNotEmpty)
          IconButton(
            tooltip: context.l10n.close,
            icon: const Icon(Icons.close),
            onPressed: () => query = '',
          ),
      ];

  @override
  Widget buildLeading(BuildContext context) => IconButton(
        tooltip: context.l10n.close,
        icon: const BackButtonIcon(),
        onPressed: () => close(context, null),
      );

  /// Submitting searches immediately.
  @override
  Widget buildResults(BuildContext context) => _SearchResults(query: query);

  /// Typing is debounced (issues §90.A7): `buildSuggestions` runs on every
  /// keystroke, and used to fire a rider query per character.
  @override
  Widget buildSuggestions(BuildContext context) =>
      _DebouncedSearchResults(query: query);
}

/// [_SearchResults] for the last query that stayed unchanged for
/// [_searchDebounce].
class _DebouncedSearchResults extends StatefulWidget {
  final String query;
  const _DebouncedSearchResults({required this.query});

  @override
  State<_DebouncedSearchResults> createState() =>
      _DebouncedSearchResultsState();
}

class _DebouncedSearchResultsState extends State<_DebouncedSearchResults> {
  late String _settled = widget.query;
  Timer? _timer;

  @override
  void didUpdateWidget(covariant _DebouncedSearchResults oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.query == oldWidget.query) return;
    _timer?.cancel();
    if (widget.query.trim().isEmpty) {
      _settled = widget.query;
      return;
    }
    _timer = Timer(_searchDebounce, () {
      if (mounted) setState(() => _settled = widget.query);
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SearchResults(query: _settled);
}

class _SearchResults extends ConsumerWidget {
  final String query;
  const _SearchResults({required this.query});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myUid = ref.watch(currentUserProvider)?.uid;
    // Forums-only riders search forums alone (Settings → Your ThrottleIQ).
    final social = ref.watch(appModulesProvider).social;
    final AsyncValue<List<UserProfileEntity>> ridersAsync =
        social ? ref.watch(_riderSearchProvider(query)) : const AsyncData([]);
    final forumsAsync = ref.watch(_forumSearchProvider(query));

    // Never offer to follow yourself.
    final riders = (ridersAsync.valueOrNull ?? const <UserProfileEntity>[])
        .where((r) => r.uid != myUid)
        .toList();
    final forums = forumsAsync.valueOrNull ?? const <ForumEntity>[];

    if (query.trim().isEmpty) return const SizedBox.shrink();

    final stillLoading = ridersAsync.isLoading || forumsAsync.isLoading;
    if (!stillLoading && riders.isEmpty && forums.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.paddingLg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l10n.nothingFoundTryUsername(query),
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: context.palette.textSecondary, fontSize: 14),
              ),
              const SizedBox(height: 12),
              _OpenBrandForumTile(brand: query.trim()),
            ],
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(AppDimensions.paddingMd),
      children: [
        if (social) ...[
          EditorialLabel(context.l10n.ridersLabel),
          const SizedBox(height: 10),
          if (ridersAsync.isLoading)
            const _SectionSpinner()
          else if (ridersAsync.hasError)
            _SectionMessage(
                context.l10n.couldntSearchRiders(ridersAsync.error ?? ''))
          else if (riders.isEmpty)
            _SectionMessage(context.l10n.noRidersMatchThat)
          else
            for (final rider in riders) ...[
              RiderResultTile(rider: rider),
              const SizedBox(height: 8),
            ],
          const SizedBox(height: 16),
        ],
        EditorialLabel(context.l10n.forums),
        const SizedBox(height: 10),
        if (forumsAsync.isLoading)
          const _SectionSpinner()
        else if (forumsAsync.hasError)
          _SectionMessage(
              context.l10n.couldntSearchForums(forumsAsync.error ?? ''))
        else if (forums.isEmpty)
          _SectionMessage(context.l10n.noForumsMatchThat)
        else
          for (final forum in forums) ...[
            _ForumResultTile(forum: forum),
            const SizedBox(height: 8),
          ],
        // What the Forums tab's own brand search box used to do: open (or
        // create on first use) the brand forum for exactly what was typed,
        // for a brand nobody has a forum for yet. Hidden once a forum by
        // that exact name already shows above.
        if (!forumsAsync.isLoading &&
            !forums.any((f) =>
                f.displayName.toLowerCase() == query.trim().toLowerCase())) ...[
          const SizedBox(height: 4),
          _OpenBrandForumTile(brand: query.trim()),
        ],
      ],
    );
  }
}

class _OpenBrandForumTile extends StatefulWidget {
  final String brand;
  const _OpenBrandForumTile({required this.brand});

  @override
  State<_OpenBrandForumTile> createState() => _OpenBrandForumTileState();
}

class _OpenBrandForumTileState extends State<_OpenBrandForumTile> {
  bool _resolving = false;

  Future<void> _open() async {
    if (_resolving) return;
    setState(() => _resolving = true);
    try {
      final forum =
          await ForumRepository().getOrCreateForum(brand: widget.brand);
      if (!mounted) return;
      context.push('/forums/${forum.id}');
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(context.l10n
                .couldNotOpenForum(mapFirestoreError(e, context.l10n)))),
      );
    } finally {
      if (mounted) setState(() => _resolving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      key: const Key('search_open_brand_forum'),
      contentPadding: EdgeInsets.zero,
      leading: Icon(Icons.add_circle_outline, color: context.palette.primary),
      title: Text(
        context.l10n.openBrandForumNamed(widget.brand),
        style: TextStyle(fontSize: 14, color: context.palette.textPrimary),
      ),
      trailing: _resolving
          ? SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: context.palette.primary),
            )
          : null,
      onTap: _resolving ? null : _open,
    );
  }
}

class _SectionSpinner extends StatelessWidget {
  const _SectionSpinner();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Center(
            child: CircularProgressIndicator(color: context.palette.primary)),
      );
}

class _SectionMessage extends StatelessWidget {
  final String text;
  const _SectionMessage(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: TextStyle(color: context.palette.textSecondary, fontSize: 13),
      );
}

class _ForumResultTile extends StatelessWidget {
  final ForumEntity forum;
  const _ForumResultTile({required this.forum});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.push('/forums/${forum.id}'),
      borderRadius: BorderRadius.circular(context.shape.radiusMd),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          boxShadow: context.panelShadow,
          color: context.palette.surface,
          borderRadius: BorderRadius.circular(context.shape.radiusMd),
          border: Border.all(color: context.palette.border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: context.palette.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(Icons.forum_outlined,
                  color: context.palette.primary, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(forum.displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: context.palette.textPrimary)),
                  Text(
                      context.l10n
                          .followersPosts(forum.followerCount, forum.postCount),
                      style: TextStyle(
                          fontSize: 12, color: context.palette.textSecondary)),
                ],
              ),
            ),
            Icon(Icons.chevron_right,
                color: context.palette.textTertiary, size: 20),
          ],
        ),
      ),
    );
  }
}
