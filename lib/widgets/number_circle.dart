import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';

class NumberCircle extends StatelessWidget {
  final int number;
  final bool isSelected;
  final VoidCallback onTap;

  const NumberCircle({
    super.key,
    required this.number,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size.width < 400 ? 38 : 45,
        height: size.width < 400 ? 38 : 45,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.secondary : Colors.white,
          shape: BoxShape.circle,
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 4)
          ],
        ),
        child: Center(
          child: Text(
            "$number",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}