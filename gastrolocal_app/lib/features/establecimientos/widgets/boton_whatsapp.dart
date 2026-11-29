import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/theme/app_colors.dart';

class BotonWhatsapp extends StatelessWidget {
  final String numero;

  const BotonWhatsapp({
    super.key,
    required this.numero,
  });

  Future<void> abrirWhatsapp(
    BuildContext context,
  ) async {
    final telefono = numero.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    final uri = Uri.parse(
      'https://wa.me/$telefono',
    );

    try {
      final abierto = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!abierto && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir WhatsApp'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contacto no disponible'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.tertiary,
      ),
      onPressed: numero.trim().isEmpty
          ? null
          : () => abrirWhatsapp(context),
      icon: const Icon(Icons.chat_outlined),
      label: const Text('Contactar por WhatsApp'),
    );
  }
}