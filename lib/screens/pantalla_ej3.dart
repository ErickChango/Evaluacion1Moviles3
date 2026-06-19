import 'package:flutter/material.dart';

class PantallaEj3 extends StatefulWidget {
  const PantallaEj3({super.key});

  @override
  State<PantallaEj3> createState() => _PantallaEj3State();
}

class _PantallaEj3State extends State<PantallaEj3> {
  final _profCtrl = TextEditingController();
  final _densCtrl = TextEditingController();
  final _gravCtrl = TextEditingController();

  void _calcular() {
    final prof = double.tryParse(_profCtrl.text);
    // Densidad opcional → por defecto agua = 1000 kg/m³
    final dens = double.tryParse(_densCtrl.text) ?? 1000.0;
    // Gravedad opcional → por defecto 9.8 m/s²
    final grav = double.tryParse(_gravCtrl.text) ?? 9.8;

    if (prof == null) return;

    // Si la profundidad es negativa → alert
    if (prof < 0) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: const Text('La profundidad no puede ser negativa'),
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

    // Fórmula: P = densidad * gravedad * profundidad
    final presion = dens * grav * prof;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Resultado'),
        content: Text('P = ${presion.toStringAsFixed(2)} Pa'),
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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Presión en un Líquido'),
          const SizedBox(height: 16),
          // Profundidad
          TextField(
            controller: _profCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Profundidad (metros)',
              hintText: 'Ej: 10',
            ),
          ),
          const SizedBox(height: 12),
          // Densidad opcional
          TextField(
            controller: _densCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Densidad (kg/m³) — opcional',
              hintText: 'Por defecto: 1000',
            ),
          ),
          const SizedBox(height: 12),
          // Gravedad opcional
          TextField(
            controller: _gravCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Gravedad (m/s²) — opcional',
              hintText: 'Por defecto: 9.8',
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _calcular,
            child: const Text('Calcular'),
          ),
        ],
      ),
    );
  }
}
