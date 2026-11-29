import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/establecimiento.dart';
import '../../../shared/widgets/foto.dart';

class TarjetaEstablecimiento extends StatelessWidget {
  final Establecimiento establecimiento;

  const TarjetaEstablecimiento({
    super.key,
    required this.establecimiento,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push(
            '/negocio/${establecimiento.id}',
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Foto(
              url: establecimiento.imagen,
              height: 160,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    establecimiento.nombre,
                    style: Theme.of(context)
                        .textTheme.titleMedium,
                  ),
                  Text(establecimiento.tipo),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 18,
                      ),
                      Expanded(
                        child: Text(
                          establecimiento.direccion,
                        ),
                      ),
                    ],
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