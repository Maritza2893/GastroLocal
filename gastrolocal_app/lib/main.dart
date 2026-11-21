import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'providers/catalogo_provider.dart';
import 'providers/favoritos_provider.dart';
import 'repositories/catalogo_repository.dart';
import 'services/api_service.dart';
import 'services/favoritos_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) =>
              CatalogoProvider(
                CatalogoRepository(
                  ApiService()))..cargar(),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoritosProvider(
            FavoritosService())..cargar(),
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
