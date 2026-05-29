import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_timer_model.dart';
import 'complete_view.dart';
import 'defuse_success_view.dart';
import 'defuse_view.dart';
import 'focus_view.dart';
import 'rest_complete_view.dart';
import 'rest_view.dart';
import 'start_view.dart';

class FocusBombHome extends StatelessWidget {
  const FocusBombHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Consumer<FocusTimerModel>(
                builder: (context, timer, child) {
                  return switch (timer.phase) {
                    FocusBombPhase.ready => const StartView(),
                    FocusBombPhase.focusing => const FocusView(),
                    FocusBombPhase.focusComplete => const CompleteView(),
                    FocusBombPhase.defusing => const DefuseView(),
                    FocusBombPhase.defuseSuccess => const DefuseSuccessView(),
                    FocusBombPhase.resting => const RestView(),
                    FocusBombPhase.restComplete => const RestCompleteView(),
                  };
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
