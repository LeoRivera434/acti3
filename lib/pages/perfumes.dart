import 'package:flutter/material.dart';
import '../drawer_menu.dart'; // Importamos el menú lateral para que aparezca

class PerfumesPage extends StatelessWidget {
  const PerfumesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El fondo negro se hereda del tema definido en main.dart
      appBar: AppBar(
        title: const Text('Catálogo de Perfumes'),
        centerTitle: true,
      ),
      drawer: const DrawerMenu(), // Llamada al widget del menú
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Contenedor para darle un borde sutil a la imagen de GitHub
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.amber.withOpacity(0.5), width: 2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  'https://raw.githubusercontent.com/LeoRivera434/imagenes/refs/heads/main/perfumm.jpg', 
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  // Indicador de carga mientras baja de GitHub
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      width: 200,
                      height: 200,
                      child: Center(child: CircularProgressIndicator(color: Colors.amber)),
                    );
                  },
                  // Error por si el link de GitHub falla
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[900],
                    child: const Icon(Icons.opacity, color: Colors.amber, size: 50),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Fragancias Exclusivas',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.amber, // Color oro para el estilo luxury
                letterSpacing: 1.2,
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40, vertical: 10),
              child: Text(
                'Explora nuestra colección de esencias importadas y aromas de autor.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}