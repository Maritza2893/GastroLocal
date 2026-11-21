import 'package:gastrolocal/shared/widgets/mensaje_vacio.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gastrolocal/features/catalogo/providers/catalogo_provider.dart';
import 'package:gastrolocal/features/platillos/widgets/tarjeta_platillo.dart';
import 'package:gastrolocal/features/catalogo/widgets/estado_widget.dart';

class ListadoPlatillosScreen extends StatelessWidget {
  final int id;
  const ListadoPlatillosScreen(this.id, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final a = c.platillos.where((p) => p.categoriaId == id).toList();
    final nombre =
        c.categorias
            .where((x) => x.id == id)
            .map((x) => x.nombre)
            .firstOrNull ??
        'Platillos';
    return Scaffold(
      appBar: AppBar(title: Text(nombre)),
      body: EstadoWidget(
        child: a.isEmpty
            ? const MensajeVacio('No hay platillos.')
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: a.length,
                itemBuilder: (_, i) => TarjetaPlatillo(a[i]),
              ),
      ),
    );
  }
}
