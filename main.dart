import 'package:flutter/material.dart';
import 'login_page.dart';

void main() {
  runApp(const MeuAppTarefas());
}

class MeuAppTarefas extends StatelessWidget {
  const MeuAppTarefas({super.key});

  @override
  Widget build(BuildContext context) {
    // cores principais do app
    const Color azulBebe = Color(0xFFB3E5FC);
    const Color roxo = Color(0xFF7E57C2);

    return MaterialApp(
      title: 'Minhas Tarefas Diárias',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: roxo,
        scaffoldBackgroundColor: azulBebe,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF7E57C2),
          foregroundColor: Colors.white,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: roxo,
          foregroundColor: Colors.white,
        ),
        colorScheme: const ColorScheme.light(
          primary: roxo,
          secondary: roxo,
        ),
      ),
      home: LoginPage(),
    );
  }
}
