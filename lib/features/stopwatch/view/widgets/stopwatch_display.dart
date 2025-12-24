import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../logic/stopwatch_cubit.dart';

class StopwatchDisplay extends StatelessWidget {
  const StopwatchDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StopwatchCubit, StopwatchState>(
      buildWhen: (previous, current) => previous.duration != current.duration,
      builder: (context, state) {
        final duration = state.duration;
        final minutes = _twoDigits(duration.inMinutes.remainder(60));
        final seconds = _twoDigits(duration.inSeconds.remainder(60));
        final milliseconds = _twoDigits((duration.inMilliseconds.remainder(1000) ~/ 10));

        return Text(
          '$minutes:$seconds.$milliseconds',
          style: GoogleFonts.robotoMono(
            fontSize: 60,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.primary,
          ),
        );
      },
    );
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');
}
