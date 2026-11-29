import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/platillo.dart';
import '../../../shared/widgets/foto.dart';
import 'package:provider/provider.dart';
import '../../catalogo/providers/catalogo_provider.dart';
import '../../favoritos/widgets/boton_favorito.dart';

class TarjetaPlatillo extends StatelessWidget {
  final Platillo p;
  final bool grid;
  const TarjetaPlatillo(this.p, {super.key, this.grid = false});
  @override
  Widget build(BuildContext context) {
    final n =
        context
            .watch<CatalogoProvider>()
            .buscarEstablecimiento(p.establecimientoId)
            ?.nombre ??
        '';
    final precio = Text(
      '\$${p.precio.toStringAsFixed(2)}',
      style: TextStyle(
        color: Theme.of(context).colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
    );
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/platillo/${p.id}'),
        child: grid
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Foto(p.imagen, width: double.infinity)),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 0),
                    child: Text(
                      p.nombre,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: Text(
                      n,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [precio, BotonFavorito(p.id)],
                    ),
                  ),
                ],
              )
            : Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Foto(p.imagen, width: 86, height: 80),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            p.nombre,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(n),
                          precio,
                        ],
                      ),
                    ),
                    BotonFavorito(p.id),
                  ],
                ),
              ),
      ),
    );
  }
}
