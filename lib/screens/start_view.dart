import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_bomb_assets.dart';
import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class StartView extends StatelessWidget {
  const StartView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      iconAsset: FocusBombIconAssets.focusTimer,
      title: 'Focus Bomb',
      subtitle: timer.todayDefuseCountLabel,
      subtitleIconAsset: FocusBombIconAssets.todayProgress,
      children: [
        FilledButton.icon(
          onPressed: timer.startFocus,
          icon: const FocusBombIconImage(FocusBombIconAssets.startPlay),
          label: const Text('25분 집중 시작'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: timer.startTest,
          icon: const FocusBombIconImage(FocusBombIconAssets.testSpeed),
          label: const Text('1분 테스트 시작'),
        ),
      ],
    );
  }
}
