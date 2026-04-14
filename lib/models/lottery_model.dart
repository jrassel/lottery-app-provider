class LotteryModel {
  final List<int> selectedNumbers;
  final List<int> winningNumbers;
  final bool isWinner;
  final DateTime date;
  final double reward;

  LotteryModel({
    required this.selectedNumbers,
    required this.winningNumbers,
    required this.isWinner,
    required this.date,
    required this.reward,
  });
}