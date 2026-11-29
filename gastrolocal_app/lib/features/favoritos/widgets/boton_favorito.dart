import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/favoritos_provider.dart';
import '../../../core/theme/app_colors.dart';

class BotonFavorito extends StatelessWidget {
  final int platilloId;

  const BotonFavorito({
    super.key,
    required this.platilloId,
  });

  @override
  Widget build(BuildContext context) {
    final favoritos =
        context.watch<FavoritosProvider>();

    final seleccionado =
        favoritos.esFavorito(platilloId);

    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
      ),
      onPressed: favoritos.listo
          ? () async {
              try {
                await favoritos.alternar(platilloId);
              } catch (_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        'No se pudo guardar el favorito',
                      ),
                    ),
                  );
                }
              }
            }
          : null,
      icon: Icon(
        seleccionado
            ? Icons.favorite
            : Icons.favorite_border,
        color: AppColors.primary,
      ),
    );
  }
}