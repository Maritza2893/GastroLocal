import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class BarraNavegacion extends StatelessWidget {
  final Widget child;

  const BarraNavegacion({super.key, required this.child});

  static const rutas = [
    '/inicio',
    '/explorar',
    '/buscar',
    '/negocios',
    '/favoritos',
  ];

  @override
  Widget build(BuildContext context) {
    final ubicacion = GoRouterState.of(context).uri.path;

    final indice = rutas.indexOf(ubicacion);

    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: indice < 0 ? 0 : indice,
        onDestinationSelected: (index) {
          context.go(rutas[index]);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Inicio',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explorar',
          ),
          NavigationDestination(icon: Icon(Icons.search), label: 'Buscar'),
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store),
            label: 'Negocios',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favoritos',
          ),
        ],
      ),
    );
  }
}
