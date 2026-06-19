import 'package:flutter/material.dart';

class NeumorphicContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final Color? backgroundColor;
  final bool inset;
  final Gradient? gradient;

  const NeumorphicContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.borderRadius = 20,
    this.padding,
    this.margin,
    this.backgroundColor,
    this.inset = false,
    this.gradient,
  });

  Color _getBgColor(BuildContext context) {
    return backgroundColor ?? const Color(0xFFE8EDF2);
  }

  @override
  Widget build(BuildContext context) {
    final bg = _getBgColor(context);
    final lightShadow = Colors.white.withValues(alpha: 0.8);
    final darkShadow = const Color(0xFFB8C4D0);

    return Container(
      width: width,
      height: height,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: gradient != null ? null : bg,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        boxShadow: inset
            ? [
                BoxShadow(
                  color: darkShadow,
                  offset: const Offset(-4, -4),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
                BoxShadow(
                  color: lightShadow,
                  offset: const Offset(4, 4),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ]
            : [
                BoxShadow(
                  color: lightShadow,
                  offset: const Offset(-8, -8),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: darkShadow,
                  offset: const Offset(8, 8),
                  blurRadius: 16,
                  spreadRadius: 1,
                ),
              ],
      ),
      child: child,
    );
  }
}
