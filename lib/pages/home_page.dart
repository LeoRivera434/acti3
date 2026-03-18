import 'package:flutter/material.dart';
import '../drawer_menu.dart'; // Importamos el menú lateral

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El AppBar mantiene el botón para abrir el Drawer
      appBar: AppBar(
        title: const Text('Perfumería Luxury'),
        centerTitle: true,
      ),
      drawer: const DrawerMenu(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Imagen central de 200x200 desde GitHub
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.amber, width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: Image.network(
                  'https://raw.githubusercontent.com/LeoRivera434/imagenes/refs/heads/main/logo.jpg',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                  // Mientras carga la imagen
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return const SizedBox(
                      width: 200,
                      height: 200,
                      child: Center(child: CircularProgressIndicator(color: Colors.amber)),
                    );
                  },
                  // Si falla el enlace de GitHub
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 200,
                    height: 200,
                    color: Colors.grey[900],
                    child: const Icon(Icons.store, color: Colors.amber, size: 80),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              'Bienvenido a Luxury',
              style: TextStyle(
                fontSize: 28, 
                fontWeight: FontWeight.bold, 
                color: Colors.white,
                letterSpacing: 2.0,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'La esencia de la elegancia',
              style: TextStyle(
                fontSize: 16, 
                fontStyle: FontStyle.italic, 
                color: Colors.amber
              ),
            ),
          ],
        ),
      ),
    );
  }
}