import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../favoritos/widgets/boton_favorito.dart';

import '../../../shared/widgets/foto.dart';
import '../../../shared/widgets/mensaje_vacio.dart';

import '../../../core/theme/app_dimensions.dart';

class DetallePlatilloScreen extends StatelessWidget {
  final int id;
  const DetallePlatilloScreen({super.key, required this.id});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final p = c.buscarPlatillo(id);
    final n = p == null ? null : c.buscarEstablecimiento(p.establecimientoId);
    return Scaffold(
      appBar: AppBar(actions: [if (p != null) BotonFavorito(id)]),
      body: EstadoWidget(
        estado: c.estado,
        error: c.error,
        reintentar: c.cargar,
        child: p == null
            ? const Center(child: Text('Platillo no encontrado'))
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Foto(p.imagen, height: 240, width: double.infinity),
                  const SizedBox(height: 16),
                  Text(
                    p.nombre,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    '\$${p.precio.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(p.descripcion),
                  const SizedBox(height: 24),
                  Text(n?.nombre ?? 'Establecimiento'),
                  FilledButton(
                    onPressed: n == null
                        ? null
                        : () => context.push('/negocio/${n.id}'),
                    child: const Text('Ver establecimiento'),
                  ),
                ],
              ),
      ),
    );
  }
}
