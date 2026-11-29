import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../favoritos/widgets/boton_favorito.dart';

import '../../../shared/widgets/foto.dart';
import '../../../shared/widgets/mensaje_vacio.dart';

import '../../../core/theme/app_dimensions.dart';

class DetallePlatilloScreen extends StatelessWidget {
  final int id;

  const DetallePlatilloScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final platillo = catalogo.buscarPlatillo(id);

    final negocio = platillo == null
        ? null
        : catalogo.buscarEstablecimiento(
            platillo.establecimientoId,
          );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del platillo'),
        actions: [
          if (platillo != null)
            BotonFavorito(
              platilloId: platillo.id,
            ),
        ],
      ),
      body: EstadoWidget(
        estado: catalogo.estado,
        error: catalogo.error,
        reintentar: catalogo.cargar,
        child: platillo == null
            ? const MensajeVacio(
                mensaje: 'Platillo no encontrado',
                icono: Icons.restaurant_menu,
              )
            : ListView(
                padding: const EdgeInsets.all(
                  AppDimensions.screenPadding,
                ),
                children: [
                  Foto(
                    url: platillo.imagen,
                    height: AppDimensions.imageHeight,
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingM,
                  ),

                  Text(
                    platillo.nombre,
                    style: Theme.of(context)
                        .textTheme.headlineMedium,
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingS,
                  ),

                  Text(
                    '\$${platillo.precio.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context)
                          .colorScheme.primary,
                    ),
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingL,
                  ),

                  Text(
                    'Descripción',
                    style: Theme.of(context)
                        .textTheme.titleLarge,
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingS,
                  ),

                  Text(
                    platillo.descripcion.isEmpty
                        ? 'Descripción no disponible'
                        : platillo.descripcion,
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingL,
                  ),

                  const Divider(),

                  Text(
                    'Establecimiento',
                    style: Theme.of(context)
                        .textTheme.titleLarge,
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingS,
                  ),

                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(
                      Icons.store_outlined,
                    ),
                    title: Text(
                      negocio?.nombre ??
                          'Establecimiento no disponible',
                    ),
                    subtitle: Text(
                      negocio?.direccion ?? '',
                    ),
                  ),

                  const SizedBox(
                    height: AppDimensions.spacingM,
                  ),

                  FilledButton.icon(
                    onPressed: negocio == null
                        ? null
                        : () {
                            context.push(
                              '/negocio/${negocio.id}',
                            );
                          },
                    icon: const Icon(Icons.store),
                    label: const Text(
                      'Ver establecimiento',
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}