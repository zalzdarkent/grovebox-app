import 'package:flutter/material.dart';

class ProgressBar extends StatelessWidget {
  final double progress;
  final String currentPosition;
  final String totalDuration;
  final Color activeColor;
  final Color inactiveColor;

  const ProgressBar({
    super.key,
    this.progress = 0.3,
    this.currentPosition = '1:23',
    this.totalDuration = '4:30',
    this.activeColor = const Color(0xFF7C4DFF),
    this.inactiveColor = const Color(0xFFD0D8E2),
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 0),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 0),
            activeTrackColor: activeColor,
            inactiveTrackColor: inactiveColor,
            thumbColor: activeColor,
          ),
          child: Slider(
            value: progress.clamp(0.0, 1.0),
            onChanged: (_) {},
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                currentPosition,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF636E72),
                ),
              ),
              Text(
                totalDuration,
                style: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF636E72),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
