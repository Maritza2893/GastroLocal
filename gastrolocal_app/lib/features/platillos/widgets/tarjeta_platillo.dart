import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/platillo.dart';
import '../../../shared/widgets/foto.dart';

class TarjetaPlatillo extends StatelessWidget {
  final Platillo platillo;
  final String establecimiento;
  final Widget? botonFavorito;

  const TarjetaPlatillo({
    super.key,
    required this.platillo,
    required this.establecimiento,
    this.botonFavorito,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/platillo/${platillo.id}');
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Foto(url: platillo.imagen),
                  if (botonFavorito != null)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: botonFavorito!,
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    platillo.nombre,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme.titleMedium,
                  ),
                  Text(
                    establecimiento,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '\$${platillo.precio.toStringAsFixed(2)}',
                    style: TextStyle(
                      color: Theme.of(context)
                          .colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}