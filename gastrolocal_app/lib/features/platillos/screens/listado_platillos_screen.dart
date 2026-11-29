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
  const ListadoPlatillosScreen({super.key, required this.id});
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
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: a.isEmpty
            ? const MensajeVacio(mensaje: 'No hay platillos.')
            : ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: a.length,
                itemBuilder: (_, i) => TarjetaPlatillo(a[i]),
              ),
      ),
    );
  }
}
