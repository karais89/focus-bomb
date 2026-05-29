import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class DefuseSuccessView extends StatelessWidget {
  const DefuseSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      icon: Icons.verified_outlined,
      title: '퍼즐 완료',
      subtitle: timer.todayDefuseCountLabel,
      children: [
        FilledButton.icon(
          onPressed: timer.startRest,
          icon: const Icon(Icons.coffee_outlined),
          label: const Text('휴식 시작'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: timer.startTestRest,
          icon: const Icon(Icons.speed),
          label: const Text('1분 휴식 테스트'),
        ),
      ],
    );
  }
}
