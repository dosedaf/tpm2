import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'kelompok_screen.dart';
import 'operasi_screen.dart';
import 'bilangan_screen.dart';
import 'jumlah_screen.dart';
import 'stopwatch_screen.dart';
import 'piramid_screen.dart';

class HomeScreen extends StatelessWidget {
  final String namaUser;
  final List<Map<String, String>> kelompok;

  const HomeScreen({super.key, required this.namaUser, required this.kelompok});

  @override
  Widget build(BuildContext context) {
    final menus = [
      {
        'title': 'Data Kelompok',
        'subtitle': 'Lihat daftar anggota kelompok',
        'icon': Icons.group,
        'color': const Color(0xFF1565C0),
        'screen': KelompokScreen(kelompok: kelompok),
      },
      {
        'title': 'Penjumlahan & Pengurangan',
        'subtitle': 'Operasi tambah dan kurang angka',
        'icon': Icons.calculate,
        'color': const Color(0xFF2E7D32),
        'screen': const OperasiScreen(),
      },
      {
        'title': 'Cek Bilangan',
        'subtitle': 'Ganjil/genap dan bilangan prima',
        'icon': Icons.filter_list,
        'color': const Color(0xFF6A1B9A),
        'screen': const BilanganScreen(),
      },
      {
        'title': 'Jumlah Total Angka',
        'subtitle': 'Hitung total dari input angka',
        'icon': Icons.functions,
        'color': const Color(0xFFE65100),
        'screen': const JumlahScreen(),
      },
      {
        'title': 'Stopwatch',
        'subtitle': 'Hitung waktu dengan stopwatch',
        'icon': Icons.timer,
        'color': const Color(0xFF00838F),
        'screen': const StopwatchScreen(),
      },
      {
        'title': 'Luas & Volume Piramid',
        'subtitle': 'Hitung geometri piramid',
        'icon': Icons.change_history,
        'color': const Color(0xFFC62828),
        'screen': const PiramidScreen(),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFEEF2FF),
      appBar: AppBar(
        title: const Text('Menu Utama'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text('Konfirmasi Logout'),
                  content: const Text('Yakin ingin keluar?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const LoginScreen()),
                        );
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
      body: Column(
        children: [
          // Header user
          Container(
            width: double.infinity,
            color: const Color(0xFF1565C0),
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 26,
                  child: Text(
                    namaUser.isNotEmpty ? namaUser[0].toUpperCase() : '?',
                    style: const TextStyle(color: Color(0xFF1565C0), fontWeight: FontWeight.bold, fontSize: 22),
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Selamat datang,', style: TextStyle(color: Colors.white70, fontSize: 13)),
                    Text(namaUser, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                  ],
                ),
              ],
            ),
          ),

          // Grid menu
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.0,
              ),
              itemCount: menus.length,
              itemBuilder: (context, i) {
                final menu = menus[i];
                return InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => menu['screen'] as Widget),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: (menu['color'] as Color).withOpacity(0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        )
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: (menu['color'] as Color).withOpacity(0.12),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(menu['icon'] as IconData, color: menu['color'] as Color, size: 30),
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Text(
                            menu['title'] as String,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: menu['color'] as Color,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            menu['subtitle'] as String,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 10, color: Colors.grey),
                          ),
                        ),
                      ],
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
