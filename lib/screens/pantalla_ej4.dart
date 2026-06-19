import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PantallaEj4 extends StatefulWidget {
  const PantallaEj4({super.key});

  @override
  State<PantallaEj4> createState() => _PantallaEj4State();
}

class _PantallaEj4State extends State<PantallaEj4> {
  List _platillos = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarDatos();
  }

  Future<void> _cargarDatos() async {
    final url = Uri.parse('https://jritsqmet.github.io/web-api/menu2.json');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        _platillos = data['platillos'];
        _cargando = false;
      });
    }
  }

  void _mostrarDetalle(Map platillo) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(platillo['nombre'] ?? ''),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen
              if (platillo['imagen'] != null)
                Image.network(
                  platillo['imagen'],
                  height: 150,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, e, s) =>
                      const Icon(Icons.restaurant, size: 60),
                ),
              const SizedBox(height: 8),
              // Región
              Text('Región: ${platillo['region'] ?? 'N/A'}'),
              // Precio
              Text('Precio: \$${platillo['precio']?['real'] ?? 'N/A'}'),
              // Descripción
              Text('Descripción: ${platillo['descripcion'] ?? 'N/A'}'),
            ],
          ),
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
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.builder(
      itemCount: _platillos.length,
      itemBuilder: (context, i) {
        final platillo = _platillos[i] as Map;
        return ListTile(
          // Imagen
          leading: platillo['imagen'] != null
              ? Image.network(
                  platillo['imagen'],
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (_, e, s) => const Icon(Icons.restaurant),
                )
              : const Icon(Icons.restaurant),
          // Nombre
          title: Text(platillo['nombre'] ?? 'Sin nombre'),
          // Ver detalle
          subtitle: GestureDetector(
            onTap: () => _mostrarDetalle(platillo),
            child: const Text('Ver detalle'),
          ),
        );
      },
    );
  }
}
