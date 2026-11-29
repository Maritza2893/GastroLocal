import 'package:flutter/material.dart';

import '../../core/constants/api_constants.dart';
import '../../core/theme/app_dimensions.dart';

class Foto extends StatelessWidget {
  final String ruta;
  final double? height, width;
  const Foto(this.ruta, {super.key, this.height, this.width});
  @override
  Widget build(BuildContext context) {
    Widget fallback() => SizedBox(
      height: height,
      width: width,
      child: const Center(child: Icon(Icons.restaurant, size: 36)),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.radiusMedium),
      child: ruta.isEmpty
          ? fallback()
          : Image.network(
              ApiConstants.imagenUrl(ruta),
              height: height,
              width: width,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback(),
            ),
    );
  }
}
