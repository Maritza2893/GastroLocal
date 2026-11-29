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
  State<EstablecimientosScreen> createState() =>
      _EstablecimientosScreenState();
}

class _EstablecimientosScreenState
    extends State<EstablecimientosScreen> {

  String tipoSeleccionado = 'Todos';

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final negocios = catalogo.establecimientos
        .where((negocio) {
      return tipoSeleccionado == 'Todos' ||
          negocio.tipo.toLowerCase() ==
              tipoSeleccionado.toLowerCase();
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Establecimientos'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FiltroNegocios(
              seleccionado: tipoSeleccionado,
              onChanged: (tipo) {
                setState(() {
                  tipoSeleccionado = tipo;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: EstadoWidget(
                estado: catalogo.estado,
                error: catalogo.error,
                reintentar: catalogo.cargar,
                child: negocios.isEmpty
                    ? const MensajeVacio(
                        mensaje:
                            'No hay establecimientos',
                      )
                    : ListView.builder(
                        itemCount: negocios.length,
                        itemBuilder: (context, index) {
                          return TarjetaEstablecimiento(
                            establecimiento:
                                negocios[index],
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}