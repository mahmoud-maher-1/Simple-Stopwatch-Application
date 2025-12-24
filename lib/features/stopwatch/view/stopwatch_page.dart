import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../logic/stopwatch_cubit.dart';
import 'stopwatch_view.dart';

class StopwatchPage extends StatelessWidget {
  const StopwatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => StopwatchCubit(),
      child: const StopwatchView(),
    );
  }
}
