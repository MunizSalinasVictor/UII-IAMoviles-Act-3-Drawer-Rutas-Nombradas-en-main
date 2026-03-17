import 'package:flutter/material.dart';
import '../main.dart';

class MembresiasPage extends StatelessWidget {
  const MembresiasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Membresías',
          style: TextStyle(color: Colors.orange),
        ),
        backgroundColor: const Color(0xFF2A2A2A),
        iconTheme: const IconThemeData(color: Colors.orange),
      ),
      drawer: const CustomDrawer(),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2A2A2A),
              Color(0xFF1A1A1A),
            ],
          ),
        ),
        child: Center(
          child: Image.network(
            'https://raw.githubusercontent.com/MunizSalinasVictor/Imagenes-para-flutter-6toI-11-feb-2026/refs/heads/main/fire%20force.jpg', // Reemplazar con URL de GitHub
            width: 200,
            height: 200,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                width: 200,
                height: 200,
                color: Colors.grey[800],
                child: const Center(
                  child: Text(
                    'Imagen no disponible',
                    style: TextStyle(color: Colors.orange),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}