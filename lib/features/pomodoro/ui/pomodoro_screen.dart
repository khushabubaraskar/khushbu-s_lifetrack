import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/pomodoro_provider.dart';

class PomodoroScreen extends ConsumerWidget {
  const PomodoroScreen({super.key});

  String _formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return "$minutes:$seconds";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(pomodoroProvider);
    final notifier = ref.read(pomodoroProvider.notifier);

    final isRunning = state.status == PomodoroStatus.focus || state.status == PomodoroStatus.breakTime;
    final isPaused = state.status == PomodoroStatus.paused;

    return Scaffold(
      appBar: AppBar(title: const Text("Pomodoro Timer")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              state.status == PomodoroStatus.focus
                  ? "Focus Time"
                  : state.status == PomodoroStatus.breakTime
                  ? "Break Time"
                  : "Ready to Start",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            Text(
              _formatDuration(state.remaining),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: isRunning
                      ? notifier.pauseTimer
                      : notifier.startTimer,
                  icon: Icon(isRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(isRunning ? "Pause" : "Start"),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: notifier.resetTimer,
                  icon: const Icon(Icons.refresh),
                  label: const Text("Reset"),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              "Completed Sessions: ${state.completedSessions}",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}
