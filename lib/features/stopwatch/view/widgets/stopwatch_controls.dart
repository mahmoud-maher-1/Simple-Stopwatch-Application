import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import '../../logic/stopwatch_cubit.dart';

class StopwatchControls extends StatelessWidget {
  const StopwatchControls({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StopwatchCubit, StopwatchState>(
      buildWhen: (previous, current) => previous.status != current.status,
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (state.status == StopwatchStatus.initial)
              ElevatedButton.icon(
                onPressed: () => context.read<StopwatchCubit>().start(),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start'),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            if (state.status == StopwatchStatus.running)
              ElevatedButton.icon(
                onPressed: () => context.read<StopwatchCubit>().stop(),
                icon: const Icon(Icons.pause),
                label: const Text('Stop'),
                style: ElevatedButton.styleFrom(
                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            if (state.status == StopwatchStatus.paused) ...[
              ElevatedButton.icon(
                onPressed: () => context.read<StopwatchCubit>().start(),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Resume'),
                style: ElevatedButton.styleFrom(
                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
              const Gap(16),
               ElevatedButton.icon(
                onPressed: () => context.read<StopwatchCubit>().reset(),
                icon: const Icon(Icons.refresh),
                label: const Text('Reset'),
                style: ElevatedButton.styleFrom(
                   padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}
