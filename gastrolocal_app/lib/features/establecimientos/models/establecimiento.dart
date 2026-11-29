class Establecimiento {
  final int id;
  final String nombre;
  final String tipo;
  final String descripcion;
  final String direccion;
  final String horario;
  final String whatsapp;
  final String imagen;

  const Establecimiento({
    required this.id,
    required this.nombre,
    required this.tipo,
    required this.descripcion,
    required this.direccion,
    required this.horario,
    required this.whatsapp,
    required this.imagen,
  });

  factory Establecimiento.fromJson(
    Map<String, dynamic> json,
  ) {
    return Establecimiento(
      id: (json['id'] as num).toInt(),
      nombre: json['nombre'] as String,
      tipo: json['tipo'] as String,
      descripcion: json['descripcion'] as String? ?? '',
      direccion: json['direccion'] as String? ?? '',
      horario: json['horario'] as String? ?? '',
      whatsapp: json['whatsapp'] as String? ?? '',
      imagen: json['imagen'] as String? ?? '',
    );
  }
}