import 'package:gastrolocal/features/categorias/widgets/tarjeta_categoria.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gastrolocal/features/catalogo/providers/catalogo_provider.dart';
import 'package:gastrolocal/features/catalogo/widgets/estado_widget.dart';

class ExplorarScreen extends StatelessWidget {
  const ExplorarScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Explorar categorías')),
      body: EstadoWidget(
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
