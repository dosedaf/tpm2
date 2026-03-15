import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BilanganScreen extends StatefulWidget {
  const BilanganScreen({super.key});

  @override
  State<BilanganScreen> createState() => _BilanganScreenState();
}

class _BilanganScreenState extends State<BilanganScreen> {
  final _ctrl = TextEditingController();
  Map<String, dynamic>? _result;

  bool _isPrima(int n) {
    if (n < 2) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;
    for (int i = 3; i * i <= n; i += 2) {
      if (n % i == 0) return false;
    }
    return true;
  }

  void _cek() {
    final n = int.tryParse(_ctrl.text);
    if (n == null) {
      setState(() => _result = {'error': 'Input harus bilangan bulat!'});
      return;
    }
    setState(() {
      _result = {
        'angka': n,
        'ganjilGenap': n % 2 == 0 ? 'Genap' : 'Ganjil',
        'isGenap': n % 2 == 0,
        'prima': _isPrima(n),
        'positifNegatif': n > 0 ? 'Positif' : n < 0 ? 'Negatif' : 'Nol',
      };
    });
  }

  Widget _badge(String label, bool value, Color trueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: value ? trueColor : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: value ? Colors.white : Colors.grey.shade600,
          fontWeight: FontWeight.bold,
          fontSize: 15,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Cek Bilangan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.filter_list, size: 48, color: Color(0xFF6A1B9A)),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _ctrl,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*'))],
                      decoration: const InputDecoration(
                        labelText: 'Masukkan Bilangan Bulat',
                        prefixIcon: Icon(Icons.pin),
                        hintText: 'Contoh: 17',
                      ),
                      onSubmitted: (_) => _cek(),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _cek,
                        icon: const Icon(Icons.search),
                        label: const Text('CEK BILANGAN'),
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF6A1B9A)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_result != null) ...[
              const SizedBox(height: 16),
              if (_result!['error'] != null)
                Card(
                  color: Colors.red.shade50,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(_result!['error'], style: const TextStyle(color: Colors.red)),
                  ),
                )
              else
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          '${_result!['angka']}',
                          style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Color(0xFF6A1B9A)),
                        ),
                        const Divider(height: 24),
                        const Text('Ganjil / Genap', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _badge('Ganjil', !_result!['isGenap'], const Color(0xFFE65100)),
                            const SizedBox(width: 10),
                            _badge('Genap', _result!['isGenap'], const Color(0xFF2E7D32)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        const Text('Bilangan Prima', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _badge('Prima ✓', _result!['prima'], const Color(0xFF1565C0)),
                            const SizedBox(width: 10),
                            _badge('Bukan Prima ✗', !_result!['prima'], Colors.grey.shade600),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${_result!['positifNegatif']}',
                            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF6A1B9A)),
                          ),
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
