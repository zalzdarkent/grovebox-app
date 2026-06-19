import 'package:flutter/material.dart';
import 'neumorphic_container.dart';

class PlayerControls extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback? onPlayPause;
  final VoidCallback? onNext;
  final VoidCallback? onPrevious;
  final VoidCallback? onShuffle;
  final VoidCallback? onRepeat;
  final bool isShuffling;
  final bool isRepeating;
  final double iconSize;
  final Color accentColor;

  const PlayerControls({
    super.key,
    this.isPlaying = false,
    this.onPlayPause,
    this.onNext,
    this.onPrevious,
    this.onShuffle,
    this.onRepeat,
    this.isShuffling = false,
    this.isRepeating = false,
    this.iconSize = 24,
    this.accentColor = const Color(0xFF7C4DFF),
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _ShuffleButton(
          isActive: isShuffling,
          onTap: onShuffle,
        ),
        const SizedBox(width: 16),
        _SkipButton(
          icon: Icons.skip_previous_rounded,
          onTap: onPrevious,
          size: iconSize,
        ),
        const SizedBox(width: 16),
        _PlayButton(
          isPlaying: isPlaying,
          onTap: onPlayPause,
          accentColor: accentColor,
        ),
        const SizedBox(width: 16),
        _SkipButton(
          icon: Icons.skip_next_rounded,
          onTap: onNext,
          size: iconSize,
        ),
        const SizedBox(width: 16),
        _RepeatButton(
          isActive: isRepeating,
          onTap: onRepeat,
        ),
      ],
    );
  }
}

class _PlayButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback? onTap;
  final Color accentColor;

  const _PlayButton({
    required this.isPlaying,
    this.onTap,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: NeumorphicContainer(
        borderRadius: 30,
        width: 64,
        height: 64,
        inset: isPlaying,
        child: Icon(
          isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
          color: accentColor,
          size: 32,
        ),
      ),
    );
  }
}

class _SkipButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;

  const _SkipButton({
    required this.icon,
    this.onTap,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: NeumorphicContainer(
        borderRadius: 20,
        width: 48,
        height: 48,
        child: Icon(icon, color: const Color(0xFF2D3436), size: size),
      ),
    );
  }
}

class _ShuffleButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback? onTap;

  const _ShuffleButton({required this.isActive, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: NeumorphicContainer(
        borderRadius: 16,
        width: 40,
        height: 40,
        inset: isActive,
        child: Icon(
          Icons.shuffle_rounded,
          color: isActive ? const Color(0xFF7C4DFF) : const Color(0xFF636E72),
          size: 20,
        ),
      ),
    );
  }
}

class _RepeatButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback? onTap;

  const _RepeatButton({required this.isActive, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: NeumorphicContainer(
        borderRadius: 16,
        width: 40,
        height: 40,
        inset: isActive,
        child: Icon(
          Icons.repeat_rounded,
          color: isActive ? const Color(0xFF7C4DFF) : const Color(0xFF636E72),
          size: 20,
        ),
      ),
    );
  }
}
