import 'package:flutter/material.dart';
import 'neumorphic_container.dart';

class Song {
  final String title;
  final String artist;
  final String duration;
  final bool isFavorite;
  final String? imageUrl;

  const Song({
    required this.title,
    required this.artist,
    this.duration = '3:45',
    this.isFavorite = false,
    this.imageUrl,
  });
}

class SongTile extends StatelessWidget {
  final Song song;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteToggle;
  final bool isCurrentlyPlaying;
  final int index;

  const SongTile({
    super.key,
    required this.song,
    this.onTap,
    this.onFavoriteToggle,
    this.isCurrentlyPlaying = false,
    this.index = 0,
  });

  @override
  Widget build(BuildContext context) {
    final colors = [
      const Color(0xFF7C4DFF),
      const Color(0xFF448AFF),
      const Color(0xFF00BCD4),
      const Color(0xFF4CAF50),
      const Color(0xFFFF7043),
      const Color(0xFFE91E63),
    ];
    final color = colors[index % colors.length];

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: NeumorphicContainer(
          borderRadius: 16,
          padding: const EdgeInsets.all(12),
          inset: isCurrentlyPlaying,
          child: Row(
            children: [
              NeumorphicContainer(
                borderRadius: 12,
                width: 48,
                height: 48,
                child: Center(
                  child: Icon(
                    Icons.music_note_rounded,
                    color: color,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      song.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight:
                            isCurrentlyPlaying ? FontWeight.w700 : FontWeight.w600,
                        color: const Color(0xFF2D3436),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      song.artist,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF636E72),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isCurrentlyPlaying)
                NeumorphicContainer(
                  borderRadius: 8,
                  width: 28,
                  height: 28,
                  inset: true,
                  child: const Icon(
                    Icons.equalizer_rounded,
                    color: Color(0xFF7C4DFF),
                    size: 16,
                  ),
                )
              else
                Text(
                  song.duration,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF636E72),
                  ),
                ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onFavoriteToggle,
                child: Icon(
                  song.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: song.isFavorite ? const Color(0xFFE91E63) : const Color(0xFFB8C4D0),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
