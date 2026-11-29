import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Navegación global
import '../../shared/widgets/barra_navegacion.dart';

// Splash
import '../../features/splash/screens/splash_screen.dart';

// Inicio
import '../../features/inicio/screens/inicio_screen.dart';

// Categorías
import '../../features/categorias/screens/explorar_screen.dart';

// Platillos
import '../../features/platillos/screens/listado_platillos_screen.dart';
import '../../features/platillos/screens/detalle_platillo_screen.dart';

// Establecimientos
import '../../features/establecimientos/screens/establecimientos_screen.dart';
import '../../features/establecimientos/screens/detalle_establecimiento_screen.dart';

// Buscar
import '../../features/buscar/screens/buscar_screen.dart';

// Favoritos
import '../../features/favoritos/screens/favoritos_screen.dart';

Widget pantallaError(String mensaje) {
  return Scaffold(
    appBar: AppBar(
      title: const Text('GastroLocal'),
    ),
    body: Center(
      child: Text(mensaje),
    ),
  );
}

final router = GoRouter(
  initialLocation: '/',

  errorBuilder: (context, state) {
    return pantallaError('Página no encontrada');
  },

  routes: [
    // Pantalla Splash
    GoRoute(
      path: '/',
      builder: (context, state) =>
          const SplashScreen(),
    ),

    // Pantallas con navegación inferior
    ShellRoute(
      builder: (context, state, child) {
        return BarraNavegacion(
          child: child,
        );
      },

      routes: [
        // Inicio
        GoRoute(
          path: '/inicio',
          builder: (context, state) =>
              const InicioScreen(),
        ),

        // Explorar categorías
        GoRoute(
          path: '/explorar',
          builder: (context, state) =>
              const ExplorarScreen(),
        ),

        // Buscar platillos
        GoRoute(
          path: '/buscar',
          builder: (context, state) =>
              const BuscarScreen(),
        ),

        // Establecimientos
        GoRoute(
          path: '/negocios',
          builder: (context, state) =>
              const EstablecimientosScreen(),
        ),

        // Favoritos
        GoRoute(
          path: '/favoritos',
          builder: (context, state) =>
              const FavoritosScreen(),
        ),
      ],
    ),

    // Listado de platillos por categoría
    GoRoute(
      path: '/categoria/:id',
      builder: (context, state) {
        final id = int.tryParse(
          state.pathParameters['id'] ?? '',
        );

        if (id == null || id <= 0) {
          return pantallaError('Categoría no válida');
        }

        return ListadoPlatillosScreen(
          id: id,
        );
      },
    ),

    // Detalle del platillo
    GoRoute(
      path: '/platillo/:id',
      builder: (context, state) {
        final id = int.tryParse(
          state.pathParameters['id'] ?? '',
        );

        if (id == null || id <= 0) {
          return pantallaError('Platillo no válido');
        }

        return DetallePlatilloScreen(
          id: id,
        );
      },
    ),

    // Detalle del establecimiento
    GoRoute(
      path: '/negocio/:id',
      builder: (context, state) {
        final id = int.tryParse(
          state.pathParameters['id'] ?? '',
        );

        if (id == null || id <= 0) {
          return pantallaError(
            'Establecimiento no válido',
          );
        }

        return DetalleEstablecimientoScreen(
          id: id,
        );
      },
    ),
  ],
);