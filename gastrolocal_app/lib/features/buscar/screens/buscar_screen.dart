import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../platillos/widgets/tarjeta_platillo.dart';
import '../../favoritos/widgets/boton_favorito.dart';

import 'package:gastrolocal_app/features/platillos/widgets/tarjeta_platillo.dart';

import '../widgets/barra_busqueda.dart';

class BuscarScreen extends StatefulWidget {
  const BuscarScreen({super.key});
  @override
  State<BuscarScreen> createState() => _B();
}

class _B extends State<BuscarScreen> {
  final ctrl = TextEditingController();
  String q = '';
  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final a = c.platillos
        .where((p) => p.nombre.toLowerCase().contains(q.toLowerCase()))
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Buscar')),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            BarraBusqueda(
              controller: ctrl,
              onChanged: (v) => setState(() => q = v.trim()),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => setState(() => q = ctrl.text.trim()),
              child: const Text('Buscar'),
            ),
            const SizedBox(height: 16),
            Text('Resultados (${a.length})'),
            if (a.isEmpty)
              const Padding(
                padding: EdgeInsets.all(24),
                child: Text('No se encontraron platillos.'),
              ),
            ...a.map((p) => TarjetaPlatillo(p)),
          ],
        ),
      ),
    );
  }
}
