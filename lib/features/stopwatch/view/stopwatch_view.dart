import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'widgets/stopwatch_controls.dart';
import 'widgets/stopwatch_display.dart';

class StopwatchView extends StatelessWidget {
  const StopwatchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stopwatch'),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            StopwatchDisplay(),
            Gap(48),
            StopwatchControls(),
          ],
        ),
      ),
    );
  }
}
