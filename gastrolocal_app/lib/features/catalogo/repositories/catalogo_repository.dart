import '../../categorias/models/categoria.dart';
import '../../platillos/models/platillo.dart';
import '../../establecimientos/models/establecimiento.dart';

import '../services/api_service.dart';

class CatalogoRepository {
  final ApiService apiService;

  CatalogoRepository(this.apiService);

  Future<
    ({
      List<Categoria> categorias,
      List<Platillo> platillos,
      List<Establecimiento> establecimientos,
    })
  >
  obtenerCatalogo() async {
    final json = await apiService.obtenerCatalogo();

    final categorias = (json['categorias'] as List)
        .map((item) => Categoria.fromJson(Map<String, dynamic>.from(item)))
        .toList();

    final platillos = (json['platillos'] as List)
        .map((item) => Platillo.fromJson(Map<String, dynamic>.from(item)))
        .toList();

    final establecimientos = (json['establecimientos'] as List)
        .map(
          (item) => Establecimiento.fromJson(Map<String, dynamic>.from(item)),
        )
        .toList();

    return (
      categorias: categorias,
      platillos: platillos,
      establecimientos: establecimientos,
    );
  }
}
