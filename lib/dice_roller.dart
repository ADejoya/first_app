import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;

  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-$currentDiceRoll.png',
          width: 200,
        ),
        TextButton(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            padding: EdgeInsets.all(16),           // SPACE SA LOOB ng button (paligid ng text)
            minimumSize: Size(100, 50),             // PINAKA-LIIT na SIZE ng button
            maximumSize: Size(200, 100),            // PINAKA-MALAKI na SIZE
            fixedSize: Size(200, 60),  
            foregroundColor: const Color.fromARGB(255, 255, 255, 255),
          ),
          child: const Text('Roll Dice'),
        ),
      ],
    );
  }
}
