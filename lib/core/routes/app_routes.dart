import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gazzer_assesment/core/routes/routes.dart';
import 'package:go_router/go_router.dart';
import 'package:gazzer_assesment/core/injection/configure_dependencies.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_bloc.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_event.dart';
import 'package:gazzer_assesment/features/albums/presentation/pages/album_detail_screen.dart';
import 'package:gazzer_assesment/features/albums/presentation/pages/albums_list_screen.dart';

class AppRoutes {
  AppRoutes._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.albumsScreen,
    routes: [
      GoRoute(
        path: Routes.albumsScreen,
        builder: (context, state) => BlocProvider(
          create: (_) => inject<AlbumsBloc>()..add(const FetchAlbumsEvent()),
          child: const AlbumsListScreen(),
        ),
      ),
      GoRoute(
        path: Routes.albumsDetailScreen,
        pageBuilder: (context, state) {
          final album = state.extra! as AlbumEntity;
          return CustomTransitionPage<void>(
            key: state.pageKey,
            child: AlbumDetailScreen(album: album),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              final curved = CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic);
              return FadeTransition(
                opacity: curved,
                child: SlideTransition(
                  position: Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero).animate(curved),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 350),
          );
        },
      ),
    ],
  );
}
