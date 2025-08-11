import 'package:flutter/material.dart';

class QuestionImage extends StatelessWidget {
  final ImageProvider image;
  const QuestionImage({super.key, required this.image});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height * 0.3;

    return ClipRRect(
      borderRadius: BorderRadius.circular(size.width * 0.04),
      child: Image(
        image: image,
        height: height,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
}
