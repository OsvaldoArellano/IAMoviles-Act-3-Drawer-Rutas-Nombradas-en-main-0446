import 'package:flutter/material.dart';
import 'LasPaginas/hojas.dart';
import 'LasPaginas/fichas.dart';
import 'LasPaginas/geometria.dart';
import 'LasPaginas/acuarelas.dart';

void main() => runApp(const MiPapeleria());

class MiPapeleria extends StatelessWidget {
  const MiPapeleria({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'La Casita de Papel',
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5), // Gris muy claro
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HojasPage(), // Página inicial por defecto
        '/fichas': (context) => const FichasPage(),
        '/geometria': (context) => const GeometriaPage(),
        '/acuarelas': (context) => const AcuarelasPage(),
      },
    );
  }
}

// Widget personalizado para el Drawer (reutilizable)
class MenuLateral extends StatelessWidget {
  const MenuLateral({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.red),
            currentAccountPicture: Padding(
              padding: const EdgeInsets.only(bottom: 15.0), // Ajusta este valor según el espacio que desees
              child: const CircleAvatar(
                backgroundImage: NetworkImage('https://raw.githubusercontent.com/OsvaldoArellano/Imagenes-para-flutter-6-J-11-febrero-2026/refs/heads/main/logo.png'),
              ),
            ),
            accountName: const Text(
              'La Casita de Papel', 
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18) // Un poco más grande para que luzca mejor
            ),
            accountEmail: const Text(
              "casita.papel@gmail.com\nTel: 656 246 8800\nCalle Nueva Zelanda No. 7870", 
              style: TextStyle(fontSize: 12)
            ),
          ),
          _crearItem(context, Icons.description, 'Paquete de Hojas', '/'),
          _crearItem(context, Icons.grid_view, 'Juego de Fichas', '/fichas'),
          _crearItem(context, Icons.architecture, 'Juego Geométrico', '/geometria'),
          _crearItem(context, Icons.palette, 'Set de Acuarelas', '/acuarelas'),
        ],
      ),
    );
  }

  ListTile _crearItem(BuildContext context, IconData icono, String nombre, String ruta) {
    return ListTile(
      leading: Icon(icono, color: Colors.red),
      title: Text(nombre),
      onTap: () {
        Navigator.pushReplacementNamed(context, ruta);
      },
    );
  }
}