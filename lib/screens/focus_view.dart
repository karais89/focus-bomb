import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';

class FocusView extends StatelessWidget {
  const FocusView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '집중 중',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 16),
        Text(
          timer.remainingLabel,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
            color: const Color(0xFF20352F),
            fontWeight: FontWeight.w700,
          ),
        ),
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
