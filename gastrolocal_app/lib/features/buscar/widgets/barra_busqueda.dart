import 'package:flutter/material.dart';

class BarraBusqueda extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  const BarraBusqueda({
    super.key,
    required this.controller,
    required this.onChanged,
  });
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    decoration: const InputDecoration(
      prefixIcon: Icon(Icons.search),
      hintText: 'Buscar platillo...',
    ),
  );
}
