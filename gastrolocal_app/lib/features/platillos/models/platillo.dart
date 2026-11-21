class Platillo {
  final int id;
  final String nombre;
  final String descripcion;
  final double precio;
  final String imagen;
  final int categoriaId;
  final int establecimientoId;

  const Platillo({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.imagen,
    required this.categoriaId,
    required this.establecimientoId,
  });

  factory Platillo.fromJson(
    Map<String, dynamic> json,
  ) {
    return Platillo(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      descripcion: json['descripcion'] as String? ?? '',
      precio: (json['precio'] as num).toDouble(),
      imagen: json['imagen'] as String? ?? '',
      categoriaId: (json['categoriaId'] as num).toInt(),
      establecimientoId:
          (json['establecimientoId'] as num).toInt(),
    );
  }
}
