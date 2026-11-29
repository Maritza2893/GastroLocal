import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/theme/app_colors.dart';

class BotonWhatsapp extends StatelessWidget {
  final String numero;

  const BotonWhatsapp({
    super.key,
    required this.numero,
  });

  Future<void> abrirWhatsapp(BuildContext context) async {
    final telefono = numero.replaceAll(
      RegExp(r'[^0-9]'),
      '',
    );

    if (telefono.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Este establecimiento no tiene un número de contacto.',
          ),
        ),
      );
      return;
    }

    final uri = Uri.parse('https://wa.me/$telefono');

    try {
      final abierto = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!abierto && context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo abrir WhatsApp.'),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contacto no disponible.'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 44,

      child: FilledButton.icon(
        onPressed: () => abrirWhatsapp(context),

        style: FilledButton.styleFrom(
          backgroundColor: AppColors.whatsapp,
          foregroundColor: AppColors.white,
          elevation: 0,

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),

          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),

        icon: const Icon(
          Icons.chat,
          size: 20,
          color: AppColors.white,
        ),

        label: const Text(
          'Contactar por WhatsApp',
        ),
      ),
    );
  }
}