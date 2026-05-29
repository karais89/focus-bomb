import 'package:flutter/material.dart';

import '../focus_bomb_style.dart';

class FocusScreenLayout extends StatelessWidget {
  const FocusScreenLayout({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.children,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: FocusBombPalette.surface,
              border: Border.all(color: FocusBombPalette.outline),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Icon(icon, size: 40, color: FocusBombPalette.primary),
            ),
          ),
        ),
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
          Text(
            subtitle!,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              color: FocusBombPalette.mutedInk,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
        const SizedBox(height: 30),
        ...children,
      ],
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
