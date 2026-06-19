import 'package:flutter/material.dart';

class PantallaEj2 extends StatefulWidget {
  const PantallaEj2({super.key});

  @override
  State<PantallaEj2> createState() => _PantallaEj2State();
}

class _PantallaEj2State extends State<PantallaEj2> {
  final _volumenCtrl = TextEditingController();
  final _tiempoCtrl = TextEditingController();
  final _factorCtrl = TextEditingController();

  void _calcular() {
    final volumen = double.tryParse(_volumenCtrl.text);
    final tiempo = double.tryParse(_tiempoCtrl.text);
    final factor = double.tryParse(_factorCtrl.text);

    if (volumen == null || tiempo == null || factor == null) return;

    if (tiempo == 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: const Text('Error: el tiempo debe ser mayor a 0.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final gotas = (volumen * factor) / (tiempo * 60);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Resultado'),
        content: Text('Gotas/min = ${gotas.toStringAsFixed(2)}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // imagen de fondoo
        Positioned.fill(
          child: Image.asset('assets/fondo.jpg', fit: BoxFit.cover),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Gotas por Minuto (Goteo IV)'),
              const SizedBox(height: 16),
              TextField(
                controller: _volumenCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Volumen a infundir (mL)',
                  hintText: 'Ej: 500',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _tiempoCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Tiempo (horas)',
                  hintText: 'Ej: 8',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _factorCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Factor de goteo (gotas/mL)',
                  hintText: 'Ej: 20',
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _calcular,
                child: const Text('Calcular'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
