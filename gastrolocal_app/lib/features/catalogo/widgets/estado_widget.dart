import 'package:flutter/material.dart';

import '../../../core/states/estado_carga.dart';

class EstadoWidget extends StatelessWidget {
  final EstadoCarga estado;
  final String error;
  final VoidCallback reintentar;
  final Widget child;

  const EstadoWidget({
    super.key,
    required this.estado,
    required this.error,
    required this.reintentar,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    switch (estado) {
      case EstadoCarga.inicial:
      case EstadoCarga.carga:
        return const Center(
          child: CircularProgressIndicator(),
        );

      case EstadoCarga.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
              ),
              const SizedBox(height: 16),
              Text(error),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: reintentar,
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );

      case EstadoCarga.vacio:
        return const Center(
          child: Text('No hay información disponible'),
        );

      case EstadoCarga.exito:
        return child;
    }
  }
}