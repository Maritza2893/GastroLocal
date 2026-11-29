import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../platillos/widgets/tarjeta_platillo.dart';
import '../../favoritos/widgets/boton_favorito.dart';

import '../../../shared/widgets/mensaje_vacio.dart';
import '../../../core/theme/app_dimensions.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('GastroLocal'),
      ),
      body: EstadoWidget(
        estado: catalogo.estado,
        error: catalogo.error,
        reintentar: catalogo.cargar,
        child: catalogo.platillos.isEmpty
            ? const MensajeVacio(
                mensaje: 'No hay platillos registrados',
                icono: Icons.restaurant_menu,
              )
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimensions.screenPadding,
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            '¡Hola!',
                            style: Theme.of(context)
                                .textTheme.headlineMedium,
                          ),
                          const SizedBox(
                            height: AppDimensions.spacingS,
                          ),
                          Text(
                            'Descubre los platillos de la región',
                            style: Theme.of(context)
                                .textTheme.bodyLarge,
                          ),
                          const SizedBox(
                            height: AppDimensions.spacingL,
                          ),
                          Text(
                            'Platillos',
                            style: Theme.of(context)
                                .textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.all(
                      AppDimensions.screenPadding,
                    ),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final platillo =
                              catalogo.platillos[index];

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
                        childCount: catalogo.platillos.length,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: 260,
                        crossAxisSpacing: AppDimensions.spacingM,
                        mainAxisSpacing: AppDimensions.spacingM,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}