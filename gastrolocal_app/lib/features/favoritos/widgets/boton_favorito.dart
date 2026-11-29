import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favoritos_provider.dart';
import '../../../core/theme/app_colors.dart';

class BotonFavorito extends StatelessWidget {
  final int id;
  const BotonFavorito(this.id, {super.key});
  @override
  Widget build(BuildContext context) {
    final f = context.watch<FavoritosProvider>();
    final activo = f.ids.contains(id);
    return IconButton(
      tooltip: activo ? 'Quitar de favoritos' : 'Guardar en favoritos',
      icon: Icon(
        activo ? Icons.favorite : Icons.favorite_border,
        color: Theme.of(context).colorScheme.primary,
      ),
      onPressed: (!f.listo)
          ? null
          : () async {
              try {
                await f.alternar(id);
              } catch (e) {
                if (context.mounted)
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('No se pudo guardar el cambio.'),
                    ),
                  );
              }
            },
    );
  }
}
