import 'package:flutter/material.dart';

class FiltroNegocios extends StatelessWidget {
  final String tipo;
  final ValueChanged<String> onChanged;
  const FiltroNegocios({
    super.key,
    required this.tipo,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    children:
        [
              'Todos',
              'Restaurantes',
              'Cocinas económicas',
              'Cafeterías',
              'Emprendimientos',
            ]
            .map(
              (t) => ChoiceChip(
                label: Text(t == 'Cocinas económicas' ? 'Cocinas' : t),
                selected: tipo == t,
                onSelected: (_) => onChanged(t),
              ),
            )
            .toList(),
  );
}
