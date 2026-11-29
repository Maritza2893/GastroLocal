import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ).copyWith(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      tertiary: AppColors.tertiary,
      surface: AppColors.surface,
      onPrimary: AppColors.white,
      onSurface: AppColors.textPrimary,
      error: AppColors.error,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,

      // Fondo general
      scaffoldBackgroundColor: AppColors.background,

      // Tipografía general
      fontFamily: GoogleFonts.inter().fontFamily,

      // Estilos de texto
      textTheme: TextTheme(
        displayLarge: GoogleFonts.poppins(
          fontSize: 44,
          fontWeight: FontWeight.bold,
          color: AppColors.textPrimary,
        ),

        headlineLarge: GoogleFonts.poppins(
          fontSize: 30,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),

        headlineMedium: GoogleFonts.poppins(
          fontSize: 26,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),

        headlineSmall: GoogleFonts.inter(
          fontSize: 28,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),

        titleLarge: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),

        titleMedium: GoogleFonts.inter(
          fontSize: 17,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),

        titleSmall: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w500,
          color: AppColors.textPrimary,
        ),

        bodyLarge: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.textPrimary,
        ),

        bodyMedium: GoogleFonts.inter(
          fontSize: 14,
          color: AppColors.textPrimary,
        ),

        bodySmall: GoogleFonts.inter(
          fontSize: 12,
          color: AppColors.textSecondary,
        ),

        labelLarge: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),

      // Encabezados de pantallas
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        toolbarHeight: 60,

        titleTextStyle: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),

        iconTheme: const IconThemeData(
          color: AppColors.textPrimary,
          size: 24,
        ),
      ),

      // Tarjetas
      cardTheme: CardThemeData(
        color: AppColors.card,
        surfaceTintColor: Colors.transparent,
        elevation: 2,
        shadowColor: Colors.black26,

        margin: const EdgeInsets.only(bottom: 8),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),

        clipBehavior: Clip.antiAlias,
      ),

      // Botones principales
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,

          minimumSize: const Size(0, 44),

          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 12,
          ),

          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
      ),

      // Campos de búsqueda
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,

        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),

        hintStyle: GoogleFonts.inter(
          fontSize: 16,
          color: AppColors.textSecondary,
        ),

        prefixIconColor: AppColors.textSecondary,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.textSecondary,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.textSecondary,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
      ),

      // Filtros de establecimientos
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.white,
        selectedColor: AppColors.chipSelected,
        checkmarkColor: AppColors.textPrimary,

        labelStyle: GoogleFonts.inter(
          fontSize: 15,
          color: AppColors.textPrimary,
        ),

        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),

        side: const BorderSide(
          color: AppColors.border,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),

      // Barra de navegación inferior
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.navigation,
        indicatorColor: AppColors.selected,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        height: 80,

        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) {
            return GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: states.contains(WidgetState.selected)
                  ? AppColors.textPrimary
                  : AppColors.textSecondary,
            );
          },
        ),

        iconTheme: WidgetStateProperty.resolveWith(
          (states) {
            return IconThemeData(
              size: 25,
              color: states.contains(WidgetState.selected)
                  ? AppColors.textPrimary
                  : AppColors.navigationIcon,
            );
          },
        ),
      ),

      // Iconos generales
      iconTheme: const IconThemeData(
        color: AppColors.textSecondary,
        size: 24,
      ),

      // Indicadores de carga
      progressIndicatorTheme:
          const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),

      // Separadores
      dividerTheme: const DividerThemeData(
        color: AppColors.border,
        thickness: 1,
      ),
    );
  }
}