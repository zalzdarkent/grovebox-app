import 'package:flutter/material.dart';
import '../components/neumorphic_container.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  final List<Map<String, dynamic>> _playlists = const [
    {'title': 'Favorites', 'count': '24 songs', 'icon': Icons.favorite_rounded, 'color': Color(0xFFE91E63)},
    {'title': 'Workout', 'count': '18 songs', 'icon': Icons.fitness_center_rounded, 'color': Color(0xFFFF7043)},
    {'title': 'Chill Evening', 'count': '32 songs', 'icon': Icons.nightlight_round, 'color': Color(0xFF7C4DFF)},
    {'title': 'Road Trip', 'count': '27 songs', 'icon': Icons.directions_car_rounded, 'color': Color(0xFF00BCD4)},
    {'title': 'Focus', 'count': '15 songs', 'icon': Icons.psychology_rounded, 'color': Color(0xFF4CAF50)},
    {'title': 'Party Mix', 'count': '21 songs', 'icon': Icons.celebration_rounded, 'color': Color(0xFFFF5722)},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your Library',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _FilterChip(label: 'Playlists', isActive: true),
                const SizedBox(width: 8),
                _FilterChip(label: 'Albums', isActive: false),
                const SizedBox(width: 8),
                _FilterChip(label: 'Artists', isActive: false),
              ],
            ),
            const SizedBox(height: 16),
            ...List.generate(_playlists.length, (i) {
              final p = _playlists[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NeumorphicContainer(
                  borderRadius: 18,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      NeumorphicContainer(
                        borderRadius: 14,
                        width: 52,
                        height: 52,
                        child: Icon(
                          p['icon'] as IconData,
                          color: p['color'] as Color,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['title'] as String,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2D3436),
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              p['count'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Color(0xFF636E72),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.play_circle_fill_rounded,
                        color: Color(0xFF7C4DFF),
                        size: 32,
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _FilterChip({required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      borderRadius: 14,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
      inset: isActive,
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: isActive ? const Color(0xFF7C4DFF) : const Color(0xFF636E72),
        ),
      ),
    );
  }
}
