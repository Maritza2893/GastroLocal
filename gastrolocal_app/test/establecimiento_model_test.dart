import 'package:flutter_test/flutter_test.dart';

import 'package:gastrolocal_app/lib/features/establecimiento/models/establecimiento.dart;

void main() {
  test('Convierte JSON en Establecimiento', () {
    final json = {
      'id': 1,
      'nombre': 'Café Aroma',
      'tipo': 'Cafeterías',
      'descripcion': 'Cafetería local',
      'direccion': 'Dirección de ejemplo',
      'horario': '10:00 a 20:00',
      'whatsapp': '',
      'imagen': '',
    };

    final negocio =
        Establecimiento.fromJson(json);

    expect(negocio.id, 1);
    expect(negocio.nombre, 'Café Aroma');
    expect(negocio.tipo, 'Cafeterías');
  });
}