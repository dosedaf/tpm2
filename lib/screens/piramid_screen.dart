import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math';

class PiramidScreen extends StatefulWidget {
  const PiramidScreen({super.key});

  @override
  State<PiramidScreen> createState() => _PiramidScreenState();
}

class _PiramidScreenState extends State<PiramidScreen> {
  final _alasCtrl = TextEditingController();
  final _tinggiCtrl = TextEditingController();
  Map<String, double>? _hasil;

  void _hitung() {
    final alas = double.tryParse(_alasCtrl.text);
    final tinggi = double.tryParse(_tinggiCtrl.text);

    if (alas == null || tinggi == null || alas <= 0 || tinggi <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan nilai alas dan tinggi yang valid (> 0)'), backgroundColor: Colors.red),
      );
      return;
    }

    // Piramid persegi (alas = sisi x sisi)
    // Luas alas = alas^2
    // Tinggi sisi miring (slant height) = sqrt((alas/2)^2 + tinggi^2)
    // Luas selimut = 4 * (1/2 * alas * slant)
    // Luas permukaan = luas alas + luas selimut
    // Volume = (1/3) * luas alas * tinggi

    final luasAlas = alas * alas;
    final slantHeight = sqrt(pow(alas / 2, 2) + pow(tinggi, 2));
    final luasSelimut = 4 * 0.5 * alas * slantHeight;
    final luasPermukaan = luasAlas + luasSelimut;
    final volume = (1 / 3) * luasAlas * tinggi;

    setState(() {
      _hasil = {
        'alas': alas,
        'tinggi': tinggi,
        'luasAlas': luasAlas,
        'slantHeight': slantHeight,
        'luasSelimut': luasSelimut,
        'luasPermukaan': luasPermukaan,
        'volume': volume,
      };
    });
  }

  String _fmt(double v) {
    if (v == v.truncateToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(2);
  }

  Widget _resultRow(String label, double value, String unit, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w600, fontSize: 14)),
          Text(
            '${_fmt(value)} $unit',
            style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    const redColor = Color(0xFFC62828);

    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Luas & Volume Piramid')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Illustration
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // Simple pyramid illustration using CustomPaint
                    SizedBox(
                      height: 120,
                      child: CustomPaint(
                        size: const Size(double.infinity, 120),
                        painter: _PyramidPainter(),
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text('Piramid Persegi', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    const Divider(height: 24),

                    TextField(
                      controller: _alasCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                      decoration: const InputDecoration(
                        labelText: 'Panjang Alas (a)',
                        hintText: 'Contoh: 6',
                        prefixIcon: Icon(Icons.straighten),
                        suffixText: 'cm',
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _tinggiCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*'))],
                      decoration: const InputDecoration(
                        labelText: 'Tinggi Piramid (t)',
                        hintText: 'Contoh: 9',
                        prefixIcon: Icon(Icons.height),
                        suffixText: 'cm',
                      ),
                      onSubmitted: (_) => _hitung(),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _hitung,
                        icon: const Icon(Icons.calculate),
                        label: const Text('HITUNG'),
                        style: ElevatedButton.styleFrom(backgroundColor: redColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (_hasil != null) ...[
              const SizedBox(height: 16),

              // Rumus
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.menu_book, color: Colors.orange, size: 20),
                          SizedBox(width: 8),
                          Text('Rumus', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.orange)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      const Text('• Luas Alas = a × a', style: TextStyle(fontSize: 13)),
                      const Text('• Tinggi Sisi Miring (s) = √((a/2)² + t²)', style: TextStyle(fontSize: 13)),
                      const Text('• Luas Selimut = 4 × ½ × a × s', style: TextStyle(fontSize: 13)),
                      const Text('• Luas Permukaan = Luas Alas + Luas Selimut', style: TextStyle(fontSize: 13)),
                      const Text('• Volume = ⅓ × Luas Alas × t', style: TextStyle(fontSize: 13)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Hasil
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.change_history, color: Color(0xFFC62828), size: 20),
                          SizedBox(width: 8),
                          Text('Hasil Perhitungan', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFC62828))),
                        ],
                      ),
                      const SizedBox(height: 14),
                      _resultRow('Luas Alas', _hasil!['luasAlas']!, 'cm²', const Color(0xFF1565C0)),
                      _resultRow('Tinggi Sisi Miring', _hasil!['slantHeight']!, 'cm', const Color(0xFF2E7D32)),
                      _resultRow('Luas Selimut', _hasil!['luasSelimut']!, 'cm²', const Color(0xFF6A1B9A)),
                      _resultRow('Luas Permukaan', _hasil!['luasPermukaan']!, 'cm²', const Color(0xFFE65100)),
                      _resultRow('Volume', _hasil!['volume']!, 'cm³', redColor),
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

class _PyramidPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFC62828).withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = const Color(0xFFC62828)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final cx = size.width / 2;
    final top = Offset(cx, 10);
    final bLeft = Offset(cx - 70, size.height - 20);
    final bRight = Offset(cx + 70, size.height - 20);
    final bBack = Offset(cx, size.height - 5);

    // Front face
    final frontPath = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(bLeft.dx, bLeft.dy)
      ..lineTo(bRight.dx, bRight.dy)
      ..close();
    canvas.drawPath(frontPath, paint..color = const Color(0xFFC62828).withOpacity(0.6));
    canvas.drawPath(frontPath, outlinePaint);

    // Right face
    final rightPath = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(bRight.dx, bRight.dy)
      ..lineTo(bBack.dx, bBack.dy)
      ..close();
    canvas.drawPath(rightPath, paint..color = const Color(0xFFC62828).withOpacity(0.3));
    canvas.drawPath(rightPath, outlinePaint);

    // Left face
    final leftPath = Path()
      ..moveTo(top.dx, top.dy)
      ..lineTo(bLeft.dx, bLeft.dy)
      ..lineTo(bBack.dx, bBack.dy)
      ..close();
    canvas.drawPath(leftPath, paint..color = const Color(0xFFC62828).withOpacity(0.4));
    canvas.drawPath(leftPath, outlinePaint);

    // Height line (dashed)
    final dashPaint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    const dashLen = 5.0;
    const gap = 4.0;
    double y = top.dy;
    while (y < bLeft.dy) {
      canvas.drawLine(Offset(cx, y), Offset(cx, (y + dashLen).clamp(0, bLeft.dy.toDouble())), dashPaint);
      y += dashLen + gap;
    }

    // Labels
    final textPainter = TextPainter(textDirection: TextDirection.ltr);
    void drawLabel(String text, Offset pos) {
      textPainter.text = TextSpan(
        text: text,
        style: const TextStyle(color: Colors.grey, fontSize: 11),
      );
      textPainter.layout();
      textPainter.paint(canvas, pos);
    }
    drawLabel('t', Offset(cx + 4, (top.dy + bLeft.dy) / 2));
    drawLabel('a', Offset(bLeft.dx + 10, bLeft.dy - 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
