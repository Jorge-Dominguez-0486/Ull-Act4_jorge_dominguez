import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio_screen.dart';
import 'mis_paginas_tab/biblias_screen.dart';
import 'mis_paginas_tab/libros_screen.dart';
import 'mis_paginas_tab/devocionales_screen.dart';
import 'mis_paginas_tab/perfil_screen.dart';

void main() => runApp(const LibreriaCristianaApp());

class LibreriaCristianaApp extends StatelessWidget {
  const LibreriaCristianaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Librería Cristiana',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E3A8A),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          foregroundColor: Colors.white,
        ),
      ),
      // ¡Aquí están tus rutas! Intactas y listas para usarse.
      initialRoute: '/',
      routes: {
        '/': (context) => const NavegacionPrincipal(),
        '/inicio': (context) => const InicioScreen(),
        '/biblias': (context) => const BibliasScreen(),
        '/libros': (context) => const LibrosScreen(),
        '/devocionales': (context) => const DevocionalesScreen(),
        '/perfil': (context) => const PerfilScreen(),
      },
    );
  }
}

class NavegacionPrincipal extends StatelessWidget {
  const NavegacionPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Librería Digital',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E40AF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        body: Container(
          color: Colors.grey[50], 
          child: const TabBarView(
            children: [
              InicioScreen(),
              BibliasScreen(),
              LibrosScreen(),
              DevocionalesScreen(),
              PerfilScreen(),
            ],
          ),
        ),
        // Tu menú en la parte inferior con estilo premium
        bottomNavigationBar: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF1E40AF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 10,
                offset: Offset(0, -3),
              ),
            ],
          ),
          child: const SafeArea( 
            child: TabBar(
              indicatorColor: Colors.white,
              indicatorWeight: 3,
              indicatorSize: TabBarIndicatorSize.label,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white60,
              labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
              tabs: [
                Tab(icon: Icon(Icons.home_rounded), text: 'Inicio'),
                Tab(icon: Icon(Icons.menu_book_rounded), text: 'Biblias'),
                Tab(icon: Icon(Icons.library_books_rounded), text: 'Libros'),
                Tab(icon: Icon(Icons.favorite_rounded), text: 'Devoción'),
                Tab(icon: Icon(Icons.person_rounded), text: 'Perfil'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}