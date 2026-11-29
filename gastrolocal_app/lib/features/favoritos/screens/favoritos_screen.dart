import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../platillos/widgets/tarjeta_platillo.dart';

import '../../../shared/widgets/mensaje_vacio.dart';

import '../providers/favoritos_provider.dart';
import '../widgets/boton_favorito.dart';

class FavoritosScreen extends StatelessWidget {
  const FavoritosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final favoritos =
        context.watch<FavoritosProvider>();

    final platillos = catalogo.platillos
        .where((p) => favoritos.esFavorito(p.id))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis favoritos'),
      ),
      body: !favoritos.listo
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : EstadoWidget(
              estado: catalogo.estado,
              error: catalogo.error,
              reintentar: catalogo.cargar,
              child: platillos.isEmpty
                  ? const MensajeVacio(
                      mensaje: 'No tienes favoritos',
                      icono: Icons.favorite_border,
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: platillos.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        mainAxisExtent: 260,
                      ),
                      itemBuilder: (context, index) {
                        final platillo = platillos[index];

                        return TarjetaPlatillo(
                          platillo: platillo,
                          establecimiento:
                              catalogo.nombreEstablecimiento(
                            platillo.establecimientoId,
                          ),
                          botonFavorito: BotonFavorito(
                            platilloId: platillo.id,
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}