import 'package:material_ui/material_ui.dart';

/// Espaciados globales para no escribir números sueltos en las pantallas.
class AppSpacing {
  static const double s = 8;
  static const double m = 16;
  static const double l = 24;
}

/// Tema global de la app: colores, tipografía y fondo, en un único sitio.
class AppTheme {
  static const Color primary = Color(0xFF2E7D32);
  static const Color background = Color(0xFFF4F8F1);

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: primary),
        scaffoldBackgroundColor: background,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          bodyMedium: TextStyle(fontSize: 16),
        ),
      );
}