import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_bomb_style.dart';
import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class DefuseView extends StatelessWidget {
  const DefuseView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      icon: Icons.extension_outlined,
      title: '퍼즐 해체',
      subtitle: timer.defuseProgressLabel,
      children: [
        for (final panelNumber in [1, 2, 3]) ...[
          _buildPanelButton(context, timer, panelNumber),
          if (panelNumber != 3) const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _buildPanelButton(
    BuildContext context,
    FocusTimerModel timer,
    int panelNumber,
  ) {
    final label = '토이 패널 $panelNumber';

    void onPressed() {
      timer.tapDefusePanel(panelNumber);
    }

    if (timer.defuseStep == panelNumber) {
      return FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: FocusBombPalette.primaryDark,
          foregroundColor: FocusBombPalette.surface,
        ),
        onPressed: onPressed,
        icon: const Icon(Icons.radio_button_checked),
        label: Text(label),
      );
    }

    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.radio_button_unchecked),
      label: Text(label),
    );
  }
}
