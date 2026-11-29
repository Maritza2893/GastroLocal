import 'package:flutter/material.dart';

import '../../../core/states/estado_carga.dart';

import '../../categorias/models/categoria.dart';
import '../../platillos/models/platillo.dart';
import '../../establecimientos/models/establecimiento.dart';

import '../repositories/catalogo_repository.dart';

class CatalogoProvider extends ChangeNotifier {
  final CatalogoRepository repository;

  CatalogoProvider(this.repository);

  EstadoCarga estado = EstadoCarga.inicial;

  String error = '';

  List<Categoria> categorias = [];

  List<Platillo> platillos = [];

  List<Establecimiento> establecimientos = [];

  Future<void> cargar() async {
    estado = EstadoCarga.carga;
    error = '';
    notifyListeners();

    try {
      final catalogo = await repository.obtenerCatalogo();

      categorias = catalogo.categorias;
      platillos = catalogo.platillos;
      establecimientos = catalogo.establecimientos;

      estado =
          categorias.isEmpty && platillos.isEmpty && establecimientos.isEmpty
          ? EstadoCarga.vacio
          : EstadoCarga.exito;
    } catch (e) {
      error = 'No fue posible cargar el catálogo';
      estado = EstadoCarga.error;
    }

    notifyListeners();
  }

  String nombreEstablecimiento(int id) {
    for (final negocio in establecimientos) {
      if (negocio.id == id) {
        return negocio.nombre;
      }
    }

    return 'Establecimiento no disponible';
  }

  List<Platillo> platillosPorCategoria(int id) {
    return platillos.where((p) => p.categoriaId == id).toList();
  }

  List<Platillo> platillosPorEstablecimiento(int id) {
    return platillos.where((p) => p.establecimientoId == id).toList();
  }

  Platillo? buscarPlatillo(int id) {
    for (final platillo in platillos) {
      if (platillo.id == id) {
        return platillo;
      }
    }

    return null;
  }

  Establecimiento? buscarEstablecimiento(int id) {
    for (final negocio in establecimientos) {
      if (negocio.id == id) {
        return negocio;
      }
    }

    return null;
  }
}
