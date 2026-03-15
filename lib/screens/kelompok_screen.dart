import 'package:flutter/material.dart';

class KelompokScreen extends StatelessWidget {
  final List<Map<String, String>> kelompok;

  const KelompokScreen({super.key, required this.kelompok});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(title: const Text('Data Kelompok')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: kelompok.length,
        itemBuilder: (context, i) {
          final user = kelompok[i];
          final colors = [
            const Color(0xFF1565C0),
            const Color(0xFF2E7D32),
            const Color(0xFF6A1B9A),
          ];
          final color = colors[i % colors.length];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor: color,
                radius: 28,
                child: Text(
                  (user['nama'] != null && user['nama']!.isNotEmpty)
                      ? user['nama']![0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 22),
                ),
              ),
              title: Text(user['nama']!,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Row(children: [
                    const Icon(Icons.badge, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text('NIM: ${user['nim']}',
                        style: const TextStyle(fontSize: 13)),
                  ]),
                  const SizedBox(height: 2),
                  Row(children: [
                    const Icon(Icons.person, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text('Username: ${user['username']}',
                        style: const TextStyle(fontSize: 13)),
                  ]),
                ],
              ),
              trailing: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: color),
                ),
                child: Text('${i + 1}',
                    style:
                        TextStyle(color: color, fontWeight: FontWeight.bold)),
              ),
            ),
          );
        },
      ),
    );
  }
}
