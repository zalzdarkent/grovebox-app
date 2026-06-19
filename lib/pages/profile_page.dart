import 'package:flutter/material.dart';
import '../components/neumorphic_container.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  final List<Map<String, dynamic>> _menuItems = const [
    {'title': 'My Account', 'icon': Icons.person_outline_rounded},
    {'title': 'Notifications', 'icon': Icons.notifications_outlined},
    {'title': 'Equalizer', 'icon': Icons.tune_rounded},
    {'title': 'Sleep Timer', 'icon': Icons.timer_outlined},
    {'title': 'Download Quality', 'icon': Icons.download_outlined},
    {'title': 'About', 'icon': Icons.info_outline_rounded},
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 24),
            NeumorphicContainer(
              borderRadius: 40,
              width: 100,
              height: 100,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(40),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF7C4DFF), Color(0xFFB388FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Icon(Icons.person_rounded, color: Colors.white, size: 48),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Music Lover',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2D3436),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'musiclover@email.com',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF636E72),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                _StatCard(value: '128', label: 'Songs'),
                const SizedBox(width: 12),
                _StatCard(value: '12', label: 'Playlists'),
                const SizedBox(width: 12),
                _StatCard(value: '8h', label: 'This Week'),
              ],
            ),
            const SizedBox(height: 28),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Settings',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF2D3436),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(_menuItems.length, (i) {
              final item = _menuItems[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: NeumorphicContainer(
                  borderRadius: 16,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      Icon(
                        item['icon'] as IconData,
                        color: const Color(0xFF7C4DFF),
                        size: 22,
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          item['title'] as String,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF2D3436),
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right_rounded,
                        color: Color(0xFFB8C4D0),
                        size: 22,
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            NeumorphicContainer(
              borderRadius: 16,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              inset: false,
              child: const Center(
                child: Text(
                  'Sign Out',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFE91E63),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;

  const _StatCard({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: NeumorphicContainer(
        borderRadius: 18,
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Color(0xFF7C4DFF),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF636E72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
