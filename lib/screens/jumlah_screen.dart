import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class JumlahScreen extends StatefulWidget {
  const JumlahScreen({super.key});

  @override
  State<JumlahScreen> createState() => _JumlahScreenState();
}

class _JumlahScreenState extends State<JumlahScreen> {
  final _inputCtrl = TextEditingController();
  final List<double> _daftarAngka = [];
  double? _total;

  void _tambahAngka() {
    final val = double.tryParse(_inputCtrl.text);
    if (val == null) return;
    setState(() {
      _daftarAngka.add(val);
      _hitung();
    });
    _inputCtrl.clear();
  }

  void _hitung() {
    _total = _daftarAngka.fold<double>(0.0, (sum, e) => sum + e);
  }

  void _hapus(int i) {
    setState(() {
      _daftarAngka.removeAt(i);
      if (_daftarAngka.isNotEmpty) _hitung(); else _total = null;
    });
  }

  void _reset() {
    setState(() {
      _daftarAngka.clear();
      _total = null;
    });
    _inputCtrl.clear();
  }

  String _fmt(double v) => v == v.truncateToDouble() ? v.toInt().toString() : v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Jumlah Total Angka')),
      body: Column(
        children: [
          // Input section
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const Icon(Icons.functions, size: 40, color: Color(0xFFE65100)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputCtrl,
                          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                          inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*'))],
                          decoration: const InputDecoration(
                            labelText: 'Masukkan Angka',
                            hintText: 'Ketik angka lalu tekan +',
                            prefixIcon: Icon(Icons.pin),
                          ),
                          onSubmitted: (_) => _tambahAngka(),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: _tambahAngka,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE65100),
                          minimumSize: const Size(50, 50),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Icon(Icons.add, size: 28),
                      ),
                    ],
                  ),
                  if (_daftarAngka.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('${_daftarAngka.length} angka ditambahkan', style: const TextStyle(color: Colors.grey)),
                        TextButton.icon(
                          onPressed: _reset,
                          icon: const Icon(Icons.delete_sweep, color: Colors.red),
                          label: const Text('Hapus Semua', style: TextStyle(color: Colors.red)),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),

          // Total display
          if (_total != null)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE65100),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('TOTAL', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, fontSize: 18)),
                  Text(
                    _fmt(_total!),
                    style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

          // List angka
          Expanded(
            child: _daftarAngka.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.list_alt, size: 60, color: Colors.grey),
                        SizedBox(height: 12),
                        Text('Belum ada angka.\nTambahkan angka di atas.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _daftarAngka.length,
                    itemBuilder: (context, i) {
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: const Color(0xFFE65100),
                            child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(
                            _fmt(_daftarAngka[i]),
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _hapus(i),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
