import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:gazzer_assesment/features/albums/domain/entities/album_entity.dart';
import 'package:gazzer_assesment/features/albums/presentation/widgets/album_info_tile.dart';

class AlbumInfoGrid extends StatelessWidget {
  const AlbumInfoGrid({super.key, required this.album});

  final AlbumEntity album;

  @override
  Widget build(BuildContext context) {
    final formattedDate = _formatDate(album.releaseDate);

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: AlbumInfoTile(
                icon: Icons.category_rounded,
                label: 'Genre',
                value: album.genre,
              ),
            ),
            const Gap(12),
            Expanded(
              child: AlbumInfoTile(
                icon: Icons.calendar_today_rounded,
                label: 'Released',
                value: formattedDate,
              ),
            ),
          ],
        ),
        const Gap(12),
        AlbumInfoTile(
          icon: Icons.person_rounded,
          label: 'Artist',
          value: album.artistName,
          fullWidth: true,
        ),
      ],
    );
  }

  static String _formatDate(String raw) {
    try {
      final parts = raw.split('T').first.split('-');
      if (parts.length >= 3) {
        final months = [
          'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
          'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
        ];
        final month = int.tryParse(parts[1]) ?? 1;
        return '${months[month - 1]} ${parts[2]}, ${parts[0]}';
      }
    } catch (_) {
      return raw;
    }
    return raw;
  }
}
