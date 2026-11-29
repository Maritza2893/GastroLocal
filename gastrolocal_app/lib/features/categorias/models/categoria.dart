class Categoria {
  final int id;
  final String nombre;
  final String imagen;

  const Categoria({
    required this.id,
    required this.nombre,
    required this.imagen,
  });

  factory Categoria.fromJson(
    Map<String, dynamic> json,
  ) {
    return Categoria(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      imagen: json['imagen'] as String? ?? '',
    );
  }
}