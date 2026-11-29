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
    final c = context.watch<CatalogoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('GastroLocal')),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: c.platillos.isEmpty
            ? const Center(child: Text('No hay platillos registrados.'))
            : CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '¡Hola!',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          Text('Descubre los platillos de la región'),
                          SizedBox(height: 18),
                          Text(
                            'Platillos',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate(
                        (_, i) => TarjetaPlatillo(c.platillos[i], grid: true),
                        childCount: c.platillos.length,
                      ),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 220,
                            crossAxisSpacing: 6,
                            mainAxisSpacing: 6,
                          ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}