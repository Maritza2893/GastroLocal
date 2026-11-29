import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../platillos/widgets/tarjeta_platillo.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../../shared/widgets/foto.dart';

import '../widgets/boton_whatsapp.dart';

class DetalleEstablecimientoScreen extends StatelessWidget {
  final int id;
  const DetalleEstablecimientoScreen({super.key, required this.id});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final e = c.buscarEstablecimiento(id);
    return Scaffold(
      appBar: AppBar(),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: e == null
            ? const Center(child: Text('Establecimiento no encontrado'))
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Foto(e.imagen, height: 210, width: double.infinity),
                  const SizedBox(height: 12),
                  Text(
                    e.nombre,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(e.tipo),
                  const SizedBox(height: 12),
                  Text(e.descripcion),
                  ListTile(
                    leading: const Icon(Icons.location_on_outlined),
                    title: Text(e.direccion),
                  ),
                  ListTile(
                    leading: const Icon(Icons.schedule),
                    title: Text(e.horario),
                  ),
                  BotonWhatsapp(numero: e.whatsapp),
                  const SizedBox(height: 16),
                  Text('Menú', style: Theme.of(context).textTheme.titleLarge),
                  ...c.platillos
                      .where((p) => p.establecimientoId == id)
                      .map((p) => TarjetaPlatillo(p)),
                ],
              ),
      ),
    );
  }
}
