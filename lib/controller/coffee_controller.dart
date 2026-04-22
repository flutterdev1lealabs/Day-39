import 'dart:async'; // Required for Timer
import 'package:flutter/material.dart';
import 'package:day39/model/coffee_model.dart';

class CoffeeController extends ChangeNotifier {
  // 1. Initial State
  final CoffeeRoast _roast = CoffeeRoast(seconds: 0, roastLevel: "Green");
  Timer? _timer; // To handle the automatic ticking
  bool _isRunning = false; // To track if the roaster is on

  // Getters
  int get time => _roast.seconds;
  String get level => _roast.roastLevel;
  bool get isRunning => _isRunning;

  // 2. Start Logic
  void startRoasting() {
    if (_isRunning) return; // Don't start if already running
    _isRunning = true;
    
    // Create a timer that ticks every 1 second
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_roast.seconds < 50) {
        _roast.seconds++;
        _updateRoastLevel();
        notifyListeners(); // 📢 Update View every second
      } else {
        stopRoasting(); // Stop automatically at 50s
      }
    });
    notifyListeners();
  }

  // 3. Manual Forward (Jump to next stage)
  void nextStage() {
    if (_roast.seconds < 20) _roast.seconds = 20;
    else if (_roast.seconds < 30) _roast.seconds = 30;
    else if (_roast.seconds < 40) _roast.seconds = 40;
    else if (_roast.seconds < 50) _roast.seconds = 50;
    _updateRoastLevel();
    notifyListeners();
  }

  // 4. Manual Back (Jump to previous stage)
  void previousStage() {
    if (_roast.seconds > 40) _roast.seconds = 40;
    else if (_roast.seconds > 30) _roast.seconds = 30;
    else if (_roast.seconds > 20) _roast.seconds = 20;
    else _roast.seconds = 0;
    _updateRoastLevel();
    notifyListeners();
  }

  // 5. Reset Logic
  void resetRoast() {
    stopRoasting();
    _roast.seconds = 0;
    _roast.roastLevel = "Green";
    notifyListeners();
  }

  void stopRoasting() {
    _timer?.cancel();
    _isRunning = false;
    notifyListeners();
  }

  // 6. Business Rules: The 4 Stages
  void _updateRoastLevel() {
    if (_roast.seconds < 20) {
      _roast.roastLevel = "Green Roast";
    } else if (_roast.seconds < 30) {
      _roast.roastLevel = "Light Brown Roast";
    } else if (_roast.seconds < 40) {
      _roast.roastLevel = "Brown Roast";
    } else {
      _roast.roastLevel = "Dark Brown Roast";
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Always clean up timers!
    super.dispose();
  }
}