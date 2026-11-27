
import 'package:flutter/material.dart';
import 'telas/login_page.dart';

void main() {
  runApp(const MinhaAgendaApp());
}

class MinhaAgendaApp extends StatelessWidget {
  const MinhaAgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const roxoPrincipal = Color(0xFF9575CD);
    const roxoEscuro = Color(0xFF594B70);
    const fundo = Color(0xFFF8F5FC);

    return MaterialApp(
      title: 'Minha Agenda',
      debugShowCheckedModeBanner: false,

      // Define o tema visual do aplicativo.
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: fundo,

        colorScheme: ColorScheme.fromSeed(
          seedColor: roxoPrincipal,
          primary: roxoPrincipal,
          secondary: const Color(0xFFC8B5E8),
          surface: Colors.white,
        ),

        // Padroniza os campos de texto.
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF8F5FC),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          hintStyle: const TextStyle(
            color: Color(0xFFB3A8C1),
            fontSize: 14,
          ),
          labelStyle: const TextStyle(
            color: roxoEscuro,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: Color(0xFFEDE5F8),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(
              color: roxoPrincipal,
              width: 1.5,
            ),
          ),
        ),

        // Padroniza os botões principais.
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: roxoPrincipal,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(
              horizontal: 22,
              vertical: 15,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),

        // Padroniza os cartões.
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          shadowColor: roxoPrincipal.withValues(alpha: 0.08),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),

        // Padroniza as barras superiores.
        appBarTheme: const AppBarTheme(
          backgroundColor: fundo,
          foregroundColor: roxoEscuro,
          elevation: 0,
          centerTitle: false,
          surfaceTintColor: Colors.transparent,
        ),

        // Define a aparência das caixas de seleção.
        checkboxTheme: CheckboxThemeData(
          fillColor: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return roxoPrincipal;
            }
            return Colors.transparent;
          }),
          side: const BorderSide(
            color: Color(0xFFC8B5E8),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
          ),
        ),

        // Define a aparência dos diálogos.
        dialogTheme: DialogThemeData(
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
        ),

        // Define a cor dos indicadores de progresso.
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: roxoPrincipal,
        ),
      ),

      home: const LoginPage(),
    );
  }
}
