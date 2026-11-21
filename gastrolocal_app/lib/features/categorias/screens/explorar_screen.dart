import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../widgets/tarjeta_categoria.dart';

import '../../../shared/widgets/mensaje_vacio.dart';
import '../../../core/theme/app_dimensions.dart';

class ExplorarScreen extends StatelessWidget {
  const ExplorarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar categorías'),
      ),
      body: EstadoWidget(
        estado: catalogo.estado,
        error: catalogo.error,
        reintentar: catalogo.cargar,
        child: catalogo.categorias.isEmpty
            ? const MensajeVacio(
                mensaje: 'No hay categorías disponibles',
              )
            : GridView.builder(
                padding: const EdgeInsets.all(
                  AppDimensions.screenPadding,
                ),
                itemCount: catalogo.categorias.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisExtent: 180,
                  crossAxisSpacing: AppDimensions.spacingM,
                  mainAxisSpacing: AppDimensions.spacingM,
                ),
                itemBuilder: (context, index) {
                  final categoria = catalogo.categorias[index];

                  return TarjetaCategoria(
                    categoria: categoria,
                  );
                },
              ),
      ),
    );
  }
}