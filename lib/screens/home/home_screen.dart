import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/lottery_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/number_circle.dart';
import '../result/result_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LotteryProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("LuckyDraw")),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text("Wallet: \$${provider.wallet}"),

                const SizedBox(height: 10),

                if (provider.isDrawing)
                  const CircularProgressIndicator(),

                Expanded(
                  child: SingleChildScrollView(
                    child: Wrap(
                      children: List.generate(50, (index) {
                        int num = index + 1;
                        return NumberCircle(
                          number: num,
                          isSelected:
                          provider.selectedNumbers.contains(num),
                          onTap: () => provider.toggleNumber(num),
                        );
                      }),
                    ),
                  ),
                ),

                CustomButton(
                  title: "Play Lottery",
                  onTap: provider.canPlay()
                      ? () async {
                    await provider.playLottery();

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const ResultScreen(),
                      ),
                    );
                  }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}