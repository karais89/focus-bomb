import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class RestCompleteView extends StatelessWidget {
  const RestCompleteView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      icon: Icons.flag_outlined,
      title: '휴식 완료',
      subtitle: timer.todayDefuseCountLabel,
      children: [
        FilledButton.icon(
          onPressed: timer.startFocus,
          icon: const Icon(Icons.play_arrow),
          label: const Text('다음 집중 시작'),
        ),
      ],
    );
  }
}
