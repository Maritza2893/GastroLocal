import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../models/establecimiento.dart';
import '../../../shared/widgets/foto.dart';

class TarjetaEstablecimiento extends StatelessWidget {
  final Establecimiento e;
  const TarjetaEstablecimiento(this.e, {super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: ListTile(
      contentPadding: const EdgeInsets.all(10),
      leading: Foto(e.imagen, width: 65, height: 65),
      title: Text(e.nombre),
      subtitle: Text('${e.tipo}\n${e.direccion}'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push('/negocio/${e.id}'),
    ),
  );
}
