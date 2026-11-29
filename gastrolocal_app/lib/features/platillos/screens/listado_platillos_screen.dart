import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../favoritos/widgets/boton_favorito.dart';

import '../widgets/tarjeta_platillo.dart';

import '../../../shared/widgets/mensaje_vacio.dart';
import '../../../core/theme/app_dimensions.dart';

class ListadoPlatillosScreen extends StatelessWidget {
  final int id;

  const ListadoPlatillosScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final platillos = catalogo.platillosPorCategoria(id);

    final nombre = catalogo.categorias
            .where((categoria) => categoria.id == id)
            .map((categoria) => categoria.nombre)
            .firstOrNull ??
        'Platillos';

    return Scaffold(
      appBar: AppBar(
        title: Text(nombre),
      ),
      body: EstadoWidget(
        estado: catalogo.estado,
        error: catalogo.error,
        reintentar: catalogo.cargar,
        child: platillos.isEmpty
            ? const MensajeVacio(
                mensaje: 'No hay platillos en esta categoría',
                icono: Icons.restaurant_menu,
              )
            : GridView.builder(
                padding: const EdgeInsets.all(
                  AppDimensions.screenPadding,
                ),
                itemCount: platillos.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 260,
                  crossAxisSpacing: AppDimensions.spacingM,
                  mainAxisSpacing: AppDimensions.spacingM,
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