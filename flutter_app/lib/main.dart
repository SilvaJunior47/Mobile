import 'package:flutter/material.dart';
// REMOVIDA A IMPORTAÇÃO: import 'package:google_fonts/google_fonts.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD Clientes e Produtos',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // REMOVIDO: textTheme: GoogleFonts.robotoTextTheme(...)
        primarySwatch: Colors.indigo,
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
