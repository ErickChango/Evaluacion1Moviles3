import 'package:flutter/material.dart';

class PantallaEj1 extends StatefulWidget {
  const PantallaEj1({super.key});

  @override
  State<PantallaEj1> createState() => _PantallaEj1State();
}

class _PantallaEj1State extends State<PantallaEj1> {
  final _sistolicaCtrl = TextEditingController();
  final _diastolicaCtrl = TextEditingController();

  void _calcular() {
    final sist = double.tryParse(_sistolicaCtrl.text);
    final diast = double.tryParse(_diastolicaCtrl.text);

    if (sist == null || diast == null) return;

    if (sist < diast) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Error'),
          content: const Text('Error: valores inválidos.'),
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

    final pam = diast + (sist - diast) / 3;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Resultado'),
        content: Text('PAM = ${pam.toStringAsFixed(2)} mmHg'),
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
          const Text('Presión Arterial Media (PAM)'),
          const SizedBox(height: 16),
          TextField(
            controller: _sistolicaCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Presión sistólica (mmHg)',
              hintText: 'Ej: 120',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _diastolicaCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Presión diastólica (mmHg)',
              hintText: 'Ej: 80',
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
