import 'package:flutter/material.dart';

import '../focus_bomb_style.dart';

class FocusScreenLayout extends StatelessWidget {
  const FocusScreenLayout({
    super.key,
    required this.iconAsset,
    required this.title,
    this.subtitle,
    this.subtitleIconAsset,
    required this.children,
  });

  final String iconAsset;
  final String title;
  final String? subtitle;
  final String? subtitleIconAsset;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: FocusBombIconImage(iconAsset, size: 88)),
        const SizedBox(height: 18),
        Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            color: FocusBombPalette.ink,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 10),
          Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (subtitleIconAsset != null) ...[
                  FocusBombIconImage(subtitleIconAsset!, size: 28),
                  const SizedBox(width: 6),
                ],
                Text(
                  subtitle!,
                  textAlign: TextAlign.center,
                  style: textTheme.titleMedium?.copyWith(
                    color: FocusBombPalette.mutedInk,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 30),
        ...children,
      ],
    );
  }
}

class FocusBombIconImage extends StatelessWidget {
  const FocusBombIconImage(
    this.asset, {
    super.key,
    this.size = 32,
    this.semanticLabel,
  });

  final String asset;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      semanticLabel: semanticLabel,
      excludeFromSemantics: semanticLabel == null,
    );
  }
}

class FocusTimeText extends StatelessWidget {
  const FocusTimeText({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.displayLarge?.copyWith(
        color: FocusBombPalette.primaryDark,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}
