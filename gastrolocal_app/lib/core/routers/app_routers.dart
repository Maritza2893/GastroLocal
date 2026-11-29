import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/barra_navegacion.dart';
import '../../features/establecimientos/screens/establecimientos_screen.dart';
import '../../features/establecimientos/screens/detalle_establecimiento_screen.dart';

Widget pantallaProvisional(String titulo) {
  return Scaffold(
    appBar: AppBar(title: Text(titulo)),
    body: Center(child: Text(titulo)),
  );
}

final router = GoRouter(
  initialLocation: '/inicio',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => pantallaProvisional('Splash'),
    ),

    ShellRoute(
      builder: (context, state, child) {
        return BarraNavegacion(child: child);
      },
      routes: [
        GoRoute(
          path: '/inicio',
          builder: (context, state) => pantallaProvisional('Inicio'),
        ),
        GoRoute(
          path: '/explorar',
          builder: (context, state) => pantallaProvisional('Explorar'),
        ),
        GoRoute(
          path: '/buscar',
          builder: (context, state) => pantallaProvisional('Buscar'),
        ),
        GoRoute(
          path: '/negocios',
          builder: (context, state) => const EstablecimientosScreen(),
        ),
        GoRoute(
          path: '/favoritos',
          builder: (context, state) => pantallaProvisional('Favoritos'),
        ),
      ],
    ),

    GoRoute(
      path: '/categoria/:id',
      builder: (context, state) => pantallaProvisional('Listado de platillos'),
    ),

    GoRoute(
      path: '/platillo/:id',
      builder: (context, state) => pantallaProvisional('Detalle del platillo'),
    ),

    GoRoute(
      path: '/negocio/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');

        if (id == null) {
          return pantallaProvisional('Negocio no válido');
        }

        return DetalleEstablecimientoScreen(id: id);
      },
    ),
  ],
);
