import 'package:flutter/material.dart';
import 'pages/explorar_page.dart';
import 'pages/mi_lista_page.dart';
import 'pages/membresias_page.dart';
import 'pages/configuracion_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Crunchyroll',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white),
          titleLarge: TextStyle(color: Colors.orange),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ExplorarPage(),
        '/explorar': (context) => const ExplorarPage(),
        '/milista': (context) => const MiListaPage(),
        '/membresias': (context) => const MembresiasPage(),
        '/configuracion': (context) => const ConfiguracionPage(),
      },
    );
  }
}

// Drawer personalizado para reutilizar
class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2A2A2A),
              Color(0xFF1A1A1A),
            ],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            // Header con avatar y datos de la empresa
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.orange,
                    Color(0xFFFF6B00),
                  ],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      // Avatar de Crunchyroll
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 30,
                        child: ClipOval(
                          child: Image.network(
                            'https://raw.githubusercontent.com/MunizSalinasVictor/Imagenes-para-flutter-6toI-11-feb-2026/refs/heads/main/Crunchyroll_Logo.png',
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: Colors.grey,
                                child: const Icon(Icons.broken_image, color: Colors.orange),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Nombre empresa
                      const Expanded(
                        child: Text(
                          'Crunchyroll',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  // Dirección
                  const Text(
                    '25 Madison Ave., Nueva York, NY 10010',
                    style: TextStyle(fontSize: 10, color: Colors.white),
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  // Teléfono
                  const Row(
                    children: [
                      Icon(Icons.phone, size: 12, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        '1-888-555-0123',
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 5),
                  // Correo
                  const Row(
                    children: [
                      Icon(Icons.email, size: 12, color: Colors.white),
                      SizedBox(width: 5),
                      Text(
                        'support@crunchyroll.com',
                        style: TextStyle(fontSize: 10, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Opción Explorar
            ListTile(
              leading: const Icon(Icons.explore, color: Colors.orange),
              title: const Text(
                'Explorar',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/explorar');
              },
            ),
            
            // Opción Mi Lista
            ListTile(
              leading: const Icon(Icons.list, color: Colors.orange),
              title: const Text(
                'Mi Lista',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/milista');
              },
            ),
            
            // Opción Membresías
            ListTile(
              leading: const Icon(Icons.card_membership, color: Colors.orange),
              title: const Text(
                'Membresías',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/membresias');
              },
            ),
            
            // Opción Configuración
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.orange),
              title: const Text(
                'Configuración',
                style: TextStyle(color: Colors.white),
              ),
              onTap: () {
                Navigator.pushReplacementNamed(context, '/configuracion');
              },
            ),
          ],
        ),
      ),
    );
  }
}