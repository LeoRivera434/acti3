import 'package:flutter/material.dart';

class DrawerMenu extends StatelessWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF000000), // Fondo negro
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // --- NUEVO ENCABEZADO SIN RESTRICCIÓN DE ALTURA ---
            Container(
              padding: const EdgeInsets.only(top: 50, left: 20, bottom: 20, right: 20),
              decoration: const BoxDecoration(
                color: Color(0xFF1A1A1A),
                border: Border(bottom: BorderSide(color: Colors.amber, width: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage('https://raw.githubusercontent.com/LeoRivera434/imagenes/refs/heads/main/logo.jpg'),
                  ),
                  const SizedBox(height: 15),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacementNamed(context, '/'),
                    child: Row(
                      children: const [
                        Text('Perfumería Luxury', 
                          style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 20)
                        ),
                        SizedBox(width: 8),
                        Icon(Icons.home, color: Colors.amber, size: 22),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text('Av. Fragancia 123 • Tel: 555-0192', 
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 4),
                  const Text('contacto@luxury.com', 
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),

            // --- OPCIONES DEL MENÚ ---
            const SizedBox(height: 10), // Espacio antes de los items
            _buildItem(context, Icons.local_shipping, 'Proveedores', '/proveedores'),
            _buildItem(context, Icons.badge, 'Empleados', '/empleados'),
            _buildItem(context, Icons.auto_awesome, 'Perfumes', '/perfumes'),
            _buildItem(context, Icons.phone, 'Contacto', '/contacto'),
            
            const Divider(color: Colors.white24, height: 40),
            
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.redAccent),
              title: const Text('Salir de la sección', style: TextStyle(color: Colors.white)),
              onTap: () => Navigator.pushReplacementNamed(context, '/'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(BuildContext context, IconData icon, String title, String route) {
    return ListTile(
      leading: Icon(icon, color: Colors.amber, size: 28),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 18)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 5),
      onTap: () {
        Navigator.pop(context);
        Navigator.pushReplacementNamed(context, route);
      },
    );
  }
}