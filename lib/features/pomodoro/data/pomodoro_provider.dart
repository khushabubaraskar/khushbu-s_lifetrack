import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum PomodoroStatus { focus, breakTime, paused, stopped }

class PomodoroState {
  final PomodoroStatus status;
  final Duration remaining;
  final int completedSessions;

  const PomodoroState({
    required this.status,
    required this.remaining,
    required this.completedSessions,
  });

  PomodoroState copyWith({
    PomodoroStatus? status,
    Duration? remaining,
    int? completedSessions,
  }) {
    return PomodoroState(
      status: status ?? this.status,
      remaining: remaining ?? this.remaining,
      completedSessions: completedSessions ?? this.completedSessions,
    );
  }
}

class PomodoroNotifier extends StateNotifier<PomodoroState> {
  Timer? _timer;

  static const focusDuration = Duration(minutes: 25);
  static const breakDuration = Duration(minutes: 5);

  PomodoroNotifier()
      : super(const PomodoroState(
    status: PomodoroStatus.stopped,
    remaining: focusDuration,
    completedSessions: 0,
  ));

  void startTimer() {
    if (state.status == PomodoroStatus.paused || state.status == PomodoroStatus.stopped) {
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (state.remaining > const Duration(seconds: 0)) {
          state = state.copyWith(remaining: state.remaining - const Duration(seconds: 1));
        } else {
          timer.cancel();
          _onTimerComplete();
        }
      });

      state = state.copyWith(status: state.status == PomodoroStatus.paused
          ? state.status
          : PomodoroStatus.focus);
    }
  }

  void _onTimerComplete() {
    if (state.status == PomodoroStatus.focus) {
      // Completed a focus session
      state = state.copyWith(
        status: PomodoroStatus.breakTime,
        remaining: breakDuration,
        completedSessions: state.completedSessions + 1,
      );
      startTimer(); // Auto start break
    } else {
      // Break complete, return to focus
      resetTimer();
    }
  }

  void pauseTimer() {
    _timer?.cancel();
    state = state.copyWith(status: PomodoroStatus.paused);
  }

  void resetTimer() {
    _timer?.cancel();
    state = state.copyWith(
      status: PomodoroStatus.stopped,
      remaining: focusDuration,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

final pomodoroProvider = StateNotifierProvider<PomodoroNotifier, PomodoroState>(
      (ref) => PomodoroNotifier(),
);
