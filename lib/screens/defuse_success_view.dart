import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_bomb_assets.dart';
import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class DefuseSuccessView extends StatelessWidget {
  const DefuseSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      iconAsset: FocusBombIconAssets.defuseSuccess,
      title: '퍼즐 완료',
      subtitle: timer.todayDefuseCountLabel,
      subtitleIconAsset: FocusBombIconAssets.todayProgress,
      children: [
        FilledButton.icon(
          onPressed: timer.startRest,
          icon: const FocusBombIconImage(FocusBombIconAssets.restMug),
          label: const Text('휴식 시작'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: timer.startTestRest,
          icon: const FocusBombIconImage(FocusBombIconAssets.testSpeed),
          label: const Text('1분 휴식 테스트'),
        ),
      ],
    );
  }
}
