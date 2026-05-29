import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';

class DefuseView extends StatelessWidget {
  const DefuseView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(Icons.dashboard_customize_outlined, size: 56),
        const SizedBox(height: 16),
        Text(
          '해체 미션',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          timer.defuseProgressLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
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
    final label = '패널 $panelNumber';

    void onPressed() {
      timer.tapDefusePanel(panelNumber);
    }

    if (timer.defuseStep == panelNumber) {
      return FilledButton.icon(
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
