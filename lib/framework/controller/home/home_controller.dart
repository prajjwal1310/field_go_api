import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/legacy.dart';

final homeController = ChangeNotifierProvider((ref) => HomeController());

class HomeController extends ChangeNotifier{

  final Stopwatch stopwatch = Stopwatch();

  String seconds = '00:00:00';
  Timer? timer;
  bool isStarted = false;
  bool isPause = false;
  bool isStop = false;

  void startTimer() {
    if (!stopwatch.isRunning) {
      isStarted = true;
      isPause = false;
      isStop = false;
      stopwatch.start();
      timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
          seconds = formatTime(stopwatch.elapsed);
          notifyListeners();
      });
    }
  }


  void pauseTimer() {
    if (stopwatch.isRunning) {
      isPause = true;
      stopwatch.stop();
      timer?.cancel();
      notifyListeners();
    }
  }

  void resetTimer() {
    isStarted = false;
    isPause = false;
    isStop = true;
    stopwatch.reset();
    pauseTimer();
      seconds = '00:00:00';
      notifyListeners();
  }

  String formatTime(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    String twoDigitHours = twoDigits(duration.inHours);
    return "$twoDigitHours:$twoDigitMinutes:$twoDigitSeconds";
  }

}