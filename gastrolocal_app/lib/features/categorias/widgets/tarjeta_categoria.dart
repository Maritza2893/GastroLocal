import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/categoria.dart';
import '../../../shared/widgets/foto.dart';

class TarjetaCategoria extends StatelessWidget {
  final Categoria x;
  const TarjetaCategoria(this.x, {super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: () => context.push('/categoria/${x.id}'),
      child: Column(
        children: [
          Expanded(child: Foto(x.imagen, width: double.infinity)),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              x.nombre,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    ),
  );
}
