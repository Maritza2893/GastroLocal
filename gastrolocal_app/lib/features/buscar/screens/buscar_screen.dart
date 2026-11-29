import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../catalogo/providers/catalogo_provider.dart';
import '../../catalogo/widgets/estado_widget.dart';

import '../../platillos/widgets/tarjeta_platillo.dart';
import '../../favoritos/widgets/boton_favorito.dart';

import '../../../shared/widgets/mensaje_vacio.dart';

import '../widgets/barra_busqueda.dart';

class BuscarScreen extends StatefulWidget {
  const BuscarScreen({super.key});

  @override
  State<BuscarScreen> createState() =>
      _BuscarScreenState();
}

class _BuscarScreenState extends State<BuscarScreen> {
  String consulta = '';

  @override
  Widget build(BuildContext context) {
    final catalogo = context.watch<CatalogoProvider>();

    final resultados = catalogo.platillos
        .where(
          (p) => p.nombre.toLowerCase().contains(
                consulta.trim().toLowerCase(),
              ),
        )
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            BarraBusqueda(
              onChanged: (texto) {
                setState(() {
                  consulta = texto;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: EstadoWidget(
                estado: catalogo.estado,
                error: catalogo.error,
                reintentar: catalogo.cargar,
                child: resultados.isEmpty
                    ? const MensajeVacio(
                        mensaje:
                            'No se encontraron platillos',
                      )
                    : GridView.builder(
                        itemCount: resultados.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          mainAxisExtent: 260,
                        ),
                        itemBuilder: (context, index) {
                          final platillo =
                              resultados[index];

                          return TarjetaPlatillo(
                            platillo: platillo,
                            establecimiento: catalogo
                                .nombreEstablecimiento(
                              platillo.establecimientoId,
                            ),
                            botonFavorito: BotonFavorito(
                              platilloId: platillo.id,
                            ),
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