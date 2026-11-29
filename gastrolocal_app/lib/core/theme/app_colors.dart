import 'package:flutter/material.dart';

abstract final class AppColors {
  // Colores principales
  static const primary = Color(0xFFB54834);
  static const secondary = Color(0xFFF2E1D7);
  static const tertiary = Color(0xFF647B4D);

  // Fondos
  static const background = Color(0xFFFAF5EF);
  static const surface = Color(0xFFFFFFFF);
  static const card = Color(0xFFFFF0ED);

  // Textos
  static const textPrimary = Color(0xFF382C26);
  static const textSecondary = Color(0xFF594D46);

  // Bordes
  static const border = Color(0xFFD6C8C0);

  // Selecciones
  static const selected = Color(0xFFF2E1D7);
  static const chipSelected = Color(0xFFFFDAD2);

  // Navegación
  static const navigation = Color(0xFFFFFFFF);
  static const navigationIcon = Color(0xFF594D46);

  // Botones
  static const whatsapp = Color(0xFF647B4D);
  static const white = Color(0xFFFFFFFF);

  // Favoritos y precios
  static const favorite = primary;
  static const price = primary;

  // Estados
  static const error = Color(0xFFB3261E);
}