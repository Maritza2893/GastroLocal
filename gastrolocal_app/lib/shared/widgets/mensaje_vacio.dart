import 'package:flutter/material.dart';

class MensajeVacio extends StatelessWidget {
  final String mensaje;
  final IconData icono;

  const MensajeVacio({
    super.key,
    required this.mensaje,
    this.icono = Icons.search_off,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icono,
            size: 48,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(height: 16),
          Text(
            mensaje,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}