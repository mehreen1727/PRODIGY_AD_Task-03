// lib/utils/stopwatch_logic.dart
import 'dart:async';

class StopwatchLogic {
  late Stopwatch _stopwatch;
  Timer? _timer;
  Function()? onTick;

  StopwatchLogic({this.onTick}) {
    _stopwatch = Stopwatch();
  }

  void start() {
    if (!_stopwatch.isRunning) {
      _stopwatch.start();
      _timer = Timer.periodic(const Duration(milliseconds: 300), (timer) {
        if (onTick != null) onTick!();
      });
    }
  }

  void pause() {
    _stopwatch.stop();
    _timer?.cancel();
  }

  void reset() {
    _stopwatch
      ..stop()
      ..reset();
    _timer?.cancel();
    if (onTick != null) onTick!();
  }

  String get formattedTime {
    final ms = _stopwatch.elapsedMilliseconds;
    final minutes = (ms ~/ 60000).toString().padLeft(2, '0');
    final seconds = ((ms ~/ 1000) % 60).toString().padLeft(2, '0');
    final hundredths = ((ms % 1000) ~/ 10).toString().padLeft(2, '0');
    return "$minutes:$seconds.$hundredths";
  }

  bool get isRunning => _stopwatch.isRunning;
}
