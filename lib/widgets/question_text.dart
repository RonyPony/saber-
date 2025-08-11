import 'package:flutter/material.dart';

class QuestionText extends StatelessWidget {
  final String text;
  const QuestionText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white,
        fontSize: size.shortestSide * 0.055,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
