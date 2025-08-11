import 'package:flutter/material.dart';

class QuestionHeader extends StatelessWidget {
  final int questionNumber;
  final int hearts;
  final int score;

  const QuestionHeader({
    super.key,
    required this.questionNumber,
    required this.hearts,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final heartSize = size.shortestSide * 0.06;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Pregunta $questionNumber',
          style: TextStyle(
            color: Colors.white,
            fontSize: size.shortestSide * 0.08,
            fontWeight: FontWeight.w600,
          ),
        ),
        Column(
          children: [
            Row(
              children: List.generate(
                hearts,
                (_) => Icon(Icons.favorite, color: Colors.red, size: heartSize),
              ),
            ),
            SizedBox(height: size.width * 0.03),
            Text(
              score.toString(),
              style: TextStyle(
                color: Colors.white,
                fontSize: size.shortestSide * 0.05,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        )
      ],
    );
  }
}
