import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';

class CompleteView extends StatelessWidget {
  const CompleteView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.read<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.check_circle_outline,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '집중 완료',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
        FilledButton.icon(
          onPressed: timer.startDefuse,
          icon: const Icon(Icons.tune),
          label: const Text('해체 시작'),
        ),
      ],
    );
  }
}
