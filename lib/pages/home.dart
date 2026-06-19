import 'package:flutter/material.dart';
import '../components/neumorphic_container.dart';
import '../components/player_controls.dart';
import '../components/progress_bar.dart';
import '../components/song_tile.dart';
import 'library_page.dart';
import 'search_page.dart';
import 'profile_page.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _currentIndex = 0;
  bool _isPlaying = false;
  bool _isShuffling = false;
  bool _isRepeating = false;
  final double _progress = 0.3;

  final List<Song> _songs = List<Song>.unmodifiable(const [
    Song(title: 'Blinding Lights', artist: 'The Weeknd', duration: '3:20'),
    Song(title: 'Shape of You', artist: 'Ed Sheeran', duration: '4:23', isFavorite: true),
    Song(title: 'Heat Waves', artist: 'Glass Animals', duration: '3:59'),
    Song(title: 'Stay', artist: 'Justin Bieber & Kid Laroi', duration: '2:21'),
    Song(title: 'Levitating', artist: 'Dua Lipa', duration: '3:23', isFavorite: true),
    Song(title: 'Good 4 U', artist: 'Olivia Rodrigo', duration: '2:58'),
    Song(title: 'Montero', artist: 'Lil Nas X', duration: '2:17'),
    Song(title: 'Peaches', artist: 'Justin Bieber', duration: '3:18'),
    Song(title: 'Kiss Me More', artist: 'Doja Cat', duration: '3:28', isFavorite: true),
    Song(title: 'Butter', artist: 'BTS', duration: '2:44'),
  ]);

  int _currentSongIndex = 0;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      _buildHomePage(),
      const SearchPage(),
      const LibraryPage(),
      const ProfilePage(),
    ]);
  }

  Song get _currentSong => _songs[_currentSongIndex];

  Widget _buildHomePage() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Welcome back,',
                        style: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF636E72),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Your Music',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D3436),
                        ),
                      ),
                    ],
                  ),
                  NeumorphicContainer(
                    borderRadius: 14,
                    width: 44,
                    height: 44,
                    child: const Icon(
                      Icons.notifications_outlined,
                      color: Color(0xFF2D3436),
                      size: 22,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _FeaturedCard(
                    title: 'Today\'s Hits',
                    subtitle: 'Updated daily',
                    color: const Color(0xFF7C4DFF),
                    gradientColors: const [Color(0xFF7C4DFF), Color(0xFFB388FF)],
                  ),
                  const SizedBox(width: 14),
                  _FeaturedCard(
                    title: 'Chill Vibes',
                    subtitle: 'Relax & unwind',
                    color: const Color(0xFF00BCD4),
                    gradientColors: const [Color(0xFF00BCD4), Color(0xFF4DD0E1)],
                  ),
                  const SizedBox(width: 14),
                  _FeaturedCard(
                    title: 'Workout',
                    subtitle: 'High energy',
                    color: const Color(0xFFFF7043),
                    gradientColors: const [Color(0xFFFF7043), Color(0xFFFF8A65)],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Recently Played',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF7C4DFF),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            ...List.generate(_songs.length, (i) {
              return SongTile(
                song: _songs[i],
                index: i,
                isCurrentlyPlaying: i == _currentSongIndex,
                onTap: () {
                  setState(() {
                    _currentSongIndex = i;
                    _isPlaying = true;
                  });
                },
                onFavoriteToggle: () {},
              );
            }),
            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8EDF2),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildMiniPlayer(),
          _buildBottomNav(),
        ],
      ),
    );
  }

  Widget _buildMiniPlayer() {
    return GestureDetector(
      onTap: () => _showFullPlayer(context),
      child: Container(
        margin: const EdgeInsets.fromLTRB(12, 0, 12, 4),
        child: NeumorphicContainer(
          borderRadius: 16,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              NeumorphicContainer(
                borderRadius: 10,
                width: 40,
                height: 40,
                child: const Icon(
                  Icons.music_note_rounded,
                  color: Color(0xFF7C4DFF),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _currentSong.title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D3436),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      _currentSong.artist,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFF636E72),
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() => _isPlaying = !_isPlaying);
                },
                child: NeumorphicContainer(
                  borderRadius: 14,
                  width: 44,
                  height: 44,
                  inset: _isPlaying,
                  child: Icon(
                    _isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: const Color(0xFF7C4DFF),
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFullPlayer(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) => _FullPlayerSheet(
        song: _currentSong,
        isPlaying: _isPlaying,
        progress: _progress,
        isShuffling: _isShuffling,
        isRepeating: _isRepeating,
        onPlayPause: () => setState(() => _isPlaying = !_isPlaying),
        onNext: () {
          setState(() {
            _currentSongIndex = (_currentSongIndex + 1) % _songs.length;
            _isPlaying = true;
          });
        },
        onPrevious: () {
          setState(() {
            _currentSongIndex =
                (_currentSongIndex - 1 + _songs.length) % _songs.length;
            _isPlaying = true;
          });
        },
        onShuffle: () => setState(() => _isShuffling = !_isShuffling),
        onRepeat: () => setState(() => _isRepeating = !_isRepeating),
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      margin: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: NeumorphicContainer(
        borderRadius: 20,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              icon: Icons.home_rounded,
              label: 'Home',
              isActive: _currentIndex == 0,
              onTap: () => setState(() => _currentIndex = 0),
            ),
            _NavItem(
              icon: Icons.search_rounded,
              label: 'Search',
              isActive: _currentIndex == 1,
              onTap: () => setState(() => _currentIndex = 1),
            ),
            _NavItem(
              icon: Icons.library_music_rounded,
              label: 'Library',
              isActive: _currentIndex == 2,
              onTap: () => setState(() => _currentIndex = 2),
            ),
            _NavItem(
              icon: Icons.person_outline_rounded,
              label: 'Profile',
              isActive: _currentIndex == 3,
              onTap: () => setState(() => _currentIndex = 3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: NeumorphicContainer(
        borderRadius: 14,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        inset: isActive,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? const Color(0xFF7C4DFF) : const Color(0xFF636E72),
              size: 22,
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? const Color(0xFF7C4DFF) : const Color(0xFF636E72),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final Color color;
  final List<Color> gradientColors;

  const _FeaturedCard({
    required this.title,
    required this.subtitle,
    required this.color,
    required this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      width: 200,
      borderRadius: 24,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: gradientColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Icon(Icons.headphones_rounded, color: Colors.white.withValues(alpha: 0.9), size: 32),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FullPlayerSheet extends StatefulWidget {
  final Song song;
  final bool isPlaying;
  final double progress;
  final bool isShuffling;
  final bool isRepeating;
  final VoidCallback? onPlayPause;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onShuffle;
  final VoidCallback? onRepeat;

  const _FullPlayerSheet({
    required this.song,
    required this.isPlaying,
    required this.progress,
    required this.isShuffling,
    required this.isRepeating,
    this.onPlayPause,
    this.onNext,
    this.onPrevious,
    this.onShuffle,
    this.onRepeat,
  });

  @override
  State<_FullPlayerSheet> createState() => _FullPlayerSheetState();
}

class _FullPlayerSheetState extends State<_FullPlayerSheet> {
  late bool _isPlaying;

  @override
  void initState() {
    super.initState();
    _isPlaying = widget.isPlaying;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      decoration: const BoxDecoration(
        color: Color(0xFFE8EDF2),
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 12),
            Center(
              child: Container(
                width: 48,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFB8C4D0),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    NeumorphicContainer(
                      borderRadius: 30,
                      width: 260,
                      height: 260,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFF7C4DFF), Color(0xFFB388FF)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.music_note_rounded,
                            color: Colors.white,
                            size: 80,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Text(
                      widget.song.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D3436),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.song.artist,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF636E72),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    const ProgressBar(progress: 0.3),
                    const SizedBox(height: 20),
                    PlayerControls(
                      isPlaying: _isPlaying,
                      isShuffling: widget.isShuffling,
                      isRepeating: widget.isRepeating,
                      onPlayPause: () {
                        setState(() => _isPlaying = !_isPlaying);
                        widget.onPlayPause?.call();
                      },
                      onNext: widget.onNext,
                      onPrevious: widget.onPrevious,
                      onShuffle: widget.onShuffle,
                      onRepeat: widget.onRepeat,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _ExtraAction(icon: Icons.volume_up_rounded),
                        const SizedBox(width: 40),
                        _ExtraAction(icon: Icons.playlist_play_rounded),
                        const SizedBox(width: 40),
                        _ExtraAction(icon: Icons.favorite_rounded, activeColor: const Color(0xFFE91E63)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExtraAction extends StatelessWidget {
  final IconData icon;
  final Color? activeColor;

  const _ExtraAction({required this.icon, this.activeColor});

  @override
  Widget build(BuildContext context) {
    return NeumorphicContainer(
      borderRadius: 14,
      width: 44,
      height: 44,
      child: Icon(
        icon,
        color: activeColor ?? const Color(0xFF636E72),
        size: 22,
      ),
    );
  }
}
