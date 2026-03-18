import 'package:flutter/material.dart';
import '../drawer_menu.dart';

class ProveedoresPage extends StatelessWidget {
  const ProveedoresPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nuestros Proveedores')),
      drawer: const DrawerMenu(), // Menú lateral reutilizado
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen de 200x200 desde GitHub
            Image.network(
              'https://raw.githubusercontent.com/LeoRivera434/imagenes/refs/heads/main/empleado.jpg',
              width: 200,
              height: 200,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 25),
            const Text(
              'Gestión de Proveedores',
              style: TextStyle(fontSize: 22, color: Colors.amber, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}