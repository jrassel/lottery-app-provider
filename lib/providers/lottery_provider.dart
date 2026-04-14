import 'dart:math';
import 'package:flutter/material.dart';
import '../models/lottery_model.dart';

class LotteryProvider extends ChangeNotifier {
  List<int> selectedNumbers = [];
  List<int> winningNumbers = [];
  List<LotteryModel> history = [];

  double wallet = 100;
  bool isWinner = false;
  bool isDrawing = false;

  final int maxSelect = 5;

  void toggleNumber(int number) {
    if (selectedNumbers.contains(number)) {
      selectedNumbers.remove(number);
    } else if (selectedNumbers.length < maxSelect) {
      selectedNumbers.add(number);
    }
    notifyListeners();
  }

  bool canPlay() => selectedNumbers.length == maxSelect;

  Future<void> playLottery() async {
    if (!canPlay()) return;

    isDrawing = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2));

    final random = Random();
    winningNumbers = List.generate(5, (_) => random.nextInt(50) + 1);

    isWinner = selectedNumbers.toSet().containsAll(winningNumbers);

    double reward = isWinner ? 50 : 0;
    wallet += reward;

    history.add(
      LotteryModel(
        selectedNumbers: List.from(selectedNumbers),
        winningNumbers: List.from(winningNumbers),
        isWinner: isWinner,
        date: DateTime.now(),
        reward: reward,
      ),
    );

    isDrawing = false;
    notifyListeners();
  }

  void reset() {
    selectedNumbers.clear();
    winningNumbers.clear();
    isWinner = false;
    notifyListeners();
  }
}