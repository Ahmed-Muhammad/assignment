import 'package:flutter/material.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/album_card.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/animated_album_card.dart';

class AlbumsGrid extends StatelessWidget {
  const AlbumsGrid({super.key, required this.albums, required this.onTap});

  final List<AlbumEntity> albums;
  final void Function(AlbumEntity) onTap;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.60,
      ),
      itemCount: albums.length,
      itemBuilder: (context, index) {
        return AnimatedAlbumCard(
          index: index,
          child: AlbumCard(
            album: albums[index],
            index: index,
            onTap: () => onTap(albums[index]),
          ),
        );
      },
    );
  }
}
