import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:gastrolocal/features/catalogo/providers/catalogo_provider.dart';
import 'package:gastrolocal/shared/widgets/foto.dart';
import 'package:gastrolocal/features/favoritos/widgets/boton_favorito.dart';
import 'package:gastrolocal/features/catalogo/widgets/estado_widget.dart';

class DetallePlatilloScreen extends StatelessWidget {
  final int id;
  const DetallePlatilloScreen(this.id, {super.key});
  @override
  Widget build(BuildContext context) {
    final c = context.watch<CatalogoProvider>();
    final p = c.plato(id);
    final n = p == null ? null : c.negocio(p.establecimientoId);
    return Scaffold(
      appBar: AppBar(actions: [if (p != null) BotonFavorito(id)]),
      body: EstadoWidget(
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
