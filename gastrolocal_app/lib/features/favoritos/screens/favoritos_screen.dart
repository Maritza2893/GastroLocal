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
    final c = context.watch<CatalogoProvider>();
    final f = context.watch<FavoritosProvider>();
    final a = c.platillos.where((p) => f.ids.contains(p.id)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Favoritos')),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: !f.listo
            ? const Center(child: CircularProgressIndicator())
            : a.isEmpty
            ? const Center(
                child: Text('Todavía no tienes platillos favoritos.'),
              )
            : ListView(
                padding: const EdgeInsets.all(12),
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Tus platillos guardados'),
                  ),
                  ...a.map((p) => TarjetaPlatillo(p)),
                ],
              ),
      ),
    );
  }
}
