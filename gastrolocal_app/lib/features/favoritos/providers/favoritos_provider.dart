import 'package:flutter/material.dart';

import '../services/favoritos_service.dart';

class FavoritosProvider extends ChangeNotifier {
  final FavoritosService service;

  FavoritosProvider(this.service);

  Set<int> _ids = {};

  bool listo = false;

  Set<int> get ids => Set.unmodifiable(_ids);

  bool esFavorito(int id) {
    return _ids.contains(id);
  }

  Future<void> cargar() async {
    try {
      _ids = await service.cargar();
      listo = true;
    } finally {
      notifyListeners();
    }
  }

  Future<void> alternar(int id) async {
    if (!listo) return;

    final anteriores = Set<int>.from(_ids);

    if (_ids.contains(id)) {
      _ids.remove(id);
    } else {
      _ids.add(id);
    }

    notifyListeners();

    try {
      await service.guardar(_ids);
    } catch (_) {
      _ids = anteriores;
      notifyListeners();
      rethrow;
    }
  }
}