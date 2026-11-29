import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/categoria.dart';
import '../../../shared/widgets/foto.dart';

class TarjetaCategoria extends StatelessWidget {
  final Categoria categoria;

  const TarjetaCategoria({
    super.key,
    required this.categoria,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          context.push('/categoria/${categoria.id}');
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Foto(url: categoria.imagen),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                categoria.nombre,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme.titleMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}