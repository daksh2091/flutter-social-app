import 'package:app_ui/app_ui.dart';
import 'package:chats_repository/chats_repository.dart';
import 'package:firebase_remote_config_repository/firebase_remote_config_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_instagram_clone/app/app.dart';
import 'package:flutter_instagram_clone/feed/bloc/feed_bloc.dart';
import 'package:flutter_instagram_clone/selector/locale/bloc/locale_bloc.dart';
import 'package:flutter_instagram_clone/selector/theme/theme_selector.dart';
import 'package:notifications_repository/notifications_repository.dart';
import 'package:posts_repository/posts_repository.dart';
import 'package:search_repository/search_repository.dart';
import 'package:stories_repository/stories_repository.dart';
import 'package:user_repository/user_repository.dart';

/// Key to access the [AppSnackbarState] from the [BuildContext].
final snackbarKey = GlobalKey<AppSnackbarState>();

/// Key to access the [AppLoadingIndeterminateState] from the
/// [BuildContext].
final loadingIndeterminateKey = GlobalKey<AppLoadingIndeterminateState>();

class App extends StatelessWidget {
  const App({
    required this.user,
    required this.userRepository,
    required this.chatsRepository,
    required this.storiesRepository,
    required this.notificationsRepository,
    required this.postsRepository,
    required this.searchRepository,
    required this.firebaseRemoteConfigRepository,
    super.key,
  });

  final User user;
  final UserRepository userRepository;
  final ChatsRepository chatsRepository;
  final StoriesRepository storiesRepository;
  final NotificationsRepository notificationsRepository;
  final PostsRepository postsRepository;
  final SearchRepository searchRepository;
  final FirebaseRemoteConfigRepository firebaseRemoteConfigRepository;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: userRepository),
        RepositoryProvider.value(value: chatsRepository),
        RepositoryProvider.value(value: storiesRepository),
        RepositoryProvider.value(value: notificationsRepository),
        RepositoryProvider.value(value: postsRepository),
        RepositoryProvider.value(value: searchRepository),
        RepositoryProvider.value(value: firebaseRemoteConfigRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AppBloc(
              user: user,
              notificationsRepository: notificationsRepository,
              userRepository: userRepository,
            ),
          ),
          BlocProvider(create: (_) => LocaleBloc()),
          BlocProvider(create: (_) => ThemeModeBloc()),
          BlocProvider(
            create: (context) => FeedBloc(
              firebaseRemoteConfigRepository:
                  context.read<FirebaseRemoteConfigRepository>(),
              postsRepository: context.read<PostsRepository>(),
            ),
          ),
        ],
        child: const AppView(),
      ),
    );
  }
}

void toggleLoadingIndeterminate({bool enable = true, bool autoHide = false}) =>
    loadingIndeterminateKey.currentState
        ?.setVisibility(visible: enable, autoHide: autoHide);

/// Snack bar to show messages to the user.
void openSnackbar(
  SnackbarMessage message, {
  bool clearIfQueue = false,
  bool undismissable = false,
}) {
  snackbarKey.currentState
      ?.post(message, clearIfQueue: clearIfQueue, undismissable: undismissable);
}

/// Closes all snack bars.
void closeSnackbars() => snackbarKey.currentState?.closeAll();
