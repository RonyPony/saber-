import 'package:flutter/material.dart';

class ResultFeedback extends StatelessWidget {
  final bool isCorrect;

  const ResultFeedback({super.key, required this.isCorrect});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final iconSize = size.shortestSide * 0.45;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isCorrect ? Icons.check : Icons.close,
              color: isCorrect ? Colors.green : Colors.red,
              size: iconSize,
            ),
            SizedBox(height: size.height * 0.03),
            Text(
              isCorrect ? 'ACERTADO !' : 'INCORRECTO',
              style: TextStyle(
                color: Colors.white,
                fontSize: size.shortestSide * 0.07,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: size.height * 0.05),
            Text(
              'Cargando proxima pregunta...',
              style: TextStyle(
                color: const Color.fromARGB(255, 105, 104, 104),
                fontSize: size.shortestSide * 0.04,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
