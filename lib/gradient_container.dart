import 'package:flutter/material.dart';
import 'package:roll_dice_app/dice_roller.dart';

const topLeft = Alignment.topLeft;
const bottomRight = Alignment.bottomRight;

class GradientContainer extends StatelessWidget {
  const GradientContainer({super.key, required this.colors});

  const GradientContainer.yellowRed({super.key})
    : colors = const [Colors.amberAccent, Colors.redAccent];

  final dynamic colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: topLeft,
          end: bottomRight,
        ),
      ),
      child: const Center(
        child: DiceRoller(),
      ),
    );
  }

  VoidCallback? onPressed() {
    return null;
  }
}
