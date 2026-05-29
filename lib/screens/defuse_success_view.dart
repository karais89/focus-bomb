import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';

class DefuseSuccessView extends StatelessWidget {
  const DefuseSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Icon(
          Icons.verified_outlined,
          size: 64,
          color: Theme.of(context).colorScheme.primary,
        ),
        const SizedBox(height: 16),
        Text(
          '해체 성공',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 12),
        Text(
          timer.todayDefuseCountLabel,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 32),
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
