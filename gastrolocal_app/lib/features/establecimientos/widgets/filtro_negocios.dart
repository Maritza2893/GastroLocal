import 'package:flutter/material.dart';

class FiltroNegocios extends StatelessWidget {
  final String seleccionado;
  final ValueChanged<String> onChanged;

  const FiltroNegocios({
    super.key,
    required this.seleccionado,
    required this.onChanged,
  });

  static const tipos = [
    'Todos',
    'Restaurantes',
    'Cocinas económicas',
    'Cafeterías',
    'Emprendimientos',
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: tipos.map((tipo) {
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(tipo),
              selected: seleccionado == tipo,
              onSelected: (_) => onChanged(tipo),
            ),
          );
        }).toList(),
      ),
    );
  }
}