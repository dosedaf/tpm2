import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class OperasiScreen extends StatefulWidget {
  const OperasiScreen({super.key});

  @override
  State<OperasiScreen> createState() => _OperasiScreenState();
}

class _OperasiScreenState extends State<OperasiScreen> {
  final _aCtrl = TextEditingController();
  final _bCtrl = TextEditingController();
  String? _hasil;
  String? _operasi;

  void _hitung(String op) {
    final a = double.tryParse(_aCtrl.text);
    final b = double.tryParse(_bCtrl.text);
    if (a == null || b == null) {
      setState(() { _hasil = 'Input tidak valid!'; _operasi = null; });
      return;
    }
    double result;
    String symbol;
    if (op == '+') {
      result = a + b;
      symbol = '+';
    } else {
      result = a - b;
      symbol = '-';
    }
    setState(() {
      _operasi = '$a $symbol $b';
      _hasil = _format(result);
    });
  }

  String _format(double v) => v == v.truncateToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

  void _reset() {
    _aCtrl.clear();
    _bCtrl.clear();
    setState(() { _hasil = null; _operasi = null; });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Penjumlahan & Pengurangan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.calculate, size: 48, color: Color(0xFF2E7D32)),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _aCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*'))],
                      decoration: const InputDecoration(
                        labelText: 'Bilangan Pertama (A)',
                        prefixIcon: Icon(Icons.looks_one),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _bCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*'))],
                      decoration: const InputDecoration(
                        labelText: 'Bilangan Kedua (B)',
                        prefixIcon: Icon(Icons.looks_two),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _hitung('+'),
                            icon: const Icon(Icons.add),
                            label: const Text('Tambah'),
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32)),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () => _hitung('-'),
                            icon: const Icon(Icons.remove),
                            label: const Text('Kurang'),
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC62828)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: _reset,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset'),
                    ),
                  ],
                ),
              ),
            ),
            if (_hasil != null) ...[
              const SizedBox(height: 16),
              Card(
                color: const Color(0xFF2E7D32),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text('Hasil', style: TextStyle(color: Colors.white70, fontSize: 14)),
                      const SizedBox(height: 6),
                      if (_operasi != null)
                        Text('$_operasi = ', style: const TextStyle(color: Colors.white70, fontSize: 16)),
                      Text(
                        _hasil!,
                        style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
