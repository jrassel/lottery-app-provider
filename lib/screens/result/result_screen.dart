import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/lottery_provider.dart';
import '../home/home_screen.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<LotteryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Result"),
        automaticallyImplyLeading: false,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                provider.isWinner ? "WINNER!" : "TRY AGAIN",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: provider.isWinner ? Colors.green : Colors.red,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Winning Numbers",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 15),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: provider.winningNumbers
                    .map((e) => Chip(
                  label: Text(
                    "$e",
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ))
                    .toList(),
              ),

              const SizedBox(height: 40),


              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: () {
                      provider.reset();
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                            (route) => false,
                      );
                    },
                    icon: const Icon(Icons.refresh),
                    label: const Text("Play Again"),
                  ),

                  const SizedBox(width: 15),

                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const HomeScreen(),
                        ),
                            (route) => false,
                      );
                    },
                    icon: const Icon(Icons.home),
                    label: const Text("Home"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}