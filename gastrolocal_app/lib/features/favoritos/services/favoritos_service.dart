import 'package:shared_preferences/shared_preferences.dart';

class FavoritosService {
  static const clave = 'platillos_favoritos';

  Future<Set<int>> cargar() async {
    final prefs =
        await SharedPreferences.getInstance();

    final valores =
        prefs.getStringList(clave) ?? [];

    return valores
        .map(int.tryParse)
        .whereType<int>()
        .toSet();
  }

  Future<void> guardar(Set<int> ids) async {
    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setStringList(
      clave,
      ids.map((id) => id.toString()).toList(),
    );
  }
}