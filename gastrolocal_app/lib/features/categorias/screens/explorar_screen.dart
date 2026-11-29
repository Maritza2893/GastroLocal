import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../widgets/tarjeta_categoria.dart';

class ExplorarScreen extends StatelessWidget {
  const ExplorarScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Explorar categorías')),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: GridView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: c.categorias.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 160,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (_, i) {
            final x = c.categorias[i];
            return TarjetaCategoria(x);
          },
        ),
      ),
    );
  }
}

