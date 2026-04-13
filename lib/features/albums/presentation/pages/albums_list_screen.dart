import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gazzer_assesment/core/components/error_view.dart';
import 'package:gazzer_assesment/core/routes/routes.dart';
import 'package:gazzer_assesment/core/styles/app_colors.dart';
import 'package:gazzer_assesment/core/styles/app_text_style.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_bloc.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_event.dart';
import 'package:gazzer_assesment/features/albums/presentation/bloc/albums_state.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/album_shimmer_grid.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/albums_grid.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/genre_shimmer_list.dart';
import 'package:go_router/go_router.dart';

class AlbumsListScreen extends StatefulWidget {
  const AlbumsListScreen({super.key});

  @override
  State<AlbumsListScreen> createState() => _AlbumsListScreenState();
}

class _AlbumsListScreenState extends State<AlbumsListScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AlbumsBloc>().add(const FetchAlbumsEvent());
  }

  Future<void> _onRefresh() async {
    context.read<AlbumsBloc>().add(const RefreshAlbumsEvent());
    await context.read<AlbumsBloc>().stream.firstWhere((state) => state is AlbumsLoaded || state is AlbumsError);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBackground,
      body: SafeArea(
        bottom: false,
        child: Container(
          color: AppColors.darkBackground,
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: AppColors.darkBackground,
                surfaceTintColor: Colors.transparent,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Top Albums',
                      style: boldStyle(
                        fontSize: 24,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'iTunes Top 100',
                      style: regularStyle(
                        fontSize: 13,
                        color: Colors.white54,
                      ),
                    ),
                  ],
                ),
                titleSpacing: 20,
                toolbarHeight: 70,
              ),
              BlocBuilder<AlbumsBloc, AlbumsState>(
                builder: (context, state) {
                  if (state is AlbumsLoaded && state.availableGenres.isNotEmpty) {
                    return SliverToBoxAdapter(
                      child: SizedBox(
                        height: 50,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                          scrollDirection: Axis.horizontal,
                          itemCount: state.availableGenres.length + 1,
                          separatorBuilder: (_, __) => const SizedBox(width: 8),
                          itemBuilder: (context, index) {
                            final isAll = index == 0;
                            final genre = isAll ? 'All' : state.availableGenres[index - 1];
                            final isSelected = isAll ? state.selectedGenre == null : state.selectedGenre == genre;

                            return ChoiceChip(
                              label: Text(genre),
                              selected: isSelected,
                              onSelected: (selected) {
                                if (selected) {
                                  context.read<AlbumsBloc>().add(FilterByGenreEvent(isAll ? null : genre));
                                }
                              },
                              labelStyle: mediumStyle(fontSize: 13, color: isSelected ? Colors.white : Colors.white70),
                              selectedColor: AppColors.primary,
                              backgroundColor: AppColors.darkCard,
                              side: BorderSide.none,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }
                  if (state is AlbumsLoading || state is AlbumsInitial) {
                    return const SliverToBoxAdapter(
                      child: GenreShimmerList(),
                    );
                  }
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                },
              ),
            ],
            body: BlocBuilder<AlbumsBloc, AlbumsState>(
              builder: (context, state) {
                if (state is AlbumsLoading || state is AlbumsInitial) {
                  return const AlbumShimmerGrid();
                }
                if (state is AlbumsError) {
                  return ErrorView(
                    message: state.message,
                    onRetry: () => context.read<AlbumsBloc>().add(const FetchAlbumsEvent()),
                  );
                }
                if (state is AlbumsLoaded) {
                  return NotificationListener<ScrollNotification>(
                    onNotification: (ScrollNotification scrollInfo) {
                      if (!state.hasReachedMax && scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200) {
                        context.read<AlbumsBloc>().add(const LoadMoreAlbumsEvent());
                      }
                      return false;
                    },
                    child: RefreshIndicator(
                      color: AppColors.primary,
                      onRefresh: _onRefresh,
                      child: AlbumsGrid(
                        albums: state.displayedAlbums,
                        onTap: (album) {
                          context.push(Routes.albumsDetailScreen, extra: album);
                        },
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ),
      ),
    );
  }
}
