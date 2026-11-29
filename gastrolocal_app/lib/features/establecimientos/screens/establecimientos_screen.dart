import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../widgets/filtro_negocios.dart';
import '../widgets/tarjeta_establecimiento.dart';

import '../../../shared/widgets/mensaje_vacio.dart';

class EstablecimientosScreen extends StatefulWidget {
  const EstablecimientosScreen({super.key});
  @override
  State<EstablecimientosScreen> createState() => _E();
}

class _E extends State<EstablecimientosScreen> {
  String tipo = 'Todos';
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final a = c.establecimientos
        .where(
          (e) =>
              e.tipo != 'Puestos' &&
              (tipo == 'Todos' ||
                  e.tipo == tipo ||
                  (tipo == 'Cocinas económicas' && e.tipo == 'Cocinas')),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Establecimientos')),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: FiltroNegocios(
                tipo: tipo,
                onChanged: (t) => setState(() => tipo = t),
              ),
            ),
            Expanded(
              child: a.isEmpty
                  ? const Center(
                      child: Text('No hay establecimientos de este tipo.'),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(12),
                      itemCount: a.length,
                      itemBuilder: (_, i) {
                        final e = a[i];
                        return TarjetaEstablecimiento(e);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
