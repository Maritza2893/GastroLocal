import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../../shared/widgets/foto.dart';
import '../../../shared/widgets/mensaje_vacio.dart';

import '../widgets/boton_whatsapp.dart';

class DetalleEstablecimientoScreen
    extends StatelessWidget {

  final int id;

  const DetalleEstablecimientoScreen({
    super.key,
    required this.id,
  });

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final negocio =
        catalogo.buscarEstablecimiento(id);

    final menu =
        catalogo.platillosPorEstablecimiento(id);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del negocio'),
      ),
      body: EstadoWidget(
        estado: catalogo.estado,
        error: catalogo.error,
        reintentar: catalogo.cargar,
        child: negocio == null
            ? const MensajeVacio(
                mensaje: 'Establecimiento no encontrado',
              )
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  Foto(
                    url: negocio.imagen,
                    height: 240,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    negocio.nombre,
                    style: Theme.of(context)
                        .textTheme.headlineSmall,
                  ),
                  Text(negocio.tipo),
                  const SizedBox(height: 16),
                  Text(negocio.descripcion),
                  const SizedBox(height: 16),
                  ListTile(
                    leading: const Icon(
                      Icons.location_on_outlined,
                    ),
                    title: Text(negocio.direccion),
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.schedule,
                    ),
                    title: Text(negocio.horario),
                  ),
                  const Divider(),
                  Text(
                    'Menú de platillos',
                    style: Theme.of(context)
                        .textTheme.titleLarge,
                  ),
                  if (menu.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(16),
                      child: Text(
                        'No hay platillos registrados',
                      ),
                    ),
                  ...menu.map(
                    (platillo) => ListTile(
                      title: Text(platillo.nombre),
                      trailing: Text(
                        '\$${platillo.precio.toStringAsFixed(2)}',
                      ),
                      onTap: () => context.push(
                        '/platillo/${platillo.id}',
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  BotonWhatsapp(
                    numero: negocio.whatsapp,
                  ),
                ],
              ),
      ),
    );
  }
}