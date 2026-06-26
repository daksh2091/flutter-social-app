import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_instagram_clone/app/bloc/app_bloc.dart';
import 'package:flutter_instagram_clone/feed/feed.dart';
import 'package:flutter_instagram_clone/feed/post/video/video.dart';
import 'package:flutter_instagram_clone/home/provider/home_provider.dart';
import 'package:flutter_instagram_clone/l10n/l10n.dart';
import 'package:go_router/go_router.dart';
import 'package:instagram_blocks_ui/instagram_blocks_ui.dart';
import 'package:shared/shared.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final videoPlayerState =
        VideoPlayerInheritedWidget.of(context).videoPlayerState;
    final l10n = context.l10n;
    final user = context.select((AppBloc bloc) => bloc.state.user);
    final navigationBaritems = mainNavigationBarItems(
      homeLabel: l10n.homeNavBarItemLabel,
      searchLabel: l10n.searchNavBarItemLabel,
      createMediaLabel: l10n.createMediaNavBarItemLabel,
      reelsLabel: l10n.reelsNavBarItemLabel,
      userProfileLabel: l10n.profileNavBarItemLabel,
      userProfileAvatar: AnimatedCrossFade(
        firstChild: const Icon(Icons.person),
        secondChild: UserProfileAvatar(
          avatarUrl: user.avatarUrl,
          isLarge: false,
          radius: 18,
        ),
        crossFadeState:
            user.avatarUrl == null || (user.avatarUrl?.isEmpty ?? true)
                ? CrossFadeState.showFirst
                : CrossFadeState.showSecond,
        duration: 350.ms,
      ),
    );
    return BottomNavigationBar(
      currentIndex: navigationShell.currentIndex,
      onTap: (index) {
        HomeProvider().togglePageView(enable: index == 0);
        if ([0, 1, 2, 3].contains(index)) {
          if (index case 0) videoPlayerState.playFeed();
          if (index case 1) videoPlayerState.playTimeline();
          if (index case 2) {
            HomeProvider().animateToPage(0);
            HomeProvider().togglePageView();
          }
          if (index case 3) videoPlayerState.playReels();
        } else {
          videoPlayerState.stopAll();
        }
        if (index != 2) {
          navigationShell.goBranch(
            index,
            initialLocation: index == navigationShell.currentIndex,
          );
        }
        if (index == 0) {
          if (!(index == navigationShell.currentIndex)) return;
          FeedPageController().scrollToTop();
        }
      },
      iconSize: 28,
      showSelectedLabels: false,
      showUnselectedLabels: false,
      items: navigationBaritems
          .map(
            (e) => BottomNavigationBarItem(
              icon: e.child ?? Icon(e.icon),
              tooltip: e.tooltip,
              label: e.label,
            ),
          )
          .toList(),
    );
  }
}
