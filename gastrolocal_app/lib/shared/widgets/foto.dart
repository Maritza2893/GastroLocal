import 'package:flutter/material.dart';

class Foto extends StatelessWidget {
  final String url;
  final double height;

  const Foto({
    super.key,
    required this.url,
    this.height = 160,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const ColoredBox(
              color: Color(0xFFE8E0D7),
              child: Center(
                child: Icon(Icons.image_not_supported),
              ),
            );
          },
        ),
      ),
    );
  }
}