import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Diseño global
import 'core/theme/app_theme.dart';

// Navegación
import 'core/routers/app_routers.dart';

// Catálogo
import 'features/catalogo/providers/catalogo_provider.dart';
import 'features/catalogo/repositories/catalogo_repository.dart';
import 'features/catalogo/services/api_service.dart';

// Favoritos
import 'features/favoritos/providers/favoritos_provider.dart';
import 'features/favoritos/services/favoritos_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => CatalogoProvider(
            CatalogoRepository(
              ApiService(),
            ),
          )..cargar(),
        ),

        ChangeNotifierProvider(
          create: (_) => FavoritosProvider(
            FavoritosService(),
          )..cargar(),
        ),
      ],

      child: MaterialApp.router(
        title: 'GastroLocal',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        routerConfig: router,
      ),
    ),
  );
}