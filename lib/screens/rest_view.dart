import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../focus_bomb_assets.dart';
import '../focus_timer_model.dart';
import 'focus_screen_layout.dart';

class RestView extends StatelessWidget {
  const RestView({super.key});

  @override
  Widget build(BuildContext context) {
    final timer = context.watch<FocusTimerModel>();

    return FocusScreenLayout(
      iconAsset: FocusBombIconAssets.calmMark,
      title: '휴식 중',
      children: [FocusTimeText(label: timer.remainingLabel)],
    );
  }
}
