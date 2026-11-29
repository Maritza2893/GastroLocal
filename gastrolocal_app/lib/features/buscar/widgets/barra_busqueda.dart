import 'package:flutter/material.dart';

class BarraBusqueda extends StatelessWidget {
  final ValueChanged<String> onChanged;

  const BarraBusqueda({
    super.key,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: onChanged,
      decoration: const InputDecoration(
        hintText: 'Buscar platillos...',
        prefixIcon: Icon(Icons.search),
      ),
    );
  }
}