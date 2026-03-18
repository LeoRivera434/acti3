import 'package:flutter/material.dart';
import 'drawer_menu.dart';
import 'pages/home_page.dart';
import 'pages/proveedores.dart';
import 'pages/empleados.dart';
import 'pages/perfumes.dart';
import 'pages/contacto.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Perfumería Elite',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 253, 253), // Fondo negro global
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/proveedores': (context) => const ProveedoresPage(),
        '/empleados': (context) => const EmpleadosPage(),
        '/perfumes': (context) => const PerfumesPage(),
        '/contacto': (context) => const ContactoPage(),
      },
    );
  }
}