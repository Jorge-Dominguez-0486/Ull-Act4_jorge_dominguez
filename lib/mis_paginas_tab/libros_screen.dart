import 'package:flutter/material.dart';

class LibrosScreen extends StatelessWidget {
  const LibrosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Libros de Estudio y Teología', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Image.network(
            'https://raw.githubusercontent.com/Jorge-Dominguez-0486/imagenes-para-flutter-6J-11-02-2026/refs/heads/main/libros-cristianos-2017.jpg',
            height: 250,
            errorBuilder: (context, error, stackTrace) => const Icon(Icons.broken_image, size: 100),
          ),
        ],
      ),
    );
  }
}