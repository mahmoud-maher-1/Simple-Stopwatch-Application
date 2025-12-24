part of 'stopwatch_cubit.dart';

enum StopwatchStatus { initial, running, paused }

class StopwatchState extends Equatable {
  const StopwatchState({
    this.status = StopwatchStatus.initial,
    this.duration = Duration.zero,
  });

  final StopwatchStatus status;
  final Duration duration;

  StopwatchState copyWith({
    StopwatchStatus? status,
    Duration? duration,
  }) {
    return StopwatchState(
      status: status ?? this.status,
      duration: duration ?? this.duration,
    );
  }

  @override
  List<Object> get props => [status, duration];
}
