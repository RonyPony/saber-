import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String title;
  final ImageProvider image;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.title,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final height = size.height * 0.18;      // alto proporcional
    final radius = size.width * 0.06;       // bordes redondeados

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(radius),
      child: Ink(
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Imagen
              Image(
                image: image,
                fit: BoxFit.cover,
              ),
              // Oscurecer para contraste del texto
              Container(
                color: Colors.black.withOpacity(0.35),
              ),
              // Título centrado
              Center(
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                    fontSize: size.shortestSide * 0.06,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
