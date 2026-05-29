import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class CompleteView extends StatelessWidget {
  const CompleteView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.read<FocusTimerModel>();

    return FocusScreenLayout(
      icon: Icons.check_circle_outline,
      title: '집중 완료',
      children: [
        FilledButton.icon(
          onPressed: timer.startDefuse,
          icon: const Icon(Icons.tune),
          label: const Text('퍼즐 시작'),
        ),
      ],
    );
  }
}
