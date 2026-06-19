import 'package:flutter/material.dart';
import 'screens/pantalla_ej1.dart';
import 'screens/pantalla_ej2.dart';
import 'screens/pantalla_ej3.dart';
import 'screens/pantalla_ej4.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _tab = 0;

  final List<Widget> _pantallas = const [
    PantallaEj1(), // Pregunta 1 - PAM
    PantallaEj2(), // Pregunta 2 - Goteo IV
    PantallaEj3(), // Pregunta 3 - Presión en líquido
    PantallaEj4(), // Pregunta 4 - Lista comida
  ];

  void _mostrarInfo() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ejercicios de Programación'),
        content: const Text(
          'Programador: Juan Paz\nCarrera: Desarrollo de Software',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Evaluación Parcial 1'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: _mostrarInfo,
          ),
        ],
      ),
      body: _pantallas[_tab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'PAM'),
          BottomNavigationBarItem(icon: Icon(Icons.water_drop), label: 'Goteo'),
          BottomNavigationBarItem(icon: Icon(Icons.waves), label: 'Presión'),
          BottomNavigationBarItem(icon: Icon(Icons.restaurant_menu), label: 'Comida'),
        ],
      ),
    );
  }
}
