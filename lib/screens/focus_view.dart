import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class FocusView extends StatelessWidget {
  const FocusView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      icon: Icons.hourglass_top,
      title: '집중 중',
      children: [
        FocusTimeText(label: timer.remainingLabel),
        const SizedBox(height: 32),
        OutlinedButton.icon(
          onPressed: timer.stop,
          icon: const Icon(Icons.stop),
          label: const Text('중단'),
        ),
      ],
    );
  }
}
