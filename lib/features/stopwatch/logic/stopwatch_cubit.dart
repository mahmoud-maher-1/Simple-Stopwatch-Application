import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'stopwatch_state.dart';

class StopwatchCubit extends Cubit<StopwatchState> {
  StopwatchCubit() : super(const StopwatchState());

  Timer? _timer;

  void start() {
    if (state.status == StopwatchStatus.running) return;

    emit(state.copyWith(status: StopwatchStatus.running));
    _timer = Timer.periodic(const Duration(milliseconds: 10), (_) {
      emit(state.copyWith(duration: state.duration + const Duration(milliseconds: 10)));
    });
  }

  void stop() {
    if (state.status != StopwatchStatus.running) return;

    _timer?.cancel();
    emit(state.copyWith(status: StopwatchStatus.paused));
  }

  void reset() {
    _timer?.cancel();
    emit(const StopwatchState(status: StopwatchStatus.initial, duration: Duration.zero));
  }
  
  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
