import 'package:flutter/material.dart';

import '../../../../core/i18n/l10n_context.dart';
import 'forums_feed_view.dart';
import 'new_forum_post_screen.dart';

/// Forums tab inside SocialScreen. Recent posts first, compact suggestions
/// a little way down, and a Post button (owner, 2026-12-19: the Pulse/Hubs
/// lenses were too much; see `DOCS/For Devs and Contributors/decisions/2026-12-19-forums-simplified.md`).
/// Search is the Social AppBar's.
class ForumsHomeScreen extends StatelessWidget {
  const ForumsHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: const ForumsFeedView(),
      floatingActionButton: FloatingActionButton.extended(
        key: const Key('forums_post_button'),
        heroTag: 'forums_post_button',
        onPressed: () => openNewForumPost(context),
        icon: const Icon(Icons.edit_outlined),
        label: Text(context.l10n.forumPostButton),
      ),
    );
  }
}
